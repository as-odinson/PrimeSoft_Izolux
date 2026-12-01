if object_id('v_WriteMater_Task_IZO', 'V') is not null
  drop view v_WriteMater_Task_IZO
go

create view v_WriteMater_Task_IZO  
as  
select  
  round(sum(MaterUse         * Project.nCount), 4) as MaterUse,  
  round(sum(MaterUseFactCoef * Project.nCount), 4) as MaterUseFactCoef,  
  round(sum(MaterUse0        * Project.nCount), 4) as MaterUse0,  
  sum(MaterUse * Project.nCount * Material.Price) as MaterUsePrice,  
  NDS.NDS                                         as Tax_Rate,  
  
  IsNull(rest1.PriceUnit, 0)                      as PriceUnit0,  
  IsNull(rest2.PriceNDSUnit, 0)                   as PriceUnit2,  
  
  Type.Name                                       as MaterType,  
  Material.idType,  
  Material.Name                                   as MaterName,  
  Material.Art                                    as MaterArt,  
  Material.ID                                     as idMaterial,  
  Material.Coef                                   as MaterialCoef,  
  Unit.Name                                       as UnitName,  
  Task.AccountNum,  
  Task.Num                                        as TaskNum,  
  Task.ID                                         as idTask,  
  Task.DateComplite,  
  IsNull(Client.Name, '')                         as ClientName,  
  IsNull(CF.d_iNum, -1)                           as RoundDigit,  
  case   
    when Task.idDepotSubDivision = 1 then 1  
    when Task.idDepotSubDivision = 2 then 11  
    else 1  
  end                                             as idDepName_Used,  
  (  
      stuff((  
          select distinct ', ' + cast(t2.AccountNum as varchar(20))  
          from Task t2  
          inner join Project p2 on p2.idTask = t2.ID  
          inner join WriteMater wm2 on wm2.idProject = p2.ID  
          where t2.idClient = Task.idClient  
            and t2.ID in (  
                select distinct Task.ID  
                from WriteMater wm  
                inner join Project p on wm.idProject = p.ID  
                where p.idTask = Task.ID  
            )  
          for xml path(''), type  
      ).value('.', 'nvarchar(max)'), 1, 2, '')  
      + ' клиента ' + isnull(Client.Name, '')  
  ) as HeaderString  
from  
  WriteMater  
  inner join Material            on WriteMater.idMaterial = Material.ID    
  inner join Project             on WriteMater.idProject  = Project.ID  
  inner join Task                on Project.idTask        = Task.ID  
  left  join Unit                on Material.idUnit       = Unit.ID  
  left  join Client              on Task.idClient         = Client.ID  
  left  join NDS                 on NDS.ID                = Task.idNDS  
  left  join Type                on Material.idType       = Type.ID  
  left  join Config CF           on CF.Name               = 'ReportRoundDigit'  
  
  outer apply (  
    select PriceUnit   
    from dbo.f_GetRestTMC_DepName(Task.Date,   
                                  case   
                                    when Task.idDepotSubDivision = 1 then 1  
                                    when Task.idDepotSubDivision = 2 then 11  
                                    else 1  
                                  end,   
                                  1, 0, 0)   
    where idMaterial = Material.ID  
  ) rest1  
  outer apply (  
    select PriceNDSUnit   
    from dbo.f_GetRestTMC_DepName(Task.Date,   
                                  case   
                                    when Task.idDepotSubDivision = 1 then 1  
                                    when Task.idDepotSubDivision = 2 then 11  
                                    else 1  
                                  end,   
                                  0, 1, 0)   
    where idMaterial = Material.ID  
  ) rest2  
group by  
  Type.Name,  
  Material.idType,  
  Material.Name,  
  Material.Art,  
  Material.ID,  
  Material.Coef,  
  Unit.Name,  
  Task.AccountNum,  
  Task.Num,  
  Task.ID,  
  Task.idClient,  
  Task.DateComplite,  
  IsNull(Client.Name, ''),  
  IsNull(CF.d_iNum, -1),  
  NDS.NDS,  
  rest1.PriceUnit,  
  rest2.PriceNDSUnit,  
  Task.idDepotSubDivision
go
