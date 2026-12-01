if object_id(N'dbo.w_TaskMaterComing_IZO', N'V') is not null
  drop view dbo.w_TaskMaterComing_IZO
go

-- Сгруппированные материалы для расходной накладной ИЗО
create view dbo.w_TaskMaterComing_IZO
as
select
  DT.DocDate,
  DT.idDepDocType,
  DT.NumInvoice,
  max(DT.Commentary) as Commentary,

  case
    when len(isnull(DT.NumInvoice, '')) <> 0 then 1
    else 0
  end as bNumInvoiceSet,

  T.AccountNum as TaskAccountNum,
  DB.Name      as DepNameDebet,
  C.ID         as idClient,

  (select top 1 Name from Client where Type = 1) as SellerNameLong,

  M.Name as MaterName,
  M.Art  as MaterArt,
  U.Name as UnitName,

  sum(isnull(DTM.dCount, 0))  as dCount,
  max(DTM.PriceUnit)          as PriceUnit,
  sum(isnull(DTM.PriceSum, 0)) as PriceSum,

  sum(sum(isnull(DTM.PriceSum, 0))) over
  (
    partition by
      DT.DocDate,
      DT.idDepDocType,
      DT.NumInvoice,
      DT.idTask,
      DT.is1,
      DT.idDepName_Debet,
      DT.idClient,
      DT.idClient_Task
  ) as Price_Sum,

  dbo.f_GetTaskPosCount(DT.idTask) as GPCount,
  dbo.f_GetTaskArea(DT.idTask)     as GPArea,

  case
    when TC.ID is not null then TC.Name
    when CD.ID is not null then CD.Name
    else C.Name
  end as ClientNameResult,
  case
    when DT.is1 = 1 then 0
    else 2
  end as nTypeDepot
from DepTrans DT
  inner join DepTransMater DTM on DTM.idDepTrans = DT.ID
  inner join Material M       on M.ID            = DTM.idMaterial
  left  join Unit U           on U.ID            = M.idUnit
  left  join Client C         on C.ID            = DT.idClient
  left  join Client CD        on CD.ID           = DT.idClient_Task
  left  join DepName DB       on DB.ID           = DT.idDepName_Debet
  left  join Task T           on T.ID             = DT.idTask
  left  join Client TC        on TC.ID            = T.idClient
group by
  DT.DocDate,
  DT.idDepDocType,
  DT.NumInvoice,
  DT.idTask,
  DT.is1,
  DT.idDepName_Debet,
  DT.idClient,
  DT.idClient_Task,
  T.AccountNum,
  DB.Name,
  C.ID,
  C.Name,
  TC.ID,
  TC.Name,
  CD.ID,
  CD.Name,
  M.ID,
  M.Name,
  M.Art,
  U.Name
go
