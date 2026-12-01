-- При импорте ищем заказчика только среди записей типа 'Клиент'.

alter trigger T_UPD_w_ImportTask on w_ImportTask instead of update
as
begin
  declare @idClient           int,
          @idSeller           int,
          @idConsumer         int,
          @idCalcPriceMethod  int,
          @idPackingSettings  int,
          @nTypeCalcPrice     int,
          @PyramidLoadType    int,
          @ConsumerName       varchar(255),
          @Priority           int,
          @idTripDirect       int,          -- Направление.
          @idDepotSubDivision int,
          @idTaskType         int,
          @TaskNew_bSetDateGiveManufact int, --[SE] Присваивать дату производства нового заказа
          @idTaskTypeFromTask int,  -- Значение idTaskType из заказа
          @sLabelCodeForTask  varchar(128),
          @sClientnameInserted varchar(1024)

  select @idClient          = Client.ID,
         @idCalcPriceMethod = Client.idCalcPriceMethod,
         @nTypeCalcPrice    = Client.nTypeCalcPrice
  from Inserted, Client where rtrim(ltrim(Inserted.Client)) = rtrim(ltrim(case when IsNull(Client.NameFull, '') != '' then Client.NameFull else IsNull(Client.Name, '') end)) and Client.Type = 4

  -- Если не нашли клиента по NameFull, поищем по Name
  if isnull(@idClient, 0) = 0
    select @idClient           = Client.ID,
           @idCalcPriceMethod  = Client.idCalcPriceMethod,
           @nTypeCalcPrice     = Client.nTypeCalcPrice
    from Inserted, Client where rtrim(ltrim(Inserted.Client)) = rtrim(ltrim(IsNull(Client.Name, ''))) and Client.Type = 4

  /*
  if @idClient is null  --Если клиент ошибочный - берем первый попавшийся
  begin
    select top 1
      @idClient = Client.ID,
      @idCalcPriceMethod =  Client.idCalcPriceMethod,
      @nTypeCalcPrice    =  Client.nTypeCalcPrice
    from Client where client.type = 4
  end
  */
  -- 110309 [SB] Брать первого попавшегося не хорошо. Уж лучше вообще тогда его не проставлять. Но мы сделаем ещё умнее.
  --             Если в настройке стоит галка "Добавлять новых клиентов при импорте", то добавим, иначе NULL.
  if @idClient is NULL
  begin
    declare @bAddNewClient int
    select  @bAddNewClient = count(*) from Config where Name = 'bAddNewClient' and d_iNum = 1

    if @bAddNewClient != 0
    begin
      select top 1
        @Priority          = Priority,
        @idCalcPriceMethod = idCalcPriceMethod,
        @nTypeCalcPrice    = nTypeCalcPrice
      from Client where Type = 4

      insert into Client(Name,    idCalcPriceMethod,  nTypeCalcPrice,  Priority, Type)
      select top 1       Client, @idCalcPriceMethod, @nTypeCalcPrice, @Priority, 4 from inserted
      select @idClient = scope_identity()
    end
  end

  if IsNull(@idClient, 0) != 0
    select @idTripDirect = case when IsNull(DA.idTripDirect, 0) = 0 then IsNull(C.idTripDirect, 0) else DA.idTripDirect end
    from Client C
      left join (select top 1 idClient, idTripDirect from DeliveryAddress order by bDef desc) as DA on DA.idClient = C.ID
    where C.ID = @idClient

  select top 1
    @idSeller = Client.ID
  from
    Inserted, Client
  where
    rtrim(ltrim(Inserted.Seller)) in(rtrim(ltrim(IsNull(Client.NameFull, ''))), rtrim(ltrim(IsNull(Client.Name, ''))))
    and Client.Type = 1
  order by
    IsNull(bDef, 0) desc

  select top 1
    @idConsumer          = Client.ID,
    @ConsumerName        = rtrim(ltrim(Inserted.Consumer)),
    @sLabelCodeForTask   = LabelCode,
    @sClientnameInserted = Client
  from
    Inserted left join Client on rtrim(ltrim(Inserted.Consumer)) = rtrim(ltrim(case when IsNull(Client.NameFull, '') != '' then Client.NameFull else IsNull(Client.Name, '') end))

  -- Если не нашли потребителя по NameFull, поищем по Name
  if IsNull(@idConsumer, 0) = 0
    select top 1
      @idConsumer   = Client.ID,
      @ConsumerName = rtrim(ltrim(Inserted.Consumer))
    from
      Inserted left join Client on rtrim(ltrim(Inserted.Consumer)) = rtrim(ltrim(IsNull(Client.Name, '')))

  if IsNull(@idConsumer, 0) = 0 --Если потребитель ошибочный - то введем его (тип 8)
     and IsNull(@ConsumerName, '') != ''  -- 081007 [SB] Добавляем только адекватных консьюмеров!
  begin
    insert into Client([Name], [Type]) values(@ConsumerName, 8)
    select top 1 @idConsumer = Client.ID from Client where  rtrim(ltrim(case when IsNull(Client.NameFull, '') != '' then Client.NameFull else IsNull(Client.Name, '') end)) = @ConsumerName
  end

  select @idTaskTypeFromTask = IsNull(idTaskType, 1) from Task, Inserted where Task.ID = Inserted.ID

  select
    @PyramidLoadType    = PyramidLoadType,
    @idPackingSettings  = idPackingSettings,
    @idDepotSubDivision = Client.idDepotSubDivision,
    @idTaskType         = case when IsNull(Client.idTaskType, 0) = 0 then @idTaskTypeFromTask
                               else Client.idTaskType
                          end
  from
    Client
  where
    ID = @idClient

  if IsNull(@idDepotSubDivision, -1) = -1
    select @idDepotSubDivision = ID from DepotSubDivision where IsNull(bDefault, 0) != 0

  select  @TaskNew_bSetDateGiveManufact = count(*) from Config where Name = 'TaskNew_bSetDateGiveManufact' and d_iNum = 1

  -- Код этикетки ищем тут
  declare @nLabelSubType int
  
  if ltrim(rtrim(isNull(@sClientnameInserted, ''))) = ''
  begin
    select @nLabelSubType = nSubType from LabelSubType where Code = @sLabelCodeForTask
  end
  else
  begin
    select @nLabelSubType = nSubType from LabelSubType where Code = @sLabelCodeForTask and idClient = @idClient
  end
 
  -- код этикетки нашли

  update Task
  set
    Rebate             = 1,
    ScriptMethod       = 1,
    AccountNum         = Inserted.TaskNum,
    idSeller           = @idSeller,
    idShipper          = @idSeller,
    idClient           = @idClient,
    idConsumer         = IsNull(@idConsumer, 0),
    idConsignee        = @idClient,
    Date               = Inserted.Date,
    DateComplite       = Inserted.DateComplite,
    DateDelivery       = Inserted.DateDelivery,
    DateGiveManufact   = case @TaskNew_bSetDateGiveManufact
                           when 0 then null           --[SE] Но иногда ее не проставляем
                           else
						                 case when IsNull (Inserted.DateGiveManufact, 0) > 0
							                    then Inserted.DateGiveManufact  -- Если есть дата производства,  то его проставим   
								                  else Inserted.DateComplite     -- Еслим нет- тогда дату готовности
                             end 
                         end,
    idCalcPriceMethod  = @idCalcPriceMethod,
    PyramidLoadType    = @PyramidLoadType,
    idPackingSettings  = @idPackingSettings,
    CalcType           = dbo.f_getCalcType(),
    nTypeCalcPrice     = @nTypeCalcPrice,
    idTripDirect       = IsNull(@idTripDirect, 0),
    idDepotSubDivision = IsNull(@idDepotSubDivision, 0),
    idTaskType         = IsNull(@idTaskType, @idTaskTypeFromTask),
    nLabelSubType      = isNull(@nLabelSubType, 0)
  from
    Inserted, Task
  where
    Task.ID = Inserted.ID
end
