  if object_id(N'dbo.v_ClientOnPyramidOut', N'V') is not null
  drop view dbo.v_ClientOnPyramidOut
go   
-- [AO] Клиенты на транспортной пирамиде    
CREATE view v_ClientOnPyramidOut    
as   
with cte as    
(    
  select distinct                                                             
    PO.ID,                                                                    
    PC.ClientName,     
    PC.guidClient,     
    PC.idPyramidCompleted,                                                    
    PC.guidShip,                                                              
    PC.idTask,   
	PC.idDepotSubDivision_Shipper,
    NULL as idClientOnPyramidOut,    
    NULL as bExist    
  from PyramidOut PO                                                          
  left join                                                                   
  (                                                                           
    select                                                                    
      C.Name as ClientName,   
      PC.ID  as idPyramidCompleted,                                           
      PC.guidShip,                                                            
      C.GUID as guidClient,                                                   
      T.ID   as idTask,  
	  coalesce(T.idDepotSubDivision_Shipper,0) as idDepotSubDivision_Shipper,
      PC.TimePyramid,                                                         
      PC.idPyramidOut    
    from PyramidCompleted PC                                                  
    inner join BarCode    B          on PC.ID = B.idPyramidCompleted          
    inner join Project    P          on P.ID  = B.idProject                   
    inner join Task       T          on T.ID  = P.idTask                      
    left  join Client     C           on C.ID  = T.idClient    
    left  join ClientOnPyramidOut CPO on C.GUID          = CPO.guidClient         and    
                                         PC.ID           = CPO.idPyramidCompleted and    
                                         PC.idPyramidOut = CPO.idPyramidOut    
    where IsNull(CPO.bExist, 0) != 1    
  ) PC on PC.idPyramidOut = PO.ID and                                         
          PC.guidShip     = PO.guidShip_Last    
  union all    
  select     
    CPO.idPyramidOut as ID,    
    Client.Name      as ClientName,  
    CPO.guidClient,    
    CPO.idPyramidCompleted,    
    NULL as guidShip,    
    NULL as idTask,   
	0 as idDepotSubDivision_Shipper,
    CPO.ID as idClientOnPyramidOut,    
    CPO.bExist          
  from  ClientOnPyramidOut CPO    
  left join Client on CPO.guidClient   = Client.GUID          
  where IsNull(CPO.idPyramidCompleted, 0) = 0 and    
        IsNull(CPO.bExist, 0)            != 1     
)    
    
select * from cte    
where     
 idPyramidCompleted   is not null or    
 idClientOnPyramidOut is not null 
go
