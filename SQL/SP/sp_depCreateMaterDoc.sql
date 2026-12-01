if object_id('dbo.sp_depCreateMaterDoc', 'P') is not null
  drop procedure dbo.sp_depCreateMaterDoc
go

create procedure sp_depCreateMaterDoc( @idDepTrans int, @DocDate datetime, @bExcludeOptimized int = 0 )  
as  
-- Списывает материалы на транзакцию с позициями @idDepTrans  
-- на дату @DocDate  
-- по складу @idDepName  
-- Документы создаются в соотвествие с профилем 22 'Списание на приход Готовой Продукции'  
-- Эта процедура планируется как новый прототип всех подобных процедур  
-- @bExcludeOptimized - исключать ли оптимизированные материалы - смотрится по Material.bOptim  
begin  
  set nocount on  
  
  declare  
    @bGlass                     int,  
    @idDepName                  int,  
    @idDepDocType               int,   
    @idDepName_Debet            int,   
    @idDepName_Credit           int,  
    @nDateType                  int,    
    @is1                        bit,  
    @is2                        bit,  
    @is3                        bit,  
    @bUseCoef                   bit,  
    @ID                         int,  
    @idTask                     int,  
    @idClient                   int,  
    @bHasNumCalcFact            bit,  
    @Commentary                 varchar(255),  
    @s                          varchar(2048),  
    @CurrDate                   datetime,   
    @DepDocDate                 datetime,      
    @TaskDate                   datetime,   
    @TaskDocDateReal            datetime,  
    @TaskDateComplite           datetime,  
    @TaskDateCompliteGP         datetime,  
    @TaskDateManuf              datetime,  
    @MinDate                    datetime,  -- Минимальная дата операции   
    @idDepTrans_Mater           int,  
    @idSawTask                  int,  
    @TypeOrder                  int,  
    @nTaskType                  int,  
    @TypeTrans                  int,  
    @nCalcType                  int,  
    @idDepList                  int,  
    @bDoubleMater               int,   
    @bWtiteToReg                int,  
    @idDepotSubDivision_Task    int,  
    @idDepotSubDivision_Dep     int,  
    @idDepotSubDivision_Profile int,  
    @idNull                     int,  
    @idAssemblyLine             int,  
    @nCalcMater                 int  
  
  select @bGlass = dbo.f_IsGlass()  
  
  select @nCalcMater = isNull(d_iNum, 0) from Config where Name = 'nCalcMater'  
  
  -- Проверим, имеет ли позиции документ DepTrans (если нет, то списывать всё равно нечего)  
  if (select COUNT(*) from DepTrans inner join DepTransPrj on DepTrans.ID = DepTransPrj.idDepTrans where DepTrans.ID = @idDepTrans) = 0  
  begin   
    select @s = ' Заказ № '                     + IsNull(Task.AccountNum, '') +  
                ' Клиент : '                    + IsNull(Client.Name, '') +  
                ' дата складского документа : ' + IsNull(convert(varchar, DepTrans.DocDate, 104), 'без даты') +  
                ' DepTrans.ID = '               + convert(varchar, @idDepTrans)  
    from   
      DepTrans   
      left join Task   on DepTrans.idTask = Task.ID  
      left join Client on Task.idClient   = Client.ID  
    where  
      DepTrans.ID = @idDepTrans  
        
    set @s = 'Glass: Материалы на приход готовой продукции на ' + IsNull(@s, '') +   
             ' списать невозможно, так как он НЕ содержит позиций заказов. Удалите данный заголовок в складе готовых изделий'  
        
    raiserror(@s, 16,10)  
    return  
  end    
    
  select @nCalcType = DataCalc from Config where Name = 'NewExpenceCalcPriceType'  
  
  -- Пометим, что списана и обработана - заодно уйдет в реплику  
  update DepTrans set bCheck = 2, bWrite = 2 where ID = @idDepTrans  
    
  -- попытка удаления резервов (я надеюсь, что резервы все же оживут хоть когда)  
  -- exec sp_depDeleteMaterRezerv @idDepTrans  
  
  -- получим из транзакции данные о задании, также и данные о транзакции  
  select top 1  
    @ID                      = DepTrans.ID,  -- контроль    
    @idTask                  = idTask,  
    @idClient                = Task.idClient,     
    @bHasNumCalcFact         = case when trim(isNull(Task.NumCalcFact, '')) not in ('', '-') then 1 else 0 end,  
    @Commentary              = Task.Commentary,  
    @TaskDate                = dbo.f_TruncDate(Task.Date),  
    @TaskDateManuf           = dbo.f_TruncDate(Task.DateGiveManufact),  
    @TaskDateComplite        = dbo.f_TruncDate(Task.DateComplite),  
    @TaskDateCompliteGP      = dbo.f_TruncDate(Task.DateCompliteGP),  
    --@TaskDocDateReal       = dbo.f_TruncDate(Task.DateComplite),   --[OK] Для изо-гласа пока что эта дата равна тате отгрузки  
    @TaskDocDateReal         = dbo.f_GetRealDateComplete(Task.ID, DepTrans.ID), --[OK] Для гласса - используется такая функция, возможно будет введена в изогласе  
    @DepDocDate              = DepTrans.DocDate,  
    @idSawTask               = DepTrans.idSawTask,  
    @TypeOrder               = Task.TypeOrder,       
    @TypeTrans               = DepTrans.TypeTrans,  
    @idDepotSubDivision_Task = Task.idDepotSubDivision,  
    @idDepotSubDivision_Dep  = DepName.idDepotSubDivision  
  from  
    DepTrans left join Task    on DepTrans.idTask = Task.ID  
             left join DepName on DepName.ID      = DepTrans.idDepName_Credit   
  where  
    DepTrans.ID           = @idDepTrans and  
    isNull(bMaterWrite,0) = 0                -- только если материалы не списаны  
  
  -- [OK] Обработка подразделения:  
  if  isnull(@idDepotSubDivision_Dep, 0) <> 0   
  begin  
    -- Приоритетом идёт подразделение склада ГП, на который пришла продукция (если оно выставлено)  
  
    set @idDepotSubDivision_Task = @idDepotSubDivision_Dep  
  end  
        
  -- Получим дату изготовления по дате оптимизации  
  if @bGlass = 1  
  begin  
    select top 1   
      @TaskDateManuf = dbo.f_TruncDate(SawTaskMain.Data)  
    from   
      GlassDetails inner join SawTaskMain on GlassDetails.idSawTaskMain = SawTaskMain.ID  
                   inner join Project     on GlassDetails.idProject     = Project.ID  
    where  
      Project.idTask = @idTask  
  end  
  else  
  begin     
    select top 1   
      @TaskDateManuf = dbo.f_TruncDate(SawTaskMain.Data)  
    from   
      SawTaskDetail inner join SawTaskMain on SawTaskDetail.idSawTaskMain = SawTaskMain.ID  
                    inner join Project     on SawTaskDetail.idProject     = Project.ID  
    where  
      Project.idTask = @idTask     
  end  
      
  -- пересчитаем материалы      
  exec sp_depRecalcGPComingMater @idDepTrans  
  
  -- Материалы списаны, либо транзакция не существует  
  if isNull(@ID, 0) = 0  
  begin   
    raiserror('Glass: Материалы на складской документ DepTrans списаны, либо складской документ DepTrans не существует! Операция отменена',16,10)  
    return  
  end    
  
  -- Получаем список материалов на документ ГП  
  create table #DocMaterial  
  (  
    idMaterial       int,  
    dCount           decimal(15,4) default(0), -- реальное кол-во  
    dCount_Init      decimal(15,4) default(0), -- расчетное кол-во  
    Coef             decimal(15,4) default(1), -- доп коэффициент для ЧБ  
    MaterUse         decimal(15,4) default(0),   
    MaterUseFactCoef decimal(15,4) default(0),  
    PriceUnit        decimal(15,4) default(0),  
    PriceSum         decimal(15,4) default(0),  
    NDSUnit          decimal(15,4) default(0),  
    NDSSum           decimal(15,4) default(0),  
    PriceNDSUnit     decimal(15,4) default(0),  
    PriceNDSSum      decimal(15,4) default(0),  
    idAssemblyLine   int                       -- линия сборки   
  )      
    
  insert into #DocMaterial(idMaterial, dCount, dCount_Init, Coef, MaterUse, MaterUseFactCoef, idAssemblyLine)  
  select  
    vDDMI.idMaterial,  
    IsNull(vDDMI.dCount, 0),  
    IsNull(vDDMI.dCount, 0),  
    vDDMI.Coef,  
    IsNull(vDDMI.MaterUse,         1),  
    IsNull(vDDMI.MaterUseFactCoef, 1),  
    vDDMI.idAssemblyLine  
  from   
    v_depDocMaterialsIzo vDDMI  
    inner join Material on Material.ID = vDDMI.idMaterial  
  where  
    idDepTrans = @idDepTrans    
    and ( ( @bExcludeOptimized <> 0 and isNull(Material.bOptim, 0) = 0 ) or   -- Исключить оптимизированные? Значит с признаком Оптим. не берём  
            @bExcludeOptimized = 0                                            -- Не исключать?               Все берём.  
        )  
      
  --print 'idDepTrans = ' +  str(@idDepTrans) + ' @bExcludeOptimized = ' + str(@bExcludeOptimized)  
  --select * from #DocMaterial    
     
  if @@RowCount = 0  
  begin       
    declare @bExistOptimMater bit  
      
    if exists ( select *   
                from v_depDocMaterialsIzo  
                     inner join Material on Material.ID = idMaterial  
                where idDepTrans = @idDepTrans and Material.bOptim = 1 )  
      set @bExistOptimMater = 1  
    else  
      set @bExistOptimMater = 0  
    
    if ( @bExcludeOptimized != 0 and @bExistOptimMater = 0 ) or isnull(@bExcludeOptimized, 0) = 0  
    begin  
      -- TODO: убрать замучало ГрандГласс  
      select @s =   
