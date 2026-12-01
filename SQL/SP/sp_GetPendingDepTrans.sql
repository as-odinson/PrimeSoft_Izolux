if OBJECT_ID('sp_GetPendingDepTrans', 'P') is not NULL
  drop procedure dbo.sp_GetPendingDepTrans
go

-- Для отчета не списанные заказы на дату    
create procedure dbo.sp_GetPendingDepTrans @BegDate datetime, @EndDate datetime, @idSubDivision int    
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
    IsNull(T.nState, 0) & 8 = 8   and -- берем те заказы у которых статус отгружен
    DepotSubDivision.ID = @idSubDivision    
)  
-- Забираем все данные  
select *
from cte
where
  DateComplite >= @BegDate and
  DateComplite < DateAdd(day, 1, cast(@EndDate as date))
order by DateComplite
end  


