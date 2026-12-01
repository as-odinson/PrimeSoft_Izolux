if OBJECT_ID('sp_GetInvoiceWriteDateMatch', 'P') is not NULL
  drop procedure dbo.sp_GetInvoiceWriteDateMatch
go

-- Для отчета соответствие дат Счет фактур и дат списания  
create procedure sp_GetInvoiceWriteDateMatch @idSubDivision int, @BegDate datetime, @EndDate datetime  
as  
begin  
  set nocount on  
  
  select  
    @BegDate as BegDate,  
    @EndDate as EndDate,  
    DT.DateInvoice,  
    DT.DocDate,  
    DT.NumInvoice,  
    T.NumCalcFact,
    DT.Num              as DepNum,  
    DT.ID               as idDepTrans,  
    DT.is1,  
    DT.is2,  
    DT.is3,  
    T.TypeOrder,  
    DT.DateWayBill,  
    DT.idParent,  
    T.AccountNum,  
    T.Num,  
    case when DT.is1 = 1   
      then T.DateComplite  
      else T.DateCompliteGP  
    end as DateComplite,  
    D.FactDate,
    C.Name              as ClientName,  
    DN.Name             as DepName,  
    DN.nType,  
    DepotSubDivision.ID as idDepotSubDivision,  
    DT.bWrite,  
    case   
      when DT.bWrite = 0                                         then 'Не проведена'  
      when DT.is1 = 1 and isnull(T.NumCalcFact, '') = ''         then 'не назначена счет фактура'  
      when D.FactDate is null                                    then 'Не назначена дата на заказ'  
      when  cast(D.FactDate as date) != cast(DT.DocDate as date) then 'даты не соответсвуют'  
      else ''  
    end as strState  
  from DepTrans DT  
  inner join DepName DN           on DN.ID                = DT.idDepName_Debet or  
                                     DN.ID                = DT.idDepName_Credit  
  inner join Task    T            on DT.idTask            = T.ID  
  inner join Client  C            on T.idClient           = C.ID  
  inner join DepotSubDivision     on T.idDepotSubDivision = DepotSubDivision.ID  
  outer apply   
  (  
    select FactDate =  
      case   
        when DT.is1 = 1 and isnull(T.NumCalcFact, '') != '' then T.DateComplite  
        when DT.is2 = 1 then T.DateCompliteGP  
      end  
  ) D  
  where   
  (  
    D.FactDate is null  
    or cast(D.FactDate as date) != cast(DT.DocDate as date)  
  ) and  
  DT.DocDate >= @BegDate and 
  DT.DocDate <= @EndDate and  -- Интервал по дате списания  
  DT.is1 = 1 and DT.idDepDocType = 2 and
  isnull(T.NumCalcFact, '') != '' and
  isnull(T.NumCalcFact, '-') != '-' and
  T.TypeOrder         = 0 and  
  DepotSubDivision.ID = @idSubDivision  
  order by is1 desc  
end  