'Glass: Нет материалов на списание! DepTrans.ID = ' + convert(varchar, @idDepTrans) + '  
 sp_depCreateMaterDoc @DocDate = ' + IsNull(convert(varchar, @DocDate, 104), 'без даты') + '  
 Возможные причины:   
 1.Не настроено списание материалов на изделия в данном заказе.   
 2.Неверная настройка типов учёта для проверки остатков, вид учёта должен быть аналитическим.  
 Заказ № '                     + IsNull(Task.AccountNum, '') + '  
 Клиент : '                    + IsNull(Client.Name, '') + '  
 дата складского документа : ' + IsNull(convert(varchar, DepTrans.DocDate, 104), 'без даты') + '  
 DepTrans.ID = '               + convert(varchar, @idDepTrans)  
      from   
        DepTrans   
        left join Task   on DepTrans.idTask = Task.ID  
        left join Client on Task.idClient   = Client.ID  
      where  
        DepTrans.ID = @idDepTrans  
                
      raiserror(@s,16,10)  
      return  
    end  
  end  
    
  select top 1 @idNull = idMaterial from #DocMaterial where dCount is null  
  
  if isNull(@idNull, 0) <> 0  
  begin       
    -- Есть нулловские материалы  
    raiserror('Glass: Ошибка расчета материалов Изогласс, формирование документа отменено. Потребуйте пересылки заказа заново!!!',16,10)  
    return                 
  end    
    
  -- Проверяем опцию двойных материалов  
  select @bDoubleMater = d_iNum from Config where Name = 'DoubleMaterial'  
  select @bWtiteToReg  = d_iNum from Config where Name = 'WriteToRegCreate'  
  select @MinDate      = dbo.f_TruncDate(GetDate())  
    
  -- Идем по профилю и создаем документы  
  declare c_Profile Cursor for  
  select
    MaterProfile.idDepDocType,
    MaterProfile.idDepName_Debet,
    MaterProfile.idDepName_Credit,
    MaterProfile.nDateType,
    MaterProfile.is1,
    MaterProfile.is2,
    MaterProfile.is3,
    MaterProfile.bUseCoef,
    MaterProfile.nTaskType,
    MaterProfile.idDepotSubDivision,
    isNull(MaterProfile.idAssemblyLine, 0)
  from   
    DepNameMaterGroup MaterProfile
  where  
    MaterProfile.nProfile = 22 and
    -- Склад 0 (тип даты 2) списываем только после появления счета-фактуры и даты отгрузки.
    -- Склад 2 (тип даты 6) списываем только после появления даты сканирования.
    (
      MaterProfile.nDateType not in (2, 6) or
      (MaterProfile.nDateType = 2 and @bHasNumCalcFact = 1 and @TaskDateComplite is not null) or
      (MaterProfile.nDateType = 6 and @TaskDateCompliteGP is not null)
    ) and
    -- При повторном пакетном запуске не создаем уже сформированный документ еще раз.
    not exists
    (
      select top 1 1
      from DepTrans ExistingTrans
      where
        ExistingTrans.idParent = @idDepTrans and
        isNull(ExistingTrans.idDepDocType, 0) = isNull(MaterProfile.idDepDocType, 0) and
        isNull(ExistingTrans.idDepName_Debet, 0) = isNull(MaterProfile.idDepName_Debet, 0) and
        isNull(ExistingTrans.idDepName_Credit, 0) = isNull(MaterProfile.idDepName_Credit, 0) and
        isNull(ExistingTrans.is1, 0) = isNull(MaterProfile.is1, 0) and
        isNull(ExistingTrans.is2, 0) = isNull(MaterProfile.is2, 0) and
        isNull(ExistingTrans.is3, 0) = isNull(MaterProfile.is3, 0)
    )
  
  open c_Profile  
  fetch next from c_Profile  
  into  
    @idDepDocType,  
    @idDepName_Debet,  
    @idDepName_Credit,  
    @nDateType,  
    @is1,  
    @is2,  
    @is3,  
    @bUseCoef,  
    @nTaskType,  
    @idDepotSubDivision_Profile,  
    @idAssemblyLine  
  
  while @@FETCH_STATUS = 0  
  begin  
    --select @nTaskType,  @TypeOrder, @idDepotSubDivision_Profile, @idDepotSubDivision_Task  
  
    if (  @nTaskType = 0 or ( @nTaskType = 1 and @TypeOrder = 0 ) or ( @nTaskType = 2 and @TypeOrder = 1 ) ) and  
       (  isNull(@idDepotSubDivision_Profile, 0) = 0 or   
         (isNull(@idDepotSubDivision_Profile, 0) <> 0 and isNull(@idDepotSubDivision_Profile, 0) = isNull(@idDepotSubDivision_Task, 0)  ))   
    begin  
      --select 1  
        
      -- Узнаем есть ли материалы для данного склада на выбранной линии   
      -- Если материалов нет, то и расходы не будем составлять, а просто перейдем на след запись  
      if @idAssemblyLine > 0 and (select COUNT(*) from #DocMaterial where #DocMaterial.idAssemblyLine = @idAssemblyLine) = 0  
      begin  
        fetch next from c_Profile  
        into  
          @idDepDocType,  
          @idDepName_Debet,  
          @idDepName_Credit,  
          @nDateType,  
          @is1,  
          @is2,  
          @is3,  
          @bUseCoef,  
          @nTaskType,  
          @idDepotSubDivision_Profile,  
          @idAssemblyLine  
        continue  
      end  
    
      -- Вычислим результирующую дату  
      set @CurrDate = case @nDateType  
                        when 0 then @DocDate   
                        when 1 then @TaskDate  
                        when 2 then @TaskDateComplite  
                        when 3 then @DepDocDate  
                        when 4 then @TaskDateManuf  
                        when 5 then @TaskDocDateReal  
                        when 6 then @TaskDateCompliteGP   
                        else        @DocDate   
                      end   
                        
      select @CurrDate = dbo.f_TruncDate(@CurrDate)   
        
      if ( @nDateType = 4 and @CurrDate is Null )   
        set @CurrDate = isNull(@CurrDate, isNull(@TaskDateComplite, @TaskDate))  
          
      if @CurrDate < @MinDate  
        set @MinDate = @CurrDate  
  
      set @idDepName = isNull(@idDepName_Debet, @idDepName_Credit)  
        
      -- Создадим транзакцию  
      insert into DepTrans ( idDepDocType,  idDepName_Debet,  idDepName_Credit,   DocDate, bNorm,  idParent,    idTask,  idClient,  is1,  is2,  is3,  Commentary,  idSawTask,  TypeTrans)  
      values               (@idDepDocType, @idDepName_Debet, @idDepName_Credit, @CurrDate,     0, @idDepTrans, @idTask, @idClient, @is1, @is2, @is3, @Commentary, @idSawTask, @TypeTrans)  
  
      set @idDepTrans_Mater = scope_identity()  
  
      --select @idDepTrans_Mater  
  
      -- [rp] Рассчитаем реальное кол-во, используя доп. коэффициент списания, если надо  
      if @nCalcMater = 1  
      begin  
        update #DocMaterial set  
          dCount = case  
            when @is2 = 1 then MaterUse  
            when @is1 = 1 then MaterUseFactCoef  
            when isNull(@bUseCoef, 0) <> 0 then dCount_Init * isNull(Coef, 1)  
            else dCount_Init  
          end  
      end  
      else  
      begin  
        update #DocMaterial set  
          dCount = case when isNull(@bUseCoef, 0) <> 0 then dCount_Init * isNull(Coef, 1) else dCount_Init end  
      end  
  
      -- Проставим цену материалам в соотвествие с дебетовым складом  
      if isNull(@nCalcType, 0) = 0  
      begin  
        update #DocMaterial set  
          PriceUnit    = IsNull(Rest.PriceUnit,    0),  
          PriceSum     = IsNull(Rest.PriceUnit,    0) * dCount,  
          NDSUnit      = IsNull(Rest.NDSUnit,      0),  
          NDSSum       = IsNull(Rest.NDSUnit,      0) * dCount,  
          PriceNDSUnit = IsNull(Rest.PriceNDSUnit, 0),  
          PriceNDSSum  = IsNull(Rest.PriceNDSUnit, 0) * dCount  
        from  
          #DocMaterial left join f_GetRestTMC_DepName(@CurrDate, @idDepName, @is1, @is2, @is3) Rest   
                                 on #DocMaterial.idMaterial = Rest.idMaterial  
      end  
      else  
      begin  
        select   
          @idDepList = idDepList   
        from   
          DepNameType inner join DepNameList on DepNameType.idDepName = DepNameList.idDepName    
        where   
          idType = 0  
       
        update #DocMaterial set  
          PriceUnit    = IsNull(Rest.PriceUnit,    0),  
          PriceSum     = IsNull(Rest.PriceUnit,    0) * dCount,  
          NDSUnit      = IsNull(Rest.NDSUnit,      0),  
          NDSSum       = IsNull(Rest.NDSUnit,      0) * dCount,  
          PriceNDSUnit = IsNull(Rest.PriceNDSUnit, 0),  
          PriceNDSSum  = IsNull(Rest.PriceNDSUnit, 0) * dCount  
        from  
          #DocMaterial left join f_GetRestTMC(@CurrDate) Rest on #DocMaterial.idMaterial = Rest.idMaterial  
        where   
          Rest.idDepList = @idDepList  
      end    
        
-- Запишем материалы в созданную транзакцию  
      insert into DepTransMater  
      (  
        idDepTrans,  
        idMaterial,  
        dCount,  
        PriceUnit,   
        PriceSum,   
        NDSUnit,   
        NDSSum,  
        PriceNDSUnit,   
        PriceNDSSum  
      )  
      select   
        @idDepTrans_Mater,  
        idMaterial,  
        dCount,  
        PriceUnit,   
        PriceSum,   
        NDSUnit,   
        NDSSum,  
        PriceNDSUnit,   
 PriceNDSSum  
      from  
        #DocMaterial  
      where   
        idAssemblyLine = @idAssemblyLine  
  
      -- Проверить и провести документ с материалами
      exec sp_DepCheckTrans @idDepTrans_Mater, 1, 0
      
      -- Если двойной склад - то создадим зеркальный расход  
      if isNull(@bDoubleMater,0) <> 0   
        exec sp_CreateMirrorTrans_1_0 @idDepTrans_Mater, 0  
        
    end         
  
  fetch next from c_Profile  
  into  
    @idDepDocType,  
    @idDepName_Debet,  
    @idDepName_Credit,  
    @nDateType,  
    @is1,  
    @is2,  
    @is3,  
    @bUseCoef,  
    @nTaskType,  
    @idDepotSubDivision_Profile,  
    @idAssemblyLine  
  end    
  
  close c_Profile  
  deallocate c_Profile  

  -- Ранее созданный белый документ мог ожидать появления нужной даты или счёт-фактуры.
  -- После выполнения условия проводим его, не создавая повторный документ.
  declare @idDepTrans_Existing int

  declare ExistingMaterDocs cursor local fast_forward for
  select ExistingTrans.ID
  from DepTrans ExistingTrans
  where
    ExistingTrans.idParent = @idDepTrans and
    ExistingTrans.idDepDocType = 2 and
    isNull(ExistingTrans.bWrite, 0) <> 2 and
    (
      (
        isNull(ExistingTrans.is1, 0) = 1 and
        @bHasNumCalcFact = 1 and
        @TaskDateComplite is not null
      ) or
      (
        isNull(ExistingTrans.is2, 0) = 1 and
        @TaskDateCompliteGP is not null
      )
    ) and
    exists
    (
      select 1
      from DepTransMater DTM
      where DTM.idDepTrans = ExistingTrans.ID and
            isNull(DTM.bWrite, 0) = 0
    )
  order by ExistingTrans.DocDate, ExistingTrans.ID

  open ExistingMaterDocs
  fetch next from ExistingMaterDocs into @idDepTrans_Existing

  while @@fetch_status = 0
  begin
    exec sp_DepCheckTrans @idDepTrans_Existing, 1, 0
    fetch next from ExistingMaterDocs into @idDepTrans_Existing
  end

  close ExistingMaterDocs
  deallocate ExistingMaterDocs

  -- Заказ полностью списан, только если для каждой подходящей строки профиля
  -- уже создан свой дочерний складской документ.
  if not exists
  (
    select top 1 1
    from DepNameMaterGroup MaterProfile
    where
      MaterProfile.nProfile = 22 and
      (
        MaterProfile.nDateType not in (2, 6) or
        (MaterProfile.nDateType = 2 and @bHasNumCalcFact = 1 and @TaskDateComplite is not null) or
        (MaterProfile.nDateType = 6 and @TaskDateCompliteGP is not null)
      ) and
      (MaterProfile.nTaskType = 0 or
       (MaterProfile.nTaskType = 1 and @TypeOrder = 0) or
       (MaterProfile.nTaskType = 2 and @TypeOrder = 1)) and
      (isNull(MaterProfile.idDepotSubDivision, 0) = 0 or
       isNull(MaterProfile.idDepotSubDivision, 0) = isNull(@idDepotSubDivision_Task, 0)) and
      (isNull(MaterProfile.idAssemblyLine, 0) = 0 or
       exists
       (
         select top 1 1
         from #DocMaterial DocMaterial
         where DocMaterial.idAssemblyLine = MaterProfile.idAssemblyLine
       )) and
      not exists
      (
        select top 1 1
        from DepTrans ExistingTrans
        where
          ExistingTrans.idParent = @idDepTrans and
          isNull(ExistingTrans.idDepDocType, 0) = isNull(MaterProfile.idDepDocType, 0) and
          isNull(ExistingTrans.idDepName_Debet, 0) = isNull(MaterProfile.idDepName_Debet, 0) and
          isNull(ExistingTrans.idDepName_Credit, 0) = isNull(MaterProfile.idDepName_Credit, 0) and
          isNull(ExistingTrans.is1, 0) = isNull(MaterProfile.is1, 0) and
          isNull(ExistingTrans.is2, 0) = isNull(MaterProfile.is2, 0) and
          isNull(ExistingTrans.is3, 0) = isNull(MaterProfile.is3, 0)
      )
  )
  begin
    update DepTrans set bMaterWrite = 1 where ID = @idDepTrans
  end
    
  drop table #DocMaterial  
    
  -- Если стоит опция автосписания при формировании - пересчитаем день  
  if isNull(@bWtiteToReg,0) <> 0  
  begin  
    select @CurrDate = dbo.f_TruncDate(GetDate())  
      
    exec sp_depRecalcFromDay  @CurrDate, 1      
  end  
      
  set nocount off  
end  
