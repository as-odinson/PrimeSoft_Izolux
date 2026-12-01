if object_id('sp_DepCalcReg_TransAdd', 'P') is not null
  drop procedure sp_DepCalcReg_TransAdd
go

create procedure sp_DepCalcReg_TransAdd( @idDepTrans int )
as
-- Запись транзакции в регистры. Контроль списания bWrite не проверяется
-- Если списание задним числом, то регистры "будущих дней" пересчитываются
begin
  set nocount on

  declare 
    @idDepDocType     int,
    @bWrite           int,
    @bCheck           int,
    @idDepName_Debet  int,
    @idDepName_Credit int,
    @DocDate          datetime,
    @is1              int, 
    @is2              int,
    @is3              int,
    @idDepList        int  
  
  select
    @bWrite           = bWrite,
    @bCheck           = bCheck,  
    @idDepDocType     = idDepDocType,
    @DocDate          = DocDate,
    @idDepName_Debet  = idDepName_Debet,
    @idDepName_Credit = idDepName_Credit,    
    @is1              = isNull(is1,0), 
    @is2              = isNull(is2,0),
    @is3              = isNull(is3,0)
  from 
    DepTrans
  where 
    DepTrans.ID = @idDepTrans
  
  if @idDepDocType = 6 -- предыдущие остатки не проводим
  begin 
    return;
  end  
  else
  if @idDepDocType = 7 
  begin 
    exec sp_DepCalcReg_TransAdd_Inv @idDepTrans
    return;
  end 
  else
  if @idDepDocType = 8 
  begin 
    exec sp_DepCalcReg_TransAdd_Inv_full @idDepTrans
    return;
  end 
  else
  if @idDepDocType = 9 
  begin 
    exec sp_DepCalcReg_TransAdd_FixRest @idDepTrans
    return;
  end 
  else  
  if @idDepDocType = 10 -- корректирующие расходы не проводим
  begin 
    return;
  end  
  else
  if @idDepDocType = 11 -- заявки не проводим
  begin 
    return;
  end  
  else  
  if @idDepDocType = 20  -- инвентаризация частичная
  begin 
    exec sp_DepCalcReg_FixRest @idDepTrans
    return;
  end   
  else 
  if @idDepDocType = 21 -- инвентаризация Полная с ценами
  begin 
    exec sp_DepCalcReg_FixRestPrice @idDepTrans, 1
    return;
  end  
  else 
  if @idDepDocType = 22 -- инвентаризация  полная
  begin 
    exec sp_DepCalcReg_FixRest @idDepTrans, 1
    return;
  end  
  else 
  if @idDepDocType = 23 -- инвентаризация  частичная  с ценами
  begin 
    exec sp_DepCalcReg_FixRestPrice @idDepTrans
    return;
  end  

  declare  
    @idMaterial   int,
    @idDecor      int,
    @idRegister   int,              -- idDepList
    @dCount       decimal(15,4), 
    @PriceUnit    decimal(15,4), 
    @PriceSum     decimal(15,4), 
    @NDSUnit      decimal(15,4), 
    @NDSSum       decimal(15,4), 
    @PriceNDSUnit decimal(15,4), 
    @PriceNDSSum  decimal(15,4),
    @Reserv       decimal(15,4),       
    @Wait         decimal(15,4), 
    @FreeRest     decimal(15,4)
    
  -- Таблица регистров
  create table #Dep_List -- [OK]Название такое, чтобы случайно не перепутать впредь
  (
    idDepList int,
    idDepName int,
    nType     int
  ) 
  
  create table #DTM
  (
    ID           int,  
    idMaterial   int,
    idDecor      int,
    dCount       decimal(15,4),
    PriceUnit    decimal(15,4),
    PriceSum     decimal(15,4),
    NDSUnit      decimal(15,4),
    NDSSum       decimal(15,4),
    PriceNDSUnit decimal(15,4),
    PriceNDSSum  decimal(15,4),
    dNeedCount   decimal(15,4),
    bWrite       int,           
    bCheck       int
  ) 
  
  insert into #DTM
  select
    ID, 
    idMaterial,
    isNull(idDecor,      0),
    isNull(dCount,       0),
    isNull(PriceUnit,    0),
    isNull(PriceSum,     0),
    isNull(NDSUnit,      0),
    isNull(NDSSum,       0),
    isNull(PriceNDSUnit, 0),
    isNull(PriceNDSSum,  0),
    isNull(dNeedCount,   0),
    bWrite,
    bCheck
  from
    DepTransMater
  where
    DepTransMater.idDepTrans = @idDepTrans         
  
                                     
  -- совместный вариант
  insert into #Dep_List( idDepList, idDepName, nType )
  select
    DepList.ID,
    DepNameList.idDepName,
    case when DepNameList.idDepName = @idDepName_Credit then  1 
         when DepNameList.idDepName = @idDepName_Debet  then -1
         else 0
    end     
  from  
    DepNameList inner join DepList on DepNameList.idDepList = DepList.ID        and 
                                      (
                                        ( DepList.nLogicType = 0 and    
                                          (
                                            (@is1 & DepList.is1 = 1) or
                                            (@is2 & DepList.is2 = 1) or
                                            (@is3 & DepList.is3 = 1)
                                          )
                                        ) or
                                        ( DepList.nLogicType = 1 and    
                                          (
                                            (@is1 = DepList.is1) and
                                            (@is2 = DepList.is2) and
                                            (@is3 = DepList.is3)
                                          )
                                        )
                                      )
    where
      (DepNameList.idDepName = @idDepName_Debet  and @idDepDocType in (1,2,3,5) )or
      (DepNameList.idDepName = @idDepName_Credit and @idDepDocType in (1,2,4,5) )
                                        
    
  -- Цену расхода\передачи - пересчитать   
  if @idDepDocType in (2,5)
  begin
    -- Найдём сразу учёт, по которому будем проверять
    
    /* --[OK] Вариант по логике И
    select
      @idDepList = DepList.ID
    from
      DepNameList inner join DepList on DepNameList.idDepList    = DepList.id
    where  
      DepNameList.idDepName    = @idDepName_Debet and
      DepList.UseInCalcPrice   = 1                and  
      DepList.is1              = @is1             and  -- 0 - Безнал   
      DepList.is2              = @is2             and  -- 1 - Наличный 
      DepList.is3              = @is3                  -- 2 - Фиктивный
    */     
    
    --[OK] Свободный вариант с учётом любой логики
    select top 1
      @idDepList = DepList.ID
    from
      DepNameList inner join DepList on DepNameList.idDepList = DepList.ID
    where  
      DepNameList.idDepName  = @idDepName_Debet and
      DepList.UseInCalcPrice = 1                and  
      (
        ( DepList.nLogicType = 0 and    
          (
            (@is1 & DepList.is1 = 1) or
            (@is2 & DepList.is2 = 1) or
            (@is3 & DepList.is3 = 1)
          )
        ) or
        ( DepList.nLogicType = 1 and    
          (
            (@is1 = DepList.is1) and
            (@is2 = DepList.is2) and
            (@is3 = DepList.is3)
          )
        )
      )
    order by
      nLogicType desc, -- логика И имеет преимущество, т.е. если не нашлось учота по логике И - берём любой учот  
      DepList.ID desc,
      DepNameList.ID desc

    -- [OK] узнав регистр - считаем цену документа
    Update #DTM set
      #DTM.PriceUnit    = IsNull(Rest.PriceUnit, 0),
      #DTM.PriceSum     = case when #DTM.dCount = IsNull(Rest.Rest, 0)
                               then IsNull(Rest.PriceSum, 0)
                               else IsNull(Rest.PriceUnit, 0) * #DTM.dCount end,
      #DTM.NDSUnit      = IsNull(Rest.NDSUnit, 0),
      #DTM.NDSSum       = case when #DTM.dCount = IsNull(Rest.Rest, 0)
                               then IsNull(Rest.NDSSum, 0)
                               else IsNull(Rest.NDSUnit, 0) * #DTM.dCount end,
      #DTM.PriceNDSUnit = IsNull(Rest.PriceNDSUnit, 0),
      #DTM.PriceNDSSum  = case when #DTM.dCount = IsNull(Rest.Rest, 0)
                               then IsNull(Rest.PriceNDSSum, 0)
                               else IsNull(Rest.PriceNDSUnit, 0) * #DTM.dCount end
    from 
    (
      select
        MaxDepReg.idMaterial,
        MaxDepReg.idDecor,
        Rest,
        PriceUnit,
        PriceSum,
        NDSUnit,
        NDSSum,
        PriceNDSUnit,
        PriceNDSSum
      from
      (  
        select 
          Max(DepReg.DocDate) as docDate,
          #DTM.idMaterial,
          IsNull(#DTM.idDecor, 0) as idDecor,
          DepReg.idDepList
        from 
          #DTM left join DepReg on DepReg.idMaterial = #DTM.idMaterial and
                                   DepReg.idDepList  = @idDepList  and
                                   IsNull(DepReg.idDecor, 0) = #DTM.idDecor
        where 
          DepReg.DocDate <= @DocDate
        Group by 
          #DTM.idMaterial, 
          #DTM.idDecor, 
          DepReg.idDepList
      ) MaxDepReg left join DepReg on MaxDepReg.docDate    = DepReg.DocDate    and 
                                      MaxDepReg.idMaterial = DepReg.idMaterial and
                                      MaxDepReg.idDepList  = DepReg.idDepList  and
                                      MaxDepReg.idDecor    = IsNull(DepReg.idDecor, 0)
    ) Rest inner join #DTM on #DTM.idMaterial = Rest.idMaterial and
                              IsNull(#DTM.idDecor, 0) = IsNull(Rest.idDecor, 0)
    where 
      #DTM.dCount <> 0

  /*
  if @idDepTrans in (10322, 11545)
  --if @DocDate = '2021-03-16'
  begin
    select top 1
      @idDepList as DL,
      *
    from
      DepNameList inner join DepList on DepNameList.idDepList = DepList.ID
    where  
      DepNameList.idDepName  = @idDepName_Debet and
      DepList.UseInCalcPrice = 1                and  
      (
        ( DepList.nLogicType = 0 and    
          (
            (@is1 & DepList.is1 = 1) or
            (@is2 & DepList.is2 = 1) or
            (@is3 & DepList.is3 = 1)
          )
        ) or
        ( DepList.nLogicType = 1 and    
          (
            (@is1 = DepList.is1) and
            (@is2 = DepList.is2) and
            (@is3 = DepList.is3)
          )
        )
      )
    order by
      nLogicType desc             

    select --top 1
      @idDepTrans, 
      @idDepList as DL,
      *
    from
      DepNameList inner join DepList on DepNameList.idDepList = DepList.ID
    where  
      DepNameList.idDepName  = @idDepName_Debet and
      DepList.UseInCalcPrice = 1                and  
      (
        ( DepList.nLogicType = 0 and    
          (
            (@is1 & DepList.is1 = 1) or
            (@is2 & DepList.is2 = 1) or
            (@is3 & DepList.is3 = 1)
          )
        ) or
        ( DepList.nLogicType = 1 and    
          (
            (@is1 = DepList.is1) and
            (@is2 = DepList.is2) and
            (@is3 = DepList.is3)
          )
        )
      )
    order by
      nLogicType desc   
  end
  */
  end    
  
  if @idDepdocType in (1,2,5)
  begin
    declare c_NonComit1 cursor for
    select
      #DTM.idMaterial,
      #DTM.idDecor,
      @DocDate,
      #Dep_List.idDepList,
      #Dep_List.nType * #DTM.dCount      as Rest,  
      #DTM.PriceUnit, 
      #Dep_List.nType * #DTM.PriceSum    as PriceSum,
      #DTM.NDSUnit,
      #Dep_List.nType * #DTM.NDSSum      as NDSSum,
      #DTM.PriceNDSUnit,
      #Dep_List.nType * #DTM.PriceNDSSum as PriceNDSSum,  
      0                                  as Reserv, 
      0                                  as Wait, 
      case when @idDepdocType in (5) then #Dep_List.nType * (#DTM.dCount - #DTM.dNeedCount) else 0 end as FreeRest
    from
      #DTM, #Dep_List
    where
      #DTM.bWrite = 0 and
      #DTM.bCheck = 1 and
      (      
        #Dep_List.nType * #DTM.dCount   <> 0 or   -- Rest
        #Dep_List.nType * #DTM.PriceSum <> 0 or   -- PriceSum
        case when @idDepdocType in (5) then #Dep_List.nType * (#DTM.dCount - #DTM.dNeedCount) else 0 end <> 0 --FreeRest
      )  
  end
  else
  if @idDepdocType in (3,4)
  begin
    declare c_NonComit1 cursor for
    select
      #DTM.idMaterial,
      #DTM.idDecor,
      @DocDate,
      #Dep_List.idDepList,
      0                       as Rest,  
      #DTM.PriceUnit, 
      0                       as PriceSum,
      #DTM.NDSUnit,
      0                       as NDSSum,
      #DTM.PriceNDSUnit,
      0                       as PriceNDSSum,  
      case when @idDepdocType in (3) then #DTM.dCount else 0 end as Reserv, 
      case when @idDepdocType in (4) then #DTM.dCount else 0 end as Wait, 
      0                       as FreeRest
    from
      #DTM, #Dep_List
    where
      #DTM.bWrite = 0 and
      #DTM.bCheck = 1 and
      (      
        case when @idDepdocType in (3) then #DTM.dCount else 0 end <> 0 or   -- Reserv
        case when @idDepdocType in (4) then #DTM.dCount else 0 end <> 0      -- Wait
      )
  end
  else 
    Print @idDepDocType  
  
  -- Только значащие транзакции
  if @idDepdocType in (1,2,3,4,5)
  begin
    open c_NonComit1
    fetch next from c_NonComit1
    into
      @idMaterial,
      @idDecor,
      @DocDate,
      @idRegister,              -- idDepList
      @dCount, 
      @PriceUnit, 
      @PriceSum, 
      @NDSUnit, 
      @NDSSum, 
      @PriceNDSUnit, 
      @PriceNDSSum,
      @Reserv,
      @Wait,
      @FreeRest
    
    while @@FETCH_STATUS = 0
    begin
      exec sp_depUpdateMaterRegisterFull
             @idMaterial,
             @idDecor,
             @DocDate,
             @idRegister,--@idDepList,
             @dCount, 
             @PriceUnit, 
             @PriceSum, 
             @NDSUnit, 
             @NDSSum, 
             @PriceNDSUnit, 
             @PriceNDSSum,
             @Reserv,
             @Wait,
             @FreeRest,
             @idDepTrans
  
      fetch next from c_NonComit1
      into
        @idMaterial,
        @idDecor,
        @DocDate,
        @idRegister,              -- idDepList
        @dCount, 
        @PriceUnit, 
        @PriceSum, 
        @NDSUnit, 
        @NDSSum, 
        @PriceNDSUnit, 
        @PriceNDSSum,
        @Reserv,
        @Wait,
        @FreeRest
    end
  
    close c_NonComit1
    Deallocate c_NonComit1
    
    if @idDepDocType in (2,5)
    begin
      update DepTransMater set
        DepTransMater.PriceUnit    = #DTM.PriceUnit,
        DepTransMater.PriceSum     = #DTM.PriceSum,
        DepTransMater.NDSUnit      = #DTM.NDSUnit,
        DepTransMater.NDSSum       = #DTM.NDSSum,
        DepTransMater.PriceNDSUnit = #DTM.PriceNDSUnit,
        DepTransMater.PriceNDSSum  = #DTM.PriceNDSSum,
        DepTransMater.bWrite       = case when #DTM.bCheck <> 0 then 1 else #DTM.bWrite end
      from 
        DepTransMater inner join #DTM on DepTransMater.ID = #DTM.ID      
    end
    else  
    begin
      update DepTransMater set bWrite = 1 where idDepTrans = @idDepTrans and bCheck <> 0
    end  
  end 

  drop table #Dep_List
  drop table #DTM
 
  exec sp_DepCalcTransState @idDepTrans, 0, 0

  set nocount off
end
go

