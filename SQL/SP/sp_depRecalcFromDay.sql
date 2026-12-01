if object_id('dbo.sp_depRecalcFromDay', 'P') is not null
  drop procedure dbo.sp_depRecalcFromDay
go


create procedure sp_depRecalcFromDay( @DocDate datetime, @bCommit int = 0)
as
begin
  set nocount on
  
  declare
    @BegDate      datetime, 
    @StartDate    datetime,
    @EndDate      datetime,
    @CurDate      datetime,
    @idDepTrans   int,
    @idDepDocType int,
    @nFlag        int,
    @Price        decimal(15,4),
    @ID           int,
    @DocType      int
    
  select @nFlag = count(1) from Config where Name = 'ProceedRecalc'  
  
  if isnull(@nFlag, 0) <> 0
  begin
    raiserror ('Идет пересчет, операция отменена!', 0, 1)
    return
  end  
  else
    insert into config(name, DataCalc, data) values ('ProceedRecalc', 1, ltrim(system_user))

  print 'Тип пересчёта дня в складе - по времени создания и номеру'
  
  -- Создаем таблица закрытий периодов для складов
  create table #DepName
  (
    ID              int      null, 
    nType           int      null,  
    ClosePeriodDate datetime null
  )  
  
  -- Возможно, забирать больше параметров
  insert into #DepName(ID, nType, ClosePeriodDate)
  select 
    ID, 
    nType,
    dbo.f_GetSubDivisionClosePeriodDate(idDepotSubDivision) 
  from 
   DepName
  where
    nType <> 2 -- только материальные склады    
  
  -- Начальная дата пересчёта  
  select @BegDate  = min(DocDate) from DepTrans

  if @BegDate is null
    select @BegDate   = '2000-01-01'

  select @StartDate = min(ClosePeriodDate) from #DepName  
  select @StartDate = IsNull(@StartDate, @BegDate)        -- предохранитель
  
  -- Конечная дата пересчёта
  select @EndDate = max(DocDate) from DepTrans
  
  if ( @DocDate is not null ) 
  begin
    if @DocDate > @StartDate
      set @StartDate = @DocDate
  end

  -- Цикл по датам пересчёта  
  set @CurDate = dbo.f_TruncDate(@StartDate)
 
  --set @EndDate = @CurDate
 
  while @CurDate <= @EndDate
  begin
    print @CurDate 
    
    /*
    select
      DepTrans.ID,
      isnull(DepTrans.TimeCreate, -3),
      IsNull(DepTrans.Num,         0),       
      idDepDocType, 
      DocDate 
    from 
      DepTrans left join #DepName Debet  on DepTrans.idDepName_Debet  = Debet.ID
               left join #DepName Credit on DepTrans.idDepName_Credit = Credit.ID
    where  
      dbo.f_TruncDate(DocDate) = @CurDate and -- на текущую дату 

      DocDate >= case 
                   when IsNull(Debet.ClosePeriodDate, @BegDate) > IsNull(Credit.ClosePeriodDate,@BegDate)
                   then IsNull(Debet.ClosePeriodDate, @BegDate)
                   else IsNull(Credit.ClosePeriodDate,@BegDate)
                 end and -- не раньше даты закрытия для подразделения    

      IsNull(Debet.nType, 0) <> 2 and  -- не склад ГП
      IsNull(Credit.nType,0) <> 2 and  -- не склад ГП 

      ( Debet.ID is not null or Credit.ID is not null ) and

      ( (isnull(Debet.ID,  0) = isnull(idDepName_Debet,  0) or idDepName_Debet  = -1) and
        (isnull(Credit.ID, 0) = isnull(idDepName_Credit, 0) or idDepName_Credit = -1) ) and   -- Заглушаем некорректные документы с неверными складами

      ( ( IsNull(@bCommit,0) <> 0 ) or -- режим полного пересчета - берем все
        ( IsNull(@bCommit,0)  = 0 and bWrite > 0 )) -- режим проводки - берем только побывавшие в регистрах

    order by
      IsNull(DepTrans.TimeCreate, -3),
      IsNull(DepTrans.Num,         0),
      Case
        when idDepDocType = 9  then  0 -- Фиксация остатков
        when idDepDocType = 1  then  1 -- Приход
        when idDepDocType = 5  then  2 -- Перемещение
        when idDepDocType = 4  then  3 -- Ожидаемый Приход
        when idDepDocType = 2  then  4 -- Расход
        when idDepDocType = 3  then  5 -- Резерв материалов
        when idDepDocType = 6  then  6 -- Закрытие периода
        when idDepDocType = 20 then  7 -- Инвентаризация частичная
        when idDepDocType = 21 then  8 -- Инвентаризация полная (с ценами)
        when idDepDocType = 22 then  9 -- Инвентаризация полная
        when idDepDocType = 23 then 10 -- Инвентаризация частичная (с ценами)
        when idDepDocType = 7  then 11 -- Инвентаризация (старая)
        when idDepDocType = 8  then 12 -- Инвентаризация полная (старая)
      end, 
      DepTrans.ID 
    */
    
    -- цикл курсором по документам дня
    declare c_NonComit_all cursor for
    select
      DepTrans.ID, 
      idDepDocType, 
      DocDate 
    from 
      DepTrans left join #DepName Debet  on DepTrans.idDepName_Debet  = Debet.ID
               left join #DepName Credit on DepTrans.idDepName_Credit = Credit.ID
    where  
      dbo.f_TruncDate(DocDate) = @CurDate and -- на текущую дату 
      DocDate >= case 
                   when IsNull(Debet.ClosePeriodDate, @BegDate) > IsNull(Credit.ClosePeriodDate,@BegDate)
                   then IsNull(Debet.ClosePeriodDate, @BegDate)
                   else IsNull(Credit.ClosePeriodDate,@BegDate)
                 end and -- не раньше даты закрытия для подразделения    
      IsNull(Debet.nType, 0) <> 2 and  -- не склад ГП
      IsNull(Credit.nType,0) <> 2 and  -- не склад ГП 
      (Debet.ID is not null or Credit.ID is not null) and

      ( (isnull(Debet.ID,  0) = isnull(idDepName_Debet,  0) or idDepName_Debet  = -1) and
        (isnull(Credit.ID, 0) = isnull(idDepName_Credit, 0) or idDepName_Credit = -1) ) and   -- Заглушаем некорректные документы с неверными складами

      ( ( IsNull(@bCommit,0) <> 0 ) or -- режим полного пересчета - берем все
        ( IsNull(@bCommit,0)  = 0 and bWrite > 0 )) -- режим проводки - берем только побывавшие в регистрах

    order by
      Case
        when idDepDocType = 9  then  0 -- Фиксация остатков
        when idDepDocType = 1  then  1 -- Приход
        when idDepDocType = 5  then  2 -- Перемещение
        when idDepDocType = 4  then  3 -- Ожидаемый Приход
        when idDepDocType = 2  then  4 -- Расход
        when idDepDocType = 3  then  5 -- Резерв материалов
        when idDepDocType = 6  then  6 -- Закрытие периода
        when idDepDocType = 20 then  7 -- Инвентаризация частичная
        when idDepDocType = 21 then  8 -- Инвентаризация полная (с ценами)
        when idDepDocType = 22 then  9 -- Инвентаризация полная
        when idDepDocType = 23 then 10 -- Инвентаризация частичная (с ценами)
        when idDepDocType = 7  then 11 -- Инвентаризация (старая)
        when idDepDocType = 8  then 12 -- Инвентаризация полная (старая)
      end,
      IsNull(DepTrans.TimeCreate, -3),
      IsNull(DepTrans.Num,         0),
      DepTrans.ID    
      
    open c_NonComit_all
    
    fetch next from c_NonComit_all into @ID, @DocType, @DocDate

    -- Пройдем по всем не списанным 
    while @@FETCH_STATUS = 0
    begin
      -- Пересчитаем цены документа для:
      -- 2.  Расхода
      -- 5.  Передачи
      -- 20. Инвентаризации частичной
      -- 22. Инвентаризации полной
      
      --print 'sp_depRecalcFromDay ' + convert(varchar(20), getDate(), 114) + ' DepTrans.ID = ' + str(@ID) + ' idDepDocType = ' + str(@DocType)
      --print 'sp_depRecalcFromDay ' + str(@DocType)
      
      -- Перемещение и расход пересчитываются в sp_DepCheckTrans, цены же инвентаризаций пересчитаем тут
      if @DocType in (/*2, 5,*/ 20, 22)
        exec sp_depRecalcDocPrice @ID, @DocDate
        
      if @DocType in (8)  
        exec sp_depRecalcDocPrice_Old @ID, @DocDate
    
      if @DocType in (9)
        exec sp_DepCalcReg_TransAdd_FixRest @ID -- начальные остатки проводятся совей процедурой
      else
      begin
        -- Сбросили признаки
        update DepTrans      set bWrite = 0 where ID         = @ID
        update DepTransMater set bWrite = 0 where idDepTrans = @ID
        
        exec sp_DepCheckTrans @ID, 1, 0  -- Проверим, и если проверилась - спишем
      end
      
      --select * from DepReg      
      fetch next from c_NonComit_all into @ID, @DocType, @DocDate
    end
    
    close      c_NonComit_all
    deallocate c_NonComit_all
    
    -- Шаг по дате
    set @CurDate = dateadd(dd, 1, @CurDate)
  end  
  
  -- Чистим
  drop table #DepName
  
  -- Снимаем флаг пересчета
  delete from Config where Name = 'ProceedRecalc'

  set nocount off
end
go

