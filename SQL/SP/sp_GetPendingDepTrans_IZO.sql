if OBJECT_ID('sp_GetPendingDepTrans_IZO', 'P') is not NULL
  drop procedure dbo.sp_GetPendingDepTrans_IZO
go

-- Для отчета не списанные заказы на дату    
create procedure dbo.sp_GetPendingDepTrans_IZO @BegDate datetime, @EndDate datetime, @idSubDivision int    
as    
begin    
with cte as  
(  
  select    
    @BegDate            as BegDate,    
    @EndDate            as EndDate,    
    DT.DateInvoice,    
    DT.DocDate,    
    T.NumCalcFact       as NumInvoice,
    DT.DepNum,    
    DT.idParent,    
    DT.is1,
    DT.is2,
    DT.ID,    
    DT.idDepDocType,    
    case
      when IsNull(T.TypeOrder, 0) = 0 or
           IsNull(DT.is1,      0) = 1
             then 1 -- заказ Б: склад 0
             else 2 -- заказ Ч: склад 2
    end                 as iDep,
    T.AccountNum,    
    T.ID                as idTask,
    case
      when IsNull(T.TypeOrder, 0) = 0 then T.DateComplite
      else T.DateCompliteGP
    end                 as DateComplite,
    C.Name              as ClientName,    
        
    DepotSubDivision.ID as idDepotSubDivision,    
    DT.bWrite,    
    case     
      when isnull(DT.idParent, 0) != 0 then    
      case    
        when exists     
        (    
          select 1    
          from DepTransMater DTM    
          where DTM.idDepTrans = DT.ID and isnull(DTM.PriceSum, 0) = 0    
        )                                                     then 'Позиции с нулевой ценой'    
        when DT.bWrite = 0                                    then 'Накладная не проведена'    
        when IsNull(DT.bWrite, 0) = 2 and DT.idDepDocType = 1 then 'Нет списания'    
        else ''    
       end    
      else 'Нет списаний'    
    end as strState    
  from Task T    
  inner join DepotSubDivision   on T.idDepotSubDivision = DepotSubDivision.ID    
  left  join Client  C          on T.idClient           = C.ID                                            
  outer apply    
  (     
    select     
      DateInvoice,    
      DocDate,    
      NumInvoice,    
      Num as DepNum,
      is1,
      is2,
      idParent,    
      ID,    
      idDepDocType,    
      bWrite,    
      bCheck,
      nType
    from DepTrans    
    where
      DepTrans.idTask = T.ID and
      (
        IsNull(DepTrans.idParent, 0) = 0 or
        (IsNull(T.TypeOrder, 0) = 0 and IsNull(DepTrans.is1, 0) = 1) or
        (IsNull(T.TypeOrder, 0) > 0 and IsNull(DepTrans.is2, 0) = 1)
      )
  )  DT    
  where     
    (    
      (
        IsNull(DT.bWrite, 0) != 2 and
        IsNull(DT.nType, 0)  != 4
      ) or
      (   
        DT.idDepDocType = 1 and    
        not exists     
        (    
          select 1    
          from DepTrans DTC
          where
            DTC.idParent = DT.ID and
            (
              (IsNull(T.TypeOrder, 0) = 0 and IsNull(DTC.is1, 0) = 1) or
              (IsNull(T.TypeOrder, 0) > 0 and IsNull(DTC.is2, 0) = 1)
            )
        )    
      )    
    ) and
    (IsNull(T.nState, 0) & 8 = 8 or
    (IsNull(T.TypeOrder, 0) > 0 and IsNull(T.nState, 0) & 128 = 128)) and -- берем те заказы у которых статус отгружен
    DepotSubDivision.ID = @idSubDivision    
)  
-- Забираем все данные  
select *
from cte
where
  DateComplite >= @BegDate and
  DateComplite < DateAdd(day, 1, cast(@EndDate as date))

union all

-- Показываем отсканированные изделия, которые ещё не попали в приход ГП.
-- Суффикс в номере заказа оставляет эту строку отдельной в сводной таблице отчёта.
select
  @BegDate                            as BegDate,
  @EndDate                            as EndDate,
  cast(null as datetime)              as DateInvoice,
  cast(null as datetime)              as DocDate,
  T.NumCalcFact                       as NumInvoice,
  cast(null as int)                   as DepNum,
  cast(null as int)                   as idParent,
  cast(case when T.TypeOrder = 0 then 1 else 0 end as bit) as is1,
  cast(case when T.TypeOrder = 0 then 0 else 1 end as bit) as is2,
  cast(null as int)                   as ID,
  cast(null as int)                   as idDepDocType,
  case when T.TypeOrder = 0 then 1 else 2 end as iDep,
  T.AccountNum + ' (ГП)'               as AccountNum,
  T.ID                                as idTask,
  case
    when T.TypeOrder = 0 then T.DateComplite
    else T.DateCompliteGP
  end                                 as DateComplite,
  C.Name                              as ClientName,
  DSD.ID                              as idDepotSubDivision,
  cast(null as int)                   as bWrite,
  N'ГП: ' + convert(varchar(12), GP.Posted) + '/' +
    convert(varchar(12), GP.Ordered) + N'; не опр. ' +
    convert(varchar(12), GP.MissingScanned) as strState
from Task T
  join Client C on C.ID = T.idClient
  join DepotSubDivision DSD on DSD.ID = T.idDepotSubDivision
  cross apply
  (
    select
      sum(P.nCount) as Ordered,
      sum(isnull(P.nCountManufakted, 0)) as Posted,
      (
        select count(*)
        from Project P2
          join BarCode B on B.idProject = P2.ID
          left join Product PD2 on PD2.ID = P2.idProd
        where
          P2.idTask = T.ID and
          isnull(PD2.Type, 0) <> 4 and
          B.idDepTransPrj is null and
          B.TimeScan is not null and
          B.idPyramidCompleted is not null and
          B.nState & 128 = 128
      ) as MissingScanned
    from Project P
      left join Product PD on PD.ID = P.idProd
    where
      P.idTask = T.ID and
      isnull(PD.Type, 0) <> 4
  ) GP
where
  T.nState & 128 = 128 and
  DSD.ID = @idSubDivision and
  GP.MissingScanned > 0 and
  GP.Posted < GP.Ordered and
  (
    (T.TypeOrder = 0 and T.DateComplite >= @BegDate and
     T.DateComplite < dateadd(day, 1, cast(@EndDate as date))) or
    (T.TypeOrder <> 0 and T.DateCompliteGP >= @BegDate and
     T.DateCompliteGP < dateadd(day, 1, cast(@EndDate as date)))
  )
order by DateComplite
end  
