 if object_id(N'dbo.v_CalcFactList_izo', N'V') is not null
  drop view dbo.v_CalcFactList_izo
go

-- [rp] вью для отчета книга счетов фактур для изолюкса   
create view v_CalcFactList_izo  
as  
select   
  Task.NumCalcFact,  
  Task.AccountNum,    
  Task.iAccountNum,  
  Task.Price,  
  Task.SumNoNDS,  
  Task.SumNDS,  
  Client.Name                                  as ClientName,  
  Task.Date,  
  Task.DateComplite,  
  DepotSubDivision.ID                          as idDepotSubDivision,  
  DepotSubDivision.Name                        as SubDivisionName  
from   
  Task   
  inner join Client           on Task.idClient           = Client.ID  
  left  join DepotSubDivision on Task.idDepotSubDivision = DepotSubDivision.ID  
  left  join Transport        on Task.ID                 = Transport.idTask  
where   
  Task.TypeOrder = 0 and   
  IsNull(Task.NumCalcFact, '-') != '-' and Task.NumCalcFact != ''  
group by  
  Task.NumCalcFact,  
  Task.AccountNum,  
  Task.iAccountNum,  
  Task.Price,  
  Task.SumNoNDS,  
  Task.SumNDS,  
  Client.Name,  
  Task.Date,  
  Task.DateComplite,  
  DepotSubDivision.ID,  
  DepotSubDivision.Name  
go