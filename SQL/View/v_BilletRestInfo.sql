if object_id('v_BilletRestInfo', 'V') is not null
  drop view v_BilletRestInfo
go

create view dbo.v_BilletRestInfo  
as  
select  
  BilletRest.*,  
  isnull(Billet.idMaterial, Billet_Alter.idMaterial) as idMaterial,  
  dbo.f_GetBilletRestBarCode(BilletRest.ID) as BarCode_BilletRest,  
  Product.Name  as ProductName,  
  Material.Name as MaterialName,  
  Decor.Name    as DecorName,  
  Decor.Code    as DecorCode,  
    
  isnull(Product.Name, '') + ' ' +  
  ltrim(str(BilletRest.Width)) + 'x' + ltrim(str(BilletRest.Height)) + ' ' +  
  'Декор : ' + ltrim(str(isnull(Decor.Code, ''))) as BilletName,  
  
  ltrim(str(BilletRest.Width)) + ' x ' + ltrim(str(BilletRest.Height)) + ' х ' +   
  isnull(Product.Name, '') as BilletName_Size,  
  
  ltrim(str(Billet.Width)) + ' x ' + ltrim(str(Billet.Height)) + ' х ' +   
  isnull(Product.Name, '') as Billet_Size,  
  Product.Thickness,
  STM_Source.Name as STM_Source_Name
  
from   
  BilletRest left join Product  on Product.ID  = BilletRest.idProduct_Glass   
  
             /**/   
             left join   
             (  
                select    
                  Billet.idGlass,  
                  Billet.idDecor,  
                  max(Billet.idMaterial) as idMaterial  
                from  
                  Billet  
                group by  
                  Billet.idGlass,  
                  Billet.idDecor    
               
             ) Billet_Alter     on Billet_Alter.idGlass = BilletRest.idProduct_Glass and  
                                   Billet_Alter.idDecor = BilletRest.idDecor    
             /**/  
               
             left join Billet   on Billet.ID   = BilletRest.idBillet        
             left join Material on Material.ID = Billet.idMaterial  
             left join Decor    on Decor.ID    = BilletRest.idDecor    
             left join Cutting       C_Source on C_Source.ID   = BilletRest.idCutting_Source   
             left join SawTaskMain STM_Source on STM_Source.ID = C_Source.idSawTaskMain 

go

