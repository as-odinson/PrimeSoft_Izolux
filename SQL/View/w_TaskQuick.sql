alter view dbo.w_TaskQuick with view_metadata
as
select
  T.ID,
  T.GUID,
  T.idTaskType as idTaskType,
  T.AccountNum,
  T.AccountNum_Source,
  T.ForAccountNum,
  T.iAccountNum,
  T.Num,
  T.NumCalcFact,
  T.NumCalcFact_Dealer,
  T.PosCount,
  T.Date,
  cast(floor(cast(T.Date as float)) as datetime) as DateShort,
  T.DateGiveManufact,
  T.DateComplite,
  cast(floor(cast(T.DateComplite as float)) as datetime) as DateCompliteShort,
  T.DateCompliteGP,
  T.DateConfirm,
  T.DatePayDoc,
  T.Komission,
  T.Area,
  T.HardArea,
  T.PriceBax,
  T.Rebate,                 -- Коэффициент
  T.Price,
  T.Paid,
  T.SumNoNDS,
  T.SumNDS,
  T.TypeOrder,
  T.Status,
  T.idWhite,
  T.nState,
  T.nReplicState,
  cast(T.CalcType       as int) as CalcType,
  cast(T.nTypeCalcPrice as int) as nTypeCalcPrice,
  T.ScriptMethod,
  T.OrderPay,
  T.GlassPackOrder,
  T.ListGlass,
  case
    when exists
    (
      select 1
      from Project P
      where P.idTask = T.ID
        and
        (
          IsNull(P.bIsArgon1, 0) <> 0
          or IsNull(P.bIsArgon2, 0) <> 0
        )
    )
    and ',' + replace(IsNull(T.ListOperation, ''), ' ', '') + ',' not like '%,Ar,%'
      then
        case
          when IsNull(ltrim(rtrim(T.ListOperation)), '') = '' then 'Ar'
          else T.ListOperation + ',Ar'
        end
    else T.ListOperation
  end as ListOperation,
  T.bCurve,
  T.idClient,
  T.idSeller,
  T.idShipper,
  T.idConsignee,
  T.idClient_Middleman,
  T.idClientBank_Client,
  T.idClientBank_Seller,
  T.idClientBank_Shipper,
  T.idClientBank_Consignee,
  T.idDepotSubDivision,
  case T.nTypeCalcPrice  when 1 then 'по Прайсу'
                         when 2 then 'по Себестоимости'
  end                              as nTypeCalcPriceText,
  T.ComplexText,
  TaskState.Name                        as nStateText,
  IsNull(TaskState.ColorBack, 16777200) as ColorBack,
  TaskState.ColorText,
  T.Commentary,
  T.CommentaryEnd,
  T.CommentaryLabel,
  IsNull(T.Priority, 10)                as Priority,
  T.bPlan,
  T.bSelfDelivery,
  T.PyramidLoadType,                                 -- Тип отгрузки пакетов
  T.idDeliveryAddress    as idDeliveryAddress,       -- ID адреса доставки
  T.idTripDirect         as idTripDirect,            -- ID направления вывоза
  T.DeliveryTimeIndex    as DeliveryTimeIndex,       -- Индекс времени доставки заказа
  T.nAssemblyLine        as nAssemblyLine,           -- Номер сборочной линии, по умолчанию 1.
  case when IsNull(T.QueryCode, '') like ''
       then '99_99_9999'
       else T.QueryCode
       end                         as QueryCode,
  IsNull(T.bDontSaw, 0)            as bDontSaw,
  T.idPackingSettings,
  IsNull(T.idPricePeriod, 0)             as idPricePeriod,
  IsNull(T.idPricePeriodDiscount, 0)     as idPricePeriodDiscount,
  IsNull(T.nStateManuf, 0)               as nStateManuf,
  IsNull(T.bWarranty, 0)                 as bWarranty,
  T.idNDS,
  DA.Name                                as DeliveryAddressName,
  TD.Name                                as TripDirectName,  
  PS.Name                                as PackingSettingsName,
  T.AddressDelivery,
  T.DateDelivery,
  T.DateSawForFilm,
  T.bPackingBox,
  T.DateSetStateToManuf,
  T.TimeSend,
  T.TimeReceive,
  T.TimeSendWait,
  T.bRare,
  T.bWaitReplic,
  T.nLabelSubType,
  T.idPackingType,
  T.idPackingPiramidType,
  T.idDeliveryType,
  T.PriceDelivery,
  T.bPriceDeliveryToM2,
  T.idClientContract,
  T.PricePacking,
  T.CommentPlan,
  IsNull(T.bManufByPayMessage, 0) as bManufByPayMessage,
  T.ManagerFromClient,
  T.OwnCourse,
  T.idClient_Supplier,
  T.idUsers,
  T.idUsers_Manager,
  T.DateApproval,
  T.ListTaskManuf,
  T.onReplication,
  dbo.f_GetClientManufactoryList(T.ID) as ClientManufactoryList,
  case 
    when IsNull(T.idAreaCategory,      0) != 0 then T.idAreaCategory
    when IsNull(Client.idAreaCategory, 0) != 0 then Client.idAreaCategory
    else 0
  end                                 as idAreaCategory,
  ((1 - IsNull(T.Rebate, 1)) * 100.0) as RebatePercent,
  IsNull(T.RebateVal, 0)              as RebateVal,       -- Скидка на заказ
  ((IsNull(T.Rebate, 1) - 1) * 100.0) as PriceAddPercent, -- Наценка на заказ
  IsNull(T.PriceAddVal, 0)            as PriceAddVal,     -- Наценка % на заказ

  T.b1CMustImport,
  -- Прочие данные 
  NDS.NDS,
  
  U.ManagerName as TaskCreator,
  
  TV.Val        as TypeOrderText,
  TV_CT.Val     as CalcTypeText,  
  
  Valute.Name                                      as ValuteName,
  
  DepotSubDivision.ReplicTest,
  DepotSubDivision.NameInterface                   as DepotSubDivisionName,
  
  -- Данные клиентов
  Client.idClient_Parent,
	Client.idUsers_PrimaryManager,  
  IsNull(T.ClientNum, '')                          as ClientNum,  
  IsNull(Client.Name, IsNull(Client.NameFull, '')) as ClientName,
  Client.Debt0,
  Client.Debt1,
  Client.Debt2,
    
  IsNull(CM.Name, '')                              as ClientManufactory_Name,
  
  Consumer.Name                                    as ConsumerName,
  
  IsNull(Seller.NameInterface, Seller.Name)        as SellerName,
  
  Consignee.Name                                   as ConsigneeName,
  
  IsNull(Shipper.NameInterface, Shipper.Name)      as ShipperName,
  
  isNull(TV_TO.Val, 'не указана')                  as TypeOplText,
  isNull(T.TypeOpl, 0)                             as TypeOpl,
  Middleman.Name                                   as MiddlemanName,

  IsNull(Supplier.NameInterface, Supplier.Name)    as SupplierName,

  DepotSubDivision.bSharedDepotSubDivision,
  	
  T.idTask_Parent,
  IsNull(T_Parent.AccountNum, '')                 as TaskParentName,

  case when ImportExcess.ID is null then 0 else 1 end as bImportExcess,
  S.Name                 as SealantName,
  IsNull(T.idSealant, 0) as idSealant,
  T.A_NumCalcFact
from
  Task T
  left  join NDS              on NDS.ID        = T.idNDS
  left  join Client           on T.idClient    = Client.ID
  left  join Client Consumer  on T.idConsumer  = Consumer.ID
  left  join Client Seller    on T.idSeller    = Seller.ID
  left  join Client Consignee on T.idConsignee = Consignee.ID
  left  join Client Shipper   on T.idShipper   = Shipper.ID
  left  join Client Middleman on T.idClient_Middleman = Middleman.ID
  left  join Client Supplier  on T.idClient_Supplier  = Supplier.ID
  left  join Task   T_Parent  on T.idTask_Parent      = T_Parent.ID
  left  join Valute           on T.idValute    = Valute.ID
  left  join DepotSubDivision        on DepotSubDivision.ID = T.idDepotSubDivision
  left  join Users U                 on U.ID                = T.idUsers
  left  join ClientManufactory CM    on CM.ID               = T.idClientManufactory
  left  join TypeValues        TV    on TV.idRes    = T.TypeOrder and TV.idPropType    = 4 --(select PropType.ID from PropType where PropType.Name = 'TaskWhite')
  left  join TypeValues        TV_CT on TV_CT.idRes = T.CalcType  and TV_CT.idPropType = 8 --(select PropType.ID from PropType where PropType.Name = 'CalcType')
  left  join TypeValues        TV_TO on TV_TO.idRes = T.TypeOpl   and TV_TO.idPropType = 33 --(select PropType.ID from PropType where PropType.Name = 'TypeOpl')
  left  join Sealant S               on T.idSealant = S.ID
  left  join DeliveryAddress   DA    on DA.ID = T.idDeliveryAddress
  left  join TripDirect        TD    on TD.ID = T.idTripDirect
  left  join PackingSettings   PS    on PS.ID = T.idPackingSettings
  outer apply 
  (
    select top 1 *                              -- Выбираем первый подходящий статус из TaskState по битовой маске nState,
    from TaskState                              
    where T.nState & TaskState.ID = TaskState.ID
    order by TaskState.nOrder                   -- учитывая приоритет по nOrder
  ) as TaskState

  outer apply 
  (
    select top 1 ImportExcess.ID
    from ImportExcess
    where T.ID = ImportExcess.idTask and isnull(ImportExcess.bProceed, 0) = 0
  ) as ImportExcess

