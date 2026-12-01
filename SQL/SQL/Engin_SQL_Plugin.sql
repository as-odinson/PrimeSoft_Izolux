/*
  Update: Engin_SQL_Plugin
  Generated: 01.12.2026 09:38:50
  Generator: Engine_Auto.vbs
*/

set nocount on
go

/* ============================================================
   Tables
   ============================================================ */


print convert(varchar, getdate(), 20) + ' : start Tables\OperatoGroup.sql'
go

-- ============================================================
-- File: Tables\OperatoGroup.sql
-- ============================================================
if object_id('dbo.OperatorGroup', 'U') is null
begin
    create table OperatorGroup
    (
        ID int identity(1,1) primary key,
        idOperatorBrigadier int null,
        Name nvarchar(100)
    )
end
go

if object_id('dbo.OperatorGroupItem', 'U') is null
begin
    create table OperatorGroupItem
    (
        ID int identity(1,1) primary key,

        idOperatorGroup int not null,
        idOperator int not null,

        Coef float not null
    )
end
go

if col_length('dbo.OperatorGroup', 'idSectorManufact') is null
  alter table dbo.OperatorGroup add idSectorManufact int null
go

if exists (select top 1 idSectorManufact from OperatorGroup order by idSectorManufact desc)
begin
  update OperatorGroup set idSectorManufact = 1 where Name in ('Резка1', 'Резка2')
  update OperatorGroup set idSectorManufact = 4 where Name in ('Закалка1', 'Закалка2')
  update OperatorGroup set idSectorManufact = 6 where Name in ('Лисик', 'Вондек')
end

--insert into OperatorGroup (Name, idOperatorBrigadier)
--values
--('Закалка1', 5),
--('Закалка2', 12),
--('Резка1', 2),
--('Резка2', 23),
--('Рамка', 26),
--('Отгрузка', 8),
--('Вондек', 26),
--('Лисик', 26)



--select *
--from Operator
--where Name like '%Британ%'
--   or Name like '%Абдулазизов%'
--   or Name like '%Азамов%'
--   or Name like '%Ахмадалиев%'

--select * from OperatorGroup
--update OperatorGroup set  idOperatorBrigadier = -11 where ID = 7

--insert into OperatorGroupItem(idOperatorGroup, idOperator, Coef)
--values
--(1, 5, 11.5),
--(1, 16, 10.0),
--(1, 17, 10.0),
--(1, 11, 11.5),

--(2, 6, 10.0),
--(2, 10, 10.0),
--(2, 18, 11.5),
--(2, 12, 11.5),

--(3, 2, 3.9),
--(3, 19, 2.7),
--(3, 20, 2.7),
--(3, 21, 2.7),

--(4, 4, 3.2),
--(4, 22, 2.8),
--(4, 23, 3.2),
--(4, 24, 2.8),

--(5, 25, 1.15),
--(5, 26, 1.2),
--(5, 27, 1.15),

--(6, 7, 3.3),
--(6, 8, 4.0),
--(6, 28, 2.0),
--(6, 29, 2.0),

--(5, -1, 8.0),
--(5, 30, 6.0),
--(5, 31, 6.0),
--(5, 13, 8.0),

--(5, 32, 7.0),
--(5, 33, 6.0),
--(5, 34, 5.0),

--(5, 1, 7.0),
--(5, 35, 5.0),
--(5, 36, 5.0),
--(5, 37, 7.0)

go
print convert(varchar, getdate(), 20) + ' : finish Tables\OperatoGroup.sql'
go

print convert(varchar, getdate(), 20) + ' : start Tables\ScanHistory.sql'
go

-- ============================================================
-- File: Tables\ScanHistory.sql
-- ============================================================
--Types
      --e_type_unknow  = 0, // неизвестный
      --e_type_oper    = 1, // оператор
      --e_type_pyramid = 2, // пирамида
      --e_type_barcode = 3, // СП
      --e_type_ship    = 4 // отгрузка

 if object_id('dbo.ScanHistory', 'U') is null
begin
    create table ScanHistory
    (
      ID bigint identity(1,1) not null,
      idOperator int not null,
      BarCode nvarchar(100) not null,
      Type int not null,
      Message nvarchar(500) null,
      DateScan datetime not null constraint DF_ScanHistory_DateScan default(getdate()),
      constraint PK_ScanHistory primary key clustered (ID)
    )
end
go

go
print convert(varchar, getdate(), 20) + ' : finish Tables\ScanHistory.sql'
go

print convert(varchar, getdate(), 20) + ' : start Tables\UserGroupCatalogueRight.sql'
go

-- ============================================================
-- File: Tables\UserGroupCatalogueRight.sql
-- ============================================================
if object_id('dbo.UserGroupCatalogueRight', 'U') is null
begin
  create table dbo.UserGroupCatalogueRight
  (
    idUserGroup int not null,
    idCatalogue int not null,
    bDenyShow bit null,
    bDenyEdit bit null
  )
end
go


go
print convert(varchar, getdate(), 20) + ' : finish Tables\UserGroupCatalogueRight.sql'
go

print convert(varchar, getdate(), 20) + ' : start Tables\UserGroupPermission.sql'
go

-- ============================================================
-- File: Tables\UserGroupPermission.sql
-- ============================================================
if object_id('dbo.UserGroupPermission', 'U') is null
begin
  create table dbo.UserGroupPermission
  (
    idUserGroup int not null primary key,

    TypeOrder0 bit null,
    TypeOrder1 bit null,
    TypeOrder2 bit null,

    bSecurity bit null,
    bPlanSetter bit null,
    bOptionsEdit bit null,
    bTaskAdd bit null,
    bTaskDelete bit null,
    bTaskProcessedDelete bit null,
    bTaskReopen bit null,
    bPositionEdit bit null,
    bTaskPlan bit null,
    bDateManufactEdit bit null,
    bToSaw bit null,
    bExportGPS bit null,
    bTaskReady bit null,
    bUserEdit bit null,

    bLockedTaskEdit bit null,
    bShippedTaskEdit bit null,
    bCreditEdit bit null,
    bFireClientOverdraftTask bit null,
    bManualMaterEdit bit null,
    bOpenOpenedBySomeoneDoc bit null,
    bAllowEditPaidTaskProperty bit null,
    bPreManufaktTask_Edit bit null,

    bShipLock bit null,
    bShipUnlock bit null,
    bAllowIgnoreDayLimitSP bit null,
    bWagesEdit bit null,
    bSetProcessComplete bit null,
    bClearProcessComplete bit null,

    bSetFactReject bit null,
    bRecalcTimeGlassProcSaw bit null,
    bIgnoreErrorParseFormule bit null,
    bChangeAddDepartment bit null,
    bEnableDelFreeZone bit null,
    bViewAnotherTask bit null,
    bShowAnotherTask bit null,
    bCanSavePlot bit null
  )
end
go



go
print convert(varchar, getdate(), 20) + ' : finish Tables\UserGroupPermission.sql'
go

print convert(varchar, getdate(), 20) + ' : start Tables\UserGroupReportList.sql'
go

-- ============================================================
-- File: Tables\UserGroupReportList.sql
-- ============================================================
if object_id('dbo.UserGroupReportList', 'U') is null
begin
  create table dbo.UserGroupReportList
  (
    idUserGroup int not null,
    idReport int not null,

    ReportStatusDeny bit not null default 0,
  )
end
go

if columnproperty(object_id('UserGroupReportList'), 'ReportStatusGrant', 'IsComputed') is null
begin
  alter table UserGroupReportList add 
   ReportStatusGrant bit not null default 0
end
go


go
print convert(varchar, getdate(), 20) + ' : finish Tables\UserGroupReportList.sql'
go

print convert(varchar, getdate(), 20) + ' : start Tables\UserGroupReportPolicy.sql'
go

-- ============================================================
-- File: Tables\UserGroupReportPolicy.sql
-- ============================================================
-- Optional report synchronization; absence of a row means disabled
IF OBJECT_ID(N'dbo.UserGroupReportPolicy', N'U') IS NULL
BEGIN
  CREATE TABLE dbo.UserGroupReportPolicy
  (
    idUserGroup int NOT NULL PRIMARY KEY,
    bSyncReports bit NOT NULL DEFAULT (0),
    CONSTRAINT FK_UserGroupReportPolicy_Group FOREIGN KEY (idUserGroup)
      REFERENCES dbo.UserGroups(ID) ON DELETE CASCADE
  );
END;


go
print convert(varchar, getdate(), 20) + ' : finish Tables\UserGroupReportPolicy.sql'
go

print convert(varchar, getdate(), 20) + ' : start Tables\UserGroupRestrictColumn.sql'
go

-- ============================================================
-- File: Tables\UserGroupRestrictColumn.sql
-- ============================================================
if object_id('dbo.UserGroupRestrictColumn', 'U') is null
begin
  create table dbo.UserGroupRestrictColumn
  (
    idUserGroup int not null,
    idColumn int not null,

    bVisible bit null,
    bEdit bit null,
    bEdit_ToManufakt bit null,
    CaptionUser varchar(255) null,
    Num int null,
    nFormatCell int null,
  )
end
go

go
print convert(varchar, getdate(), 20) + ' : finish Tables\UserGroupRestrictColumn.sql'
go

print convert(varchar, getdate(), 20) + ' : start Tables\UserGroups.sql'
go

-- ============================================================
-- File: Tables\UserGroups.sql
-- ============================================================
if object_id('dbo.UserGroups', 'U') is null
begin
   create table UserGroups
   (
       ID int identity(1,1) primary key,
       Name varchar(128) not null,
       Commentary varchar(512) null
   )
end
go


go
print convert(varchar, getdate(), 20) + ' : finish Tables\UserGroups.sql'
go

print convert(varchar, getdate(), 20) + ' : start Tables\UserSettingsHistory.sql'
go

-- ============================================================
-- File: Tables\UserSettingsHistory.sql
-- ============================================================
-- Run in the intended database before deploying the updated UserSettings page.
-- No existing permissions or group memberships are changed.
SET XACT_ABORT ON;
BEGIN TRANSACTION;
IF OBJECT_ID(N'dbo.UserSettingsHistory', N'U') IS NULL
BEGIN
  CREATE TABLE dbo.UserSettingsHistory
  (
    ID bigint IDENTITY(1,1) NOT NULL PRIMARY KEY,
    idUser int NOT NULL,
    CreatedAt datetime2(3) NOT NULL DEFAULT SYSDATETIME(),
    Reason nvarchar(200) NOT NULL,
    Payload nvarchar(max) NOT NULL
  );
  CREATE INDEX IX_UserSettingsHistory_User ON dbo.UserSettingsHistory(idUser, ID DESC);
END;
COMMIT;


go
print convert(varchar, getdate(), 20) + ' : finish Tables\UserSettingsHistory.sql'
go

print convert(varchar, getdate(), 20) + ' : start Tables\WorkplaceProduction.sql'
go

-- ============================================================
-- File: Tables\WorkplaceProduction.sql
-- ============================================================
if object_id('dbo.ProductionWorkSession', 'U') is null
begin
  create table dbo.ProductionWorkSession
  (
    ID int identity(1,1) primary key,
    DateWork datetime not null,
    idSectorManufact int not null,
    idOperatorGroup int null,
    idBrigadier int null,
    idOperator int null,
    IsSinglePerson bit not null constraint DF_ProductionWorkSession_IsSinglePerson default(0),
    IsActive bit not null constraint DF_ProductionWorkSession_IsActive default(1),
    CreatedAt datetime not null constraint DF_ProductionWorkSession_CreatedAt default(getdate()),
    HostName varchar(128) null
  )
end
go

if not exists (select 1 from sys.indexes where object_id = object_id('dbo.ProductionWorkSession') and name = 'IX_ProductionWorkSession_Date_Sector_Active')
  create index IX_ProductionWorkSession_Date_Sector_Active
    on dbo.ProductionWorkSession(DateWork, idSectorManufact, IsActive)
go



go
print convert(varchar, getdate(), 20) + ' : finish Tables\WorkplaceProduction.sql'
go

/* ============================================================
   Update
   ============================================================ */


print convert(varchar, getdate(), 20) + ' : start Update\ReportList.sql'
go

-- ============================================================
-- File: Update\ReportList.sql
-- ============================================================
-- 1 - Заказы
-- 2 - Отгрузка
-- 8 - Раскрой

exec sp_Rep     1, 21,   2,   'CostDeliv_IZO',                     'Стоимость доставки', '', 0, '', '', '', 3, 0, 0
exec sp_Rep     1, 81,   2,   'ProductionLoadManager_IZO',         'Загрузка производства ИЗО', '', 0, '', '', '', 3, 0, 0
exec sp_RepS    1, -10,  2,   'ProductionLoad_IZO',                'Загрузка производства ИЗО', ''
exec sp_Rep     1, -11,  2,   'ProductionWorkPlan_IZO',            'План работ производства',   '', 0, '', '', '', 3, 0, 0
exec sp_Rep     1,  11,  2,   'AreaFilmByClients',                 'Расход пленки',   '', 0, '', '', '', 3, 0, 0
exec sp_Rep     1,  11,  2,   'RasSegmentsByClient',               'Отчет по раскладке сегменты',   '', 0, '', '', '', 3, 0, 0
exec sp_Rep     1,  54,  2,   'PricePeriodByClient',               'Основыне цены по клиентно',   '', 0, '', '', '', 3, 0, 0
exec sp_RepS    1, -12,  2,   'ProductionPlanLoad_IZO',            'План загрузки производства ИЗО', ''
exec sp_Rep     1, -10,  2,   'ClientProduction_ByDateTypeGP',     'Объем производства по датам (по видам СП)',   '', 0, '', '', '', 3, 0, 0

exec sp_Rep     1, 92, 2,   'StatReport_TRIPLEX_GLASS_IZO',      'Статистика по закаленному триплексу', '', 0, '', '', '', 3, 0, 0

exec sp_RepS    1, 2, 0,    'RejectActShip_IZO',                 'Рекламация Выбраковка'
exec sp_RepS    8, 1, 0,    'SawTask_Statistic',                 'Статистика по раскроям ИЗО',                        '', 0, '', ''
exec sp_RepS    8,  300, 0, 'ArgonCams_IZO',                     'Камеры с аргоном ИЗО',                              '', 0, '', ''
exec sp_RepS    8,  302, 0, 'ProductionLoadByPeriod_IZO',        'Загрузка производства по дням',                     '', 0, '', ''

exec sp_Rep     8, 20, 0,  'SawManufAndShip_IZO_NEW',           'Проверка изготовления и вывоза продукции', '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 20, 0,  'OutputOverPeriod',                  'Выработка за период', '', 0, '', '', '', 3, 0, 0
exec sp_RepS    8, 21, 0,  'GlassWasteByProduction',            'Процент отхода по продукции за перод',     '', 0, '', ''
exec sp_Rep     8, 22, 0,  'ProductionLoad_IZO',                'Загрузка производства ИЗО',                    '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 23, 0,  'SawManufAndShip_IZO',               'Проверка изготовления и вывоза продукции (с фильтром)', '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 23, 0,  'SawTaskWorkBySector',               'Готовность продукции', '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 24, 0,  'SawTaskCutTemperStatus',            'Готовность резки и закалки', '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 25, 0,  'SawTaskUseGlass',                   'Частота использования стекла в раскроях', '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 26, 0,  'ProductionWorkPlan_IZO',            'План работ производства',                    '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 27, 0,  'SawTaskWorkBySectorUE',             'Расчёт зарплаты', '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 28, 0,  'SawTaskWorkShipmentUE',             'Расчёт зарплаты (отгрузка)', '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 29, 0,  'SawTaskWorkByAssemblyLine',         'Готовность по линиям', '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 30, 0,  'SawTaskWorkBySectorUE_Grouped',     'Расчёт зарплаты за период', '', 0, '', '', '', 3, 0, 0


exec sp_Rep      8, 20, 0,  'SawGlassStatistics_IZO',           'Раскрой стекла', '', 0, '', '', '', 3, 0, 0
exec sp_RepS     8, 311, 0, 'SawTaskUE_Period_Detail_Cut_IZO', 'Расчёт зарплаты резка (проверить)',      '', 0
exec sp_RepS     8, 312, 0, 'SawTaskUE_Period_Detail_ZAK_IZO', 'Расчёт зарплаты закалка (проверить)',    '', 0
exec sp_RepS     8, 313, 0, 'SawTaskUE_Period_Detail_Cut_Assembly_IZO',   'Расчёт зарплаты сборка (проверить)',   '', 0

exec sp_Rep      2, 37, 0, 'Etiket_IZO_Ship',                   'Этикетка ИЗО', '', 0, '', '', '', 3, 0, 0

-- Склад
exec sp_RepS    10, 73, 0, 'MaterialsWithDateGap',               'Материалы разделенные датой',    'exec sp_GetMaterialsWithDateGap #@BegDate@#, #@EndDate@#', 101, '', '', null, 1
exec sp_RepS    10, 73, 0, 'DepTurn_DepList_Izolux',             'Остатки на дату бух',            'exec sp_GetRest_DepTurnDepList #@idSubDivision@#, #@DocDate@#, 0', 101, '', '', null, 1
exec sp_RepS    10, 73, 0, 'DepTurn_AllDepList_Izolux',          'Остатки на дату',                'exec sp_GetRest_DepTurnDepList_0_2 #@idSubDivision@#, #@DocDate@#, 0', 101, '', '', null, 1

exec sp_RepS    10, 74, 0, 'PendingDepTrans',                    'Не списанные заказы за период',  'exec sp_GetPendingDepTrans_IZO #@BegDate@#, #@EndDate@#, #@idSubDivision@#',    101, '', '', 0, 0


-- ВКЛ
--update ReportList set bShowInMenu = 1 where RepName = 'StatReport_TRIPLEX_GLASS_IZO'
--update ReportList set bShowInMenu = 1 where RepName in 
--(
--'SawTaskWorkShipmentUE'
--)
go

go
print convert(varchar, getdate(), 20) + ' : finish Update\ReportList.sql'
go

print convert(varchar, getdate(), 20) + ' : start Update\u_Client.sql'
go

-- ============================================================
-- File: Update\u_Client.sql
-- ============================================================
if columnproperty(object_id('Client'), 'oldTypeBeforeLock', 'IsComputed') is null
begin
  -- Тип до того как клиент был заблокирован
  alter table Client add oldTypeBeforeLock int null
end
go


go
print convert(varchar, getdate(), 20) + ' : finish Update\u_Client.sql'
go

print convert(varchar, getdate(), 20) + ' : start Update\u_Project.sql'
go

-- ============================================================
-- File: Update\u_Project.sql
-- ============================================================
if columnproperty(object_id('Project'), 'bSkipRebate', 'IsComputed') is null
begin
  alter table Project add bSkipRebate bit default 0
end
go

go
print convert(varchar, getdate(), 20) + ' : finish Update\u_Project.sql'
go

print convert(varchar, getdate(), 20) + ' : start Update\u_Users.sql'
go

-- ============================================================
-- File: Update\u_Users.sql
-- ============================================================
if columnproperty(object_id('Users'), 'idUserGroup', 'IsComputed') is null
begin
  alter table Users add idUserGroup int null
end
go

if columnproperty(object_id('Users'), 'bUseGroupPermission', 'IsComputed') is null
begin
  alter table Users add bUseGroupPermission bit not null default 0
end
go

go
print convert(varchar, getdate(), 20) + ' : finish Update\u_Users.sql'
go

/* ============================================================
   View
   ============================================================ */


print convert(varchar, getdate(), 20) + ' : start View\v_BilletRestInfo.sql'
go

-- ============================================================
-- File: View\v_BilletRestInfo.sql
-- ============================================================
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


go
print convert(varchar, getdate(), 20) + ' : finish View\v_BilletRestInfo.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_CalcFactList_izo.sql'
go

-- ============================================================
-- File: View\v_CalcFactList_izo.sql
-- ============================================================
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

go
print convert(varchar, getdate(), 20) + ' : finish View\v_CalcFactList_izo.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_ClientOnPyramidOut.sql'
go

-- ============================================================
-- File: View\v_ClientOnPyramidOut.sql
-- ============================================================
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

go
print convert(varchar, getdate(), 20) + ' : finish View\v_ClientOnPyramidOut.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_Invoice_MXG.sql'
go

-- ============================================================
-- File: View\v_Invoice_MXG.sql
-- ============================================================
if OBJECT_ID('v_Invoice_MXG', 'V') is not NULL
  drop view dbo.v_Invoice_MXG
go

-- [OK] Источник для максгласа - сделан 17.03.2015 по приказу А.Бабченко
--              T.DateComplite - может быть равным нуллу, в отличие от других 
--              CamCountStr    - Имеет свой формат
-- [ab] Запрос в МаксГлассе уже не используется. 
--      Т.к. МаксГласс перешёл на множество записей в UserSignAuthority, 
--      при которых данный запрос будет размножать позиции накладной.
--      Для МакГласса был создан новый запрос v_Invoice_MXG_NoSign.
--      Данный запрос продолжает использоваться в других компаниях, у которых только одна запись в UserSignAuthority.

create view dbo.v_Invoice_MXG
as
select
  1                              as forCount,
  T.ID                           as idTask,
  T.Num                          as TaskNum,
  T.AccountNum,
  T.ClientNum,
  T.Date                         as TaskDate,
  IsNull(T.NumCalcFact,  ''    ) as NumCalcFact,
  IsNull(T.ForAccountNum, ''   ) as ForAccountNum,
  T.DateComplite                 as DateComplete,

  T.SumNDS + T.SumNoNDS          as TaskPrice,
  T.SumNDS                       as SumNDSTask,
  T.SumNoNDS                     as SumNoNDSTask,
  T.Komission,
  T.DatePayDoc,
  T.TypeOrder,
  IsNull(T.Commentary,   '')     as TaskCommentary,
  C.ID                           as idClient,
  IsNull(C.Name,         '')     as ClientName,
  IsNull(C.NameFull, IsNull(C.Name, '')) as ClientNameFull,
  IsNull(C.Adress,       '')     as ClientAdress,
  IsNull(C.AdressSubDiv, '')     as ClientAdressSubDiv,
  case
    when isNull(T.AddressDelivery, '') != '' then T.AddressDelivery
    when isNull(DA.Name, '')           != '' then DA.Name
    when isNull(CSG.AdressSubDiv, '')  != '' then CSG.AdressSubDiv
    when isNull(CSG.Adress, '')        != '' then CSG.Adress
    else null
  end as AdressSubDiv,
  IsNull(C.Tel,          '')     as ClientTel,
  IsNull(C.OKPO,         '')     as ClientOKPO,
  IsNull(C.UNN,          '')     as ClientUNN,
  IsNull(C.KPP,          '')     as ClientKPP,
  IsNull(CB_C.KS,        '')     as ClientKS,
  IsNull(BK_C.BIC,       '')     as ClientBIC,
  IsNull(C.OKOHX,        '')     as ClientOKOHX,
  IsNull(CB_C.RS,        '')     as ClientRS,
  IsNull(BK_C.Name,      '')     as ClientBank,   

  IsNull(S.Name,            '')  as SellerName,
  IsNull(S.NameFull,        '')  as SellerNameFull,
  IsNull(S.AlternativeName, '')  as SellerAlternativeName,
  IsNull(S.UNN,             '')  as SellerUNN,
  IsNull(S.City,            '')  as SellerCity,
  IsNull(SLA.Address, IsNull(S.Adress, '')) as SellerAdress,
  IsNull(CB_S.RS,           '')  as SellerRS,
  IsNull(BK_S.Name,         '')  as SellerBank,
  IsNull(S.Tel,             '')  as SellerTel,
  IsNull(S.Fax,             '')  as SellerFax,
  IsNull(S.eMail,           '')  as SellerEMail,
  IsNull(S.Site,            '')  as SellerSite,
  IsNull(S.OKOHX,           '')  as SellerOKOHX,
  IsNull(S.OKPO,            '')  as SellerOKPO,
  IsNull(S.OGRN,            '')  as SellerOGRN,
  IsNull(CB_S.KS,           '')  as SellerKS,
  IsNull(BK_S.BIC,          '')  as SellerBIC,
  IsNull(S.KPP,             '')  as SellerKPP,
  IsNull(S.ShiperName,      '')  as SellerShiperName, 
  'Ответственный за погрузку'    as SellerShiperPost, 

  --Shipper
  CB_SH.KS                   as ShipperKS,
  Shipper.UNN                as ShipperUNN,
  BK_SH.BIC                  as ShipperBIC,
  Shipper.Name               as ShipperName,
  Shipper.NameFull           as ShipperNameFull,
  isNull(Shipper.Adress, '') as ShipperAdress,
  Shipper.City               as ShipperCity,
  CB_SH.RS                   as ShipperRS,
  BK_SH.Name                 as ShipperBank,
  Shipper.Tel                as ShipperTel,
  Shipper.KPP                as ShipperKPP,
  Shipper.OKOHX              as ShipperOKOHX,
  Shipper.OKPO               as ShipperOKPO,
  Shipper.AccountantName     as ShipperAccountantName,
  Shipper.ChiefName          as ShipperChiefName,
  Shipper.CertificateNDS     as ShipperCertNDS,

  case when IsNull(DSD.bSignatureFromUser, 0) = 1
       then IsNull(U.ManagerName, '')
       else IsNull(S.AccountantName, '')
       end as SellerAccountantName,
  case when IsNull(DSD.bSignatureFromUser, 0) = 1
       then IsNull(U.ManagerName, '')
       else IsNull(S.ChiefName, '')
       end as SellerChiefName,
  --S.AccountantName as SellerAccountantName,
  --S.ChiefName as SellerChiefName,
  S.ShiperName,
  IsNull(S.Commentary, '') as SellerCommentary,
  --IsNull(DSD.Address,  '') as SubDivisionAddress,

  IsNull(DSD.KPP,      '') as SubDivisionKPP,
  IsNull(CSG.NameFull, IsNull(C.Name, '')) as ConsigneeNameFull,
  IsNull(CSG.Adress, C.Adress) as ConsigneeAdress,
  P.Num,
  P.PriceS,    -- цена за шпросы
  case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 0 and ISNULL(P.Area, 0) > 0 then P.PriceNDS/P.Area   else P.PriceNDS   end as PriceM2WithNDS,
  case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 0 and ISNULL(P.Area, 0) > 0 then P.PriceNoNDS/P.Area else P.PriceNoNDS end as PriceOfUnit,
  P.SumWithNDS as PriceWithNDS,
  P.SumNDS as NDS,
  P.SumNoNDS,
  P.PriceByMNoNDS,
  P.PriceNoNDS_M2,
  case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 0 and ISNULL(P.Area, 0) > 0 then P.PriceNDS/P.Area   else P.PriceNDS   end as PriceNDS,
  P.Mass * P.nCount as Mass,
  
  case 
    when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 1
    then UCount.Name
    else UArea.Name
  end as Unit,
  
  case 
    when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 1
    then UCount.Code_OKEI
    else UArea.Code_OKEI
  end as Unit_Code_OKEI,
  
  case when isNull(Nds.Name,'') = '' then cast(NDS.NDS as varchar(2)) else Nds.Name end as Tax_rate,
  P.nCount as nCount,
  case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 1
       then P.nCount
       else P.nCount * P.Area
  end as nCountArea,
  dbo.f_GetSpecialProductName(IsNull(CF.d_iNum, 0), PD.Name, P.GPName, P.CamCount, P.Thickness, P.Width, P.Height, IsNull(P.ComplexText, ''), IsNull(P.CommentClient, ''), P.ID, P.Num, 0) as  GPName,
  dbo.f_RUS_To_Eng(P.GPName) as GPNameEng,
  cast(P.Width   as varchar(5)) as Width,
  cast(P.Height  as varchar(5)) as Height,
  P.Area,
  IsNull(P.IsPriceByCount, 0) as IsPriceByCount,
  
  dbo.f_GetCamCountStr(P.CamCount,  IsNull(CF.d_iNum, 0)) as CamCountStr,
  
  P.PriceByM                                 as Pricekvm,     -- В отчете "Счет-договор" (Task_Agreement_Common_2.rpt) используется поле Pricekvm (цена за 1 кв. м.), которого нет. Добавляю.
  cast(IsNull(P.Thickness, 0) as varchar(3)) as Thickness,
  IsNull(P.Commentary, '')                   as Commentary,
  PD.Name as ProductName,
  IsNull(DSD.Name, '')                       as DepotName,
  DSD.Address                                as SubDivisionAddress,
  IsNull(DSD_Ship.Address, '')               as SubDivisionAddress_Ship,
  IsNull(DSD.Tel, '')                        as DepotSubDivisionTel,
  --DSD.KPP as SubDivisionKPP,
  IsNull(DSD.ManagerName, '') as ManagerName,            -- Для обратной совместимости (напр. с v_InvoiceGroupByGPName)
  IsNull(DSD.ManagerName, '') as SubDivisionManagerName,
  dbo.MassPhrase((select round(sum(Mass * nCount),        0) from Project where idTask = T.ID), 0) as MassPhraseTonn,
  dbo.MassPhrase((select round(sum(Mass * nCount * 1000), 0) from Project where idTask = T.ID), 1) as MassPhraseKg,
  0 as CurSaldo,
  0 as sign_CurSaldo,
  P.ID as idProject,
  case P.CamCount
       when 0 then '000000001'
       when 1 then '000000002'
       else        '000000003'
  end as Code,
  IsNull(U.ManagerName, '')     as Manager,
  IsNull(U.Tel, '')             as Tel,
  P.CamCount,
  IsNull(DSD.HeaderTN, '')      as HeaderTN,
  IsNull(U.Post, '')            as Signature_ShiperPost,
  IsNull(CC.Name, '')           as ContractName,
  IsNull(CC.ContractNum, '')    as ContractNum,
  IsNull(CC.Date, '')           as ContractDate,
  PD.Type                       as ProductType,
  IsNull(Autor.Post, '')        as PrimaryManagerPost,
  IsNull(Autor.ManagerName, '') as PrimaryManagerName,
  IsNull(P.CommentClient, '')   as CommentClient,
  ''                            as NumInvoice,
  null                          as TransportDate,
  
  DSD.AddTo_NumInvoice,
  USA.InvoiceResponsName_1,                                -- расшифровка подписи
  USA.InvoiceOrderPost_1,                                  -- должность
  USA.InvoiceOrderNum_1,                                   -- приказ
  USA.InvoiceOrderDate_1,                                  -- дата приказа
  USA.InvoiceResponsName_2,
  USA.InvoiceOrderPost_2,
  USA.InvoiceOrderNum_2,
  USA.InvoiceOrderDate_2,
  USA.InvoiceResponsName_3,
  USA.InvoiceOrderPost_3,
  USA.InvoiceOrderNum_3,
  USA.InvoiceOrderDate_3,
  USA.InvoiceResponsName_4,
  USA.InvoiceOrderPost_4,
  USA.InvoiceOrderNum_4,
  USA.InvoiceOrderDate_4,
  IsNull(DA.Name, T.AddressDelivery)  as AddressDelivery,
  DSD.KPP                             as DepotSubDivisionKPP,
  dbo.f_GetGPRasInfo(P.ID, P.bShpros) as RasInfoText,

  case when P.CamCount = 0 then 'Стекло ' else 'Стеклопакет ' end +  
  case when P.CamCount > 0 then ''        else ''             end +  
  P.GPName +
  case when P.bShpros <> 0 then ' ' + dbo.f_GetGPRasInfo(P.ID, P.bShpros) +   
                                ' ' + ltrim(str((select sum(LengReal) from RasShrink where idProject = P.ID))) + 'мм'   
    else ''   
  end  
    + ', ' + ltrim(str(P.nCount)) + ' шт.' as GPNameStr,  

  IsNull(C.idDefaultAdress, 3)             as idDefaultAdress, 
  T.A_NumCalcFact
from
  Task T
  inner join Project P            on P.idTask = T.ID
  inner join Product PD           on PD.ID    = P.idProd
  left  join NDS                  on NDS.ID   = T.idNDS
  left  join ClientContract CC    on CC.ID    = T.idClientContract
  left  join Client C             on C.ID     = T.idClient
  left  join Client S             on S.ID     = T.idSeller
  left  join Client Shipper       on Shipper.ID = T.idShipper
  left  join Client CSG           on CSG.ID   = T.idConsignee
  left  join ClientBank CB_C      on CB_C.ID  = T.idClientBank_Client   -- Теперь KS   и RS  лежат тут.
  left  join Bank BK_C            on BK_C.ID  = CB_C.idBank             -- Теперь Bank и BIC лежат тут.
  left  join ClientBank CB_S      on CB_S.ID  = T.idClientBank_Seller   -- Теперь KS   и RS  лежат тут.
  left  join Bank BK_S            on BK_S.ID  = CB_S.idBank             -- Теперь Bank и BIC лежат тут.
  left  join ClientBank CB_SH  on CB_SH.ID    = T.idClientBank_Shipper  -- Теперь KS   и RS  лежат тут.
  left  join Bank BK_SH        on BK_SH.ID    = CB_SH.idBank            -- Теперь Bank и BIC лежат тут.
  
  left  join DepotSubDivision  DSD on DSD.ID   = T.idDepotSubDivision
  left  join DepotSubDivision DSD_Ship  on DSD_Ship.ID   = T.idDepotSubDivision_Shipper

  left  join UsersSignAutority USA on USA.guidDepotSubDivision = DSD.guid and  -- не добавлять в UsersSignAutority более одной записей, которые подходят по условию
                                      (T.DateComplite >= USA.DateBegin    and  -- т.к. записи будут задваиваться
                                       T.DateComplite <= USA.DateEnd      or 
                                       T.DateComplite >= USA.DateBegin    and
                                       USA.DateEnd is null)
  left  join Users U              on lower(U.Name) = lower(SYSTEM_USER)
  left  join Config CF            on CF.Name  = 'FormatTypeOfGPName'
  left  join Config CPU           on CPU.Name = 'bPriceUnitInCalcFact'
  left  join Users Autor          on Autor.ID = C.idUsers_PrimaryManager
  left  join DeliveryAddress DA   on DA.ID  = T.idDeliveryAddress
  
  left  join (select top 1 * from Unit where nTypeUnit = 1) UArea  on UArea.nTypeUnit  = 1
  left  join (select top 1 * from Unit where nTypeUnit = 2) UCount on UCount.nTypeUnit = 2
  left  join ClientLegalAddress SLA on SLA.idClient = T.idSeller and
                                      (T.DateComplite >= SLA.DateBegin and
                                       T.DateComplite <= SLA.DateEnd or 
                                       T.DateComplite >= SLA.DateBegin and
                                       SLA.DateEnd is null)
go

go
print convert(varchar, getdate(), 20) + ' : finish View\v_Invoice_MXG.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_Invoice_Reject_IZO.sql'
go

-- ============================================================
-- File: View\v_Invoice_Reject_IZO.sql
-- ============================================================
if OBJECT_ID('v_Invoice_Reject_IZO', 'V') is not NULL
  drop view dbo.v_Invoice_Reject_IZO
go

-- Вьюха для распечатки Актов по браку (объединенная: обычный брак и заявленный брак)  
-- Это информация о заказах переделках, которые были сделаны на основании брака.  
-- Выводить нужно инфу о виде брака из заказа,в котором был брак , а не из в переделки  
create view v_Invoice_Reject_IZO
as  
-- Обычный брак (Reject)  
select  
  T.ID as idTask,  
  T.Num as TaskNum,  
  T.AccountNum,  
  T.Date as TaskDate,  
  IsNull(T.NumCalcFact,'')  as NumCalcFact,  
  IsNull(T.DateComplite,'') as DateComplete,  
  T.Price as TaskPrice,  
  T.Komission,  
  T.DatePayDoc,  
  case when IsNull(C.NameFull, '') != '' then C.NameFull else IsNull(C.Name, '') end as ClientName,  
  C.NameFull as ClientNameFull,  
  C.Adress as ClientAdress,  
  C.AdressSubDiv,  
  C.Tel as ClientTel,  
  C.OKPO as ClientOKPO,  
  C.UNN as ClientUNN,  
  C.KPP as ClientKPP,  
  CB_C.KS as ClientKS,  
  BK_C.BIC as ClientBIC,  
  C.OKOHX as ClientOKOHX,  
  CB_C.RS as ClientRS,  
  BK_C.Name as ClientBank,  
  S.Name as SellerName,  
  S.NameFull as SellerNameFull,  
  S.AlternativeName as SellerAlternativeName,  
  S.UNN as SellerUNN,  
  S.Adress as SellerAdress,  
  CB_S.RS as SellerRS,  
  BK_S.Name as SellerBank,  
  S.Tel as SellerTel,  
  S.Fax as SellerFax,  
  S.eMail as SellerEMail,  
  S.OKOHX as SellerOKOHX,  
  S.OKPO as SellerOKPO,  
  CB_S.KS as SellerKS,  
  BK_S.BIC as SellerBIC,  
  S.KPP as SellerKPP,  
  S.AccountantName as SellerAccountantName,  
  S.ChiefName as SellerChiefName,  
  S.ShiperName,  
  S.AdressSubDiv as SubDivisionAddress,  
  IsNull(CSG.NameFull, C.NameFull) as ConsigneeNameFull,  
  IsNull(CSG.Adress, C.Adress) as ConsigneeAdress,  
  P.Num,  
  P.PriceNoNDS as PriceOfUnit,  
  P.SumNoNDS + P.SumNDS as PriceWithNDS,  
  P.SumNDS as NDS,  
  P.SumNoNDS,  
  CostPrice.SumNoNDS as SumNoNDS_Reject,
  CostPrice.SumWithNDS as PriceWithNDS_Reject,
  P.Mass * P.nCount as Mass,  
  case when IsNull(P.IsPriceByCount, 0) = 1  
       then 'шт.'  
       else 'кв.м.'  
  end as Unit,  
  P.nCount as nCount,  
  case when IsNull(P.IsPriceByCount, 0) = 1  
       then P.nCount  
       else P.nCount * P.Area  
  end as nCountArea,  
  P.GPName,  
  dbo.f_RUS_To_Eng(P.GPName) as GPNameEng,  
  cast(P.Width   as varchar(5)) as Width,  
  cast(P.Height  as varchar(5)) as Height,  
  P.Area,  
  IsNull(P.IsPriceByCount, 0) as IsPriceByCount,  
  case P.CamCount  
       when 1 then 'СПО'  
       when 2 then 'СПД'  
       else ''  
  end as CamCountStr,  
  P.PriceByM as Pricekvm,  
  cast(P.Thickness as varchar(3)) as Thickness,  
  replace(IsNull(P.Commentary, ''), 'Переделка брака!!!', '') + ' ' + IsNull(P.CommentClient, '') + ' ' + IsNull(P.Comment_Film, '') + ' ' + IsNull(P.Comment_Form, '') as Commentary,  
  PD.Name as ProductName,  
  DSD.Name as DepotName,  
  DSD.Tel as DepotSubDivisionTel,  
  BC.idUser_SetCombinationReject as ManagerID,  
  IsNull(M.ManagerName, M.Name) as ManagerName,  
  dbo.MassPhrase((select sum(round(Mass * nCount,        -1)) from Project where idTask = T.ID), 0) as MassPhraseTonn,  
  dbo.MassPhrase((select sum(round(Mass * nCount * 1000, -1)) from Project where idTask = T.ID), 1) as MassPhraseKg,  
  TR.idShip,  
  TR.Num as TransportNum,  
  abs(dbo.f_PaymentClientPaymentSum_All(1, C.ID, dbo.f_TruncDate(T.Date), 1)) as CurSaldo,  
  dbo.f_PaymentClientPaymentSum_All(1, C.ID, dbo.f_TruncDate(T.Date), 1) as sign_CurSaldo,  
  P.ID as idProject,  
  case P.CamCount  
       when 0 then '000000001'  
       when 1 then '000000002'  
       else        '000000003'  
  end as Code,  
  sum(1) as nCountReject,  
    
  -- Данные для обычного брака (Reject)  
  vCR.NameReject as RejectName,  
  vCR.NameRejectType as RejectType,  
  vCR.NameRejectPlace as RejectPlace,  
  vCR.idRejectAct as idRejectAct,  
  vCR.NameRejectAct,  
  vCR.NameTypeExpense as TypeExpenseName,  
  vCR.CommentReject as RejectComment,  
    
  IsNull(dbo.f_GetRejectAccountNum(BC.idBarCode_Reject),'') as RejectAccountNum,  
  IsNull(dbo.f_GetRejectTaskDate(BC.idBarCode_Reject),'') as RejectTaskDate,  
  IsNull(dbo.f_GetRejectDateGiveManufact(BC.idBarCode_Reject),'') as RejectDateGiveManufact,  
  IsNull(dbo.f_GetRejectNumCalcFact(BC.idBarCode_Reject),'') as RejectNumCalcFact,  
  IsNull(dbo.f_GetRejectDateComplite(BC.idBarCode_Reject),'') as RejectDateComplete,  
  IsNull(dbo.f_GetRejectTransportNum(BC.idBarCode_Reject),'') as RejectTransportNum,  
  IsNull(dbo.f_GetRejectShipDate(BC.idBarCode_Reject),'') as RejectShipDate,  
  IsNull(Ship.Date,'') as ShipDate,  
  IsNull(US.ManagerName,'') as CurrentUserName,  
  IsNull(BC.idManufactReason,1) as idManufactReason,  
  IsNull(dbo.f_GetSawNamesOfTask(T_R.ID),'') as SawNames,  
  Team.Name as TeamName,  
  Team.Num as TeamNum,  
  BC_R.nSmena,  
  case when max(BC_R.TimeScan) is not null then 'Возврат' else '' end as sReturn,  
  case when max(BC_R.TimeScan) is not null then 1 else 0 end as bReturn,  
  Tm_BC.Name as TeamName_BC,  
  AL.Name as AssemblyLineName,  
  IsNull(PG.Name, '') as PersonnelGuiltyName,  
    
  1 as Reject  
  
from  
  Task T  
  inner join Project             P     on T.ID     = P.idTask  
  inner join Product             PD    on PD.ID    = P.idProd  
  left  join Client              C     on C.ID     = T.idClient  
  left  join Client              S     on S.ID     = T.idSeller  
  left  join Client              CSG   on CSG.ID   = T.idConsignee  
  left  join ClientBank          CB_C  on CB_C.ID  = T.idClientBank_Client  
  left  join Bank                BK_C  on BK_C.ID  = CB_C.idBank  
  left  join ClientBank          CB_S  on CB_S.ID  = T.idClientBank_Seller  
  left  join Bank                BK_S  on BK_S.ID  = CB_S.idBank  
  left  join DepotSubDivision    DSD   on DSD.ID   = T.idDepotSubDivision  
  left  join Barcode             BC    on P.ID     = BC.idProject  
  left  join Transport           TR    on TR.ID    = BC.idTransport  
  left  join Ship                      on Ship.ID  = TR.idShip  
  left  join Barcode             BC_R  on BC_R.ID  = BC.idBarCode_Reject  
  left  join Project             P_R   on P_R.ID   = BC_R.idProject  
  left  join Task                T_R   on T_R.ID   = P_R.idTask
  
  outer apply
  (
    select
      cast(
        round(
          round(sum(IsNull(WM.MaterUse, 0)), 4) *
          IsNull(max(RegPrice.PriceNDSUnit), 0),
          6
        )
        as decimal(18, 4)
      ) as SumWithNDS,
      
      cast(
        round(
          round(sum(IsNull(WM.MaterUse, 0)), 4) *
          IsNull(max(RegPrice.PriceUnit), 0),
          6
        )
        as decimal(18, 4)
      ) as SumNoNDS
    from Project PR_Calc
      join Task T_Calc on T_Calc.ID = PR_Calc.idTask
      join WriteMater WM on PR_Calc.ID = WM.idProject
      join Material M on M.ID = WM.idMaterial
      join DepName DN on DN.idDepotSubDivision = T_Calc.idDepotSubDivision
                     and DN.nType = 0
      join DepNameList DNL on DN.ID = DNL.idDepName
      join DepList DL on DL.ID = DNL.idDepList
                      and DL.is2 = 1
      outer apply
      (
        select top 1
          DR.PriceUnit,
          DR.PriceNDSUnit,
          DR.Rest
        from DepReg DR
        where DR.idMaterial = M.ID
          and DR.idDepList = DL.ID
          and DR.DocDate <= T.Date
        order by DR.DocDate desc, DR.ID desc
      ) as RegPrice
    where PR_Calc.ID = P.ID
  ) as CostPrice -- себестоимость  
  left  join Team                      on Team.ID  = T_R.idTeam  
  left  join Team                Tm_BC on Tm_BC.ID = BC_R.idTeam  
  left  join AssemblyLine        AL    on AL.ID    = BC_R.idAssemblyLine  
  left  join Personnel           PG    on PG.ID    = BC_R.idPersonnel_Guilty  
  left  join Users               US    on US.Name  = case CURRENT_USER when 'dbo' then 'sa' else CURRENT_USER end  
  left  join Users               M     on M.ID     = BC_R.idUser_SetCombinationReject  
  left  join v_CombinationReject vCR   on vCR.ID   = BC_R.idCombinationReject  
where  
  PD.Type = 1 and  
  IsNull(BC.idBarCode_Reject, 0) > 0 and  
  IsNull(BC_R.idCombinationReject, 0) != 0

group by  
  T.ID,  
  T.Num,  
  T.AccountNum,  
  T.Date,  
  IsNull(T.NumCalcFact, ''),  
  IsNull(T.DateComplite, ''),  
  T.Price,  
  T.Komission,  
  T.DatePayDoc,  
  C.ID,  
  case when IsNull(C.NameFull, '') != '' then C.NameFull else IsNull(C.Name, '') end,  
  C.NameFull,  
  C.Adress,  
  C.AdressSubDiv,  
  C.Tel,  
  C.OKPO,  
  C.UNN,  
  C.KPP,  
  CB_C.KS,  
  BK_C.BIC,  
  C.OKOHX,  
  CB_C.RS,  
  BK_C.Name,  
  S.Name,  
  S.NameFull,  
  S.AlternativeName,  
  S.UNN,  
  S.Adress,  
  CB_S.RS,  
  BK_S.Name,  
  S.Tel,  
  S.Fax,  
  S.eMail,  
  S.OKOHX,  
  S.OKPO,  
  CB_S.KS,  
  BK_S.BIC,  
  S.KPP,  
  S.AccountantName,  
  S.ChiefName,  
  S.ShiperName,  
  S.AdressSubDiv,  
  IsNull(CSG.NameFull, C.NameFull),  
  IsNull(CSG.Adress, C.Adress),  
  P.Num,  
  P.PriceNoNDS,  
  P.SumNoNDS,  
  P.SumNDS,  
  P.Mass,  
  case when P.IsPriceByCount = 1 then 'шт.' else 'кв.м.' end,  
  P.nCount,  
  case when P.IsPriceByCount = 1 then P.nCount else P.nCount * P.Area end,  
  P.GPName,  
  dbo.f_RUS_To_Eng(P.GPName),  
  cast(P.Width as varchar(5)),  
  cast(P.Height as varchar(5)),  
  P.Area,  
  P.IsPriceByCount,  
  case P.CamCount when 1 then 'СПО' when 2 then 'СПД' else '' end,  
  P.PriceByM,  
  cast(P.Thickness as varchar(3)),  
  replace(IsNull(P.Commentary, ''), 'Переделка брака!!!', '') + ' ' + IsNull(P.CommentClient, '') + ' ' + IsNull(P.Comment_Film, '') + ' ' + IsNull(P.Comment_Form, ''),  
  CostPrice.SumWithNDS,
  CostPrice.SumNoNDS,
  PD.Name,  
  DSD.Name,  
  DSD.Tel,  
  BC.idUser_SetCombinationReject,  
  IsNull(M.ManagerName, M.Name),  
  TR.idShip,  
  TR.Num,  
  T.Date,  
  P.ID,  
  case P.CamCount when 0 then '000000001' when 1 then '000000002' else '000000003' end,  
  BC.idBarCode_Reject,  
  BC_R.nSmena,  
  AL.Name,  
  IsNull(Ship.Date, ''),  
  IsNull(US.ManagerName, ''),  
  IsNull(BC.idManufactReason,1),  
  T_R.ID,  
  Team.Name,  
  Team.Num,  
  Tm_BC.Name,  
  IsNull(PG.Name, ''),  
  vCR.NameReject,  
  vCR.NameRejectType,  
  vCR.NameRejectPlace,  
  vCR.idRejectAct,  
  vCR.NameRejectAct,  
  vCR.NameTypeExpense,  
  vCR.CommentReject  
  
union all  
  
-- Заявленный брак (Declare)  
select  
  T.ID as idTask,  
  T.Num as TaskNum,  
  T.AccountNum,  
  T.Date as TaskDate,  
  IsNull(T.NumCalcFact,'')  as NumCalcFact,  
  IsNull(T.DateComplite,'') as DateComplete,  
  T.Price as TaskPrice,  
  T.Komission,  
  T.DatePayDoc,  
  case when IsNull(C.NameFull, '') != '' then C.NameFull else IsNull(C.Name, '') end as ClientName,  
  C.NameFull as ClientNameFull,  
  C.Adress as ClientAdress,  
  C.AdressSubDiv,  
  C.Tel as ClientTel,  
  C.OKPO as ClientOKPO,  
  C.UNN as ClientUNN,  
  C.KPP as ClientKPP,  
  CB_C.KS as ClientKS,  
  BK_C.BIC as ClientBIC,  
  C.OKOHX as ClientOKOHX,  
  CB_C.RS as ClientRS,  
  BK_C.Name as ClientBank,  
  S.Name as SellerName,  
  S.NameFull as SellerNameFull,  
  S.AlternativeName as SellerAlternativeName,  
  S.UNN as SellerUNN,  
  S.Adress as SellerAdress,  
  CB_S.RS as SellerRS,  
  BK_S.Name as SellerBank,  
  S.Tel as SellerTel,  
  S.Fax as SellerFax,  
  S.eMail as SellerEMail,  
  S.OKOHX as SellerOKOHX,  
  S.OKPO as SellerOKPO,  
  CB_S.KS as SellerKS,  
  BK_S.BIC as SellerBIC,  
  S.KPP as SellerKPP,  
  S.AccountantName as SellerAccountantName,  
  S.ChiefName as SellerChiefName,  
  S.ShiperName,  
  S.AdressSubDiv as SubDivisionAddress,  
  IsNull(CSG.NameFull, C.NameFull) as ConsigneeNameFull,  
  IsNull(CSG.Adress, C.Adress) as ConsigneeAdress,  
  P.Num,  
  P.PriceNoNDS as PriceOfUnit,  
  P.SumNoNDS + P.SumNDS as PriceWithNDS,  
  P.SumNDS as NDS,  
  P.SumNoNDS,  
  CostPrice.SumNoNDS as SumNoNDS_Reject,
  CostPrice.SumWithNDS as PriceWithNDS_Reject,
  P.Mass * P.nCount as Mass,  
  case when IsNull(P.IsPriceByCount, 0) = 1  
       then 'шт.'  
       else 'кв.м.'  
  end as Unit,  
  P.nCount as nCount,  
  case when IsNull(P.IsPriceByCount, 0) = 1  
       then P.nCount  
       else P.nCount * P.Area  
  end as nCountArea,  
  P.GPName,  
  dbo.f_RUS_To_Eng(P.GPName) as GPNameEng,  
  cast(P.Width   as varchar(5)) as Width,  
  cast(P.Height  as varchar(5)) as Height,  
  P.Area,  
  IsNull(P.IsPriceByCount, 0) as IsPriceByCount,  
  case P.CamCount  
       when 1 then 'СПО'  
       when 2 then 'СПД'  
       else ''  
  end as CamCountStr,  
  P.PriceByM as Pricekvm,  
  cast(P.Thickness as varchar(3)) as Thickness,  
  replace(IsNull(P.Commentary, ''), 'Переделка брака!!!', '') + ' ' + IsNull(P.CommentClient, '') + ' ' + IsNull(P.Comment_Film, '') + ' ' + IsNull(P.Comment_Form, '') as Commentary,  
  PD.Name as ProductName,  
  DSD.Name as DepotName,  
  DSD.Tel as DepotSubDivisionTel,  
  BC.idUser_SetCombinationReject_Declare as ManagerID,  
  IsNull(M.ManagerName, M.Name) as ManagerName,  
  dbo.MassPhrase((select sum(round(Mass * nCount,        -1)) from Project where idTask = T.ID), 0) as MassPhraseTonn,  
  dbo.MassPhrase((select sum(round(Mass * nCount * 1000, -1)) from Project where idTask = T.ID), 1) as MassPhraseKg,  
  TR.idShip,  
  TR.Num as TransportNum,  
  abs(dbo.f_PaymentClientPaymentSum_All(1, C.ID, dbo.f_TruncDate(T.Date), 1)) as CurSaldo,  
  dbo.f_PaymentClientPaymentSum_All(1, C.ID, dbo.f_TruncDate(T.Date), 1) as sign_CurSaldo,  
  P.ID as idProject,  
  case P.CamCount  
       when 0 then '000000001'  
       when 1 then '000000002'  
       else        '000000003'  
  end as Code,  
  sum(1) as nCountReject,  
    
  -- Данные для заявленного брака (Declare)  
  vCR.NameReject as RejectName,  
  vCR.NameRejectType as RejectType,  
  vCR.NameRejectPlace as RejectPlace,  
  vCR.idRejectAct as idRejectAct,  
  vCR.NameRejectAct,  
  vCR.NameTypeExpense as TypeExpense,  
  vCR.CommentReject as RejectComment,  
    
  IsNull(dbo.f_GetRejectAccountNum(BC.idBarCode_Reject),'') as RejectAccountNum,  
  IsNull(dbo.f_GetRejectTaskDate(BC.idBarCode_Reject),'') as RejectTaskDate,  
  IsNull(dbo.f_GetRejectDateGiveManufact(BC.idBarCode_Reject),'') as RejectDateGiveManufact,  
  IsNull(dbo.f_GetRejectNumCalcFact(BC.idBarCode_Reject),'') as RejectNumCalcFact,  
  IsNull(dbo.f_GetRejectDateComplite(BC.idBarCode_Reject),'') as RejectDateComplete,  
  IsNull(dbo.f_GetRejectTransportNum(BC.idBarCode_Reject),'') as RejectTransportNum,  
  IsNull(dbo.f_GetRejectShipDate(BC.idBarCode_Reject),'') as RejectShipDate,  
  IsNull(Ship.Date,'') as ShipDate,  
  IsNull(US.ManagerName,'') as CurrentUserName,  
  IsNull(BC.idManufactReason,1) as idManufactReason,  
  IsNull(dbo.f_GetSawNamesOfTask(T_R.ID),'') as SawNames,  
  Team.Name as TeamName,  
  Team.Num as TeamNum,  
  BC_R.nSmena,  
  case when max(BC_R.TimeScan) is not null then 'Возврат' else '' end as sReturn,  
  case when max(BC_R.TimeScan) is not null then 1 else 0 end as bReturn,  
  Tm_BC.Name as TeamName_BC,  
  AL.Name as AssemblyLineName,  
  IsNull(PG.Name, '') as PersonnelGuiltyName,  
    
  0 as Reject  
  
from  
  Task T  
  inner join Project             P     on T.ID     = P.idTask  
  inner join Product             PD    on PD.ID    = P.idProd  
  left  join Client              C     on C.ID     = T.idClient  
  left  join Client              S     on S.ID     = T.idSeller  
  left  join Client              CSG   on CSG.ID   = T.idConsignee  
  left  join ClientBank          CB_C  on CB_C.ID  = T.idClientBank_Client  
  left  join Bank                BK_C  on BK_C.ID  = CB_C.idBank  
  left  join ClientBank          CB_S  on CB_S.ID  = T.idClientBank_Seller  
  left  join Bank                BK_S  on BK_S.ID  = CB_S.idBank  
  left  join DepotSubDivision    DSD   on DSD.ID   = T.idDepotSubDivision  
  left  join Barcode             BC    on P.ID     = BC.idProject  
  left  join Transport           TR    on TR.ID    = BC.idTransport  
  left  join Ship                      on Ship.ID  = TR.idShip  
  left  join Barcode             BC_R  on BC_R.ID  = BC.idBarCode_Reject  
  left  join Project             P_R   on P_R.ID   = BC_R.idProject  
  left  join Task                T_R   on T_R.ID   = P_R.idTask
  outer apply
  (
    select
      cast(
        round(
          round(sum(IsNull(WM.MaterUse, 0)), 4) *
          IsNull(max(RegPrice.PriceNDSUnit), 0),
          5
        )
        as decimal(18, 4)
      ) as SumWithNDS,
      
      cast(
        round(
          round(sum(IsNull(WM.MaterUse, 0)), 4) *
          IsNull(max(RegPrice.PriceUnit), 0),
          5
        )
        as decimal(18, 4)
      ) as SumNoNDS
    from Project PR_Calc
      join Task T_Calc on T_Calc.ID = PR_Calc.idTask
      join WriteMater WM on PR_Calc.ID = WM.idProject
      join Material M on M.ID = WM.idMaterial
      join DepName DN on DN.idDepotSubDivision = T_Calc.idDepotSubDivision
                     and DN.nType = 0
      join DepNameList DNL on DN.ID = DNL.idDepName
      join DepList DL on DL.ID = DNL.idDepList
                      and DL.is2 = 1
      outer apply
      (
        select top 1
          DR.PriceUnit,
          DR.PriceNDSUnit,
          DR.Rest
        from DepReg DR
        where DR.idMaterial = M.ID
          and DR.idDepList = DL.ID
          and DR.DocDate <= T.Date
        order by DR.DocDate desc, DR.ID desc
      ) as RegPrice
    where PR_Calc.ID = P.ID
  ) as CostPrice  
  left  join Team                      on Team.ID  = T_R.idTeam  
  left  join Team                Tm_BC on Tm_BC.ID = BC_R.idTeam  
  left  join AssemblyLine        AL    on AL.ID    = BC_R.idAssemblyLine  
  left  join Personnel           PG    on PG.ID    = BC_R.idPersonnel_Guilty_Declare  
  left  join Users               US    on US.Name  = case CURRENT_USER when 'dbo' then 'sa' else CURRENT_USER end  
  left  join Users               M     on M.ID     = BC_R.idUser_SetCombinationReject_Declare  
  left  join v_CombinationReject vCR   on vCR.ID   = BC_R.idCombinationReject_Declare  
where  
  PD.Type = 1 and  
  IsNull(BC.idBarCode_Reject, 0) > 0 and  
  IsNull(BC_R.idCombinationReject_Declare, 0) != 0
  
group by  
  T.ID,  
  T.Num,  
  T.AccountNum,  
  T.Date,  
  IsNull(T.NumCalcFact, ''),  
  IsNull(T.DateComplite, ''),  
  T.Price,  
  T.Komission,  
  T.DatePayDoc,  
  C.ID,  
  case when IsNull(C.NameFull, '') != '' then C.NameFull else IsNull(C.Name, '') end,  
  C.NameFull,  
  C.Adress,  
  C.AdressSubDiv,  
  C.Tel,  
  C.OKPO,  
  C.UNN,  
  C.KPP,  
  CB_C.KS,  
  BK_C.BIC,  
  C.OKOHX,  
  CB_C.RS,  
  BK_C.Name,  
  S.Name,  
  S.NameFull,  
  S.AlternativeName,  
  S.UNN,  
  S.Adress,  
  CB_S.RS,  
  BK_S.Name,  
  S.Tel,  
  S.Fax,  
  S.eMail,  
  S.OKOHX,  
  S.OKPO,  
  CB_S.KS,  
  BK_S.BIC,  
  S.KPP,  
  S.AccountantName,  
  S.ChiefName,  
  S.ShiperName,  
  S.AdressSubDiv,  
  IsNull(CSG.NameFull, C.NameFull),  
  IsNull(CSG.Adress, C.Adress),  
  P.Num,  
  P.PriceNoNDS,  
  P.SumNoNDS,  
  P.SumNDS,  
  P.Mass,  
  case when P.IsPriceByCount = 1 then 'шт.' else 'кв.м.' end,  
  P.nCount,  
  case when P.IsPriceByCount = 1 then P.nCount else P.nCount * P.Area end,  
  P.GPName,  
  dbo.f_RUS_To_Eng(P.GPName),  
  cast(P.Width as varchar(5)),  
  cast(P.Height as varchar(5)),  
  P.Area,  
  P.IsPriceByCount,  
  case P.CamCount when 1 then 'СПО' when 2 then 'СПД' else '' end,  
  P.PriceByM,  
  cast(P.Thickness as varchar(3)),  
  replace(IsNull(P.Commentary, ''), 'Переделка брака!!!', '') + ' ' + IsNull(P.CommentClient, '') + ' ' + IsNull(P.Comment_Film, '') + ' ' + IsNull(P.Comment_Form, ''),  
  P_R.SumNoNDS,
  P_R.SumNDS,
  P_R.ID,
  CostPrice.SumWithNDS,
  CostPrice.SumNoNDS,
  PD.Name,  
  DSD.Name,  
  DSD.Tel,  
  BC.idUser_SetCombinationReject_Declare,  
  IsNull(M.ManagerName, M.Name),  
  TR.idShip,  
  TR.Num,  
  T.Date,  
  P.ID,  
  case P.CamCount when 0 then '000000001' when 1 then '000000002' else '000000003' end,  
  BC.idBarCode_Reject,  
  BC_R.nSmena,  
  AL.Name,  
  IsNull(Ship.Date, ''),  
  IsNull(US.ManagerName, ''),  
  IsNull(BC.idManufactReason,1),  
  T_R.ID,  
  Team.Name,  
  Team.Num,  
  Tm_BC.Name,  
  IsNull(PG.Name, ''),  
  vCR.NameReject,  
  vCR.NameRejectType,  
  vCR.NameRejectPlace,  
  vCR.idRejectAct,  
  vCR.NameRejectAct,  
  vCR.NameTypeExpense,  
  vCR.CommentReject  
  

go
print convert(varchar, getdate(), 20) + ' : finish View\v_Invoice_Reject_IZO.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_InvoiceUKD.sql'
go

-- ============================================================
-- File: View\v_InvoiceUKD.sql
-- ============================================================
if OBJECT_ID('v_InvoiceUKD', 'V') is not NULL
  drop view dbo.v_InvoiceUKD
go
-- [AO] Вьюха для распечатки корректировочной счет-фактуры и кредит-ноты
create view dbo.v_InvoiceUKD
as
select
  -- Клиент
  IsNull(C.Name,                     '') as ClientName,
  IsNull(C.NameFull, IsNull(C.Name, '')) as ClientNameFull,
  IsNull(C.Adress,                   '') as ClientAdress,
  IsNull(C.Tel,                      '') as ClientTel,
  IsNull(C.OKPO,                     '') as ClientOKPO,
  IsNull(C.UNN,                      '') as ClientUNN,
  IsNull(C.KPP,                      '') as ClientKPP,
  IsNull(CB_C.KS,                    '') as ClientKS,
  IsNull(BK_C.BIC,                   '') as ClientBIC,
  IsNull(C.OKOHX,                    '') as ClientOKOHX,
  IsNull(CB_C.RS,                    '') as ClientRS,
  IsNull(BK_C.Name,                  '') as ClientBank, 
  IsNull(DA.Name, T.AddressDelivery    ) as AddressDelivery,  

  -- Продавец
  IsNull(S.Name,                     '') as SellerName,
  IsNull(S.NameFull,                 '') as SellerNameFull,
  IsNull(S.AlternativeName,          '') as SellerAlternativeName,
  IsNull(S.UNN,                      '') as SellerUNN,
  IsNull(S.City,                     '') as SellerCity,
  IsNull(S.Adress,                   '') as SellerAdress,
  IsNull(CB_S.RS,                    '') as SellerRS,
  IsNull(BK_S.Name,                  '') as SellerBank,
  IsNull(S.Tel,                      '') as SellerTel,
  IsNull(S.Fax,                      '') as SellerFax,
  IsNull(S.eMail,                    '') as SellerEMail,
  IsNull(S.Site,                     '') as SellerSite,
  IsNull(S.OKOHX,                    '') as SellerOKOHX,
  IsNull(S.OKPO,                     '') as SellerOKPO,
  IsNull(S.OGRN,                     '') as SellerOGRN,
  IsNull(CB_S.KS,                    '') as SellerKS,
  IsNull(BK_S.BIC,                   '') as SellerBIC,
  IsNull(S.KPP,                      '') as SellerKPP,
  IsNull(S.CertificateNDS,           '') as SellerCertificateNDS,

  case when IsNull(DSD.bSignatureFromUser, 0) = 1
       then IsNull(U.ManagerName, '')
       else IsNull(S.ChiefName, '')
       end as SellerChiefName,
  case when IsNull(DSD.bSignatureFromUser, 0) = 1
       then IsNull(U.ManagerName, '')
       else IsNull(S.AccountantName, '')
       end as SellerAccountantName,

  T.ID                   as idTask,
  IsNull(T.bWarranty, 0) as bWarranty,
  T_OLD.ID               as idTaskOld,
  IsNull(T.NumCalcFact, T_OLD.NumCalcFact + '-К') as NumCalcFact,
  IsNull(T_OLD.NumCalcFact, '') as NumCalcFactOld,
  IsNull(T.AccountNum,      '') as AccountNum,
  IsNull(T_OLD.AccountNum,  '') as AccountNumOld,
  IsNull(T.Date,            '') as TaskDate,
  IsNull(T_OLD.Date,        '') as TaskDateOld,
  IsNull(T.ForAccountNum, ''       ) as ForAccountNum,
  IsNull(T_OLD.ForAccountNum, ''   ) as ForAccountNum_OLD,
 
  dbo.f_GetDateComplite_Correct(T.DateComplite, T.Date, IsNull(CF.d_iNum, 0))    as DateComplete,
  dbo.f_GetDateComplite_Correct(T_OLD.DateComplite, T_OLD.Date, IsNull(CF.d_iNum, 0)) as DateCompleteOld,
  
  P.Num as PrjNum,
  P.PriceS,    -- цена за шпросы
  case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 0 and ISNULL(P.Area, 0) > 0 then P.PriceNDS/P.Area   else P.PriceNDS   end as PriceM2WithNDS,
  case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 0 and ISNULL(P.Area, 0) > 0 then P.PriceNoNDS/P.Area else P.PriceNoNDS end as PriceOfUnit,
  P.SumWithNDS      as PriceWithNDS,
  P.SumNDS          as NDS,
  P.SumNoNDS,
  P.PriceByMNoNDS,
  P.PriceNoNDS_M2,
  case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 0 and ISNULL(P.Area, 0) > 0 then P.PriceNDS/P.Area   else P.PriceNDS   end as PriceNDS,
  P.Mass * P.nCount as Mass,
  P.nCount          as nCount,
  P.Area,
  P.nCount * P.Area as nCountArea,

  P_OLD.Num as PrjNum_OLD,
  P_OLD.PriceS              as PriceS_Old,    -- цена за шпросы
  case when IsNull(P_OLD.IsPriceByCount, 0) = 1 and CPU.d_iNum = 0 and ISNULL(P_OLD.Area, 0) > 0 then P_OLD.PriceNDS/P_OLD.Area   else P_OLD.PriceNDS   end as PriceM2WithNDS_Old,
  case when IsNull(P_OLD.IsPriceByCount, 0) = 1 and CPU.d_iNum = 0 and ISNULL(P_OLD.Area, 0) > 0 then P_OLD.PriceNoNDS/P_OLD.Area else P_OLD.PriceNoNDS end as PriceOfUnit_Old,
  P_OLD.SumWithNDS          as PriceWithNDS_Old,
  P_OLD.SumNDS              as NDS_Old,
  P_OLD.SumNoNDS            as SumNoNDS_Old,
  P_OLD.PriceByMNoNDS       as PriceByMNoNDS_Old,
  P_OLD.PriceNoNDS_M2       as PriceNoNDS_M2_Old,
  case when IsNull(P_OLD.IsPriceByCount, 0) = 1 and CPU.d_iNum = 0 and ISNULL(P_OLD.Area, 0) > 0 then P_OLD.PriceNDS/P_OLD.Area   else P_OLD.PriceNDS   end as PriceNDS_Old,
  P_OLD.Mass * P_OLD.nCount as Mass_Old,
  P_OLD.nCount              as nCount_Old,
  P_OLD.Area                as Area_Old,
  P_OLD.nCount * P_OLD.Area as nCountArea_Old,

  dbo.f_GetSpecialProductName(IsNull(CF.d_iNum, 0), PD.Name, P.GPName, P.CamCount, P.Thickness, P.Width, P.Height, IsNull(P.ComplexText, ''), IsNull(P.CommentClient, ''), P.ID, P.Num, 0) as GPName,
  dbo.f_RUS_To_Eng(P.GPName) as GPNameEng,

  case when isNull(Nds.Name,'') = '' then cast(NDS.NDS as varchar(2)) else Nds.Name end as Tax_rate,
  NDS.Name as NameNDS,
  IsNull(T.CreditNoteNum, '') as CreditNoteNum,
  IsNull(T.CreditNoteDate, 0) as CreditNoteDate,
  IsNull(T.CreditNoteDescription, '') as CreditNoteDescription,
  IsNull(T.KSF_NumCalcFact, '') as KSF_NumCalcFact,
  case when P_OLD.CamCount = 0 then 'Стекло ' else 'Стеклопакет ' end +
  case when P_OLD.CamCount > 0 then ''        else ''             end +
    P_OLD.GPName + ' ' + ltrim(str(P_OLD.Width)) + ' x ' +  ltrim(str(P_OLD.Height)) +
  case when P_OLD.bShpros <> 0 then ' ' + dbo.f_GetGPRasInfo(P_OLD.ID, P_OLD.bShpros) + 
                                ' ' + ltrim(str((select sum(LengReal) from RasShrink where idProject = P_OLD.ID))) + 'мм' 
  else '' 
  end
    + ', ' + ltrim(str(P_OLD.nCount)) + ' шт.' as GPNameStr
from Task T
  inner join Project P       on P.idTask    = T.ID
  inner join Product PD      on PD.ID       = P.idProd
  left  join BarCode B       on B.idProject = P.ID
  inner join Task T_OLD      on T_OLD.ID    = T.idTask_Parent
  inner join Project P_OLD   on T_OLD.ID    = P_OLD.idTask and P_OLD.Num = P.Num
  left  join BarCode B_OLD   on P_OLD.ID    = B_OLD.idProject
  left  join Config CF       on CF.Name     = 'FormatTypeOfGPName'
  left  join Config CPU      on CPU.Name    = 'bPriceUnitInCalcFact'
  left  join Config CGC      on CGC.Name    = 'nGlassMarkCovering'   -- тип маркировки покрытия
  left  join NDS             on NDS.ID      = T_OLD.idNDS
  left  join Client C        on C.ID        = T.idClient
  left  join Client S        on S.ID        = T.idSeller
  left  join ClientBank CB_C on CB_C.ID     = T.idClientBank_Client
  left  join Bank BK_C       on BK_C.ID     = CB_C.idBank          
  left  join ClientBank CB_S on CB_S.ID     = T.idClientBank_Seller
  left  join Bank BK_S       on BK_S.ID     = CB_S.idBank          
  left  join DeliveryAddress DA   on DA.ID  = T.idDeliveryAddress
  left  join DepotSubDivision DSD on DSD.ID = T.idDepotSubDivision
  left  join Users U              on lower(U.Name) = lower(SYSTEM_USER)  
where 
  T.idTask_Parent           is not null
group by
  C.Name,
  P.bShpros,
  C.NameFull,
  C.Adress,
  C.Tel,
  C.OKPO,
  C.UNN,
  C.KPP,
  CB_C.KS,
  BK_C.BIC,
  C.OKOHX,
  CB_C.RS,
  BK_C.Name,
  DA.Name,
  T.AddressDelivery,

  S.Name,
  S.NameFull,
  S.AlternativeName,
  S.UNN,
  S.City,
  S.Adress,
  CB_S.RS,
  BK_S.Name,
  S.Tel,
  S.Fax,
  S.eMail,
  S.Site,
  S.OKOHX,
  S.OKPO,
  S.OGRN,
  CB_S.KS,
  BK_S.BIC,
  S.KPP,
  S.CertificateNDS,
  DSD.bSignatureFromUser,
  U.ManagerName,
  S.ChiefName,
  S.AccountantName,

  T.ID,
  T.bWarranty,
  T.NumCalcFact,
  T.AccountNum,
  T.ForAccountNum, 
  T.Date,
  T.DateComplite,

  T_OLD.ID,
  T_OLD.NumCalcFact,
  T_OLD.AccountNum,
  T_OLD.ForAccountNum, 
  T_OLD.Date,
  T_OLD.DateComplite,

  CF.d_iNum,

  P.Num,
  P.PriceS,
  P.IsPriceByCount,
  CPU.d_iNum,
  P.Area,
  P.PriceNDS,
  P.PriceNoNDS,
  P.SumWithNDS,
  P.SumNDS,
  P.SumNoNDS,
  P.PriceByMNoNDS,
  P.PriceNoNDS_M2,
  P.Mass,
  P.nCount,
  P.Width,
  P.Height,
  P.Thickness,
  P.GPName,
  P.CamCount,
  P.ComplexText,
  P.CommentClient,
  P.ID,

  P_OLD.ID,
  P_OLD.Num,
  P_OLD.PriceS,
  P_OLD.IsPriceByCount,
  P_OLD.Area,
  P_OLD.PriceNDS,
  P_OLD.PriceNoNDS,
  P_OLD.SumWithNDS,
  P_OLD.SumNDS,
  P_OLD.SumNoNDS,
  P_OLD.PriceByMNoNDS,
  P_OLD.PriceNoNDS_M2,
  P_OLD.Mass,
  P_OLD.nCount,
  P_OLD.CamCount,
  P_OLD.GPName,
  P_OLD.Width,
  P_OLD.Height,
  P_OLD.bShpros,

  PD.Name,
  Nds.Name,
  NDS.NDS,
  T.CreditNoteNum,
  T.CreditNoteDate,
  T.CreditNoteDescription,
  T.KSF_NumCalcFact
go

go
print convert(varchar, getdate(), 20) + ' : finish View\v_InvoiceUKD.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_ManagerReport.sql'
go

-- ============================================================
-- File: View\v_ManagerReport.sql
-- ============================================================
if OBJECT_ID('v_ManagerReport', 'V') is not NULL
  drop view dbo.v_ManagerReport
go

--[RP] вью для отчета по менеджерам, упущенным возможностям и др.  
create view v_ManagerReport  
as  
  
with TaskDepTrans as (  
  select  
    idTask,  
    Sum(Price_NDSSum) as SumDepTransAggregated  
  from  
    DepTrans  
  where  
    idDepDocType = 2 AND is2 = 1  
  group by  
    idTask  
)  
  
select  
  DSD.Name                        as DepotName,  
  DSD.ID                          as idDepotSubDivision,  
  U.ID                            as ManagerID,  
  U.ManagerName,  
  C.ID                            as ClientID,  
  C.Name                          as ClientName,  
  C.City                          as ClientCity,  
  CamC.SPSum,  
  Sum(P.nCount)                   as SumPos,  
  Sum(P.Area * P.nCount)          as SumArea,  
  Sum(P.SumWithNDS)               as SumPrice,  
  T.ID                            as idTask,  
  T.Date,  
  T.DateComplite,  
  T.Num,  
  FORMAT(T.Date, 'MMMM', 'ru-RU') as Month,  
  Month(T.Date)                   as MonthNum,  
  Year(T.Date)                    as Year,  
  case   
    when (T.nState & 4) = 0 then 1   
    else 0   
  end                             as bNotSaw,  
  TDT.SumDepTransAggregated       as SumDepTrans,  
  T.nState,  
  case  
    when T.AccountNum like 'П%' or T.AccountNum like 'В%'or T.AccountNum like 'Р%' then 1   
    else 0  
  end as bRemake  
from Task T  
  inner join Project            P on P.idTask   = T.ID  
  left  join Client             C on C.ID       = T.idClient  
  left  join Users              U on U.ID       = C.idUsers_Primarymanager  
  left  join DepotSubDivision DSD on DSD.ID     = T.idDepotSubDivision  
  left  join TaskDepTrans     TDT on TDT.idTask = T.ID   
  left  join (select  
                P_Cam.idTask,  
                Sum(P_Cam.nCount) as SPSum  
              from  
                Project as P_Cam  
              where  
                P_Cam.CamCount != 0  
              group by  
                P_Cam.idTask)CamC on CamC.idTask = T.ID  
group by  
  DSD.Name,  
  DSD.ID,  
  U.ID,  
  U.ManagerName,  
  C.ID,  
  C.Name,  
  C.City,  
  T.ID,  
  T.Date,  
  T.DateComplite,  
  CamC.SPSum,  
  T.Num,  
  T.nState,  
  T.AccountNum,  
  TDT.SumDepTransAggregated  
go

go
print convert(varchar, getdate(), 20) + ' : finish View\v_ManagerReport.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_OperatorBrigadierMap.sql'
go

-- ============================================================
-- File: View\v_OperatorBrigadierMap.sql
-- ============================================================
if object_id(N'dbo.v_OperatorBrigadierMap', N'V') is not null
  drop view dbo.v_OperatorBrigadierMap
go

create view dbo.v_OperatorBrigadierMap
as

-- Сам бригадир
select
  OG.idOperatorBrigadier as idOperator,
  OG.idOperatorBrigadier,
  OG.ID as idOperatorGroup,
  OG.idSectorManufact,
  cast(1 as bit) as bBrigadier
from OperatorGroup OG

union all

-- Подчинённые
select
  OGI.idOperator,
  OG.idOperatorBrigadier,
  OG.ID as idOperatorGroup,
  OG.idSectorManufact,
  cast(0 as bit) as bBrigadier
from OperatorGroupItem OGI
inner join OperatorGroup OG on OG.ID = OGI.idOperatorGroup
where OGI.idOperator <> OG.idOperatorBrigadier
go

go
print convert(varchar, getdate(), 20) + ' : finish View\v_OperatorBrigadierMap.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_ProductionLoadByDate_IZO.sql'
go

-- ============================================================
-- File: View\v_ProductionLoadByDate_IZO.sql
-- ============================================================
if object_id('v_ProductionLoadByDate_IZO', 'V') is not null
  drop view v_ProductionLoadByDate_IZO
go

create view v_ProductionLoadByDate_IZO
as
with HardenedGlass as
(
  -- Номера стекол позиции, для которых введена закалка.
  select distinct
    PI.idProject,
    count(1) as nCountHardened
  from ProjectItem PI
  where PI.nType = 8
    and PI.nTypeOper = 2
    group by PI.idProject
),
GlassInfo as
(
  select
    PI.idProject,
    count(1) as GlassCount,
    min(nCountHardened) as HardenedGlassCount
  from ProjectItem PI
  left join HardenedGlass HG
    on HG.idProject = PI.idProject
  where PI.nType = 5
  group by PI.idProject
),
TriplexInfo as
(
  select
    PI.idProject,
    sum
    (
      cast(IsNull(PI.FinalWidth, 0) as decimal(19, 3)) *
      cast(IsNull(PI.FinalHeight, 0) as decimal(19, 3)) / 1000000.0
    ) as TriplexArea
  from ProjectItem PI
  where PI.nType = 7
  group by PI.idProject
),
ProjectItemInfo as
(
  select
    PI.idProject,
    sum(case when PI.nType = 10 then 1 else 0 end) as ArgonChamberCount,
    sum
    (
      case
        when PI.nType = 8
         and PI.nTypeOper in (5, 7)
          then 2.0 *
               (
                 IsNull(PI.FinalWidth, 0) +
                 IsNull(PI.FinalHeight, 0)
               ) / 1000.0
        else 0
      end
    ) as EdgeProcessingLength
  from ProjectItem PI
  where PI.nType in (8, 10)
  group by PI.idProject
),
ProductionByProject as
(
  select
    convert(datetime, convert(date, T.DateComplite)) as ReportDate,
    IsNull(P.Area, 0) * P.nCount * IsNull(GI.GlassCount, 0) as TotalGlassArea,
    IsNull(P.Area, 0) * P.nCount * IsNull(GI.HardenedGlassCount, 0) as TemperedGlassArea,
    case
      when IsNull(P.CamCount, 0) > 0
        then IsNull(P.SumArea, 0)
      else 0
    end as GlassPackArea,
    case
      when IsNull(P.CamCount, 0) > 0 then IsNull(P.nCount, 0)
      else 0
    end as GlassPackCount,
    IsNull(P.nCount, 0) * IsNull(PII.ArgonChamberCount, 0) as ArgonChamberCount,
    IsNull(P.nCount, 0) * IsNull(TI.TriplexArea, 0) as TriplexArea,
    IsNull(P.nCount, 0) * IsNull(PII.EdgeProcessingLength, 0) as EdgeProcessingLength
  from Task T
  inner join Project P on P.idTask = T.ID
  left join GlassInfo GI on GI.idProject = P.ID
  left join TriplexInfo TI on TI.idProject = P.ID
  left join ProjectItemInfo PII on PII.idProject = P.ID
  where T.nState & 2 = 2 -- только то что в производство запущено
)
select
  ReportDate,
  cast(round(sum(TotalGlassArea), 2) as decimal(18, 2)) as TotalGlassArea,
  cast(round(sum(TemperedGlassArea), 2) as decimal(18, 2)) as TemperedGlassArea,
  cast(round(sum(GlassPackArea), 2) as decimal(18, 2)) as GlassPackArea,
  sum(GlassPackCount) as GlassPackCount,
  sum(ArgonChamberCount) as ArgonChamberCount,
  cast(sum(TriplexArea) as decimal(18, 6)) as TriplexArea,
  cast(round(sum(EdgeProcessingLength), 2) as decimal(18, 2)) as EdgeProcessingLength
from ProductionByProject
group by ReportDate
go

go
print convert(varchar, getdate(), 20) + ' : finish View\v_ProductionLoadByDate_IZO.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_ProductionLoadByDateManager_IZO.sql'
go

-- ============================================================
-- File: View\v_ProductionLoadByDateManager_IZO.sql
-- ============================================================
if object_id('v_ProductionLoadByDateManager_IZO', 'V') is not null
  drop view v_ProductionLoadByDateManager_IZO
go

create view v_ProductionLoadByDateManager_IZO
as
with HardenedGlass as
(
  -- Номера стекол позиции, для которых введена закалка.
  select distinct
    PI.idProject,
    count(1) as nCountHardened
  from ProjectItem PI
  where PI.nType = 8
    and PI.nTypeOper = 2
  group by PI.idProject
),
GlassInfo as
(
  select
    PI.idProject,
    count(1) as GlassCount,
    min(HG.nCountHardened) as HardenedGlassCount
  from ProjectItem PI
  left join HardenedGlass HG on HG.idProject = PI.idProject
  where PI.nType = 5
  group by PI.idProject
),
TriplexInfo as
(
  select
    PI.idProject,
    count(1) as TriplexCount
  from ProjectItem PI
  where PI.nType = 7
    and PI.nTypeOper = 3
  group by PI.idProject
),
ProjectItemInfo as
(
  select
    PI.idProject,
    sum(case when PI.nType = 10 then 1 else 0 end) as ArgonChamberCount,
    sum
    (
      case
        when PI.nType = 8
         and PI.nTypeOper in (5, 7)
          then 2.0 *
               (
                 IsNull(PI.FinalWidth, 0) +
                 IsNull(PI.FinalHeight, 0)
               ) / 1000.0
        else 0
      end
    ) as EdgeProcessingLength
  from ProjectItem PI
  where PI.nType in (8, 10)
  group by PI.idProject
),
ProductionByProject as
(
  select
    convert(datetime, convert(date, T.DateComplite)) as ReportDate,
    IsNull(P.Area, 0) * P.nCount * IsNull(GI.GlassCount, 0) as TotalGlassArea,
    IsNull(P.Area, 0) * P.nCount * IsNull(GI.HardenedGlassCount, 0) as TemperedGlassArea,
    case
      when IsNull(P.CamCount, 0) > 0
        then IsNull(P.SumArea, 0)
      else 0
    end as GlassPackArea,
    case
      when IsNull(P.CamCount, 0) > 0
        then IsNull(P.nCount, 0)
      else 0
    end as GlassPackCount,
    IsNull(P.nCount, 0) * IsNull(PII.ArgonChamberCount, 0) as ArgonChamberCount,
    IsNull(P.Area, 0) * P.nCount * IsNull(TI.TriplexCount, 0) as TriplexArea,
    IsNull(P.nCount, 0) * IsNull(PII.EdgeProcessingLength, 0) as EdgeProcessingLength,
    U.ManagerName
  from Task T
  inner join Project P on P.idTask = T.ID
  inner join Client  C on T.idClient = C.ID
  inner join Users   U on C.idUsers_PrimaryManager = U.ID
  left join GlassInfo GI on GI.idProject = P.ID
  left join TriplexInfo TI on TI.idProject = P.ID
  left join ProjectItemInfo PII on PII.idProject = P.ID
  
)
select
  ReportDate,
  cast(round(sum(TotalGlassArea), 2) as decimal(18, 2)) as TotalGlassArea,
  cast(round(sum(TemperedGlassArea), 2) as decimal(18, 2)) as TemperedGlassArea,
  cast(round(sum(GlassPackArea), 2) as decimal(18, 2)) as GlassPackArea,
  sum(GlassPackCount) as GlassPackCount,
  sum(ArgonChamberCount) as ArgonChamberCount,
  cast(round(sum(TriplexArea), 2) as decimal(18, 2)) as TriplexArea,
  cast(round(sum(EdgeProcessingLength), 2) as decimal(18, 2)) as EdgeProcessingLength,
  ManagerName
from ProductionByProject
group by
  ReportDate,
  ManagerName
go


go
print convert(varchar, getdate(), 20) + ' : finish View\v_ProductionLoadByDateManager_IZO.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_Report_GlassWasteBySawTask.sql'
go

-- ============================================================
-- File: View\v_Report_GlassWasteBySawTask.sql
-- ============================================================
/*
    Базовая VIEW для отчёта:
    "Средний процент отхода по видам стекла за период
     в разрезе подразделений".

    Одна строка VIEW = один SawTaskMain + один вид стекла.

    ВАЖНО:
    Процент сначала считается по суммарным площадям всех основных
    раскроев данного вида стекла внутри одного SawTaskMain.
    Только после этого отчёт берёт AVG за период.

    Это защищает расчёт от размножения строк через
    GlassDetails -> GlassProcessing.
*/

if object_id(N'dbo.v_Report_GlassWasteBySawTask', 'V') is not null
    drop view dbo.v_Report_GlassWasteBySawTask;
go

create view dbo.v_Report_GlassWasteBySawTask
as
with GlassArea as
(
    select
        GD.idCutting,
        sum(GD.Width * GD.Height) as SumAreaDetail
    from GlassDetails GD
    where GD.idCutting is not null
    group by
      GD.idCutting
),
BilletRestArea as
(
    -- Суммарная площадь сохранённых остатков по раскрою
    select
      BR.idCutting_Source,
      sum(BR.Width * BR.Height) as SumAreaRest
    from BilletRest BR
    where BR.idCutting_Source is not null
    group by
      BR.idCutting_Source
),
CuttingBase as
(
    -- Одна строка на один основной раскрой
    select
      C.ID as idCutting,
      C.idSawTaskMain,
      C.idGlass,

     isnull(C.SheetSquare_NoMargin, 0) as SheetSquare_NoMargin,
     isnull(C.SheetSquare, 0) as SheetSquare,
     isnull(BR.SumAreaRest, 0) as SumAreaRest,

     case when isnull(C.SquareUsed, 0) > 0
       then C.SquareUsed
       else isnull(GD.SumAreaDetail, 0)
     end
     as UsedArea

    from Cutting C
        left join GlassArea GD on GD.idCutting = C.ID
        left join BilletRestArea BR on BR.idCutting_Source = C.ID
    where C.bMain = 1
),
SawTaskGlass as
(
    /*
        Собираем все основные раскрои одного вида стекла
        внутри одного SawTaskMain.
    */
    select
      CB.idSawTaskMain,
      CB.idGlass,

      count_big(*) as CuttingCount,

      sum(CB.SheetSquare_NoMargin) as SheetSquare_NoMargin,
      sum(CB.SumAreaRest)          as SumAreaRest,
      sum(CB.UsedArea)             as UsedArea,

      sum
      (
        CB.SheetSquare_NoMargin -
        CB.SumAreaRest
      ) as SheetArea

    from CuttingBase CB
    group by
        CB.idSawTaskMain,
        CB.idGlass
)
select
  STM.ID                       as idSawTaskMain,
  STM.Data                     as SawTaskDate,

  STM.idDepotSubDivision,
  DSD.Name                     as DepotSubDivisionName,
  P.ID                         as idProduct,
  P.Name                       as ProductName,
  P.Type                       as ProductType,

  S.CuttingCount,
  S.SheetSquare_NoMargin,
  S.SumAreaRest,
  S.UsedArea,
  S.SheetArea,

  -- Аналог WastePct из v_SawTask_Statistics:
  -- 1 - использованная площадь / (площадь листов без кромки - сохранённые остатки)
  case
    when isnull(S.SheetSquare_NoMargin, 0) <= 0
      then 0

    when isnull(S.SumAreaRest, 0) >= isnull(S.SheetSquare_NoMargin, 0)
      then 0

    when isnull(S.SheetArea, 0) <= 0
      then 0

    when isnull(S.UsedArea, 0) > isnull(S.SheetArea, 0)
      then 0

    else round
    (
      ( 1 - (S.UsedArea / nullif(S.SheetArea, 0) ) ) * 100.0,
      2
    )
  end as WastePct,

  /*
      Аналог WastePctReal из v_SawTask_Statistics.
      Оставлен для проверки и возможного второго показателя.
  */
  case
    when isnull(S.SheetSquare_NoMargin, 0) <= 0
      then 0

    when isnull(S.SumAreaRest, 0) >= isnull(S.SheetSquare_NoMargin, 0)
      then 0

    when isnull(S.UsedArea, 0) > isnull(S.SheetArea, 0)
      then 0

    else round
    (
      ( S.SheetSquare_NoMargin - (S.SumAreaRest + S.UsedArea) ) * 100.0 / nullif(S.SheetSquare_NoMargin, 0),
      2
    )
  end as WastePctReal

from SawTaskGlass S
    inner join SawTaskMain STM on STM.ID = S.idSawTaskMain
    inner join Product P on P.ID = S.idGlass
                     and P.Type in (5, 105)
    left join DepotSubDivision DSD on DSD.ID = STM.idDepotSubDivision;
go

go
print convert(varchar, getdate(), 20) + ' : finish View\v_Report_GlassWasteBySawTask.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_SawGlassList.sql'
go

-- ============================================================
-- File: View\v_SawGlassList.sql
-- ============================================================
-- Версия под новую систему раскроя.
alter view dbo.v_SawGlassList with view_metadata
as
select
  0     as CheckBox,
  0     as CheckBoxGP,
  P.ID  as idProject,
  B.ID  as idBarCode,
  T.Date,
  T.DateSawForFilm,
  T.DateComplite,
  B.DateGiveManufact,
  PD.Name + (case when P.CamCount = 0 then IsNull(CF.d_string, '') else '' end) as Name,
  PD.ID as idProd,
  PI.nTypeOper,
  0 as idDepotSubDivision,
  IsNull(PI.bitTypeOper, 0) as bitTypeOper,
  case when IsNull(PI.bitTypeOper, 0) = 0 and PI.nTypeOper > 0
       then case when PI.nTypeOper = 1 then 'Плёнка'
                 when PI.nTypeOper = 2 then 'Закалка'
                 when PI.nTypeOper = 3 then 'Триплекс'
                 when PI.nTypeOper = 4 then 'Сверление'
                 when PI.nTypeOper = 5 then 'Шлифовка'
                 when PI.nTypeOper = 6 then 'Эмалит'
                 when PI.nTypeOper = 7 then 'Притупление'
                 when PI.nTypeOper = 8 then 'Витраж'
                 when PI.nTypeOper = 9 then 'Клапан'
                 when PI.nTypeOper = 10 then 'Закалка c моллированием'
                 when PI.nTypeOper = 11 then 'Вырез'
                 when PI.nTypeOper = 12 then 'Пескоструй'
            end
       else dbo.f_GetBitTypeOperText(PI.bitTypeOper) end as bitTypeOperText,
  IsNull(PI.bDontSaw, 0)  as bDontSaw,
  1                       as nCount,
  P.CamCount              as nCamCount,
  IsNull(PI.idDecor, 0)   as idDecor,
  IsNull(PI.nSemitone, 0) as nSemitone,
  D.Code                  as DecorCode,
  IsNull(DSD.Name, '')    as DepotSubDivisionName,
  IsNull(TKG.idDepotSubDivision, 0) as idDepotSubDivision_TaskKIS
from
 BarCode B
  inner join Project P       on P.ID         = B.idProject
  inner join Task T          on T.ID         = P.idTask
  inner join ProjectItem PI  on PI.idProject = P.ID
  inner join Product PD      on PD.ID        = PI.idProd
  left  join GlassDetails GD on GD.idBarCode = B.ID and GD.idProjectItem = PI.ID and
                                   IsNull(GD.idSawTaskMain, 0) > 0 and IsNull(GD.idGlass, 0) > 0 -- только в основных вариантах, а не во копиях
  
  left  join Config CF       on CF.Name      = 'NarezkaMark'
  left  join Config BCS_Min  on BCS_Min.Name = 'MinBarCodeStateForSaw'
  left  join Config DSD_Saw  on DSD_Saw.Name = 'DepotSubDivisionToSaw'
  left  join Decor         D on D.ID         = PI.idDecor
  
  left  join TaskKisGlass     TKG on TKG.IDGlass = PD.ID and TKG.idTask = T.ID and TKG.bitTypeOper = PI.bitTypeOper
  left  join DepotSubDivision DSD on DSD.ID      = TKG.idDepotSubDivision
where
  PI.nType                    = 5  and
  IsNull(GD.ID, 0)            = 0  and
  IsNull(T.bDontSaw, 0)       = 0  and
  IsNull(P.bProtectManuf, 0) = 0  and
  IsNull(B.nState, 0) & 4    != 4  and                    -- Берем только нераскроенные СП.
  -- Отображает только те СП, у которых статус отличен от "Минимальный статус баркода, идущего в выбор на раскрой"
  -- Игнорируем статус "Упакован" и "Закалка присутствует"
  IsNull(B.nState, 0) & (0xFFFFFFFF ^ 1024) & (0xFFFFFFFF ^ 65536) >= IsNull(BCS_Min.d_iNum, 0)  

-- [MR] Закомментировал, т.к. проверки по bDontSaw будут при выгрузках в раскрой
/*
-- [OK] Из-за этого стисовцы накроили лишних стёкл!
-- потому вернул фильтр по прожект-итему
  and IsNull(PI.bDontSaw, 0) = 0
*/
  
/* [ab] В раскрой даём, не даём на стол раскроя
      and IsNull(B.bNotSaw, 0) = 0    -- Берем только доступные для раскроя СП.
      and IsNull(PI.bDontSaw, 0) = 0  -- Берем только доступные для раскроя стекла
*/
  and IsNull(T.idDepotSubDivision, 0) = case when DSD_Saw.d_iNum > 0
                                             then DSD_Saw.d_iNum
                                             else IsNull(T.idDepotSubDivision, 0)
                                        end
go


go
print convert(varchar, getdate(), 20) + ' : finish View\v_SawGlassList.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_SawItemSelect_Task.sql'
go

-- ============================================================
-- File: View\v_SawItemSelect_Task.sql
-- ============================================================
-- Версия под новую систему раскроя.    
alter view dbo.v_SawItemSelect_Task    
as    
select    
  0                                as nOrder,    
  1                                as TableLevel,    
  0                                as CheckBox,    
  IsNull(Team.ID,   0 )            as idTeam,    
  IsNull(Team.Name, '')            as TeamName,    
  IsNull(Team.Name, '')            as TeamNameShow,    
  null                             as idProject,    
  T.ID                             as idTask,    
  T.AccountNum,    
  T.AccountNum                     as AccountNumShow,    
  T.AccountNum_Source,    
  T.DateSawForFilm,    
  dbo.f_TruncDate(T.Date)          as Date,    
  T.Date                           as DateShow,    
  dbo.f_TruncDate(T.DateComplite)  as DateComplite,    
  T.DateComplite                   as DateCompliteShow,    
  T.DateSetStateToManuf,    
  dbo.f_TruncDate(BSum.DateGiveManufact) as DateGiveManufact,    
  BSum.DateGiveManufact               as DateGiveManufactShow,    
  IsNull(C.Name, '')               as ClientName,    
  IsNull(C.Name, '')               as ClientNameShow,    
  IsNull(CM.Name, '')              as ClientManufactoryName,    
  IsNull(CM.Name, '')              as ClientManufactoryNameShow,    
  IsNull(T.QueryCode, '')          as QueryCode,    
  IsNull(T.QueryCode, '')          as QueryCodeShow,    
  IsNull(C.LogisticCode, '')       as LogisticCode,    
  IsNull(C.LogisticCode, '')       as LogisticCodeShow,    
  IsNull(C.LogisticPriorityIndex, '') as LogisticPriorityIndex,    
  null                             as PosNum,    
  null                             as PosNumClient,    
  T.PosCount                       as nCount,    
  T.PosCount                       as nCountShow,    
  null                             as nCountPos,    
  case GPName_Min when GPName_Max then GPName_Min else '' end as Name,       -- если формула у всех позиций одинакова то выведим ее    
  case GPName_Min when GPName_Max then GPName_Min else '' end as NameShow,      
  T.Commentary,    
  T.nParseState,    
  T.bCustomImport,    
  T.Complex,    
  T.ComplexRest,    
  IsNull(T.FrameMarkRest, '') as FrameMarkShow,    
  ''                          as FrameMark,    
  IsNull(T.ComplexText,   '') as TaskComplexTextOriginal,    
  IsNull(T.ListGlass,     '') + ' ' + IsNull(T.ComplexText,     '') as TaskComplexText,    
  IsNull(T.ListGlass,     '') + ' ' + IsNull(T.ComplexText,     '') as ProjectComplexText,  
  case when BSum.CamCount = 0 then '' else 'СП ' end +
  IsNull(T.ListGlass, '') + ' ' + IsNull(T.ComplexText, '') +
  case
    when exists
    (
      select 1
      from Project PArgon
      where PArgon.idTask = T.ID
        and
        (
          IsNull(PArgon.bIsArgon1, 0) <> 0
          or IsNull(PArgon.bIsArgon2, 0) <> 0
        )
    )
    then ' Ar'
    else ''
  end as ComplexTextShow,    
  IsNull(T.ListGlassRest, '') + ' ' + IsNull(T.ComplexTextRest, '') as TaskComplexTextRest,    
  ''                                                                as ProjectComplexTextRest,    
  IsNull(T.ListGlassRest, '') + ' ' + IsNull(T.ComplexTextRest, '') as ComplexTextRestShow,    
    
  T.Complex as ComplexPrj,    
    
  case when IsNull(T.bSelfDelivery, 0) = 1 then 'ДА' else '' end as bSelfDelivery,    
  case when IsNull(T.bSelfDelivery, 0) = 1 then 'ДА' else '' end as bSelfDeliveryShow,    
    
  dbo.f_GetClientManufactoryList(T.ID)                              as ClientManufactoryList,    
  dbo.f_GetClientManufactoryList(T.ID)                              as ClientManufactoryList_Sort,    
    
  null as Width,    
  null as Height,    
    
  null as idBarCode,    
  ''   as BarCode,    
  null as Quant,    
  null as nPartDelivery,    
  null as DateTimeDelivery,      
  case Len(IsNull(T.AddressDelivery, '')) when 0    
    then IsNull(DA.Name, '')    
    else IsNull(T.AddressDelivery, '')    
  end                             as AddressDelivery,    
  case Len(IsNull(T.AddressDelivery, '')) when 0    
    then IsNull(DA.Name, '')    
    else IsNull(T.AddressDelivery, '')    
  end                             as AddressDeliveryShow,    
  IsNull(T.CommentaryLabel,'')    as CommentaryLabel,    
  IsNull(T.CommentaryLabel,'')    as CommentaryLabelShow,    
  IsNull(T.ListOperation, '')     as ListOperation,    
  IsNull(T.ListOperation, '')     as ListOperationShow,    
  IsNull(T.bHasDontSaw, 0)        as bHasDontSaw,    
  ''                              as CommentClient,    
  0                               as bPlot,    
  0                               as bPlotAwait,    
  upper(BSum.WinAccountNum)       as WinAccountNum,   
  IsNull(BSum.CamCount, 0) as CamCount,
  convert(varchar(2), IsNull(BSum.CamCount, 0)) as CamCountStr,
  -- Бывшие статистические    
  BSum.nCountNoSawed,    
  BSum.nCountNoSawedShow,    
  BSum.ParseState,    
  BSum.bFilm,    
  case when BSum.bFilm <> 0 then 'Плёнка' else '' end + ' ' + BSum.Comment_Film as TagFilm,      
  convert(varchar(20), BSum.GPSOptDate, 13) + '  ' + IsNull(TeamGPS.Name, '') as GPSOptDate,    
  LabelSubType.Code               as LabelCode,    
  IsNull(T.Priority, '')          as TaskPriority,    
  IsNull(T.Priority, '')          as TaskPriorityShow,    
  IsNull(DSD.Name, '')            as DepotSubDivision,    
  IsNull(DSD.Name, '')            as DepotSubDivisionShow,    
  IsNull(T.idDepotSubDivision, 0) as idDepotSubDivision,    
  DSD.bSharedDepotSubDivision,    
  case when lower(IsNull(T.Commentary, '')) like '%брак%'    
    then 1    
    else 0    
  end as isDefect,    
    
  '' as PlotTag,    
  '' as Shpros,    
  '' as Zak,    
  '' as ModelPart    
      
from     
  ( select     
      idTask,    
      idTeam,    
      B.DateGiveManufact,    
      P.CamCount,  
      count(1)                         as nCountNoSawed,    
      count(1)                         as nCountNoSawedShow,    
      min(IsNull(P.idGlass1, 0))       as ParseState,    
      max( case when IsNull(bFilm, 0) <> 0  then 1 else 0 end) as bFilm,    
      max(IsNull(Comment_Film, ''))    as Comment_Film,    
     max(IsNull(WinAccountNum, ''))   as WinAccountNum,    
      max(B.GPSOptDate)                as GPSOptDate,    
      max(IsNull(B.idTeamGPSOpt, 0))   as idTeamGPSOpt,    
      case IsNull(SCGPN.d_iNum, 0) when 0 then '' else min(IsNull(P.GPName, '')) end as GPName_Min,    
      case IsNull(SCGPN.d_iNum, 0) when 0 then '' else max(IsNull(P.GPName, '')) end as GPName_Max    
    from    
      BarCode B    
      inner join Project P      on P.ID         = B.idProject    
      inner join Product PD     on PD.ID        = P.idProd    
      left  join Config BCS_Min on BCS_Min.Name = 'MinBarCodeStateForSaw'    
      left  join Config SCGPN   on SCGPN.Name   = 'bShowCommonGPNameTask_SawItemSelect' -- показать формулу если она для всех позиций общая    
    where    
      PD.Type = 1    
      and IsNull(B.nState, 0) & 4    != 4                          -- Берем только нераскроенные СП.    
      -- Отображает только те СП, у которых статус отличен от "Минимальный статус баркода, идущего в выбор на раскрой"    
      -- Игнорируем статус "Упакован" и "Закалка присутствует"    
      and IsNull(B.nState, 0) & (0xFFFFFFFF ^ 1024) & (0xFFFFFFFF ^ 65536) >= IsNull(BCS_Min.d_iNum, 0)    
    group by     
      idTask,    
      idTeam,    
      B.DateGiveManufact,    
      P.CamCount,  
      IsNull(SCGPN.d_iNum, 0)                 
  ) BSum    
      
  inner join Task T               on T.ID    = BSum.idTask                
  left  join Client C             on C.ID    = T.idClient    
  left  join Team                 on Team.ID = BSum.idTeam    
  left  join Team TeamGPS         on TeamGPS.ID = BSum.idTeamGPSOpt    
  left  join ClientManufactory CM on CM.ID = T.idClientManufactory    
  left  join DeliveryAddress   DA on DA.ID = T.idDeliveryAddress    
  left  join LabelSubType         on IsNull(LabelSubType.nSubType,0) = IsNull(T.nLabelSubType,0) and     
                                     LabelSubType.idClient = T.idClient    
  left  join DepotSubDivision DSD on DSD.ID = T.idDepotSubDivision    
        
  left join Config DSD_Saw on DSD_Saw.Name = 'DepotSubDivisionToSaw'    
  left join Config STD_Max on STD_Max.Name = 'MaxSawTaskDate'    
where    
  IsNull(T.bDontSaw, 0) = 0    
  and T.Date >= STD_Max.d_datetime    
  and IsNull(T.idDepotSubDivision, 0) = case when DSD_Saw.d_iNum > 0    
   then DSD_Saw.d_iNum    
                                             else IsNull(T.idDepotSubDivision, 0)    
                                        end
go

go
print convert(varchar, getdate(), 20) + ' : finish View\v_SawItemSelect_Task.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_SawTask_Statistics.sql'
go

-- ============================================================
-- File: View\v_SawTask_Statistics.sql
-- ============================================================
if object_id('v_SawTask_Statistics', 'V') is not null
    drop view v_SawTask_Statistics
go 

create view v_SawTask_Statistics as  
with cte as
(
    select
        STM.ID as idSawTaskMain,
        STM.Data,
        STM.Name as SawTaskMainName,
        STM.SawedOnlyGP_nCount,
        STM.idAssemblyLine,

        T.ID as idTask,
        T.AccountNum,
        T.DateComplite,

        C.ID as idClient,
        C.Name as ClientName,

        SM.ID as idSectorManufact,
        SM.nType as SectorType,
        SM.Name as SectorName,

        case
            when SM.nType = 1
            then GD.Width * GD.Height / 1000000.0
            else 0
        end as AreaTable,

        case
            when SM.nType = 1
            then 1
            else 0
        end as CountTable,

        case
            when SM.nType in (6, 8, 13)
            then GD.Width * GD.Height / 1000000.0
            else 0
        end as AreaVertmax,

        case
            when SM.nType in (6, 8, 13)
            then 1
            else 0
        end as CountVertmax,

        case
            when SM.nType = 4
            then GD.Width * GD.Height / 1000000.0
            else 0
        end as AreaTriplex,

        case
            when SM.nType = 3
            then GD.Width * GD.Height / 1000000.0
            else 0
        end as AreaFurnace,


        case
            when exists
            (
                select 1
                from GlassDetails GD2
                    inner join GlassProcessing GP2
                        on GP2.idGlassDetails = GD2.ID
                    inner join SectorManufact SM2
                        on SM2.ID = GP2.idSectorManufact
                where GD2.ID = GD.ID
                  and SM2.nType = 3
            )
            then 1
            else 0
        end as IsHardering,

        P.CamCount,
        P.ID as idProject,
        P.nCount,
        P.bShpros,

        B.ID as idBarCode,

        PROD.Name as ProductName,
        PROD.ID   as idProduct,

        GD.ID as idGlassDetails,

        AL.Name as AssemblyLineName,
        AL.Num as AssemblyLineNum,

        TC.Name as TeamCutName,

        case
            when SM.nType = 3
            then TH.Name 
            else ''
        end as TeamHarderingName
        

    from SawTaskMain STM
        inner join GlassDetails GD
            on GD.idSawTaskMain = STM.ID

        inner join GlassProcessing GP
            on GP.idGlassDetails = GD.ID

        inner join SectorManufact SM
            on GP.idSectorManufact = SM.ID

        inner join Barcode B
            on GD.idBarCode = B.ID

        inner join Project P
            on B.idProject = P.ID

        inner join Task T
            on P.idTask = T.ID

        inner join Product PROD
            on GD.idGlass = PROD.ID

        left join Client C
            on T.idClient = C.ID

        left join AssemblyLine AL
            on STM.idAssemblyLine = AL.ID

        left join Team TC
            on STM.idTeam_Cutter = TC.ID

        left join SheduleOperator SO
            on GP.idSheduleOperator = SO.ID

        left join Operator O
            on SO.idOperator = O.ID

        left join Team TH
            on TH.idOperator = O.ID
),
WasteStat as
(
    select
    idGlass,
    idSawTaskMain,

    case
        when SheetArea = 0 then 0
        else round((1 - UsedArea / SheetArea) * 100.0, 2)
    end as WastePct,

    round(
        ((SheetSquare_NoMargin - (IsNull(SumAreaRest, 0) + UsedArea)) * 100.0)
        / SheetSquare_NoMargin,
        2
    ) as WastePctReal

    from
    (
        select
            C.ID,
            C.idGlass,
            C.idSawTaskMain,

            C.SheetSquare_NoMargin,

            BR.SumAreaRest,

            -- ПЛОЩАДЬ С ОТСТУПОМ
            C.SheetSquare_NoMargin - isnull(BR.SumAreaRest, 0) as SheetArea,
            -- ИСПОЛЬЗОВАННАЯ ПЛОЩАДЬ
            case
                when isnull(C.SquareUsed, 0) > 0
                    then C.SquareUsed
                else isnull(GD.SumAreaDetail, 0)
            end as UsedArea

        from Cutting C
        left join
        (
            select
                idCutting,
                isnull(idDecor, 0) as idDecor,
                sum(Width * Height) as SumAreaDetail
            from GlassDetails
            group by idCutting, isnull(idDecor, 0)
        ) GD on GD.idCutting = C.ID

        left join
        (
            select
                idCutting_Source,
                sum(Width * Height) as SumAreaRest
            from BilletRest
            group by idCutting_Source
        ) BR on BR.idCutting_Source = C.ID

        where C.bMain = 1
    ) Waste
)
select
    WS.WastePct,
    WS.WastePctReal,
    C.*
from cte C
left join WasteStat WS
    on WS.idSawTaskMain = C.idSawTaskMain and
       WS.idGlass = C.idProduct


go
print convert(varchar, getdate(), 20) + ' : finish View\v_SawTask_Statistics.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_SawTaskMain.sql'
go

-- ============================================================
-- File: View\v_SawTaskMain.sql
-- ============================================================
-- izoglass2024test. OnSawArea: сумма площадей стекол GlassDetails по раскрою. ALTER VIEW сохраняет триггеры.

-- Под новую систему раскроя.
alter view dbo.v_SawTaskMain with view_metadata
as
select
  1                               as forTree,       -- Первый уровень, задания на раскрой
  STM.ID,
  STM.Name,
	cast(dbo.f_LeaveOnlyDigits(STM.Name, 0) as int) as iName,
  --NULL                            as NameExcess,
  dbo.f_GetExcessStr(STM.ID)      as Excess,
  STM.Data,
  STM.DateCompliteSaw,
  STM.Comment,
  STM.idStream,
  IsNull(STM.bCurve, 0)           as bCurve,
  STM.nUsedGlass,                                   -- количество использованных листов (заготовок)
  STM.bMaked,
  IsNull(Team.ID, 0)              as idTeam,
  IsNull(TC.ID, 0)                as idTeam_Cutter,
  IsNull(STM.nMarkType, 0)        as nMarkType,
  STM.bWriteMater,
  IsNull(STM.bTransferMater, 0)   as bTransferMater,
  IsNull(STM.bLocked, 0)          as bLocked,
  case when IsNull(CF.d_iNum, 0) = 0 
       then floor(convert(float, STM.Data))
       else convert(float, STM.Data)
  end as DateSort,
  STM.nCount_Assembly,

  -- Выкидывало проверьте состояния. Исправляем так
  isnull(STM.SawedGP_nCount, 0)           as OnSawCount,
  isnull(STM.SawedOnlyGP_nCount, 0)       as OnSawCountGP,
  isnull(STM.SawedSingleGlass_nCount, 0)  as OnSawCountSingleGlass,
  isnull(GlassArea.Area, 0)             as OnSawArea,

  NULL                            as OnGPCountNotSaw,
  Stream.Name                     as StreamName,
  Team.Name                       as TeamName,
  TC.Name                         as TeamCutterName,
  0                               as idExceedingSawLimit,
  STM.bPartiallyPacked,    -- Раскрой частично упакован?
  STM.bPartiallyUnpacked,  -- Раскрой частично неупакован?
  case when STM.bPartiallyPacked = 1 and STM.bPartiallyUnpacked = 0
       then 1
       else 0
  end                             as bFullyPacked,        -- Полностью упакован.
  case when STM.bPartiallyPacked = 0 and STM.bPartiallyUnpacked = 1
       then 1
       else 0
  end                             as bFullyUnpacked,      -- Полностью неупакован.
  case when (STM.bPartiallyPacked = 1 and STM.bPartiallyUnpacked = 0)
       then 'Упакован'
       when (STM.bPartiallyPacked = 1 and STM.bPartiallyUnpacked = 1)
       then 'Частично упакован'
       when (STM.bPartiallyPacked = 0 and STM.bPartiallyUnpacked = 1)
       then 'Не упакован'
       else 'Пустой'
  end                             as PackingStateText,    -- Текст сообщения о состоянии раскроя
  STM.GlassCount,
  dbo.f_GetPackingNamesOfSawTask(STM.ID) as PackingName,
  WS.Name                         as WorkShopName,
  IsNull(WS.ColorBack, 16777215)  as WorkShopColorBack,
  IsNull(WS.ColorText, 0)					as WorkShopColorText,

  AL.Name                         as AssemblyLineName,
  STM.idDepotSubDivision          as idDepot,
  STM.idWorkShop,
  STM.idAssemblyLine,
  STM.nSmena,
  STM.idCuttingTable,
  STM.bPrint,
  STM.bOptim,
  STM.bStart,
  STM.bAutoSaw,
  STM.ListGlass,
  STM.ListOperation,
  STM.ListComplex,

  STM.nMaxArfaWidth, 
  STM.nMaxArfaHeight, 
  STM.nMaxArfaWeight, 
  STM.nMaxArfaThickness, 
  STM.nMaxArfaSerialCount,

  STM.bMain,
  STM.nBatch,
  STM.TimeCreate,
  STM.DateGiveManufact,
  STM.TaskDate,
  isnull(STM.nSortType,     -1) as nSortType,
  isnull(STM.nGlassPutType, -1) as nGlassPutType,

  case when IsNull(STM.nArfaStart,        0) = 0 then IsNull(CP.d_iNum, 0) else IsNull(STM.nArfaStart,        0) end as nArfaStart,
  case when IsNull(STM.nPackStartAPyrGP,  0) = 0 then 1                    else IsNull(STM.nPackStartAPyrGP,  0) end as nPackStartAPyrGP,
  case when IsNull(STM.nPackStartAPyrNar, 0) = 0 then 1                    else IsNull(STM.nPackStartAPyrNar, 0) end as nPackStartAPyrNar,
  STM.bPlanByWorkStation,
  IsNull(STM.bSortDesc, 0) as bSortDesc,
  IsNull(Users.ManagerName, Users.Name) as CreateManager,
  STM.bPartiallyOptimized,                                -- Флаг "Часть раскроев в задании на раскрой оптимизирована".
  STM.bPartiallyUnOptimized,                              -- Флаг "Часть раскроев в задании на раскрой не оптимизирована".
  IsNull(CT.CoordinateType, CS.d_iNum) as bRightSideCoord,     -- флаг "Правосторонний стол раскроя"
  IsNull(CT.bYMirrorPlot, 0)           as bYMirrorPlot,        -- флаг отражения чертежа по горизонтали
  IsNull(CT.bMirrorFigure, 0)          as bMirrorFigure,        -- флаг отражения чертежа по горизонтали
  IsNull(CT.nFormat, 0)                as nFormat,
  IsNull(CT.CutWidth, 0)               as CutWidth,
  IsNull(CT.CircularWidth, 0)          as CircularWidth,       -- толщина пилы / пропила / реза
  IsNull(CT.bNoRestMargin, 0)          as bNoRestMargin,

  IsNull(CT.CircularDiameter, 0)         as CircularDiameter,  -- радиус пилы

  STM.Priority,
  Users.idDepotSubDivision,
  DSD.NameInterface                    as DepotSubDivisionName,
  dbo.f_GetTemperNamesByIdSawTask(STM.ID) as TemperTaskName,
  IsNull(nExportType, 0)                  as nExportType
from
  SawTaskMain STM left join Stream               on Stream.ID = STM.idStream
                  left join Team                 on Team.ID   = STM.idTeam
                  left join AssemblyLine     AL  on AL.ID     = STM.idAssemblyLine
                  left join WorkShop         WS  on WS.ID     = STM.idWorkShop
                  left join Team             TC  on TC.ID     = STM.idTeam_Cutter
                  left join Config           CF  on CF.Name   = 'SortSawTaskByDateTime'
                  left join Config           CP  on CP.Name   = 'CyclePyramid_NumBegin'
                  left join Users                on Users.ID  = STM.idUsers
                  left join CuttingTable     CT  on CT.ID     = STM.idCuttingTable
                  left join Config           CS  on CS.Name   = 'bRightSideCoord_Def'     -- флаг "Правосторонний стол раскроя" по умолчанию
                  left join DepotSubDivision DSD on DSD.ID    = Users.idDepotSubDivision
  outer apply (
    select round(sum(GD.Width * GD.Height) / 1000000.0, 2) as Area
    from GlassDetails GD
    where GD.idSawTaskMain = STM.ID
  ) GlassArea
go

go
print convert(varchar, getdate(), 20) + ' : finish View\v_SawTaskMain.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_SawTaskUE_Period_Detail_Cut_IZO.sql'
go

-- ============================================================
-- File: View\v_SawTaskUE_Period_Detail_Cut_IZO.sql
-- ============================================================
if object_id(N'dbo.v_SawTaskUE_Period_Detail_Cut_IZO', N'V') is not null
  drop view dbo.v_SawTaskUE_Period_Detail_Cut_IZO
go

create view dbo.v_SawTaskUE_Period_Detail_Cut_IZO
as

select
  Task.ID as idTask,
  Task.AccountNum,
  SawTaskMain.ID as idSawTask,
  SawTaskMain.Name as SawTaskName,
  CuttingTable.Name as CuttingTableName,

  CalendarResolved.DateComplete,
  CalendarResolved.nSmena,
  CalendarResolved.idPlanCalendar,

  Product.ID as idGlass,
  Product.Name as GlassName,
  Product.dCoefUZM,

  BrigadierSO.ID as idSheduleOperatorBrigadier,
  ResolvedBrigadier.idOperatorBrigadier,
  coalesce(BrigadierSO.idTeam, SheduleOperatorSource.idTeam) as idTeam,

  case
    when DirectBrigadier.idOperatorBrigadier = SheduleOperatorSource.idOperator then 1
    when DirectBrigadier.idOperatorBrigadier is not null then 2
    when InferredBrigadier.BrigadierCount = 1 then 3
    else 0
  end as BrigadierResolveType,

  count(1) as nCountDetails,

  cast
  (
    sum(1.0 * GlassDetails.Width * GlassDetails.Height) / 1000000.0
    as decimal(18,6)
  ) as SumArea,

  cast
  (
    sum((GlassDetails.Width * GlassDetails.Height) / 1000000.0)
    as decimal(18,6)
  ) as SumAreaUZM,

  cast
  (
    isnull(UGA.WasteArea, 0) /
    nullif(count(*) over(partition by SawTaskMain.ID, Product.ID), 0)
    as decimal(18,6)
  ) as SumWasteArea,

  case
    when isnull(Product.IsTriplex, 0) = 1
     and isnull(Product.bCoating, 0) = 0 then 1
    else 0
  end as bTripNoCoat,

  case
    when isnull(Product.IsTriplex, 0) = 1
     and isnull(Product.bCoating, 0) = 1 then 1
    else 0
  end as bTripCoat

from GlassDetails
inner join Product on Product.ID = GlassDetails.idGlass
inner join GlassProcessing on GlassProcessing.idGlassDetails = GlassDetails.ID
inner join SectorManufact on SectorManufact.ID = GlassProcessing.idSectorManufact
inner join SawTaskMain on SawTaskMain.ID = GlassDetails.idSawTaskMain
inner join Project on Project.ID = GlassDetails.idProject
inner join Task on Task.ID = Project.idTask

left join SheduleOperator SheduleOperatorSource  on SheduleOperatorSource.ID = nullif(GlassProcessing.idSheduleOperator, 0)
left join PlanCalendar PlanCalendarSource        on PlanCalendarSource.ID = SheduleOperatorSource.idPlanCalendar

left join Cutting on Cutting.idSawTaskMain = SawTaskMain.ID
                       and Cutting.idGlass = Product.ID
                         and Cutting.bMain = 1

left join CuttingTable on CuttingTable.ID = Cutting.idCuttingTable

left join
(
  select
    UG.idSawTask,
    UG.idGlass,

    cast
    (
      sum
      (
        case
          when UG.Width < 0 then
            UG.Width * UG.BilletHeight * UG.nCount -
            (UG.Width - P.MarginLeft - P.MarginRight - P.MarginInner) *
            (UG.BilletHeight - P.MarginBottom - P.MarginInner) * UG.nCount
          else
            UG.BilletWidth * UG.BilletHeight * UG.nCount -
            (UG.BilletWidth - P.MarginLeft) *
            (UG.BilletHeight - P.MarginBottom - P.MarginInner) * UG.nCount
        end
      ) / 1000000.0
      as decimal(18, 6)
    ) as WasteArea

  from UsedGlass UG
  inner join Product P on P.ID = UG.idGlass
  group by UG.idSawTask, UG.idGlass
) UGA
  on UGA.idSawTask = SawTaskMain.ID
 and UGA.idGlass = Product.ID

/*
  Определяем производственную дату и смену по TimeMarkManufact.

  1 смена: 08:00–20:00.
  2 смена: 20:00–08:00 следующего дня.
*/
cross apply
(
  select
    case
      when datepart(hour, GlassProcessing.TimeMarkManufact) < 8 then
        dateadd(day, datediff(day, 0, GlassProcessing.TimeMarkManufact) - 1, 0)
      else
        dateadd(day, datediff(day, 0, GlassProcessing.TimeMarkManufact), 0)
    end as DateComplete,

    case
      when datepart(hour, GlassProcessing.TimeMarkManufact) >= 8
       and datepart(hour, GlassProcessing.TimeMarkManufact) < 20 then 1
      else 2
    end as nSmena
) ShiftInfo

/*
  По рассчитанным дате и смене находим настоящую строку PlanCalendar.
  TOP 1 не даст размножить детали, если там внезапно есть дубли.
*/
outer apply
(
  select top 1
    PC.ID,
    PC.Data,
    PC.nSmena
  from PlanCalendar PC
  where PC.Data = ShiftInfo.DateComplete
    and PC.nSmena = ShiftInfo.nSmena
  order by PC.ID desc
) PlanCalendarByTime

/*
  Сначала используем PlanCalendar, найденный по TimeMarkManufact.
  Старый PlanCalendar от idSheduleOperator — только запасной вариант.
*/
cross apply
(
  select
    coalesce(PlanCalendarByTime.ID, PlanCalendarSource.ID) as idPlanCalendar,
    coalesce(PlanCalendarByTime.Data, PlanCalendarSource.Data, ShiftInfo.DateComplete) as DateComplete,
    coalesce(PlanCalendarByTime.nSmena, PlanCalendarSource.nSmena, ShiftInfo.nSmena) as nSmena
) CalendarResolved

-- Если в старом SheduleOperator записан подчинённый, получаем его бригадира.
outer apply
(
  select top 1
    OBM.idOperatorBrigadier
  from dbo.v_OperatorBrigadierMap OBM
  where OBM.idOperator = SheduleOperatorSource.idOperator
  order by
    case
      when OBM.idOperator = OBM.idOperatorBrigadier then 0
      else 1
    end,
    OBM.idOperatorGroup
) DirectBrigadier

/*
  Если исходного SheduleOperator нет, ищем бригадира
  среди расписаний этого участка, даты и смены.

  Используем только если найден один уникальный бригадир.
*/
outer apply
(
  select
    count(distinct SO2.idOperator) as BrigadierCount,
    min(SO2.idOperator) as idOperatorBrigadier
  from SheduleOperator SO2
  where SO2.idSectorManufact = GlassProcessing.idSectorManufact
    and
    (
      SO2.idPlanCalendar = CalendarResolved.idPlanCalendar
      or
      (
        CalendarResolved.idPlanCalendar is null
        and GlassProcessing.TimeMarkManufact >= SO2.dtBegin
        and GlassProcessing.TimeMarkManufact < SO2.dtEnd
      )
    )
    and exists
    (
      select 1
      from dbo.v_OperatorBrigadierMap OBM2
      where OBM2.idOperator = SO2.idOperator
        and OBM2.idOperatorBrigadier = SO2.idOperator
    )
) InferredBrigadier

cross apply
(
  select
    coalesce
    (
      DirectBrigadier.idOperatorBrigadier,
      case
        when InferredBrigadier.BrigadierCount = 1 then
          InferredBrigadier.idOperatorBrigadier
        else null
      end
    ) as idOperatorBrigadier
) ResolvedBrigadier

-- Получаем уже конкретную строку SheduleOperator именно бригадира.
outer apply
(
  select top 1
    SO3.ID,
    SO3.idPlanCalendar,
    SO3.idOperator,
    SO3.idTeam
  from SheduleOperator SO3
  where SO3.idOperator = ResolvedBrigadier.idOperatorBrigadier
    and SO3.idSectorManufact = GlassProcessing.idSectorManufact
    and
    (
      SO3.idPlanCalendar = CalendarResolved.idPlanCalendar
      or
      (
        CalendarResolved.idPlanCalendar is null
        and GlassProcessing.TimeMarkManufact >= SO3.dtBegin
        and GlassProcessing.TimeMarkManufact < SO3.dtEnd
      )
    )
  order by
    case
      when SO3.idPlanCalendar = CalendarResolved.idPlanCalendar then 0
      else 1
    end,
    SO3.ID desc
) BrigadierSO

where SectorManufact.nType = 1
  and GlassProcessing.TimeMarkManufact is not null

group by
  Task.ID,
  Task.AccountNum,
  SawTaskMain.ID,
  SawTaskMain.Name,
  CuttingTable.Name,
  CalendarResolved.DateComplete,
  CalendarResolved.nSmena,
  CalendarResolved.idPlanCalendar,
  Product.ID, Product.Name, Product.dCoefUZM,
  BrigadierSO.ID,
  ResolvedBrigadier.idOperatorBrigadier,
  coalesce(BrigadierSO.idTeam, SheduleOperatorSource.idTeam),

  case
    when DirectBrigadier.idOperatorBrigadier = SheduleOperatorSource.idOperator then 1
    when DirectBrigadier.idOperatorBrigadier is not null then 2
    when InferredBrigadier.BrigadierCount = 1 then 3
    else 0
  end,

  UGA.WasteArea,

  case
    when isnull(Product.IsTriplex, 0) = 1
     and isnull(Product.bCoating, 0) = 0 then 1
    else 0
  end,

  case
    when isnull(Product.IsTriplex, 0) = 1
     and isnull(Product.bCoating, 0) = 1 then 1
    else 0
  end
go

go
print convert(varchar, getdate(), 20) + ' : finish View\v_SawTaskUE_Period_Detail_Cut_IZO.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_SawTaskUE_Period_Detail_ZAK_IZO.sql'
go

-- ============================================================
-- File: View\v_SawTaskUE_Period_Detail_ZAK_IZO.sql
-- ============================================================
if object_id(N'dbo.v_SawTaskUE_Period_Detail_ZAK_IZO', N'V') is not null
  drop view dbo.v_SawTaskUE_Period_Detail_ZAK_IZO
go

create view dbo.v_SawTaskUE_Period_Detail_ZAK_IZO
as

with OperatorMap as
(
  select
    idOperator,
    idSectorManufact,
    min(idOperatorBrigadier) as idOperatorBrigadier
  from dbo.v_OperatorBrigadierMap
  group by idOperator, idSectorManufact
  having count(distinct idOperatorBrigadier) = 1
),

PlanCalendarOne as
(
  select
    max(ID) as ID,
    Data,
    nSmena
  from PlanCalendar
  where nSmena in (1, 2)
  group by Data, nSmena
),

SheduleOperatorOne as
(
  select
    max(ID) as ID,
    idPlanCalendar,
    idOperator,
    idSectorManufact
  from SheduleOperator
  group by idPlanCalendar, idOperator, idSectorManufact
),

BrigadierScheduleCandidate as
(
  select distinct
    SO.ID as idSheduleOperator,
    SO.idPlanCalendar,
    SO.idOperator as idOperatorBrigadier,
    OG.idSectorManufact,

    case
      when SO.idSectorManufact = OG.idSectorManufact then 0
      when SO.idSectorManufact is null then 1
      else 2
    end as Priority

  from SheduleOperator SO
  inner join OperatorGroup OG on OG.idOperatorBrigadier = SO.idOperator

  where SO.idSectorManufact = OG.idSectorManufact
     or SO.idSectorManufact is null
),

BrigadierScheduleRanked as
(
  select
    idSheduleOperator,
    idPlanCalendar,
    idOperatorBrigadier,
    idSectorManufact,

    row_number() over
    (
      partition by idPlanCalendar, idSectorManufact
      order by Priority, idSheduleOperator desc
    ) as RowNum

  from BrigadierScheduleCandidate
),

ZakOperation as
(
  select
    idProject,
    nGlass,
    nGlassTriplex,
    idProd
  from ProjectItem
  where isnull(nTypeOper, 0) = 2
    and nType = 8
),

GlassBase as
(
  select
    GD.ID as idGlassDetails,
    GD.idGlass,
    GD.idProject,
    GD.idProjectItem,
    GD.idSawTaskMain,
    GD.Width,
    GD.Height,

    GP.idSectorManufact,
    GP.idSheduleOperator as idSheduleOperatorSource,
    GP.TimeMarkManufact,

    case
      when datepart(hour, GP.TimeMarkManufact) < 8 then
        dateadd(day, datediff(day, 0, GP.TimeMarkManufact) - 1, 0)
      else
        dateadd(day, datediff(day, 0, GP.TimeMarkManufact), 0)
    end as DateComplete,

    case
      when datepart(hour, GP.TimeMarkManufact) >= 8
       and datepart(hour, GP.TimeMarkManufact) < 20 then 1
      else 2
    end as nSmena

  from GlassDetails GD
  inner join GlassProcessing GP on GP.idGlassDetails = GD.ID
  inner join SectorManufact SM on SM.ID = GP.idSectorManufact

  where SM.nType = 3
    and GP.TimeMarkManufact is not null
),

ResolvedBase as
(
  select
    GB.idGlassDetails,
    GB.idGlass,
    GB.idProject,
    GB.idProjectItem,
    GB.idSawTaskMain,
    GB.Width,
    GB.Height,
    GB.idSectorManufact,
    GB.TimeMarkManufact,

    CalendarResolved.idPlanCalendar,
    GB.DateComplete,
    GB.nSmena,

    ResolvedOperator.idOperatorBrigadier,

    coalesce
    (
      ResolvedSOExact.ID,
      ResolvedSONull.ID,

      case
        when SourceSO.idOperator = ResolvedOperator.idOperatorBrigadier then
          SourceSO.ID
      end,

      BS.idSheduleOperator
    ) as idSheduleOperatorBrigadier,

    case
      when OM.idOperatorBrigadier = SourceSO.idOperator then 1
      when OM.idOperatorBrigadier is not null then 2
      when SourceSO.ID is null
       and BS.idOperatorBrigadier is not null then 3
      when SourceSO.ID is not null then 4
      else 0
    end as BrigadierResolveType

  from GlassBase GB

  left join SheduleOperator SourceSO
    on SourceSO.ID = nullif(GB.idSheduleOperatorSource, 0)

  left join PlanCalendarOne PC
    on PC.Data = GB.DateComplete
   and PC.nSmena = GB.nSmena

  cross apply
  (
    select
      coalesce(PC.ID, SourceSO.idPlanCalendar) as idPlanCalendar
  ) CalendarResolved

  left join OperatorMap OM
    on OM.idOperator = SourceSO.idOperator
   and OM.idSectorManufact = GB.idSectorManufact

  left join BrigadierScheduleRanked BS
    on BS.idPlanCalendar = CalendarResolved.idPlanCalendar
   and BS.idSectorManufact = GB.idSectorManufact
   and BS.RowNum = 1

  cross apply
  (
    select
      case
        when OM.idOperatorBrigadier is not null then
          OM.idOperatorBrigadier

        when SourceSO.ID is not null then
          SourceSO.idOperator

        else
          BS.idOperatorBrigadier
      end as idOperatorBrigadier
  ) ResolvedOperator

  left join SheduleOperatorOne ResolvedSOExact
    on ResolvedSOExact.idPlanCalendar = CalendarResolved.idPlanCalendar
   and ResolvedSOExact.idOperator = ResolvedOperator.idOperatorBrigadier
   and ResolvedSOExact.idSectorManufact = GB.idSectorManufact

  left join SheduleOperatorOne ResolvedSONull
    on ResolvedSONull.idPlanCalendar = CalendarResolved.idPlanCalendar
   and ResolvedSONull.idOperator = ResolvedOperator.idOperatorBrigadier
   and ResolvedSONull.idSectorManufact is null
)

select
  Task.ID as idTask,
  Task.AccountNum,

  SawTaskMain.ID as idSawTask,
  SawTaskMain.Name as SawTaskName,

  RB.DateComplete,
  RB.nSmena,
  RB.idPlanCalendar,

  Product.ID as idGlass,
  Product.Name as GlassName,

  FinalSO.ID as idSheduleOperatorBrigadier,
  RB.idOperatorBrigadier,
  FinalSO.idTeam,
  RB.BrigadierResolveType,

  case
    when isnull(GlassWorkAdd.dCoefUZM, 0) = 0 then
      Product.dCoefUZM
    else
      GlassWorkAdd.dCoefUZM
  end as dCoefUZM,

  count(1) as nCountDetails,

  cast
  (
    sum(1.0 * RB.Width * RB.Height) / 1000000.0
    as decimal(18, 6)
  ) as SumArea,

  cast
  (
    sum
    (
      1.0 * RB.Width * RB.Height / 1000000.0 *
      case
        when isnull(GlassWorkAdd.dCoefUZM, 0) = 0 then
          Product.dCoefUZM
        else
          GlassWorkAdd.dCoefUZM
      end
    )
    as decimal(18, 6)
  ) as SumAreaUZM

from ResolvedBase RB
inner join Product on Product.ID = RB.idGlass
inner join SawTaskMain on SawTaskMain.ID = RB.idSawTaskMain
inner join Project on Project.ID = RB.idProject
inner join Task on Task.ID = Project.idTask

inner join ProjectItem
  on ProjectItem.ID = RB.idProjectItem

inner join ZakOperation ZAK
  on ZAK.idProject = ProjectItem.idProject
 and ZAK.nGlass = ProjectItem.nGlass
 and ZAK.nGlassTriplex = ProjectItem.nGlassTriplex

left join GlassWorkAdd
  on GlassWorkAdd.idProduct_Glass = Product.ID
 and GlassWorkAdd.idProduct_Work = ZAK.idProd

left join SheduleOperator FinalSO
  on FinalSO.ID = RB.idSheduleOperatorBrigadier

where isnull(Product.dCoefUZM, 0) > 0

group by
  Task.ID,
  Task.AccountNum,

  SawTaskMain.ID,
  SawTaskMain.Name,

  RB.DateComplete,
  RB.nSmena,
  RB.idPlanCalendar,

  Product.ID,
  Product.Name,
  Product.dCoefUZM,
  GlassWorkAdd.dCoefUZM,

  FinalSO.ID,
  FinalSO.idTeam,
  RB.idOperatorBrigadier,
  RB.BrigadierResolveType
go

go
print convert(varchar, getdate(), 20) + ' : finish View\v_SawTaskUE_Period_Detail_ZAK_IZO.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_SawTaskUE_Period_Operator_Cut_IZO.sql'
go

-- ============================================================
-- File: View\v_SawTaskUE_Period_Operator_Cut_IZO.sql
-- ============================================================
if object_id(N'dbo.v_SawTaskUE_Period_Operator_Cut_IZO', N'V') is not null
  drop view dbo.v_SawTaskUE_Period_Operator_Cut_IZO
go

create view dbo.v_SawTaskUE_Period_Operator_Cut_IZO
as

with OperatorMap as
(
  select
    idOperator,
    idSectorManufact,
    min(idOperatorBrigadier) as idOperatorBrigadier
  from dbo.v_OperatorBrigadierMap
  group by idOperator, idSectorManufact
  having count(distinct idOperatorBrigadier) = 1
),

SheduleOperatorOne as
(
  select
    max(ID) as ID,
    idPlanCalendar,
    idOperator,
    idSectorManufact
  from SheduleOperator
  group by idPlanCalendar, idOperator, idSectorManufact
),

BrigadierScheduleCandidate as
(
  select
    SO.ID as idSheduleOperator,
    SO.idPlanCalendar,
    SO.idOperator as idOperatorBrigadier,
    OG.idSectorManufact,

    case
      when SO.idSectorManufact = OG.idSectorManufact then 0
      when SO.idSectorManufact is null then 1
      else 2
    end as Priority

  from SheduleOperator SO
  inner join OperatorGroup OG on OG.idOperatorBrigadier = SO.idOperator

  where SO.idSectorManufact = OG.idSectorManufact
     or SO.idSectorManufact is null
),

BrigadierScheduleRanked as
(
  select
    idSheduleOperator,
    idPlanCalendar,
    idOperatorBrigadier,
    idSectorManufact,

    row_number() over
    (
      partition by idPlanCalendar, idSectorManufact
      order by Priority, idSheduleOperator desc
    ) as RowNum

  from BrigadierScheduleCandidate
),
Base as
(
  /*
    Основной путь — для строк, где idSheduleOperator есть.
  */
  select
    GD.idGlass,
    GD.idProject,
    GD.idSawTaskMain,
    GD.Width,
    GD.Height,
    GP.idSectorManufact,

    case
      when OM.idOperatorBrigadier is null then SourceSO.ID
      else coalesce(BrigadierSOExact.ID, BrigadierSONull.ID)
    end as idSheduleOperator,

    PC.Data as DateComplete,
    GP.TimeMarkManufact,
    PC.nSmena

  from GlassDetails GD
  inner join GlassProcessing GP on GP.idGlassDetails = GD.ID
  inner join SectorManufact SM on SM.ID = GP.idSectorManufact
  inner join SheduleOperator SourceSO on SourceSO.ID = GP.idSheduleOperator
  inner join PlanCalendar PC on PC.ID = SourceSO.idPlanCalendar

  left join OperatorMap OM on OM.idOperator = SourceSO.idOperator
                          and OM.idSectorManufact = GP.idSectorManufact

  left join SheduleOperatorOne BrigadierSOExact
    on BrigadierSOExact.idPlanCalendar = PC.ID
   and BrigadierSOExact.idOperator = OM.idOperatorBrigadier
   and BrigadierSOExact.idSectorManufact = GP.idSectorManufact

  left join SheduleOperatorOne BrigadierSONull
    on BrigadierSONull.idPlanCalendar = PC.ID
   and BrigadierSONull.idOperator = OM.idOperatorBrigadier
   and BrigadierSONull.idSectorManufact is null

  where SM.nType = 1

  union all

  /*
    Запасной путь — для строк без idSheduleOperator.
    Бригадир определяется по календарю смены и участку.
  */
  select
    GD.idGlass,
    GD.idProject,
    GD.idSawTaskMain,
    GD.Width,
    GD.Height,
    GP.idSectorManufact,

    BS.idSheduleOperator,

    PC.Data as DateComplete,
    GP.TimeMarkManufact,
    PC.nSmena

  from GlassDetails GD
  inner join GlassProcessing GP on GP.idGlassDetails = GD.ID
  inner join SectorManufact SM on SM.ID = GP.idSectorManufact

  left join SheduleOperator SourceSO on SourceSO.ID = nullif(GP.idSheduleOperator, 0)

  inner join PlanCalendar PC
    on PC.Data = dateadd
    (
      day,
      datediff(day, 0, dateadd(hour, -8, GP.TimeMarkManufact)),
      0
    )
   and PC.nSmena =
    case
      when datepart(hour, GP.TimeMarkManufact) >= 8
       and datepart(hour, GP.TimeMarkManufact) < 20 then 1
      else 2
    end

  inner join BrigadierScheduleRanked BS
    on BS.idPlanCalendar = PC.ID
   and BS.idSectorManufact = GP.idSectorManufact
   and BS.RowNum = 1

  where SM.nType = 1
    and SourceSO.ID is null
    and GP.TimeMarkManufact is not null
)

select
  Personnel.ID,
  Personnel.Name,
  FinalSO.ID as idSheduleOperator,
  ShedulePersonnel.KTU,
  KTU.SumKTU,

  PriceChina.DataCalc as PriceChina,
  PriceLisec.DataCalc as PriceLisec,

  CuttingTable.Name as CuttingTableName,
  Base.DateComplete,
  Base.nSmena,

  SectorManufact.dPriceOfUnitProd,

  count(1) as nCountDetails,
  round(sum((Base.Width * Base.Height) / 1000000.0), 2) as SumArea,
  round(sum((Base.Width * Base.Height) / 1000000.0), 2) as SumAreaUZM,

  round
  (
    sum((Base.Width * Base.Height) / 1000000.0) *
    ShedulePersonnel.KTU * SectorManufact.dPriceOfUnitProd / KTU.SumKTU,
    2
  ) as SumUE,

  round
  (
    sum((Base.Width * Base.Height) / 1000000.0) *
    ShedulePersonnel.KTU * PriceChina.DataCalc / KTU.SumKTU,
    2
  ) as SumUEChina,

  round
  (
    (
      sum((Base.Width * Base.Height) / 1000000.0) +
      sum(isnull(UGA.WasteArea, 0) / TaskStats.TotalCount)
    ) *
    ShedulePersonnel.KTU * PriceLisec.DataCalc / KTU.SumKTU,
    2
  ) as SumUELisec,

  round(sum(isnull(UGA.WasteArea, 0) / TaskStats.TotalCount), 2) as SumWasteArea,

  case
    when isnull(Product.IsTriplex, 0) = 1
     and isnull(Product.bCoating, 0) = 0 then 1
    else 0
  end as bTripNoCoat,

  case
    when isnull(Product.IsTriplex, 0) = 1
     and isnull(Product.bCoating, 0) = 1 then 1
    else 0
  end as bTripCoat,

  isnull(Product.IsTriplex, 0) as bTriplex

from Base
inner join Product on Product.ID = Base.idGlass
inner join SectorManufact on SectorManufact.ID = Base.idSectorManufact
inner join Project on Project.ID = Base.idProject
inner join SheduleOperator FinalSO on FinalSO.ID = Base.idSheduleOperator

inner join
(
  select
    idSheduleOperator,
    sum(KTU) as SumKTU
  from ShedulePersonnel
  group by idSheduleOperator
) KTU on KTU.idSheduleOperator = FinalSO.ID

left join ShedulePersonnel on ShedulePersonnel.idSheduleOperator = FinalSO.ID
left join Personnel on Personnel.ID = ShedulePersonnel.idPersonnel

inner join SawTaskMain on SawTaskMain.ID = Base.idSawTaskMain

left join Cutting on Cutting.idSawTaskMain = SawTaskMain.ID
                       and Cutting.idGlass = Product.ID
                       and Cutting.bMain = 1

inner join
(
  select
    idSawTaskMain,
    idGlass,
    count(idGlass) as TotalCount
  from GlassDetails
  group by idSawTaskMain, idGlass
) TaskStats on TaskStats.idSawTaskMain = SawTaskMain.ID
           and TaskStats.idGlass = Product.ID

left join CuttingTable on CuttingTable.ID = Cutting.idCuttingTable
left join Config PriceChina on PriceChina.Name = 'dPriceUEChina'
left join Config PriceLisec on PriceLisec.Name = 'dPriceUELisec'

left join
(
  select
    UG.idSawTask,
    UG.idGlass,

    round
    (
      sum
      (
        case
          when UG.Width < 0 then
            UG.Width * UG.BilletHeight * UG.nCount -
            (UG.Width - P.MarginLeft - P.MarginRight - P.MarginInner) *
            (UG.BilletHeight - P.MarginBottom - P.MarginInner) * UG.nCount
          else
            UG.BilletWidth * UG.BilletHeight * UG.nCount -
            (UG.BilletWidth - P.MarginLeft) *
            (UG.BilletHeight - P.MarginBottom - P.MarginInner) * UG.nCount
        end
      ) / 1000000.0,
      4
    ) as WasteArea

  from UsedGlass UG
  inner join Product P on P.ID = UG.idGlass
  group by UG.idSawTask, UG.idGlass
) UGA on UGA.idSawTask = SawTaskMain.ID
     and UGA.idGlass = Product.ID

where Base.idSheduleOperator is not null

group by
  Personnel.ID, Personnel.Name,
  FinalSO.ID,
  ShedulePersonnel.KTU,
  KTU.SumKTU,
  PriceChina.DataCalc, PriceLisec.DataCalc,
  CuttingTable.Name,
  Base.DateComplete, Base.nSmena,
  SectorManufact.dPriceOfUnitProd,

  case
    when isnull(Product.IsTriplex, 0) = 1
     and isnull(Product.bCoating, 0) = 0 then 1
    else 0
  end,

  case
    when isnull(Product.IsTriplex, 0) = 1
     and isnull(Product.bCoating, 0) = 1 then 1
    else 0
  end,

  isnull(Product.IsTriplex, 0)
go

go
print convert(varchar, getdate(), 20) + ' : finish View\v_SawTaskUE_Period_Operator_Cut_IZO.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_SawTaskUE_Period_Operator_ZAK_IZO.sql'
go

-- ============================================================
-- File: View\v_SawTaskUE_Period_Operator_ZAK_IZO.sql
-- ============================================================
if object_id(N'dbo.v_SawTaskUE_Period_Operator_ZAK_IZO', N'V') is not null
  drop view dbo.v_SawTaskUE_Period_Operator_ZAK_IZO
go

create view dbo.v_SawTaskUE_Period_Operator_ZAK_IZO
as

with OperatorMap as
(
  select
    idOperator,
    idSectorManufact,
    min(idOperatorBrigadier) as idOperatorBrigadier
  from dbo.v_OperatorBrigadierMap
  group by idOperator, idSectorManufact
  having count(distinct idOperatorBrigadier) = 1
),

PlanCalendarOne as
(
  select
    max(ID) as ID,
    Data,
    nSmena
  from PlanCalendar
  where nSmena in (1, 2)
  group by Data, nSmena
),

SheduleOperatorOne as
(
  select
    max(ID) as ID,
    idPlanCalendar,
    idOperator,
    idSectorManufact
  from SheduleOperator
  group by idPlanCalendar, idOperator, idSectorManufact
),

BrigadierScheduleCandidate as
(
  select distinct
    SO.ID as idSheduleOperator,
    SO.idPlanCalendar,
    SO.idOperator as idOperatorBrigadier,
    OG.idSectorManufact,

    case
      when SO.idSectorManufact = OG.idSectorManufact then 0
      when SO.idSectorManufact is null then 1
      else 2
    end as Priority

  from SheduleOperator SO
  inner join OperatorGroup OG on OG.idOperatorBrigadier = SO.idOperator

  where SO.idSectorManufact = OG.idSectorManufact
     or SO.idSectorManufact is null
),

BrigadierScheduleRanked as
(
  select
    idSheduleOperator,
    idPlanCalendar,
    idOperatorBrigadier,
    idSectorManufact,

    row_number() over
    (
      partition by idPlanCalendar, idSectorManufact
      order by Priority, idSheduleOperator desc
    ) as RowNum

  from BrigadierScheduleCandidate
),

ZakOperation as
(
  select
    idProject,
    nGlass,
    nGlassTriplex,
    idProd
  from ProjectItem
  where isnull(nTypeOper, 0) = 2
    and nType = 8
),

GlassBase as
(
  select
    GD.ID as idGlassDetails,
    GD.idGlass,
    GD.idProject,
    GD.idProjectItem,
    GD.idSawTaskMain,
    GD.Width,
    GD.Height,

    GP.idSectorManufact,
    GP.idSheduleOperator as idSheduleOperatorSource,
    GP.TimeMarkManufact,

    case
      when datepart(hour, GP.TimeMarkManufact) < 8 then
        dateadd(day, datediff(day, 0, GP.TimeMarkManufact) - 1, 0)
      else
        dateadd(day, datediff(day, 0, GP.TimeMarkManufact), 0)
    end as DateComplete,

    case
      when datepart(hour, GP.TimeMarkManufact) >= 8
       and datepart(hour, GP.TimeMarkManufact) < 20 then 1
      else 2
    end as nSmena

  from GlassDetails GD
  inner join GlassProcessing GP on GP.idGlassDetails = GD.ID
  inner join SectorManufact SM on SM.ID = GP.idSectorManufact

  where SM.nType = 3
    and GP.TimeMarkManufact is not null
),

ResolvedBase as
(
  select
    GB.idGlassDetails,
    GB.idGlass,
    GB.idProject,
    GB.idProjectItem,
    GB.idSawTaskMain,
    GB.Width,
    GB.Height,
    GB.idSectorManufact,
    GB.TimeMarkManufact,

    CalendarResolved.idPlanCalendar,
    GB.DateComplete,
    GB.nSmena,

    ResolvedOperator.idOperatorBrigadier,

    coalesce
    (
      ResolvedSOExact.ID,
      ResolvedSONull.ID,

      case
        when SourceSO.idOperator = ResolvedOperator.idOperatorBrigadier then
          SourceSO.ID
      end,

      BS.idSheduleOperator
    ) as idSheduleOperator

  from GlassBase GB

  left join SheduleOperator SourceSO on SourceSO.ID = nullif(GB.idSheduleOperatorSource, 0)

  left join PlanCalendarOne PC on PC.Data = GB.DateComplete
                            and PC.nSmena = GB.nSmena

  cross apply
  (
    select
      coalesce(PC.ID, SourceSO.idPlanCalendar) as idPlanCalendar
  ) CalendarResolved

  left join OperatorMap OM
    on OM.idOperator = SourceSO.idOperator
   and OM.idSectorManufact = GB.idSectorManufact

  left join BrigadierScheduleRanked BS
    on BS.idPlanCalendar = CalendarResolved.idPlanCalendar
   and BS.idSectorManufact = GB.idSectorManufact
   and BS.RowNum = 1

  cross apply
  (
    select
      case
        when OM.idOperatorBrigadier is not null then
          OM.idOperatorBrigadier

        when SourceSO.ID is not null then
          SourceSO.idOperator

        else
          BS.idOperatorBrigadier
      end as idOperatorBrigadier
  ) ResolvedOperator

  left join SheduleOperatorOne ResolvedSOExact on ResolvedSOExact.idPlanCalendar = CalendarResolved.idPlanCalendar
                                            and ResolvedSOExact.idOperator       = ResolvedOperator.idOperatorBrigadier
                                            and ResolvedSOExact.idSectorManufact = GB.idSectorManufact

  left join SheduleOperatorOne ResolvedSONull on ResolvedSONull.idPlanCalendar = CalendarResolved.idPlanCalendar
                                                 and ResolvedSONull.idOperator = ResolvedOperator.idOperatorBrigadier
                                                 and ResolvedSONull.idSectorManufact is null
)

select
  Personnel.ID,
  Personnel.Name,

  FinalSO.ID as idSheduleOperator,
  FinalSO.idOperator as idOperatorBrigadier,
  FinalSO.idTeam,

  ShedulePersonnel.KTU,
  KTU.SumKTU,

  RB.DateComplete,
  RB.nSmena,

  SectorManufact.dPriceOfUnitProd,

  count(1) as nCountDetails,

  cast
  (
    sum(1.0 * RB.Width * RB.Height) / 1000000.0
    as decimal(18, 6)
  ) as SumArea,

  cast
  (
    sum
    (
      1.0 * RB.Width * RB.Height / 1000000.0 *
      case
        when isnull(GlassWorkAdd.dCoefUZM, 0) = 0 then
          Product.dCoefUZM
        else
          GlassWorkAdd.dCoefUZM
      end
    )
    as decimal(18, 6)
  ) as SumAreaUZM,

  cast
  (
    sum
    (
      1.0 * RB.Width * RB.Height / 1000000.0 *
      case
        when isnull(GlassWorkAdd.dCoefUZM, 0) = 0 then
          Product.dCoefUZM
        else
          GlassWorkAdd.dCoefUZM
      end
    ) *
    ShedulePersonnel.KTU *
    SectorManufact.dPriceOfUnitProd /
    nullif(KTU.SumKTU, 0)

    as decimal(18, 6)
  ) as SumUE

from ResolvedBase RB
inner join Product on Product.ID = RB.idGlass
inner join SectorManufact on SectorManufact.ID = RB.idSectorManufact
inner join Project on Project.ID = RB.idProject

inner join ProjectItem on ProjectItem.ID = RB.idProjectItem

inner join ZakOperation ZAK on ZAK.idProject = ProjectItem.idProject
                              and ZAK.nGlass = ProjectItem.nGlass
                       and ZAK.nGlassTriplex = ProjectItem.nGlassTriplex

left join GlassWorkAdd on GlassWorkAdd.idProduct_Glass = Product.ID
                       and GlassWorkAdd.idProduct_Work = ZAK.idProd

inner join SheduleOperator FinalSO on FinalSO.ID = RB.idSheduleOperator

inner join
(
  select
    idSheduleOperator,
    sum(KTU) as SumKTU
  from ShedulePersonnel
  group by idSheduleOperator
) KTU on KTU.idSheduleOperator = FinalSO.ID

left join ShedulePersonnel
  on ShedulePersonnel.idSheduleOperator = FinalSO.ID

left join Personnel
  on Personnel.ID = ShedulePersonnel.idPersonnel

where isnull(Product.dCoefUZM, 0) > 0

group by
  Personnel.ID,
  Personnel.Name,

  FinalSO.ID,
  FinalSO.idOperator,
  FinalSO.idTeam,

  ShedulePersonnel.KTU,
  KTU.SumKTU,

  RB.DateComplete,
  RB.nSmena,

  SectorManufact.dPriceOfUnitProd
go

go
print convert(varchar, getdate(), 20) + ' : finish View\v_SawTaskUE_Period_Operator_ZAK_IZO.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_Task_Plot.sql'
go

-- ============================================================
-- File: View\v_Task_Plot.sql
-- ============================================================
if OBJECT_ID('v_Task_Plot', 'V') is not NULL
  drop view dbo.v_Task_Plot
go

create view v_Task_Plot    
as    
select    
  Project.idTask,    
  Project.Num,    
  isNull(ReportParam.PlotBmp, Project.Plot) as Plot,    
  isNull(ReportParam.PlotBmp, Project.Plot) as PlotBmp,    
    
  P.*,    
  Project.Commentary,    
    
  Project.GPName,    
  Project.nCount,    
  Project.bNonStandard,    
  Project.Width,    
  Project.Height,    
      
  case
    when isNull(Project.bShpros, 0) <> 0
    then 'Шпросы: ' +
         case
           when nullif(ltrim(rtrim(P.ColorInsideName)), '') is not null
           then replace(
                  dbo.f_GetGPRasInfo(Project.ID, Project.bShpros),
                  P.ColorName,
                  'наруж:' + P.ColorName + '/внутр:' + P.ColorInsideName
                )
           else dbo.f_GetGPRasInfo(Project.ID, Project.bShpros)
         end
    else ''
  end as RasInfoText,
  Project.bShpros,    
  '№ Камеры:' + ltrim(str(dbo.f_GetProjectPropInt(Project.ID, 'nCameraShpros'))) as CamNum,    
  Plot.Plot                                                                      as RasPlot,    
  Project.CommentClient    
    
from Project left join ReportParam on ReportParam.guidProject = Project.GUID    
  left outer join v_Task_Plot_Prop P  on Project.ID            = P.idProject    
  left outer join Product          G1 on G1.ID                 = Project.idGlass1    
  left outer join Product          F1 on F1.ID                 = Project.idGlassFrame1    
  left outer join Product          G2 on G2.ID                 = Project.idGlass2    
  left outer join Product          F2 on F2.ID                 = Project.idGlassFrame2    
  left outer join Product          G3 on G3.ID                 = Project.idGlass3    
  left       join Plot                on Plot.guidProject      = Project.GUID     
where    
  Project.Plot is not Null or ReportParam.PlotBmp is not Null or Plot.Plot is not null 
go

go
print convert(varchar, getdate(), 20) + ' : finish View\v_Task_Plot.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_Volume_Money_SubDivision.sql'
go

-- ============================================================
-- File: View\v_Volume_Money_SubDivision.sql
-- ============================================================
if object_id('v_Volume_Money_SubDivision', 'V') is not null
    drop view dbo.v_Volume_Money_SubDivision
go 
      
create view dbo.v_Volume_Money_SubDivision  
as  
select   
  Sum(IsNull(ProjectPrice, 0)) as SumPrice,  
  Sum(IsNull(Task.Area, 0))   as SumArea,  
  Sum(SPCount.nCount)         as SumPosCount,  
  Task.idClient,  
  Task.DateComplite           as Date,  
  Task.TypeOrder,  
  case Task.TypeOrder   
    when 0 then 'Безнал'  
    when 1 then 'Нал'  
    when 2 then 'ОБ'  
  end                         as TypeOrderName,  
  Client.Name                 as ClientName,  
  IsNull(DepotSubDivision.name, 'Цех 1') as SubDivisionName  
from   
  Task   
  inner join Client           on Task.idClient = Client.ID  
  left  join DepotSubDivision on Task.idDepotSubDivision = DepotSubDivision.ID  
  left  join  
  (  
    select  
      Project.idTask,  
      sum(Project.nCount)                            as nCount,  
      sum(IsNull(Project.SumWithNDS, 0))          as ProjectPrice,  
      sum(IsNull(Project.Area,  0) * Project.nCount) as ProjectArea  
    from   
      Project  
    group by   
      Project.idTask  
  ) SPCount on Task.ID = SPCount.idTask  
where  
  dbo.f_GetTaskState_ForReport(Task.ID) = 1 and  
  dbo.f_GetExistsRejectFromTask(Task.ID) = 0  
group by   
  Task.DateComplite,  
  Task.TypeOrder,  
  Task.idClient,  
  Client.Name,  
  IsNull(DepotSubDivision.name, 'Цех 1')  
go

go
print convert(varchar, getdate(), 20) + ' : finish View\v_Volume_Money_SubDivision.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\v_WriteMater_Task_IZO.sql'
go

-- ============================================================
-- File: View\v_WriteMater_Task_IZO.sql
-- ============================================================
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

go
print convert(varchar, getdate(), 20) + ' : finish View\v_WriteMater_Task_IZO.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\w_Invoice_4_IZO.sql'
go

-- ============================================================
-- File: View\w_Invoice_4_IZO.sql
-- ============================================================
if object_id(N'dbo.w_Invoice_4_IZO', N'V') is not null
  drop view dbo.w_Invoice_4_IZO
go

create view dbo.w_Invoice_4_IZO  
-- Вьюха для распечатки счетов-фактур, оптимизированная для больших таблиц и выборок на одну накладную  
-- вариант от 01.11.06  
-- вариант от 08.11.06  
as  
  
with TaskDepTrans as (  
  select  
    idTask,  
    Sum(Price_NDSSum) as SumDepTransAggregated  
  from  
    DepTrans  
  where  
    idDepDocType = 2 AND is2 = 1  
  group by  
    idTask  
)  
select  
--Временные  
--    1 as idTransport,  
--Task  
  Task.ID                  as TaskID,  
  Task.ID                  as idTask,  
  Task.Num                 as TaskNum,  
  Task.AccountNum          as TaskAccountNum,  
  Task.Date                as TaskDate,  
  Task.NumCalcFact,  
  dbo.f_LeaveOnlyDigits(Task.NumCalcFact,0) as NumCalcFact_OnlyDigits,  
  Task.DateComplite,  
  Task.Commentary          as CommentTask,  
  LastShip.idShip,
  LastShip.DateShip,
--Client  
  case when IsNull(Client.NameFull, '') != '' then Client.NameFull else IsNull(Client.Name, '') end as ClientName,  
  Client.NameFull          as ClientNameFull,  
  Client.DNum              as DNum,  
  Client.Adress            as ClientAdress,  
  Client.AdressSubDiv      as ClientAdressSubDiv,  
  Client.AdressDeliv       as ClientAdressDeliv,  
  CB_C.RS                  as ClientRS,  
  BK_C.Name                as ClientBank,  
  Client.UNN               as ClientUNN,  
  BK_C.BIC                 as ClientBIC,  
  CB_C.KS                  as ClientKS,  
  Client.Tel               as ClientTEL,  
  Client.KPP               as ClientKPP,  
  Client.OKOHX             as ClientOKOHX,  
  Client.OKPO              as ClientOKPO,  
  CC.ContractNum           as ClinetDogNum,  
  CC.Date                  as ClinetAgreementDate,  
  Client.CertificateNDS    as ClinetCertNDS,  
  
--Seller  
  CB_S.KS                  as SellerKS,  
  Seller.UNN               as SellerUNN,  
  BK_S.BIC                 as SellerBIC,  
  Seller.Name              as SellerName,  
  Seller.NameFull          as SellerNameFull,  
  Seller.Adress            as SellerAdress,  
  Seller.City              as SellerCity,  
  CB_S.RS                  as SellerRS,  
  BK_S.Name                as SellerBank,  
  Seller.Tel               as SellerTel,  
  Seller.KPP               as SellerKPP,  
  Seller.OKOHX             as SellerOKOHX,  
  Seller.OKPO              as SellerOKPO,  
  Seller.AccountantName    as SellerAccountantName,  
  Seller.ChiefName         as SellerChiefName,  
  Seller.CertificateNDS    as SellerCertNDS,  
  
--Shipper  
  CB_SH.KS                 as ShipperKS,  
  Shipper.UNN              as ShipperUNN,  
  BK_SH.BIC                as ShipperBIC,  
  Shipper.Name             as ShipperName,  
  Shipper.NameFull         as ShipperNameFull,  
  Shipper.Adress           as ShipperAdress,  
  Shipper.City             as ShipperCity,  
  CB_SH.RS                 as ShipperRS,  
  BK_SH.Name               as ShipperBank,  
  Shipper.Tel              as ShipperTel,  
  Shipper.KPP              as ShipperKPP,  
  Shipper.OKOHX            as ShipperOKOHX,  
  Shipper.OKPO             as ShipperOKPO,  
  Shipper.AccountantName   as ShipperAccountantName,  
  Shipper.ChiefName        as ShipperChiefName,  
  Shipper.CertificateNDS   as ShipperCertNDS,  
--Consignee  
  CB_CO.KS                 as ConsigneeKS,  
  Consignee.UNN            as ConsigneeUNN,  
  BK_CO.BIC                as ConsigneeBIC,  
  Consignee.Name           as ConsigneeName,  
  Consignee.NameFull       as ConsigneeNameFull,  
  Consignee.Adress         as ConsigneeAdress,  
  Consignee.City           as ConsigneeCity,  
  CB_CO.RS                 as ConsigneeRS,  
  BK_CO.Name               as ConsigneeBank,  
  Consignee.Tel            as ConsigneeTel,  
  Consignee.KPP            as ConsigneeKPP,  
  Consignee.OKOHX          as ConsigneeOKOHX,  
  Consignee.OKPO           as ConsigneeOKPO,  
  Consignee.AccountantName as ConsigneeAccountantName,  
  Consignee.ChiefName      as ConsigneeChiefName,  
  Consignee.CertificateNDS as ConsigneeCertNDS,  
  Consignee.AdressSubDiv   as ConsigneeAdressSubDiv,  
--Project  
  ProjectGroup.PriceOfUnit,  
  ProjectGroup.Num,  
  ProjectGroup.PriceAll,      -- Сумма без НДС  
  ProjectGroup.NDS,           -- Сумма НДС  
  ProjectGroup.PriceWithNDS,  -- Всего с НДС  
  ProjectGroup.PriceByM,  
  ProjectGroup.PriceNoNDS_M2,  
  ProjectGroup.PriceWithNDS_M2,  
  
  CAST ( ProjectGroup.MassSum AS decimal( 15,3 )) as MassSum,  
  ProjectGroup.nCountPos,  
  ProjectGroup.nCount      as nCountSum,  
  ProjectGroup.Width,  
  ProjectGroup.Height,  
  ProjectGroup.AreaSum,  
  ProjectGroup.Type,  
  ProjectGroup.idGlass1,  
  ProjectGroup.idGlassFrame1,  
  ProjectGroup.idGlass2,  
  ProjectGroup.idGlassFrame2,  
  ProjectGroup.idGlass3,  
  ProjectGroup.bIsArgon1,  
  ProjectGroup.bIsArgon2,  
  ProjectGroup.Glass1Name,  
  ProjectGroup.GlassFrame1Name,  
  ProjectGroup.Glass2Name,  
  ProjectGroup.GlassFrame2Name,  
  ProjectGroup.Glass3Name,  
  ProjectGroup.GlassFrame3Name,  
  ProjectGroup.Glass4Name,  
  ProjectGroup.Commentary     as ProjComment,  
  ProjectGroup.CommentClient  as Mark,  
  ProjectGroup.CamCount,  
  
  ES.IsEnergySafe,  
  
  case   
    when ProjectGroup.CamCount = 0                         then 'Стекло в нарезку'  
    when ProjectGroup.CamCount = 1 and ES.IsEnergySafe = 1 then 'Однокамерный энергосберегающий стеклопакет'  
    when ProjectGroup.CamCount = 2 and ES.IsEnergySafe = 1 then 'Двухкамерный энергосберегающий стеклопакет'  
    when ProjectGroup.CamCount = 1                         then 'Однокамерный стеклопакет'  
    when ProjectGroup.CamCount = 2                         then 'Двухкамерный стеклопакет'  
  end as CamCountDescription,  
    
  case   
    when ProjectGroup.CamCount = 0                         then 80.00  
    when ProjectGroup.CamCount = 1 and ES.IsEnergySafe = 1 then 75.00  
    when ProjectGroup.CamCount = 2 and ES.IsEnergySafe = 1 then 65.00  
    when ProjectGroup.CamCount = 1                         then 80.00  
    when ProjectGroup.CamCount = 2                         then 72.00  
  end as LightTransmissionCoefficient,  
   
  case   
    when ProjectGroup.CamCount = 0                         then 0.32  
    when ProjectGroup.CamCount = 1 and ES.IsEnergySafe = 1 then 0.58  
    when ProjectGroup.CamCount = 2 and ES.IsEnergySafe = 1 then 0.72  
    when ProjectGroup.CamCount = 1                         then 0.32  
    when ProjectGroup.CamCount = 2                         then 0.44  
  end as HeatResistance,  
  
  case   
    when ProjectGroup.CamCount = 0                         then -45.00  
    when ProjectGroup.CamCount = 1 and ES.IsEnergySafe = 1 then -45.00  
    when ProjectGroup.CamCount = 2 and ES.IsEnergySafe = 1 then -45.00  
    when ProjectGroup.CamCount = 1                         then -45.00  
    when ProjectGroup.CamCount = 2                         then -45.00  
  end as DewPoint,  
  
  case   
    when ProjectGroup.CamCount = 0                         then 25.00  
    when ProjectGroup.CamCount = 1 and ES.IsEnergySafe = 1 then 26.00  
    when ProjectGroup.CamCount = 2 and ES.IsEnergySafe = 1 then 28.00  
    when ProjectGroup.CamCount = 1                         then 25.00  
    when ProjectGroup.CamCount = 2                         then 27.00  
  end as SoundInsulation,  
  
--Прочие  
  DepotSubDivision.Name  as DepotName,  
  DepotSubDivision.ManagerName,  
  DepotSubDivision.Tel   as DepotSubDivisionTel,  
  DepotSubDivision.KPP   as DepotSubDivisionKPP,  
  DepotSubDivision.InvoiceChiefName ,  
  DepotSubDivision.InvoiceAccountantName,  
  DepotSubDivision.AddTo_NumInvoice,  
  DepotSubDivision.InvoiceResponsName_1,  
  DepotSubDivision.InvoiceResponsName_2,  
  DepotSubDivision.InvoiceOrderNum_1,  
  DepotSubDivision.InvoiceOrderNum_2,  
  DepotSubDivision.InvoiceOrderDate_1,  
  DepotSubDivision.InvoiceOrderDate_2,  
  case  when IsPriceByCount = 1  
        then 'шт.'  
        else 'кв.м.'  
  end                    as UnitName,  
  case  when IsPriceByCount = 1  
        then 'шт.'  
        else 'кв.м.'  
  end                    as Unit,  
  G1.Name                as GlassFrame1,  
--Расчетные  
  convert(varchar(2), NDS.NDS) + ' %' as tax_rate,  
  1                      as Row,  
  
  case  when IsPriceByCount = 1  
        then ProjectGroup.nCount  
        else ProjectGroup.AreaSum  
  end   as CountUnit,  
  
  case  when IsPriceByCount = 1  
        then ProjectGroup.nCount  
        else ProjectGroup.AreaSum  
  end   as kvo,              -- для совместимости с аксцесом  
  
  -- Имя для счёт-фактуры:  
  cast(ProjectGroup.Num as varchar) + '.' +  
   case when IsNull(Product.Type, 0) = 4  
        then ProjectGroup.GPName  
        when IsNull(Product.Type, 0) > 1  
        then Product.Name  
  else  
  
  --case when IsNull(G2.Name, '') = '' then 'Стекло ' else 'Стеклопакет ' end +  
  ProjectGroup.CamCountText  + ' ' +  
  
  ProjectGroup.GPName  
  + ' , '  
  + cast(ProjectGroup.Width  as varchar) + 'x'  
  + cast(ProjectGroup.Height as varchar) + ', '  
  + cast(ProjectGroup.nCount as varchar) + 'шт.'  
  + ProjectGroup.RasInfoText  
  /*+ IsNull (case ProjectGroup.Val  
              when 0 then '.'  
              else ',' + cast(ProjectGroup.Val as varchar) + 'шпр.секц.'  
            end, '.'  
           )   */  
  end as naim,  
  
  -- Имя для счёт-фактуры:  
  case when IsNull(Product.Type, 0) = 4  
       then ProjectGroup.GPName  
       when IsNull(Product.Type, 0) > 1  
       then Product.Name  
       else ProjectGroup.CamCountText  
         /*  
         case when IsNull(G2.Name, '') = ''  
         then 'Стекло '  
         else 'Стеклопакет '  
         end  
         */  
  
  +  ProjectGroup.GPNameNoM1  
  + ' , '  
  + cast(ProjectGroup.Width  as varchar) + 'x'  
  + cast(ProjectGroup.Height as varchar) + ', '  
  + cast(ProjectGroup.nCount as varchar) + 'шт.'  
  + ProjectGroup.RasInfoText   
  /*IsNull (case ProjectGroup.Val  
              when 0 then '.'  
              else ',' + cast(ProjectGroup.Val as varchar) + 'шпр.секц.'  
            end, '.'  
           )*/   
  end as [Name],  
      
  -- 28.03.2014 [YK] Наименование без порядкового номера (попросил МаксГласс).  
  case when IsNull(Product.Type, 0) = 4 then ProjectGroup.GPName  
       when IsNull(Product.Type, 0) > 1 then Product.Name  
       else ProjectGroup.CamCountText  
         /*   
         case when IsNull(G2.Name, '') = ''  
         then 'Стекло '  
         else 'Стеклопакет '  
         end   
         */  
  + ProjectGroup.GPName  
  + ' , '  
  + cast(ProjectGroup.Width  as varchar) + 'x'  
  + cast(ProjectGroup.Height as varchar) + ', '  
  + cast(ProjectGroup.nCount as varchar) + 'шт.'  
  + ProjectGroup.RasInfoText   
  --IsNull(case ProjectGroup.Val when 0 then '.' else ',' + cast(ProjectGroup.Val as varchar) + 'шпр.секц.' end, '.')   
    
  end as naim_without_num,  
    
-- второй вариант имени  
  cast(ProjectGroup.Num as varchar) + '.' +  
  case when IsNull(Product.Type, 0) = 4  
       then ProjectGroup.GPName  
       when IsNull(Product.Type, 0) > 1  
       then Product.Name  
  else ProjectGroup.CamCountText  
   /*  
   case when IsNull(G2.Name, '') = ''  
   then 'Стекло '  
   else 'Стеклопакет '  
   end   
   */  
  + ProjectGroup.GPName  
  + ' , '  
  + cast(ProjectGroup.Width  as varchar) + 'x'  
  + cast(ProjectGroup.Height as varchar) + ', '  
  + cast(ProjectGroup.AreaSum / case ProjectGroup.nCount when 0 then 1 else ProjectGroup.nCount end as varchar) + ' кв.м.'  
  + ProjectGroup.RasInfoText   
  --IsNull(case ProjectGroup.Val when 0 then '.' else ',' + cast(ProjectGroup.Val as varchar) + 'шпр.секц.' end, '.')   
    
  end as naim2,  
  
  --[SE] Третий вариант имени  
 cast(ProjectGroup.Num as varchar) + '.' +  
  case when IsNull(Product.Type, 0) = 4  
       then ProjectGroup.GPName  
       when IsNull(Product.Type, 0) > 1  
       then Product.Name  
  else  
   case when IsNull(G2.Name, '') = ''  
        then 'Стекло '  
        when IsNull(G3.Name, '') = ''  
        then 'СПО '  
   else 'СПД '  
   end +  
  
  ProjectGroup.GPName  
  + ' , '  
  + cast(ProjectGroup.Width  as varchar) + 'x'  
  + cast(ProjectGroup.Height as varchar) + ', '  
  + cast(ProjectGroup.nCount as varchar) + 'шт.'  
  + ProjectGroup.RasInfoText  
  --IsNull (case ProjectGroup.Val when 0 then '.' else ',' + cast(ProjectGroup.Val as varchar) + 'шпр.секц.'  end, '.' )   
    
  end as naim3,  
  
  ProjectGroup.GPName as Name_M1,  
  
  IsNull(DepotSubDivision.Address, IsNull(Seller.AdressSubDiv, Seller.Adress)) as SubDivisionAddress,  
  
  IsNull(DepotSubDivision.KPP, Seller.KPP)     as SubDivisionKPP,  
  Task.Komission,  
  Task.DatePayDoc,  
  ProjectGroup.Num         as PrjNum,  
  Task.Price               as PriceTask,  
  
  -- Вид стеклопакета:  
  
  ProjectGroup.ProjGPName as ProjGPName,  
  ProjectGroup.GPName as GPName,  
  ProjectGroup.GPName  
  + ','  
  + cast(ProjectGroup.Width  as varchar) + 'x'  
  + cast(ProjectGroup.Height as varchar) as GPNameSize,  
  ProjectGroup.idProd,  
  CVC.d_iNum                             as bVisibleProjComment,  
  ProjectGroup.RasInfoText,  
  ProjectGroup.GPNameStr,  
  NDS.Name                               as NDSOutName,  
  Product.Type                           as ProductType,  
  IsNull(TDT.SumDepTransAggregated, 0) as SumDepTrans  
from  
  Task  
  inner join Client Seller     on Seller.ID    = Task.idSeller  
  inner join Client            on Client.ID    = Task.idClient  
  inner join NDS               on NDS.ID       = Task.idNDS  
  left  join ClientContract CC on CC.ID        = Task.idClientContract  
  left  join Client Shipper    on Shipper.ID   = Task.idShipper  
  left  join Client Consignee  on Consignee.ID = Task.idConsignee  
  left  join ClientBank CB_C   on CB_C.ID      = Task.idClientBank_Client    -- 111222 [SB] Теперь KS   и RS  лежат тут.  
  left  join Bank BK_C         on BK_C.ID      = CB_C.idBank                 -- 111222 [SB] Теперь Bank и BIC лежат тут.  
  left  join ClientBank CB_S   on CB_S.ID      = Task.idClientBank_Seller    -- 111222 [SB] Теперь KS   и RS  лежат тут.  
  left  join Bank BK_S         on BK_S.ID      = CB_S.idBank                 -- 111222 [SB] Теперь Bank и BIC лежат тут.  
  left  join ClientBank CB_SH  on CB_SH.ID     = Task.idClientBank_Shipper   -- 111222 [SB] Теперь KS   и RS  лежат тут.  
  left  join Bank BK_SH        on BK_SH.ID     = CB_SH.idBank                -- 111222 [SB] Теперь Bank и BIC лежат тут.  
  left  join ClientBank CB_CO  on CB_CO.ID     = Task.idClientBank_Consignee -- 111222 [SB] Теперь KS   и RS  лежат тут.  
  left  join Bank BK_CO        on BK_CO.ID     = CB_CO.idBank                -- 111222 [SB] Теперь Bank и BIC лежат тут.  
  inner join (  
                    select  
                      Project.ID,  
                      Project.idTask,  
                      Project.idProd,  
                      Project.Num,  
                      Project.Width,  
                      Project.Height,  
                      dbo.f_GetGPFormula(Project.ID, 'M1', 0, 0) as GPName,  
                      dbo.f_GetGPFormula(Project.ID, '',   0, 0) as GPNameNoM1,  
                      Project.GPName                         as ProjGPName,  
                      Project.PriceNoNds                     as PriceOfUnit,  
                      Project.PriceByM                       as PriceByM,  
                      Project.PriceNoNDS_M2,  
                      Project.PriceWithNDS_M2,  
                      sum(Project.SumNoNDS           )       as PriceAll,      -- Сумма без НДС  
                      sum(Project.SumNDS             )       as NDS,           -- Сумма НДС  
                      sum(Project.SumWithNDS         )       as PriceWithNDS,  -- Всего с НДС  
                      sum(Project.Mass * Project.nCount)     as MassSum,  
                      sum(Project.nCount             )       as nCountPos,  
                      sum(Project.nCount             )       as nCount,  
                      sum(Project.Area*Project.nCount)       as AreaSum,  
                      sum(w_propObjectAll_nCountSection.Val) as Val,  
                      Project.Type,  
                      Project.idGlass1,  
                      Project.idGlassFrame1,  
                      Project.idGlass2,  
                      Project.idGlassFrame2,  
                      Project.idGlass3,  
                      Project.bIsArgon1,  
                      Project.bIsArgon2,  
                      dbo.f_GetGPItemInfo(Project.ID, 1, 5)                as Glass1Name,  
                      dbo.f_GetGPItemInfo(Project.ID, 1, 6)                as GlassFrame1Name,  
                      dbo.f_GetGPItemInfo(Project.ID, 2, 5)                as Glass2Name,  
                      dbo.f_GetGPItemInfo(Project.ID, 2, 6)                as GlassFrame2Name,  
                      dbo.f_GetGPItemInfo(Project.ID, 3, 5)                as Glass3Name,  
                      dbo.f_GetGPItemInfo(Project.ID, 3, 6)                as GlassFrame3Name,  
                      dbo.f_GetGPItemInfo(Project.ID, 4, 5)                as Glass4Name,  
                      Project.IsPriceByCount,  
                      Project.Commentary,  
                      Project.CommentClient,  
                      case   
                        when Project.CamCount = 0 then 'Стекло'  
                        when Project.CamCount = 1 then 'СПО'  
                        else 'СПД'  
                      end as CamCountText,  
                      Project.CamCount,  
                      dbo.f_GetGPRasInfo(Project.ID, Project.bShpros) as RasInfoText,  
                        
                      case when Project.CamCount = 0 then 'Стекло ' else 'Стеклопакет ' end +  
                      case when Project.CamCount > 0 then ''        else ''             end +  
                      Project.GPName + ' ' + ltrim(str(Project.Width)) + ' x ' +  ltrim(str(Project.Height)) +  
                      case when Project.bShpros <> 0 then ' ' + dbo.f_GetGPRasInfo(Project.ID, Project.bShpros) +   
                                                          ' ' + ltrim(str((select sum(LengReal) from RasShrink where idProject = Project.ID))) +   
                                                          'мм'   
                      else ''   
                      end as GPNameStr  
                    from  
                      Project left outer join w_propObjectAll_nCountSection on Project.ID = w_propObjectAll_nCountSection.idProject  
                    group by  
                      Project.idTask,  
                      Project.idProd,  
                      Project.IsPriceByCount,  
                      Project.Height,  
                      Project.Width,  
                      Project.GPName,  
                      Project.ID,  
                      Project.idGlass1,  
                      Project.idGlassFrame1,  
                      Project.idGlass2,  
                      Project.idGlassFrame2,  
                      Project.idGlass3,  
                      Project.Num,  
                      Project.bIsArgon1,  
                      Project.bIsArgon2,  
                      Project.PriceNoNDS,  
                      Project.PriceByM,  
                      Project.PriceNoNDS_M2,  
                      Project.PriceWithNDS_M2,  
                      Project.Type,  
                      Project.IsPriceByCount,  
                      Project.Commentary,  
                      Project.CommentClient,  
                      case  
                        when Project.IsPriceByCount = 1 then convert(decimal(9, 2), Project.Price / (case Project.nCount when 0 then 1   else Project.nCount end))  
                        when Project.IsPriceByCount = 0 then convert(decimal(9, 2), Project.Price / (case Project.Area   when 0 then 0.1 else Project.Area   end))  
                      end,  
                      dbo.f_GetGPFormula(Project.ID, 'M1', 0, 0),  
                      dbo.f_GetGPFormula(Project.ID, '',   0, 0),  
                      dbo.f_GetGPRasInfo(Project.ID, Project.bShpros),  
                      Project.CamCount,  
                      Project.bShpros,  
                      Project.nCount  
                   )  as ProjectGroup                 on ProjectGroup.idTask = Task.ID  
  outer apply (
    select top (1)
        Tr1.idShip,
        S1.Date as DateShip
    from Transport Tr1
    left join Ship S1 on S1.ID = Tr1.idShip
    where Tr1.idTask = Task.ID
    order by S1.Date desc, Tr1.idShip desc
  ) LastShip
  left outer join (  
                    select  
                        P.ID as ProjectID,  
                        CASE  
                            WHEN G1_e.IsEnergySafe = 1 OR G2_e.IsEnergySafe = 1 OR G3_e.IsEnergySafe = 1 THEN 1  
                            ELSE 0  
                        END AS IsEnergySafe  
                    from Project P  
                    left outer join Product G1_e on G1_e.ID = P.idGlass1  
                    left outer join Product G2_e on G2_e.ID = P.idGlass2  
                    left outer join Product G3_e on G3_e.ID = P.idGlass3  
                  ) as ES on ES.ProjectID = ProjectGroup.ID   
  left  outer join DepotSubDivision                   on DepotSubDivision.ID = Task.idDepotSubDivision  
  left  outer join Product                            on Product.ID          = ProjectGroup.idProd  
  left  outer join Product G1                         on G1.ID               = ProjectGroup.idGlass1  
  left  outer join Product F1                         on F1.ID               = ProjectGroup.idGlassFrame1  
  left  outer join Product G2                         on G2.ID               = ProjectGroup.idGlass2  
  left  outer join Product F2                         on F2.ID               = ProjectGroup.idGlassFrame2  
  left  outer join Product G3                         on G3.ID               = ProjectGroup.idGlass3  
  left  outer join Unit                               on Unit.ID             = Product.idUnit  
  left  outer join Config  CVC                        on CVC.Name            = 'bVisibleProjCommentForTN'  
  left  join TaskDepTrans  TDT                        on TDT.idTask   = Task.ID  
where  
  Task.CalcType in(0, 1, 4, 5)  
  

go
print convert(varchar, getdate(), 20) + ' : finish View\w_Invoice_4_IZO.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\w_TaskMaterComing_IZO.sql'
go

-- ============================================================
-- File: View\w_TaskMaterComing_IZO.sql
-- ============================================================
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

go
print convert(varchar, getdate(), 20) + ' : finish View\w_TaskMaterComing_IZO.sql'
go

print convert(varchar, getdate(), 20) + ' : start View\w_TaskQuick.sql'
go

-- ============================================================
-- File: View\w_TaskQuick.sql
-- ============================================================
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


go
print convert(varchar, getdate(), 20) + ' : finish View\w_TaskQuick.sql'
go

/* ============================================================
   Function
   ============================================================ */


print convert(varchar, getdate(), 20) + ' : start Function\f_ClientDebt.sql'
go

-- ============================================================
-- File: Function\f_ClientDebt.sql
-- ============================================================
if exists (select * from dbo.sysobjects where id = object_id(N'[dbo].[f_ClientDebt]') and xtype in (N'FN', N'IF', N'TF'))
drop function [dbo].f_ClientDebt
go

create function dbo.f_ClientDebt( @EndDate datetime ) returns table
as
return
(
  with ClientTypes as (
    -- Все типы заказов клиента
    select distinct T.idClient as ClientID, T.TypeOrder as Type
    from Task T
    where T.DateComplite < dateadd(day, 1, cast(@EndDate as date))
      and dbo.f_GetState_ForPayment(T.nState, 2) = 1
      and ltrim(isnull(T.AccountNum, '')) not like N'ПС%'
      and ltrim(isnull(T.AccountNum, '')) not like N'ВС%'
      and isnull(T.Commentary, '') not like N'%Переделка брака%'

    union

    -- Все типы оплат клиента
    select distinct P.idClient as ClientID, P.nType as Type
    from Payment P
    where P.DatePay < dateadd(day, 1, cast(@EndDate as date))
  ),
  OrderSums as (
    -- Суммы заказов по клиентам и типам
    select
        T.idClient as ClientID,
        T.TypeOrder as Type,
        sum(cast(round(isnull(T.Price, 0), 2) as decimal(19, 2))) as TotalOrderAmount,
        sum(cast(round(isnull(T.Paid, 0), 2) as decimal(19, 2))) as TotalPaidAmount
    from Task T
    where T.DateComplite < dateadd(day, 1, cast(@EndDate as date))
      and dbo.f_GetState_ForPayment(T.nState, 2) = 1
      and ltrim(isnull(T.AccountNum, '')) not like N'ПС%'
      and ltrim(isnull(T.AccountNum, '')) not like N'ВС%'
      and isnull(T.Commentary, '') not like N'%Переделка брака%'
    group by T.idClient, T.TypeOrder
  ),
  PaymentSums as (
    -- Суммы оплат по клиентам и типам
    select
        P.idClient as ClientID,
        P.nType as Type,
        sum(cast(round(isnull(P.SumPay, 0), 2) as decimal(19, 2))) as TotalPaymentAmount,
        sum(cast(round(isnull(P.SumAlloc, 0), 2) as decimal(19, 2))) as TotalAllocatedAmount
    from Payment P
    where P.DatePay < dateadd(day, 1, cast(@EndDate as date))
    group by P.idClient, P.nType
  ),
  Result as (
    select
        C.Name as ClientName,
        U.ManagerName,
        CT.Type,
        cast(isnull(OS.TotalOrderAmount, 0) as decimal(19, 2)) as OrderAmount,
        cast(isnull(PS.TotalPaymentAmount, 0) as decimal(19, 2)) as PaymentAmount
    from Client C
    join ClientTypes CT on CT.ClientID = C.ID
    left join OrderSums OS on OS.ClientID = C.ID and OS.Type = CT.Type
    left join PaymentSums PS on PS.ClientID = C.ID and PS.Type = CT.Type
    left join Users U on U.ID = C.idUsers_PrimaryManager
  )

  select
      R.ClientName,
      R.ManagerName,
      R.Type,
      R.OrderAmount,
      R.PaymentAmount,
      case
        when R.OrderAmount > R.PaymentAmount then 1 -- Заказов больше
        when R.OrderAmount < R.PaymentAmount then 2 -- Платежей больше
        else 3 -- Равны
      end as AmountComparison
  from Result R
)
go

go
print convert(varchar, getdate(), 20) + ' : finish Function\f_ClientDebt.sql'
go

print convert(varchar, getdate(), 20) + ' : start Function\f_GetNextAccountNum_BW.sql'
go

-- ============================================================
-- File: Function\f_GetNextAccountNum_BW.sql
-- ============================================================
if exists(select 1 from dbo.sysobjects where id = object_id(N'[dbo].[f_GetNextAccountNum_BW]') and xtype in (N'FN', N'IF', N'TF'))
  drop function dbo.f_GetNextAccountNum_BW
go

create function dbo.f_GetNextAccountNum_BW (@idClient int, @TypeOrder int, @idTaskExlude int)
returns varchar(100)
as
begin
  declare @num                 varchar(100),
          @TypeOrder1          int,
          @TypeOrder2          int,
          @TargetDate          datetime,
          @DateFrom            datetime,
          @DateTo              datetime,
          @TaskAccountNum_Type int,
          @sTaskPrefix         varchar(10),
          @nTaskAccountNum     int,
          @nDeletedAccountNum  int,
          @DeletedNumberRange  int

  -- Допустимое отклонение удаленного номера от последнего действующего номера.
  -- Если установить 0, удаленные номера не будут влиять на формирование следующего номера.
  set @DeletedNumberRange = 5

  select @sTaskPrefix = d_string from Config where Name = 'AccountNumPrefix'

  set @sTaskPrefix = isnull(@sTaskPrefix, '')

  -- 0 - отдельная нумерация для каждого клиента; 1 - общая нумерация.
  select @TaskAccountNum_Type = d_iNum
  from Config
  where Name = 'TaskAccountNum'

  set @TaskAccountNum_Type = isnull(@TaskAccountNum_Type, 0)

  -- При изменении существующего заказа используем год заказа.
  -- Для нового заказа используем текущий год.
  select @TargetDate = T.Date
  from Task T
  where T.ID = @idTaskExlude

  set @TargetDate = isnull(@TargetDate, getdate())
  set @DateFrom   = dateadd(year, datediff(year, 0, @TargetDate), 0)
  set @DateTo     = dateadd(year, 1, @DateFrom)

  -- Заказы с TypeOrder 1 и 2 используют одну серию нумерации.
  if @TypeOrder = 1
  begin
    set @TypeOrder1 = 1
    set @TypeOrder2 = 2
  end
  else
  begin
    set @TypeOrder1 = 0
    set @TypeOrder2 = 0
  end

  if @TypeOrder <> 1
  begin
    -- Для TypeOrder 0 используются номера с префиксом С0, например С099 или С0100.
    select @nTaskAccountNum = max(try_cast(stuff(T.AccountNum, 1, len(@sTaskPrefix), '') as int))
    from Task T
    where
      (T.idClient = @idClient or @TaskAccountNum_Type = 1) and
      T.ID <> @idTaskExlude and
      (T.TypeOrder in (@TypeOrder1, @TypeOrder2) or @TaskAccountNum_Type = 1) and
      T.Date >= @DateFrom and
      T.Date < @DateTo and
      left(T.AccountNum, len(@sTaskPrefix) + 1) = @sTaskPrefix + '0' and
      T.AccountNum not like '%[_]%' and
      try_cast(stuff(T.AccountNum, 1, len(@sTaskPrefix), '') as int) is not null and

      -- Временные исключения для ошибочно присвоенных номеров.
      not (T.idClient = 1269 and T.AccountNum in ('С0411', 'С0412', 'С0413', 'С0414')) and
      not (T.idClient = 900 and T.AccountNum in ('С384794', 'С384795'))

    set @nTaskAccountNum = isnull(@nTaskAccountNum, 0)

    -- В Task_Deleted отсутствует TypeOrder, поэтому определяем его по префиксу С0.
    -- Поврежденные номера, отличающиеся от последнего действующего больше чем на 5, не учитываем.
    select @nDeletedAccountNum = max(try_cast(stuff(TD.AccountNum, 1, len(@sTaskPrefix), '') as int))
    from Task_Deleted TD
    where
      (TD.idClient = @idClient or @TaskAccountNum_Type = 1) and
      TD.ID <> @idTaskExlude and
      TD.Date >= @DateFrom and
      TD.Date < @DateTo and
      left(TD.AccountNum, len(@sTaskPrefix) + 1) = @sTaskPrefix + '0' and
      TD.AccountNum not like '%[_]%' and
      try_cast(stuff(TD.AccountNum, 1, len(@sTaskPrefix), '') as int) is not null and
      try_cast(stuff(TD.AccountNum, 1, len(@sTaskPrefix), '') as int) >=
        case
          when @nTaskAccountNum > @DeletedNumberRange then @nTaskAccountNum - @DeletedNumberRange
          else 1
        end and
      try_cast(stuff(TD.AccountNum, 1, len(@sTaskPrefix), '') as int) <= @nTaskAccountNum + @DeletedNumberRange

    set @num = cast
    (
      case
        when isnull(@nDeletedAccountNum, 0) > @nTaskAccountNum then @nDeletedAccountNum
        else @nTaskAccountNum
      end + 1
      as varchar(100)
    )

    set @num = @sTaskPrefix + '0' + @num
  end
  else
  begin
    -- Для TypeOrder 1 и 2 используются номера с префиксом С, но не С0, например С99 или С100.
    select @nTaskAccountNum = max(try_cast(stuff(T.AccountNum, 1, len(@sTaskPrefix), '') as int))
    from Task T
    where
      (T.idClient = @idClient or @TaskAccountNum_Type = 1) and
      T.ID <> @idTaskExlude and
      (T.TypeOrder in (@TypeOrder1, @TypeOrder2) or @TaskAccountNum_Type = 1) and
      T.Date >= @DateFrom and
      T.Date < @DateTo and
      left(T.AccountNum, len(@sTaskPrefix)) = @sTaskPrefix and
      left(T.AccountNum, len(@sTaskPrefix) + 1) <> @sTaskPrefix + '0' and
      T.AccountNum not like '%[_]%' and
      try_cast(stuff(T.AccountNum, 1, len(@sTaskPrefix), '') as int) is not null

    set @nTaskAccountNum = isnull(@nTaskAccountNum, 0)

    -- Для удаленных заказов определяем TypeOrder 1 или 2 по префиксу С, исключая номера с префиксом С0.
    select @nDeletedAccountNum = max(try_cast(stuff(TD.AccountNum, 1, len(@sTaskPrefix), '') as int))
    from Task_Deleted TD
    where
      (TD.idClient = @idClient or @TaskAccountNum_Type = 1) and
      TD.ID <> @idTaskExlude and
      TD.Date >= @DateFrom and
      TD.Date < @DateTo and
      left(TD.AccountNum, len(@sTaskPrefix)) = @sTaskPrefix and
      left(TD.AccountNum, len(@sTaskPrefix) + 1) <> @sTaskPrefix + '0' and
      TD.AccountNum not like '%[_]%' and
      try_cast(stuff(TD.AccountNum, 1, len(@sTaskPrefix), '') as int) is not null and
      try_cast(stuff(TD.AccountNum, 1, len(@sTaskPrefix), '') as int) >=
        case
          when @nTaskAccountNum > @DeletedNumberRange then @nTaskAccountNum - @DeletedNumberRange
          else 1
        end and
      try_cast(stuff(TD.AccountNum, 1, len(@sTaskPrefix), '') as int) <= @nTaskAccountNum + @DeletedNumberRange

    set @num = cast
    (
      case
        when isnull(@nDeletedAccountNum, 0) > @nTaskAccountNum then @nDeletedAccountNum
        else @nTaskAccountNum
      end + 1
      as varchar(100)
    )

    set @num = @sTaskPrefix + @num
  end

  return @num
end
go

go
print convert(varchar, getdate(), 20) + ' : finish Function\f_GetNextAccountNum_BW.sql'
go

print convert(varchar, getdate(), 20) + ' : start Function\f_SawTaskUE_Period_Detail_Shipment.sql'
go

-- ============================================================
-- File: Function\f_SawTaskUE_Period_Detail_Shipment.sql
-- ============================================================
if exists (select * from dbo.sysobjects where id = object_id(N'[dbo].[f_SawTaskUE_Period_Detail_Shipment]') and xtype in (N'FN', N'IF', N'TF'))
drop function [dbo].f_SawTaskUE_Period_Detail_Shipment
go

create function dbo.f_SawTaskUE_Period_Detail_Shipment (@DateBeg datetime,  @DateEnd datetime,  @idTeam  int) returns table  
-- Список отгрузки
as return  
(  
  select   
    Task.ID                  as idTask,  
    Task.AccountNum,  
    SawTaskMain.ID           as idSawTask,  
    SawTaskMain.Name         as SawTaskName,  
    Ship.Date                as DateComplete,     
  
    Product.ID               as idGlass,  
    Product.Name             as GlassName,  
  
    count(1)                 as nCountDetails,  
  
    Project.GPName,  
    round(sum((GlassDetails.Width *  GlassDetails.Height)/1000000.0), 2) as SumArea,  
    round(sum((GlassDetails.Width *  GlassDetails.Height)/1000000.0), 2) as SumAreaUZM  
  
  from  
    GlassDetails   
      inner join BarCode on BarCode.ID = GlassDetails.idBarCode
      inner join Operator on Operator.ID = BarCode.idOperator
      inner join OperatorGroupItem on Operator.ID = OperatorGroupItem.idOperator
      inner join OperatorGroup on OperatorGroup.ID = OperatorGroupItem.idOperatorGroup
      inner join Product         on Product.ID         = GlassDetails.idGlass  
      inner join SawTaskMain     on SawTaskMain.ID     = GlassDetails.idSawTaskMain  
      inner join Project         on Project.ID         = GlassDetails.idProject  
      inner join Task            on Task.ID            = Project.idTask
      inner join PyramidCompleted on PyramidCompleted.ID = BarCode.idPyramidCompleted
      left join Ship on Ship.GUID = PyramidCompleted.guidShip

  where  
    IsNull(BarCode.nState, 0) & 128 = 128 and
    IsNull(Operator.ID, 0) != 0 and
    IsNull(Ship.bLock, 0) = 1 and
    Ship.Date >= @DateBeg and
    Ship.Date <= @DateEnd
  group by  
    Task.ID,  
    Task.AccountNum,  
    SawTaskMain.ID,  
    SawTaskMain.Name,  
    Project.GPName,  
    Ship.Date, 
    Product.ID,  
    Product.Name  
)  

go
print convert(varchar, getdate(), 20) + ' : finish Function\f_SawTaskUE_Period_Detail_Shipment.sql'
go

print convert(varchar, getdate(), 20) + ' : start Function\f_SawTaskUE_Period_Operator_Shipment.sql'
go

-- ============================================================
-- File: Function\f_SawTaskUE_Period_Operator_Shipment.sql
-- ============================================================
if exists (select * from dbo.sysobjects where id = object_id(N'[dbo].[f_SawTaskUE_Period_Operator_Shipment]') and xtype in (N'FN', N'IF', N'TF'))
drop function [dbo].f_SawTaskUE_Period_Operator_Shipment
go

create function dbo.f_SawTaskUE_Period_Operator_Shipment (@DateBeg datetime,  @DateEnd datetime,  @idTeam  int) returns table  
-- Список марок из хренилища, у которых нет слоёв покраски  
as return  
(  
  select   
    Personnel.ID,  
    Personnel.Name,  
    OGI_Main.Coef as KTU,  
    KTU.SumKTU,  
    Ship.Date as DateComplete,  
  
    25 as dPriceOfUnitProd,  
  
    count(1)                                                             as nCountDetails,  
    round(sum((GlassDetails.Width *  GlassDetails.Height)/1000000.0), 2) as SumArea,  
    round(sum((GlassDetails.Width *  GlassDetails.Height)/1000000.0), 2) as SumAreaUZM,  
  
    round(sum((GlassDetails.Width *  GlassDetails.Height)/1000000.0) * OGI_Main.Coef * 25/KTU.SumKTU, 2) as SumUE  
  from  
    GlassDetails   
      inner join Product         on Product.ID        = GlassDetails.idGlass  
      inner join Project         on Project.ID        = GlassDetails.idProject  
      inner join BarCode on BarCode.ID = GlassDetails.idBarCode
      inner join Operator on Operator.ID = BarCode.idOperator
      inner join OperatorGroupItem on Operator.ID = OperatorGroupItem.idOperator
      inner join OperatorGroup on OperatorGroup.ID = OperatorGroupItem.idOperatorGroup
      inner join OperatorGroupItem OGI_Main on OGI_Main.idOperatorGroup = OperatorGroup.ID
      inner join Operator OperatorMain on OperatorMain.ID = OGI_Main.idOperator
      left join Personnel on Personnel.ID = OperatorMain.idPersonnel
  
      inner join SawTaskMain      on SawTaskMain.ID     = GlassDetails.idSawTaskMain  

      inner join PyramidCompleted on PyramidCompleted.ID = BarCode.idPyramidCompleted
      left join Ship on Ship.GUID = PyramidCompleted.guidShip
      cross apply
      (
          select sum(OGI2.Coef) as SumKTU
          from OperatorGroupItem OGI2
          where OGI2.idOperatorGroup = OperatorGroup.ID
      ) KTU
  where  
    IsNull(BarCode.nState, 0) & 128 = 128 and
    IsNull(Operator.ID, 0) != 0 and
    IsNull(Ship.bLock, 0) = 1 and
    Ship.Date >= @DateBeg and
    Ship.Date <= @DateEnd
  group by  
    Personnel.ID,  
    Personnel.Name,  
    OGI_Main.Coef,  
    KTU.SumKTU,  
    Ship.Date
)  

go
print convert(varchar, getdate(), 20) + ' : finish Function\f_SawTaskUE_Period_Operator_Shipment.sql'
go

/* ============================================================
   SP
   ============================================================ */


print convert(varchar, getdate(), 20) + ' : start SP\sp_CreateSheduleOperator_IZO.sql'
go

-- ============================================================
-- File: SP\sp_CreateSheduleOperator_IZO.sql
-- ============================================================
if object_id('dbo.sp_CreateSheduleOperator_IZO', 'P') is not null
  drop procedure dbo.sp_CreateSheduleOperator_IZO
go

-- [ao] создать оператора    
create procedure sp_CreateSheduleOperator_IZO @idOperator int, @date datetime, @idSheduleOperatorNew int output    
as    
begin    
  set nocount on    
    
  set @idSheduleOperatorNew = null    
    
  -- Ищем есть ли такой, чтобы не двоить    
  select     
    @idSheduleOperatorNew = ID     
  from     
    SheduleOperator    
  where    
    idOperator = @idOperator and    
    @date >= dtBegin         and    
    @date <  dtEnd    
    
  if @idSheduleOperatorNew is not null    
    return    
    
  -- 2. Пытаемся создать    
  declare     
    @idPlanCalendar int,    
    @nSmena         int,    
    @DatePC         datetime         
      
  select    
    @idPlanCalendar = ID,    
    @nSmena         = nSmena,    
    @DatePC         = Data    
  from    
    PlanCalendar    
  where    
    dbo.f_GetSmenaBeg(Data, nSmena) <= @date and    
    dbo.f_GetSmenaEnd(Data, nSmena) >  @date    
    
  if @idPlanCalendar is null    
  begin    
    -- Не заполнен план-календарь - надо создать PlanCalendar    
    exec sp_PlanCalendarMake @date, @date    
     
    -- И еще раз прочитаем данные     
    select    
      @idPlanCalendar = ID,    
      @nSmena         = nSmena,    
      @DatePC         = Data    
    from    
      PlanCalendar    
    where    
      dbo.f_GetSmenaBeg(Data, nSmena) <= @date and    
      dbo.f_GetSmenaEnd(Data, nSmena) >  @date    
    -- return    
  end     
    
  insert into SheduleOperator    
  (    
    idPlanCalendar,    
    idOperator,    
    dtBegin,    
    dtEnd    
  )    
  select    
    @idPlanCalendar,    
    @idOperator,    
    dbo.f_GetSmenaBeg(@DatePC, @nSmena),    
    dbo.f_GetSmenaEnd(@DatePC, @nSmena)    
      
  select @idSheduleOperatorNew = scope_identity()    
    
  -- Добавляем состав бригады из 1 чел этого оператора    
  insert into ShedulePersonnel    
  (    
    idSheduleOperator,    
    idPersonnel,    
    KTU    
  )    
  select    
    @idSheduleOperatorNew,    
    Operator.idPersonnel,    
    1.0    
  from    
    Operator     
  where    
    ID = @idOperator            
          
  return    
end 

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_CreateSheduleOperator_IZO.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_DepCalcReg_Add_Group.sql'
go

-- ============================================================
-- File: SP\sp_DepCalcReg_Add_Group.sql
-- ============================================================
if exists (select * from dbo.sysobjects where id = OBJECT_ID(N'[dbo].[sp_DepCalcReg_Add_Group]') AND OBJECTPROPERTY(id, N'IsProcedure') = 1)
  drop procedure [dbo].[sp_DepCalcReg_Add_Group]
go

create procedure sp_DepCalcReg_Add_Group @idDepTransList varchar(max)
as
begin
  set nocount on

  print 'sp_DepCalcReg_Add_Group'

  declare  @DocDate   datetime,
           @StartDate datetime,
           @SQL       varchar(max),
           @nCount    int,
           @MinDate   datetime

  if exists(select 1 from Config where Name = 'ProceedRecalc')
  begin
    print 'Идёт пересчёт склада Config where Name = ProceedRecalc'
    return
  end

  select @StartDate = DataCalc from Config where Name = 'DepRecalc_StartDate'

  set @StartDate = IsNull(@StartDate, '01.01.2000')  -- предохранитель

  create table #DelInputInfo
  (
    ID      int,
    DocDate datetime
  )

  set @SQL = 'select ID, DocDate from DepTrans where ID in ('+ @idDepTransList +') ' +
             'and DocDate >= ''' + cast(@StartDate as varchar(20)) + '''' -- Возможно это и не надо, подумать головой

  print 'Пересчёт документов: ' + @SQL

  insert into #DelInputInfo
  exec(@SQL)

  select
    @nCount  = count(1),
    @MinDate = min(DocDate)
  from
    #DelInputInfo

  -- нечего выводить из регистров - не выводим
  if IsNull(@nCount, 0) = 0
    return

  -- финальная дата пересчета
  if IsNull(@MinDate, '01.01.2000') > @StartDate
    set @StartDate = IsNull(@MinDate, '01.01.2000')

  update DT  set bWrite = 2 from #DelInputInfo DII inner join DepTrans      DT  on DT.ID          = DII.ID where IsNull(DT.bWrite,  0) != 2  -- пометили на запись
  update DTM set bWrite = 1 from #DelInputInfo DII inner join DepTransMater DTM on DTM.idDepTrans = DII.ID where IsNull(DTM.bWrite, 0) != 1  -- пометили на запись

  drop table #DelInputInfo

  -- Вот здесь: здесь через , введены idDepTrans надо как-то вызывать на основе того что я тебе дал exec sp_GetNextDepTransNumInvoice @idDepDocType, @NumCalcFact, @NumInvoice output
  
  declare @bNeedRecalcNumCalcFact int
  select @bNeedRecalcNumCalcFact = d_iNum from Config where Name = 'bNeedEqual_DepTransNumInvoice_To_TaskNumCalcFact'

  if @bNeedRecalcNumCalcFact = 1
  begin
     update DepTrans
     set
        NumInvoice = 'РН-' + T.NumCalcFact
     from DepTrans DT
     left join Task T on T.ID = DT.idTask
     where  
     DT.idDepDocType = 2 and
     IsNull(DT.is1, 0) = 1 and
     IsNull(DT.is2, 0) = 0 and
     DT.ID in (@idDepTransList)
  end

  exec sp_AddProtocol_DepTrans_List 0, @idDepTransList -- запись в протокол ("0" - добовление док. в регистр)

  exec sp_depResetBase     @StartDate
  exec sp_depRecalcFromDay @StartDate   -- посчитали день целиком

  set nocount off
end
go

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_DepCalcReg_Add_Group.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_DepCalcReg_TransAdd.sql'
go

-- ============================================================
-- File: SP\sp_DepCalcReg_TransAdd.sql
-- ============================================================
if object_id('sp_DepCalcReg_TransAdd', 'P') is not null
  drop procedure sp_DepCalcReg_TransAdd
go

create procedure sp_DepCalcReg_TransAdd( @idDepTrans int )
as
-- Запись транзакции в регистры. Контроль списания bWrite не проверяется
-- Если списание задним числом, то регистры "будущих дней" пересчитываются
begin
  set nocount on

  declare 
    @idDepDocType     int,
    @bWrite           int,
    @bCheck           int,
    @idDepName_Debet  int,
    @idDepName_Credit int,
    @DocDate          datetime,
    @is1              int, 
    @is2              int,
    @is3              int,
    @idDepList        int  
  
  select
    @bWrite           = bWrite,
    @bCheck           = bCheck,  
    @idDepDocType     = idDepDocType,
    @DocDate          = DocDate,
    @idDepName_Debet  = idDepName_Debet,
    @idDepName_Credit = idDepName_Credit,    
    @is1              = isNull(is1,0), 
    @is2              = isNull(is2,0),
    @is3              = isNull(is3,0)
  from 
    DepTrans
  where 
    DepTrans.ID = @idDepTrans
  
  if @idDepDocType = 6 -- предыдущие остатки не проводим
  begin 
    return;
  end  
  else
  if @idDepDocType = 7 
  begin 
    exec sp_DepCalcReg_TransAdd_Inv @idDepTrans
    return;
  end 
  else
  if @idDepDocType = 8 
  begin 
    exec sp_DepCalcReg_TransAdd_Inv_full @idDepTrans
    return;
  end 
  else
  if @idDepDocType = 9 
  begin 
    exec sp_DepCalcReg_TransAdd_FixRest @idDepTrans
    return;
  end 
  else  
  if @idDepDocType = 10 -- корректирующие расходы не проводим
  begin 
    return;
  end  
  else
  if @idDepDocType = 11 -- заявки не проводим
  begin 
    return;
  end  
  else  
  if @idDepDocType = 20  -- инвентаризация частичная
  begin 
    exec sp_DepCalcReg_FixRest @idDepTrans
    return;
  end   
  else 
  if @idDepDocType = 21 -- инвентаризация Полная с ценами
  begin 
    exec sp_DepCalcReg_FixRestPrice @idDepTrans, 1
    return;
  end  
  else 
  if @idDepDocType = 22 -- инвентаризация  полная
  begin 
    exec sp_DepCalcReg_FixRest @idDepTrans, 1
    return;
  end  
  else 
  if @idDepDocType = 23 -- инвентаризация  частичная  с ценами
  begin 
    exec sp_DepCalcReg_FixRestPrice @idDepTrans
    return;
  end  

  declare  
    @idMaterial   int,
    @idDecor      int,
    @idRegister   int,              -- idDepList
    @dCount       decimal(15,4), 
    @PriceUnit    decimal(15,4), 
    @PriceSum     decimal(15,4), 
    @NDSUnit      decimal(15,4), 
    @NDSSum       decimal(15,4), 
    @PriceNDSUnit decimal(15,4), 
    @PriceNDSSum  decimal(15,4),
    @Reserv       decimal(15,4),       
    @Wait         decimal(15,4), 
    @FreeRest     decimal(15,4)
    
  -- Таблица регистров
  create table #Dep_List -- [OK]Название такое, чтобы случайно не перепутать впредь
  (
    idDepList int,
    idDepName int,
    nType     int
  ) 
  
  create table #DTM
  (
    ID           int,  
    idMaterial   int,
    idDecor      int,
    dCount       decimal(15,4),
    PriceUnit    decimal(15,4),
    PriceSum     decimal(15,4),
    NDSUnit      decimal(15,4),
    NDSSum       decimal(15,4),
    PriceNDSUnit decimal(15,4),
    PriceNDSSum  decimal(15,4),
    dNeedCount   decimal(15,4),
    bWrite       int,           
    bCheck       int
  ) 
  
  insert into #DTM
  select
    ID, 
    idMaterial,
    isNull(idDecor,      0),
    isNull(dCount,       0),
    isNull(PriceUnit,    0),
    isNull(PriceSum,     0),
    isNull(NDSUnit,      0),
    isNull(NDSSum,       0),
    isNull(PriceNDSUnit, 0),
    isNull(PriceNDSSum,  0),
    isNull(dNeedCount,   0),
    bWrite,
    bCheck
  from
    DepTransMater
  where
    DepTransMater.idDepTrans = @idDepTrans         
  
                                     
  -- совместный вариант
  insert into #Dep_List( idDepList, idDepName, nType )
  select
    DepList.ID,
    DepNameList.idDepName,
    case when DepNameList.idDepName = @idDepName_Credit then  1 
         when DepNameList.idDepName = @idDepName_Debet  then -1
         else 0
    end     
  from  
    DepNameList inner join DepList on DepNameList.idDepList = DepList.ID        and 
                                      (
                                        ( DepList.nLogicType = 0 and    
                                          (
                                            (@is1 & DepList.is1 = 1) or
                                            (@is2 & DepList.is2 = 1) or
                                            (@is3 & DepList.is3 = 1)
                                          )
                                        ) or
                                        ( DepList.nLogicType = 1 and    
                                          (
                                            (@is1 = DepList.is1) and
                                            (@is2 = DepList.is2) and
                                            (@is3 = DepList.is3)
                                          )
                                        )
                                      )
    where
      (DepNameList.idDepName = @idDepName_Debet  and @idDepDocType in (1,2,3,5) )or
      (DepNameList.idDepName = @idDepName_Credit and @idDepDocType in (1,2,4,5) )
                                        
    
  -- Цену расхода\передачи - пересчитать   
  if @idDepDocType in (2,5)
  begin
    -- Найдём сразу учёт, по которому будем проверять
    
    /* --[OK] Вариант по логике И
    select
      @idDepList = DepList.ID
    from
      DepNameList inner join DepList on DepNameList.idDepList    = DepList.id
    where  
      DepNameList.idDepName    = @idDepName_Debet and
      DepList.UseInCalcPrice   = 1                and  
      DepList.is1              = @is1             and  -- 0 - Безнал   
      DepList.is2              = @is2             and  -- 1 - Наличный 
      DepList.is3              = @is3                  -- 2 - Фиктивный
    */     
    
    --[OK] Свободный вариант с учётом любой логики
    select top 1
      @idDepList = DepList.ID
    from
      DepNameList inner join DepList on DepNameList.idDepList = DepList.ID
    where  
      DepNameList.idDepName  = @idDepName_Debet and
      DepList.UseInCalcPrice = 1                and  
      (
        ( DepList.nLogicType = 0 and    
          (
            (@is1 & DepList.is1 = 1) or
            (@is2 & DepList.is2 = 1) or
            (@is3 & DepList.is3 = 1)
          )
        ) or
        ( DepList.nLogicType = 1 and    
          (
            (@is1 = DepList.is1) and
            (@is2 = DepList.is2) and
            (@is3 = DepList.is3)
          )
        )
      )
    order by
      nLogicType desc, -- логика И имеет преимущество, т.е. если не нашлось учота по логике И - берём любой учот  
      DepList.ID desc,
      DepNameList.ID desc

    -- [OK] узнав регистр - считаем цену документа
    Update #DTM set
      #DTM.PriceUnit    = IsNull(Rest.PriceUnit, 0),
      #DTM.PriceSum     = case when #DTM.dCount = IsNull(Rest.Rest, 0)
                               then IsNull(Rest.PriceSum, 0)
                               else IsNull(Rest.PriceUnit, 0) * #DTM.dCount end,
      #DTM.NDSUnit      = IsNull(Rest.NDSUnit, 0),
      #DTM.NDSSum       = case when #DTM.dCount = IsNull(Rest.Rest, 0)
                               then IsNull(Rest.NDSSum, 0)
                               else IsNull(Rest.NDSUnit, 0) * #DTM.dCount end,
      #DTM.PriceNDSUnit = IsNull(Rest.PriceNDSUnit, 0),
      #DTM.PriceNDSSum  = case when #DTM.dCount = IsNull(Rest.Rest, 0)
                               then IsNull(Rest.PriceNDSSum, 0)
                               else IsNull(Rest.PriceNDSUnit, 0) * #DTM.dCount end
    from 
    (
      select
        MaxDepReg.idMaterial,
        MaxDepReg.idDecor,
        Rest,
        PriceUnit,
        PriceSum,
        NDSUnit,
        NDSSum,
        PriceNDSUnit,
        PriceNDSSum
      from
      (  
        select 
          Max(DepReg.DocDate) as docDate,
          #DTM.idMaterial,
          IsNull(#DTM.idDecor, 0) as idDecor,
          DepReg.idDepList
        from 
          #DTM left join DepReg on DepReg.idMaterial = #DTM.idMaterial and
                                   DepReg.idDepList  = @idDepList  and
                                   IsNull(DepReg.idDecor, 0) = #DTM.idDecor
        where 
          DepReg.DocDate <= @DocDate
        Group by 
          #DTM.idMaterial, 
          #DTM.idDecor, 
          DepReg.idDepList
      ) MaxDepReg left join DepReg on MaxDepReg.docDate    = DepReg.DocDate    and 
                                      MaxDepReg.idMaterial = DepReg.idMaterial and
                                      MaxDepReg.idDepList  = DepReg.idDepList  and
                                      MaxDepReg.idDecor    = IsNull(DepReg.idDecor, 0)
    ) Rest inner join #DTM on #DTM.idMaterial = Rest.idMaterial and
                              IsNull(#DTM.idDecor, 0) = IsNull(Rest.idDecor, 0)
    where 
      #DTM.dCount <> 0

  /*
  if @idDepTrans in (10322, 11545)
  --if @DocDate = '2021-03-16'
  begin
    select top 1
      @idDepList as DL,
      *
    from
      DepNameList inner join DepList on DepNameList.idDepList = DepList.ID
    where  
      DepNameList.idDepName  = @idDepName_Debet and
      DepList.UseInCalcPrice = 1                and  
      (
        ( DepList.nLogicType = 0 and    
          (
            (@is1 & DepList.is1 = 1) or
            (@is2 & DepList.is2 = 1) or
            (@is3 & DepList.is3 = 1)
          )
        ) or
        ( DepList.nLogicType = 1 and    
          (
            (@is1 = DepList.is1) and
            (@is2 = DepList.is2) and
            (@is3 = DepList.is3)
          )
        )
      )
    order by
      nLogicType desc             

    select --top 1
      @idDepTrans, 
      @idDepList as DL,
      *
    from
      DepNameList inner join DepList on DepNameList.idDepList = DepList.ID
    where  
      DepNameList.idDepName  = @idDepName_Debet and
      DepList.UseInCalcPrice = 1                and  
      (
        ( DepList.nLogicType = 0 and    
          (
            (@is1 & DepList.is1 = 1) or
            (@is2 & DepList.is2 = 1) or
            (@is3 & DepList.is3 = 1)
          )
        ) or
        ( DepList.nLogicType = 1 and    
          (
            (@is1 = DepList.is1) and
            (@is2 = DepList.is2) and
            (@is3 = DepList.is3)
          )
        )
      )
    order by
      nLogicType desc   
  end
  */
  end    
  
  if @idDepdocType in (1,2,5)
  begin
    declare c_NonComit1 cursor for
    select
      #DTM.idMaterial,
      #DTM.idDecor,
      @DocDate,
      #Dep_List.idDepList,
      #Dep_List.nType * #DTM.dCount      as Rest,  
      #DTM.PriceUnit, 
      #Dep_List.nType * #DTM.PriceSum    as PriceSum,
      #DTM.NDSUnit,
      #Dep_List.nType * #DTM.NDSSum      as NDSSum,
      #DTM.PriceNDSUnit,
      #Dep_List.nType * #DTM.PriceNDSSum as PriceNDSSum,  
      0                                  as Reserv, 
      0                                  as Wait, 
      case when @idDepdocType in (5) then #Dep_List.nType * (#DTM.dCount - #DTM.dNeedCount) else 0 end as FreeRest
    from
      #DTM, #Dep_List
    where
      #DTM.bWrite = 0 and
      #DTM.bCheck = 1 and
      (      
        #Dep_List.nType * #DTM.dCount   <> 0 or   -- Rest
        #Dep_List.nType * #DTM.PriceSum <> 0 or   -- PriceSum
        case when @idDepdocType in (5) then #Dep_List.nType * (#DTM.dCount - #DTM.dNeedCount) else 0 end <> 0 --FreeRest
      )  
  end
  else
  if @idDepdocType in (3,4)
  begin
    declare c_NonComit1 cursor for
    select
      #DTM.idMaterial,
      #DTM.idDecor,
      @DocDate,
      #Dep_List.idDepList,
      0                       as Rest,  
      #DTM.PriceUnit, 
      0                       as PriceSum,
      #DTM.NDSUnit,
      0                       as NDSSum,
      #DTM.PriceNDSUnit,
      0                       as PriceNDSSum,  
      case when @idDepdocType in (3) then #DTM.dCount else 0 end as Reserv, 
      case when @idDepdocType in (4) then #DTM.dCount else 0 end as Wait, 
      0                       as FreeRest
    from
      #DTM, #Dep_List
    where
      #DTM.bWrite = 0 and
      #DTM.bCheck = 1 and
      (      
        case when @idDepdocType in (3) then #DTM.dCount else 0 end <> 0 or   -- Reserv
        case when @idDepdocType in (4) then #DTM.dCount else 0 end <> 0      -- Wait
      )
  end
  else 
    Print @idDepDocType  
  
  -- Только значащие транзакции
  if @idDepdocType in (1,2,3,4,5)
  begin
    open c_NonComit1
    fetch next from c_NonComit1
    into
      @idMaterial,
      @idDecor,
      @DocDate,
      @idRegister,              -- idDepList
      @dCount, 
      @PriceUnit, 
      @PriceSum, 
      @NDSUnit, 
      @NDSSum, 
      @PriceNDSUnit, 
      @PriceNDSSum,
      @Reserv,
      @Wait,
      @FreeRest
    
    while @@FETCH_STATUS = 0
    begin
      exec sp_depUpdateMaterRegisterFull
             @idMaterial,
             @idDecor,
             @DocDate,
             @idRegister,--@idDepList,
             @dCount, 
             @PriceUnit, 
             @PriceSum, 
             @NDSUnit, 
             @NDSSum, 
             @PriceNDSUnit, 
             @PriceNDSSum,
             @Reserv,
             @Wait,
             @FreeRest,
             @idDepTrans
  
      fetch next from c_NonComit1
      into
        @idMaterial,
        @idDecor,
        @DocDate,
        @idRegister,              -- idDepList
        @dCount, 
        @PriceUnit, 
        @PriceSum, 
        @NDSUnit, 
        @NDSSum, 
        @PriceNDSUnit, 
        @PriceNDSSum,
        @Reserv,
        @Wait,
        @FreeRest
    end
  
    close c_NonComit1
    Deallocate c_NonComit1
    
    if @idDepDocType in (2,5)
    begin
      update DepTransMater set
        DepTransMater.PriceUnit    = #DTM.PriceUnit,
        DepTransMater.PriceSum     = #DTM.PriceSum,
        DepTransMater.NDSUnit      = #DTM.NDSUnit,
        DepTransMater.NDSSum       = #DTM.NDSSum,
        DepTransMater.PriceNDSUnit = #DTM.PriceNDSUnit,
        DepTransMater.PriceNDSSum  = #DTM.PriceNDSSum,
        DepTransMater.bWrite       = case when #DTM.bCheck <> 0 then 1 else #DTM.bWrite end
      from 
        DepTransMater inner join #DTM on DepTransMater.ID = #DTM.ID      
    end
    else  
    begin
      update DepTransMater set bWrite = 1 where idDepTrans = @idDepTrans and bCheck <> 0
    end  
  end 

  drop table #Dep_List
  drop table #DTM
 
  exec sp_DepCalcTransState @idDepTrans, 0, 0

  set nocount off
end
go


go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_DepCalcReg_TransAdd.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_depCreateMaterDoc.sql'
go

-- ============================================================
-- File: SP\sp_depCreateMaterDoc.sql
-- ============================================================
if object_id('dbo.sp_depCreateMaterDoc', 'P') is not null
  drop procedure dbo.sp_depCreateMaterDoc
go

create procedure sp_depCreateMaterDoc( @idDepTrans int, @DocDate datetime, @bExcludeOptimized int = 0 )  
as  
-- Списывает материалы на транзакцию с позициями @idDepTrans  
-- на дату @DocDate  
-- по складу @idDepName  
-- Документы создаются в соотвествие с профилем 22 'Списание на приход Готовой Продукции'  
-- Эта процедура планируется как новый прототип всех подобных процедур  
-- @bExcludeOptimized - исключать ли оптимизированные материалы - смотрится по Material.bOptim  
begin  
  set nocount on  
  
  declare  
    @bGlass                     int,  
    @idDepName                  int,  
    @idDepDocType               int,   
    @idDepName_Debet            int,   
    @idDepName_Credit           int,  
    @nDateType                  int,    
    @is1                        bit,  
    @is2                        bit,  
    @is3                        bit,  
    @bUseCoef                   bit,  
    @ID                         int,  
    @idTask                     int,  
    @idClient                   int,  
    @bHasNumCalcFact            bit,  
    @Commentary                 varchar(255),  
    @s                          varchar(2048),  
    @CurrDate                   datetime,   
    @DepDocDate                 datetime,      
    @TaskDate                   datetime,   
    @TaskDocDateReal            datetime,  
    @TaskDateComplite           datetime,  
    @TaskDateCompliteGP         datetime,  
    @TaskDateManuf              datetime,  
    @MinDate                    datetime,  -- Минимальная дата операции   
    @idDepTrans_Mater           int,  
    @idSawTask                  int,  
    @TypeOrder                  int,  
    @nTaskType                  int,  
    @TypeTrans                  int,  
    @nCalcType                  int,  
    @idDepList                  int,  
    @bDoubleMater               int,   
    @bWtiteToReg                int,  
    @idDepotSubDivision_Task    int,  
    @idDepotSubDivision_Dep     int,  
    @idDepotSubDivision_Profile int,  
    @idNull                     int,  
    @idAssemblyLine             int,  
    @nCalcMater                 int  
  
  select @bGlass = dbo.f_IsGlass()  
  
  select @nCalcMater = isNull(d_iNum, 0) from Config where Name = 'nCalcMater'  
  
  -- Проверим, имеет ли позиции документ DepTrans (если нет, то списывать всё равно нечего)  
  if (select COUNT(*) from DepTrans inner join DepTransPrj on DepTrans.ID = DepTransPrj.idDepTrans where DepTrans.ID = @idDepTrans) = 0  
  begin   
    select @s = ' Заказ № '                     + IsNull(Task.AccountNum, '') +  
                ' Клиент : '                    + IsNull(Client.Name, '') +  
                ' дата складского документа : ' + IsNull(convert(varchar, DepTrans.DocDate, 104), 'без даты') +  
                ' DepTrans.ID = '               + convert(varchar, @idDepTrans)  
    from   
      DepTrans   
      left join Task   on DepTrans.idTask = Task.ID  
      left join Client on Task.idClient   = Client.ID  
    where  
      DepTrans.ID = @idDepTrans  
        
    set @s = 'Glass: Материалы на приход готовой продукции на ' + IsNull(@s, '') +   
             ' списать невозможно, так как он НЕ содержит позиций заказов. Удалите данный заголовок в складе готовых изделий'  
        
    raiserror(@s, 16,10)  
    return  
  end    
    
  select @nCalcType = DataCalc from Config where Name = 'NewExpenceCalcPriceType'  
  
  -- Пометим, что списана и обработана - заодно уйдет в реплику  
  update DepTrans set bCheck = 2, bWrite = 2 where ID = @idDepTrans  
    
  -- попытка удаления резервов (я надеюсь, что резервы все же оживут хоть когда)  
  -- exec sp_depDeleteMaterRezerv @idDepTrans  
  
  -- получим из транзакции данные о задании, также и данные о транзакции  
  select top 1  
    @ID                      = DepTrans.ID,  -- контроль    
    @idTask                  = idTask,  
    @idClient                = Task.idClient,     
    @bHasNumCalcFact         = case when trim(isNull(Task.NumCalcFact, '')) not in ('', '-') then 1 else 0 end,  
    @Commentary              = Task.Commentary,  
    @TaskDate                = dbo.f_TruncDate(Task.Date),  
    @TaskDateManuf           = dbo.f_TruncDate(Task.DateGiveManufact),  
    @TaskDateComplite        = dbo.f_TruncDate(Task.DateComplite),  
    @TaskDateCompliteGP      = dbo.f_TruncDate(Task.DateCompliteGP),  
    --@TaskDocDateReal       = dbo.f_TruncDate(Task.DateComplite),   --[OK] Для изо-гласа пока что эта дата равна тате отгрузки  
    @TaskDocDateReal         = dbo.f_GetRealDateComplete(Task.ID, DepTrans.ID), --[OK] Для гласса - используется такая функция, возможно будет введена в изогласе  
    @DepDocDate              = DepTrans.DocDate,  
    @idSawTask               = DepTrans.idSawTask,  
    @TypeOrder               = Task.TypeOrder,       
    @TypeTrans               = DepTrans.TypeTrans,  
    @idDepotSubDivision_Task = Task.idDepotSubDivision,  
    @idDepotSubDivision_Dep  = DepName.idDepotSubDivision  
  from  
    DepTrans left join Task    on DepTrans.idTask = Task.ID  
             left join DepName on DepName.ID      = DepTrans.idDepName_Credit   
  where  
    DepTrans.ID           = @idDepTrans and  
    isNull(bMaterWrite,0) = 0                -- только если материалы не списаны  
  
  -- [OK] Обработка подразделения:  
  if  isnull(@idDepotSubDivision_Dep, 0) <> 0   
  begin  
    -- Приоритетом идёт подразделение склада ГП, на который пришла продукция (если оно выставлено)  
  
    set @idDepotSubDivision_Task = @idDepotSubDivision_Dep  
  end  
        
  -- Получим дату изготовления по дате оптимизации  
  if @bGlass = 1  
  begin  
    select top 1   
      @TaskDateManuf = dbo.f_TruncDate(SawTaskMain.Data)  
    from   
      GlassDetails inner join SawTaskMain on GlassDetails.idSawTaskMain = SawTaskMain.ID  
                   inner join Project     on GlassDetails.idProject     = Project.ID  
    where  
      Project.idTask = @idTask  
  end  
  else  
  begin     
    select top 1   
      @TaskDateManuf = dbo.f_TruncDate(SawTaskMain.Data)  
    from   
      SawTaskDetail inner join SawTaskMain on SawTaskDetail.idSawTaskMain = SawTaskMain.ID  
                    inner join Project     on SawTaskDetail.idProject     = Project.ID  
    where  
      Project.idTask = @idTask     
  end  
      
  -- пересчитаем материалы      
  exec sp_depRecalcGPComingMater @idDepTrans  
  
  -- Материалы списаны, либо транзакция не существует  
  if isNull(@ID, 0) = 0  
  begin   
    raiserror('Glass: Материалы на складской документ DepTrans списаны, либо складской документ DepTrans не существует! Операция отменена',16,10)  
    return  
  end    
  
  -- Получаем список материалов на документ ГП  
  create table #DocMaterial  
  (  
    idMaterial       int,  
    dCount           decimal(15,4) default(0), -- реальное кол-во  
    dCount_Init      decimal(15,4) default(0), -- расчетное кол-во  
    Coef             decimal(15,4) default(1), -- доп коэффициент для ЧБ  
    MaterUse         decimal(15,4) default(0),   
    MaterUseFactCoef decimal(15,4) default(0),  
    PriceUnit        decimal(15,4) default(0),  
    PriceSum         decimal(15,4) default(0),  
    NDSUnit          decimal(15,4) default(0),  
    NDSSum           decimal(15,4) default(0),  
    PriceNDSUnit     decimal(15,4) default(0),  
    PriceNDSSum      decimal(15,4) default(0),  
    idAssemblyLine   int                       -- линия сборки   
  )      
    
  insert into #DocMaterial(idMaterial, dCount, dCount_Init, Coef, MaterUse, MaterUseFactCoef, idAssemblyLine)  
  select  
    vDDMI.idMaterial,  
    IsNull(vDDMI.dCount, 0),  
    IsNull(vDDMI.dCount, 0),  
    vDDMI.Coef,  
    IsNull(vDDMI.MaterUse,         1),  
    IsNull(vDDMI.MaterUseFactCoef, 1),  
    vDDMI.idAssemblyLine  
  from   
    v_depDocMaterialsIzo vDDMI  
    inner join Material on Material.ID = vDDMI.idMaterial  
  where  
    idDepTrans = @idDepTrans    
    and ( ( @bExcludeOptimized <> 0 and isNull(Material.bOptim, 0) = 0 ) or   -- Исключить оптимизированные? Значит с признаком Оптим. не берём  
            @bExcludeOptimized = 0                                            -- Не исключать?               Все берём.  
        )  
      
  --print 'idDepTrans = ' +  str(@idDepTrans) + ' @bExcludeOptimized = ' + str(@bExcludeOptimized)  
  --select * from #DocMaterial    
     
  if @@RowCount = 0  
  begin       
    declare @bExistOptimMater bit  
      
    if exists ( select *   
                from v_depDocMaterialsIzo  
                     inner join Material on Material.ID = idMaterial  
                where idDepTrans = @idDepTrans and Material.bOptim = 1 )  
      set @bExistOptimMater = 1  
    else  
      set @bExistOptimMater = 0  
    
    if ( @bExcludeOptimized != 0 and @bExistOptimMater = 0 ) or isnull(@bExcludeOptimized, 0) = 0  
    begin  
      -- TODO: убрать замучало ГрандГласс  
      select @s =   
'Glass: Нет материалов на списание! DepTrans.ID = ' + convert(varchar, @idDepTrans) + '  
 sp_depCreateMaterDoc @DocDate = ' + IsNull(convert(varchar, @DocDate, 104), 'без даты') + '  
 Возможные причины:   
 1.Не настроено списание материалов на изделия в данном заказе.   
 2.Неверная настройка типов учёта для проверки остатков, вид учёта должен быть аналитическим.  
 Заказ № '                     + IsNull(Task.AccountNum, '') + '  
 Клиент : '                    + IsNull(Client.Name, '') + '  
 дата складского документа : ' + IsNull(convert(varchar, DepTrans.DocDate, 104), 'без даты') + '  
 DepTrans.ID = '               + convert(varchar, @idDepTrans)  
      from   
        DepTrans   
        left join Task   on DepTrans.idTask = Task.ID  
        left join Client on Task.idClient   = Client.ID  
      where  
        DepTrans.ID = @idDepTrans  
                
      raiserror(@s,16,10)  
      return  
    end  
  end  
    
  select top 1 @idNull = idMaterial from #DocMaterial where dCount is null  
  
  if isNull(@idNull, 0) <> 0  
  begin       
    -- Есть нулловские материалы  
    raiserror('Glass: Ошибка расчета материалов Изогласс, формирование документа отменено. Потребуйте пересылки заказа заново!!!',16,10)  
    return                 
  end    
    
  -- Проверяем опцию двойных материалов  
  select @bDoubleMater = d_iNum from Config where Name = 'DoubleMaterial'  
  select @bWtiteToReg  = d_iNum from Config where Name = 'WriteToRegCreate'  
  select @MinDate      = dbo.f_TruncDate(GetDate())  
    
  -- Идем по профилю и создаем документы  
  declare c_Profile Cursor for  
  select
    MaterProfile.idDepDocType,
    MaterProfile.idDepName_Debet,
    MaterProfile.idDepName_Credit,
    MaterProfile.nDateType,
    MaterProfile.is1,
    MaterProfile.is2,
    MaterProfile.is3,
    MaterProfile.bUseCoef,
    MaterProfile.nTaskType,
    MaterProfile.idDepotSubDivision,
    isNull(MaterProfile.idAssemblyLine, 0)
  from   
    DepNameMaterGroup MaterProfile
  where  
    MaterProfile.nProfile = 22 and
    -- Склад 0 (тип даты 2) списываем только после появления счета-фактуры и даты отгрузки.
    -- Склад 2 (тип даты 6) списываем только после появления даты сканирования.
    (
      MaterProfile.nDateType not in (2, 6) or
      (MaterProfile.nDateType = 2 and @bHasNumCalcFact = 1 and @TaskDateComplite is not null) or
      (MaterProfile.nDateType = 6 and @TaskDateCompliteGP is not null)
    ) and
    -- При повторном пакетном запуске не создаем уже сформированный документ еще раз.
    not exists
    (
      select top 1 1
      from DepTrans ExistingTrans
      where
        ExistingTrans.idParent = @idDepTrans and
        isNull(ExistingTrans.idDepDocType, 0) = isNull(MaterProfile.idDepDocType, 0) and
        isNull(ExistingTrans.idDepName_Debet, 0) = isNull(MaterProfile.idDepName_Debet, 0) and
        isNull(ExistingTrans.idDepName_Credit, 0) = isNull(MaterProfile.idDepName_Credit, 0) and
        isNull(ExistingTrans.is1, 0) = isNull(MaterProfile.is1, 0) and
        isNull(ExistingTrans.is2, 0) = isNull(MaterProfile.is2, 0) and
        isNull(ExistingTrans.is3, 0) = isNull(MaterProfile.is3, 0)
    )
  
  open c_Profile  
  fetch next from c_Profile  
  into  
    @idDepDocType,  
    @idDepName_Debet,  
    @idDepName_Credit,  
    @nDateType,  
    @is1,  
    @is2,  
    @is3,  
    @bUseCoef,  
    @nTaskType,  
    @idDepotSubDivision_Profile,  
    @idAssemblyLine  
  
  while @@FETCH_STATUS = 0  
  begin  
    --select @nTaskType,  @TypeOrder, @idDepotSubDivision_Profile, @idDepotSubDivision_Task  
  
    if (  @nTaskType = 0 or ( @nTaskType = 1 and @TypeOrder = 0 ) or ( @nTaskType = 2 and @TypeOrder = 1 ) ) and  
       (  isNull(@idDepotSubDivision_Profile, 0) = 0 or   
         (isNull(@idDepotSubDivision_Profile, 0) <> 0 and isNull(@idDepotSubDivision_Profile, 0) = isNull(@idDepotSubDivision_Task, 0)  ))   
    begin  
      --select 1  
        
      -- Узнаем есть ли материалы для данного склада на выбранной линии   
      -- Если материалов нет, то и расходы не будем составлять, а просто перейдем на след запись  
      if @idAssemblyLine > 0 and (select COUNT(*) from #DocMaterial where #DocMaterial.idAssemblyLine = @idAssemblyLine) = 0  
      begin  
        fetch next from c_Profile  
        into  
          @idDepDocType,  
          @idDepName_Debet,  
          @idDepName_Credit,  
          @nDateType,  
          @is1,  
          @is2,  
          @is3,  
          @bUseCoef,  
          @nTaskType,  
          @idDepotSubDivision_Profile,  
          @idAssemblyLine  
        continue  
      end  
    
      -- Вычислим результирующую дату  
      set @CurrDate = case @nDateType  
                        when 0 then @DocDate   
                        when 1 then @TaskDate  
                        when 2 then @TaskDateComplite  
                        when 3 then @DepDocDate  
                        when 4 then @TaskDateManuf  
                        when 5 then @TaskDocDateReal  
                        when 6 then @TaskDateCompliteGP   
                        else        @DocDate   
                      end   
                        
      select @CurrDate = dbo.f_TruncDate(@CurrDate)   
        
      if ( @nDateType = 4 and @CurrDate is Null )   
        set @CurrDate = isNull(@CurrDate, isNull(@TaskDateComplite, @TaskDate))  
          
      if @CurrDate < @MinDate  
        set @MinDate = @CurrDate  
  
      set @idDepName = isNull(@idDepName_Debet, @idDepName_Credit)  
        
      -- Создадим транзакцию  
      insert into DepTrans ( idDepDocType,  idDepName_Debet,  idDepName_Credit,   DocDate, bNorm,  idParent,    idTask,  idClient,  is1,  is2,  is3,  Commentary,  idSawTask,  TypeTrans)  
      values               (@idDepDocType, @idDepName_Debet, @idDepName_Credit, @CurrDate,     0, @idDepTrans, @idTask, @idClient, @is1, @is2, @is3, @Commentary, @idSawTask, @TypeTrans)  
  
      set @idDepTrans_Mater = scope_identity()  
  
      --select @idDepTrans_Mater  
  
      -- [rp] Рассчитаем реальное кол-во, используя доп. коэффициент списания, если надо  
      if @nCalcMater = 1  
      begin  
        update #DocMaterial set  
          dCount = case  
            when @is2 = 1 then MaterUse  
            when @is1 = 1 then MaterUseFactCoef  
            when isNull(@bUseCoef, 0) <> 0 then dCount_Init * isNull(Coef, 1)  
            else dCount_Init  
          end  
      end  
      else  
      begin  
        update #DocMaterial set  
          dCount = case when isNull(@bUseCoef, 0) <> 0 then dCount_Init * isNull(Coef, 1) else dCount_Init end  
      end  
  
      -- Проставим цену материалам в соотвествие с дебетовым складом  
      if isNull(@nCalcType, 0) = 0  
      begin  
        update #DocMaterial set  
          PriceUnit    = IsNull(Rest.PriceUnit,    0),  
          PriceSum     = IsNull(Rest.PriceUnit,    0) * dCount,  
          NDSUnit      = IsNull(Rest.NDSUnit,      0),  
          NDSSum       = IsNull(Rest.NDSUnit,      0) * dCount,  
          PriceNDSUnit = IsNull(Rest.PriceNDSUnit, 0),  
          PriceNDSSum  = IsNull(Rest.PriceNDSUnit, 0) * dCount  
        from  
          #DocMaterial left join f_GetRestTMC_DepName(@CurrDate, @idDepName, @is1, @is2, @is3) Rest   
                                 on #DocMaterial.idMaterial = Rest.idMaterial  
      end  
      else  
      begin  
        select   
          @idDepList = idDepList   
        from   
          DepNameType inner join DepNameList on DepNameType.idDepName = DepNameList.idDepName    
        where   
          idType = 0  
       
        update #DocMaterial set  
          PriceUnit    = IsNull(Rest.PriceUnit,    0),  
          PriceSum     = IsNull(Rest.PriceUnit,    0) * dCount,  
          NDSUnit      = IsNull(Rest.NDSUnit,      0),  
          NDSSum       = IsNull(Rest.NDSUnit,      0) * dCount,  
          PriceNDSUnit = IsNull(Rest.PriceNDSUnit, 0),  
          PriceNDSSum  = IsNull(Rest.PriceNDSUnit, 0) * dCount  
        from  
          #DocMaterial left join f_GetRestTMC(@CurrDate) Rest on #DocMaterial.idMaterial = Rest.idMaterial  
        where   
          Rest.idDepList = @idDepList  
      end    
        
-- Запишем материалы в созданную транзакцию  
      insert into DepTransMater  
      (  
        idDepTrans,  
        idMaterial,  
        dCount,  
        PriceUnit,   
        PriceSum,   
        NDSUnit,   
        NDSSum,  
        PriceNDSUnit,   
        PriceNDSSum  
      )  
      select   
        @idDepTrans_Mater,  
        idMaterial,  
        dCount,  
        PriceUnit,   
        PriceSum,   
        NDSUnit,   
        NDSSum,  
        PriceNDSUnit,   
 PriceNDSSum  
      from  
        #DocMaterial  
      where   
        idAssemblyLine = @idAssemblyLine  
  
      -- Проверить и провести документ с материалами
      exec sp_DepCheckTrans @idDepTrans_Mater, 1, 0
      
      -- Если двойной склад - то создадим зеркальный расход  
      if isNull(@bDoubleMater,0) <> 0   
        exec sp_CreateMirrorTrans_1_0 @idDepTrans_Mater, 0  
        
    end         
  
  fetch next from c_Profile  
  into  
    @idDepDocType,  
    @idDepName_Debet,  
    @idDepName_Credit,  
    @nDateType,  
    @is1,  
    @is2,  
    @is3,  
    @bUseCoef,  
    @nTaskType,  
    @idDepotSubDivision_Profile,  
    @idAssemblyLine  
  end    
  
  close c_Profile  
  deallocate c_Profile  

  -- Ранее созданный белый документ мог ожидать появления нужной даты или счёт-фактуры.
  -- После выполнения условия проводим его, не создавая повторный документ.
  declare @idDepTrans_Existing int

  declare ExistingMaterDocs cursor local fast_forward for
  select ExistingTrans.ID
  from DepTrans ExistingTrans
  where
    ExistingTrans.idParent = @idDepTrans and
    ExistingTrans.idDepDocType = 2 and
    isNull(ExistingTrans.bWrite, 0) <> 2 and
    (
      (
        isNull(ExistingTrans.is1, 0) = 1 and
        @bHasNumCalcFact = 1 and
        @TaskDateComplite is not null
      ) or
      (
        isNull(ExistingTrans.is2, 0) = 1 and
        @TaskDateCompliteGP is not null
      )
    ) and
    exists
    (
      select 1
      from DepTransMater DTM
      where DTM.idDepTrans = ExistingTrans.ID and
            isNull(DTM.bWrite, 0) = 0
    )
  order by ExistingTrans.DocDate, ExistingTrans.ID

  open ExistingMaterDocs
  fetch next from ExistingMaterDocs into @idDepTrans_Existing

  while @@fetch_status = 0
  begin
    exec sp_DepCheckTrans @idDepTrans_Existing, 1, 0
    fetch next from ExistingMaterDocs into @idDepTrans_Existing
  end

  close ExistingMaterDocs
  deallocate ExistingMaterDocs

  -- Заказ полностью списан, только если для каждой подходящей строки профиля
  -- уже создан свой дочерний складской документ.
  if not exists
  (
    select top 1 1
    from DepNameMaterGroup MaterProfile
    where
      MaterProfile.nProfile = 22 and
      (
        MaterProfile.nDateType not in (2, 6) or
        (MaterProfile.nDateType = 2 and @bHasNumCalcFact = 1 and @TaskDateComplite is not null) or
        (MaterProfile.nDateType = 6 and @TaskDateCompliteGP is not null)
      ) and
      (MaterProfile.nTaskType = 0 or
       (MaterProfile.nTaskType = 1 and @TypeOrder = 0) or
       (MaterProfile.nTaskType = 2 and @TypeOrder = 1)) and
      (isNull(MaterProfile.idDepotSubDivision, 0) = 0 or
       isNull(MaterProfile.idDepotSubDivision, 0) = isNull(@idDepotSubDivision_Task, 0)) and
      (isNull(MaterProfile.idAssemblyLine, 0) = 0 or
       exists
       (
         select top 1 1
         from #DocMaterial DocMaterial
         where DocMaterial.idAssemblyLine = MaterProfile.idAssemblyLine
       )) and
      not exists
      (
        select top 1 1
        from DepTrans ExistingTrans
        where
          ExistingTrans.idParent = @idDepTrans and
          isNull(ExistingTrans.idDepDocType, 0) = isNull(MaterProfile.idDepDocType, 0) and
          isNull(ExistingTrans.idDepName_Debet, 0) = isNull(MaterProfile.idDepName_Debet, 0) and
          isNull(ExistingTrans.idDepName_Credit, 0) = isNull(MaterProfile.idDepName_Credit, 0) and
          isNull(ExistingTrans.is1, 0) = isNull(MaterProfile.is1, 0) and
          isNull(ExistingTrans.is2, 0) = isNull(MaterProfile.is2, 0) and
          isNull(ExistingTrans.is3, 0) = isNull(MaterProfile.is3, 0)
      )
  )
  begin
    update DepTrans set bMaterWrite = 1 where ID = @idDepTrans
  end
    
  drop table #DocMaterial  
    
  -- Если стоит опция автосписания при формировании - пересчитаем день  
  if isNull(@bWtiteToReg,0) <> 0  
  begin  
    select @CurrDate = dbo.f_TruncDate(GetDate())  
      
    exec sp_depRecalcFromDay  @CurrDate, 1      
  end  
      
  set nocount off  
end  

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_depCreateMaterDoc.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_DepPrj_RecoverScannedGP.sql'
go

-- ============================================================
-- File: SP\sp_DepPrj_RecoverScannedGP.sql
-- ============================================================
-- Журнал связывает каждый восстановленный штрихкод с созданным документом.
if object_id('dbo.DepPrjRecoverScannedGPLog', 'U') is null
begin
  create table dbo.DepPrjRecoverScannedGPLog
  (
    ID bigint identity(1, 1) not null primary key,
    RunID uniqueidentifier not null,
    DateRun datetime2(0) not null default(sysdatetime()),
    idTask int not null,
    idBarCode int not null,
    idDepTransPrj int not null,
    idDepTrans int not null,
    idDepName int not null,
    DocDate date not null,
    bCreatedDoc bit not null
  )

  create index IX_DepPrjRecoverScannedGPLog_RunID
    on dbo.DepPrjRecoverScannedGPLog (RunID)
end
go

if object_id('dbo.sp_DepPrj_RecoverScannedGP', 'P') is not null
  drop procedure dbo.sp_DepPrj_RecoverScannedGP
go

create procedure dbo.sp_DepPrj_RecoverScannedGP
  @idTask int = null,
  @DateFrom date = null,
  @DateTo date = null,
  @Apply bit = 0,
  @RunID uniqueidentifier = null output
as
begin
  set nocount on

  -- Период для пакетного запуска проверяем по дате готовности DateCompliteGP.
  -- Восстанавливаем приход только для изготовленного заказа.
  if @idTask is null and
    (@DateFrom is null or @DateTo is null or @DateTo < @DateFrom)
  begin
    raiserror('Укажите заказ или корректный период', 16, 1)
    return
  end

  if @idTask is not null and
     not exists
     (
       select 1
       from Task
       where ID = @idTask and
             nState & 128 = 128
     )
  begin
    raiserror('Заказ не найден или не изготовлен', 16, 1)
    return
  end

  -- Сначала показываем позиции с отсканированными изделиями без прихода
  select
    T.ID as idTask,
    T.AccountNum,
    GPDepot.ID as idDepNameGP,
    GPDepot.Name as DepNameGP,
    P.Num as PosNum,
    P.nCount as Ordered,
    isnull(P.nCountManufakted, 0) as Posted,
    count(*) as ScannedWithoutComing
  from Task T
    join Project P on P.idTask = T.ID
    join BarCode B on B.idProject = P.ID
    outer apply
    (
      select top 1 DN.ID, DN.Name
      from DepName DN
      where DN.nType = 2 and
            DN.idDepotSubDivision = T.idDepotSubDivision
      order by DN.ID
    ) GPDepot
  where
    (
      (@idTask is not null and T.ID = @idTask) or
      (@idTask is null and
       T.DateCompliteGP >= @DateFrom and
       T.DateCompliteGP < dateadd(day, 1, @DateTo))
    ) and
    T.nState & 128 = 128 and
    B.idDepTransPrj is null and
    B.TimeScan is not null and
    B.idPyramidCompleted is not null and
    B.nState & 128 = 128 and
    isnull(P.nCountManufakted, 0) < P.nCount
  group by T.ID, T.AccountNum, GPDepot.ID, GPDepot.Name,
           P.Num, P.nCount, P.nCountManufakted
  order by T.ID, P.Num

  if @Apply = 0 return

  if @RunID is null
    set @RunID = newid()

  declare @idBarCode int, @BarCode varchar(12),
          @idTaskCurrent int, @idDepName int, @DocDate datetime,
          @idExistingDoc int, @idDepTrans int, @idDepTransPrj int,
          @Done int = 0, @Skipped int = 0, @Failed int = 0

  -- Курсор собирает штрихкоды, которые отсканировали, но не привязали к приходу ГП
  -- Склад выбираем по подразделению заказа, дату берём из его прихода ГП.
  declare c_BarCode cursor local fast_forward for
    select B.ID, B.BarCode, T.ID,
           GPDepot.ID,
           coalesce(D.DocDate, convert(date, T.DateComplite), convert(date, B.TimeScan))
    from BarCode B
      join Project P on P.ID = B.idProject
      join Task T on T.ID = P.idTask
      outer apply
      (
        select top 1 DN.ID
        from DepName DN
        where DN.nType = 2 and
              DN.idDepotSubDivision = T.idDepotSubDivision
        order by DN.ID
      ) GPDepot
      outer apply
      (
        select top 1 DT.idDepName_Credit, DT.DocDate
        from DepTrans DT
        where
          DT.idTask = T.ID and
          DT.idDepDocType = 1 and
          DT.idDepName_Credit = GPDepot.ID and
          DT.nType = 4
        order by DT.ID desc
      ) D
    where
      (
        (@idTask is not null and T.ID = @idTask) or
        (@idTask is null and
         T.DateCompliteGP >= @DateFrom and
         T.DateCompliteGP < dateadd(day, 1, @DateTo))
      ) and
      T.nState & 128 = 128 and
      B.idDepTransPrj is null and
      B.TimeScan is not null and
      B.idPyramidCompleted is not null and
      B.nState & 128 = 128 and
      isnull(P.nCountManufakted, 0) < P.nCount
    order by P.Num, B.Num, B.ID

  -- Открываем список и читаем штрихкод, заказ, склад и дату.
  open c_BarCode
  fetch next from c_BarCode into @idBarCode, @BarCode, @idTaskCurrent, @idDepName, @DocDate

  -- Пока FETCH находит следующую строку, обрабатываем один штрихкод
  -- Когда строки закончатся, @@fetch_status станет отличным от нуля
  while @@fetch_status = 0
  begin
    -- Базовая процедура принимает только склад готовой продукции
    if exists
    (
      select 1
      from DepName
      where ID = @idDepName and
            nType = 2
    )
    begin
      begin try
        -- Один штрихкод - одна транзакция: сбой не оставит неполный приход
        begin transaction

        -- Проверяем, был ли открытый приход до обработки этого штрихкода.
        set @idExistingDoc = null
        select top 1 @idExistingDoc = DT.ID
        from DepTrans DT
        where DT.idTask = @idTaskCurrent and
              DT.idDepDocType = 1 and
              DT.nType = 4 and
              DT.bMaterWrite = 0 and
              DT.DocDate = @DocDate and
              DT.idDepName_Credit = @idDepName

        exec dbo.sp_DepPrj_Add_Prj_BarCode_IG @DocDate, @BarCode, @idDepName

        -- Проверяем результат по связи штрихкода со строкой прихода
        set @idDepTrans = null
        set @idDepTransPrj = null
        select
          @idDepTransPrj = DP.ID,
          @idDepTrans = DP.idDepTrans
        from BarCode B
          join DepTransPrj DP on DP.ID = B.idDepTransPrj
        where B.ID = @idBarCode

        if @idDepTrans is not null
        begin
          -- Запись журнала сохраняется вместе с приходом.
          insert into dbo.DepPrjRecoverScannedGPLog
          (
            RunID, idTask, idBarCode, idDepTransPrj,
            idDepTrans, idDepName, DocDate, bCreatedDoc
          )
          values
          (
            @RunID, @idTaskCurrent, @idBarCode, @idDepTransPrj,
            @idDepTrans, @idDepName, convert(date, @DocDate),
            case when @idExistingDoc is null then 1 else 0 end
          )

          commit transaction
          set @Done = @Done + 1
        end
        else
        begin
          -- Процедура вернулась без ошибки, но приход не создала
          rollback transaction
          set @Skipped = @Skipped + 1
        end
      end try
      begin catch
        if @@trancount > 0 rollback transaction
        set @Failed = @Failed + 1
        select @idBarCode as idBarCode, error_message() as ErrorText
      end catch
    end
    else
    begin
      set @Failed = @Failed + 1
      select @idBarCode as idBarCode, N'Для подразделения заказа не найден склад ГП' as ErrorText
    end

    -- Читаем следующий штрихкод; после последнего цикл завершится
    fetch next from c_BarCode into @idBarCode, @BarCode, @idTaskCurrent, @idDepName, @DocDate
  end

  -- Освобождаем курсор после обхода всех найденных штрихкодов
  close c_BarCode
  deallocate c_BarCode

  select @RunID as RunID, @Done as Posted, @Skipped as Skipped, @Failed as Failed

  -- Список документов, затронутых текущим запуском.
  select
    L.RunID,
    L.idDepTrans,
    L.idTask,
    T.AccountNum,
    DN.Name as DepotName,
    DT.DocDate,
    count(*) as BarCodesAdded,
    max(convert(int, L.bCreatedDoc)) as CreatedThisRun
  from dbo.DepPrjRecoverScannedGPLog L
    join DepTrans DT on DT.ID = L.idDepTrans
    join Task T on T.ID = L.idTask
    join DepName DN on DN.ID = L.idDepName
  where L.RunID = @RunID
  group by L.RunID, L.idDepTrans, L.idTask, T.AccountNum, DN.Name, DT.DocDate
  order by L.idDepTrans
end
go

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_DepPrj_RecoverScannedGP.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_depRecalc.sql'
go

-- ============================================================
-- File: SP\sp_depRecalc.sql
-- ============================================================
if object_id('sp_depRecalc', 'P') is not null
  drop procedure sp_depRecalc
go

create procedure sp_depRecalc
as
-- Перерасчет всего склада от даты начала расчета
begin
  set nocount on

  declare @nTypeCalc int

  -- Если уже идёт пересчёт - то не пробуем и считать
  if exists (select 1 from Config where Name = 'ProceedRecalc')
  begin
    select
      'Операция отменена, потому что осуществляется пересчет пользователем ' + cast(Data as varchar)
    from Config
    where Name = 'ProceedRecalc'

    return
  end

  set @nTypeCalc = 0
  select @nTypeCalc = d_iNum from Config where Name = 'nDepotRecalcType'

  -- Пересчитываем только документы, которые уже были проведены
  exec sp_depResetBase null, 0

  if isnull(@nTypeCalc, 0) = 1
    exec sp_depRecalcFromDay_ByDoc null, 0
  else
    exec sp_depRecalcFromDay null, 0
end
go

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_depRecalc.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_depRecalcFromDay.sql'
go

-- ============================================================
-- File: SP\sp_depRecalcFromDay.sql
-- ============================================================
if object_id('dbo.sp_depRecalcFromDay', 'P') is not null
  drop procedure dbo.sp_depRecalcFromDay
go


create procedure sp_depRecalcFromDay( @DocDate datetime, @bCommit int = 0)
as
begin
  set nocount on
  
  declare
    @BegDate      datetime, 
    @StartDate    datetime,
    @EndDate      datetime,
    @CurDate      datetime,
    @idDepTrans   int,
    @idDepDocType int,
    @nFlag        int,
    @Price        decimal(15,4),
    @ID           int,
    @DocType      int
    
  select @nFlag = count(1) from Config where Name = 'ProceedRecalc'  
  
  if isnull(@nFlag, 0) <> 0
  begin
    raiserror ('Идет пересчет, операция отменена!', 0, 1)
    return
  end  
  else
    insert into config(name, DataCalc, data) values ('ProceedRecalc', 1, ltrim(system_user))

  print 'Тип пересчёта дня в складе - по времени создания и номеру'
  
  -- Создаем таблица закрытий периодов для складов
  create table #DepName
  (
    ID              int      null, 
    nType           int      null,  
    ClosePeriodDate datetime null
  )  
  
  -- Возможно, забирать больше параметров
  insert into #DepName(ID, nType, ClosePeriodDate)
  select 
    ID, 
    nType,
    dbo.f_GetSubDivisionClosePeriodDate(idDepotSubDivision) 
  from 
   DepName
  where
    nType <> 2 -- только материальные склады    
  
  -- Начальная дата пересчёта  
  select @BegDate  = min(DocDate) from DepTrans

  if @BegDate is null
    select @BegDate   = '2000-01-01'

  select @StartDate = min(ClosePeriodDate) from #DepName  
  select @StartDate = IsNull(@StartDate, @BegDate)        -- предохранитель
  
  -- Конечная дата пересчёта
  select @EndDate = max(DocDate) from DepTrans
  
  if ( @DocDate is not null ) 
  begin
    if @DocDate > @StartDate
      set @StartDate = @DocDate
  end

  -- Цикл по датам пересчёта  
  set @CurDate = dbo.f_TruncDate(@StartDate)
 
  --set @EndDate = @CurDate
 
  while @CurDate <= @EndDate
  begin
    print @CurDate 
    
    /*
    select
      DepTrans.ID,
      isnull(DepTrans.TimeCreate, -3),
      IsNull(DepTrans.Num,         0),       
      idDepDocType, 
      DocDate 
    from 
      DepTrans left join #DepName Debet  on DepTrans.idDepName_Debet  = Debet.ID
               left join #DepName Credit on DepTrans.idDepName_Credit = Credit.ID
    where  
      dbo.f_TruncDate(DocDate) = @CurDate and -- на текущую дату 

      DocDate >= case 
                   when IsNull(Debet.ClosePeriodDate, @BegDate) > IsNull(Credit.ClosePeriodDate,@BegDate)
                   then IsNull(Debet.ClosePeriodDate, @BegDate)
                   else IsNull(Credit.ClosePeriodDate,@BegDate)
                 end and -- не раньше даты закрытия для подразделения    

      IsNull(Debet.nType, 0) <> 2 and  -- не склад ГП
      IsNull(Credit.nType,0) <> 2 and  -- не склад ГП 

      ( Debet.ID is not null or Credit.ID is not null ) and

      ( (isnull(Debet.ID,  0) = isnull(idDepName_Debet,  0) or idDepName_Debet  = -1) and
        (isnull(Credit.ID, 0) = isnull(idDepName_Credit, 0) or idDepName_Credit = -1) ) and   -- Заглушаем некорректные документы с неверными складами

      ( ( IsNull(@bCommit,0) <> 0 ) or -- режим полного пересчета - берем все
        ( IsNull(@bCommit,0)  = 0 and bWrite > 0 )) -- режим проводки - берем только побывавшие в регистрах

    order by
      IsNull(DepTrans.TimeCreate, -3),
      IsNull(DepTrans.Num,         0),
      Case
        when idDepDocType = 9  then  0 -- Фиксация остатков
        when idDepDocType = 1  then  1 -- Приход
        when idDepDocType = 5  then  2 -- Перемещение
        when idDepDocType = 4  then  3 -- Ожидаемый Приход
        when idDepDocType = 2  then  4 -- Расход
        when idDepDocType = 3  then  5 -- Резерв материалов
        when idDepDocType = 6  then  6 -- Закрытие периода
        when idDepDocType = 20 then  7 -- Инвентаризация частичная
        when idDepDocType = 21 then  8 -- Инвентаризация полная (с ценами)
        when idDepDocType = 22 then  9 -- Инвентаризация полная
        when idDepDocType = 23 then 10 -- Инвентаризация частичная (с ценами)
        when idDepDocType = 7  then 11 -- Инвентаризация (старая)
        when idDepDocType = 8  then 12 -- Инвентаризация полная (старая)
      end, 
      DepTrans.ID 
    */
    
    -- цикл курсором по документам дня
    declare c_NonComit_all cursor for
    select
      DepTrans.ID, 
      idDepDocType, 
      DocDate 
    from 
      DepTrans left join #DepName Debet  on DepTrans.idDepName_Debet  = Debet.ID
               left join #DepName Credit on DepTrans.idDepName_Credit = Credit.ID
    where  
      dbo.f_TruncDate(DocDate) = @CurDate and -- на текущую дату 
      DocDate >= case 
                   when IsNull(Debet.ClosePeriodDate, @BegDate) > IsNull(Credit.ClosePeriodDate,@BegDate)
                   then IsNull(Debet.ClosePeriodDate, @BegDate)
                   else IsNull(Credit.ClosePeriodDate,@BegDate)
                 end and -- не раньше даты закрытия для подразделения    
      IsNull(Debet.nType, 0) <> 2 and  -- не склад ГП
      IsNull(Credit.nType,0) <> 2 and  -- не склад ГП 
      (Debet.ID is not null or Credit.ID is not null) and

      ( (isnull(Debet.ID,  0) = isnull(idDepName_Debet,  0) or idDepName_Debet  = -1) and
        (isnull(Credit.ID, 0) = isnull(idDepName_Credit, 0) or idDepName_Credit = -1) ) and   -- Заглушаем некорректные документы с неверными складами

      ( ( IsNull(@bCommit,0) <> 0 ) or -- режим полного пересчета - берем все
        ( IsNull(@bCommit,0)  = 0 and bWrite > 0 )) -- режим проводки - берем только побывавшие в регистрах

    order by
      Case
        when idDepDocType = 9  then  0 -- Фиксация остатков
        when idDepDocType = 1  then  1 -- Приход
        when idDepDocType = 5  then  2 -- Перемещение
        when idDepDocType = 4  then  3 -- Ожидаемый Приход
        when idDepDocType = 2  then  4 -- Расход
        when idDepDocType = 3  then  5 -- Резерв материалов
        when idDepDocType = 6  then  6 -- Закрытие периода
        when idDepDocType = 20 then  7 -- Инвентаризация частичная
        when idDepDocType = 21 then  8 -- Инвентаризация полная (с ценами)
        when idDepDocType = 22 then  9 -- Инвентаризация полная
        when idDepDocType = 23 then 10 -- Инвентаризация частичная (с ценами)
        when idDepDocType = 7  then 11 -- Инвентаризация (старая)
        when idDepDocType = 8  then 12 -- Инвентаризация полная (старая)
      end,
      IsNull(DepTrans.TimeCreate, -3),
      IsNull(DepTrans.Num,         0),
      DepTrans.ID    
      
    open c_NonComit_all
    
    fetch next from c_NonComit_all into @ID, @DocType, @DocDate

    -- Пройдем по всем не списанным 
    while @@FETCH_STATUS = 0
    begin
      -- Пересчитаем цены документа для:
      -- 2.  Расхода
      -- 5.  Передачи
      -- 20. Инвентаризации частичной
      -- 22. Инвентаризации полной
      
      --print 'sp_depRecalcFromDay ' + convert(varchar(20), getDate(), 114) + ' DepTrans.ID = ' + str(@ID) + ' idDepDocType = ' + str(@DocType)
      --print 'sp_depRecalcFromDay ' + str(@DocType)
      
      -- Перемещение и расход пересчитываются в sp_DepCheckTrans, цены же инвентаризаций пересчитаем тут
      if @DocType in (/*2, 5,*/ 20, 22)
        exec sp_depRecalcDocPrice @ID, @DocDate
        
      if @DocType in (8)  
        exec sp_depRecalcDocPrice_Old @ID, @DocDate
    
      if @DocType in (9)
        exec sp_DepCalcReg_TransAdd_FixRest @ID -- начальные остатки проводятся совей процедурой
      else
      begin
        -- Сбросили признаки
        update DepTrans      set bWrite = 0 where ID         = @ID
        update DepTransMater set bWrite = 0 where idDepTrans = @ID
        
        exec sp_DepCheckTrans @ID, 1, 0  -- Проверим, и если проверилась - спишем
      end
      
      --select * from DepReg      
      fetch next from c_NonComit_all into @ID, @DocType, @DocDate
    end
    
    close      c_NonComit_all
    deallocate c_NonComit_all
    
    -- Шаг по дате
    set @CurDate = dateadd(dd, 1, @CurDate)
  end  
  
  -- Чистим
  drop table #DepName
  
  -- Снимаем флаг пересчета
  delete from Config where Name = 'ProceedRecalc'

  set nocount off
end
go


go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_depRecalcFromDay.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_depUpdateMaterRegisterFull.sql'
go

-- ============================================================
-- File: SP\sp_depUpdateMaterRegisterFull.sql
-- ============================================================
if object_id('sp_depUpdateMaterRegisterFull', 'P') is not null
  drop procedure sp_depUpdateMaterRegisterFull
go

create procedure sp_depUpdateMaterRegisterFull
                 (
                   @idMaterial   int,              -- idMaterial или idProject
                   @idDecor      int, 
                   @DocDate      datetime,
                   @idDepList    int,              -- idDepList
                   @Rest         decimal(15,4), 
                   @PriceUnit    decimal(15,4), 
                   @PriceSum     decimal(15,4), 
                   @NDSUnit      decimal(15,4), 
                   @NDSSum       decimal(15,4), 
                   @PriceNDSUnit decimal(15,4), 
                   @PriceNDSSum  decimal(15,4),
                   @Reserv       decimal(15,4),                     
                   @Wait         decimal(15,4),       
                   @FreeRest     decimal(15,4) = 0,
                   
                   @idDepTrans   int = 0                  
--                 @Type         int               -- 1-Остаток, 3-Резерв, 4-Ож.Прих.   
--                 @preCreate    bit = 0        
                 )
as
-- Запись материала в регистр любым числом
-- Если списание задним числом, то регистры "будущих дней" пересчитываются
-- @preCreate <> 0 предварительно проверить регистр и пересоздать если надо
-- @isPrj     <> 0 создавать регистр продукции
begin
  set nocount on
  
  if ( @Rest = 0 and @PriceSum = 0 and @Wait = 0 and @Reserv = 0 ) -- Не пересчитывало разницу при нулевом остатке
    return

  declare
    @ID            int,
    @DocDateR      datetime,
    @idDepListR    int,             
    @RestR         decimal(15,4), 
    @PriceUnitR    decimal(15,4), 
    @PriceSumR     decimal(15,4), 
    @NDSUnitR      decimal(15,4), 
    @NDSSumR       decimal(15,4), 
    @PriceNDSUnitR decimal(15,4), 
    @PriceNDSSumR  decimal(15,4),
    @ReservR       decimal(15,4),
    @WaitR         decimal(15,4),
    @FreeRestR     decimal(15,4),
    @NewRest       decimal(15,4),     
    @bEmptyReg     bit

  Select top 1
    @ID            = ID,
    @DocDateR      = DocDate,
    @RestR         = Rest, 
    @PriceUnitR    = PriceUnit, 
    @PriceSumR     = PriceSum, 
    @NDSUnitR      = NDSUnit, 
    @NDSSumR       = NDSSum, 
    @PriceNDSUnitR = PriceNDSUnit, 
    @PriceNDSSumR  = PriceNDSSum,
    @ReservR       = Reserv,
    @WaitR         = Wait, 
    @FreeRestR     = FreeRest    
  From
    DepReg 
  Where
    idMaterial = @idMaterial and
    idDepList  = @idDepList  and
    DocDate   <= @DocDate    and
    IsNull(idDecor, 0) = IsNull(@idDecor, 0)
  order by 
    DocDate desc
    option (fast 1)    

  /*
  if ( @idMaterial = 1376 and @idDepList = 1 and @DocDate = '2022-08-03')
  begin
    select
      @idDepTrans,
      *
    From
      DepReg 
    Where
      idMaterial = @idMaterial and
      idDepList  = @idDepList  and
      DocDate   <= @DocDate    and
      IsNull(idDecor, 0) = IsNull(@idDecor, 0)
    order by 
      DocDate desc
      option (fast 1)
  end
  */

  select 
    @RestR         = IsNull(@RestR,         0), 
    @PriceUnitR    = IsNull(@PriceUnitR,    0),
    @PriceSumR     = IsNull(@PriceSumR,     0), 
    @NDSUnitR      = IsNull(@NDSUnitR,      0), 
    @NDSSumR       = IsNull(@NDSSumR,       0), 
    @PriceNDSUnitR = IsNull(@PriceNDSUnitR, 0), 
    @PriceNDSSumR  = IsNull(@PriceNDSSumR,  0), 
    @ReservR       = IsNull(@ReservR,       0), 
    @WaitR         = IsNull(@WaitR,         0), 
    @FreeRestR     = IsNull(@FreeRestR,     0) 
        
    -- Расход не меняет цену регистра
    if ( @Rest < 0 )
    begin
      select 
        @PriceSumR     = @PriceSumR    + @PriceSum,
        @NDSSumR       = @NDSSumR      + @NDSSum,
        @PriceNDSSumR  = @PriceNDSSumR + @PriceNDSSum
    end
    else 
    -- Приход на ненулевой регистр - считаем цену по среднему
    if ( @Rest >= 0 and @Rest + @RestR > 0 and @RestR >= 0)
    begin
      set @NewRest = @RestR + @Rest
      
      select 
        @PriceUnitR    = (@PriceSumR    + @PriceSum   ) / @NewRest,
        @PriceSumR     =  @PriceSumR    + @PriceSum,        
        @NDSUnitR      = (@NDSSumR      + @NDSSum     ) / @NewRest,
        @NDSSumR       =  @NDSSumR      + @NDSSum, 
        @PriceNDSUnitR = (@PriceNDSSumR + @PriceNDSSum) / @NewRest,
        @PriceNDSSumR  =  @PriceNDSSumR + @PriceNDSSum
    end
    else 
    -- Приход на минусовой регистр с переходом через 0
    if ( @Rest >= 0 /*and @Rest + @RestR > 0*/ and @RestR < 0)
    begin
      set @NewRest = @RestR + @Rest
      
      select 
        @PriceUnitR    = @PriceSum    / @Rest,
        @NDSUnitR      = @NDSSum      / @Rest,
        @PriceNDSUnitR = @PriceNDSSum / @Rest
        
      select  
        @PriceSumR     = @PriceUnitR    * @NewRest,
        @NDSSumR       = @NDSUnitR      * @NewRest,
        @PriceNDSSumR  = @PriceNDSUnitR * @NewRest
    end    
  
    select
     @RestR     = @RestR     + @Rest,    
     @ReservR   = @ReservR   + @Reserv,
     @WaitR     = @WaitR     + @Wait,
     @FreeRestR = @FreeRestR + @FreeRest    

    -- Нулевой остаток
    if @RestR = 0
    begin
      select
        @PriceSumR    = 0,
        @NDSSumR      = 0,
        @PriceNDSSumR = 0
    end
    
  --select @ReservR  

  /*
  if ( @idMaterial = 1376 and @idDepList = 1 and @DocDate = '2022-08-03')
  begin
    select
    @idDepList, @idMaterial, @idDecor, @DocDate, @RestR, @ReservR, @WaitR, @PriceUnitR, @PriceSumR, @NDSUnitR, @NDSSumR, @PriceNDSUnitR, @PriceNDSSumR, @FreeRestR
  end
  */

  if ( @DocDateR is null or @DocDateR <> @DocDate ) -- нету такого регистра на эту дату
  Begin
    Insert Into DepReg (idDepList,   idMaterial,  idDecor,  DocDate,   Rest,   Reserv,   Wait,   PriceUnit,   PriceSum,   NDSUnit,   NDSSum,   PriceNDSUnit,   PriceNDSSum, FreeRest)
    values             (@idDepList, @idMaterial, @idDecor, @DocDate, @RestR, @ReservR, @WaitR, @PriceUnitR, @PriceSumR, @NDSUnitR, @NDSSumR, @PriceNDSUnitR, @PriceNDSSumR, @FreeRestR)
  end
  else
  begin
    Update DepReg
    set
      Rest         = @RestR,       
      PriceUnit    = @PriceUnitR,
      PriceSum     = @PriceSumR,      
      NDSUnit      = @NDSUnitR,
      NDSSum       = @NDSSumR,            
      PriceNDSUnit = @PriceNDSUnitR,
      PriceNDSSum  = @PriceNDSSumR,

      Reserv       = @ReservR,
      Wait         = @WaitR,
      FreeRest     = @FreeRestR
    From
      DepReg
    Where
      ID = @ID
  end

  set nocount off
end
go


go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_depUpdateMaterRegisterFull.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_GetInvoiceWriteDateMatch.sql'
go

-- ============================================================
-- File: SP\sp_GetInvoiceWriteDateMatch.sql
-- ============================================================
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

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_GetInvoiceWriteDateMatch.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_GetMaterialsWithDateGap.sql'
go

-- ============================================================
-- File: SP\sp_GetMaterialsWithDateGap.sql
-- ============================================================
if object_id('dbo.sp_GetMaterialsWithDateGap', 'P') is not null
  drop procedure dbo.sp_GetMaterialsWithDateGap
go

create procedure dbo.sp_GetMaterialsWithDateGap @DateBegin datetime, @DateEnd   datetime
as
begin
  set nocount on

  declare @DateBeginDay datetime
  declare @DateEndDay   datetime

  /*
    Нормализуем входные даты и используем @DateEnd
    как границу между складами.

    Например:
      @DateBegin = 01.06.2026
      @DateEnd   = 30.06.2026

    Склад 2:
      >= 01.06.2026 00:00
      <  30.06.2026 00:00

    Склад 0:
      >= 30.06.2026 00:00
  */
  set @DateBeginDay = dateadd(day, datediff(day, 0, @DateBegin), 0)
  set @DateEndDay   = dateadd(day, datediff(day, 0, @DateEnd),   0)

  if @DateBeginDay > @DateEndDay
  begin
    raiserror('Дата начала интервала не может быть больше даты окончания.', 16, 1)

    return
  end


  ;with ParentDocs
  as
  (
    /*
      Родительские бухгалтерские документы не ограничиваем
      по их собственной дате. Интервал применяется ниже
      к DateCompliteGP заказа для склада 2.
    */
    select
      ParentDT.ID
    from DepTrans ParentDT
  ),

  DT0
  as
  (
    /*
      Склад 0.

      Берём документы начиная с даты разделения.

      Сразу группируем по:
        - родительскому документу;
        - подразделению;
        - материалу.

      Это защищает от перемножения строк при JOIN со складом 2.
    */
    select
      D0.idParent,
      DN0.Name                       as DepName,
      DTM0.idMaterial,

      sum(isnull(DTM0.dCount, 0))     as dCount0,
      sum(isnull(DTM0.PriceSum, 0))   as PriceSum0,
      sum(isnull(DTM0.NDSSum, 0))     as NDSSum0,
      sum(isnull(DTM0.PriceNDSSum, 0)) as PriceNDSSum0

    from ParentDocs P
    inner join DepTrans D0 on D0.idParent = P.ID
    inner join DepTransMater DTM0 on DTM0.idDepTrans = D0.ID
    inner join DepNameList DNL0 on DNL0.idDepName = D0.idDepName_Debet
    inner join DepName DN0 on DN0.ID = DNL0.idDepName
    inner join DepList DL0 on  DL0.ID  = DNL0.idDepList
                           and DL0.is1 = 1 
    inner join Task T0 on T0.ID = D0.idTask
    where
      T0.DateComplite >= @DateEndDay and
      D0.is1 = 1

    group by
      D0.idParent,
      DN0.Name,
      DTM0.idMaterial
  ),

  DT2
  as
  (
    /*
      Склад 2.

      Берём документы в интервале:
        от @DateBegin включительно;
        до @DateEnd не включительно.
    */
    select
      D2.idParent,
      DTM2.idMaterial,

      sum(isnull(DTM2.dCount, 0))      as dCount2,
      sum(isnull(DTM2.PriceSum, 0))    as PriceSum2,
      sum(isnull(DTM2.NDSSum, 0))      as NDSSum2,
      sum(isnull(DTM2.PriceNDSSum, 0)) as PriceNDSSum2

    from ParentDocs P
    inner join DepTrans D2 on D2.idParent = P.ID
    inner join DepTransMater DTM2 on DTM2.idDepTrans = D2.ID
    inner join DepNameList DNL2 on DNL2.idDepName = D2.idDepName_Debet
    inner join DepList DL2 on  DL2.ID  = DNL2.idDepList
                           and DL2.is2 = 1
    inner join Task T2 on T2.ID = D2.idTask
    where
      T2.DateCompliteGP >= @DateBeginDay and
      T2.DateCompliteGP <  @DateEndDay and
      D2.is2 = 1

    group by
      D2.idParent,
      DTM2.idMaterial
  ),

  MaterialsByDocument
  as
  (
    /*
      Соединяем уже просчитанные данные складов.

      Здесь получается одна строка материала
      на родительский документ и подразделение.
    */
    select
      DT0.DepName,
      DT0.idMaterial,

      DT0.dCount0,
      DT0.PriceSum0,
      DT0.NDSSum0,
      DT0.PriceNDSSum0,

      DT2.dCount2,
      DT2.PriceSum2,
      DT2.NDSSum2,
      DT2.PriceNDSSum2

    from DT0

    inner join DT2 on  DT2.idParent   = DT0.idParent
                   and DT2.idMaterial = DT0.idMaterial
  )

  /*
    Итоговая группировка.

    Одна строка результата:
      подразделение + материал.

    Никакой группировки по:
      - дате;
      - заказу;
      - накладной;
      - родительскому документу.
  */
  select
    @DateBeginDay                 as DateBegin,
    @DateEndDay                   as DateEnd,
    @DateEndDay                   as DateGap,

    MDB.DepName,

    M.ID                          as idMaterial,
    M.Name                        as MaterialName,

    sum(MDB.dCount0)              as dCount0,
    sum(MDB.dCount2)              as dCount2,

    sum(MDB.PriceSum0)            as PriceSum0,
    sum(MDB.PriceSum2)            as PriceSum2,

    sum(MDB.NDSSum0)              as NDSSum0,
    sum(MDB.NDSSum2)              as NDSSum2,

    sum(MDB.PriceNDSSum0)         as PriceNDSSum0,
    sum(MDB.PriceNDSSum2)         as PriceNDSSum2

  from MaterialsByDocument MDB

  inner join Material M on M.ID = MDB.idMaterial

  group by
    MDB.DepName,
    M.ID,
    M.Name

  order by
    M.Name,
    MDB.DepName

  set nocount off
end
go

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_GetMaterialsWithDateGap.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_GetNextDepTransNumInvoice.sql'
go

-- ============================================================
-- File: SP\sp_GetNextDepTransNumInvoice.sql
-- ============================================================
if object_id('sp_GetNextDepTransNumInvoice', 'P') is not null
  drop procedure dbo.sp_GetNextDepTransNumInvoice
go

-- Возвращает следующий номер приходной или расходной накладной.
-- Для склада №2 расходные накладные имеют отдельную последовательность РН-1, РН-2...
-- Для остальных складов номер расходной накладной по-прежнему совпадает с номером счёт-фактуры заказа.
create procedure dbo.sp_GetNextDepTransNumInvoice
  @idDepDocType int,
  @NumCalcFact  varchar(64),
  @NumInvoice   varchar(10) output,
  @is2          int = 0
as
begin
  set nocount on

  declare @iNum bigint

  if @idDepDocType = 1
  begin
    if not exists
    (
      select 1
      from Config
      where Name = 'LastNumInvoiceDepTrans_PN' and DataCalc = 0
    )
    begin
      insert into Config (Name, DataCalc, d_iNum)
      values ('LastNumInvoiceDepTrans_PN', 0, 0)
    end

    update Config with (updlock, rowlock)
    set @iNum = d_iNum = isNull(d_iNum, 0) + 1
    where Name = 'LastNumInvoiceDepTrans_PN' and DataCalc = 0

    set @NumInvoice = 'ПН-' + cast(@iNum as varchar(10))
  end

  if @idDepDocType = 2 and @is2 = 1
  begin
    if not exists
    (
      select 1
      from Config
      where Name = 'LastNumInvoiceDepTrans_RN' and DataCalc = 0
    )
    begin
      insert into Config (Name, DataCalc, d_iNum)
      values ('LastNumInvoiceDepTrans_RN', 0, 0)
    end

    update Config with (updlock, rowlock)
    set @iNum = d_iNum = isNull(d_iNum, 0) + 1
    where Name = 'LastNumInvoiceDepTrans_RN' and DataCalc = 0

    set @NumInvoice = 'РН-' + cast(@iNum as varchar(10))
  end
  else if @idDepDocType = 2 and
          nullif(trim(@NumCalcFact), '') is not null and
          trim(@NumCalcFact) <> '-'
  begin
    set @NumInvoice = 'РН-' + trim(@NumCalcFact)
  end

  set nocount off
end
go

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_GetNextDepTransNumInvoice.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_GetPendingDepTrans.sql'
go

-- ============================================================
-- File: SP\sp_GetPendingDepTrans.sql
-- ============================================================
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



go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_GetPendingDepTrans.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_GetPendingDepTrans_IZO.sql'
go

-- ============================================================
-- File: SP\sp_GetPendingDepTrans_IZO.sql
-- ============================================================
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

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_GetPendingDepTrans_IZO.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_GetRest_AllDepList.sql'
go

-- ============================================================
-- File: SP\sp_GetRest_AllDepList.sql
-- ============================================================
if object_id('sp_GetRest_AllDepList', 'P') is not null
  drop procedure sp_GetRest_AllDepList
go
-- Для отчета "Остатки на дату".
create procedure sp_GetRest_AllDepList @idSubDivision       int,
                                           @DocDateEnd          datetime,
                                           @bNDS                bit
as
begin
  set nocount on
 

  create table #DepList
  (
    ID            int,
    Name          varchar(100),
    nOrderDepList int
  )

  create table #MaterialColor
  (
    idMaterial  int,
    FolderPath  varchar(1000)
  )

  insert into #DepList (ID, Name, nOrderDepList) 
    select 
      DL.ID, 
      DL.Name, 
      DL.nOrder 
    from DepList DL
    inner join DepNameList DNL on DNL.idDepList = DL.ID
    inner join DepName     DN  on DNL.idDepName = DN.ID
    where DN.idDepotSubDivision = @idSubDivision or
          @idSubDivision = 0   -- Если не передали параметр выводим все из всех складов
  insert into #MaterialColor (idMaterial, FolderPath)
    select M.ID, dbo.f_GetTreeMaterialFolder(IsNull(M.IdtGroup, 0))
    from Material M
    

  declare @sDepList varchar(2000)
  set @sDepList = ''

  select @sDepList = @sDepList + Name + ', ' from #DepList

  if DATALENGTH (@sDepList) > 0
    select @sDepList = left(@sDepList, LEN(@sDepList) - 2)  -- заменим datalength() на len(), datalength() для nvarchar вернет длину x2 

  declare @idDepList     int,          -- Для строк с папками.
          @sDepListName  varchar(100), -- Для строк с папками.
          @nOrderDepList int           -- Для строк с папками.

  select top 1 @idDepList = ID, @sDepListName = Name, @nOrderDepList = nOrderDepList from #DepList

  select
    2 as nOrder,
    DL.nOrderDepList,
    MC.idMaterial,
    RC.MaterName as Name,
    MC.FolderPath,
    @DocDateEnd as DateEnd,
    case when @bNDS = 1 then 'с НДС' else 'без НДС' end as sNDS,
    @sDepList as sDepList,
    RC.DocDate,
    RC.MaterArt,
    RC.UnitName,
    RC.DepListName,
    RC.idDepList,
    round(RC.Rest, 3) as Rest,
    RC.PriceSum,
    RC.Mass,
    RC.dTotalCount,
    RC.dTotalWeight,
    round(IsNull(RC.PriceAvg, 0), 2) as PriceAvg,
    DepReg.PriceUnit
  from #MaterialColor MC
    inner join dbo.f_GetRest_Cross(@DocDateEnd, @bNDS) RC on RC.idMaterial = MC.idMaterial    
    inner join #DepList DL on DL.ID = RC.idDepList--) t
    inner join DepReg            on DepReg.DocDate            = RC.DocDate    and
                                    DepReg.idMaterial         = MC.idMaterial and
                                    DepReg.idDepList          = RC.idDepList
  --order by
  --  FolderPath, nOrder, idMaterial, idColorIns, idColorBase, idColorExt

  drop table #DepList
  drop table #MaterialColor

  set nocount off
end
go

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_GetRest_AllDepList.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_GetRest_DepTurnDepList.sql'
go

-- ============================================================
-- File: SP\sp_GetRest_DepTurnDepList.sql
-- ============================================================
-- Для отчета "Остатки ТМЦ".  
if object_id('dbo.sp_GetRest_DepTurnDepList', 'P') is not null
  drop procedure dbo.sp_GetRest_DepTurnDepList
go

--drop proc sp_GetRest_AllDepList
create procedure sp_GetRest_DepTurnDepList @idSubDivision       int,  
                                       @DocDateEnd          datetime,  
                                       @bNDS                bit  
as  
begin  
  set nocount on  
   
  
  create table #DepList  
  (  
    ID            int,  
    Name          varchar(100),  
    nOrderDepList int  
  )  
  
  create table #MaterialColor  
  (  
    idMaterial  int,  
    FolderPath  varchar(1000)  
  )  
  
  insert into #DepList (ID, Name, nOrderDepList)   
    select   
      DL.ID,   
      DL.Name,   
      DL.nOrder   
    from DepList DL  
    inner join DepNameList DNL on DNL.idDepList = DL.ID  
    inner join DepName     DN  on DNL.idDepName = DN.ID  
    where DL.is1 = 1 and
          (
            DN.idDepotSubDivision = @idSubDivision
            or @idSubDivision = 0
          )   -- Если не передали параметр выводим все из всех складов  
  insert into #MaterialColor (idMaterial, FolderPath)  
    select M.ID, dbo.f_GetTreeMaterialFolder(IsNull(M.IdtGroup, 0))  
    from Material M  
      
  
  declare @sDepList varchar(2000)  
  set @sDepList = ''  
  
  select @sDepList = @sDepList + Name + ', ' from #DepList  
  
  if DATALENGTH (@sDepList) > 0  
    select @sDepList = left(@sDepList, LEN(@sDepList) - 2)  -- заменим datalength() на len(), datalength() для nvarchar вернет длину x2   
  
  declare @idDepList     int,          -- Для строк с папками.  
          @sDepListName  varchar(100), -- Для строк с папками.  
          @nOrderDepList int           -- Для строк с папками.  
  
  select top 1 @idDepList = ID, @sDepListName = Name, @nOrderDepList = nOrderDepList from #DepList  
  
  select  
    2 as nOrder,  
    DL.nOrderDepList,  
    MC.idMaterial,  
    RC.MaterName as Name,  
    MC.FolderPath,  
    @DocDateEnd as DateEnd,  
    case when @bNDS = 1 then 'с НДС' else 'без НДС' end as sNDS,  
    @sDepList as sDepList,  
    RC.DocDate,  
    RC.MaterArt,  
    RC.UnitName,  
    RC.DepListName,  
    RC.idDepList,  
    round(RT.Rest, 3) as Rest,  
    RT.PriceSum,  
    RC.Mass,  
    RC.dTotalCount,  
    RC.dTotalWeight,  
    round(IsNull(RC.PriceAvg, 0), 2) as PriceAvg,  
    RT.PriceUnit  
  from #MaterialColor MC  
    inner join dbo.f_GetRest_Cross(@DocDateEnd, @bNDS) RC on RC.idMaterial = MC.idMaterial      
    inner join #DepList DL on DL.ID = RC.idDepList--) t  
    inner join dbo.f_GetrestTMC(@DocDateEnd) RT on RT.idMaterial = RC.idMaterial
                                               and RT.idDepList  = RC.idDepList
  --order by  
  --  FolderPath, nOrder, idMaterial, idColorIns, idColorBase, idColorExt  
  
  drop table #DepList  
  drop table #MaterialColor  
  
  set nocount off  
end  

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_GetRest_DepTurnDepList.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_GetRest_DepTurnDepList_0_2.sql'
go

-- ============================================================
-- File: SP\sp_GetRest_DepTurnDepList_0_2.sql
-- ============================================================
if object_id('dbo.sp_GetRest_DepTurnDepList_0_2', 'P') is not null
    drop procedure dbo.sp_GetRest_DepTurnDepList_0_2
go

create procedure dbo.sp_GetRest_DepTurnDepList_0_2
    @idSubDivision int,
    @DocDateEnd    datetime,
    @bNDS          bit
as
begin
    set nocount on

    create table #DepList
    (
        ID                   int,
        Name                 varchar(100),
        nOrderDepList        int,
        idDepotSubDivision   int,
        DepType              int
    )

    create table #MaterialColor
    (
        idMaterial int,
        FolderPath varchar(1000)
    )

    /*
        DL.is1 = 1 считаем складом 0 — как в рабочей процедуре.

        Склад 2 пока определяем по окончанию названия:
        "Склад Ступино 2", "Склад Щёлково 2" и т.д.
    */
    insert into #DepList
    (
        ID,
        Name,
        nOrderDepList,
        idDepotSubDivision,
        DepType
    )
    select distinct
        DL.ID,
        DL.Name,
        DL.nOrder,
        DN.idDepotSubDivision,

        case
            when DL.is1 = 1 then 0
            when rtrim(DL.Name) like '% 2' then 2
        end as DepType

    from DepList DL

    inner join DepNameList DNL on DNL.idDepList = DL.ID
    inner join DepName DN on DN.ID = DNL.idDepName

    where
        (
            DN.idDepotSubDivision = @idSubDivision
            or @idSubDivision = 0
        )
        and
        (
            DL.is1 = 1
            or rtrim(DL.Name) like '% 2'
        )

    /*
        Формируем пару складов 0 и 2
        для каждого подразделения.
    */
    select
        idDepotSubDivision,

        max(case when DepType = 0 then ID end) as idDepList0,
        max(case when DepType = 0 then Name end) as DepListName0,
        max(case when DepType = 0 then nOrderDepList end) as nOrderDepList0,
        max(case when DepType = 2 then ID end) as idDepList2,
        max(case when DepType = 2 then Name end) as DepListName2,
        max(case when DepType = 2 then nOrderDepList end) as nOrderDepList2

    into #DepPairs
    from #DepList
    group by idDepotSubDivision

    insert into #MaterialColor
    (
        idMaterial,
        FolderPath
    )
    select
        M.ID,
        dbo.f_GetTreeMaterialFolder(IsNull(M.IdtGroup, 0))
    from Material M

    /*
        Материализуем результаты функций один раз.
    */
    select
        RC.idMaterial,
        RC.MaterName,
        RC.DocDate,
        RC.MaterArt,
        RC.UnitName,
        RC.DepListName,
        RC.idDepList,
        RC.Rest,
        RC.PriceSum,
        RC.Mass,
        RC.dTotalCount,
        RC.dTotalWeight,
        RC.PriceAvg
    into #RestCross
    from dbo.f_GetRest_Cross(@DocDateEnd, @bNDS) RC

    select
        RT.idMaterial,
        RT.idDepList,
        RT.Rest,
        RT.PriceSum,
        RT.PriceUnit
    into #RestTMC
    from dbo.f_GetrestTMC(@DocDateEnd) RT

    create index IX_RestCross_Material_DepList
        on #RestCross (idMaterial, idDepList)

    create index IX_RestTMC_Material_DepList
        on #RestTMC (idMaterial, idDepList)

    declare @sDepList varchar(2000)

    set @sDepList = ''

    select
        @sDepList = @sDepList + Name + ', '
    from #DepList

    if LEN(@sDepList) > 0
        set @sDepList = left(@sDepList, LEN(@sDepList) - 2)

    /*
        Получаем материалы, которые присутствуют
        хотя бы на одном из складов пары.
    */
    ;with MaterialBySubdivision as
    (
        select distinct
            DP.idDepotSubDivision,
            RC.idMaterial
        from #DepPairs DP

        inner join #RestCross RC
            on RC.idDepList = DP.idDepList0
            or RC.idDepList = DP.idDepList2
    )

    select
        2 as nOrder,
        MBS.idDepotSubDivision,
        MC.idMaterial,
        IsNull(RC0.MaterName, RC2.MaterName) as Name,
        MC.FolderPath,
        @DocDateEnd as DateEnd,
        case
            when @bNDS = 1 then 'с НДС'
            else 'без НДС'
        end as sNDS,
        @sDepList as sDepList,
        IsNull(RC0.MaterArt, RC2.MaterArt) as MaterArt,
        IsNull(RC0.UnitName, RC2.UnitName) as UnitName,

        /* Данные склада 0 */
        DP.nOrderDepList0,
        DP.DepListName0,
        DP.idDepList0,
        RC0.DocDate as DocDate0,
        round(IsNull(RT0.Rest, IsNull(RC0.Rest, 0)), 3) as Rest0,
        IsNull(RT0.PriceSum, IsNull(RC0.PriceSum, 0)) as PriceSum0,

        RC0.Mass as Mass0,
        RC0.dTotalCount as dTotalCount0,
        RC0.dTotalWeight as dTotalWeight0,

        round(IsNull(RC0.PriceAvg, 0),2) as PriceAvg0,
        IsNull(RT0.PriceUnit, IsNull(RC0.PriceAvg, 0)) as Cost0,

        /* Данные склада 2 */
        DP.nOrderDepList2,
        DP.DepListName2,
        DP.idDepList2,
        RC2.DocDate as DocDate2,
        round(IsNull(RT2.Rest, IsNull(RC2.Rest, 0)), 3) as Rest2,
        IsNull(RT2.PriceSum, IsNull(RC2.PriceSum, 0)) as PriceSum2,
        RC2.Mass as Mass2,
        RC2.dTotalCount as dTotalCount2,
        RC2.dTotalWeight as dTotalWeight2,

        round(IsNull(RC2.PriceAvg, 0), 2) as PriceAvg2,
        IsNull(RT2.PriceUnit, IsNull(RC2.PriceAvg, 0)) as Cost2

    from MaterialBySubdivision MBS
    inner join #DepPairs DP on DP.idDepotSubDivision = MBS.idDepotSubDivision
    inner join #MaterialColor MC on MC.idMaterial = MBS.idMaterial
    left join #RestCross RC0 on RC0.idMaterial = MBS.idMaterial
                            and RC0.idDepList = DP.idDepList0
    left join #RestTMC RT0 on RT0.idMaterial = MBS.idMaterial
                           and RT0.idDepList = DP.idDepList0
    left join #RestCross RC2 on RC2.idMaterial = MBS.idMaterial
                             and RC2.idDepList = DP.idDepList2
    left join #RestTMC RT2 on RT2.idMaterial = MBS.idMaterial
                           and RT2.idDepList = DP.idDepList2
    drop table #RestTMC
    drop table #RestCross
    drop table #DepPairs
    drop table #DepList
    drop table #MaterialColor

    set nocount off
end
go

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_GetRest_DepTurnDepList_0_2.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_GetTaskTreeLogistic.sql'
go

-- ============================================================
-- File: SP\sp_GetTaskTreeLogistic.sql
-- ============================================================
if exists (select * from dbo.sysobjects where id = OBJECT_ID(N'[dbo].[sp_GetTaskTreeLogistic]') AND OBJECTPROPERTY(id, N'IsProcedure') = 1)
  drop procedure [dbo].[sp_GetTaskTreeLogistic]
go
  
-- [ab] Вернёт таблицу строющую дерево заказов и его прохождение по логистике обработки  
create procedure sp_GetTaskTreeLogistic  
                   @AccountNum   varchar(150),  
                   @InvoiceNum   varchar(150),  
                   @ClientName   varchar(255),  
                   @TTNNum       varchar(50),   -- Номер ТТН  
                   @iPositionNum int,  
                   @sBarCodeNum  varchar(50),  
                   @sCode_1C     varchar(50)  = '',  
                   @sMarking     varchar(50)  = '',  
                   @NumCalcFact  varchar(150) = '',  
                   @StrictAN     int          = 0,   -- bool, точное совпадение по @AccountNum  
                   @bStatusReady int          = 0,   -- bool, выводит колонку с готовностью по раскрою  
                   @iWindowNum   int          = null,  
                   @ID_Import    int          = null  
as  
begin  
  set nocount on  
  
  -- СТАВЛЮ В NULL ЕЕ, ТАК КАК ПОИСК С ЭТОЙ ОПЦИЕЙ НЕ РАБОТАЕТ!
  set @ID_Import = null 

  -- Заголовки заказов.  
  create table #TaskTree  
  (  
    TableLevel    int,  
    nOrder        int,  
    Name          varchar(30)  collate Cyrillic_General_CI_AS,  
    idTask        int,  
    iAccountNum   int,  
    AccountNum    varchar(150) collate Cyrillic_General_CI_AS,  
    InvoiceNum    varchar(150) collate Cyrillic_General_CI_AS,  
    ClientName    varchar(255) collate Cyrillic_General_CI_AS,  
    idManufTask   int,  
    idSawTaskMain int,  
    idShip        int,  
    Date          datetime,  
    DateComplete  datetime,  
    nCount        int,  
    UserName      varchar(50)  collate Cyrillic_General_CI_AS,  
    Price         float,  
    idClient      int,  
    nType         int,  
    StatusReady   varchar(16)  collate Cyrillic_General_CI_AS,  
    NumCalcFact   varchar(150) collate Cyrillic_General_CI_AS,  
    ID_Import     int  
  )  
  
  -- Баркоды.  
  create table #Temp  
  (  
    idTask            int,  
    iAccountNum       int,  
    AccountNum        varchar(150) collate Cyrillic_General_CI_AS,  
    InvoiceNum        varchar(150) collate Cyrillic_General_CI_AS,  
    Date              datetime,  
    DateComplete      datetime,  
    nCount            int,  
    Price             float,  
    idUsers           int,  
    ClientName        varchar(255) collate Cyrillic_General_CI_AS,  
    idBarCode         int,  
    idBarCode_Reject  int,  
    idPyramidCompleted int,  
    idTransport        int,  
    SumWithNDSProject float,  
    nCountProject     int,  
    idClient          int,  
    NumCalcFact        varchar(150) collate Cyrillic_General_CI_AS,  
    ID_Import          int  
  )  
  
  -- Переделки.  
  create table #Temp_Reject  
  (  
    idBarCode         int,  
    idBarCode_Reject  int,  
    RejectLevel       int,  
    idTask            int,  
    iAccountNum       int,  
    AccountNum        varchar(150) collate Cyrillic_General_CI_AS,  
    Date              datetime,  
    DateComplete      datetime,  
    nCount            int,  
    SumWithNDSProject float,  
    nCountProject     int,  
    idClient          int,  
    NumCalcFact       varchar(150) collate Cyrillic_General_CI_AS,  
    ID_Import         int  
  )  
  
  -- Счёт цен  
  create table #Temp_CalcPrice  
  (  
    idProject      int,  
    idShip         int,  
    SumPrice_Ship  decimal(18, 2),                             -- Сумма по отгрузке  
    SumPrice_Pos   decimal(18, 2)                              -- Сумма по отгрузке        
  )  
  
  -- Ищем ТТН?  
  if IsNull(@TTNNum, '') != ''  
    insert into #Temp(idTask,        iAccountNum,       AccountNum,  InvoiceNum,   Date, DateComplete,   nCount,   Price,   idUsers, ClientName, idBarCode,     idBarCode_Reject,     idPyramidCompleted,   idTransport,       SumWithNDSProject,              
                                           nCountProject, idClient, NumCalcFact,   ID_Import)  
    select            T.ID, IsNull(T.iAccountNum, 0), T.AccountNum, T.Num,       T.Date, T.DateComplite, T.PosCount, T.Price, T.idUsers, C.Name, B.ID, IsNull(B.idBarCode_Reject, 0), B.idPyramidCompleted, B.idTransport,     P.SumWithNDS / case when IsNull(
P.nCount, 0) = 0 then 1 else P.nCount end, P.nCount,        C.ID, T.NumCalcFact, T.ID_Import  
    from Transport TR  
      inner join BarCode B on B.idTransport = TR.ID  
      inner join Project P on P.ID  = B.idProject  
      inner join Task T    on T.ID  = P.idTask  
      inner join Client  C on C.ID  = T.idClient  
    where  
      TR.Num like ('%' + @TTNNum + '%')  
  else  
  -- Ищем заказ?  
  if IsNull(@AccountNum, '') != '' or
     IsNull(@InvoiceNum, '') != '' or
     IsNull(@sBarCodeNum, '') != '' or
     IsNull(@ID_Import, 0) != 0
    insert into #Temp(idTask,        iAccountNum,       AccountNum,  InvoiceNum,  Date, DateComplete,     nCount,   Price,   idUsers, ClientName, idBarCode,     idBarCode_Reject,     idPyramidCompleted,   idTransport,         SumWithNDSProject,           
                                              nCountProject, idClient, NumCalcFact,   ID_Import)  
    select            T.ID, IsNull(T.iAccountNum, 0), T.AccountNum, T.Num, T.Date, T.DateComplite, T.PosCount, T.Price, T.idUsers, C.Name,        B.ID, IsNull(B.idBarCode_Reject, 0), B.idPyramidCompleted, B.idTransport,       P.SumWithNDS / case when IsNull(P.nCount, 0) = 0 then 1 else P.nCount end, P.nCount,        C.ID, T.NumCalcFact, T.ID_Import  
    from   
      Task              T  
      left join Project P on T.ID = P.idTask  
      left join Client  C on C.ID = T.idClient  
      left join BarCode B on P.ID = B.idProject  -- [ab] Вот так найдём заказ даже без штрих-кодов.  
    where  
      (IsNull(@AccountNum, '') = '' or
       (@StrictAN = 1 and T.AccountNum = @AccountNum) or
       (@StrictAN = 0 and T.AccountNum like ('%' + @AccountNum + '%'))) and
      (IsNull(@InvoiceNum, '') = '' or
       (@StrictAN = 1 and IsNull(T.Num, '') in (@InvoiceNum, replace(@InvoiceNum, 'C', 'С'))) or
       (@StrictAN = 0 and
        (IsNull(T.Num, '') like ('%' + @InvoiceNum + '%') or
         IsNull(T.Num, '') like ('%' + replace(@InvoiceNum, 'C', 'С') + '%')))) and
      (IsNull(@ClientName, '') = '' or C.Name like ('%' + @ClientName + '%')) and
      (IsNull(@ID_Import, 0) = 0 or T.ID_Import = @ID_Import) and
      IsNull(B.BarCode, '') like ('%' + @sBarCodeNum + '%') and  
      (P.Num = @iPositionNum or @iPositionNum is null)      and   
      (P.NumClient = @iWindowNum or @iWindowNum is null)  
  else  
  -- Все заказы клиента?  
  if IsNull(@AccountNum, '') = '' and IsNull(@ClientName, '') != ''  
    insert into #Temp(idTask,        iAccountNum,       AccountNum, InvoiceNum,   Date, DateComplete,    nCount,   Price,   idUsers, ClientName, idBarCode,     idBarCode_Reject,     idPyramidCompleted,   idTransport,         SumWithNDSProject,            
                                             nCountProject, idClient, NumCalcFact,   ID_Import)  
    select            T.ID, IsNull(T.iAccountNum, 0), T.AccountNum, T.Num, T.Date, T.DateComplite,T.PosCount, T.Price, T.idUsers, C.Name,        B.ID, IsNull(B.idBarCode_Reject, 0), B.idPyramidCompleted, B.idTransport,       P.SumWithNDS / case when IsNull(P.nCount, 0) = 0 then 1 else P.nCount end, P.nCount,        C.ID, T.NumCalcFact, T.ID_Import  
    from BarCode B  
      inner join Project P on P.ID = B.idProject  
      inner join Task T    on T.ID = P.idTask  
      inner join Client  C on C.ID = T.idClient  
    where  
      C.Name like ('%' + @ClientName + '%')  
  else  
  -- Ищем заказ по номеру счета-фактуры?   
  if IsNull(@NumCalcFact, '') != ''  
    insert into #Temp(idTask,        iAccountNum,       AccountNum,  InvoiceNum,  Date, DateComplete,     nCount,   Price,   idUsers, ClientName, idBarCode,     idBarCode_Reject,     idPyramidCompleted,   idTransport,         SumWithNDSProject,           
                                              nCountProject, idClient, NumCalcFact,   ID_Import)  
    select            T.ID, IsNull(T.iAccountNum, 0), T.AccountNum, T.Num, T.Date, T.DateComplite, T.PosCount, T.Price, T.idUsers, C.Name,        B.ID, IsNull(B.idBarCode_Reject, 0), B.idPyramidCompleted, B.idTransport,       P.SumWithNDS / case when IsNull(P.nCount, 0) = 0 then 1 else P.nCount end, P.nCount,        C.ID, T.NumCalcFact, T.ID_Import  
    from   
      Task          T  
      left join Project P on T.ID = P.idTask  
      left join Client  C on C.ID = T.idClient  
      left join BarCode B on P.ID = B.idProject  
    where  
      T.NumCalcFact like ('%' + @NumCalcFact + '%') and  
      IsNull(B.BarCode, '') like ('%' + @sBarCodeNum + '%') and  
      (P.Num = @iPositionNum or @iPositionNum is null)  and (P.NumClient = @iWindowNum or @iWindowNum is null)  
  -- Ищем по коду 1С  
  else  
  if IsNull(@AccountNum, '') = '' and IsNull(@sCode_1C, '') != ''  
    insert into #Temp(idTask,        iAccountNum,       AccountNum, InvoiceNum,   Date, DateComplete,    nCount,   Price,   idUsers, ClientName, idBarCode,     idBarCode_Reject,     idPyramidCompleted,   idTransport,        SumWithNDSProject,            
                                             nCountProject, idClient, NumCalcFact,   ID_Import)  
    select            T.ID, IsNull(T.iAccountNum, 0), T.AccountNum, T.Num, T.Date, T.DateComplite,T.PosCount, T.Price, T.idUsers, C.Name,        B.ID, IsNull(B.idBarCode_Reject, 0), B.idPyramidCompleted, B.idTransport,      P.SumWithNDS / case when IsNull
(P.nCount, 0) = 0 then 1 else P.nCount end, P.nCount,        C.ID, T.NumCalcFact, T.ID_Import  
    from BarCode B  
      inner join Project P on P.ID = B.idProject  
      inner join Task T    on T.ID = P.idTask  
      left  join Client  C on C.ID = T.idClient  
    where  
      (@StrictAN = 1 and P.Code_1C = @sCode_1C) or (@StrictAN = 0 and P.Code_1C like ('%' + @sCode_1C + '%'))  
  else  
  -- Ищем по маркировке  
  if IsNull(@AccountNum, '') = '' and IsNull(@sMarking, '') != ''  
    insert into #Temp(idTask,        iAccountNum,       AccountNum, InvoiceNum,  Date, DateComplete,    nCount,   Price,   idUsers, ClientName, idBarCode,     idBarCode_Reject,     idPyramidCompleted,   idTransport,     SumWithNDSProject,                 
                                        nCountProject, idClient, NumCalcFact,   ID_Import)  
    select            T.ID, IsNull(T.iAccountNum, 0), T.AccountNum, T.Num, T.Date, T.DateComplite,T.PosCount, T.Price, T.idUsers, C.Name,       B.ID, IsNull(B.idBarCode_Reject, 0), B.idPyramidCompleted, B.idTransport,   P.SumWithNDS / case when IsNull(P.nCount, 0) = 0 then 1 else P.nCount end, P.nCount,        C.ID, T.NumCalcFact, T.ID_Import  
    from BarCode B  
      inner join Project P on P.ID = B.idProject  
      inner join Task T    on T.ID = P.idTask  
      left  join Client  C on C.ID = T.idClient  
    where  
      (@StrictAN = 1 and P.CommentClient = @sMarking) or (@StrictAN = 0 and P.CommentClient like ('%' + @sMarking + '%'))  
  else  
    insert into #Temp(idTask,        iAccountNum,       AccountNum, InvoiceNum,  Date,   DateComplete,   nCount,   Price,   idUsers, ClientName, idBarCode,     idBarCode_Reject,    idPyramidCompleted,   idTransport,    SumWithNDSProject,                  
                                       nCountProject, idClient, NumCalcFact,   ID_Import)  
    select            T.ID, IsNull(T.iAccountNum, 0), T.AccountNum, T.Num, T.Date, T.DateComplite, T.PosCount, T.Price, T.idUsers, C.Name,       B.ID, IsNull(B.idBarCode_Reject, 0),B.idPyramidCompleted, B.idTransport,  P.SumWithNDS / case when IsNull(P.nCount, 0) = 0 then 1 else P.nCount end, P.nCount,        C.ID, T.NumCalcFact, T.ID_Import  
    from BarCode B  
      inner join Project P on P.ID = B.idProject  
      inner join Task T    on T.ID = P.idTask  
      inner join Client  C on C.ID = T.idClient  
    where  
      (IsNull(@ClientName, '') = '' or C.Name       like ('%' + @ClientName + '%')) and  
      (IsNull(@AccountNum, '') = '' or ((@StrictAN = 0 and T.AccountNum like ('%' + @AccountNum  + '%')) or (@StrictAN = 1 and T.AccountNum = @AccountNum)))  
  
  -- рекурсивная выборка:  
  ;with RejectTree(idBarCode, idBarCode_Reject, RejectLevel, idTask, iAccountNum, AccountNum, Date, DateComplete, nCount, SumWithNDSProject, nCountProject, idClient, NumCalcFact, ID_Import)  
  as  
  (  
    select                     -- Исходные заказы  
      idBarCode,  
      idBarCode_Reject,  
      0 as RejectLevel,        -- На 0 уровне  
      idTask,  
      iAccountNum,  
      AccountNum,  
      Date,  
      DateComplete,  
      nCount,  
      SumWithNDSProject,  
      nCountProject,  
      idClient,  
      NumCalcFact,  
      ID_Import  
    from  
      #Temp  
    where  
      idBarCode_Reject != 0    -- Это не переделка, Это исходный BarCode  
  
    union all  
  
    select                     -- Переделки:  
      #Temp.idBarCode,  
      #Temp.idBarCode_Reject,  
      RT.RejectLevel + 1,      -- На последующих уровнях согласно подчинённости (переделка может ссылаться на переделку)  
      #Temp.idTask,  
      #Temp.iAccountNum,  
      #Temp.AccountNum,  
      #Temp.Date,  
      #Temp.DateComplete,  
      #Temp.nCount,  
      #Temp.SumWithNDSProject,  
      #Temp.nCountProject,  
      #Temp.idClient,  
      #Temp.NumCalcFact,  
      #Temp.ID_Import  
    from  
      #Temp                                                              -- Из #Temp  
      inner join RejectTree RT on RT.idBarCode = #Temp.idBarCode_Reject  -- Выбираем переделки которые ссылаются на записи, которые уже выбрали в RejectTree  
  )  
  
  insert into #Temp_Reject (idBarCode, idBarCode_Reject, RejectLevel,      idTask, iAccountNum, AccountNum, Date, DateComplete, nCount, SumWithNDSProject, nCountProject, idClient, NumCalcFact, ID_Import)  
  select                    idBarCode, idBarCode_Reject, max(RejectLevel), idTask, iAccountNum, AccountNum, Date, DateComplete, nCount, SumWithNDSProject, nCountProject, idClient, NumCalcFact, ID_Import  
  from  
    RejectTree  
  group by  
    idBarCode, idBarCode_Reject, idTask, iAccountNum, AccountNum, Date, DateComplete, nCount, SumWithNDSProject, nCountProject, idClient, NumCalcFact, ID_Import  
  
  -- Заголовки заказов:  
  insert into #TaskTree (TableLevel, nOrder, Name,       idTask,                    iAccountNum,           AccountNum, InvoiceNum,              ClientName, idManufTask, idSawTaskMain,       Date,       DateComplete,       nCount, UserName,      Price,    
    idClient, nType,       NumCalcFact,       ID_Import)  
    select               1,          1,      'Нар.Зак.', #Temp.idTask, IsNull(#Temp.iAccountNum, 0), #Temp.AccountNum, #Temp.InvoiceNum,  #Temp.ClientName, 0,           0,             #Temp.Date, #Temp.DateComplete, #Temp.nCount, U.Name,   #Temp.Price, #Temp.idClient, 1,     #Temp.NumCalcFact, #Temp.ID_Import  
    from  
      #Temp  
      left  join Transport TR on TR.idTask = #Temp.idTask  
      left  join Ship SH      on SH.ID     = TR.idShip  
      left  join Users U      on U.ID      = #Temp.idUsers  
    where  
      (IsNull(@TTNNum, '') = '' or TR.Num like ('%' + @TTNNum + '%')) and  
      #Temp.idBarCode_Reject = 0  
    group by  
      #Temp.idTask,  
      #Temp.iAccountNum,  
      #Temp.AccountNum,  
      #Temp.InvoiceNum,  
      #Temp.ClientName,  
      #Temp.Date,  
      #Temp.DateComplete,  
      #Temp.nCount,  
      U.Name,  
      #Temp.Price,  
      #Temp.idClient,  
      #Temp.NumCalcFact,  
      #Temp.ID_Import  
  
  --select * from #Temp  
  --select * from #TaskTree  
  
  -- Посчитаем количество выданных в производство по разным заданиям в производство:  
  if IsNull(@ClientName, '') != '' or IsNull(@AccountNum, '') != '' or IsNull(@InvoiceNum, '') != '' or IsNull(@NumCalcFact, '') != ''
    insert into #TaskTree (TableLevel, nOrder, Name,          idTask,        iAccountNum,     AccountNum,    ClientName, idManufTask,      idSawTaskMain,    Date,   DateComplete, nCount,   Price,                                                            
   UserName, idClient, nType,   NumCalcFact,   ID_Import)  
    select                 2,          2,      'Зад.В Пр-во', T.ID, IsNull(T.iAccountNum, 0), MT.ManufName,  '',         IsNull(MT.ID, 0), 0,             MT.Date, T.DateComplite, count(*), sum((P.SumWithNDS / case P.nCount when 0 then 1 else P.nCount end)
), U.Name,   C.ID,     2,     T.NumCalcFact, T.ID_Import  
    from  
      #Temp  
      inner join ManufBarCode MB on MB.idBarCode = #Temp.idBarCode  
      inner join ManufProject MP on MP.ID = MB.idManufProject  
      inner join ManufTask MT    on MT.ID = MP.idManufTask  
      inner join BarCode B       on B.ID  = MB.idBarCode  
      inner join Task T          on T.ID  = MT.idTask  
      inner join Project P       on P.ID  = MP.idProject  
      inner join Client C        on C.ID  = T.idClient  
      left  join Users U         on U.ID  = MT.idUsers  
    where  
      (IsNull(@ClientName, '') = '' or C.Name       like('%' + @ClientName + '%')) and  
      (IsNull(@AccountNum, '') = '' or ((@StrictAN = 0 and T.AccountNum like ('%' + @AccountNum  + '%')) or (@StrictAN = 1 and T.AccountNum = @AccountNum))) and  
       IsNull(B.idBarCode_Reject, 0) = 0 and  
      (IsNull(@NumCalcFact, '') = '' or T.NumCalcFact like ('%' + @NumCalcFact + '%'))  
    group by  
      T.ID,  
      T.iAccountNum,  
      MT.ManufName,  
      IsNull(MT.ID, 0),  
      MT.Date,  
      T.DateComplite,  
      MT.nCountGP,  
      U.Name,  
      C.ID,  
      T.NumCalcFact,  
      T.ID_Import  
  else  
  begin  
    insert into #TaskTree (TableLevel, nOrder, Name,          idTask,        iAccountNum,        AccountNum, ClientName, idManufTask,      idSawTaskMain,    Date,   DateComplete, nCount,   Price,                                                            
   UserName, idClient, nType,   NumCalcFact,   ID_Import)  
    select                 2,          2,      'Зад.В Пр-во', T.ID, IsNull(T.iAccountNum, 0), MT.ManufName,  '',         IsNull(MT.ID, 0), 0,             MT.Date, T.DateComplite, count(*), sum((P.SumWithNDS / case P.nCount when 0 then 1 else P.nCount end)
), U.Name,   C.ID,     2,     T.NumCalcFact, T.ID_Import  
    from  
      #Temp  
      inner join ManufBarCode MB on MB.idBarCode = #Temp.idBarCode  
      inner join ManufProject MP on MP.ID = MB.idManufProject  
      inner join ManufTask MT    on MT.ID = MP.idManufTask  
      inner join BarCode B       on B.ID  = MB.idBarCode  
      inner join Task T          on T.ID  = MT.idTask  
      inner join Project P       on P.ID  = MP.idProject  
      inner join Client C        on C.ID  = T.idClient  
      inner join Transport TR    on TR.ID = B.idTransport  
      left  join Users U         on U.ID  = MT.idUsers  
    where  
      --TR.Num like('%' + @TTNNum + '%') and  
      IsNull(B.idBarCode_Reject, 0) = 0  
    group by  
      T.ID,  
      T.iAccountNum,  
      MT.ManufName,  
      IsNull(MT.ID, 0),  
      MT.Date,  
      T.DateComplite,  
      MT.nCountGP,  
      U.Name,  
      C.ID,  
      T.NumCalcFact,  
      T.ID_Import  
  end  
  
  -- Раскрои:  
  if IsNull(@ClientName, '') != '' or IsNull(@AccountNum, '') != '' or IsNull(@InvoiceNum, '') != '' or IsNull(@NumCalcFact, '') != ''
  begin  
    -- [OK]  
    -- Поиск по клиенту и Номеру задания.  
    -- Вопрос: а зачем? Ведь всё интересное мы имеем в  #Temp  
    -- Зачем ещё раз фильтровать, если уже нафильтровано в #Temp всё?  
  
    insert into #TaskTree   
    ( TableLevel,   
      nOrder,   
      Name,        
      idTask,         
      iAccountNum,                    
      AccountNum,   
      ClientName,   
      idManufTask,   
      idSawTaskMain,   
      Date,       
      DateComplete,      
      nCount,   
      UserName,       
      idClient,   
      nType,  
      StatusReady,  
      NumCalcFact,  
      ID_Import  
    )  
    select                   
      case when IsNull(MB.ID, 0) = 0 then 2 else 3 end,  
      2,        
      'Раскрой',   
      #Temp.idTask,   
      IsNull(#Temp.iAccountNum, 0),   
      STM.Name,     
      '',        
      IsNull(MP.idManufTask, 0),   
      STM.ID,          
      STM.Data,   
      NULL,              
      count(distinct GD.idBarCode)                      as nCount,     
      U.Name,   
      #Temp.idClient,   
      3,  
      case when @bStatusReady = 1 then dbo.f_Count_bFinished(#Temp.idTask, STM.ID) end as StatusReady,  
      #Temp.NumCalcFact,  
      #Temp.ID_Import  
    from  
      #Temp  
      inner join GlassDetails GD on GD.idBarCode = #Temp.idBarCode  
      inner join SawTaskMain STM on STM.ID       = GD.idSawTaskMain  
      left  join ManufBarCode MB on MB.idBarCode = GD.idBarCode  
      left  join ManufProject MP on MP.ID        = MB.idManufProject  
      left  join Users U         on U.ID         = STM.idUsers  
    where  
      IsNull(#Temp.idBarCode_Reject, 0) = 0  
    group by  
      case when IsNull(MB.ID, 0) = 0 then 2 else 3 end,  
      #Temp.idTask,   
      IsNull(#Temp.iAccountNum, 0),   
      STM.Name,   
      IsNull(MP.idManufTask, 0),   
      STM.ID,   
      STM.Data,   
      U.Name,   
      #Temp.idClient,  
      #Temp.NumCalcFact,  
      #Temp.ID_Import  
  end  
  else  
  if IsNull(@TTNNum, '') != ''   
  begin  
    -- [OK]  
    -- Случай для поиска по ТТН.    
    -- Почему-то был поиск по ТТН, даже если ТТН в условиях не задана  
    -- В итоге задание в раскрое, естественно, не отгружено - а раскрой на него НЕ ПОКАЗЫВАЛО!  
    -- Исправил, чтобы явно искаkо по ТТН, когда задан ТТН  
      
    insert into #TaskTree   
    ( TableLevel,   
      nOrder,   
      Name,        
      idTask,         
      iAccountNum,                    
      AccountNum,   
      ClientName,   
      idManufTask,   
      idSawTaskMain,   
      Date,       
      DateComplete,      
      nCount,   
      UserName,       
      idClient,   
      nType,  
      StatusReady,  
      NumCalcFact,  
      ID_Import  
    )  
    select                   
      case when IsNull(MB.ID, 0) = 0 then 2 else 3 end  as TableLevel,  
      2                                                 as nOrder,        
      'Раскрой'                                         as Name,   
      #Temp.idTask,   
      IsNull(#Temp.iAccountNum, 0)                      as iAccountNum,   
      STM.Name                                          as SawTaskName,     
      ''                                                as ClientName,        
      IsNull(MP.idManufTask, 0),   
      STM.ID                                            as idSawTaskMain,          
      STM.Data                                          as DateSaw,   
      NULL                                              as DateComplete,              
      count(distinct GD.idBarCode)                      as nCount,  
      U.Name                                            as UserName,   
      #Temp.idClient                                    as idClient,    
      3                                                 as nType,  
      case when @bStatusReady = 1 then dbo.f_Count_bFinished(#Temp.idTask, STM.ID) end as StatusReady,  
      #Temp.NumCalcFact,  
      #Temp.ID_Import  
    from  
      #Temp inner join BarCode B       on B.ID         = #Temp.idBarCode  
            inner join GlassDetails GD on GD.idBarCode = B.ID  
            inner join SawTaskMain STM on STM.ID       = GD.idSawTaskMain  
            inner join Transport TR    on TR.ID        = B.idTransport  
            left  join ManufBarCode MB on MB.idBarCode = GD.idBarCode  
            left  join ManufProject MP on MP.ID        = MB.idManufProject  
            left  join Users U         on U.ID         = STM.idUsers  
    where  
      TR.Num like('%' + @TTNNum + '%') and  
      IsNull(B.idBarCode_Reject, 0) = 0  
    group by  
      case when IsNull(MB.ID, 0) = 0 then 2 else 3 end,  
      #Temp.idTask,   
      IsNull(#Temp.iAccountNum, 0),   
      STM.Name,   
      IsNull(MP.idManufTask, 0),   
      STM.ID,   
      STM.Data,   
      U.Name,   
      #Temp.idClient,  
      #Temp.NumCalcFact,  
      #Temp.ID_Import  
  end  
  else  
  begin  
    -- [OK] Все остальные случаи   
    -- Всё, что надо нафильтровать - оно уже лежит в #Temp  
    -- И никаких доп. фильтров не надо же? Так?  
  
    insert into #TaskTree   
    ( TableLevel,   
      nOrder,   
      Name,        
      idTask,         
      iAccountNum,                    
      AccountNum,   
      ClientName,   
      idManufTask,   
      idSawTaskMain,   
      Date,       
      DateComplete,      
      nCount,   
      UserName,       
      idClient,   
      nType,  
      StatusReady,  
      NumCalcFact,  
      ID_Import  
    )  
    select                   
      case when IsNull(MB.ID, 0) = 0 then 2 else 3 end  as TableLevel,  
      2                                                 as nOrder,        
      'Раскрой'                                         as Name,   
      #Temp.idTask,   
      IsNull(#Temp.iAccountNum, 0)                      as iAccountNum,   
      STM.Name                                          as SawTaskName,     
      ''                                                as ClientName,        
      IsNull(MP.idManufTask, 0),   
      STM.ID                                            as idSawTaskMain,          
      STM.Data                                          as DateSaw,   
      NULL                                              as DateComplete,              
      count(distinct GD.idBarCode)                      as nCount,  
      U.Name                                            as UserName,   
      #Temp.idClient                                    as idClient,    
      3                                                 as nType,  
      case when @bStatusReady = 1 then dbo.f_Count_bFinished(#Temp.idTask, STM.ID) end as StatusReady,  
      #Temp.NumCalcFact,  
      #Temp.ID_Import  
    from  
      #Temp inner join BarCode B       on B.ID         = #Temp.idBarCode  
            inner join GlassDetails GD on GD.idBarCode = B.ID  
            inner join SawTaskMain STM on STM.ID       = GD.idSawTaskMain  
            left  join Transport TR    on TR.ID        = B.idTransport  
            left  join ManufBarCode MB on MB.idBarCode = GD.idBarCode  
            left  join ManufProject MP on MP.ID        = MB.idManufProject  
            left  join Users U         on U.ID         = STM.idUsers  
    where  
      --TR.Num like('%' + @TTNNum + '%') and  
      IsNull(B.idBarCode_Reject, 0) = 0  
    group by  
      case when IsNull(MB.ID, 0) = 0 then 2 else 3 end,  
      #Temp.idTask,   
      IsNull(#Temp.iAccountNum, 0),   
      STM.Name,   
      IsNull(MP.idManufTask, 0),   
      STM.ID,   
      STM.Data,   
      U.Name,   
      #Temp.idClient,  
      #Temp.NumCalcFact,  
      #Temp.ID_Import  
  end  
  
  -- Брак:  
  if IsNull(@ClientName, '') != '' or IsNull(@AccountNum, '') != '' or IsNull(@InvoiceNum, '') != '' or IsNull(@TTNNum, '') != '' or IsNull(@NumCalcFact, '') != ''
    insert into #TaskTree (TableLevel, nOrder, Name,                 idTask,        iAccountNum,     AccountNum, ClientName, idManufTask, idSawTaskMain, Date, DateComplete, nCount, idClient, nType, NumCalcFact, ID_Import)  
    select                 2 + RejectLevel, 3, 'Пер.Брака Нар.Зак.', idTask, IsNull(iAccountNum, 0), AccountNum, '',         0,           0,             Date, DateComplete, nCount, idClient, 1,     NumCalcFact, ID_Import  
    from  
      #Temp_Reject  
    group by  
      idTask, iAccountNum, RejectLevel, AccountNum, Date, DateComplete, nCount, idClient, NumCalcFact, ID_Import  
  
  -- Брак Задание в производство:  
  if IsNull(@ClientName, '') != '' or IsNull(@AccountNum, '') != '' or IsNull(@InvoiceNum, '') != '' or IsNull(@TTNNum, '') != '' or IsNull(@NumCalcFact, '') != ''
    insert into #TaskTree (TableLevel,                    nOrder, Name,                    idTask,              iAccountNum,                         AccountNum,   ClientName, idManufTask,      idSawTaskMain, Date,    DateComplete,     nCount,   UserName, 
           idClient, nType,              NumCalcFact,              ID_Import)  
    select                 3 + #Temp_Reject.RejectLevel , 3,      'Пер.Брака Зад.В Пр-во', #Temp_Reject.idTask, IsNull(#Temp_Reject.iAccountNum, 0), MT.ManufName, '',         IsNull(MT.ID, 0), 0,             MT.Date, DateComplete,  MT.nCountGP, U.Name, #Temp_Reject.idClient, 2,     #Temp_Reject.NumCalcFact, #Temp_Reject.ID_Import  
    from  
      #Temp_Reject  
      inner join ManufTask MT on MT.idTask = #Temp_Reject.idTask  
      left  join Users U      on U.ID      = MT.idUsers  
    group by  
      #Temp_Reject.idTask, #Temp_Reject.iAccountNum, #Temp_Reject.RejectLevel, MT.ManufName, IsNull(MT.ID, 0), MT.Date, DateComplete, MT.nCountGP, U.Name, #Temp_Reject.idClient, #Temp_Reject.NumCalcFact, #Temp_Reject.ID_Import  
  
  -- Брак Задание в производство раскрой:  
  if IsNull(@ClientName, '') != '' or IsNull(@AccountNum, '') != '' or IsNull(@InvoiceNum, '') != '' or IsNull(@TTNNum, '') != '' or IsNull(@NumCalcFact, '') != ''
    insert into #TaskTree (TableLevel,                                                                  nOrder, Name,                           idTask,              iAccountNum,                         AccountNum, ClientName, idManufTask,      idSawTaskMain, Date,     nCount, UserName,            idClient, nType,              NumCalcFact,              ID_Import)  
    select                 case when IsNull(MT.ID, 0) = 0 then 3 else 4 end + #Temp_Reject.RejectLevel, 3,      'Пер.Брака Зад.В Пр-во Раскр.', #Temp_Reject.idTask, IsNull(#Temp_Reject.iAccountNum, 0), STM.Name,   '',         IsNull(MT.ID, 0), STM.ID,    
    STM.Data, NULL,   U.Name, #Temp_Reject.idClient, 3,     #Temp_Reject.NumCalcFact, #Temp_Reject.ID_Import  
    from  
      #Temp_Reject  
      inner join GlassDetails GD on GD.idBarCode = #Temp_Reject.idBarCode  
      inner join SawTaskMain STM on STM.ID       = GD.idSawTaskMain  
      left  join ManufBarCode MB on MB.idBarCode = GD.idBarCode  
      left  join ManufProject MP on MP.ID        = MB.idManufProject  
      left  join ManufTask MT    on MT.ID        = MP.idManufTask  
      left  join Users U         on U.ID         = MT.idUsers  
    group by  
      #Temp_Reject.idTask, #Temp_Reject.iAccountNum, #Temp_Reject.RejectLevel,STM.ID, STM.Name, STM.Data, IsNull(MT.ID, 0), U.Name, #Temp_Reject.idClient, #Temp_Reject.NumCalcFact, #Temp_Reject.ID_Import  
  
  -- Отгрузка переделки:  
  insert into #TaskTree (TableLevel,                   nOrder, Name,                              idTask,                     iAccountNum,     AccountNum, ClientName, idManufTask, idSawTaskMain, idShip,    Date, nCount,   UserName, Price,                 
              idClient,              nType,              NumCalcFact,              ID_Import)  
  select                 3 + #Temp_Reject.RejectLevel, 4,      'Пер.Брака Тов.Нак.', #Temp_Reject.idTask, IsNull(#Temp_Reject.iAccountNum, 0), TR.Num,     '',         0,           0,             SH.ID,  SH.Date, count(1), U.Name,   sum(#Temp_Reject.SumWithNDSProject), #Temp_Reject.idClient, 4,     #Temp_Reject.NumCalcFact, #Temp_Reject.ID_Import  
  from  
    #Temp_Reject  
    inner join BarCode B    on B.ID  = #Temp_Reject.idBarCode  
    inner join Transport TR on TR.ID = B.idTransport  
    inner join Ship SH      on SH.ID = TR.idShip  
    inner join Project P    on P.ID  = B.idProject  
    inner join Product PD   on PD.ID = P.idProd  
    left  join Users U      on U.ID  = TR.idUsers  
  where  
    (IsNull(@TTNNum, '') = '' or TR.Num like ('%' + @TTNNum + '%')) and PD.Type in(1, 2, 4) -- Стеклопакеты, материалы, готовая продукция  
  group by  
    #Temp_Reject.idTask, #Temp_Reject.iAccountNum, #Temp_Reject.RejectLevel, TR.Num, SH.ID, SH.Date, TR.nCountGP, U.Name, TR.ID, #Temp_Reject.idClient, #Temp_Reject.NumCalcFact, #Temp_Reject.ID_Import  
  
  insert into #Temp_CalcPrice   
  select     
    P.ID,   
    isNull(TR.idShip, 2147483647),  
   case T.CalcType when 3  
      then Round(Round(SUM(P.Area)*P.PriceNoNDS,2)*1.18,2)  
      else sum( P.SumWithNDS / case IsNull(P.nCount, 0) when 0 then 1 else P.nCount end )  
    end as SumPrice_Ship,  
    P.SumWithNDS  
  from #Temp  
    inner join BarCode B    on B.ID  = #Temp.idBarCode  
    inner join Project P    on P.ID  = B.idProject  
    inner join Product PD   on PD.ID = P.idProd  
    inner join Task T       on T.ID  = P.idTask  
    inner join Client C     on C.ID  = T.idClient  
          
    left  join Transport TR on TR.ID = B.idTransport  
    left  join Ship SH      on SH.ID = TR.idShip  
  
    left  join Users U      on U.ID  = TR.idUsers  
  where  
    (IsNull(@ClientName, '') = '' or C.Name       like ('%' + @ClientName + '%')) and  
    (IsNull(@AccountNum, '') = '' or ((@StrictAN = 0 and T.AccountNum like ('%' + @AccountNum  + '%')) or (@StrictAN = 1 and T.AccountNum = @AccountNum))) and  
    (IsNull(@TTNNum,     '') = '' or TR.Num       like ('%' + @TTNNum     + '%')) and  
    IsNull(B.idBarCode_Reject, 0) = 0 and PD.Type in(1, 2, 4) -- Стеклопакеты, материалы, готовая продукция  
  group by  
    P.ID,   
    isNull(TR.idShip, 2147483647),   
    T.CalcType,   
    TR.Num,   
    P.PriceNoNDS,   
    P.SumWithNDS    
      
  --select * from #Temp_CalcPrice    
  
  update #Temp_CalcPrice set   
    #Temp_CalcPrice.SumPrice_Ship = #Temp_CalcPrice.SumPrice_Ship + (Remain.SumPrice_Pos - Remain.SumPrice)    
  from   
    #Temp_CalcPrice inner join  
    (        
      select   
        idProject,  
        sum(SumPrice_Ship) as SumPrice,  
        SumPrice_Pos,  
        max(idShip)        as idShip_Max  
      from     
        #Temp_CalcPrice  
      group by  
        idProject,     
        SumPrice_Pos   
    ) Remain on #Temp_CalcPrice.idProject = Remain.idProject  and   
                #Temp_CalcPrice.idShip    = Remain.idShip_Max       
  
  --select * from #Temp_CalcPrice   
      
  --  Отсканировано в свободной зоне   
  
  -- не отсканироовано   
  insert into #TaskTree (TableLevel, nOrder, Name,                     idTask,              iAccountNum,           AccountNum,       InvoiceNum,        ClientName, idManufTask, idSawTaskMain,  Date, DateComplete, nCount,                           UserName
,  Price,      idClient, nType,       NumCalcFact,       ID_Import)  
    select               2,          4,      'В свободной зоне', #Temp.idTask, IsNull(#Temp.iAccountNum, 0), #Temp.AccountNum, #Temp.InvoiceNum,  #Temp.ClientName, 0,           0,              NULL, NULL,         count(distinct #Temp.idBarCode),  U.Name, 
   null, #Temp.idClient, 5,     #Temp.NumCalcFact, #Temp.ID_Import  
    from  
      #Temp  
      inner join BarCode B    on B.ID  = #Temp.idBarCode  
      inner join Project P    on P.ID  = B.idProject  
      inner join Product PD   on PD.ID = P.idProd  
      left  join Transport TR on TR.idTask = #Temp.idTask  
      left  join Ship SH      on SH.ID     = TR.idShip  
      left  join Users U      on U.ID      = #Temp.idUsers  
    where  
      isnull(#Temp.idPyramidCompleted, 0 ) != 0 and   
      isnull(#Temp.idTransport, 0 )         = 0 and   
  
      (IsNull(@TTNNum, '') = '' or TR.Num like ('%' + @TTNNum + '%')) and  
        
      IsNull(#Temp.idBarCode_Reject, 0) = 0 and PD.Type in(1, 2, 4) -- Стеклопакеты, материалы, готовая продукция  
    group by  
      #Temp.idTask,  
      #Temp.iAccountNum,  
      #Temp.AccountNum,  
      #Temp.InvoiceNum,  
      #Temp.ClientName,  
      #Temp.Date,  
      #Temp.DateComplete,  
      #Temp.nCount,  
      U.Name,  
      #Temp.Price,  
      #Temp.idClient,   
      #Temp.NumCalcFact,  
      #Temp.ID_Import  
  
    insert into #TaskTree (TableLevel, nOrder, Name,              idTask,       iAccountNum,          AccountNum, InvoiceNum, ClientName,       idManufTask, idSawTaskMain,  Date,           DateComplete, nCount,                          UserName, Price,   
    idClient, nType,       NumCalcFact,       ID_Import)  
    select                 3,          4,     'Пирамида', #Temp.idTask, IsNull(#Temp.iAccountNum, 0), PO.BarCode, NULL,       #Temp.ClientName, 0,           0,              pC.TimePyramid, NULL,         count(distinct #Temp.idBarCode), U.Name,   null,  #Temp.idClient, 5,     #Temp.NumCalcFact, #Temp.ID_Import  
    from  
      #Temp  
      inner join BarCode B           on B.ID  = #Temp.idBarCode  
      inner join PyramidCompleted PC on PC.ID = #Temp.idPyramidCompleted  
      inner join PyramidOut       PO on PO.ID = PC.idPyramidOut  
      inner join Project P    on P.ID  = B.idProject  
      inner join Product PD   on PD.ID = P.idProd  
      left  join Transport TR on TR.idTask = #Temp.idTask  
      left  join Ship SH      on SH.ID     = TR.idShip  
      left  join Users U      on U.ID      = #Temp.idUsers  
    where  
      isnull(#Temp.idPyramidCompleted, 0 ) != 0 and   
      isnull(#Temp.idTransport, 0 )         = 0 and   
  
      (IsNull(@TTNNum, '') = '' or TR.Num like ('%' + @TTNNum + '%')) and  
        
      IsNull(#Temp.idBarCode_Reject, 0) = 0 and PD.Type in(1, 2, 4) -- Стеклопакеты, материалы, готовая продукция  
    group by  
      #Temp.idTask,  
      #Temp.iAccountNum,  
      #Temp.AccountNum,  
      #Temp.InvoiceNum,  
      #Temp.ClientName,  
      #Temp.Date,  
      #Temp.DateComplete,  
      #Temp.nCount,  
      U.Name,  
      #Temp.Price,  
      #Temp.idClient,   
      PO.BarCode,  
      pC.TimePyramid,   
      #Temp.NumCalcFact,  
      #Temp.ID_Import  
  
  -- Отгрузки:  
  insert into #TaskTree (TableLevel, nOrder, Name,             idTask,        iAccountNum,     AccountNum, ClientName, idManufTask, idSawTaskMain, idShip,   Date, nCount,   UserName, Price,       idClient, nType,   NumCalcFact,   ID_Import)  
  select                 2,          5,      'Тов. накладная', T.ID, IsNull(T.iAccountNum, 0), TR.Num,     C.Name,     0,           0,             SH.ID, SH.Date, count(1), U.Name,   GT.PriceSum, C.ID,     4,     T.NumCalcFact, T.ID_Import  
  from #Temp  
    inner join BarCode B    on B.ID  = #Temp.idBarCode  
    inner join Transport TR on TR.ID = B.idTransport  
    inner join Ship SH      on SH.ID = TR.idShip  
    inner join Project P    on P.ID  = B.idProject  
    inner join Product PD   on PD.ID = P.idProd  
    inner join Task T       on T.ID  = P.idTask  
    inner join Client C     on C.ID  = T.idClient  
   inner join (select idShip, sum(SumPrice_Ship) as PriceSum from #Temp_CalcPrice group by idShip) GT on GT.idShip = SH.ID  
    left  join Users U      on U.ID  = TR.idUsers  
  where  
    (IsNull(@ClientName, '') = '' or C.Name       like ('%' + @ClientName + '%')) and  
    (IsNull(@AccountNum, '') = '' or ((@StrictAN = 0 and T.AccountNum like ('%' + @AccountNum  + '%')) or (@StrictAN = 1 and T.AccountNum = @AccountNum))) and  
    (IsNull(@TTNNum,     '') = '' or TR.Num       like ('%' + @TTNNum     + '%')) and  
    IsNull(B.idBarCode_Reject, 0) = 0 and PD.Type in(1, 2, 4) -- Стеклопакеты, материалы, готовая продукция  
  group by  
    T.ID, T.iAccountNum, TR.Num, C.Name, SH.ID, SH.Date, TR.nCountGP, U.Name, TR.ID, C.ID, T.CalcType, GT.PriceSum, T.NumCalcFact, T.ID_Import  
  
  if not exists(select top 1 idTask from #TaskTree where TableLevel = 1)  
    update #TaskTree set TableLevel = TableLevel - 1  
  
  select * from #TaskTree order by idTask, nOrder, idManufTask, idSawTaskMain, TableLevel, Date, idClient  
  
/*  
  select #Temp.*, PC.QRBarCode  ,      PO.BarCode         as PyramidBarCode  
  from #Temp  
       left join PyramidCompleted PC  on PC.ID       = #Temp.idPyramidCompleted  
       left join PyramidOut PO        on PO.ID       = PC.idPyramidOut  
*/  
    
  drop table #TaskTree  
  drop table #Temp  
  drop table #Temp_Reject  
  
  set nocount on  
end  

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_GetTaskTreeLogistic.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_Invoice_IZO_Ship_Only.sql'
go

-- ============================================================
-- File: SP\sp_Invoice_IZO_Ship_Only.sql
-- ============================================================
if OBJECT_ID('sp_Invoice_IZO_Ship_Only', 'P') is not null
  drop procedure sp_Invoice_IZO_Ship_Only
go

-- Для распечатки счетов-фактур, накладных и т.п. только на отгружаемую часть.  
-- STIS 2015-09-04 добавлены из таблицы транспорт num,DeliveryNum номера Расходной накладной и счёта фактуры  
-- @bUnionRejectWithFather если 1  - то В случае отгрузки с переделкой выписывать счёт из отгрузки на первоначальный заказ, но включать в него переделку из отгрузки.  
  
create procedure sp_Invoice_IZO_Ship_Only @idShip int, @idTask int, @bOtherProduction int = 0, @bUnionRejectWithFather int = 0  
as  
begin  
  set nocount on  
  
  if OBJECT_ID('tempdb..#Temp') IS NOT NULL DROP Table #Temp  
    
  /* временная таблица будет создавться во время выполнения запроса  
     это нужно чтобы избежать проблем с размером текстовых полей  
  create table #Temp  
  (  
    forCount int,  
    idTask int,  
    idProject int,  
    idTaskType int,  
    TaskTypeName varchar(32),  
    TaskNum varchar(150) collate Cyrillic_General_CI_AS,  
    AccountNum varchar(150) collate Cyrillic_General_CI_AS,  
    TaskDate datetime,  
    ClientNum varchar(100) collate Cyrillic_General_CI_AS,  
    NumCalcFact varchar(150) collate Cyrillic_General_CI_AS,  
    NumCalcFact_Dealer varchar(150) collate Cyrillic_General_CI_AS,  
    DateComplete datetime,  
    Komission varchar(250) collate Cyrillic_General_CI_AS,  
    DatePayDoc datetime,  
    ClientName varchar(255) collate Cyrillic_General_CI_AS,  
    ClientNameFull varchar(255) collate Cyrillic_General_CI_AS,  
    ClientAdress varchar(255) collate Cyrillic_General_CI_AS,  
    AdressSubDiv varchar(255) collate Cyrillic_General_CI_AS,  
    ClientTel varchar(150) collate Cyrillic_General_CI_AS,  
    ClientOKPO varchar(100) collate Cyrillic_General_CI_AS,  
    ClientUNN varchar(20) collate Cyrillic_General_CI_AS,  
    ClientKPP varchar(50) collate Cyrillic_General_CI_AS,  
    ClientKS varchar(32) collate Cyrillic_General_CI_AS,  
    ClientBIC varchar(32) collate Cyrillic_General_CI_AS,  
    ClientOKOHX varchar(100) collate Cyrillic_General_CI_AS,  
    ClientRS varchar(32) collate Cyrillic_General_CI_AS,  
    ClientBank varchar(255) collate Cyrillic_General_CI_AS,  
    guidClient uniqueidentifier,  
    SellerName varchar(255) collate Cyrillic_General_CI_AS,  
    SellerNameFull varchar(255) collate Cyrillic_General_CI_AS,  
    SellerAlternativeName varchar(255) collate Cyrillic_General_CI_AS,  
    SellerUNN varchar(20) collate Cyrillic_General_CI_AS,  
    SellerAdress varchar(255) collate Cyrillic_General_CI_AS,  
    SellerRS varchar(32) collate Cyrillic_General_CI_AS,  
    SellerBank varchar(255) collate Cyrillic_General_CI_AS,  
    SellerTel varchar(150) collate Cyrillic_General_CI_AS,  
    SellerFax varchar(150) collate Cyrillic_General_CI_AS,  
    SellerEMail varchar(50) collate Cyrillic_General_CI_AS,  
    SellerSite varchar(50) collate Cyrillic_General_CI_AS,  
    SellerOKOHX varchar(100) collate Cyrillic_General_CI_AS,  
    SellerOKPO varchar(100) collate Cyrillic_General_CI_AS,  
    SellerOGRN varchar(64) collate Cyrillic_General_CI_AS,  
    SellerKS varchar(32) collate Cyrillic_General_CI_AS,  
    SellerBIC varchar(32) collate Cyrillic_General_CI_AS,  
    SellerKPP varchar(50) collate Cyrillic_General_CI_AS,  
    SellerAccountantName varchar(64) collate Cyrillic_General_CI_AS,  
    SellerChiefName varchar(64) collate Cyrillic_General_CI_AS,  
    SellerCertificateNDS varchar(255) collate Cyrillic_General_CI_AS,  
    ShipperName varchar(255) collate Cyrillic_General_CI_AS,  
    ShipperChiefName varchar(255) collate Cyrillic_General_CI_AS,  
    -- Тех.компания  
    TechCompanyName            varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyNameFull        varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyAlternativeName varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyUNN             varchar(20)  collate Cyrillic_General_CI_AS,  
    TechCompanyCity            varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyAdress          varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyAdressSubDiv    varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyRS              varchar(32)  collate Cyrillic_General_CI_AS,  
    TechCompanyBank            varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyTel             varchar(150) collate Cyrillic_General_CI_AS,  
    TechCompanyFax             varchar(150) collate Cyrillic_General_CI_AS,  
    TechCompanyEMail           varchar(50)  collate Cyrillic_General_CI_AS,  
    TechCompanySite            varchar(50)  collate Cyrillic_General_CI_AS,  
    TechCompanyOKOHX           varchar(100) collate Cyrillic_General_CI_AS,  
    TechCompanyOKPO            varchar(100) collate Cyrillic_General_CI_AS,  
    TechCompanyOGRN            varchar(64)  collate Cyrillic_General_CI_AS,  
    TechCompanyKS              varchar(32)  collate Cyrillic_General_CI_AS,  
    TechCompanyBIC             varchar(32)  collate Cyrillic_General_CI_AS,  
    TechCompanyKPP             varchar(50)  collate Cyrillic_General_CI_AS,  
  
    ShiperName varchar(128) collate Cyrillic_General_CI_AS,  
    SubDivisionAddress varchar(255) collate Cyrillic_General_CI_AS,  
    ConsigneeNameFull varchar(255) collate Cyrillic_General_CI_AS,  
    ConsigneeAdress   varchar(255) collate Cyrillic_General_CI_AS,  
    ConsigneeUNN      varchar(20)  collate Cyrillic_General_CI_AS,  
    PriceS         decimal(13, 2),  
    PriceM2WithNDS decimal(13, 2),  
    PriceOfUnit    decimal(13, 2),                         -- Цена без НДС  
    PriceWithNDS   decimal(13, 2),                         -- Сумма по позиции с НДС  
    NDS            decimal(13, 2),  
    SumNoNDS       decimal(13, 2),                         -- Сумма без НДС  
    PriceNDS       decimal(13, 2),  
    bShpros bit,  
    Mass float,  
    MassSum float,  
    Num     int,  
    Unit varchar(5) collate Cyrillic_General_CI_AS,  
    Tax_rate varchar(2) collate Cyrillic_General_CI_AS,  
    nCount         int,  
    nCountPos      int,  
    nCountArea     float,                                     -- Количество / площадь по накладной в зависимости от вида измерения позиции накладной  
    nCountAreaOriginal  float,  
    GPName         varchar(255) collate Cyrillic_General_CI_AS,  
    GPNameMark     varchar(255) collate Cyrillic_General_CI_AS,  
    GPNameEng      varchar(255) collate Cyrillic_General_CI_AS,  
    GPName_FromFieldProject varchar(255) collate Cyrillic_General_CI_AS,  
    GPName_Common           varchar(255) collate Cyrillic_General_CI_AS,  
    Width  varchar(8) collate Cyrillic_General_CI_AS,  
    Height varchar(8) collate Cyrillic_General_CI_AS,  
    Area float,  
    IsPriceByCount bit,  
    CamCountStr varchar(3) collate Cyrillic_General_CI_AS,  
    Name varchar(32) collate Cyrillic_General_CI_AS,  
    Pricekvm decimal(13, 2),  
    Thickness varchar(3) collate Cyrillic_General_CI_AS,  
    Commentary varchar(255) collate Cyrillic_General_CI_AS,  
    ProductName varchar(50) collate Cyrillic_General_CI_AS,  
    DepotName varchar(100) collate Cyrillic_General_CI_AS,  
    DepotSubDivisionTel varchar(150) collate Cyrillic_General_CI_AS,  
    ManagerName varchar(50) collate Cyrillic_General_CI_AS,  
    SubDivisionManagerName varchar(50) collate Cyrillic_General_CI_AS,  
    AddTo_NumInvoice       varchar(16) collate Cyrillic_General_CI_AS,  
    OrderToSign            varchar(128) collate Cyrillic_General_CI_AS,  
    CurSaldo float,  
    sign_CurSaldo float,  
    Code    varchar(11)  collate Cyrillic_General_CI_AS,   -- STIS 2015-09-11 c 9 на 11  
    Manager varchar(128) collate Cyrillic_General_CI_AS,  
    Tel     varchar(64)  collate Cyrillic_General_CI_AS,  
    CamCount tinyint,  
    TypeOper int,  
    idShip int,  
    HeaderTN varchar(512) collate Cyrillic_General_CI_AS,  
    Signature_ShiperPost varchar(64) collate Cyrillic_General_CI_AS,  
    ProductType int,  
    ProductType_Project int,  
    guidProduct_Project uniqueidentifier,  
    ContractName varchar(128) collate Cyrillic_General_CI_AS,  
    ContractNum  varchar(32)  collate Cyrillic_General_CI_AS,  
    ContractDate datetime,  
    CommentClient varchar(128) collate Cyrillic_General_CI_AS,  
    NumInvoice    varchar(50)  collate Cyrillic_General_CI_AS,  
    TransportDate datetime,  
    idTransport   int,  
    guidTransport uniqueidentifier,  
    RasInfoText varchar(128) collate Cyrillic_General_CI_AS,  
    RasLength float,  
    Unit_Code_OKEI varchar(50) collate Cyrillic_General_CI_AS,  
    PriceNoNDS decimal(13, 2),  
    TaskCommentary varchar(255) collate Cyrillic_General_CI_AS,  
    FormTypeName varchar(255) collate Cyrillic_General_CI_AS,  
    idFormType   int,  
    NamePlot varchar(255) collate Cyrillic_General_CI_AS,  
    NameTemplate varchar(255) collate Cyrillic_General_CI_AS,  
    SellerShiperName varchar(255) collate Cyrillic_General_CI_AS,  
    SellerShiperPost     varchar(255) collate Cyrillic_General_CI_AS,  
    DriverFromShip       varchar(255) collate Cyrillic_General_CI_AS,  
    BarCodeClient        varchar(64)  collate Cyrillic_General_CI_AS,  
  
    CarDriver            varchar(255) collate Cyrillic_General_CI_AS,  
    CarName              varchar(255) collate Cyrillic_General_CI_AS,  
    CarGosNumber         varchar(255) collate Cyrillic_General_CI_AS,  
    CarLicense           varchar(255) collate Cyrillic_General_CI_AS,  
      
    LogistFromShip           varchar(128) collate Cyrillic_General_CI_AS,  
    ClientDriverName         varchar(64)  collate Cyrillic_General_CI_AS,  
    ClientTransportGosNumber varchar(32)  collate Cyrillic_General_CI_AS  
  )  
*/  
  -- Загрузим все СП, которые лежат в отгрузке.  
  --insert into #Temp  
  select  
    1 as forCount,  
  
--    T.ID as idTask,  
  case when @bUnionRejectWithFather = 0  
      then T.ID   
      else isnull(P_F.idTask, T.ID)  
    end as idTask,  
  
    P.ID as idProject,  
    IsNull(T.idTaskType, 1) as idTaskType,  
    IsNull(TT.Name, '')     as TaskTypeName,  
    T.Num as TaskNum,  
    T.AccountNum,  
    T.Date as TaskDate,  
    IsNull(T.ClientNum, '') as ClientNum,  
    case when Len(IsNull(TR.Num, '')) > 0  
         then IsNull(TR.Num, '')  
         else IsNull(T.NumCalcFact, '')  
         end as NumCalcFact,  
    case when Len(IsNull(TR.Num_Dealer, '')) > 0  
         then IsNull(TR.Num_Dealer, '')  
         else IsNull(T.NumCalcFact_Dealer, '')  
         end as NumCalcFact_Dealer,  
    SH.Date as DateComplete,  
    IsNull(T.Komission, '') as Komission,  
    T.DatePayDoc,  
    IsNull(C.Name, '') as ClientName,  
    IsNull(C.NameFull, '') as ClientNameFull,  
    IsNull(C.Adress, '') as ClientAdress,  
    IsNull(C.AdressSubDiv, '') as AdressSubDiv,  
    IsNull(C.Tel, '') as ClientTel,  
    IsNull(C.OKPO, '') as ClientOKPO,  
    IsNull(C.UNN, '') as ClientUNN,  
    IsNull(C.KPP, '') as ClientKPP,  
    IsNull(CB_C.KS, '') as ClientKS,  
    IsNull(BK_C.BIC, '') as ClientBIC,  
    IsNull(C.OKOHX, '') as ClientOKOHX,  
    IsNull(CB_C.RS, '') as ClientRS,  
    IsNull(BK_C.Name, '') as ClientBank,  
    C.GUID                as guidClient,  
    IsNull(S.Name, '') as SellerName,  
    IsNull(S.NameFull, '') as SellerNameFull,  
    IsNull(S.AlternativeName, '') as SellerAlternativeName,  
    IsNull(S.UNN, '') as SellerUNN,  
    IsNull(S.Adress, '') as SellerAdress,  
    IsNull(CB_S.RS, '') as SellerRS,  
    IsNull(BK_S.Name, '') as SellerBank,  
    IsNull(S.Tel, '') as SellerTel,  
    IsNull(S.Fax, '') as SellerFax,  
    IsNull(S.eMail, '') as SellerEMail,  
    IsNull(S.Site, '')  as SellerSite,  
    IsNull(S.OKOHX, '') as SellerOKOHX,  
    IsNull(S.OKPO, '') as SellerOKPO,  
    IsNull(S.OGRN, '') as SellerOGRN,  
    IsNull(CB_S.KS, '') as SellerKS,  
    IsNull(BK_S.BIC, '') as SellerBIC,  
    IsNull(S.KPP, '') as SellerKPP,  
    case when IsNull(DSD.bSignatureFromUser, 0) = 1  
         then U.ManagerName  
         else S.AccountantName  
         end as SellerAccountantName,  
    case when IsNull(DSD.bSignatureFromUser, 0) = 1  
         then U.ManagerName  
         else S.ChiefName  
         end as SellerChiefName,  
    S.CertificateNDS as SellerCertificateNDS,  
    Shipper.Name               as ShipperName,  
    Shipper.ChiefName          as ShipperChiefName,  
    Shipper.Adress             as ShipperAdress,  
  
    -- Тех.компания  
    IsNull(TC.Name,            '')  as TechCompanyName,  
    IsNull(TC.NameFull,        '')  as TechCompanyNameFull,  
    IsNull(TC.AlternativeName, '')  as TechCompanyAlternativeName,  
    IsNull(TC.UNN,             '')  as TechCompanyUNN,  
    IsNull(TC.City,            '')  as TechCompanyCity,  
    IsNull(TC.Adress,          '')  as TechCompanyAdress,  
    IsNull(TC.AdressSubDiv,    '')  as TechCompanyAdressSubDiv,  
  ( select top 1 IsNull(RS, '') from ClientBank where bDef = 1 and TC.ID = idClient )   
                                    as TechCompanyRS,  
  ( select top 1 IsNull(Name, '')   
    from Bank   
      inner join ClientBank on Bank.ID = ClientBank.idBank  
    where bDef = 1 and TC.ID = idClient   
  )                                 as TechCompanyBank,  
    IsNull(TC.Tel,             '')  as TechCompanyTel,  
    IsNull(TC.Fax,             '')  as TechCompanyFax,  
    IsNull(TC.eMail,           '')  as TechCompanyEMail,  
    IsNull(TC.Site,            '')  as TechCompanySite,  
    IsNull(TC.OKOHX,           '')  as TechCompanyOKOHX,  
    IsNull(TC.OKPO,            '')  as TechCompanyOKPO,  
    IsNull(TC.OGRN,            '')  as TechCompanyOGRN,  
  ( select top 1 IsNull(KS, '') from ClientBank where bDef = 1 and TC.ID = idClient )   
                                    as TechCompanyKS,  
  ( select top 1 IsNull(BIC, '')   
    from Bank   
      inner join ClientBank on Bank.ID = ClientBank.idBank  
    where bDef = 1 and TC.ID = idClient   
  )                                 as TechCompanyBIC,  
    IsNull(TC.KPP,             '')  as TechCompanyKPP,  
  
    S.ShiperName,  
    IsNull(S.AdressSubDiv, '') as SubDivisionAddress,  
    IsNull(CSG.NameFull, CSG.Name) as ConsigneeNameFull,  
    --IsNull(CSG.Adress, C.Adress)   as ConsigneeAdress,  
    case  
      when isNull(T.AddressDelivery, '') != '' then T.AddressDelivery  
      when isNull(DA.Name, '')           != '' then DA.Name  
      when isNull(CSG.AdressSubDiv, '')  != '' then CSG.AdressSubDiv  
      when isNull(CSG.Adress, ''  )      != '' then CSG.Adress  
      else null  
    end as ConsigneeAdress,  
    IsNull(CSG.UNN, '')            as ConsigneeUNN,  
    cast(P.PriceS as decimal(13, 2)) as PriceS,                                        -- цена за шпросы  
  
    cast(  
  case when @bUnionRejectWithFather = 0  
   then   
      case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 0 and ISNULL(P.Area, 0) > 0 then P.PriceNDS/P.Area   else P.PriceNDS   end  
   else   
      case when IsNull(isnull(P_F.IsPriceByCount, P.IsPriceByCount), 0) = 1 and CPU.d_iNum = 0 and ISNULL(isnull(P_F.Area, P.Area), 0) > 0   
       then isnull(P_F.PriceNDS, P.PriceNDS)/isnull(P_F.Area, P.Area)   
       else isnull(P_F.PriceNDS, P.PriceNDS)     
     end  
    end as decimal(13, 2)) as PriceM2WithNDS,    
  
    cast(  
  case when @bUnionRejectWithFather = 0  
   then   
      case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 0 and ISNULL(P.Area, 0) > 0 then P.PriceNoNDS/P.Area else P.PriceNoNDS end   
   else   
      case when IsNull(isnull(P_F.IsPriceByCount, P.IsPriceByCount), 0) = 1 and CPU.d_iNum = 0 and ISNULL(isnull(P_F.Area, P.Area), 0) > 0   
        then  isnull(P_F.PriceNoNDS, P.PriceNoNDS)/isnull(P_F.Area, P.Area)  
         else isnull(P_F.PriceNoNDS, P.PriceNoNDS)  
    end   
  end as decimal(13, 2)) as PriceOfUnit,   -- В 11 графе выводим цену за М2 без НДС.  
  
    cast(  
  case when @bUnionRejectWithFather = 0  
   then   
      sum(P.SumWithNDS / case IsNull(P.nCount, 0) when 0 then 1 else P.nCount end)   
   else  
      sum(isnull(P_F.SumWithNDS, P.SumWithNDS) / case IsNull( isnull(P_F.nCount, P.nCount), 0) when 0 then 1 else isnull(P_F.nCount, P.nCount) end)   
  end as decimal(13, 2)) as PriceWithNDS,  
  
    cast(  
  case when @bUnionRejectWithFather = 0  
   then   
    sum(P.SumNDS /     case IsNull(P.nCount, 0) when 0 then 1 else P.nCount end)  
   else  
    sum(isnull(P_F.SumNDS, P.SumNDS) / case isnull(isnull(P_F.nCount, P.nCount) , 0) when 0 then 1 else isnull(P_F.nCount, P.nCount) end)  
  end as decimal(13, 2)) as NDS,  
  
    cast(  
  case when @bUnionRejectWithFather = 0  
   then    
    sum(P.SumNoNDS /   case IsNull(P.nCount, 0) when 0 then 1 else P.nCount end)   
   else  
    sum(isnull(P_F.SumNoNDS, P.SumNoNDS) / case IsNull(isnull(P_F.nCount, P.nCount), 0) when 0 then 1 else  isnull(P_F.nCount, P.nCount) end)   
  end as decimal(13, 2)) as SumNoNDS,  
  
    cast(  
  case when @bUnionRejectWithFather = 0  
   then   
        case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 0 and ISNULL(P.Area, 0) > 0 then P.PriceNDS/P.Area   else P.PriceNDS   end   
   else  
     case when IsNull(isnull(P_F.IsPriceByCount, P.IsPriceByCount), 0) = 1 and CPU.d_iNum = 0 and ISNULL(isnull(P_F.Area, P.Area), 0) > 0   
      then isnull(P_F.PriceNDS, P.PriceNDS) / isnull(P_F.Area, P.Area)  
      else isnull(P_F.PriceNDS, P.PriceNDS)     
     end   
  end  
  as decimal(13, 2)) as PriceNDS,  
  
  
    IsNull(P.bShpros, 0) as bShpros,  
    sum(P.Mass) as Mass,  
    sum(P.Mass)          as MassSum, -- Для совместимости с w_Transport.  
    P.Num,  
    case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 1  
         then 'шт'  
         else 'м2' -- TODO: Взять из БД  
    end as Unit,  
    NDS.NDS as Tax_rate,  
    count(*) as nCount,  
    count(*) as nCountPos, -- Для совместимости с w_Transport.  
    case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 1  
         then count(*)  
         else sum(P.Area)  
    end as nCountArea,  
    sum(P.Area) as nCountAreaOriginal,  
    case  
      when PD.Type != 1  
       then PD.Name + P.GPName  
      else dbo.f_GetSpecialProductName(IsNull(CF.d_iNum, 0), PD.Name,   
                                       dbo.f_SupressCoveringMark(P.GPName, CCover.d_iNum),  
                                       P.CamCount, P.Thickness, P.Width, P.Height,  
                                       IsNull(P.ComplexText, ''), IsNull(P.CommentClient, ''), P.ID, P.Num, 0)  
    end as GPName,  
    dbo.f_GetGPFormulaByMark(P.ID, 0, '+', '-') as GPNameMark,  
    left(dbo.f_RUS_To_Eng(P.GPName), 128)  as GPNameEng,  
    P.GPName                               as GPName_FromFieldProject,  
    dbo.f_GetSpecialProductName(IsNull(CF.d_iNum, 0), PD.Name,   
                                       dbo.f_SupressCoveringMark(P.GPName, CCover.d_iNum),  
                                       P.CamCount, P.Thickness, P.Width, P.Height,  
                                       IsNull(P.ComplexText, ''), IsNull(P.CommentClient, ''), P.ID, P.Num, 0) as GPName_Common,  
    cast(P.Width  as varchar(8)) as Width,  
    cast(P.Height as varchar(8)) as Height,  
    P.Area as Area,  
    IsNull(P.IsPriceByCount, 0) as IsPriceByCount,  
    case P.CamCount  
         when 1 then 'СПО'  
         when 2 then 'СПД'  
         else ''  
    end as CamCountStr,  
    case P.CamCount  
         when 1 then 'Стеклопакет однокамерный'  
         when 2 then 'Стеклопакет двухкамерный'  
         else 'Стекло в нарезку'  
    end                                        as Name,       -- Для совместимости с w_Invoice_4  
    P.PriceByM                                 as Pricekvm,   -- В отчете "Счет-договор" (Task_Agreement_Common_2.rpt) используется поле Pricekvm (цена за 1 кв. м.), которого нет. Добавляю.  
    cast(IsNull(P.Thickness, 0) as varchar(3)) as Thickness,  
    IsNull(P.Commentary, '') as Commentary,  
    PD.Name as ProductName,  
    IsNull(DSD.Name, '') as DepotName,  
    IsNull(DSD.Tel, '') as DepotSubDivisionTel,  
    IsNull(DSD.ManagerName,      '') as ManagerName,            -- Для обратной совместимости (напр. с v_InvoiceGroupByGPName)  
    IsNull(DSD.ManagerName, '') as SubDivisionManagerName,  
    IsNull(DSD.AddTo_NumInvoice, '') as AddTo_NumInvoice,  
    IsNull(USA.OrderToSign, USign.OrderToSign) as OrderToSign,  
    0 as CurSaldo,  
    0 as sign_CurSaldo,  
    case P.CamCount  
      when 0 then '00000000037'  -- STIS 2015-09-10   
      when 1 then '00000000038'  
      when 2 then '00000000039'  
      else        ''  
    end as Code,  
    IsNull(U.ManagerName, '') as Manager,  
    IsNull(U.Tel, '') as Tel,  
    P.CamCount,  
    case when P.CamCount > 0 then 0  -- СП  
    else   
      case when IsNull(P.Complex, 0) & 524288 = 524288 then 4 -- Триплекс собственного производства  
           when IsNull(P.Complex, 0) & 1024   = 1024   then 1 -- Триплекс  
           when IsNull(P.Complex, 0) & 8192   = 8192   then 2 -- Эмалит  
           when IsNull(P.Complex, 0) & 16     = 16     then 3 -- Закалка  
           else -1                                            -- Нарезка без обработки и услуги  
      end  
    end as TypeOper,  -- Для определения типа в паспорте качества(расширенный) в Остек    
    TR.idShip,  
    IsNull(DSD.HeaderTN, '') as HeaderTN,  
    IsNull(U.Post, '') as Signature_ShiperPost,  
    PD.Type              as ProductType,  
    IsNull(PDP.Type, 0)  as ProductType_Project,  
    PDP.GUID             as guidProduct_Project,  
    IsNull(CC.Name, '')         as ContractName,  
    IsNull(CC.ContractNum, '')  as ContractNum,  
    IsNull(CC.Date, '')         as ContractDate,  
    IsNull(P.CommentClient, '') as CommentClient,  
    TR.Num as NumInvoice,  
    TR.TransportDate,  
    TR.ID                        as idTransport,  
    TR.GUID                      as guidTransport,  
    dbo.f_GetGPRasInfo(P.ID, P.bShpros) as RasInfoText,  
    (select sum(LengReal) from RasShrink where idProject = P.ID) as RasLength,  
    case   
      when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 1 or P.Area = 0  
      then UCount.Code_OKEI  
      else UArea.Code_OKEI  
    end as Unit_Code_OKEI,  
    cast(P.PriceNoNDS as decimal(13, 2)) as PriceNoNDS,  
    IsNull(T.Commentary, '') as TaskCommentary,  
    IsNull(FT.Name, '') as FormTypeName,  
    FT.ID               as idFormType,  
    case when IsNull(P.bPlot, 0) = 0  
      then ''  
      else 'Черт'  
    end as NamePlot,  
    case when IsNull(P.bTemplate, 0) = 0  
      then ''  
      else 'Шабл'  
    end as NameTemplate,  
    case   
      when S.idPersonnel_Shipper is not null  
      then (select Name from Personnel where ID = S.idPersonnel_Shipper)  
      else IsNull(S.ShiperName, '')  
    end as SellerShiperName,  
  
    case   
      when S.idPersonnel_Shipper is not null  
      then (select top 1 PersonnelPost.Name   
            from PersonnelPost  
            inner join Personnel on Personnel.idPersonnelPost = PersonnelPost.ID  
           where Personnel.ID = S.idPersonnel_Shipper)  
      else 'Ответственный за погрузку'  
    end as SellerShiperPost,  
    IsNull(SD.Name, '') as DriverFromShip,  
    P.BarCodeClient,  
  
    TripTransport.Driver                    as CarDriver,  
    TripTransport.Name                      as CarName,  
    TripTransport.GosNumber                 as CarGosNumber,  
    TripTransport.License                   as CarLicense,  
    IsNull(SL.Name, '')                     as LogistFromShip,  
    IsNull(SH.ClientDriverName, '')         as ClientDriverName,  
    IsNull(SH.ClientTransportGosNumber, '') as ClientTransportGosNumber,  
    IsNull(PO.BarCode, '')                  as PyramidName  
  -- вставим во временную таблицу  
  into #Temp  
  from Transport TR                                             -- Заголовок части или целовго заказа в отгрузке  
    inner join Ship SH               on SH.ID    = TR.idShip     -- Заголовок отгрузки  
    inner join BarCode B             on B.idTransport = TR.ID  
    inner join Project P             on P.ID     = B.idProject  
    inner join Task T                on T.ID     = P.idTask  
    inner join Product PD            on PD.ID    = P.idProd  
    left  join Product PDP           on PDP.ID   = P.idProduct  
    left  join TaskType TT           on TT.ID    = T.idTaskType  
    left  join FormType FT           on FT.ID    = P.idFormType  
    left  join NDS on NDS.ID   = T.idNDS  
    left  join DeliveryAddress DA    on DA.ID    = T.idDeliveryAddress  
    left  join ClientContract CC     on CC.ID    = T.idClientContract  
    left  join Client C              on C.ID     = T.idClient  
    left  join Client S              on S.ID     = T.idSeller  
    left  join Client TC             on TC.nClientSubType = 1  
    left  join Client Shipper        on Shipper.ID = T.idShipper  
    left  join Client CSG            on CSG.ID   = T.idConsignee  
    left  join ClientBank CB_C       on CB_C.ID  = T.idClientBank_Client  
    left  join Bank BK_C             on BK_C.ID  = CB_C.idBank  
    left  join ClientBank CB_S       on CB_S.ID  = T.idClientBank_Seller  
    left  join Bank BK_S             on BK_S.ID  = CB_S.idBank  
    left  join DepotSubDivision DSD  on DSD.ID   = T.idDepotSubDivision  
    left  join Users U               on U.ID     = TR.idUsers  
    left  join Users USign           on lower(USign.Name) = lower(SYSTEM_USER)    -- Пользователь, который подписывает  
    left  join UsersSignAutority USA on USign.GUID = USA.guidUsers and  
                                        SH.Date   >= USA.DateBegin and  
                                        SH.Date   <= USA.DateEnd  
    left  join Config CF             on CF.Name  = 'FormatTypeOfGPName'  
    --left  join Config CF1           on CF1.Name = 'bCalcFactNumUniqueForShipedTask'  
    left  join Config CPU            on CPU.Name = 'bPriceUnitInCalcFact'  
    left  join Config CCover         on CCover.Name  = 'nGlassMarkCovering'   -- тип маркировки покрытия  
    left  join (select top 1 * from Unit where nTypeUnit = 1) UArea  on UArea.nTypeUnit  = 1  
    left  join (select top 1 * from Unit where nTypeUnit = 2) UCount on UCount.nTypeUnit = 2  
    left  join TripTransport         on TripTransport.ID = SH.idTripTransport  
    left  join Personnel SD          on SD.ID            = SH.idDriver  
    left  join Personnel SL          on SL.ID            = SH.idPersonnel  
  
  left join BarCode B_F on B_F.ID = B.idBarCode_Reject_Father  
    left join Project P_F on P_F.ID = B_F.idProject  
    left join PyramidCompleted PC on PC.ID = B.idPyramidCompleted  
    left join PyramidOut       PO on PO.ID = PC.idPyramidOut  
  
  where  
    TR.idShip = @idShip  
    and PD.Type = case when @bOtherProduction = 1 then PD.Type else 1       end  
    and T.ID    = case when @idTask           = 0 then T.ID    else @idTask end  
  group by  
--    T.ID,  
    case when @bUnionRejectWithFather = 0  
      then T.ID   
      else isnull(P_F.idTask, T.ID )  
    end,  
  
    Shipper.Adress,  
    IsNull(T.idTaskType, 1),  
    IsNull(TT.Name, ''),  
    T.Num,  
    T.AccountNum,  
    T.Date,  
    case when Len(IsNull(TR.Num, '')) > 0  
         then IsNull(TR.Num, '')  
         else IsNull(T.NumCalcFact, '')  
         end,  
    case when Len(IsNull(TR.Num_Dealer, '')) > 0  
         then IsNull(TR.Num_Dealer, '')  
         else IsNull(T.NumCalcFact_Dealer, '')  
         end,  
    IsNull(T.ClientNum, ''),  
    --T.DateComplite,  
    SH.Date,  
    IsNull(T.Komission, ''),  
    T.DatePayDoc,  
    IsNull(C.Name, ''),  
    IsNull(C.NameFull, ''),  
    IsNull(C.Adress, ''),  
    IsNull(C.AdressSubDiv, ''),  
    IsNull(C.Tel, ''),  
    IsNull(C.OKPO, ''),  
    IsNull(C.UNN, ''),  
    IsNull(C.KPP, ''),  
    IsNull(CB_C.KS, ''),  
    IsNull(BK_C.BIC, ''),  
    IsNull(C.OKOHX, ''),  
    T.AddressDelivery,  
    DA.Name,  
    CSG.AdressSubDiv,  
    CSG.Adress,  
    IsNull(CB_C.RS, ''),  
    IsNull(BK_C.Name, ''),  
    C.GUID,  
    IsNull(S.Name, ''),  
    IsNull(S.NameFull, ''),  
    IsNull(S.AlternativeName, ''),  
    IsNull(S.UNN, ''),  
    IsNull(S.Adress, ''),  
    IsNull(CB_S.RS, ''),  
    IsNull(BK_S.Name, ''),  
    IsNull(S.Tel, ''),  
    IsNull(S.Fax, ''),  
    IsNull(S.eMail, ''),  
    IsNull(S.Site, ''),  
    IsNull(S.OKOHX, ''),  
    IsNull(S.OKPO, ''),  
    IsNull(S.OGRN, ''),  
    IsNull(CB_S.KS, ''),  
    IsNull(BK_S.BIC, ''),  
    IsNull(S.KPP, ''),  
    S.CertificateNDS,  
    Shipper.Name,  
    Shipper.ChiefName,  
    TC.ID,  
    TC.Name,             
    TC.NameFull,         
    TC.AlternativeName,  
    TC.UNN,              
    TC.City,             
    TC.Adress,           
    TC.AdressSubDiv,     
    TC.Tel,              
    TC.Fax,              
    TC.eMail,            
    TC.Site,             
    TC.OKOHX,            
    TC.OKPO,             
    TC.OGRN,             
    TC.KPP,              
    case when IsNull(DSD.bSignatureFromUser, 0) = 1  
         then U.ManagerName  
         else S.AccountantName  
         end,  
    case when IsNull(DSD.bSignatureFromUser, 0) = 1  
         then U.ManagerName  
         else S.ChiefName  
         end,  
    S.ShiperName,  
    IsNull(S.AdressSubDiv, ''),  
    IsNull(CSG.NameFull, CSG.Name),  
    IsNull(CSG.Adress, C.Adress),  
    IsNull(CSG.UNN, ''),  
    P.Num,  
    P.ID,  
    P.PriceS,  
    P.PriceNDS,  
    P.bShpros,  
    P.PriceNoNDS,  
    P.GPName,  
    case when PD.Type != 1  
       then PD.Name + P.GPName  
       else left(dbo.f_GetSpecialProductName(IsNull(CF.d_iNum, 0), PD.Name, P.GPName, P.CamCount, P.Thickness, P.Width, P.Height, IsNull(P.ComplexText, ''), IsNull(P.CommentClient, ''), P.ID, P.Num, 0), 128)  
       end,  
    cast(P.Width  as varchar(8)),  
    cast(P.Height as varchar(8)),  
    P.Area,  
  
    IsNull(P.IsPriceByCount, 0),  
  isnull(isnull(P_F.IsPriceByCount, P.IsPriceByCount), 0) ,  
   isnull(P_F.Area, P.Area) ,  
   isnull(P_F.PriceNDS, P.PriceNDS),  
  isnull(P_F.PriceNoNDS, P.PriceNoNDS),  
  
    P.PriceByM,  
    cast(IsNull(P.Thickness, 0) as varchar(3)),  
    IsNull(P.Commentary, ''),  
    PD.Name,  
    IsNull(DSD.Name, ''),  
    IsNull(DSD.Tel, ''),  
    IsNull(DSD.ManagerName, ''),  
    IsNull(DSD.AddTo_NumInvoice, ''),  
    IsNull(USA.OrderToSign, USign.OrderToSign),  
    IsNull(U.ManagerName, ''),  
    IsNull(U.Tel, ''),  
    P.CamCount,  
    P.Thickness,  
    P.Width,  
    P.Height,  
    TR.idShip,  
    C.ID,  
    left(dbo.f_GetSpecialProductName(IsNull(CF.d_iNum, 0), PD.Name, P.GPName, P.CamCount, P.Thickness, P.Width, P.Height, IsNull(P.ComplexText, ''), IsNull(P.CommentClient, ''), P.ID, P.Num, 0), 128),  
    IsNull(DSD.HeaderTN, ''),  
    IsNull(U.Post, ''),  
    PD.Type,  
    IsNull(PDP.Type, 0),  
    PDP.GUID,  
    IsNull(CC.Name, ''),  
    IsNull(CC.ContractNum, ''),  
    CC.Date,  
    NDS.NDS,  
    CF.d_iNum,  
    CPU.d_iNum,  
    CCover.d_iNum,  
    IsNull(P.CommentClient, ''),  
    P.ComplexText,  
    P.Complex,  
    TR.Num,  
    TR.TransportDate,  
    TR.ID,  
    TR.GUID,  
    UCount.Code_OKEI,  
    UArea.Code_OKEI,  
    IsNull(T.Commentary, ''),  
    IsNull(FT.Name, ''),  
    FT.ID,  
    case when IsNull(P.bPlot, 0) = 0  
      then ''  
      else 'Черт'  
    end,  
    case when IsNull(P.bTemplate, 0) = 0  
      then ''  
      else 'Шабл'  
    end,  
    S.idPersonnel_Shipper,  
    IsNull(SD.Name, ''),  
    P.BarCodeClient,  
  
    TripTransport.Driver,  
    TripTransport.Name,  
    TripTransport.GosNumber,  
    TripTransport.License,  
    IsNull(SL.Name, ''),  
    IsNull(SH.ClientDriverName, ''),  
    IsNull(SH.ClientTransportGosNumber, ''),  
    PO.BarCode  
  
  
  create table #TaskProp  
  (  
    idTask         int,  
    TaskPrice      decimal(18, 2),                             -- Сумма по отгрузке  
    MassPhraseTonn varchar(64) collate Cyrillic_General_CI_AS,  -- [SB] От этого поля можно отказаться, если отчеты перевести в стимул. TTN_1T.mrt обходится без него.  
    MassPhraseKg   varchar(64) collate Cyrillic_General_CI_AS   -- [SB] От этого поля можно отказаться, если отчеты перевести в стимул. TTN_1T.mrt обходится без него.  
  )    
  
  insert into #TaskProp  
  select  
    idTask,  
    sum(round(PriceWithNDS, 2)) as TaskPrice,  
    dbo.MassPhrase(round(sum(Mass),        0), 0) as MassPhraseTonn,  
    dbo.MassPhrase(round(sum(Mass * 1000), 0), 1) as MassPhraseKg  
  from #Temp  
  group by  
    idTask  
      
  -- STIS 2015-09-04 добавлены из таблицы транспорт num,DeliveryNum номера Расходной накладной и счёта фактуры  
select  
    T.*,  
    TP.TaskPrice,  
    TP.MassPhraseKg,  
    TP.MassPhraseTonn,  
    TR.Num         as RashodnayaNakladnaya,  
    TR.DeliveryNum as SchetFaktura,  
    dbo.f_GetShipPyrNameListByPos(T.idProject) as PyrNameList  
  from #Temp T  
    inner join #TaskProp TP   on TP.idTask = T.idTask  
    left  join Transport TR    on TR.idTask = T.idTask  --[SE] Если заказ в нескольких отгрузках, то множатся позиции  
  where  
    IsNull(TR.idShip, @idShip) = @idShip             --[ab]->[se] Может быть так надо было ошибку исправить?  
  
  drop table #TaskProp  
  drop table #Temp  
  
  set nocount off  
end  

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_Invoice_IZO_Ship_Only.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_Mark_BarCode_Complete_GlassProcessing.sql'
go

-- ============================================================
-- File: SP\sp_Mark_BarCode_Complete_GlassProcessing.sql
-- ============================================================
if exists
(
  select 1
  from sys.objects
  where object_id = object_id('sp_Mark_BarCode_Complete_GlassProcessing') and type = 'P'
)
  drop procedure sp_Mark_BarCode_Complete_GlassProcessing
go

create procedure sp_Mark_BarCode_Complete_GlassProcessing
  @idBarCode int
as
begin
  set nocount on

  declare @idTask int

  select @idTask = P.idTask
  from BarCode B
    inner join Project P on P.ID = B.idProject
  where B.ID = @idBarCode

  if @idTask is null
    return

  -- Статус изготовления определяется только фактом сканирования.
  -- Производственные отметки GlassProcessing.bFinished на него не влияют.
  update B
  set B.nState =
    case
      when B.TimeScan is not null
        then (IsNull(B.nState, 0) & ~16384) | 128
      else IsNull(B.nState, 0) & ~128 & ~16384
    end
  from BarCode B
    inner join Project P  on P.ID  = B.idProject
    inner join Product PD on PD.ID = P.idProd
  where
    P.idTask = @idTask and
    PD.Type in (1, 2)

  exec sp_UpdateTaskState @idTask

  if exists
  (
    select 1
    from Config
    where Name = 'bUseTaskToManuf' and d_iNum = 1
  )
  begin
    declare @idManufTask int

    declare c_ManufTask cursor local fast_forward for
      select distinct MP.idManufTask
      from ManufProject MP
        inner join Project P on P.ID = MP.idProject
      where P.idTask = @idTask

    open c_ManufTask
    fetch next from c_ManufTask into @idManufTask

    while @@fetch_status = 0
    begin
      exec sp_UpdateManufTaskState @idManufTask
      fetch next from c_ManufTask into @idManufTask
    end

    close c_ManufTask
    deallocate c_ManufTask
  end

  set nocount off
end
go


go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_Mark_BarCode_Complete_GlassProcessing.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_PaymentAddTask.sql'
go

-- ============================================================
-- File: SP\sp_PaymentAddTask.sql
-- ============================================================
if object_id('sp_PaymentAddTask', 'P') is not null
  drop procedure sp_PaymentAddTask
go

-- Распределить оплату на заказ.
-- Komission и DatePayDoc заполняются вручную и при распределении не изменяются.
create procedure sp_PaymentAddTask
  @idPayment        int,
  @idTask           int,
  @isEditClosePriod int
as
begin
  set nocount on

  declare
    @CurDate         datetime,
    @Debt            decimal(15, 2),
    @toAlloc         decimal(15, 2),
    @TypeClosePeriod int,
    @IsClosePeriod   bit,
    @idOffice        int,
    @idUsers         int,
    @guidPayment     varchar(64),
    @guidTask        varchar(64)

  if not exists
  (
    select 1
    from
      (select IsNull(TypeOrder, 0) as nType, idClient from Task where ID = @idTask) T
      inner join
      (select IsNull(nType, 0) as nType, idClient from Payment where ID = @idPayment) P
        on P.idClient = T.idClient
       and P.nType = T.nType
  )
    return

  set @CurDate = convert(varchar(8), getdate(), 112)

  select @Debt = IsNull(Price, 0) - IsNull(Paid, 0)
  from Task
  where ID = @idTask

  select
    @toAlloc         = SumPay - SumAlloc,
    @TypeClosePeriod = IsNull(TypeClosePeriod, 0),
    @IsClosePeriod   = IsNull(IsClosePeriod, 0),
    @guidPayment     = GUID
  from Payment
  where ID = @idPayment

  if @isEditClosePriod = 1
  begin
    if exists
    (
      select 1
      from PaymentAlloc
      where idPayment = @idPayment
        and idTask = @idTask
    )
      return

    set @toAlloc = 0
  end
  else
  begin
    if @Debt <= 0 or @toAlloc <= 0
      return

    if @Debt < @toAlloc
      set @toAlloc = @Debt
  end

  select top 1 @idOffice = d_iNum
  from Config
  where Name = 'idOffice'

  set @idOffice = IsNull(@idOffice, 0)

  select top 1 @idUsers = ID
  from Users
  where Name = SUSER_SNAME()

  set @idUsers = IsNull(@idUsers, 0)

  select top 1 @guidTask = GUID
  from Task
  where ID = @idTask

  insert into PaymentAlloc
  (
    idPayment,
    idTask,
    SumAlloc,
    DateAlloc,
    SumDebt,
    idOffice,
    idUsers,
    guidPayment,
    guidTask
  )
  values
  (
    @idPayment,
    @idTask,
    @toAlloc,
    @CurDate,
    @Debt - @toAlloc,
    @idOffice,
    @idUsers,
    @guidPayment,
    @guidTask
  )

  update Task
  set Paid = IsNull(Paid, 0) + @toAlloc
  where ID = @idTask

  if @IsClosePeriod = 0
  begin
    update Payment
    set SumAlloc = SumAlloc + @toAlloc
    where ID = @idPayment
  end

  set nocount off
end
go


go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_PaymentAddTask.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_PaymentRemovePayAlloc.sql'
go

-- ============================================================
-- File: SP\sp_PaymentRemovePayAlloc.sql
-- ============================================================
if object_id('sp_PaymentRemovePayAlloc', 'P') is not null
  drop procedure sp_PaymentRemovePayAlloc
go

-- Удалить распределение оплаты.
-- Komission и DatePayDoc заполняются вручную и при снятии распределения не изменяются.
create procedure sp_PaymentRemovePayAlloc
  @idPayAlloc int
as
begin
  set nocount on

  declare
    @SumAlloc  decimal(15, 2),
    @idTask    int,
    @idPayment int

  select
    @SumAlloc  = SumAlloc,
    @idTask    = idTask,
    @idPayment = idPayment
  from PaymentAlloc
  where ID = @idPayAlloc

  delete from PaymentAlloc
  where ID = @idPayAlloc

  update Task
  set Paid = Paid - @SumAlloc
  where ID = @idTask

  update Payment
  set SumAlloc = SumAlloc - @SumAlloc
  where ID = @idPayment

  set nocount off
end
go


go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_PaymentRemovePayAlloc.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_RemakeTaskByBarCodes.sql'
go

-- ============================================================
-- File: SP\sp_RemakeTaskByBarCodes.sql
-- ============================================================
-- Создание заказов на переделку брака.
create or alter procedure dbo.sp_RemakeTaskByBarCodes 
                       @SPID                    int, 
                       @bAddInExistsTask        bit = 0, -- Добавление СП в существующий заказ на переделку, если таковой есть.
                       @bCreateCreditNote       bit = 0, -- [ab] Создавать кредит-ноту?
                       @bCheckCombinationReject bit = 1, -- проверять ли существование  комбинации браков:
                                                         -- 0 - не проверяем (вызов из фактори тул)
                                                         -- 1 - проверяем    (вызов из Гласса) 
                       @sListProjectItem        varchar(max) = '',
                       @nType                   int = 0, -- 6 - если переделка рамки, 5 - если переделка стекла
                       @idBarCode               int = 0        --  ID баркода (Пока будем подавать из FactoryTool)
                       --@sListIDTask_Remake      varchar(max) output -- вывод списка созданых тасков                              
as
begin
  set nocount on

  create table #BC
  (
    idTask           int,
    AccountNum       varchar(150) collate Cyrillic_General_CI_AS,
    idProject        int,
    idBarCode_Reject int,
    idBarCode_Reject_Father int,
    PosNum           int,
    bWarranty        bit,
    bNullPrice       bit,
    CommentReject    varchar(256),
    CommentRejectExt varchar(256)
  )

  create table #ProjectNew
  (
    ID     int,
    idTask int
  )
  
  -- ProjectItem
  create table #PI
  (
    ID          int,
    Name        varchar(256),
    Num         tinyint,
    NumTriplex  tinyint,
    sGlassOper  varchar(256)
  )

  print 'Вставка бракованных ' + convert(varchar, getdate(), 104) + ' @bCheckCombinationReject = ' + cast(@bCheckCombinationReject as varchar) 

  -- Запуск из Glass: 
  if  @idBarCode = 0 and @SPID > 0 
    insert into #BC(idTask, AccountNum, idProject, idBarCode_Reject, idBarCode_Reject_Father, PosNum, bWarranty, bNullPrice, CommentReject, CommentRejectExt)
    select
      P.idTask,
      T.AccountNum,
      B.idProject,
      B.ID,
      IsNull(idBarCode_Reject_Father, 0),
      P.Num,
      TE.bWarranty,
      TE.bNullPrice,
      IsNull(CR.CommentReject, CR_D.CommentReject),
      case when len(IsNull(ITS.sParam2, '')) > 0 
           then ITS.sParam2
           else null
      end
    from
      IDTempStore ITS
        inner join BarCode B              on B.ID    = ITS.ID
        inner join Project P              on P.ID    = B.idProject
        inner join Task T                 on T.ID    = P.idTask
        left  join CombinationReject CR   on CR.ID   = B.idCombinationReject
        left  join CombinationReject CR_D on CR_D.ID = B.idCombinationReject_Declare
        left  join TypeExpense TE         on TE.ID   = CR.idTypeExpense
    where
      ITS.SPID  = @SPID and
      ITS.nType = 3     and
      ( @bCheckCombinationReject = 0 or        -- проверять ли комбинации браков
        -- если выставлен фактический брак 
        (
          IsNull(CR.idRejectType,  0) != 0 and
          IsNull(CR.idReject,      0) != 0 and
          IsNull(CR.idRejectPlace, 0) != 0 and
          IsNull(CR.idRejectAct,   0) != 0 and
          IsNull(CR.idTypeExpense, 0) != 0
        ) or
        -- если выставлен заявленый брак
        (
          IsNull(CR_D.idRejectType,  0) != 0 and
          IsNull(CR_D.idReject,      0) != 0 and
          IsNull(CR_D.idRejectPlace, 0) != 0 and
          IsNull(CR_D.idRejectAct,   0) != 0 and
          IsNull(CR_D.idTypeExpense, 0) != 0
        )
      )
  -- Запуск из FactoryTool: подаем только 1 штрихкод
  else
    insert into #BC(idTask, AccountNum, idProject, idBarCode_Reject, idBarCode_Reject_Father, PosNum, bWarranty, bNullPrice, CommentReject, CommentRejectExt)
    select
      P.idTask,
      T.AccountNum,
      B.idProject,
      B.ID,
      IsNull(idBarCode_Reject_Father, 0),
      P.Num,
      TE.bWarranty,
      TE.bNullPrice,
      '',
      ''
    from
      BarCode B
        inner join Project P              on P.ID    = B.idProject
        inner join Task T                 on T.ID    = P.idTask
        left  join CombinationReject CR   on CR.ID   = B.idCombinationReject
        left  join CombinationReject CR_D on CR_D.ID = B.idCombinationReject_Declare
        left  join TypeExpense TE         on TE.ID   = CR.idTypeExpense
    where
      B.ID  = @idBarCode and
      ( @bCheckCombinationReject = 0 or        -- проверять ли комбинации браков
        -- если выставлен фактический брак
        (
          IsNull(CR.idRejectType,  0) != 0 and
          IsNull(CR.idReject,      0) != 0 and
          IsNull(CR.idRejectPlace, 0) != 0 and
          IsNull(CR.idRejectAct,   0) != 0 and
          IsNull(CR.idTypeExpense, 0) != 0
        ) or
        -- если выставлен заявленый брак
        (
          IsNull(CR_D.idRejectType,  0) != 0 and
          IsNull(CR_D.idReject,      0) != 0 and
          IsNull(CR_D.idRejectPlace, 0) != 0 and
          IsNull(CR_D.idRejectAct,   0) != 0 and
          IsNull(CR_D.idTypeExpense, 0) != 0
        )
      )

  --select * from #BC

  declare 
    @idTask                  int,
    @idTaskOld               int,
    @idProject               int,
    @idProjectNew            int,
    @idProjectOld            int,
    @nCountBCPos             int,
    @nCountBCTask            int,
    @idTaskRemake            int,
    @PosNum                  int,
    @PosNumOld               int,
    @sAccountNum             varchar(64),
    @sAccountNumOld          varchar(64),
    @idBarCode_Reject        int,
    @idBarCode_Reject_Father int,
    @idBCNew                 int,
    @bBreak                  bit,
    @bWarranty               bit,
    @bNullPrice              bit,
    @idClient                int,
    @Price                   float,
    @bAssignZeroPriceRemake  bit, -- Всегда присваивать нулевую цену переделанным по браку позициям
    @sSQL                    nvarchar(max),
    @sFieldList              nvarchar(max),
    @idProjectItemSrc        int,
    @sGPName                 varchar(256),
    @sGPNamePrev             varchar(256),
    @sGlassTriplexOper       varchar(256),
    @sSymbolTriplex          varchar(2),
    @nGlass                  tinyint,
    @nGlass_Prev             tinyint,
    @nGlassTriplex           tinyint,
    @bFullTriplex            bit,
    @idNDS                   int,
    @CurDate                 datetime,
    @sGlassOper              varchar(256),
    @bTypeOrderRemake        bit,
    @CommentReject           varchar(256)
    
  -- Текущая дата
  select 
    @CurDate            = GetDate()--,
    --@sListIDTask_Remake = ''
    
  -- Вытащим текущий НДС раз и навсегда на все заказы  
  select top 1 
    @idNDS = ID 
  from 
    NDS 
  where 
     DateBegin <= @CurDate and  
     DateEnd   >= @CurDate
  order by 
     isNull(bDef, 0) desc,  -- берём первый из тех, кто bDef, если bDef не выставлен вообще, то первый попавшийся
     ID         
          
  select @bAssignZeroPriceRemake = d_iNum from Config where Name = 'bAssignZeroPriceRemake'
  
  select @bTypeOrderRemake = d_iNum from Config where Name = 'bTypeOrderRemake'

  -- [ab] TODO: Сделать более сложный алгоритм. Пока так:
  select top 1 
    @idClient = T.idClient, 
    @Price    = case when IsNull(P.nCount, 0) = 0 then 0 else P.SumWithNDS / P.nCount end
  from
    IDTempStore ITS inner join BarCode B   on B.ID = ITS.ID
                    inner join Project P   on P.ID = B.idProject
                    inner join Task    T   on T.ID = P.idTask


  -- Если есть записи из внешних программах о переделке, то тоже запишем инфу о них
  update B set sReject = CommentRejectExt
  from #BC inner join BarCode B on B.ID = #BC.idBarCode_Reject
  where len(IsNull(CommentRejectExt,'')) > 0

  select
    @idTaskOld    = -1,
    @idProjectNew =  0,
    @idProjectOld = -1,
    @nCountBCPos  =  0,
    @nCountBCTask =  0,
    @idTaskRemake =  0,
    @bBreak       =  0,
    @nGlass_Prev  =  0,
    @bFullTriplex =  0

  print 'Курсор по бракам ' + convert(varchar, getdate(), 104)

  declare curB cursor for
  select
    idTask,
    AccountNum,
    idProject,
    idBarCode_Reject,
    PosNum,
    bWarranty,
    bNullPrice,
    CommentReject
  from 
    #BC
  order by 
    idTask, 
    idProject, 
    idBarCode_Reject

  open curB

  while 1 = 1
  begin
    fetch next from curB into @idTask, @sAccountNum, @idProject, @idBarCode_Reject, @PosNum, @bWarranty, @bNullPrice, @CommentReject
    if @@FETCH_STATUS != 0
      break

    print @idTask

    set @nCountBCPos    = @nCountBCPos + 1
    set @sAccountNumOld = @sAccountNum

    if IsNull(@bAssignZeroPriceRemake, 0) = 1  -- Всегда присваивать нулевую цену переделанным по браку позициям?
      set @bNullPrice = 1

    if @idTask != @idTaskOld
    begin
      if @idTaskRemake != 0
      begin
        set @nCountBCPos  = @nCountBCPos - 1
        
        if LEN(@sListProjectItem) = 0
        begin
          exec sp_RTB_ProjectCopy @idProjectOld, @PosNumOld, @nCountBCPos, @idTaskRemake, @bNullPrice, 0,'', 0, 0, 0, @CommentReject, @nType, @idProjectNew output
          insert into #ProjectNew (ID, idTask) values (@idProjectNew, @idTaskRemake)
        end
        else
        begin
          truncate table #PI
          set @sSQL = 'insert into #PI select PI.ID as ID, Pr.Name, PI.nGlass as Name, PI.nGlassTriplex, dbo.f_GetGP_GlassOper(PI.idProject, PI.nGlass, PI.nGlassTriplex, 5) as sGlassOper from ProjectItem PI ' 
                    + ' inner join Product Pr on Pr.ID = PI.idProd ' 
                    + 'where PI.idProject = ' + cast(@idProjectOld as nvarchar) + ' and PI.ID in (' + @sListProjectItem + ') '

          exec sp_executesql @sSQL

          declare curPI cursor for select ID, Name, Num, NumTriplex, sGlassOper from #PI
          open curPI
          while 1 = 1
          begin
            fetch next from curPI into @idProjectItemSrc, @sGPName, @nGlass, @nGlassTriplex, @sGlassOper
            if @@FETCH_STATUS != 0
              break

            -- Вывод пленки не нужен, если одно стекло
            if charindex('.', @sGlassOper) > 0
              set @sSymbolTriplex = '.'
            else if charindex('+', @sGlassOper) > 0
              set @sSymbolTriplex = '+'

            if @nGlassTriplex > 0 and Len(IsNull(@sGlassOper, '')) > 0 and charindex(@sSymbolTriplex , @sGlassOper) > 0
            begin
              set @sGlassTriplexOper = right(@sGlassOper, charindex(@sSymbolTriplex , reverse(@sGlassOper))) -- оставляем только последнюю часть
              set @sGlassOper        = left(@sGlassOper,  Len(@sGlassOper) - charindex(@sSymbolTriplex , reverse(@sGlassOper)))
            end
            else
              set @sGlassTriplexOper = ''

              -- если есть обработка на стекле
            if Len(IsNull(@sGlassOper, '')) > 0
              set @sGPName = @sGPName + '+' + @sGlassOper

            -- Если предыдущее номер стекла совпадает с текущим и стоит значение триплекса, тогда ставим флаг что необходимо создать полностью триплексное стекло
            if @nGlass = @nGlass_Prev and @nGlassTriplex > 0
            begin
              set @bFullTriplex = 1
              set @sGPName      = @sGPNamePrev + @sGPName
            end
            else 
              set @bFullTriplex = 0

            print @sGPName

            exec sp_RTB_ProjectCopy @idProjectOld, @PosNumOld, @nCountBCPos, @idTaskRemake, 1, @idProjectItemSrc, @sGPName, @nGlass, @nGlassTriplex, @bFullTriplex, @CommentReject, @nType, @idProjectNew output
                                                                                                        --| - обнулить стоимость 
            insert into #ProjectNew (ID, idTask) values (@idProjectNew, @idTaskRemake)

            set @nGlass_Prev = @nGlass
            set @sGPNamePrev = @sGPName + @sGlassTriplexOper
          end
          
          close curPI
          deallocate curPI
        end

        set @idProjectOld = @idProject
        set @PosNumOld    = @PosNum
        set @nCountBCTask = @nCountBCTask + @nCountBCPos
        set @nCountBCPos  = 1

        -- создание баркодов на новый заказ.
        exec sp_FillBarCodeTask @idTaskRemake
        -- пересчет сложности заказа.
        exec sp_TaskCheckComplex @idTaskRemake
        -- установка кол-ва СП в заказе, признак ожидания отправки реплики сбрасывам
        update Task set PosCount = @nCountBCTask, bWaitReplic = 0 where ID = @idTaskRemake

        -- пересчет цены заказа.
        exec sp_RecalcTask_Price @idTaskRemake, 1

        -- присвоим idBarCode_Reject новым баркодам.
        declare curBCOld cursor for
          -- [YK] заменил IsNull на case, так как проверка IsNull есть ранее
          select
            idBarCode_Reject,
            case when idBarCode_Reject_Father = 0 then idBarCode_Reject else idBarCode_Reject_Father end as idBarCode_Reject_Father
          from #BC
          where idTask = @idTaskOld
          order by idProject, idBarCode_Reject

        -- Обнаружил такую неприятную особенность:
        -- Если объявлен курсор, в котором запрос с сортировкой, то:
        -- В отсутствии индекса на Project c единственным ключом по idTask будет идти сканирование Project.
        -- В отсутствии индекса на BarCode c единственным ключом по idProject будет идти сканирование BarCode.
        -- Т.е. индексы i_Project_idTask_idProd и i_BarCode_idProject_idTransport рассматриваться не будут!
        -- Но если убрать сортировку или запустить запрос с сортировкой, но без создания курсора, то составные индексы будут использованы.
        declare curBCNew cursor for
          select
            B.ID
          from #ProjectNew PN
            inner join BarCode B on B.idProject = PN.ID
          where PN.idTask = @idTaskRemake
          order by PN.ID, B.ID
          option(force order)

        open curBCOld
        open curBCNew

        while 1 = 1
        begin
          fetch next from curBCOld into @idBarCode_Reject, @idBarCode_Reject_Father
          if @@FETCH_STATUS != 0
            break
          fetch next from curBCNew into @idBCNew
          if @@FETCH_STATUS != 0
            break

          update BarCode set
            idBarCode_Reject        = @idBarCode_Reject,
            idBarCode_Reject_Father = @idBarCode_Reject_Father,
            nState                  = IsNull(nState, 0) | 2      -- Выставляем признак "Производить" чтобы можно было включить в раскрой
          where ID = @idBCNew
        end

        close      curBCOld
        deallocate curBCOld
        close      curBCNew
        deallocate curBCNew
      end

      -- создадим заказ.
      if @bAddInExistsTask = 1
      begin
        -- Поищем заказ на переделку, в котором есть СП с данного заказа.
        set @idTaskRemake = 0
        select top 1
          @idTaskRemake = P.idTask
        from Project P
          inner join BarCode B on B.idProject = P.ID
          inner join (select
                        B.ID
                      from Project P
                        inner join BarCode B on B.idProject = P.ID
                      where P.idTask = @idTask) BR on BR.ID = B.idBarCode_Reject

      end

      if @bAddInExistsTask = 0 or @bAddInExistsTask = 1 and @idTaskRemake = 0
      begin
        -- Теперь номер заказа-переделки генерим ф-цией.
        select @sAccountNum = dbo.f_GetNextAccountNumForRejectTask(@idTask, @idBarCode_Reject)

        -- Вставляем в новый заказ поля со старого заказа.
        declare  @sClientNum       varchar(100),
                 @sTypeOrderValue  varchar(1)     -- для TypeOrder

        set @sClientNum = 'Брак по счёту № ' + @sAccountNumOld
        -- [ab] Очень нужно Стису писать

        -- Дату отгрузки берем из исходного заказа, дату изготовления поставит первый скан.
        if @bTypeOrderRemake = 1
        begin
          set @sTypeOrderValue = '1'
          -- Task
          select @sFieldList = dbo.f_GetTableFieldList('Task', 'AccountNum,NumCalcFact,NumCalcFact_Dealer,iNumCalcFact,Commentary,ID,nReplicState,GUID,onReplication,Area,PosCount,Price,Paid,nState,nStateManuf,Date,DateCompliteGP,bWarranty,ClientNum,TypeOrder', '')
          set @sSQL = 'insert into Task(AccountNum,Commentary,bWarranty,TypeOrder,' + @sFieldList + ',ClientNum)'
                    + ' select ''' + @sAccountNum + ''', left(IsNull(Commentary, '''') + '' Переделка брака!!!'', 250), '
                    + cast(IsNull(@bWarranty, 0) as varchar(1)) + ',' + @sTypeOrderValue + ',' + @sFieldList + ', ''' + @sClientNum + ''' '
                    + ' from Task'
                    + ' where ID = ' + CAST(@idTask as varchar)
                    + ' select @idTaskOUT = SCOPE_IDENTITY()'        

          exec sp_executesql @sSQL, N'@idTaskOUT int output', @idTaskOUT = @idTaskRemake output
        end
        else
        begin
          -- Task
          select @sFieldList = dbo.f_GetTableFieldList('Task', 'AccountNum,NumCalcFact,NumCalcFact_Dealer,iNumCalcFact,Commentary,ID,nReplicState,GUID,onReplication,Area,PosCount,Price,Paid,nState,nStateManuf,Date,DateCompliteGP,bWarranty,ClientNum', '')
          set @sSQL = 'insert into Task(AccountNum,Commentary,bWarranty,' + @sFieldList + ',ClientNum)'
                    + ' select ''' + @sAccountNum + ''',left(IsNull(Commentary, '''') + ''Переделка брака!!!'', 250),' + cast(IsNull(@bWarranty, 0) as varchar(1)) + ',' + @sFieldList + ', ''' + @sClientNum + ''' '
                    + ' from Task'
                    + ' where ID = ' + CAST(@idTask as varchar)
                    + ' select @idTaskOUT = SCOPE_IDENTITY()'        

          exec sp_executesql @sSQL, N'@idTaskOUT int output', @idTaskOUT = @idTaskRemake output
        end
        -- Вот тут достанем действующий НДС и присвоим его
      end

      -- После вставки записи в Task по триггеру на after insert могут слететь некоторые поля. Восстановим их!
      declare 
        @CalcType               int,
        @idDeliveryAddress      int,
        @idClientBank_Client    int,
        @idClientBank_Seller    int,
        @idClientBank_Consignee int,
        @idClientBank_Shipper   int,
        @Date                   datetime,
        @DateGiveManufact       datetime

      select
        @CalcType               = CalcType,
        @idDeliveryAddress      = idDeliveryAddress,
        @idClientBank_Client    = idClientBank_Client,
        @idClientBank_Seller    = idClientBank_Seller,
        @idClientBank_Consignee = idClientBank_Consignee,
        @idClientBank_Shipper   = idClientBank_Shipper,
        @Date                   = Date,
        @DateGiveManufact       = DateGiveManufact
      from 
        Task 
      where 
        ID = @idTask
      
      if @DateGiveManufact < floor(cast(@Date as float))
        set @DateGiveManufact = floor(cast(@Date as float)) -- Дату изготовления выставим как дату создания, если она меньше даты создания.
        
      declare @idClientRemakeReject int
      select @idClientRemakeReject = d_iNum from Config where Name = 'idClientForRemakeReject'
      set @idClientRemakeReject = IsNull(@idClientRemakeReject, 0)

      if @idClientRemakeReject = 0
        update Task set
          CalcType               = @CalcType,
          idDeliveryAddress      = @idDeliveryAddress,
          idClientBank_Client    = @idClientBank_Client,
          idClientBank_Seller    = @idClientBank_Seller,
          idClientBank_Consignee = @idClientBank_Consignee,
          idClientBank_Shipper   = @idClientBank_Shipper,
          DateGiveManufact       = @DateGiveManufact,
          idNDS                  = @idNDS
        where 
          ID = @idTaskRemake
      else
        update Task set
          idClient               = @idClientRemakeReject,
          idDeliveryAddress      = null,
          idClientBank_Client    = null,
          idClientBank_Seller    = null,
          idClientBank_Consignee = null,
          idClientBank_Shipper   = null,
          DateGiveManufact       = @DateGiveManufact,
          idNDS                  = @idNDS
        where 
          ID = @idTaskRemake

      set @idTaskOld = @idTask
      
      -- Сформируем список вывода
      /*
      if len(@sListIDTask_Remake) <> 0
        set @sListIDTask_Remake = @sListIDTask_Remake + ','
      
      set @sListIDTask_Remake = @sListIDTask_Remake + ltrim(str(@idTaskRemake)) 
      */
      
      -- хочу через таблицо
      insert into IDTempStore(ID, nType, SPID)
      values
      (
        @idTaskRemake, -- ID    - int
        100,           -- nType - int - e_SPID_Reject_Task
        @SPID
      )
      
      /* № Заказа присваиваем тот же, что и у исходного заказа, с припиской _1, поэтому счетчик не дергаем.
      if exists(select ID from Config where Name = 'TaskAccountNum' and d_iNum = 1)
        -- Обновим счетчик iAccountNum в Config.
        update Config set d_iNum = d_iNum + 1 where Name = 'iAccountNumCurNum'
      */
      
    end

    if @idProject != @idProjectOld and @idProjectOld != -1
    begin
      -- создаем позицию.
      set @nCountBCPos = @nCountBCPos - 1
      
      select 
        @nCountBCTask = count(*) 
      from 
        Project P inner join BarCode B on B.idProject = P.ID 
      where 
        P.idTask = @idTaskRemake

      if LEN(@sListProjectItem) = 0
      begin
        exec sp_RTB_ProjectCopy @idProjectOld, @PosNumOld, @nCountBCPos, @idTaskRemake, @bNullPrice, 0, '', 0, @nGlassTriplex, 0, @CommentReject, @nType, @idProjectNew output
        insert into #ProjectNew (ID, idTask) values (@idProjectNew, @idTaskRemake)
      end
      else
      begin
        truncate table #PI
        set @sSQL = 'insert into #PI select PI.ID as ID, Pr.Name, PI.nGlass as Name, PI.nGlassTriplex as NumTriplex, dbo.f_GetGP_GlassOper(PI.idProject, PI.nGlass, PI.nGlassTriplex, 5) as sGlassOper from ProjectItem PI '  
                  + ' inner join Product Pr on Pr.ID = PI.idProd ' 
                  + 'where PI.idProject = ' + cast(@idProjectOld as nvarchar) + ' and PI.ID in (' + @sListProjectItem + ') '

        exec sp_executesql @sSQL

        declare curPI cursor for select ID, Name, Num, NumTriplex, sGlassOper from #PI
        open curPI
        while 1 = 1
        begin
          fetch next from curPI into @idProjectItemSrc, @sGPName, @nGlass, @nGlassTriplex, @sGlassOper
          if @@FETCH_STATUS != 0
            break

          -- Вывод пленки не нужен, если одно стекло
          if charindex('.', @sGlassOper) > 0
            set @sSymbolTriplex = '.'
          else if charindex('+', @sGlassOper) > 0
            set @sSymbolTriplex = '+'

          if @nGlassTriplex > 0 and Len(IsNull(@sGlassOper, '')) > 0 and charindex(@sSymbolTriplex , @sGlassOper) > 0
          begin
            set @sGlassTriplexOper = right(@sGlassOper, charindex(@sSymbolTriplex , reverse(@sGlassOper))) -- оставляем только последнюю часть
            set @sGlassOper        = left(@sGlassOper,  Len(@sGlassOper) - charindex(@sSymbolTriplex , reverse(@sGlassOper)))
          end
          else
            set @sGlassTriplexOper = ''

            -- если есть обработка на стекле
          if Len(IsNull(@sGlassOper, '')) > 0
            set @sGPName = @sGPName + '+' + @sGlassOper

          -- Если предыдущее номер стекла совпадает с текущим и стоит значение триплекса, тогда ставим флаг что необходимо создать полностью триплексное стекло
          if @nGlass = @nGlass_Prev and @nGlassTriplex > 0
          begin
            set @bFullTriplex = 1
            set @sGPName      = @sGPNamePrev + @sGPName
          end
          else 
            set @bFullTriplex = 0

          --print @sGPName

          exec sp_RTB_ProjectCopy @idProjectOld, @PosNumOld, @nCountBCPos, @idTaskRemake, 1, @idProjectItemSrc, @sGPName, @nGlass, @nGlassTriplex, @bFullTriplex, @CommentReject, @nType, @idProjectNew output
                                                                                                      --| - обнулить стоимость 
          insert into #ProjectNew (ID, idTask) values (@idProjectNew, @idTaskRemake)

          set @nGlass_Prev = @nGlass
          set @sGPNamePrev = @sGPName + @sGlassTriplexOper
        end
        
        close curPI
        deallocate curPI
      end

      set @nCountBCTask = @nCountBCTask + @nCountBCPos
      set @nCountBCPos  = 1
    end
    set @idProjectOld = @idProject
    set @PosNumOld    = @PosNum

    -- [ab] Создаём кредит-ноту?
    if @bCreateCreditNote = 1
    begin
      insert into Payment (idClient,  nType, DatePay,                    SumPay, idPayDocType)
      values              (@idClient, 0,     dbo.f_TruncDate(getdate()), @Price, 2)

      print 'Кредит-Нот'
    end
  end

  close      curB
  deallocate curB

  -- Если заказ на переделку не создан, то дальше нам тут делать нечего.
  if IsNull(@idProjectOld, 0) <= 0 or IsNull(@idTaskRemake, 0) <= 0
    return

  print 'Начинаем делать копию ' + convert(varchar, getdate(), 104)

  select @nCountBCTask = count(*) from Project P inner join BarCode B on B.idProject = P.ID where P.idTask = @idTaskRemake

  if LEN(@sListProjectItem) = 0
  begin
    exec sp_RTB_ProjectCopy @idProjectOld, @PosNumOld, @nCountBCPos, @idTaskRemake, @bNullPrice, 0, '', 0, 0, 0, @CommentReject, @nType, @idProjectNew output
    insert into #ProjectNew (ID, idTask) values (@idProjectNew, @idTaskRemake)
  end
  else
  begin
    truncate table #PI
    set @sSQL = 'insert into #PI select PI.ID as ID, Pr.Name, PI.nGlass as Name, PI.nGlassTriplex as NumTriplex, dbo.f_GetGP_GlassOper(PI.idProject, PI.nGlass, PI.nGlassTriplex, 5) as sGlassOper from ProjectItem PI ' 
              + ' inner join Product Pr on Pr.ID = PI.idProd ' 
              + 'where PI.idProject = ' + cast(@idProjectOld as nvarchar) + ' and PI.ID in (' + @sListProjectItem + ') '

    exec sp_executesql @sSQL

    declare curPI cursor for select ID, Name, Num, NumTriplex, sGlassOper from #PI
    open curPI
    while 1 = 1
    begin
      fetch next from curPI into @idProjectItemSrc, @sGPName, @nGlass, @nGlassTriplex, @sGlassOper
      if @@FETCH_STATUS != 0
        break
      -- Вывод пленки не нужен, если одно стекло
      if charindex('.', @sGlassOper) > 0
        set @sSymbolTriplex = '.'
      else if charindex('+', @sGlassOper) > 0
        set @sSymbolTriplex = '+'

      if @nGlassTriplex > 0 and Len(IsNull(@sGlassOper, '')) > 0 and charindex(@sSymbolTriplex , @sGlassOper) > 0
      begin
        set @sGlassTriplexOper = right(@sGlassOper, charindex(@sSymbolTriplex , reverse(@sGlassOper))) -- оставляем только последнюю часть
        set @sGlassOper        = left(@sGlassOper,  Len(@sGlassOper) - charindex(@sSymbolTriplex , reverse(@sGlassOper)))
      end
      else
        set @sGlassTriplexOper = ''

        -- если есть обработка на стекле
      if Len(IsNull(@sGlassOper, '')) > 0
        set @sGPName = @sGPName + '+' + @sGlassOper

      -- Если предыдущее номер стекла совпадает с текущим и стоит значение триплекса, тогда ставим флаг что необходимо создать полностью триплексное стекло
      if @nGlass = @nGlass_Prev and @nGlassTriplex > 0
      begin
        set @bFullTriplex = 1
        set @sGPName      = @sGPNamePrev + @sGPName
      end
      else 
        set @bFullTriplex = 0

      exec sp_RTB_ProjectCopy @idProjectOld, @PosNumOld, @nCountBCPos, @idTaskRemake, 1, @idProjectItemSrc, @sGPName, @nGlass, @nGlassTriplex, @bFullTriplex, @CommentReject, @nType, @idProjectNew output
                                                                                                  --| - обнулить стоимость 
      insert into #ProjectNew (ID, idTask) values (@idProjectNew, @idTaskRemake)

      set @nGlass_Prev = @nGlass
      set @sGPNamePrev = @sGPName + @sGlassTriplexOper
    end
    
    close curPI
    deallocate curPI
  end

  set @nCountBCTask = @nCountBCTask + @nCountBCPos

  print 'Создаём баркоды ' + convert(varchar, getdate(), 104)
  -- создание баркодов на новый заказ.
  exec sp_FillBarCodeTask @idTaskRemake
  -- пересчет сложности заказа.
  exec sp_TaskCheckComplex @idTaskRemake
  -- установка кол-ва СП в заказе, признак ожидания отправки реплики сбрасывам
  update Task set PosCount = @nCountBCTask, bWaitReplic = 0 where ID = @idTaskRemake
  -- пересчет цены заказа.
  exec sp_RecalcTask_Price @idTaskRemake, 1

  -- Если без проверки существования комбинаций браков (из фактори тула вызов),
  -- то присвоим сразу статус Производить заказу
  if @bCheckCombinationReject = 0
  begin
    /*
    update Task set nState = IsNull(nState, 0) | 2 where ID = @idTaskRemake

    update B set B.nState = IsNull(B.nState, 0) | 2  -- Производить
    from BarCode B 
      inner join Project P on P.ID = B.idProject
    where P.idTask = @idTaskRemake
    */

    update Task set 
      nState = IsNull(nState, 0) | 2                                 -- e_TaskState_ToManuf
    where ID in 
    (
      select ID from IDTempStore where nType = 100 and SPID = @SPID  -- e_SPID_Reject_Task
    )

    update B set 
      B.nState = IsNull(B.nState, 0) | 2                             -- e_TaskState_ToManuf - Производить
    from 
      BarCode B inner join Project P on P.ID = B.idProject
    where 
      P.idTask in 
      (
        select ID from IDTempStore where nType = 100 and SPID = @SPID  -- e_SPID_Reject_Task
      )

    /*
      insert into IDTempStore(ID, nType, SPID)
      values
      (
        @idTaskRemake, -- ID    - int
        100,           -- nType - int
        @SPID
      )
    */
  end

  -- присвоим idBarCode_Reject новым баркодам.
  declare curBCOld cursor for
    select
      idBarCode_Reject,
      case when idBarCode_Reject_Father = 0 then idBarCode_Reject else idBarCode_Reject_Father end as idBarCode_Reject_Father
    from #BC
    where idTask = @idTaskOld
    order by idProject, idBarCode_Reject

  declare curBCNew cursor for
    select
      B.ID
    from #ProjectNew PN
      inner join BarCode B on B.idProject = PN.ID
    where PN.idTask = @idTaskRemake
    order by PN.ID, B.ID
    option(force order)

  open curBCOld
  open curBCNew

  while 1 = 1
  begin
    fetch next from curBCOld into @idBarCode_Reject, @idBarCode_Reject_Father
    if @@FETCH_STATUS != 0
      break
    fetch next from curBCNew into @idBCNew
    if @@FETCH_STATUS != 0
      break

    update BarCode set
      idBarCode_Reject        = @idBarCode_Reject,
      idBarCode_Reject_Father = @idBarCode_Reject_Father,
      nState                  = IsNull(nState, 0) | 2      -- Выставляем признак "Производить" чтобы можно было включить в раскрой
    where ID = @idBCNew
  end

  close      curBCOld
  deallocate curBCOld
  close      curBCNew
  deallocate curBCNew

  -- добавим статус переделан.
  update B set nState = IsNull(nState, 0) | 2048 from #BC inner join BarCode B on B.ID = #BC.idBarCode_Reject
  drop table #ProjectNew
  drop table #BC
  drop table #PI

  set nocount off
end

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_RemakeTaskByBarCodes.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_RTB_ProjectCopy.sql'
go

-- ============================================================
-- File: SP\sp_RTB_ProjectCopy.sql
-- ============================================================
  if exists (select * from dbo.sysobjects where id = OBJECT_ID(N'[dbo].[sp_RTB_ProjectCopy]') AND OBJECTPROPERTY(id, N'IsProcedure') = 1)
  drop procedure [dbo].[sp_RTB_ProjectCopy]
go

-- Создание/копирование позиции. (вспомогательная процедура для sp_RemakeTaskByBarCodes).  
create procedure sp_RTB_ProjectCopy  
  @idProjectSrc     int,  
  @Num              int,  
  @nCount           int,  
  @idTask           int,  
  @bNullPrice       bit,  
  @idProjectItemSrc int = 0,  
  @sGPName          varchar(max) = '',   
  @nGlass           tinyint = 0,  
  @nGlassTriplex    tinyint = 0,  
  @bFullTriplex     bit     = 0, -- Флаг что переданы все стекла триплекса  
  @sCommentReject   varchar(256) = '',  
  @PInType          int = 0,  
  @idProjectNew     int output  
as  
begin  
  set nocount on  
  
  declare   
    @sSQL               nvarchar(max),  
    @sFieldList         nvarchar(max),  
    @sFieldListExclude  nvarchar(max),  
    @sFieldListPI       nvarchar(max),  
    @sFieldListDrill    nvarchar(max),  
    @sPriceValues       nvarchar(1000),  
    @guidProjectSrc     uniqueidentifier,  
    @guidProjectNew     uniqueidentifier,  
    @nCountItem         int,  
    @idProjectItemNew   int,  
    @guidProjectItemNew uniqueidentifier,  
    @bSetRecalcPriceLockToZero int--,  
 --@sGlassNameWithOper nvarchar(max),  
 --@sGPNameProject     nvarchar(max)  
  
  select @guidProjectSrc = GUID from Project where ID = @idProjectSrc  
  
  select   
    @nCountItem       = 1,  
    @idProjectItemSrc = IsNull(@idProjectItemSrc, 0)  
  
  -- Если нулевая цена, то пишем нули.  
  if @bNullPrice = 1  
    set @sPriceValues = '0,0,0'  
  else  
    set @sPriceValues = 'SumNoNDS / nCount * '   + cast(@nCount as varchar(4)) +  
                       -- Исправил нестыковку копеек в NDS.  
                       ',Round(SumWithNDS / nCount * ' + cast(@nCount as varchar(4)) + ', 2) - Round(SumNoNDS / nCount * ' + cast(@nCount as varchar(4)) + ', 2)' +  
                       ',SumWithNDS / nCount * ' + cast(@nCount as varchar(4))  
  
  set @sFieldListExclude = 'Num,nCount,idTask,bRecalcPriceLock,Commentary,SumNoNDS,SumNDS,SumWithNDS,ID,GUID,onReplication,nCountManufakted,bRecalcPriceLock'  
  
  if IsNull(@idProjectItemSrc, 0) > 0  
    set @sFieldListExclude = @sFieldListExclude + ',GPName'  
  
  select @sFieldList      = dbo.f_GetTableFieldList('Project', @sFieldListExclude, ''),  
         @sFieldListPI    = dbo.f_GetTableFieldList('ProjectItem', 'ID,idProject,GUID,guidProject,onReplication',                 ''),  
         @sFieldListDrill = dbo.f_GetTableFieldList('Drill',       'ID,idProjectItem,guidProjectItem,GUID,onReplication',         '')  
  
  -- Если пришел флаг о триплексе, зачистим позицию которую сделали  
  if @bFullTriplex = 1  
  begin  
    delete from Drill                 where idProjectItem in (select ID from ProjectItem where idProject = @idProjectNew)  
    delete from ProjectItemProcessing where idProject = @idProjectNew  
    delete from ProjectItem           where idProject = @idProjectNew  
    delete from Project               where ID = @idProjectNew  
  end  
  
  set @sSQL = 'insert into Project(Num,nCount,idTask,SumNoNDS,SumNDS,SumWithNDS,bRecalcPriceLock,Commentary'  
    
  if IsNull(@idProjectItemSrc, 0) > 0  
    set @sSQL = @sSQL + ',GPName'  
    
  /*  
  if IsNull(@idProjectItemSrc, 0) > 0  
  begin  
    select @sGPNameProject = GPName from Project where ID = @idProjectSrc  
 set @sGlassNameWithOper = dbo.f_GetGlassStruct(@sGPNameProject , @nGlass)  
  end  
  */  
    
  set @sSQL = @sSQL +','+ @sFieldList + ') select ' + cast(@Num as varchar) +','+ cast(@nCount as varchar) +','+ cast(@idTask as varchar) +','+  @sPriceValues  
   
  if IsNull(@idProjectItemSrc, 0) = 0  
    set @sSQL = @sSQL + ',1,left(IsNull(Commentary, '''') + '' '' + ''' + IsNull(@sCommentReject, 'Переделка брака!!!') + ''', 250)'  
  else  
  begin  
    if @PInType = 6  
      set @sSQL = @sSQL + ',0,left(IsNull(Commentary, '''') + ''Переделка брака ' + cast(@nGlass as varchar) + '-й рамки!!!'',250),' +''''+ @sGPName +''''  
    else if @PInType = 5  
      set @sSQL = @sSQL + ',0,left(IsNull(Commentary, '''') + ''Переделка брака ' + cast(@nGlass as varchar) + '-го стекла!!!'',250),' +''''+ @sGPName +''''  
    else
     set @sSQL = @sSQL + ',0,left(IsNull(Commentary, '''') + ''Переделка брака!!!'',250),' + '''' + @sGPName + ''''
  end  
      
  set @sSQL = @sSQL + ',' + @sFieldList  
                    + ' from Project where ID = ' + cast(@idProjectSrc as varchar)  
                    + ' select @idProjectOUT = SCOPE_IDENTITY()'  
  
  --print @idProjectNew  
  exec sp_executesql @sSQL, N'@idProjectOUT int output', @idProjectOUT = @idProjectNew output  
  --print @idProjectNew  

  select @bSetRecalcPriceLockToZero = d_iNum from Config where Name = 'bSetRecalcPriceLockToZero'  
  if @bSetRecalcPriceLockToZero = 1  
    update Project set bRecalcPriceLock = 0 where ID = @idProjectNew  -- при создании переделки цена на основной заказ может быть заблокирована, если хотим что бы в переделке цена пересчиытвалась из справочника, ставим 0  
  
  select @guidProjectNew = GUID from Project where ID = @idProjectNew  
  -- Копирование чертежа.  
  exec sp_PlotCopy @guidProjectSrc, @guidProjectNew  
  
  if @PInType = 6  
  begin  
    -- ProjectItem  
    declare curProjectItem cursor for  
    select ID from ProjectItem  
    where  
    idProject = @idProjectSrc and  
    nGlass    = @nGlass       and   
    nType     = 6  
        
      order by Num, ID -- забираем не только само стекло, но и обработки  
  end  
  else  
  begin  
    -- ProjectItem  
    -- Делаем через курсор, т.к нужно сверления привязать к нужному новому ProjectItem    
    declare curProjectItem cursor for  
    select ID from ProjectItem  
    where  
    idProject = @idProjectSrc and  
    (  
      (@idProjectItemSrc = 0 and @bFullTriplex = 0 or (nGlass = @nGlass and nGlassTriplex = @nGlassTriplex and nType in (5,8))) or  
      (@bFullTriplex = 1 and nGlass = @nGlass and nGlassTriplex > 0 and nType in (5,7,8))  
    )  
        
    order by Num, ID -- забираем не только само стекло, но и обработки  
  end  
  
  open curProjectItem  
  while 1 = 1  
  begin  
    fetch next from curProjectItem into @idProjectItemSrc  
    if @@FETCH_STATUS != 0  
      break  
  
    set @sSQL = 'insert into ProjectItem (idProject,guidProject,' + @sFieldListPI + ')'  
              + ' select ' + CAST(@idProjectNew   as varchar)  
              + ','''      + CAST(@guidProjectNew as varchar(38))  
              + ''','      + @sFieldListPI  
              + ' from ProjectItem'  
              + ' where ID = ' + CAST(@idProjectItemSrc as varchar)  
              + ' select @idProjectItemOUT = SCOPE_IDENTITY()'  
  
    exec sp_executesql @sSQL, N'@idProjectItemOUT int output', @idProjectItemOUT = @idProjectItemNew output  
    select @guidProjectItemNew = GUID from ProjectItem where ID = @idProjectItemNew  
  
    -- Drill сверления  
    set @sSQL = 'insert into Drill (idProjectItem, guidProjectItem,' + @sFieldListDrill + ')'  
              + ' select ' + CAST(@idProjectItemNew   as varchar)  
              + ','''      + CAST(@guidProjectItemNew as varchar(38))  
              + ''','      + @sFieldListDrill  
              + ' from Drill'  
              + ' where idProjectItem = ' + CAST(@idProjectItemSrc as varchar)  
    exec(@sSQL)  
  end  
  close curProjectItem  
  deallocate curProjectItem  
  
  insert into ProjectItemProcessing  
  (  
    idProject,  
    guidProject,  
    nGlassProjectItem,  
    idSectorManufact,  
    nOrderItemProcessing,  
-- Забыли поля а на них строятся и диалоги и отчеты  
    RequiredTime,  
    NumProject,  
    NumItem,  
    nCount,  
    NumProjectItem  
  )  
  select  
    @idProjectNew,  
    @guidProjectNew,  
    nGlassProjectItem,  
    idSectorManufact,  
    nOrderItemProcessing,  
    RequiredTime,  
    NumProject,  
    NumItem,  
    nCount,  
    NumProjectItem  
  from ProjectItemProcessing  
  where ProjectItemProcessing.idProject = @idProjectSrc  
  
  -- процессинги забыли  
  while @nCountItem <= @nCount  
  begin  
    insert into GlassProcessing  
    (  
      TimeProcessing,  
      idSectorManufact,  
      guidProjectItemProcessing,  
      GPNum,  
      guidProject  
    )  
    select  
      RequiredTime,  
      idSectorManufact,  
      GUID,  
      @nCountItem,  
      guidProject  
    from ProjectItemProcessing      where ProjectItemProcessing.guidProject = @guidProjectNew  
  
    set @nCountItem = @nCountItem + 1  
  end  
  
  set nocount off  
end  

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_RTB_ProjectCopy.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_SyncProjectDelivery.sql'
go

-- ============================================================
-- File: SP\sp_SyncProjectDelivery.sql
-- ============================================================
if OBJECT_ID('dbo.sp_SyncProjectDelivery', 'P') is not null
  drop procedure dbo.sp_SyncProjectDelivery
go

create procedure dbo.sp_SyncProjectDelivery
  @idTask        int,
  @PriceDelivery decimal(13, 2)
as
begin
  set nocount on
  set xact_abort on

  if isnull(@idTask, 0) <= 0
    return

  if @PriceDelivery is null or @PriceDelivery < 0
    set @PriceDelivery = 0

  declare
    @idProdDelivery int,
    @idProjectDelivery int,
    @DeliveryName      nvarchar(128),
    @NDS            decimal(9, 4),
    @SumNoNDS       decimal(13, 2),
    @SumNDS         decimal(13, 2),
    @OwnCourse      float

  select top 1
    @idProdDelivery = ID,
    @DeliveryName   = Name
  from Product
  where Type = 3
  order by ID

  if @idProdDelivery is null
    return

  if not exists(select 1 from Task where ID = @idTask)
    return

  select
    @NDS       = isnull(N.NDS, 0),
    @OwnCourse = case when isnull(T.OwnCourse, 0) = 0 then 1 else T.OwnCourse end
  from Task T
    left join NDS N on N.ID = T.idNDS
  where T.ID = @idTask

  set @SumNoNDS = round(@PriceDelivery / (1 + @NDS / 100), 2)
  set @SumNDS   = @PriceDelivery - @SumNoNDS

  begin transaction

  -- Удаляем дубли и старые строки доставки, созданные с другим ID товара.
  delete P
  from Project P
    inner join Product PD on PD.ID = P.idProd
  where P.idTask = @idTask
    and PD.Type = 3
    and P.ID <> isnull(
    (
      select min(P1.ID)
      from Project P1
        inner join Product PD1 on PD1.ID = P1.idProd
      where P1.idTask = @idTask
        and PD1.Type = 3
    ), 0)

  select
    @idProjectDelivery = min(P.ID)
  from Project P
    inner join Product PD on PD.ID = P.idProd
  where P.idTask = @idTask
    and PD.Type = 3

  -- Пустой новый заказ не превращаем в заказ, состоящий только из доставки.
  if @PriceDelivery = 0
     or not exists
     (
       select 1
       from Project P
       where P.idTask = @idTask
         and not exists
         (
           select 1
           from Product PD
           where PD.ID = P.idProd
             and PD.Type = 3
         )
     )
  begin
    delete P
    from Project P
      inner join Product PD on PD.ID = P.idProd
    where P.idTask = @idTask
      and PD.Type = 3

    commit transaction
    return
  end

  if @idProjectDelivery is not null
  begin
    update Project
    set
      idProd               = @idProdDelivery,
      Num                  = 0,
      nCount               = 1,
      Area                 = 0,
      GPName               = @DeliveryName,
      Price                = @PriceDelivery,
      PriceByM             = @PriceDelivery,
      PriceNoNDS           = @SumNoNDS,
      PriceNDS             = @PriceDelivery,
      SumNoNDS             = @SumNoNDS,
      SumNDS               = @SumNDS,
      SumWithNDS           = @PriceDelivery,
      PriceValute          = round(@PriceDelivery * @OwnCourse, 2),
      PriceS               = 0,
      PriceCoef            = 1,
      PriceOperation       = 0,
      Rebate               = 0,
      RebateCoef           = 1,
      IsPriceByCount       = 1,
      bRecalcPriceLock     = 1,
      PriceDelivUnitNoNDS  = 0,
      PriceDelivSumNDS     = 0,
      PriceDelivSumWithNDS = 0,
      SumWithNDS_Discount  = 0,
      SumNoNDS_Discount    = 0,
      SumNDS_Discount      = 0
    where ID = @idProjectDelivery
  end
  else
  begin
    insert into Project
    (
      idProd, idTask, nCount, GPName,
      Price, PriceByM, PriceNoNDS, PriceNDS,
      SumNoNDS, SumNDS, SumWithNDS, PriceValute,
      PriceCoef, RebateCoef, IsPriceByCount, bRecalcPriceLock
    )
    values
    (
      @idProdDelivery, @idTask, 1, @DeliveryName,
      @PriceDelivery, @PriceDelivery, @SumNoNDS, @PriceDelivery,
      @SumNoNDS, @SumNDS, @PriceDelivery, round(@PriceDelivery * @OwnCourse, 2),
      1, 1, 1, 1
    )
  end

  commit transaction
end
go


go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_SyncProjectDelivery.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_ToggleClientLock.sql'
go

-- ============================================================
-- File: SP\sp_ToggleClientLock.sql
-- ============================================================
create or alter procedure dbo.sp_ToggleClientLock
    @idClient int
as
begin
    set nocount on
    set xact_abort on

    declare @currentType int
    declare @oldTypeBeforeLock int

    begin try
        begin tran

        select
            @currentType = Type,
            @oldTypeBeforeLock = oldTypeBeforeLock
        from dbo.Client with (updlock, holdlock)
        where ID = @idClient

        if @currentType is null
            throw 51000, N'Клиент не найден', 1

        if @currentType = 9
        begin
            if @oldTypeBeforeLock is null
                or @oldTypeBeforeLock in (0, 9)
                throw 51001, N'Невозможно восстановить исходный тип клиента', 1

            update dbo.Client
            set Type = @oldTypeBeforeLock,
                oldTypeBeforeLock = null
            where ID = @idClient
        end
        else
        begin
            -- Блокировать разрешено только обычных клиентов
            if @currentType <> 4
                throw 51002, N'Блокировать можно только клиента с типом 4', 1

            update dbo.Client
            set oldTypeBeforeLock = Type,
                Type = 9
            where ID = @idClient
        end

        commit tran
    end try
    begin catch
        if @@trancount > 0
            rollback tran

        throw
    end catch
end
go


go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_ToggleClientLock.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_TTN_Task_MXG_Multi.sql'
go

-- ============================================================
-- File: SP\sp_TTN_Task_MXG_Multi.sql
-- ============================================================
if object_id('dbo.sp_TTN_Task_MXG_Multi', 'P') is not null
  drop procedure dbo.sp_TTN_Task_MXG_Multi
go

create procedure dbo.sp_TTN_Task_MXG_Multi
  @idShip  int,          -- оставлен для совместимости, пока не используется
  @idTasks varchar(max)  -- пример: '22042,22043,22044'
as
begin
  set nocount on

  ---------------------------------------------------------------------------
  -- Разбираем список заказов
  ---------------------------------------------------------------------------
  create table #SelectedTasks
  (
    idTask int not null primary key
  )

  declare
    @TaskList varchar(max),
    @Position int,
    @TaskIDText varchar(50),
    @TaskID int

  set @TaskList = replace(replace(isNull(@idTasks, ''), ';', ','), ' ', '') + ','

  while len(@TaskList) > 0
  begin
    set @Position = charindex(',', @TaskList)

    if @Position = 0
      break

    set @TaskIDText = left(@TaskList, @Position - 1)
    set @TaskList = substring(@TaskList, @Position + 1, len(@TaskList))

    if isNull(@TaskIDText, '') <> ''
    begin
      if @TaskIDText like '%[^0-9]%'
      begin
        raiserror('В списке заказов (idTask) обнаружено некорректное значение: %s', 16, 1, @TaskIDText)
        return
      end

      set @TaskID = cast(@TaskIDText as int)

      if not exists
      (
        select 1
        from #SelectedTasks
        where idTask = @TaskID
      )
      begin
        insert into #SelectedTasks(idTask)
        values(@TaskID)
      end
    end
  end

  if not exists(select 1 from #SelectedTasks)
  begin
    raiserror('Не передано ни одного заказа', 16, 1)
    return
  end

  ---------------------------------------------------------------------------
  -- Основные данные
  ---------------------------------------------------------------------------
  select
    isNull(T.NumCalcFact, '') as TN_Num,
    DSD.AddTo_NumInvoice,
    T.ID as idTask,
    T.idClient,
    T.Date as DateCreate,
    T.DateComplite as DateShiping,
    T.AccountNum,

    -- Продавец
    isNull(S.Name, '') as SellerNameShort,
    isNull(S.NameFull, S.Name) as SellerName,
    S.AdressSubDiv as SellerAddress,
    S.Tel as SellerTel,
    S.ShiperName as SellerShiperName,
    S.UNN as SellerUNN,
    S.OKPO as SellerOKPO,
    CB_S.RS as SellerRS,
    BK_S.Name as SellerBank,
    CB_S.KS as SellerKS,

    -- Клиент
    isNull(C.NameFull, C.Name) as ClientName,
    isNull(C.Adress, '') as ClientAddress,
    C.Tel as ClientTel,
    C.ShiperName as ClientShiperName,
    C.UNN as ClientUNN,

    case
      when T.AddressDelivery is not null
       and T.AddressDelivery <> ''
        then T.AddressDelivery

      when DAC.Name is not null
       and DAC.Name <> ''
        then DAC.Name

      when CSG.AdressSubDiv is not null
       and CSG.AdressSubDiv <> ''
        then CSG.AdressSubDiv

      when CSG.Adress is not null
       and CSG.Adress <> ''
        then CSG.Adress

      else null
    end as ClientAddressDelivery,

    -- Грузоотправитель
    isNull(SHP.NameFull, SHP.Name) as ShiperName,
    isNull(DSD.Address, '') as ShiperAddress,
    isNull(DSD_Ship.Address, '') as SubDivisionAddress_Ship,
    SHP.Tel as ShiperTel,
    SHP.ShiperName as ShiperShiperName,
    SHP.Name as ShiperNameSmall,

    -- Грузополучатель
    isNull(CSG.NameFull, CSG.Name) as ConsigneeName,
    isNull(DAC.Name, CSG.AdressSubDiv) as ConsigneeAddress,
    CSG.Tel as ConsigneeTel,

    P.CamCount,

    case P.CamCount
      when 1 then 'Стеклопакет однокамерный'
      when 2 then 'Стеклопакет двухкамерный'
      else        'Стекло в нарезку'
    end as ProductionName,

    count(*) as nCount,
    sum(P.Mass) as SumMass,
    T.Area as TotalArea,

    sum
    (
      P.PriceNoNDS * NDS.NDS / 100.0 +
      P.PriceNoNDS
    ) as PriceWithNDS,

    U.ManagerName as TTN_SignatureName,

    isNull
    (
      SLA.Address,
      isNull(S.Adress, '')
    ) as Address,

    isNull(Autor.ManagerName, UT.ManagerName) as TaskAutor,
    isNull(Autor.Tel, UT.Tel) as AutorTel,

    USA.InvoiceResponsName_1,
    USA.InvoiceOrderPost_1,
    USA.InvoiceOrderNum_1,
    USA.InvoiceOrderDate_1,

    USA.InvoiceResponsName_2,
    USA.InvoiceOrderPost_2,
    USA.InvoiceOrderNum_2,
    USA.InvoiceOrderDate_2,

    USA.InvoiceResponsName_3,
    USA.InvoiceOrderPost_3,
    USA.InvoiceOrderNum_3,
    USA.InvoiceOrderDate_3,

    USA.InvoiceResponsName_4,
    USA.InvoiceOrderPost_4,
    USA.InvoiceOrderNum_4,
    USA.InvoiceOrderDate_4,

    DSD.Tel as DepotSubDivisionTel

  into #tmp

  from BarCode B
    left join Transport TR on TR.ID = B.idTransport
    inner join Project P on P.ID = B.idProject
    inner join Task T on T.ID = P.idTask
    inner join #SelectedTasks ST on ST.idTask = T.ID
    inner join Product PD on PD.ID = P.idProd
    left join Ship SH on SH.ID = TR.idShip
    left join NDS on NDS.ID = T.idNDS
    left join Client C on C.ID = T.idClient
    left join DeliveryAddress DAC on DAC.ID = T.idDeliveryAddress
    left join Client S on S.ID = T.idSeller
    left join ClientBank CB_S on CB_S.ID = T.idClientBank_Seller
    left join Bank BK_S on BK_S.ID = CB_S.idBank
    left join Client SHP on SHP.ID = T.idShipper
    left join Client CSG on CSG.ID = T.idConsignee
    left join DepotSubDivision DSD on DSD.ID = T.idDepotSubDivision
    left join DepotSubDivision DSD_Ship on DSD_Ship.ID = T.idDepotSubDivision_Shipper
    outer apply
    (
      select top 1
        USAA.InvoiceResponsName_1,
        USAA.InvoiceOrderPost_1,
        USAA.InvoiceOrderNum_1,
        USAA.InvoiceOrderDate_1,

        USAA.InvoiceResponsName_2,
        USAA.InvoiceOrderPost_2,
        USAA.InvoiceOrderNum_2,
        USAA.InvoiceOrderDate_2,

        USAA.InvoiceResponsName_3,
        USAA.InvoiceOrderPost_3,
        USAA.InvoiceOrderNum_3,
        USAA.InvoiceOrderDate_3,

        USAA.InvoiceResponsName_4,
        USAA.InvoiceOrderPost_4,
        USAA.InvoiceOrderNum_4,
        USAA.InvoiceOrderDate_4

      from UsersSignAutority USAA

      where
        USAA.guidDepotSubDivision = DSD.GUID
        and T.DateComplite >= USAA.DateBegin
        and
        (
          T.DateComplite <= USAA.DateEnd
          or USAA.DateEnd is null
        )
    ) USA

    left join Users U on U.ID = TR.idUsers
    left join Users UT on UT.ID = T.idUsers
    left join Users Autor on Autor.ID = C.idUsers_PrimaryManager
    left join Config CF on CF.Name = 'FormatTypeOfGPName'
    left join ClientLegalAddress SLA on SLA.idClient = T.idSeller
                                 and T.DateComplite >= SLA.DateBegin
     and
     (
       T.DateComplite <= SLA.DateEnd
       or SLA.DateEnd is null
     )
  where PD.Type in (1, 2)
  group by
    TR.Num,
    T.NumCalcFact,
    T.ID,
    T.idClient,
    T.Date,
    SH.Date,
    T.DateComplite,
    T.AccountNum,

    S.Name,
    isNull(S.NameFull, S.Name),
    S.AdressSubDiv,
    S.Tel,
    S.ShiperName,
    S.UNN,
    S.OKPO,

    CB_S.RS,
    BK_S.Name,
    CB_S.KS,

    isNull(C.NameFull, C.Name),
    isNull(C.Adress, ''),
    C.Tel,
    C.ShiperName,
    C.UNN,

    CSG.Adress,
    CSG.AdressSubDiv,
    DAC.Name,
    T.AddressDelivery,

    isNull(SHP.NameFull, SHP.Name),
    SHP.AdressSubDiv,
    SHP.Tel,
    SHP.ShiperName,
    SHP.Name,

    isNull(CSG.NameFull, CSG.Name),
    isNull(DAC.Name, CSG.AdressSubDiv),
    CSG.Tel,

    T.Area,
    P.CamCount,
    U.ManagerName,

    isNull(Autor.ManagerName, UT.ManagerName),
    isNull(Autor.Tel, UT.Tel),

    NDS.NDS,

    isNull(SLA.Address, isNull(S.Adress, '')),

    DSD.AddTo_NumInvoice,

    USA.InvoiceResponsName_1,
    USA.InvoiceOrderPost_1,
    USA.InvoiceOrderNum_1,
    USA.InvoiceOrderDate_1,

    USA.InvoiceResponsName_2,
    USA.InvoiceOrderPost_2,
    USA.InvoiceOrderNum_2,
    USA.InvoiceOrderDate_2,

    USA.InvoiceResponsName_3,
    USA.InvoiceOrderPost_3,
    USA.InvoiceOrderNum_3,
    USA.InvoiceOrderDate_3,

    USA.InvoiceResponsName_4,
    USA.InvoiceOrderPost_4,
    USA.InvoiceOrderNum_4,
    USA.InvoiceOrderDate_4,

    DSD.Tel,
    isNull(DSD.Address, ''),
    isNull(DSD_Ship.Address, '')

  ---------------------------------------------------------------------------
  -- Список позиций отдельно для каждого заказа
  ---------------------------------------------------------------------------
  create table #ProductPositions
  (
    idTask int,
    ProductDescription varchar(max) collate Cyrillic_General_CI_AS
  )

  declare
    @idTask_Cur int,
    @productDesc varchar(max)

  declare curProductPositions cursor local fast_forward for
    select distinct idTask
    from #tmp
    order by idTask

  open curProductPositions

  fetch next from curProductPositions into @idTask_Cur

  while @@fetch_status = 0
  begin
    set @productDesc = null

    select
      @productDesc =
        coalesce(@productDesc + '; ', '') +
        case
          when P.CamCount = 0 then 'Стекло '
          else 'Стеклопакет '
        end +
        P.GPName + ' ' +
        ltrim(str(P.Width)) + ' x ' +
        ltrim(str(P.Height)) +

        case
          when P.bShpros <> 0
            then
              ' ' +
              dbo.f_GetGPRasInfo(P.ID, P.bShpros) +
              ' ' +
              ltrim
              (
                str
                (
                  (
                    select sum(RS.LengReal)
                    from RasShrink RS
                    where RS.idProject = P.ID
                  )
                )
              ) +
              'мм'
          else ''
        end +

        ', ' +
        ltrim(str(P.nCount)) +
        ' шт.'

    from Project P

    where P.idTask = @idTask_Cur

    order by P.ID

    insert into #ProductPositions
    (
      idTask,
      ProductDescription
    )
    values
    (
      @idTask_Cur,
      @productDesc
    )

    fetch next from curProductPositions into @idTask_Cur
  end

  close curProductPositions
  deallocate curProductPositions

  ---------------------------------------------------------------------------
  -- Общее наименование продукции для каждого заказа
  ---------------------------------------------------------------------------
  create table #TaskProp
  (
    idTask int,
    ProductionName varchar(128) collate Cyrillic_General_CI_AS
  )

  declare @sProductionName varchar(128)

  declare curTask cursor local fast_forward for
    select distinct idTask
    from #tmp
    order by idTask

  open curTask

  fetch next from curTask into @idTask_Cur

  while @@fetch_status = 0
  begin
    set @sProductionName = ''

    select
      @sProductionName =
        @sProductionName + ', ' + ProductionName

    from
    (
      select distinct
        ProductionName,
        CamCount

      from #tmp

      where idTask = @idTask_Cur
    ) X

    order by CamCount

    if len(@sProductionName) > 1
    begin
      set @sProductionName =
        right
        (
          rtrim(@sProductionName),
          len(rtrim(@sProductionName)) - 1
        )
    end

    insert into #TaskProp
    (
      idTask,
      ProductionName
    )
    values
    (
      @idTask_Cur,
      @sProductionName
    )

    fetch next from curTask into @idTask_Cur
  end

  close curTask
  deallocate curTask

  ---------------------------------------------------------------------------
  -- Итог отчёта
  ---------------------------------------------------------------------------
  select
    TN_Num,
    AddTo_NumInvoice,

    T.idTask,
    T.idClient,

    DateCreate,
    DateShiping,
    AccountNum,

    SellerNameShort,
    SellerName,
    SellerAddress,
    SellerTel,
    SellerShiperName,
    SellerUNN,
    SellerOKPO,
    SellerRS,
    SellerBank,
    SellerKS,

    ClientName,
    ClientAddress,
    ClientTel,
    ClientShiperName,
    ClientAddressDelivery,
    ClientUNN,

    ShiperName,
    ShiperAddress,
    SubDivisionAddress_Ship,
    ShiperTel,
    ShiperShiperName,
    ShiperNameSmall,

    ConsigneeName,
    ConsigneeAddress,
    ConsigneeTel,

    TP.ProductionName,
    PP.ProductDescription as ProductPositions,

    sum(nCount) as nCount,
    sum(SumMass) as SumMass,

    TotalArea,

    sum(PriceWithNDS) as PriceWithNDS,

    TTN_SignatureName,
    TaskAutor,
    AutorTel,

    dbo.RubPhrase
    (
      sum(PriceWithNDS)
    ) as PricePhrase,

    dbo.MassPhrase
    (
      round(sum(SumMass), 0),
      0
    ) as MassPhraseTonn,

    dbo.MassPhrase
    (
      round(sum(SumMass * 1000), 0),
      1
    ) as MassPhraseKg,

    replace
    (
      dbo.MassPhrase
      (
        round(sum(SumMass), 0) * 1000,
        1
      ),
      ' 0 г',
      ''
    ) as MassPhraseKgOnly,

    Address,

    InvoiceResponsName_1,
    InvoiceOrderPost_1,
    InvoiceOrderNum_1,
    InvoiceOrderDate_1,

    InvoiceResponsName_2,
    InvoiceOrderPost_2,
    InvoiceOrderNum_2,
    InvoiceOrderDate_2,

    InvoiceResponsName_3,
    InvoiceOrderPost_3,
    InvoiceOrderNum_3,
    InvoiceOrderDate_3,

    InvoiceResponsName_4,
    InvoiceOrderPost_4,
    InvoiceOrderNum_4,
    InvoiceOrderDate_4,

    DepotSubDivisionTel

  from #tmp T
    inner join #TaskProp TP on TP.idTask = T.idTask
    left join #ProductPositions PP on PP.idTask = T.idTask

  group by
    TN_Num,
    AddTo_NumInvoice,

    T.idTask,
    T.idClient,

    DateCreate,
    DateShiping,
    AccountNum,

    SellerNameShort,
    SellerName,
    SellerAddress,
    SellerTel,
    SellerShiperName,
    SellerUNN,
    SellerOKPO,
    SellerRS,
    SellerBank,
    SellerKS,

    ClientName,
    ClientAddress,
    ClientTel,
    ClientShiperName,
    ClientAddressDelivery,
    ClientUNN,

    ShiperName,
    ShiperAddress,
    SubDivisionAddress_Ship,
    ShiperTel,
    ShiperShiperName,
    ShiperNameSmall,

    ConsigneeName,
    ConsigneeAddress,
    ConsigneeTel,

    TP.ProductionName,
    PP.ProductDescription,

    TotalArea,

    TTN_SignatureName,
    TaskAutor,
    AutorTel,
    Address,

    InvoiceResponsName_1,
    InvoiceOrderPost_1,
    InvoiceOrderNum_1,
    InvoiceOrderDate_1,

    InvoiceResponsName_2,
    InvoiceOrderPost_2,
    InvoiceOrderNum_2,
    InvoiceOrderDate_2,

    InvoiceResponsName_3,
    InvoiceOrderPost_3,
    InvoiceOrderNum_3,
    InvoiceOrderDate_3,

    InvoiceResponsName_4,
    InvoiceOrderPost_4,
    InvoiceOrderNum_4,
    InvoiceOrderDate_4,

    DepotSubDivisionTel

  order by
    T.idTask

  drop table #TaskProp
  drop table #tmp
  drop table #ProductPositions
  drop table #SelectedTasks

  set nocount off
end
go

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_TTN_Task_MXG_Multi.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_UPD_Task_XLS_Izolux.sql'
go

-- ============================================================
-- File: SP\sp_UPD_Task_XLS_Izolux.sql
-- ============================================================
if object_id('dbo.sp_UPD_Task_XLS_Izolux', 'P') is not null
  drop procedure dbo.sp_UPD_Task_XLS_Izolux
go

-- Копия sp_UPD_Task_XLS_Peresvet версия для пересвета приведенная к версии 5.03  
  
-- Для распечатки счетов-фактур, накладных и т.п. только на отгружаемую часть.  
-- Для экспорта в XLS\XML  
-- Алгоритм, считаем данные по позициям в следующем порядке:  
-- 1. Сумма НДС     = Сумма с НДС * 20 / 120  
-- 2. Сумма без НДС = Сумма с НДС - Сумма НДС  
-- 3. Сумма с НДС   = Сумма без НДС * 120 / 100  
-- 4. Сумма НДС     = Сумма с НДС - Сумма без НДС  
--  
--  
create procedure dbo.sp_UPD_Task_XLS_Izolux @idTask int,   
                                            @idUserSignAuthority int,  
                                            @bOtherProduction int = 0,   
                                            @bCalcNDS  int = 1  
as  
begin  
  set nocount on  
  
  create table #Temp  
  (  
    forCount              int,  
    idTask                int,  
    ProjectNum            int,  
    idTaskType            int,  
    TaskNum               varchar(150) collate Cyrillic_General_CI_AS,  
    AccountNum            varchar(150) collate Cyrillic_General_CI_AS,  
    ForAccountNum         varchar(150) collate Cyrillic_General_CI_AS,  
    A_NumCalcFact         varchar(150) collate Cyrillic_General_CI_AS,  
    DatePayDoc            datetime,  
    TaskDate              datetime,  
    TaskGUID              uniqueidentifier,   
    TotalArea             float,  
    ClientNum             varchar(100) collate Cyrillic_General_CI_AS,  
    NumCalcFact           varchar(150) collate Cyrillic_General_CI_AS,  
    NumCalcFact_Dealer    varchar(150) collate Cyrillic_General_CI_AS,  
    ForNumCalcFact        varchar(150) collate Cyrillic_General_CI_AS,  
    ForNumCalcFact_Dealer varchar(150) collate Cyrillic_General_CI_AS,  
    DateComplete          datetime,  
    Komission             varchar(250) collate Cyrillic_General_CI_AS,  
    ClientName            varchar(255) collate Cyrillic_General_CI_AS,  
    ClientNameFull        varchar(255) collate Cyrillic_General_CI_AS,  
    ClientAdress          varchar(255) collate Cyrillic_General_CI_AS,  
    ClientAdressSubDiv    varchar(255) collate Cyrillic_General_CI_AS,  
    --AdressSubDiv        varchar(255) collate Cyrillic_General_CI_AS,  
    ClientTel             varchar(150) collate Cyrillic_General_CI_AS,  
    ClientOKPO            varchar(100) collate Cyrillic_General_CI_AS,  
    ClientUNN             varchar(20)  collate Cyrillic_General_CI_AS,  
    ClientKPP             varchar(50)  collate Cyrillic_General_CI_AS,  
    ClientKS              varchar(32)  collate Cyrillic_General_CI_AS,  
    ClientBIC             varchar(32)  collate Cyrillic_General_CI_AS,  
    ClientOKOHX           varchar(100) collate Cyrillic_General_CI_AS,  
    ClientRS              varchar(32)  collate Cyrillic_General_CI_AS,  
    ClientBank            varchar(255) collate Cyrillic_General_CI_AS,  
    ClientChiefName       varchar(64)  collate Cyrillic_General_CI_AS,  
    ClientAccountantName  varchar(64)  collate Cyrillic_General_CI_AS,  
    ClientSendEmailName   varchar(64)  collate Cyrillic_General_CI_AS,  
    ClientEmail           varchar(256) collate Cyrillic_General_CI_AS,  
    ClientCargoReciever   varchar(255) collate Cyrillic_General_CI_AS,  
    bGPNameClientToCSV    bit,  
      
    SellerName            varchar(255) collate Cyrillic_General_CI_AS,  
    SellerNameFull        varchar(255) collate Cyrillic_General_CI_AS,  
    SellerAlternativeName varchar(255) collate Cyrillic_General_CI_AS,  
    SellerUNN             varchar(20)  collate Cyrillic_General_CI_AS,  
    SellerAdress          varchar(255) collate Cyrillic_General_CI_AS,  
    SellerRS              varchar(32)  collate Cyrillic_General_CI_AS,  
    SellerBank            varchar(255) collate Cyrillic_General_CI_AS,  
    SellerTel             varchar(150) collate Cyrillic_General_CI_AS,  
    SellerFax             varchar(150) collate Cyrillic_General_CI_AS,  
    SellerEMail           varchar(50)  collate Cyrillic_General_CI_AS,  
    SellerSite            varchar(50)  collate Cyrillic_General_CI_AS,  
    SellerOKOHX           varchar(100) collate Cyrillic_General_CI_AS,  
    SellerOKPO            varchar(100) collate Cyrillic_General_CI_AS,  
    SellerOGRN            varchar(64)  collate Cyrillic_General_CI_AS,  
    SellerKS              varchar(32)  collate Cyrillic_General_CI_AS,  
    SellerBIC             varchar(32)  collate Cyrillic_General_CI_AS,  
    SellerKPP             varchar(50)  collate Cyrillic_General_CI_AS,  
    SellerAccountantName  varchar(64)  collate Cyrillic_General_CI_AS,  
    SellerChiefName       varchar(64)  collate Cyrillic_General_CI_AS,  
    SellerRealAccountantName   varchar(64)  collate Cyrillic_General_CI_AS,  
    SellerRealChiefName        varchar(64)  collate Cyrillic_General_CI_AS,  
    SellerCertificateNDS       varchar(255) collate Cyrillic_General_CI_AS,  
    ShipperName                varchar(255) collate Cyrillic_General_CI_AS,  
    ShipperAdress              varchar(255) collate Cyrillic_General_CI_AS,  
    ShipperAdressSubDiv        varchar(255) collate Cyrillic_General_CI_AS,  
    ShipperChiefName           varchar(255) collate Cyrillic_General_CI_AS,  
    -- Тех.компания  
    TechCompanyName            varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyNameFull        varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyAlternativeName varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyUNN             varchar(20)  collate Cyrillic_General_CI_AS,  
    TechCompanyCity            varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyAdress          varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyAdressSubDiv    varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyRS              varchar(32)  collate Cyrillic_General_CI_AS,  
    TechCompanyBank            varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyTel             varchar(150) collate Cyrillic_General_CI_AS,  
    TechCompanyFax             varchar(150) collate Cyrillic_General_CI_AS,  
    TechCompanyEMail           varchar(50)  collate Cyrillic_General_CI_AS,  
    TechCompanySite            varchar(50)  collate Cyrillic_General_CI_AS,  
    TechCompanyOKOHX           varchar(100) collate Cyrillic_General_CI_AS,  
    TechCompanyOKPO            varchar(100) collate Cyrillic_General_CI_AS,  
    TechCompanyOGRN            varchar(64)  collate Cyrillic_General_CI_AS,  
    TechCompanyKS              varchar(32)  collate Cyrillic_General_CI_AS,  
    TechCompanyBIC             varchar(32)  collate Cyrillic_General_CI_AS,  
    TechCompanyKPP             varchar(50)  collate Cyrillic_General_CI_AS,  
    TechCompanyAccountantName  varchar(64)  collate Cyrillic_General_CI_AS,  
    TechCompanyChiefName       varchar(64)  collate Cyrillic_General_CI_AS,  
  
    ShiperName         varchar(128) collate Cyrillic_General_CI_AS,  
    SubDivisionAddress varchar(255) collate Cyrillic_General_CI_AS,  
    SubDivisionAddress_Ship varchar(255) collate Cyrillic_General_CI_AS,  
    SellerCountry      varchar(255) collate Cyrillic_General_CI_AS,  
    ConsigneeName      varchar(255) collate Cyrillic_General_CI_AS,  
    ConsigneeNameFull  varchar(255) collate Cyrillic_General_CI_AS,  
    ConsigneeAdress    varchar(255) collate Cyrillic_General_CI_AS,  
    ConsigneeAdressSubDiv varchar(255) collate Cyrillic_General_CI_AS,  
    ConsigneeUNN       varchar(20)  collate Cyrillic_General_CI_AS,  
    PriceS         decimal(13, 2),  
    PriceM2WithNDS decimal(13, 2),  
    PriceOfUnit    decimal(13, 2),                         -- Цена без НДС  
    --PriceWithNDS   decimal(13, 2),                         -- Сумма по позиции с НДС  
    --NDS            decimal(13, 2),  
    --SumNoNDS       decimal(13, 2),                         -- Сумма без НДС  
    PriceNDS       decimal(13, 2),  
    bShpros        bit,  
    Mass           float,  
    MassSum        float,  
    Unit           varchar(5) collate Cyrillic_General_CI_AS,  
    Tax_rate       varchar(7) collate Cyrillic_General_CI_AS,  
    nCount         int,  
    nCountPos      int,  
    nCountArea     float,                                     -- Количество / площадь по накладной в зависимости от вида измерения позиции накладной  
    GPName         varchar(128) collate Cyrillic_General_CI_AS,  
    GPName_Common  varchar(128) collate Cyrillic_General_CI_AS,  
    GPNameClient   varchar(128) collate Cyrillic_General_CI_AS,  
    GPNameEng      varchar(128) collate Cyrillic_General_CI_AS,  
    Width          varchar(  5) collate Cyrillic_General_CI_AS,  
    Height         varchar(  5) collate Cyrillic_General_CI_AS,  
    Area float,  
    IsPriceByCount bit,  
    CamCountStr varchar(3) collate Cyrillic_General_CI_AS,  
    Name varchar(32) collate Cyrillic_General_CI_AS,  
    Pricekvm decimal(13, 2),  
    Thickness varchar(3) collate Cyrillic_General_CI_AS,  
    Commentary varchar(255) collate Cyrillic_General_CI_AS,  
    ProductName varchar(50) collate Cyrillic_General_CI_AS,  
    DepotName varchar(100) collate Cyrillic_General_CI_AS,  
    DepotSubDivisionTel varchar(150) collate Cyrillic_General_CI_AS,  
    ManagerName varchar(50) collate Cyrillic_General_CI_AS,  
    SubDivisionManagerName varchar(50) collate Cyrillic_General_CI_AS,  
  
    SubDivisionKPP  varchar(50) collate Cyrillic_General_CI_AS,  
  
    AddTo_NumInvoice       varchar(16) collate Cyrillic_General_CI_AS,  
    OrderToSign            varchar(128) collate Cyrillic_General_CI_AS,  
    CurSaldo float,  
    sign_CurSaldo float,  
    Code    varchar(11)  collate Cyrillic_General_CI_AS,   -- STIS 2015-09-11 c 9 на 11  
    Manager varchar(128) collate Cyrillic_General_CI_AS,  
    Tel     varchar(64)  collate Cyrillic_General_CI_AS,  
    CamCount tinyint,  
    idShip int,  
    HeaderTN varchar(512) collate Cyrillic_General_CI_AS,  
    Signature_ShiperPost varchar(64) collate Cyrillic_General_CI_AS,  
    ProductType int,  
    ContractName varchar(128) collate Cyrillic_General_CI_AS,  
    ContractNum  varchar(32)  collate Cyrillic_General_CI_AS,  
    ContractDate datetime,  
    CommentClient varchar(128) collate Cyrillic_General_CI_AS,  
    NumInvoice    varchar(50)  collate Cyrillic_General_CI_AS,  
    TransportDate datetime,  
    RasInfoText varchar(128) collate Cyrillic_General_CI_AS,  
    RasLength float,  
    Unit_Code_OKEI varchar(50) collate Cyrillic_General_CI_AS,  
    PriceNoNDS decimal(13, 2),  
    TaskCommentary varchar(255) collate Cyrillic_General_CI_AS,  
  
    CarDriver            varchar(255) collate Cyrillic_General_CI_AS,  
    CarName              varchar(255) collate Cyrillic_General_CI_AS,  
    CarGosNumber         varchar(255) collate Cyrillic_General_CI_AS,  
    CarLicense           varchar(255) collate Cyrillic_General_CI_AS,  
    TaskAutor            varchar(255) collate Cyrillic_General_CI_AS,  
    idDepotSubDivision   int,  
    idProject            int,  
    TransportPosNum      int,  
  
    AdressSubDiv         varchar(255) collate Cyrillic_General_CI_AS,  
    SubDivCountry        varchar(255) collate Cyrillic_General_CI_AS,  
    ClientCountry        varchar(255) collate Cyrillic_General_CI_AS,  
    idDefaultAdress      int,  
    SumNDS               decimal(18, 2),    
    TaskSumNoNDS         decimal(18, 2),  
    Price                decimal(18, 2)  
  )  
  
  declare @idNDSTask  int,  
          @Tax_rate   int,  
          @DateSearch datetime  
  
  select @DateSearch = DateComplite, @idNDSTask = idNDS from Task where ID = @idTask  
  
  -- Берем по ID а не дате  
  select @Tax_rate = NDS from NDS where ID = @idNDSTask   
  set @Tax_rate = isnull(@Tax_rate, 22) -- 01.01.2026 стало 22% так что по умолчанию выбираем именно это значение  
  
  -- Загрузим все СП, которые лежат в отгрузке.  
  insert into #Temp  
  select  
    1                       as forCount,  
    T.ID                    as idTask,  
    P.Num                   as ProjectNum,  
    IsNull(T.idTaskType, 1) as idTaskType,  
    T.Num                   as TaskNum,  
    T.AccountNum,  
    T.ForAccountNum,  
    T.A_NumCalcFact,  
    T.DatePayDoc,  
    T.Date                  as TaskDate,  
    T.GUID                  as TaskGUID,  
    T.Area                  as TotalArea,  
  
    IsNull(T.ClientNum, '') as ClientNum,  
    IsNull(T.NumCalcFact, '') as NumCalcFact,  
  
    IsNull(T.NumCalcFact_Dealer, '') as NumCalcFact_Dealer,  
  
    --T.DateComplite as DateComplete,  
    case when Len(IsNull(T.ForAccountNum, '')) > 0  
         then ( select top 1  
                  case when Len(IsNull(Transport.Num, '')) > 0  
                       then IsNull(Transport.Num, '')  
                       else IsNull(Task.NumCalcFact, '') end  
                from Transport  
                  inner join BarCode on BarCode.idTransport = Transport.ID  
                  inner join Project on Project.ID          = BarCode.idProject  
                  inner join Task    on Task.ID             = Project.idTask  
                where Task.AccountNum = T.ForAccountNum  
              )  
         else '' end as ForNumCalcFact,  
    case when Len(IsNull(T.ForAccountNum, '')) > 0  
         then ( select top 1  
                  case when Len(IsNull(Transport.Num_Dealer, '')) > 0  
                       then IsNull(Transport.Num_Dealer, '')  
                       else IsNull(Task.NumCalcFact_Dealer, '') end  
                from Transport  
                  inner join BarCode on BarCode.idTransport = Transport.ID  
                  inner join Project on Project.ID          = BarCode.idProject  
                  inner join Task    on Task.ID             = Project.idTask  
                where Task.AccountNum = T.ForAccountNum  
              )  
         else '' end as ForNumCalcFact_Dealer,  
    T.DateComplite             as DateComplete,  
    IsNull(T.Komission, '')    as Komission,  
    IsNull(C.Name, '')         as ClientName,  
    IsNull(C.NameFull, IsNull(C.Name, '')) as ClientNameFull,  
    --isnull(C.NameFull, '')     as ClientNameFull,  
    IsNull(C.Adress, '')       as ClientAdress,  
    isnull(C.AdressSubDiv, '') as ClientAdressSubDiv,  
    IsNull(C.Tel, '')          as ClientTel,  
    IsNull(C.OKPO, '')         as ClientOKPO,  
    IsNull(C.UNN, '') as ClientUNN,  
    IsNull(C.KPP, '') as ClientKPP,  
    IsNull(CB_C.KS, '') as ClientKS,  
    IsNull(BK_C.BIC, '') as ClientBIC,  
    IsNull(C.OKOHX, '') as ClientOKOHX,  
    IsNull(CB_C.RS, '') as ClientRS,  
    IsNull(BK_C.Name, '') as ClientBank,  
    case   
        when charindex('ИП', IsNull(C.Name, '')) > 0   
             or charindex('ИНДИВИДУАЛЬНЫЙ ПРЕДПРИНИМАТЕЛЬ', upper(IsNull(C.Name, ''))) > 0  
        then ltrim(replace(replace(replace(  
                ltrim(IsNull(C.Name, '')),   
                'ИНДИВИДУАЛЬНЫЙ ПРЕДПРИНИМАТЕЛЬ ', ''  
            ), 'ИП ', ''), 'ИП', ''))  
        else IsNull(C.ChiefName, '')  -- Или ФИО руководителя для юр. лиц  
    end as ClientChiefName,  
    IsNull(C.AccountantName, '')  as ClientAccountantName,  
    IsNull(C.SendEmailName, '')  as ClientSendEmailName,      
    IsNull(C.eMail, '') as ClientEmail,    
    IsNull(C.CargoReciever, '') as ClientCargoReciever,    
    C.bGPNameClientToCSV,  
      
    IsNull(S.Name, '') as SellerName,  
    IsNull(S.NameFull, '') as SellerNameFull,  
    IsNull(S.AlternativeName, '') as SellerAlternativeName,  
    IsNull(S.UNN, '') as SellerUNN,  
    IsNull(S.Adress, '') as SellerAdress,  
    IsNull(CB_S.RS, '') as SellerRS,  
    IsNull(BK_S.Name, '') as SellerBank,  
    IsNull(S.Tel, '') as SellerTel,  
    IsNull(S.Fax, '') as SellerFax,  
    IsNull(S.eMail, '') as SellerEMail,  
    IsNull(S.Site, '')  as SellerSite,  
    IsNull(S.OKOHX, '') as SellerOKOHX,  
    IsNull(S.OKPO, '') as SellerOKPO,  
    IsNull(S.OGRN, '') as SellerOGRN,  
    IsNull(CB_S.KS, '') as SellerKS,  
    IsNull(BK_S.BIC, '') as SellerBIC,  
    IsNull(S.KPP, '') as SellerKPP,  
    IsNull(S.AccountantName, '')  as SellerAccountantName,  
    IsNull(S.ChiefName, '')       as SellerChiefName,  
    IsNull(S.AccountantName, '') as SellerRealAccountantName,  
    IsNull(S.ChiefName, '')      as SellerChiefName,  
    S.CertificateNDS as SellerCertificateNDS,  
  
    ''               as ShipperName,  
    ''             as ShipperAdress,  
    ''       as ShipperAdressSubDiv,  
    ''          as ShipperChiefName,  
  
    -- Тех.компания  
    IsNull(TC.Name,            '')  as TechCompanyName,  
    IsNull(TC.NameFull,        '')  as TechCompanyNameFull,  
    IsNull(TC.AlternativeName, '')  as TechCompanyAlternativeName,  
    IsNull(TC.UNN,             '')  as TechCompanyUNN,  
    IsNull(TC.City,            '')  as TechCompanyCity,  
    IsNull(TC.Adress,          '')  as TechCompanyAdress,  
    IsNull(TC.AdressSubDiv,    '')  as TechCompanyAdressSubDiv,  
  ( select top 1 IsNull(RS, '') from ClientBank where bDef = 1 and TC.ID = idClient )   
                                    as TechCompanyRS,  
  ( select top 1 IsNull(Name, '')   
    from Bank   
      inner join ClientBank on Bank.ID = ClientBank.idBank  
    where bDef = 1 and TC.ID = idClient   
  )                                 as TechCompanyBank,  
    IsNull(TC.Tel,             '')  as TechCompanyTel,  
    IsNull(TC.Fax,             '')  as TechCompanyFax,  
    IsNull(TC.eMail,           '')  as TechCompanyEMail,  
    IsNull(TC.Site,            '')  as TechCompanySite,  
    IsNull(TC.OKOHX,           '')  as TechCompanyOKOHX,  
    IsNull(TC.OKPO,            '')  as TechCompanyOKPO,  
    IsNull(TC.OGRN,            '')  as TechCompanyOGRN,  
  ( select top 1 IsNull(KS, '') from ClientBank where bDef = 1 and TC.ID = idClient )   
                                    as TechCompanyKS,  
  ( select top 1 IsNull(BIC, '')   
    from Bank   
      inner join ClientBank on Bank.ID = ClientBank.idBank  
    where bDef = 1 and TC.ID = idClient   
  )                                 as TechCompanyBIC,  
    IsNull(TC.KPP,             '')  as TechCompanyKPP,  
    IsNull(TC.AccountantName, '')   as TechCompanyAccountantName,  
    IsNull(TC.ChiefName, '')        as TechCompanyChiefName,  
  
    S.ShiperName,  
    IsNull(DSD.Address, '')     as SubDivisionAddress,  
    IsNull(DSD_Ship.Address, '')   as SubDivisionAddress_Ship,  
    IsNull(S.Country, 'Российская Федерация')    as SellerCountry,  
    IsNull(CSG.Name, '')           as ConsigneeName,  
    IsNull(CSG.NameFull, CSG.Name) as ConsigneeNameFull,  
    IsNull(CSG.Adress, C.Adress)   as ConsigneeAdress,  
    IsNull(CSG.AdressSubDiv, '')   as ConsigneeAdressSubDiv,  
    IsNull(CSG.UNN, '')            as ConsigneeUNN,  
    P.PriceS,                                             -- цена за шпросы  
    case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 0 and ISNULL(P.Area, 0) > 0 then P.PriceNDS/P.Area   else P.PriceNDS   end as PriceM2WithNDS,  
    case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 0 and ISNULL(P.Area, 0) > 0 then P.PriceNoNDS/P.Area else P.PriceNoNDS end as PriceOfUnit,   -- В 11 графе выводим цену за М2 без НДС.  
    /*  
    case T.CalcType when 3  
      then Round(Round(SUM(P.Area)*P.PriceNoNDS,2)*1.18,2)  
      else sum(P.SumWithNDS / case IsNull(P.nCount, 0) when 0 then 1 else P.nCount end)  
    end as PriceWithNDS,  
    */  
    /*  
    case T.CalcType when 3  
      then Round(Round(SUM(P.Area)*P.PriceNoNDS,2)*1.18,2) - Round(SUM(P.Area)*P.PriceNoNDS,2)  
      else sum(P.SumNDS / case IsNull(P.nCount, 0) when 0 then 1 else P.nCount end)  
    end as NDS,  
      
    case T.CalcType when 3  
      then Round(SUM(P.Area)*P.PriceNoNDS,2)  
      else sum(P.SumNoNDS / case IsNull(P.nCount, 0) when 0 then 1 else P.nCount end)  
    end as SumNoNDS,  
    */  
    case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 0 and ISNULL(P.Area, 0) > 0 then P.PriceNDS/P.Area   else P.PriceNDS   end as PriceNDS,  
    IsNull(P.bShpros, 0) as bShpros,  
    sum(P.Mass) as Mass,  
    sum(P.Mass) as MassSum,                                       -- Для совместимости с w_Transport.  
    case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 1  
         then 'шт'  
         else 'м2'                                                -- TODO: Взять из БД  
    end as Unit,  
    --NDS.NDS as Tax_rate,  
    --@Tax_rate as Tax_rate,  
  
    case when isNull(Nds.Name,'') = '' then cast(NDS.NDS as varchar(2)) + '%' else Nds.Name end as Tax_rate,  
  
    count(*) as nCount,  
    count(*) as nCountPos,                                        -- Для совместимости с w_Transport.  
    sum(P.Area) as nCountArea,  
  
    case  
      when PD.Type != 1  
       then PD.Name  
      else dbo.f_GetSpecialProductName(IsNull(CF.d_iNum, 0), PD.Name,   
                                       dbo.f_SupressCoveringMark(P.GPName, CCover.d_iNum),  
                                       P.CamCount, P.Thickness, P.Width, P.Height,  
                                       IsNull(P.ComplexText, ''), IsNull(P.CommentClient, ''), null, null, 0)  
    end as GPName,  
   dbo.f_GetSpecialProductName(IsNull(CF.d_iNum, 0), PD.Name,   
                                       dbo.f_SupressCoveringMark(P.GPName, CCover.d_iNum),  
                                       P.CamCount, P.Thickness, P.Width, P.Height,  
                                       IsNull(P.ComplexText, ''), IsNull(P.CommentClient, ''), P.ID, P.Num, 0) as GPName_Common,  
    isNull(P.GPNameClient,'')  as GPNameClient,  
      
    left(dbo.f_RUS_To_Eng(P.GPName), 128) as GPNameEng,  
    cast(floor(P.Width)  as varchar(5))   as Width,  
    cast(floor(P.Height) as varchar(5))   as Height,  
    P.Area                                as Area,  
    IsNull(P.IsPriceByCount, 0)           as IsPriceByCount,  
    case P.CamCount  
         when 1 then 'СПО'  
         when 2 then 'СПД'  
         else ''  
    end                                   as CamCountStr,  
    case P.CamCount  
         when 1 then 'Стеклопакет однокамерный'  
         when 2 then 'Стеклопакет двухкамерный'  
         else 'Стекло в нарезку'  
    end                                        as Name,       -- Для совместимости с w_Invoice_4  
    P.PriceByM                                 as Pricekvm,   -- В отчете "Счет-договор" (Task_Agreement_Common_2.rpt) используется поле Pricekvm (цена за 1 кв. м.), которого нет. Добавляю.  
    cast(IsNull(P.Thickness, 0) as varchar(3)) as Thickness,  
    IsNull(P.Commentary, '')                   as Commentary,  
    PD.Name                                    as ProductName,  
    IsNull(DSD.Name, '')                       as DepotName,  
    IsNull(DSD.Tel, '')                        as DepotSubDivisionTel,  
    IsNull(DSD.ManagerName, '')                as ManagerName,             -- Для обратной совместимости (напр. с v_InvoiceGroupByGPName)  
    IsNull(DSD.ManagerName, '')                as SubDivisionManagerName,  
  
    IsNull(DSD.KPP, '')                        as SubDivisionKPP,  
  
    IsNull(DSD.AddTo_NumInvoice, '')           as AddTo_NumInvoice,  
    IsNull(USign.OrderToSign, '')              as OrderToSign,  
    0 as CurSaldo,  
    0 as sign_CurSaldo,  
    case P.CamCount  
      when 0 then '00000000037'  -- STIS 2015-09-10   
      when 1 then '00000000038'  
      when 2 then '00000000039'  
      else        ''  
    end as Code,  
    '' as Manager,  
    '' as Tel,  
    P.CamCount,  
    null as idShip,  
    '' as HeaderTN,  
    '' as Signature_ShiperPost,  
    PD.Type as ProductType,  
    IsNull(CC.Name,         '') as ContractName,  
    IsNull(CC.ContractNum,  '') as ContractNum,  
    CC.Date                     as ContractDate,  
    IsNull(P.CommentClient, '') as CommentClient,  
    T.Num as NumInvoice,  
    T.DateComplite as TransportDate,  
    dbo.f_GetGPRasInfo(P.ID, P.bShpros)                          as RasInfoText,  
    (select sum(LengReal) from RasShrink where idProject = P.ID) as RasLength,  
    UArea.Code_OKEI as Unit_Code_OKEI,  
    P.PriceNoNDS,  
    IsNull(T.Commentary, '') as TaskCommentary,  
  
    ''                                                as CarDriver,  
    ''                                                as CarName,  
    ''                                                as CarGosNumber,  
    ''                         as CarLicense,  
    UT.Name                                           as TaskAutor,  
    T.idDepotSubDivision,  
    P.ID,  
    NULL as TransportPosNum,  
  
    case  
      when isNull(T.AddressDelivery, '') != '' then T.AddressDelivery  
      when isNull(DA.Name, '')           != '' then DA.Name  
      when isNull(CSG.AdressSubDiv, '')  != '' then CSG.AdressSubDiv  
      when isNull(CSG.Adress, '')        != '' then CSG.Adress  
      else null  
    end as AdressSubDiv,  
    IsNull(CSG.Country, 'Российская Федерация') as SubDivCountry,  
    IsNull(C.Country, 'Российская Федерация')   as ClientCountry,  
    IsNull(C.idDefaultAdress, 3)                as idDefaultAdress,  
    T.SumNDS,   
    T.SumNoNDS,  
    T.Price  
  from   
    BarCode B   
    inner join Project P             on P.ID     = B.idProject  
    inner join Task T                on T.ID     = P.idTask  
    inner join Product PD            on PD.ID    = P.idProd  
    --left  join NDS                   on NDS.ID   = T.idNDS  
    left  join ClientContract CC     on CC.ID    = T.idClientContract  
    left  join Client C              on C.ID     = T.idClient  
    left  join Client S              on S.ID     = T.idSeller  
    left  join Client TC             on ( TC.nClientSubType = 1 and T.Date < 42877 /*'2017-05-24 00:00:00.000'*/ or   
                                         -- До 24.05.2017 один тип клиента  
                                         TC.nClientSubType = 2 and T.Date >= 42877 -- '2017-05-24 00:00:00.000'  
                                         -- После 24.05.2017 другой тип клиента  
                                         )  
    --left  join Client Shipper        on Shipper.ID = SH.idCarrier                    -- Теперь это перевозчик из реквизитов отгрузки  
    left  join Client CSG            on CSG.ID   = T.idConsignee  
    left  join ClientBank CB_C       on CB_C.ID  = T.idClientBank_Client  
    left  join Bank BK_C             on BK_C.ID  = CB_C.idBank  
    left  join ClientBank CB_S       on CB_S.ID  = T.idClientBank_Seller  
    left  join Bank BK_S             on BK_S.ID  = CB_S.idBank  
    left  join DepotSubDivision DSD  on DSD.ID   = T.idDepotSubDivision  
    left  join DepotSubDivision DSD_Ship  on DSD_Ship.ID   = T.idDepotSubDivision_Shipper  
    --left  join Users U               on U.ID     = TR.idUsers  
    left  join Users USign           on lower(USign.Name) = lower(SYSTEM_USER)    -- Пользователь, который подписывает  
    --left  join UsersSignAutority USA on USign.GUID  = USA.guidUsers and  
    --                                    SH.Date    >= USA.DateBegin and  
    --                                    SH.Date    <= USA.DateEnd  
    left  join Users UT              on UT.ID     = T.idUsers  
    left  join Config CF             on CF.Name  = 'FormatTypeOfGPName'  
    --left  join Config CF1           on CF1.Name = 'bCalcFactNumUniqueForShipedTask'  
    left  join Config CPU            on CPU.Name = 'bPriceUnitInCalcFact'  
    left  join Config CCover         on CCover.Name  = 'nGlassMarkCovering'   -- тип маркировки покрытия  
    left  join (select top 1 * from Unit where nTypeUnit = 1) UArea  on UArea.nTypeUnit  = 1  
    left  join (select top 1 * from Unit where nTypeUnit = 2) UCount on UCount.nTypeUnit = 2  
    --left  join TripTransport        on TripTransport.ID = SH.idTripTransport  
    left  join DeliveryAddress DA   on DA.ID  = T.idDeliveryAddress  
    left  join NDS                  on NDS.ID   = T.idNDS  
  where  
    --TR.idShip = @idShip  
    T.ID = @idTask  
    --and Len(IsNull(T.NumCalcFact, '')) = 0  
    and PD.Type = case when @bOtherProduction = 1 then PD.Type else 1       end  
    --and T.ID    = case when @idTask           = 0 then T.ID    else @idTask end  
  group by  
    T.ID,  
    IsNull(T.idTaskType, 1),  
    T.Num,  
    T.AccountNum,  
    T.ForAccountNum,  
    T.A_NumCalcFact,  
    T.DatePayDoc,  
    T.NumCalcFact,  
    T.NumCalcFact_Dealer,  
    T.AddressDelivery,  
    T.Date,  
    T.GUID,  
    T.Area,  
    IsNull(T.ClientNum, ''),  
    T.DateComplite,  
    IsNull(T.Komission, ''),  
    T.CalcType,  
    C.Name,  
    C.NameFull,  
    IsNull(C.Adress, ''),  
    C.AdressSubDiv,  
    IsNull(C.Country, 'Российская Федерация'),  
    IsNull(C.Tel, ''),  
    IsNull(C.OKPO, ''),  
    IsNull(C.UNN, ''),  
    IsNull(C.KPP, ''),  
    IsNull(CB_C.KS, ''),  
    IsNull(BK_C.BIC, ''),  
    IsNull(C.OKOHX, ''),  
    IsNull(CB_C.RS, ''),  
    IsNull(BK_C.Name, ''),  
    IsNull(C.ChiefName, ''),  
    IsNull(C.AccountantName, ''),  
    IsNull(C.SendEmailName, ''),  
    IsNull(C.eMail, ''),  
    IsNull(C.CargoReciever, ''),  
    C.bGPNameClientToCSV,  
    IsNull(C.idDefaultAdress, 3),  
      
    IsNull(S.Name, ''),  
    IsNull(S.NameFull, ''),  
    IsNull(S.AlternativeName, ''),  
    IsNull(S.UNN, ''),  
    IsNull(S.Adress, ''),  
    IsNull(CB_S.RS, ''),  
    IsNull(BK_S.Name, ''),  
    IsNull(S.Tel, ''),  
    IsNull(S.Fax, ''),  
    IsNull(S.eMail, ''),  
    IsNull(S.Site, ''),  
    IsNull(S.OKOHX, ''),  
    IsNull(S.OKPO, ''),  
    IsNull(S.OGRN, ''),  
    IsNull(CB_S.KS, ''),  
    IsNull(BK_S.BIC, ''),  
    IsNull(S.KPP, ''),  
    S.CertificateNDS,  
    --Shipper.Name,  
    --Shipper.Adress,  
    --Shipper.AdressSubDiv,  
    --Shipper.ChiefName,  
    TC.ID,  
    TC.Name,  
    TC.NameFull,  
    TC.AlternativeName,  
    TC.UNN,  
    TC.City,  
    TC.Adress,  
    TC.AdressSubDiv,  
    TC.Tel,  
    TC.Fax,  
    TC.eMail,  
    TC.Site,  
    TC.OKOHX,  
    TC.OKPO,  
    TC.OGRN,  
    TC.KPP,  
    IsNull(TC.AccountantName, ''),  
    IsNull(TC.ChiefName, ''),  
    case when IsNull(DSD.bSignatureFromUser, 0) = 1  
         then S.AccountantName  
         else S.AccountantName  
         end,  
    case when IsNull(DSD.bSignatureFromUser, 0) = 1  
         then S.AccountantName  
         else S.ChiefName  
         end,  
    IsNull(S.AccountantName, ''),  
    IsNull(S.ChiefName, ''),  
    S.ShiperName,  
    IsNull(DSD.Address, ''),  
    IsNull(DSD_Ship.Address, ''),  
    IsNull(S.Country, 'Российская Федерация'),  
    IsNull(CSG.Name, ''),  
    IsNull(CSG.NameFull, CSG.Name),  
    IsNull(CSG.Adress, C.Adress),  
    CSG.AdressSubDiv,  
    IsNull(CSG.UNN, ''),  
    P.Num,  
    P.ID,  
    P.PriceS,  
    P.PriceNDS,  
    P.bShpros,  
    P.PriceNoNDS,  
    P.GPName,  
    P.GPNameClient,  
    case when PD.Type != 1  
       then PD.Name  
       else left(dbo.f_GetSpecialProductName(IsNull(CF.d_iNum, 0), PD.Name, P.GPName, P.CamCount, P.Thickness, P.Width, P.Height, IsNull(P.ComplexText, ''), IsNull(P.CommentClient, ''), P.ID, P.Num, 0), 128)  
       end,  
    cast(floor(P.Width)  as varchar(5)),  
    cast(floor(P.Height) as varchar(5)),  
    P.Area,  
    IsNull(P.IsPriceByCount, 0),  
    P.PriceByM,  
    cast(IsNull(P.Thickness, 0) as varchar(3)),  
    IsNull(P.Commentary, ''),  
    PD.Name,  
    IsNull(DSD.Name, ''),  
    IsNull(DSD.Tel, ''),  
    IsNull(DSD.ManagerName, ''),  
    IsNull(DSD.AddTo_NumInvoice, ''),  
    DSD.KPP,  
    IsNull(USign.OrderToSign, ''),  
    --P.ID,  
    P.CamCount,  
    P.Thickness,  
    P.Width,  
    P.Height,  
    C.ID,  
    left(dbo.f_GetSpecialProductName(IsNull(CF.d_iNum, 0), PD.Name, P.GPName, P.CamCount, P.Thickness, P.Width, P.Height, IsNull(P.ComplexText, ''), IsNull(P.CommentClient, ''), P.ID, P.Num, 0), 128),  
    IsNull(DSD.HeaderTN, ''),  
    PD.Type,  
    IsNull(CC.Name, ''),  
    IsNull(CC.ContractNum, ''),  
    CC.Date,  
    --NDS.NDS,  
    CF.d_iNum,  
    CPU.d_iNum,  
    CCover.d_iNum,  
    IsNull(P.CommentClient, ''),  
    P.ComplexText,  
    UCount.Code_OKEI,  
    UArea.Code_OKEI,  
    IsNull(T.Commentary, ''),  
    UT.Name,  
    T.idDepotSubDivision,  
    DA.Name,  
    CSG.AdressSubDiv,  
    IsNull(CSG.Country, 'Российская Федерация'),  
    CSG.Adress,  
    NDS.NDS,  
    NDS.Name,  
    T.SumNDS,   
    T.SumNoNDS,  
    T.Price  
      
  create table #ProjectPrice             -- Позиции накладной по заказу  
  (  
    idProject           int,  
    idTask              int,  
    nCalcType           int,  
    SumPrice_Ship_NDS   decimal(18, 2),  -- Сумма по отгрузке с НДС  
    SumPrice_Pos_NDS    decimal(18, 2),  -- Сумма по позиции  С НДС  
  
    PriceNoNDS_M2       decimal(18, 2),  -- Цена за м2 без НДС  
    PriceWithNDS_M2     decimal(18, 2),  -- Цена за м2 с НДС  
      
    SumPrice_Ship_NoNDS decimal(18, 2),  -- сумма по отгрузке без НДС  
    SumPrice_Pos_NoNDS  decimal(18, 2),  -- сумма по позиции  без НДС  
  
    NDS_Ship            decimal(18, 2)   -- Су      мма НДС по позиции  
  )      
      
  insert into #ProjectPrice  
  (  
    idProject,  
    idTask,  
    nCalcType,  
  
    SumPrice_Ship_NDS,  
    SumPrice_Pos_NDS,  
  
    PriceNoNDS_M2,  
    PriceWithNDS_M2,  
  
    SumPrice_Ship_NoNDS,  
    SumPrice_Pos_NoNDS  
  )  
  select   
    P.ID,    
    T.ID,  
    T.CalcType,  
  
    case T.CalcType when 3  
      then Round(Round(Cast(Sum(P.Area) * P.PriceNoNDS as decimal(18,4)), 2) * ((100 + @Tax_rate)/100), 2)  -- Ставка НДС 20%  
      else sum(P.SumWithNDS / case IsNull(P.nCount, 0) when 0 then 1 else P.nCount end)  
    end as PriceWithNDS,                                       -- цена ед. продукции с НДС  
                                                               -- Сумма по позиции делённая на количество штук в позиции  
    P.SumWithNDS,                                              -- стоимость позиции С НДС  
    P.PriceNoNDS_M2 * case IsNull(P.nCount, 0) when 0 then 1 else P.nCount end as PriceNoNDS_M2,  
    P.PriceWithNDS_M2 * case IsNull(P.nCount, 0) when 0 then 1 else P.nCount end as PriceWithNDS_M2,  
    Round(Cast(SUM(P.Area)*P.PriceNoNDS as decimal(18,4)),2),  -- цена без НДС ед. продукции  
    P.SumNoNds                                                 -- сумма без НДС по позиции    
  from  
    BarCode B  
   inner join Project    P on P.ID  = B.idProject  
    inner join Task       T on T.ID  = P.idTask  
    left  join Transport TR on TR.ID = B.idTransport  
  
  where  
    P.ID in (select distinct idProject from #Temp)   
  group by   
    P.ID,    
    P.SumWithNDS,  
    P.SumNoNds,  
    T.ID,  
    T.CalcType,  
    P.PriceNoNDS,  
    P.PriceNoNDS_M2,  
    P.PriceWithNDS_M2,  
    nCount  
  
  --select * from #ProjectPrice  
  
  -- Корректировка сумм по позициям:  
  
  update #ProjectPrice set   
    #ProjectPrice.SumPrice_Ship_NDS   = #ProjectPrice.SumPrice_Ship_NDS   + (Remain.SumPrice_Pos_NDS   - Remain.SumPrice_NDS),  
    #ProjectPrice.SumPrice_Ship_NoNDS = #ProjectPrice.SumPrice_Ship_NoNDS + (Remain.SumPrice_Pos_NoNDS - Remain.SumPrice_NoNDS)  
  from   
    #ProjectPrice inner join  
    (        
      select   
        idProject,  
        max(idTask)              as idTask_Max,  
          
        sum(SumPrice_Ship_NDS)   as SumPrice_NDS,  
        SumPrice_Pos_NDS,  
  
        sum(SumPrice_Ship_NoNDS) as SumPrice_NoNDS,  
        SumPrice_Pos_NoNDS  
  
      from     
        #ProjectPrice  
      group by  
        idProject,     
        SumPrice_Pos_NDS,   
        SumPrice_Pos_NoNDS  
    ) Remain on #ProjectPrice.idProject = Remain.idProject  and   
                #ProjectPrice.idTask    = Remain.idTask_Max   
  where  
    isNull(nCalcType, 0 )  <> 3  
  
  -- Счёт с НДС   
  -- Записали, округлили                
  if @bCalcNDS = 1  
  begin  
    update #ProjectPrice set   
      NDS_Ship = SumPrice_Ship_NDS * @Tax_rate/(100 + @Tax_rate)             -- 1. Сумма НДС по позиции, Ставка НДС 20%  
    where  
     isNull(nCalcType, 0) <> 3  
  
    -- Грамотно вычли  
    update #ProjectPrice set   
      SumPrice_Ship_NoNDS = SumPrice_Ship_NDS - NDS_Ship     -- 2. Сумма без НДС  
    where  
      isNull(nCalcType, 0) <> 3  
    -- конец счёта с НДС  
  
    -- Счёт без НДС     
    update #ProjectPrice set   
      SumPrice_Ship_NDS = SumPrice_Ship_NoNDS * (100 + @Tax_rate)/100.0  -- 3. Сумма с НДС, Ставка НДС 20%  
    where  
      isNull(nCalcType, 0) = 3  
     
    -- Грамотно вычли  
    update #ProjectPrice set   
      NDS_Ship = SumPrice_Ship_NDS - SumPrice_Ship_NoNDS     -- 4. Сумма НДС  
    where  
      isNull(nCalcType, 0) = 3  
    -- конец счёта без НДС  
  end  
  --select * from #ProjectPrice  
  
  create table #TaskProp                                         -- Суммирующие данные по заказу в данной отгрузке, по одному заказу будет одна строка  
  (  
    idTask         int,  
    TaskPrice      decimal(18, 2),                               -- Сумма по отгрузке  
    PricePhrase    varchar(128) collate Cyrillic_General_CI_AS,  -- От этого поля можно отказаться, если отчеты перевести в стимул. TTN_1T.mrt обходится без него.  
    MassPhraseTonn varchar(64)  collate Cyrillic_General_CI_AS,  -- От этого поля можно отказаться, если отчеты перевести в стимул. TTN_1T.mrt обходится без него.  
    MassPhraseKg   varchar(64)  collate Cyrillic_General_CI_AS,  -- От этого поля можно отказаться, если отчеты перевести в стимул. TTN_1T.mrt обходится без него.  
    nCountPyramid  int,  
    PyramidList    varchar(1024)  
  )    
  
  insert into #TaskProp  
  select  
    #Temp.idTask,  
    sum(               round(#ProjectPrice.SumPrice_Ship_NDS, 2))  as TaskPrice,  
    dbo.RubPhrase (sum(round(#ProjectPrice.SumPrice_Ship_NDS, 2))) as PricePhrase,  
    dbo.MassPhrase(round(sum(Mass),        0), 0)                  as MassPhraseTonn,  
    dbo.MassPhrase(round(sum(Mass * 1000), 0), 1)                  as MassPhraseKg,  
    0        as nCountPyramid,  
    ''       as PyramidList  
  from   
    #Temp inner join #ProjectPrice on #ProjectPrice.idProject = #Temp.idProject and #ProjectPrice.idTask = @idTask  
  group by  
    #Temp.idTask  
  
  declare @BarCodePrefix varchar(32)  
  
  select @BarCodePrefix = d_string from Config where name = 'NumCalcFact_BarCodePrefix'  
  
  declare @nLineCount  int  
  
  select @nLineCount = count(1) from #Temp  
  
  select @nLineCount = isnull(@nLineCount, 0)  
  
  -- Сумма по заказу для отладки:  
  --select * from #TaskProp  
  
  declare  
    @usaName      varchar(128),  
    @usaOrderNum  varchar(128),  
    @usaOrderDate varchar(128),  
    @usaOrderPost varchar(128)  
  
  select   
    @usaName      = InvoiceResponsName_1,  
    @usaOrderNum  = InvoiceOrderNum_1,  
    @usaOrderDate = convert(varchar(64), InvoiceOrderDate_1, 104),  
    @usaOrderPost = InvoiceOrderPost_1  
  from  
    UsersSignAutority  
  where  
    ID = @idUserSignAuthority  
  
  -- STIS 2015-09-04 добавлены из таблицы транспорт num,DeliveryNum номера Расходной накладной и счёта фактуры  
  -- Позиции накладной:  
  select  
    T.*,  
    TP.TaskPrice,  
    TP.PricePhrase,  
    TP.MassPhraseKg,  
    TP.MassPhraseTonn,  
    T.TaskNum                         as RashodnayaNakladnaya,  
    T.TaskNum                         as SchetFaktura,  
    Consignor.Name                    as ConsignorName,  
    Consignor.NameFull                as ConsignorNameFull,  
    Consignor.Adress                  as ConsignorAdress,  
    Consignor.UNN                     as ConsignorUNN,  
    Consignor.KPP                     as ConsignorKPP,  
    Consignor.AdressSubDiv            as ConsignorAdressSubDiv,  
    TP.nCountPyramid,  
    TP.PyramidList,  
    #ProjectPrice.SumPrice_Ship_NDS   as PriceWithNDS,  
    #ProjectPrice.PriceNoNDS_M2,  
    #ProjectPrice.PriceWithNDS_M2,  
    #ProjectPrice.NDS_Ship            as NDS,  
    #ProjectPrice.SumPrice_Ship_NoNDS as SumNoNDS,  
    'Счет №' + T.TaskNum + ' от ' + dbo.f_FormatDate(T.TaskDate, 'DD.MM.YY') + ', ' +  
    'предварительный расчет-заказ №' + T.AccountNum + ' от ' + dbo.f_FormatDate(T.TaskDate, 'DD.MM.YY') as Base,  
    'Квадратный метр'as UnitName,  
    ''               as UnitCode,  
    ''               as ViewPack,  
    ''               as nCountVM,  
    @Tax_rate        as NDSTax,     -- Ставка НДС 20%  
      
    -- Доп.поля для XLS  
    convert(varchar(64), T.DateComplete, 104) as InvoiceDateStr,  
    convert(varchar(64), dbo.f_TruncDate(getdate()), 104) as TodayDateStr,  
      
  
    case when #ProjectPrice.NDS_Ship > 0 then 1 else 2 end as UPD_State,  
    case when T.idTaskType = 1 then T.NumCalcFact_Dealer else T.NumCalcFact end as NumClacFact_Show,  
    convert(varchar(64), T.DateComplete, 104) as DateCompleteStr,  
  
    --case when T.idTaskType = 1 then T.TechCompanyNameFull else T.SellerName end as SellerName_Show,  
--    T.SellerNameFull + '(' +  T.SellerName + ')'  as SellerName_Show,  
    T.SellerNameFull  as SellerName_Show,  
      
    case when T.idTaskType = 1 then T.TechCompanyAdress   else T.SellerAdress end as SellerAdress_Show,  
  
    /*  
    case when T.idTaskType = 1   
         then T.TechCompanyUNN + ' / ' + T.TechCompanyKPP    
         else T.SellerUNN + ' / ' + T.SellerKPP   
    end as UNN_KPP_Show,*/  
  
    T.SellerUNN + '/' + T.SubDivisionKPP  as UNN_KPP_Show,  
  
    case when T.idTaskType = 1   
         then T.TechCompanyNameFull + ' ИНН/КПП ' + T.TechCompanyUNN + ' / ' + T.TechCompanyKPP    
         else T.SellerName + ' ИНН/КПП ' + T.SellerUNN + ' / ' + T.SellerKPP   
    end as SellerName_UNN_KPP_Show,  
  
  
    T.SellerName + ' ИНН ' + T.SellerUNN as SellerName_UNN_Show,  
  
    /*  
    case when T.GPName = 'Доставка'   
         then ''  
         else T.TechCompanyNameFull + ' ' + T.TechCompanyAdressSubDiv   
    end as Shipper_Info,  
    */  
  
    T.SellerName + ' ' + T.SubDivisionAddress as Shipper_Info,  
    T.ConsigneeNameFull + ' ' + T.AdressSubDiv as Consignee_Info,  
  
    /*case when T.GPName = 'Доставка'   
         then ''  
         else T.ConsigneeNameFull + ' ' +   
              case when isnull(T.ConsigneeAdress, '') <> '' then T.ConsigneeAdress else T.ClientAdress end  
    end as Consignee_Info,*/  
  
    case when isnull(T.DatePayDoc, '') = '' then '' else convert(varchar(64), T.DatePayDoc, 104) end as DatePayDocStr,  
  
    T.ClientUNN + ' / ' + T.ClientKPP as Client_UNN_KPP,  
  
    '*' + isnull(@BarCodePrefix, '') + ltrim(str(T.NumCalcFact)) + '*' as BC_NumCalcFact,  
  
    case   
      when T.ProductType = 3   
      then replace(  
             replace(T.GPName, 'Доставка', 'Транспортные услуги по перевозке стеклопакетов'),  
             'Шаблон', 'Услуга по замеру и изготовлению шаблона')  
      else case when T.CamCount = 0 then 'Стекло ' else 'Стеклопакет ' end +  
           case when T.CamCount > 0 then '' else '' end  +  
           T.GPName +
           case when T.bShpros <> 0 then ' ' + T.RasInfoText + ' ' + ltrim(str(T.RasLength)) + 'мм' else '' end  
    end + ', ' + ltrim(str(T.nCount)) + ' шт.' as GPNameStr,  
  
    case when #ProjectPrice.NDS_Ship = 0 then 'Без НДС' else ltrim(cast(#ProjectPrice.NDS_Ship as varchar(20))) end as NDS_Str,  
  
    #ProjectPrice.NDS_Ship as NDS_Num,  
  
    --isnull(T.OrderToSign, T.SellerChiefName) as OrderToSign_Str,  
    isnull(T.OrderToSign, T.SellerAccountantName) as SellerAccountantName_Str,  
  
    case when len(T.SellerUNN) > 10 then T.SellerChiefName else '' end as SellerChiefName_Str,  
    case when len(T.SellerUNN) > 10 then T.SellerCertificateNDS else '' end as SellerCertificateNDS_Str,  
  
    /*  
    case when isnull(T.ContractName, '') = '' or lower(T.ContractName) = 'без основного договора'  
         then ''   
         else 'Договор' +   
              case when isnull(T.ContractNum, '') = ''   
                   then ''  
                   else ' № ' + T.ContractNum +  
                   case when T.ContractDate is null then '' else convert(varchar(64), T.ContractDate, 104) end  
              end +  
              case when isnull(T.ClientNum, '') = ''  
                   then ''  
                   else   
                   case when left(lower(T.ClientNum), 6) = 'заявка'  
                        then ' ' + T.ClientNum  
                        else ' Заявка: ' + T.ClientNum  
                   end  
              end  
    end +  
    case when isnull(T.TaskNum, '') <> ''  
         then ' Счёт № ' + T.TaskNum + ' от ' + convert(varchar(64), T.TaskDate, 104)  
    end  
    as ClientContract_Str,  
    */  
  
    'Счёт на оплату № ' + T.TaskNum + ' от ' + convert(varchar(64), T.TaskDate, 104) +   
    ' (задание № ' + T.AccountNum + ') Заявка ' + T.ClientNum as ClientContract_Str,  
  
     convert(varchar(64), T.TaskDate, 104) as TaskDateStr,  
  
    /*  
    case when isnull(T.ShipperName, '') = '' or T.ShipperName = T.SellerName  
         then 'Товарно-транспортная накладная и (или) транспортная накладная № ' + T.NumCalcFact +   
              ' от ' + convert(varchar(64), T.DateComplete, 104) + ' г.; итого отгружено ' + ltrim(str(SumTask.SumCountArea)) + ' м2'  
         else 'транспортная накладная №' + case when T.GPName = 'Доставка' then T.ForNumCalcFact else T.NumCalcFact end +   
              ' ' + T.AddTo_NumInvoice + ' от ' + convert(varchar(64), T.DateComplete, 104)  
    end as TTN_Str,  
    */  
  
    'транспортная накладная № '+ T.NumCalcFact + T.AddTo_NumInvoice+ ' от ' + convert(varchar(64), T.DateComplete, 104) as TTN_Str,  
  
    convert(varchar(64), T.DateComplete, 104) as DateComplete_Str,  
  
    T.NumCalcFact + '' + T.AddTo_NumInvoice as NumCalcFactAdd,  
  
    '№ п/п 1-' + ltrim(str(@nLineCount)) +' №' as LineCountStr,  
  
    '№ п/п 1-' + ltrim(str(@nLineCount))       as LineCountStr1,  
  
    @usaName      as SignPerson,  
    @usaOrderNum  as IONum,  
    @usaOrderDate as IODate,  
    @usaOrderPost as IOPost,  
  
    @usaOrderNum + ' от ' + @usaOrderDate as IONumDate,  
  
    @usaName + 'по приказу ' + @usaOrderNum + ' от ' + @usaOrderDate as OrderToSign_Str,  
  
    CF.d_string as TTN_Chief_F,  
    CI.d_string as TTN_Chief_I,  
    CO.d_string as TTN_Chief_O  
  
  from   
    #Temp T inner join #ProjectPrice    on #ProjectPrice.idProject = T.idProject and #ProjectPrice.idTask = @idTask  
            inner join #TaskProp TP     on TP.idTask = T.idTask  
            left  join DepotSubDivision on T.idDepotSubDivision                = DepotSubDivision.ID   
            left  join Client Consignor on DepotSubDivision.idClient_Consignor = Consignor.ID  
            left join   
            (  
              select    
                TMP.idTask,  
                round(sum(nCountArea), 3) as SumCountArea  
              from  
                #Temp TMP  
              group by  
                TMP.idTask  
            ) SumTask on T.idTask = SumTask.idTask  
  
            left  join Config CF on CF.Name = 'TTN_ChiefFamily'  
            left  join Config CI on CI.Name = 'TTN_ChiefName'  
            left  join Config CO on CO.Name = 'TTN_ChiefO'  
  where  
    T.idTask = @idTask                             
  
  drop table #TaskProp  
  drop table #Temp  
  drop table #ProjectPrice  
  
  set nocount off  
end  

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_UPD_Task_XLS_Izolux.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_UPD_Task_XLS_Izolux_Export.sql'
go

-- ============================================================
-- File: SP\sp_UPD_Task_XLS_Izolux_Export.sql
-- ============================================================
if object_id('dbo.sp_UPD_Task_XLS_Izolux_Export', 'P') is not null
  drop procedure dbo.sp_UPD_Task_XLS_Izolux_Export
go
  
create procedure dbo.sp_UPD_Task_XLS_Izolux_Export @idTask int,    
                                                   @idUserSignAuthority int,  
                                                   @bOtherProduction int = 0,   
                                                   @bCalcNDS  int = 1  
as  
begin  
  set nocount on  
  
  create table #Temp  
  (  
    forCount              int,  
    idTask                int,  
    ProjectNum            int,  
    idTaskType            int,  
    TaskNum               varchar(150) collate Cyrillic_General_CI_AS,  
    AccountNum            varchar(150) collate Cyrillic_General_CI_AS,  
    ForAccountNum         varchar(150) collate Cyrillic_General_CI_AS,  
    A_NumCalcFact         varchar(150) collate Cyrillic_General_CI_AS,  
    DatePayDoc            datetime,  
    TaskDate              datetime,  
    TaskGUID              uniqueidentifier,   
    TotalArea             float,  
    ClientNum             varchar(100) collate Cyrillic_General_CI_AS,  
    NumCalcFact           varchar(150) collate Cyrillic_General_CI_AS,  
    NumCalcFact_Dealer    varchar(150) collate Cyrillic_General_CI_AS,  
    ForNumCalcFact        varchar(150) collate Cyrillic_General_CI_AS,  
    ForNumCalcFact_Dealer varchar(150) collate Cyrillic_General_CI_AS,  
    DateComplete          datetime,  
    Komission             varchar(250) collate Cyrillic_General_CI_AS,  
    ClientName            varchar(255) collate Cyrillic_General_CI_AS,  
    ClientNameFull        varchar(255) collate Cyrillic_General_CI_AS,  
    ClientAdress          varchar(255) collate Cyrillic_General_CI_AS,  
    ClientAdressSubDiv    varchar(255) collate Cyrillic_General_CI_AS,  
    --AdressSubDiv        varchar(255) collate Cyrillic_General_CI_AS,  
    ClientTel             varchar(150) collate Cyrillic_General_CI_AS,  
    ClientOKPO            varchar(100) collate Cyrillic_General_CI_AS,  
    ClientUNN             varchar(20)  collate Cyrillic_General_CI_AS,  
    ClientKPP             varchar(50)  collate Cyrillic_General_CI_AS,  
    ClientKS              varchar(32)  collate Cyrillic_General_CI_AS,  
    ClientBIC             varchar(32)  collate Cyrillic_General_CI_AS,  
    ClientOKOHX           varchar(100) collate Cyrillic_General_CI_AS,  
    ClientRS              varchar(32)  collate Cyrillic_General_CI_AS,  
    ClientBank            varchar(255) collate Cyrillic_General_CI_AS,  
    ClientChiefName       varchar(64)  collate Cyrillic_General_CI_AS,  
    ClientAccountantName  varchar(64)  collate Cyrillic_General_CI_AS,  
    ClientSendEmailName   varchar(64)  collate Cyrillic_General_CI_AS,  
    ClientEmail           varchar(256) collate Cyrillic_General_CI_AS,  
    ClientCargoReciever   varchar(255) collate Cyrillic_General_CI_AS,  
    bGPNameClientToCSV    bit,  
      
    SellerName            varchar(255) collate Cyrillic_General_CI_AS,  
    SellerNameFull        varchar(255) collate Cyrillic_General_CI_AS,  
    SellerAlternativeName varchar(255) collate Cyrillic_General_CI_AS,  
    SellerUNN             varchar(20)  collate Cyrillic_General_CI_AS,  
    SellerAdress          varchar(255) collate Cyrillic_General_CI_AS,  
    SellerRS              varchar(32)  collate Cyrillic_General_CI_AS,  
    SellerBank            varchar(255) collate Cyrillic_General_CI_AS,  
    SellerTel             varchar(150) collate Cyrillic_General_CI_AS,  
    SellerFax             varchar(150) collate Cyrillic_General_CI_AS,  
    SellerEMail           varchar(50)  collate Cyrillic_General_CI_AS,  
    SellerSite            varchar(50)  collate Cyrillic_General_CI_AS,  
    SellerOKOHX           varchar(100) collate Cyrillic_General_CI_AS,  
    SellerOKPO            varchar(100) collate Cyrillic_General_CI_AS,  
    SellerOGRN            varchar(64)  collate Cyrillic_General_CI_AS,  
    SellerKS              varchar(32)  collate Cyrillic_General_CI_AS,  
    SellerBIC             varchar(32)  collate Cyrillic_General_CI_AS,  
    SellerKPP             varchar(50)  collate Cyrillic_General_CI_AS,  
    SellerAccountantName  varchar(64)  collate Cyrillic_General_CI_AS,  
    SellerChiefName       varchar(64)  collate Cyrillic_General_CI_AS,  
    SellerRealAccountantName   varchar(64)  collate Cyrillic_General_CI_AS,  
    SellerRealChiefName        varchar(64)  collate Cyrillic_General_CI_AS,  
    SellerCertificateNDS       varchar(255) collate Cyrillic_General_CI_AS,  
    ShipperName                varchar(255) collate Cyrillic_General_CI_AS,  
    ShipperAdress              varchar(255) collate Cyrillic_General_CI_AS,  
    ShipperAdressSubDiv        varchar(255) collate Cyrillic_General_CI_AS,  
    ShipperChiefName           varchar(255) collate Cyrillic_General_CI_AS,  
    -- Тех.компания  
    TechCompanyName            varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyNameFull        varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyAlternativeName varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyUNN             varchar(20)  collate Cyrillic_General_CI_AS,  
    TechCompanyCity            varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyAdress          varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyAdressSubDiv    varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyRS              varchar(32)  collate Cyrillic_General_CI_AS,  
    TechCompanyBank            varchar(255) collate Cyrillic_General_CI_AS,  
    TechCompanyTel             varchar(150) collate Cyrillic_General_CI_AS,  
    TechCompanyFax             varchar(150) collate Cyrillic_General_CI_AS,  
    TechCompanyEMail           varchar(50)  collate Cyrillic_General_CI_AS,  
    TechCompanySite            varchar(50)  collate Cyrillic_General_CI_AS,  
    TechCompanyOKOHX           varchar(100) collate Cyrillic_General_CI_AS,  
    TechCompanyOKPO            varchar(100) collate Cyrillic_General_CI_AS,  
    TechCompanyOGRN            varchar(64)  collate Cyrillic_General_CI_AS,  
    TechCompanyKS              varchar(32)  collate Cyrillic_General_CI_AS,  
    TechCompanyBIC             varchar(32)  collate Cyrillic_General_CI_AS,  
    TechCompanyKPP             varchar(50)  collate Cyrillic_General_CI_AS,  
    TechCompanyAccountantName  varchar(64)  collate Cyrillic_General_CI_AS,  
    TechCompanyChiefName       varchar(64)  collate Cyrillic_General_CI_AS,  
  
    ShiperName         varchar(128) collate Cyrillic_General_CI_AS,  
    SubDivisionAddress varchar(255) collate Cyrillic_General_CI_AS,  
    SubDivisionAddress_Ship varchar(255) collate Cyrillic_General_CI_AS,  
    SellerCountry      varchar(255) collate Cyrillic_General_CI_AS,  
    ConsigneeName      varchar(255) collate Cyrillic_General_CI_AS,  
    ConsigneeNameFull  varchar(255) collate Cyrillic_General_CI_AS,  
    ConsigneeAdress    varchar(255) collate Cyrillic_General_CI_AS,  
    ConsigneeAdressSubDiv varchar(255) collate Cyrillic_General_CI_AS,  
    ConsigneeUNN       varchar(20)  collate Cyrillic_General_CI_AS,  
    PriceS         decimal(13, 2),  
    PriceM2WithNDS decimal(13, 2),  
    PriceOfUnit    decimal(13, 2),                         -- Цена без НДС  
    --PriceWithNDS   decimal(13, 2),                         -- Сумма по позиции с НДС  
    --NDS            decimal(13, 2),  
    --SumNoNDS       decimal(13, 2),                         -- Сумма без НДС  
    PriceNDS       decimal(13, 2),  
    bShpros        bit,  
    Mass           float,  
    MassSum        float,  
    Unit           varchar(5) collate Cyrillic_General_CI_AS,  
    Tax_rate       varchar(7) collate Cyrillic_General_CI_AS,  
    nCount         int,  
    nCountPos      int,  
    nCountArea     float,                                     -- Количество / площадь по накладной в зависимости от вида измерения позиции накладной  
    GPName         varchar(128) collate Cyrillic_General_CI_AS,  
    GPName_Common  varchar(128) collate Cyrillic_General_CI_AS,  
    GPNameClient   varchar(128) collate Cyrillic_General_CI_AS,  
    GPNameEng      varchar(128) collate Cyrillic_General_CI_AS,  
    Width          varchar(  5) collate Cyrillic_General_CI_AS,  
    Height         varchar(  5) collate Cyrillic_General_CI_AS,  
    Area float,  
    IsPriceByCount bit,  
    CamCountStr varchar(3) collate Cyrillic_General_CI_AS,  
    Name varchar(32) collate Cyrillic_General_CI_AS,  
    Pricekvm decimal(13, 2),  
    Thickness varchar(3) collate Cyrillic_General_CI_AS,  
    Commentary varchar(255) collate Cyrillic_General_CI_AS,  
    ProductName varchar(50) collate Cyrillic_General_CI_AS,  
    DepotName varchar(100) collate Cyrillic_General_CI_AS,  
    DepotSubDivisionTel varchar(150) collate Cyrillic_General_CI_AS,  
    ManagerName varchar(50) collate Cyrillic_General_CI_AS,  
    SubDivisionManagerName varchar(50) collate Cyrillic_General_CI_AS,  
  
    SubDivisionKPP  varchar(50) collate Cyrillic_General_CI_AS,  
  
    AddTo_NumInvoice       varchar(16) collate Cyrillic_General_CI_AS,  
    OrderToSign            varchar(128) collate Cyrillic_General_CI_AS,  
    CurSaldo float,  
    sign_CurSaldo float,  
    Code    varchar(11)  collate Cyrillic_General_CI_AS,   -- STIS 2015-09-11 c 9 на 11  
    Manager varchar(128) collate Cyrillic_General_CI_AS,  
    Tel     varchar(64)  collate Cyrillic_General_CI_AS,  
    CamCount tinyint,  
    idShip int,  
    HeaderTN varchar(512) collate Cyrillic_General_CI_AS,  
    Signature_ShiperPost varchar(64) collate Cyrillic_General_CI_AS,  
    ProductType int,  
    ContractName varchar(128) collate Cyrillic_General_CI_AS,  
    ContractNum  varchar(32)  collate Cyrillic_General_CI_AS,  
    ContractDate datetime,  
    CommentClient varchar(128) collate Cyrillic_General_CI_AS,  
    NumInvoice    varchar(50)  collate Cyrillic_General_CI_AS,  
    TransportDate datetime,  
    RasInfoText varchar(128) collate Cyrillic_General_CI_AS,  
    RasLength float,  
    Unit_Code_OKEI varchar(50) collate Cyrillic_General_CI_AS,  
    PriceNoNDS decimal(13, 2),  
    TaskCommentary varchar(255) collate Cyrillic_General_CI_AS,  
  
    CarDriver            varchar(255) collate Cyrillic_General_CI_AS,  
    CarName              varchar(255) collate Cyrillic_General_CI_AS,  
    CarGosNumber         varchar(255) collate Cyrillic_General_CI_AS,  
    CarLicense           varchar(255) collate Cyrillic_General_CI_AS,  
    TaskAutor            varchar(255) collate Cyrillic_General_CI_AS,  
    idDepotSubDivision   int,  
    idProject            int,  
    TransportPosNum      int,  
  
    AdressSubDiv         varchar(255) collate Cyrillic_General_CI_AS,  
    SubDivCountry        varchar(255) collate Cyrillic_General_CI_AS,  
    ClientCountry        varchar(255) collate Cyrillic_General_CI_AS,  
    idDefaultAdress      int,  
    SumNDS               decimal(18, 2),    
    TaskSumNoNDS         decimal(18, 2),  
    Price                decimal(18, 2)  
  )  
  
  declare @idNDSTask  int,  
          @Tax_rate   int,  
          @DateSearch datetime  
  
  select @DateSearch = DateComplite, @idNDSTask = idNDS from Task where ID = @idTask  
  
  -- Берем по ID а не дате  
  select @Tax_rate = NDS from NDS where ID = @idNDSTask   
  set @Tax_rate = isnull(@Tax_rate, 22) -- 01.01.2026 стало 22% так что по умолчанию выбираем именно это значение  
  
  -- Загрузим все СП, которые лежат в отгрузке.  
  insert into #Temp  
  select  
    1                       as forCount,  
    T.ID                    as idTask,  
    P.Num                   as ProjectNum,  
    IsNull(T.idTaskType, 1) as idTaskType,  
    T.Num                   as TaskNum,  
    T.AccountNum,  
    T.ForAccountNum,  
    T.A_NumCalcFact,  
    T.DatePayDoc,     
    T.Date                  as TaskDate,  
    T.GUID                  as TaskGUID,  
    T.Area                  as TotalArea,  
  
    IsNull(T.ClientNum, '') as ClientNum,  
    IsNull(T.NumCalcFact, '') as NumCalcFact,  
  
    IsNull(T.NumCalcFact_Dealer, '') as NumCalcFact_Dealer,  
  
    --T.DateComplite as DateComplete,  
    case when Len(IsNull(T.ForAccountNum, '')) > 0  
         then ( select top 1  
             case when Len(IsNull(Transport.Num, '')) > 0  
                       then IsNull(Transport.Num, '')  
                       else IsNull(Task.NumCalcFact, '') end  
                from Transport  
                  inner join BarCode on BarCode.idTransport = Transport.ID  
                  inner join Project on Project.ID          = BarCode.idProject  
                  inner join Task    on Task.ID             = Project.idTask  
                where Task.AccountNum = T.ForAccountNum  
              )  
         else '' end as ForNumCalcFact,  
    case when Len(IsNull(T.ForAccountNum, '')) > 0  
         then ( select top 1  
                  case when Len(IsNull(Transport.Num_Dealer, '')) > 0  
                       then IsNull(Transport.Num_Dealer, '')  
                       else IsNull(Task.NumCalcFact_Dealer, '') end  
                from Transport  
                  inner join BarCode on BarCode.idTransport = Transport.ID  
                  inner join Project on Project.ID          = BarCode.idProject  
                  inner join Task    on Task.ID             = Project.idTask  
                where Task.AccountNum = T.ForAccountNum  
              )  
         else '' end as ForNumCalcFact_Dealer,  
    T.DateComplite             as DateComplete,  
    IsNull(T.Komission, '')    as Komission,  
    IsNull(C.Name, '')         as ClientName,  
    IsNull(C.NameFull, IsNull(C.Name, '')) as ClientNameFull,  
    --isnull(C.NameFull, '')     as ClientNameFull,  
    IsNull(C.Adress, '')       as ClientAdress,  
    isnull(C.AdressSubDiv, '') as ClientAdressSubDiv,  
    IsNull(C.Tel, '')          as ClientTel,  
    IsNull(C.OKPO, '')         as ClientOKPO,  
    IsNull(C.UNN, '') as ClientUNN,  
    IsNull(C.KPP, '') as ClientKPP,  
    IsNull(CB_C.KS, '') as ClientKS,  
    IsNull(BK_C.BIC, '') as ClientBIC,  
    IsNull(C.OKOHX, '') as ClientOKOHX,  
    IsNull(CB_C.RS, '') as ClientRS,  
    IsNull(BK_C.Name, '') as ClientBank,  
    case   
        when charindex('ИП', IsNull(C.Name, '')) > 0   
             or charindex('ИНДИВИДУАЛЬНЫЙ ПРЕДПРИНИМАТЕЛЬ', upper(IsNull(C.Name, ''))) > 0  
        then ltrim(replace(replace(replace(  
                ltrim(IsNull(C.Name, '')),   
                'ИНДИВИДУАЛЬНЫЙ ПРЕДПРИНИМАТЕЛЬ ', ''  
            ), 'ИП ', ''), 'ИП', ''))  
        else IsNull(C.ChiefName, '')  -- Или ФИО руководителя для юр. лиц  
    end as ClientChiefName,  
    IsNull(C.AccountantName, '')  as ClientAccountantName,  
    IsNull(C.SendEmailName, '')  as ClientSendEmailName,      
    IsNull(C.eMail, '') as ClientEmail,    
    IsNull(C.CargoReciever, '') as ClientCargoReciever,    
    C.bGPNameClientToCSV,  
      
    IsNull(S.Name, '') as SellerName,  
    IsNull(S.NameFull, '') as SellerNameFull,  
    IsNull(S.AlternativeName, '') as SellerAlternativeName,  
    IsNull(S.UNN, '') as SellerUNN,  
    IsNull(S.Adress, '') as SellerAdress,  
    IsNull(CB_S.RS, '') as SellerRS,  
    IsNull(BK_S.Name, '') as SellerBank,  
    IsNull(S.Tel, '') as SellerTel,  
    IsNull(S.Fax, '') as SellerFax,  
    IsNull(S.eMail, '') as SellerEMail,  
    IsNull(S.Site, '')  as SellerSite,  
    IsNull(S.OKOHX, '') as SellerOKOHX,  
    IsNull(S.OKPO, '') as SellerOKPO,  
    IsNull(S.OGRN, '') as SellerOGRN,  
    IsNull(CB_S.KS, '') as SellerKS,  
    IsNull(BK_S.BIC, '') as SellerBIC,  
    IsNull(S.KPP, '') as SellerKPP,  
    IsNull(S.AccountantName, '')  as SellerAccountantName,  
    IsNull(S.ChiefName, '')       as SellerChiefName,  
    IsNull(S.AccountantName, '') as SellerRealAccountantName,  
    IsNull(S.ChiefName, '')      as SellerChiefName,  
    S.CertificateNDS as SellerCertificateNDS,  
  
    ''               as ShipperName,  
    ''             as ShipperAdress,  
    ''       as ShipperAdressSubDiv,  
    ''          as ShipperChiefName,  
  
    -- Тех.компания  
    IsNull(TC.Name,            '')  as TechCompanyName,  
    IsNull(TC.NameFull,        '')  as TechCompanyNameFull,  
    IsNull(TC.AlternativeName, '')  as TechCompanyAlternativeName,  
    IsNull(TC.UNN,             '')  as TechCompanyUNN,  
    IsNull(TC.City,            '')  as TechCompanyCity,  
    IsNull(TC.Adress,          '')  as TechCompanyAdress,  
    IsNull(TC.AdressSubDiv,    '')  as TechCompanyAdressSubDiv,  
  ( select top 1 IsNull(RS, '') from ClientBank where bDef = 1 and TC.ID = idClient )   
                                    as TechCompanyRS,  
  ( select top 1 IsNull(Name, '')   
    from Bank   
      inner join ClientBank on Bank.ID = ClientBank.idBank  
    where bDef = 1 and TC.ID = idClient   
  )                                 as TechCompanyBank,  
    IsNull(TC.Tel,             '')  as TechCompanyTel,  
    IsNull(TC.Fax,             '')  as TechCompanyFax,  
    IsNull(TC.eMail,           '')  as TechCompanyEMail,  
    IsNull(TC.Site,            '')  as TechCompanySite,  
    IsNull(TC.OKOHX,           '')  as TechCompanyOKOHX,  
    IsNull(TC.OKPO,            '')  as TechCompanyOKPO,  
    IsNull(TC.OGRN,            '')  as TechCompanyOGRN,  
  ( select top 1 IsNull(KS, '') from ClientBank where bDef = 1 and TC.ID = idClient )   
                                    as TechCompanyKS,  
  ( select top 1 IsNull(BIC, '')   
    from Bank   
      inner join ClientBank on Bank.ID = ClientBank.idBank  
    where bDef = 1 and TC.ID = idClient   
  )                                 as TechCompanyBIC,  
    IsNull(TC.KPP,             '')  as TechCompanyKPP,  
    IsNull(TC.AccountantName, '')   as TechCompanyAccountantName,  
    IsNull(TC.ChiefName, '')        as TechCompanyChiefName,  
  
    S.ShiperName,  
    IsNull(DSD.Address, '')     as SubDivisionAddress,  
    IsNull(DSD_Ship.Address, '')   as SubDivisionAddress_Ship,  
    IsNull(S.Country, 'Российская Федерация')    as SellerCountry,  
    IsNull(CSG.Name, '')           as ConsigneeName,  
    IsNull(CSG.NameFull, CSG.Name) as ConsigneeNameFull,  
    IsNull(CSG.Adress, C.Adress)   as ConsigneeAdress,  
    IsNull(CSG.AdressSubDiv, '')   as ConsigneeAdressSubDiv,  
    IsNull(CSG.UNN, '')            as ConsigneeUNN,  
    P.PriceS,                                             -- цена за шпросы  
    case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 0 and ISNULL(P.Area, 0) > 0 then P.PriceNDS/P.Area   else P.PriceNDS   end as PriceM2WithNDS,  
    case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 0 and ISNULL(P.Area, 0) > 0 then P.PriceNoNDS/P.Area else P.PriceNoNDS end as PriceOfUnit,   -- В 11 графе выводим цену за М2 без НДС.  
    /*  
    case T.CalcType when 3  
      then Round(Round(SUM(P.Area)*P.PriceNoNDS,2)*1.18,2)  
      else sum(P.SumWithNDS / case IsNull(P.nCount, 0) when 0 then 1 else P.nCount end)  
    end as PriceWithNDS,  
    */  
    /*  
    case T.CalcType when 3  
      then Round(Round(SUM(P.Area)*P.PriceNoNDS,2)*1.18,2) - Round(SUM(P.Area)*P.PriceNoNDS,2)  
      else sum(P.SumNDS / case IsNull(P.nCount, 0) when 0 then 1 else P.nCount end)  
    end as NDS,  
      
    case T.CalcType when 3  
      then Round(SUM(P.Area)*P.PriceNoNDS,2)  
      else sum(P.SumNoNDS / case IsNull(P.nCount, 0) when 0 then 1 else P.nCount end)  
    end as SumNoNDS,  
    */  
    case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 0 and ISNULL(P.Area, 0) > 0 then P.PriceNDS/P.Area   else P.PriceNDS   end as PriceNDS,  
    IsNull(P.bShpros, 0) as bShpros,  
    sum(P.Mass) as Mass,  
    sum(P.Mass) as MassSum,                                       -- Для совместимости с w_Transport.  
    case when IsNull(P.IsPriceByCount, 0) = 1 and CPU.d_iNum = 1  
         then 'шт'  
         else 'м2'                                                -- TODO: Взять из БД  
    end as Unit,  
    --NDS.NDS as Tax_rate,  
    --@Tax_rate as Tax_rate,  
  
    case when isNull(Nds.Name,'') = '' then cast(NDS.NDS as varchar(2)) + '%' else Nds.Name end as Tax_rate,  
  
    count(*) as nCount,  
    count(*) as nCountPos,                                        -- Для совместимости с w_Transport.  
    sum(P.Area) as nCountArea,  
  
    case  
      when PD.Type != 1  
       then PD.Name  
      else dbo.f_GetSpecialProductName(IsNull(CF.d_iNum, 0), PD.Name,   
                                       dbo.f_SupressCoveringMark(P.GPName, CCover.d_iNum),  
                                       P.CamCount, P.Thickness, P.Width, P.Height,  
                                       IsNull(P.ComplexText, ''), IsNull(P.CommentClient, ''), null, null, 0)  
    end as GPName,  
   dbo.f_GetSpecialProductName(IsNull(CF.d_iNum, 0), PD.Name,   
                                       dbo.f_SupressCoveringMark(P.GPName, CCover.d_iNum),  
                                       P.CamCount, P.Thickness, P.Width, P.Height,  
                                       IsNull(P.ComplexText, ''), IsNull(P.CommentClient, ''), P.ID, P.Num, 0) as GPName_Common,  
    isNull(P.GPNameClient,'')  as GPNameClient,  
      
    left(dbo.f_RUS_To_Eng(P.GPName), 128) as GPNameEng,  
    cast(floor(P.Width)  as varchar(5))   as Width,  
    cast(floor(P.Height) as varchar(5))   as Height,  
    P.Area                                as Area,  
    IsNull(P.IsPriceByCount, 0)           as IsPriceByCount,  
    case P.CamCount  
         when 1 then 'СПО'  
         when 2 then 'СПД'  
         else ''  
    end                                   as CamCountStr,  
    case P.CamCount  
         when 1 then 'Стеклопакет однокамерный'  
         when 2 then 'Стеклопакет двухкамерный'  
         else 'Стекло в нарезку'  
    end                                        as Name,       -- Для совместимости с w_Invoice_4  
    P.PriceByM                                 as Pricekvm,   -- В отчете "Счет-договор" (Task_Agreement_Common_2.rpt) используется поле Pricekvm (цена за 1 кв. м.), которого нет. Добавляю.  
    cast(IsNull(P.Thickness, 0) as varchar(3)) as Thickness,  
    IsNull(P.Commentary, '')                   as Commentary,  
    PD.Name                                    as ProductName,  
    IsNull(DSD.Name, '')                       as DepotName,  
    IsNull(DSD.Tel, '')                        as DepotSubDivisionTel,  
    IsNull(DSD.ManagerName, '')                as ManagerName,             -- Для обратной совместимости (напр. с v_InvoiceGroupByGPName)  
    IsNull(DSD.ManagerName, '')                as SubDivisionManagerName,  
  
    IsNull(DSD.KPP, '')                        as SubDivisionKPP,  
  
    IsNull(DSD.AddTo_NumInvoice, '')           as AddTo_NumInvoice,  
    IsNull(USign.OrderToSign, '')              as OrderToSign,  
    0 as CurSaldo,  
    0 as sign_CurSaldo,  
    case P.CamCount  
      when 0 then '00000000037'  -- STIS 2015-09-10   
      when 1 then '00000000038'  
      when 2 then '00000000039'  
      else        ''  
    end as Code,  
    '' as Manager,  
    '' as Tel,  
    P.CamCount,  
    null as idShip,  
    '' as HeaderTN,  
    '' as Signature_ShiperPost,  
    PD.Type as ProductType,  
    IsNull(CC.Name,         '') as ContractName,  
    IsNull(CC.ContractNum,  '') as ContractNum,  
    CC.Date                     as ContractDate,  
    IsNull(P.CommentClient, '') as CommentClient,  
    T.Num as NumInvoice,  
    T.DateComplite as TransportDate,  
    dbo.f_GetGPRasInfo(P.ID, P.bShpros)                          as RasInfoText,  
    (select sum(LengReal) from RasShrink where idProject = P.ID) as RasLength,  
    UArea.Code_OKEI as Unit_Code_OKEI,  
    P.PriceNoNDS,  
    IsNull(T.Commentary, '') as TaskCommentary,  
  
    ''                                                as CarDriver,  
    ''                                                as CarName,  
    ''                                                as CarGosNumber,  
    ''                                                as CarLicense,  
    UT.Name                                           as TaskAutor,  
    T.idDepotSubDivision,  
    P.ID,  
    NULL as TransportPosNum,  
  
    case  
      when isNull(T.AddressDelivery, '') != '' then T.AddressDelivery  
      when isNull(DA.Name, '')           != '' then DA.Name  
      when isNull(CSG.AdressSubDiv, '')  != '' then CSG.AdressSubDiv  
      when isNull(CSG.Adress, '')        != '' then CSG.Adress  
      else null  
    end as AdressSubDiv,  
    IsNull(CSG.Country, 'Российская Федерация') as SubDivCountry,  
    IsNull(C.Country, 'Российская Федерация')   as ClientCountry,  
    IsNull(C.idDefaultAdress, 3)                as idDefaultAdress,  
    T.SumNDS,   
    T.SumNoNDS,  
    T.SumNDS + T.SumNoNDS as Price  
  from   
    BarCode B   
    inner join Project P             on P.ID     = B.idProject  
    inner join Task T                on T.ID     = P.idTask  
    inner join Product PD            on PD.ID    = P.idProd  
    --left  join NDS                   on NDS.ID   = T.idNDS  
    left  join ClientContract CC     on CC.ID    = T.idClientContract  
    left  join Client C              on C.ID     = T.idClient  
    left  join Client S              on S.ID     = T.idSeller  
    left  join Client TC             on ( TC.nClientSubType = 1 and T.Date < 42877 /*'2017-05-24 00:00:00.000'*/ or   
                                         -- До 24.05.2017 один тип клиента  
                                         TC.nClientSubType = 2 and T.Date >= 42877 -- '2017-05-24 00:00:00.000'  
                                         -- После 24.05.2017 другой тип клиента  
                                         )  
    --left  join Client Shipper        on Shipper.ID = SH.idCarrier                    -- Теперь это перевозчик из реквизитов отгрузки  
    left  join Client CSG            on CSG.ID   = T.idConsignee  
    left  join ClientBank CB_C       on CB_C.ID  = T.idClientBank_Client  
    left  join Bank BK_C             on BK_C.ID  = CB_C.idBank  
    left  join ClientBank CB_S       on CB_S.ID  = T.idClientBank_Seller  
    left  join Bank BK_S             on BK_S.ID  = CB_S.idBank  
    left  join DepotSubDivision DSD  on DSD.ID   = T.idDepotSubDivision  
    left  join DepotSubDivision DSD_Ship  on DSD_Ship.ID   = T.idDepotSubDivision_Shipper  
    --left  join Users U               on U.ID     = TR.idUsers  
    left  join Users USign           on lower(USign.Name) = lower(SYSTEM_USER)    -- Пользователь, который подписывает  
    --left  join UsersSignAutority USA on USign.GUID  = USA.guidUsers and  
    --                                    SH.Date    >= USA.DateBegin and  
    --                                    SH.Date    <= USA.DateEnd  
    left  join Users UT              on UT.ID     = T.idUsers  
    left  join Config CF             on CF.Name  = 'FormatTypeOfGPName'  
    --left  join Config CF1           on CF1.Name = 'bCalcFactNumUniqueForShipedTask'  
    left  join Config CPU            on CPU.Name = 'bPriceUnitInCalcFact'  
    left  join Config CCover         on CCover.Name  = 'nGlassMarkCovering'   -- тип маркировки покрытия  
    left  join (select top 1 * from Unit where nTypeUnit = 1) UArea  on UArea.nTypeUnit  = 1  
    left  join (select top 1 * from Unit where nTypeUnit = 2) UCount on UCount.nTypeUnit = 2  
    --left  join TripTransport        on TripTransport.ID = SH.idTripTransport  
    left  join DeliveryAddress DA   on DA.ID  = T.idDeliveryAddress  
    left  join NDS                  on NDS.ID   = T.idNDS  
  where  
    --TR.idShip = @idShip  
    T.ID = @idTask  
    --and Len(IsNull(T.NumCalcFact, '')) = 0  
    and PD.Type = case when @bOtherProduction = 1 then PD.Type else 1       end  
    --and T.ID    = case when @idTask           = 0 then T.ID    else @idTask end  
  group by  
    T.ID,  
    IsNull(T.idTaskType, 1),  
    T.Num,  
    T.AccountNum,  
    T.ForAccountNum,  
    T.A_NumCalcFact,  
    T.DatePayDoc,  
    T.NumCalcFact,  
    T.NumCalcFact_Dealer,  
    T.AddressDelivery,  
    T.Date,  
    T.GUID,  
    T.Area,  
    IsNull(T.ClientNum, ''),  
    T.DateComplite,  
    IsNull(T.Komission, ''),  
    T.CalcType,  
    C.Name,  
    C.NameFull,  
    IsNull(C.Adress, ''),  
    C.AdressSubDiv,  
    IsNull(C.Country, 'Российская Федерация'),  
    IsNull(C.Tel, ''),  
    IsNull(C.OKPO, ''),  
    IsNull(C.UNN, ''),  
    IsNull(C.KPP, ''),  
    IsNull(CB_C.KS, ''),  
    IsNull(BK_C.BIC, ''),  
    IsNull(C.OKOHX, ''),  
  IsNull(CB_C.RS, ''),  
    IsNull(BK_C.Name, ''),  
    IsNull(C.ChiefName, ''),  
    IsNull(C.AccountantName, ''),  
    IsNull(C.SendEmailName, ''),  
    IsNull(C.eMail, ''),  
    IsNull(C.CargoReciever, ''),  
    C.bGPNameClientToCSV,  
    IsNull(C.idDefaultAdress, 3),  
      
    IsNull(S.Name, ''),  
    IsNull(S.NameFull, ''),  
    IsNull(S.AlternativeName, ''),  
    IsNull(S.UNN, ''),  
    IsNull(S.Adress, ''),  
    IsNull(CB_S.RS, ''),  
    IsNull(BK_S.Name, ''),  
    IsNull(S.Tel, ''),  
    IsNull(S.Fax, ''),  
    IsNull(S.eMail, ''),  
    IsNull(S.Site, ''),  
    IsNull(S.OKOHX, ''),  
    IsNull(S.OKPO, ''),  
    IsNull(S.OGRN, ''),  
    IsNull(CB_S.KS, ''),  
    IsNull(BK_S.BIC, ''),  
    IsNull(S.KPP, ''),  
    S.CertificateNDS,  
    --Shipper.Name,  
    --Shipper.Adress,  
    --Shipper.AdressSubDiv,  
    --Shipper.ChiefName,  
    TC.ID,  
    TC.Name,  
    TC.NameFull,  
    TC.AlternativeName,  
    TC.UNN,  
    TC.City,  
    TC.Adress,  
    TC.AdressSubDiv,  
    TC.Tel,  
    TC.Fax,  
    TC.eMail,  
    TC.Site,  
    TC.OKOHX,  
    TC.OKPO,  
    TC.OGRN,  
    TC.KPP,  
    IsNull(TC.AccountantName, ''),  
    IsNull(TC.ChiefName, ''),  
    case when IsNull(DSD.bSignatureFromUser, 0) = 1  
         then S.AccountantName  
         else S.AccountantName  
         end,  
    case when IsNull(DSD.bSignatureFromUser, 0) = 1  
         then S.AccountantName  
         else S.ChiefName  
         end,  
    IsNull(S.AccountantName, ''),  
    IsNull(S.ChiefName, ''),  
    S.ShiperName,  
    IsNull(DSD.Address, ''),  
    IsNull(DSD_Ship.Address, ''),  
    IsNull(S.Country, 'Российская Федерация'),  
    IsNull(CSG.Name, ''),  
    IsNull(CSG.NameFull, CSG.Name),  
    IsNull(CSG.Adress, C.Adress),  
    CSG.AdressSubDiv,  
    IsNull(CSG.UNN, ''),  
    P.Num,  
    P.ID,  
    P.PriceS,  
    P.PriceNDS,  
    P.bShpros,  
    P.PriceNoNDS,  
    P.GPName,  
    P.GPNameClient,  
    case when PD.Type != 1  
       then PD.Name  
       else left(dbo.f_GetSpecialProductName(IsNull(CF.d_iNum, 0), PD.Name, P.GPName, P.CamCount, P.Thickness, P.Width, P.Height, IsNull(P.ComplexText, ''), IsNull(P.CommentClient, ''), P.ID, P.Num, 0), 128)  
       end,  
    cast(floor(P.Width)  as varchar(5)),  
    cast(floor(P.Height) as varchar(5)),  
    P.Area,  
    IsNull(P.IsPriceByCount, 0),  
    P.PriceByM,  
    cast(IsNull(P.Thickness, 0) as varchar(3)),  
    IsNull(P.Commentary, ''),  
    PD.Name,  
    IsNull(DSD.Name, ''),  
    IsNull(DSD.Tel, ''),  
    IsNull(DSD.ManagerName, ''),  
    IsNull(DSD.AddTo_NumInvoice, ''),  
    DSD.KPP,  
    IsNull(USign.OrderToSign, ''),  
    --P.ID,  
    P.CamCount,  
    P.Thickness,  
    P.Width,  
    P.Height,  
    C.ID,  
    left(dbo.f_GetSpecialProductName(IsNull(CF.d_iNum, 0), PD.Name, P.GPName, P.CamCount, P.Thickness, P.Width, P.Height, IsNull(P.ComplexText, ''), IsNull(P.CommentClient, ''), P.ID, P.Num, 0), 128),  
    IsNull(DSD.HeaderTN, ''),  
    PD.Type,  
    IsNull(CC.Name, ''),  
    IsNull(CC.ContractNum, ''),  
    CC.Date,  
    --NDS.NDS,  
    CF.d_iNum,  
    CPU.d_iNum,  
    CCover.d_iNum,  
    IsNull(P.CommentClient, ''),  
    P.ComplexText,  
    UCount.Code_OKEI,  
    UArea.Code_OKEI,  
    IsNull(T.Commentary, ''),  
    UT.Name,  
    T.idDepotSubDivision,  
    DA.Name,  
    CSG.AdressSubDiv,  
    IsNull(CSG.Country, 'Российская Федерация'),  
    CSG.Adress,  
    NDS.NDS,  
    NDS.Name,  
    T.SumNDS,   
    T.SumNoNDS,  
    T.SumNDS + T.SumNoNDS 
      
  create table #ProjectPrice             -- Позиции накладной по заказу  
  (  
    idProject           int,  
    idTask              int,  
    nCalcType           int,  
    SumPrice_Ship_NDS   decimal(18, 2),  -- Сумма по отгрузке с НДС  
    SumPrice_Pos_NDS    decimal(18, 2),  -- Сумма по позиции  С НДС  
  
    PriceNoNDS_M2       decimal(18, 2),  -- Цена за м2 без НДС  
    PriceWithNDS_M2     decimal(18, 2),  -- Цена за м2 с НДС  
      
    SumPrice_Ship_NoNDS decimal(18, 2),  -- сумма по отгрузке без НДС  
    SumPrice_Pos_NoNDS  decimal(18, 2),  -- сумма по позиции  без НДС  
  
NDS_Ship            decimal(18, 2)   -- Су      мма НДС по позиции  
  )      
      
  insert into #ProjectPrice  
  (  
    idProject,  
    idTask,  
    nCalcType,  
  
    SumPrice_Ship_NDS,  
    SumPrice_Pos_NDS,  
  
    PriceNoNDS_M2,  
    PriceWithNDS_M2,  
  
    SumPrice_Ship_NoNDS,  
    SumPrice_Pos_NoNDS  
  )  
  select   
    P.ID,    
    T.ID,  
    T.CalcType,  
  
    case T.CalcType when 3  
      then Round(Round(Cast(Sum(P.Area) * P.PriceNoNDS as decimal(18,4)), 2) * ((100 + @Tax_rate)/100), 2)  -- Ставка НДС 20%  
      else sum(P.SumWithNDS / case IsNull(P.nCount, 0) when 0 then 1 else P.nCount end)  
    end as PriceWithNDS,                                       -- цена ед. продукции с НДС  
                                                               -- Сумма по позиции делённая на количество штук в позиции  
    P.SumWithNDS,                                              -- стоимость позиции С НДС  
    P.PriceNoNDS_M2 * case IsNull(P.nCount, 0) when 0 then 1 else P.nCount end as PriceNoNDS_M2,  
    P.PriceWithNDS_M2 * case IsNull(P.nCount, 0) when 0 then 1 else P.nCount end as PriceWithNDS_M2,  
    Round(Cast(SUM(P.Area)*P.PriceNoNDS as decimal(18,4)),2),  -- цена без НДС ед. продукции  
    P.SumNoNds                                                 -- сумма без НДС по позиции    
  from  
    BarCode B  
   inner join Project    P on P.ID  = B.idProject  
    inner join Task       T on T.ID  = P.idTask  
    left  join Transport TR on TR.ID = B.idTransport  
  
  where  
    P.ID in (select distinct idProject from #Temp)   
  group by   
    P.ID,    
    P.SumWithNDS,  
    P.SumNoNds,  
    T.ID,  
    T.CalcType,  
    P.PriceNoNDS,  
    P.PriceNoNDS_M2,  
    P.PriceWithNDS_M2,  
    nCount  
  
  --select * from #ProjectPrice  
  
  -- Корректировка сумм по позициям:  
  
  update #ProjectPrice set   
    #ProjectPrice.SumPrice_Ship_NDS   = #ProjectPrice.SumPrice_Ship_NDS   + (Remain.SumPrice_Pos_NDS   - Remain.SumPrice_NDS),  
    #ProjectPrice.SumPrice_Ship_NoNDS = #ProjectPrice.SumPrice_Ship_NoNDS + (Remain.SumPrice_Pos_NoNDS - Remain.SumPrice_NoNDS)  
  from   
    #ProjectPrice inner join  
    (        
      select   
        idProject,  
        max(idTask)              as idTask_Max,  
          
        sum(SumPrice_Ship_NDS)   as SumPrice_NDS,  
        SumPrice_Pos_NDS,  
  
        sum(SumPrice_Ship_NoNDS) as SumPrice_NoNDS,  
        SumPrice_Pos_NoNDS  
  
      from     
        #ProjectPrice  
      group by  
        idProject,     
        SumPrice_Pos_NDS,   
        SumPrice_Pos_NoNDS  
    ) Remain on #ProjectPrice.idProject = Remain.idProject  and   
                #ProjectPrice.idTask    = Remain.idTask_Max   
  where  
    isNull(nCalcType, 0 )  <> 3  
  
  -- Счёт с НДС   
  -- Записали, округлили                
  if @bCalcNDS = 1  
  begin  
    update #ProjectPrice set   
      NDS_Ship = SumPrice_Ship_NDS * @Tax_rate/(100 + @Tax_rate)             -- 1. Сумма НДС по позиции, Ставка НДС 20%  
    where  
     isNull(nCalcType, 0) <> 3  
  
    -- Грамотно вычли  
    update #ProjectPrice set   
      SumPrice_Ship_NoNDS = SumPrice_Ship_NDS - NDS_Ship     -- 2. Сумма без НДС  
    where  
      isNull(nCalcType, 0) <> 3  
    -- конец счёта с НДС  
  
    -- Счёт без НДС     
    update #ProjectPrice set   
      SumPrice_Ship_NDS = SumPrice_Ship_NoNDS * (100 + @Tax_rate)/100.0  -- 3. Сумма с НДС, Ставка НДС 20%  
    where  
      isNull(nCalcType, 0) = 3  
     
    -- Грамотно вычли  
    update #ProjectPrice set   
      NDS_Ship = SumPrice_Ship_NDS - SumPrice_Ship_NoNDS     -- 4. Сумма НДС  
    where  
      isNull(nCalcType, 0) = 3  
    -- конец счёта без НДС  
  end  
  --select * from #ProjectPrice  
  
  create table #TaskProp                                         -- Суммирующие данные по заказу в данной отгрузке, по одному заказу будет одна строка  
  (  
    idTask         int,  
    TaskPrice      decimal(18, 2),                               -- Сумма по отгрузке  
    PricePhrase    varchar(128) collate Cyrillic_General_CI_AS,  -- От этого поля можно отказаться, если отчеты перевести в стимул. TTN_1T.mrt обходится без него.  
    MassPhraseTonn varchar(64)  collate Cyrillic_General_CI_AS,  -- От этого поля можно отказаться, если отчеты перевести в стимул. TTN_1T.mrt обходится без него.  
    MassPhraseKg   varchar(64)  collate Cyrillic_General_CI_AS,  -- От этого поля можно отказаться, если отчеты перевести в стимул. TTN_1T.mrt обходится без него.  
    nCountPyramid  int,  
    PyramidList    varchar(1024)  
  )    
  
  insert into #TaskProp  
  select  
    #Temp.idTask,  
    sum(               round(#ProjectPrice.SumPrice_Ship_NDS, 2))  as TaskPrice,  
    dbo.RubPhrase (sum(round(#ProjectPrice.SumPrice_Ship_NDS, 2))) as PricePhrase,  
    dbo.MassPhrase(round(sum(Mass),        0), 0)                  as MassPhraseTonn,  
    dbo.MassPhrase(round(sum(Mass * 1000), 0), 1)                  as MassPhraseKg,  
    0        as nCountPyramid,  
    ''       as PyramidList  
  from   
    #Temp inner join #ProjectPrice on #ProjectPrice.idProject = #Temp.idProject and #ProjectPrice.idTask = @idTask  
  group by  
    #Temp.idTask  
  
  declare @BarCodePrefix varchar(32)  
  
  select @BarCodePrefix = d_string from Config where name = 'NumCalcFact_BarCodePrefix'  
  
  declare @nLineCount  int  
  
  select @nLineCount = count(1) from #Temp  
  
  select @nLineCount = isnull(@nLineCount, 0)  
  
  -- Сумма по заказу для отладки:  
  --select * from #TaskProp  
  
  declare  
    @usaName      varchar(128),  
    @usaOrderNum  varchar(128),  
    @usaOrderDate varchar(128),  
    @usaOrderPost varchar(128)  
  
  select   
    @usaName      = InvoiceResponsName_1,  
    @usaOrderNum  = InvoiceOrderNum_1,  
    @usaOrderDate = convert(varchar(64), InvoiceOrderDate_1, 104),  
    @usaOrderPost = InvoiceOrderPost_1  
  from  
    UsersSignAutority  
  where  
    ID = @idUserSignAuthority  
  
  -- STIS 2015-09-04 добавлены из таблицы транспорт num,DeliveryNum номера Расходной накладной и счёта фактуры  
  -- Позиции накладной:  
  select  
    T.*,  
    TP.TaskPrice,  
    TP.PricePhrase,  
    TP.MassPhraseKg,  
    TP.MassPhraseTonn,  
    T.TaskNum                         as RashodnayaNakladnaya,  
    T.TaskNum                         as SchetFaktura,  
    Consignor.Name                    as ConsignorName,  
    Consignor.NameFull                as ConsignorNameFull,  
    Consignor.Adress                  as ConsignorAdress,  
    Consignor.UNN                     as ConsignorUNN,  
    Consignor.KPP                     as ConsignorKPP,  
    Consignor.AdressSubDiv            as ConsignorAdressSubDiv,  
    TP.nCountPyramid,  
    TP.PyramidList,  
    #ProjectPrice.SumPrice_Ship_NDS   as PriceWithNDS,  
    #ProjectPrice.PriceNoNDS_M2,  
    #ProjectPrice.PriceWithNDS_M2,  
    #ProjectPrice.NDS_Ship            as NDS,  
    #ProjectPrice.SumPrice_Ship_NoNDS as SumNoNDS,  
    'Счет №' + T.TaskNum + ' от ' + dbo.f_FormatDate(T.TaskDate, 'DD.MM.YY') + ', ' +  
    'предварительный расчет-заказ №' + T.AccountNum + ' от ' + dbo.f_FormatDate(T.TaskDate, 'DD.MM.YY') as Base,  
    'Квадратный метр'as UnitName,  
    ''               as UnitCode,  
    ''               as ViewPack,  
    ''               as nCountVM,  
    @Tax_rate        as NDSTax,     -- Ставка НДС 20%  
      
    -- Доп.поля для XLS  
    convert(varchar(64), T.DateComplete, 104) as InvoiceDateStr,  
    convert(varchar(64), dbo.f_TruncDate(getdate()), 104) as TodayDateStr,  
      
  
    case when #ProjectPrice.NDS_Ship > 0 then 1 else 2 end as UPD_State,  
    case when T.idTaskType = 1 then T.NumCalcFact_Dealer else T.NumCalcFact end as NumClacFact_Show,  
    convert(varchar(64), T.DateComplete, 104) as DateCompleteStr,  
  
    --case when T.idTaskType = 1 then T.TechCompanyNameFull else T.SellerName end as SellerName_Show,  
--    T.SellerNameFull + '(' +  T.SellerName + ')'  as SellerName_Show,  
    T.SellerNameFull  as SellerName_Show,  
      
    case when T.idTaskType = 1 then T.TechCompanyAdress   else T.SellerAdress end as SellerAdress_Show,  
  
    /*  
    case when T.idTaskType = 1   
      then T.TechCompanyUNN + ' / ' + T.TechCompanyKPP    
         else T.SellerUNN + ' / ' + T.SellerKPP   
    end as UNN_KPP_Show,*/  
  
    T.SellerUNN + '/' + T.SubDivisionKPP  as UNN_KPP_Show,  
  
    case when T.idTaskType = 1   
         then T.TechCompanyNameFull + ' ИНН/КПП ' + T.TechCompanyUNN + ' / ' + T.TechCompanyKPP    
         else T.SellerName + ' ИНН/КПП ' + T.SellerUNN + ' / ' + T.SellerKPP   
    end as SellerName_UNN_KPP_Show,  
  
  
    T.SellerName + ' ИНН ' + T.SellerUNN as SellerName_UNN_Show,  
  
    /*  
    case when T.GPName = 'Доставка'   
         then ''  
         else T.TechCompanyNameFull + ' ' + T.TechCompanyAdressSubDiv   
    end as Shipper_Info,  
    */  
  
    T.SellerName + ' ' + T.SubDivisionAddress as Shipper_Info,  
    T.ConsigneeNameFull + ' ' + T.AdressSubDiv as Consignee_Info,  
  
    /*case when T.GPName = 'Доставка'   
         then ''  
         else T.ConsigneeNameFull + ' ' +   
              case when isnull(T.ConsigneeAdress, '') <> '' then T.ConsigneeAdress else T.ClientAdress end  
    end as Consignee_Info,*/  
  
    case when isnull(T.DatePayDoc, '') = '' then '' else convert(varchar(64), T.DatePayDoc, 104) end as DatePayDocStr,  
  
    T.ClientUNN + ' / ' + T.ClientKPP as Client_UNN_KPP,  
  
    '*' + isnull(@BarCodePrefix, '') + ltrim(str(T.NumCalcFact)) + '*' as BC_NumCalcFact,  
  
    case   
      when T.ProductType = 3   
      then replace(  
             replace(T.GPName, 'Доставка', 'Транспортные услуги по перевозке стеклопакетов'),  
             'Шаблон', 'Услуга по замеру и изготовлению шаблона')  
      else case when T.CamCount = 0 then 'Стекло ' else 'Стеклопакет ' end +  
           case when T.CamCount > 0 then '' else '' end  +  
           T.GPName +  
           case when T.bShpros <> 0 then ' ' + T.RasInfoText + ' ' + ltrim(str(T.RasLength)) + 'мм' else '' end  
    end as GPNameStr,  
  
    case when #ProjectPrice.NDS_Ship = 0 then 'Без НДС' else ltrim(cast(#ProjectPrice.NDS_Ship as varchar(20))) end as NDS_Str,  
  
    #ProjectPrice.NDS_Ship as NDS_Num,  
  
    --isnull(T.OrderToSign, T.SellerChiefName) as OrderToSign_Str,  
    isnull(T.OrderToSign, T.SellerAccountantName) as SellerAccountantName_Str,  
  
    case when len(T.SellerUNN) > 10 then T.SellerChiefName else '' end as SellerChiefName_Str,  
    case when len(T.SellerUNN) > 10 then T.SellerCertificateNDS else '' end as SellerCertificateNDS_Str,  
  
    /*  
    case when isnull(T.ContractName, '') = '' or lower(T.ContractName) = 'без основного договора'  
         then ''   
         else 'Договор' +   
              case when isnull(T.ContractNum, '') = ''   
                   then ''  
                   else ' № ' + T.ContractNum +  
                   case when T.ContractDate is null then '' else convert(varchar(64), T.ContractDate, 104) end  
              end +  
              case when isnull(T.ClientNum, '') = ''  
                   then ''  
                   else   
                   case when left(lower(T.ClientNum), 6) = 'заявка'  
                        then ' ' + T.ClientNum  
                        else ' Заявка: ' + T.ClientNum  
                   end  
              end  
    end +  
    case when isnull(T.TaskNum, '') <> ''  
         then ' Счёт № ' + T.TaskNum + ' от ' + convert(varchar(64), T.TaskDate, 104)  
    end  
    as ClientContract_Str,  
    */  
  
    'Счёт на оплату № ' + T.TaskNum + ' от ' + convert(varchar(64), T.TaskDate, 104) +   
    ' (задание № ' + T.AccountNum + ') Заявка ' + T.ClientNum as ClientContract_Str,  
  
     convert(varchar(64), T.TaskDate, 104) as TaskDateStr,  
  
    /*  
    case when isnull(T.ShipperName, '') = '' or T.ShipperName = T.SellerName  
         then 'Товарно-транспортная накладная и (или) транспортная накладная № ' + T.NumCalcFact +   
              ' от ' + convert(varchar(64), T.DateComplete, 104) + ' г.; итого отгружено ' + ltrim(str(SumTask.SumCountArea)) + ' м2'  
         else 'транспортная накладная №' + case when T.GPName = 'Доставка' then T.ForNumCalcFact else T.NumCalcFact end +   
              ' ' + T.AddTo_NumInvoice + ' от ' + convert(varchar(64), T.DateComplete, 104)  
    end as TTN_Str,  
    */  
  
    'транспортная накладная № '+ T.NumCalcFact + T.AddTo_NumInvoice+ ' от ' + convert(varchar(64), T.DateComplete, 104) as TTN_Str,  
  
    convert(varchar(64), T.DateComplete, 104) as DateComplete_Str,  
  
    T.NumCalcFact + '' + T.AddTo_NumInvoice as NumCalcFactAdd,  
  
    '№ п/п 1-' + ltrim(str(@nLineCount)) +' №' as LineCountStr,  
  
    '№ п/п 1-' + ltrim(str(@nLineCount))       as LineCountStr1,  
  
    @usaName      as SignPerson,  
    @usaOrderNum  as IONum,  
    @usaOrderDate as IODate,  
    @usaOrderPost as IOPost,  
  
    @usaOrderNum + ' от ' + @usaOrderDate as IONumDate,  
  
    @usaName + 'по приказу ' + @usaOrderNum + ' от ' + @usaOrderDate as OrderToSign_Str,  
  
    CF.d_string as TTN_Chief_F,  
    CI.d_string as TTN_Chief_I,  
    CO.d_string as TTN_Chief_O  
  
  from   
    #Temp T inner join #ProjectPrice    on #ProjectPrice.idProject = T.idProject and #ProjectPrice.idTask = @idTask  
            inner join #TaskProp TP     on TP.idTask = T.idTask  
            left  join DepotSubDivision on T.idDepotSubDivision                = DepotSubDivision.ID   
            left  join Client Consignor on DepotSubDivision.idClient_Consignor = Consignor.ID  
            left join   
            (  
              select    
                TMP.idTask,  
                round(sum(nCountArea), 3) as SumCountArea  
              from  
                #Temp TMP  
              group by  
                TMP.idTask  
            ) SumTask on T.idTask = SumTask.idTask  
  
            left  join Config CF on CF.Name = 'TTN_ChiefFamily'  
            left  join Config CI on CI.Name = 'TTN_ChiefName'  
            left  join Config CO on CO.Name = 'TTN_ChiefO'  
  where  
    T.idTask = @idTask                             
  
  drop table #TaskProp  
  drop table #Temp  
  drop table #ProjectPrice  
  
  set nocount off  
end  

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_UPD_Task_XLS_Izolux_Export.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_UpdateDepTransDocDateByTask.sql'
go

-- ============================================================
-- File: SP\sp_UpdateDepTransDocDateByTask.sql
-- ============================================================
 if object_id('sp_UpdateDepTransDocDateByTask', 'P') is not null
  drop procedure dbo.sp_UpdateDepTransDocDateByTask
go 
  -- [AO] автоматически присвоить дату документа на основании даты отгрузки когда проставлена счет фактура по складу 0, и дату изготовления по складу 2  
create procedure dbo.sp_UpdateDepTransDocDateByTask @dateFrom  datetime = null, @dateTo datetime = null  
as  
begin  
  set nocount on  
    
  if @dateFrom is null or @dateFrom = 0
    set @dateFrom = dateadd(month, datediff(month, 0, getdate()) - 1, 0)

  if @dateTo is null or @dateTo = 0
    set @dateTo = eomonth(getdate())
  declare @nDateType int  
  select  @nDateType = DataCalc from Config where Name = 'nDepGPDateType'  
  
  
  if @dateFrom is null  
    set @dateFrom = cast(getdate() as date)   
  
  if @dateTo is null  
    set @dateTo = cast(getdate() as date)   
  
  
  -- [AO] дата отгрузки когда проставлена счет фактура только по складу 0, по складу 2 дата изготовления  
  if isnull(@nDateType, 0) = 6  
  begin  
    update DT  
    set   
    bEditManually = case   
        when isnull(bEditManually,0) = 1 then 1  
        else 2  
    end,  
    DocDate =  
      cast(   
        case   
          when DT.is1 = 1 and isnull(T.NumCalcFact, '') != '' then T.DateComplite  
          when DT.is2 = 1 then T.DateCompliteGP  
          else DT.DocDate  
        end  
      as date)  
    from DepTrans dt  
    inner join Task t on T.ID = DT.idTask  
    where  
      (  
        case   
          when DT.is1 = 1 and isnull(T.NumCalcFact, '') != '' then T.DateComplite  
          when DT.is2 = 1 then T.DateCompliteGP  
        end >= @dateFrom  
      )  
      and  
      (  
        case   
          when DT.is1 = 1 and isnull(T.NumCalcFact, '') != '' then T.DateComplite  
          when DT.is2 = 1 then T.DateCompliteGP  
        end <= @dateTo  
      )  
      and not exists (  
        select 1  
        from DepClosePeriod  
        where   
          DepClosePeriod.idDepotSubDivision = t.idDepotSubDivision and  
          DT.DocDate < DepClosePeriod.DocDate  
     )  
     and  
     (  
       case   
         when DT.is1 = 1 and isnull(T.NumCalcFact, '') != '' then T.DateComplite  
         when DT.is2 = 1 then T.DateCompliteGP  
       end <= @dateTo  
     )  
     and  
     isnull(dt.bEditManually,0) != 1  
  end  
end  

go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_UpdateDepTransDocDateByTask.sql'
go

print convert(varchar, getdate(), 20) + ' : start SP\sp_WriteMater_Perim.sql'
go

-- ============================================================
-- File: SP\sp_WriteMater_Perim.sql
-- ============================================================
if object_id('dbo.sp_WriteMater_Perim', 'P') is not null
  drop procedure dbo.sp_WriteMater_Perim
go


create procedure sp_WriteMater_Perim  @idProject int,
                                      @idObject  int,
                                      @idProduct int,
                                      @nClass    smallint,
                                      @Perim     int,
                                      @idProjectItem int,
                                      @bCurve          bit = 0,
                                      @bUseTypeSealant bit = 0,
                                      @idSealant       int,
                                      @Width           int = NULL,
                                      @Height          int = NULL
as
begin
  -- Новая sp_WriteMater_On передаёт также ширину и высоту.
  -- Здесь расход считается по готовому @Perim; размеры принимаем для совместимости.
  insert into WriteMater (idProject, idProjectItem, idObj, nObjType, idMaterial, SizeX, SizeY, MaterUse, MaterUseFactCoef, MaterUse0, nCount, idColor, idColorExt, Param1)
  select
    @idProject, @idProjectItem, @idObject, 3,    -- объект
    idMaterial, 0, 0,
    (@Perim + IsNull(SizeAdd, 0)) * IsNull(nCount, 1) * IsNull(Norm,     1) / 1000.0,
    (@Perim + IsNull(SizeAdd, 0)) * IsNull(nCount, 1) * IsNull(FactCoef, 1) / 1000.0,
    (@Perim + IsNull(SizeAdd, 0)) * IsNull(nCount, 1) * IsNull(Norm0,    1) / 1000.0,
    IsNull(nCount, 1),
    NULL, NULL, Param1
  from 
    WriteMaterRule
  where
    idProduct = @idProduct and nClass = @nClass
    and (Param = 0 or Param is NULL)
    and (nWriteType = 3                        -- общий периметр
         or (@bCurve = 0 and nWriteType = 29)  -- общий периметр без гибочника
         or (@bCurve = 1 and nWriteType = 28)  -- общий периметр с гибочником
        )
    and
    (
      @bUseTypeSealant = 0
      or idSealant is null                     -- правило не зависит от типа герметика
      or IsNull(idSealant, 1) = IsNull(@idSealant, 1) -- правило для выбранного типа герметика
    )
end
go


go
print convert(varchar, getdate(), 20) + ' : finish SP\sp_WriteMater_Perim.sql'
go

/* ============================================================
   Trigger
   ============================================================ */


print convert(varchar, getdate(), 20) + ' : start Trigger\t_DepTrans_insert_NumInovice.sql'
go

-- ============================================================
-- File: Trigger\t_DepTrans_insert_NumInovice.sql
-- ============================================================
if exists (select * from dbo.sysobjects where id = object_id(N'[dbo].[t_DepTrans_insert_NumInovice]') and OBJECTPROPERTY(id, N'IsTrigger') = 1)
drop trigger [dbo].[t_DepTrans_insert_NumInovice]
go

create trigger dbo.t_DepTrans_insert_NumInovice on DepTrans after insert
as
begin
  set nocount on

  declare
    @idDepTrans       int,
    @idDepDocType     int,
    @idUsers          int,
    @NumInvoice       varchar(10),
    @NumCalcFact      varchar(64),
    @is2              int

  select @idUsers = ID from Users where Name = SYSTEM_USER

  declare DepTransCursor cursor local fast_forward for
  select
    I.ID,
    I.idDepDocType,
    T.NumCalcFact,
    IsNull(I.is2, 0)
  from Inserted I
  left join Task T on T.ID = I.idTask
  where
    (
      (
        I.idDepDocType = 2 and
        IsNull(I.is2, 0) = 1
      )
      or
      (
        (
          nullif(trim(I.NumInvoice), '') is null or
          trim(I.NumInvoice) in ('РН-', 'РН--')
        ) and
        (
          (
            I.idDepDocType = 2 and
            IsNull(I.is1, 0) = 1 and
            nullif(trim(T.NumCalcFact), '') is not null and
            trim(T.NumCalcFact) <> '-'
          )
          or
          (
            I.idDepDocType = 1 and
            IsNull(I.is1, 0) = 1 and
            exists
            (
              select 1
              from DepName DN
              where
                DN.nType = 0 and
                (DN.ID = I.idDepName_Credit or DN.ID = I.idDepName_Debet)
            )
          )
        )
      )
    )
  order by I.DocDate, I.ID

  open DepTransCursor

  fetch next from DepTransCursor into @idDepTrans, @idDepDocType, @NumCalcFact, @is2

  while @@fetch_status = 0
  begin
    set @NumInvoice = null

    exec sp_GetNextDepTransNumInvoice @idDepDocType, @NumCalcFact, @NumInvoice output, @is2

    if nullif(trim(@NumInvoice), '') is not null
    begin
      update DepTrans
      set
        idUsers    = isNull(@idUsers, 0),
        NumInvoice = @NumInvoice
      where ID = @idDepTrans
    end

    fetch next from DepTransCursor into @idDepTrans, @idDepDocType, @NumCalcFact, @is2
  end

  close DepTransCursor
  deallocate DepTransCursor

  set nocount off
end
go

go
print convert(varchar, getdate(), 20) + ' : finish Trigger\t_DepTrans_insert_NumInovice.sql'
go

print convert(varchar, getdate(), 20) + ' : start Trigger\t_upd_Task.sql'
go

-- ============================================================
-- File: Trigger\t_upd_Task.sql
-- ============================================================
if exists (select * from dbo.sysobjects where id = object_id(N'[dbo].[t_upd_Task]') and OBJECTPROPERTY(id, N'IsTrigger') = 1)
drop trigger [dbo].t_upd_Task
go

create trigger t_upd_Task on Task after update  -- отрабатывает после всех обновлений  
as  
begin  
  set nocount on -- чтобы быстрей работало  
  
  -- [ok] при изменении подразделения считать заказ новым  
  
  if update(idDepotSubdivision)  
  begin  
    -- ID заказа с изменённым подразделением:  
    declare  @idTask_Change  int,   
             @idDepotSubDivision int  
  
    select     
      @idTask_Change      = Task.ID,  
      @idDepotSubDivision = IsNull(Deleted.idDepotSubDivision,0)  
    from Task, inserted, deleted  
    where Task.ID = inserted.ID and inserted.idDepotSubdivision <> deleted.idDepotSubdivision  
  
    if @idTask_Change is not NULL  
    begin  
      update B  
        set B.onReplication = 1  
      from Project P  
        inner join BarCode B on B.idProject = P.ID  
      where P.idTask = @idTask_Change and B.onReplication = 0  
  
      update Project  
        set onReplication = 1  
      from Project  
      where  
        Project.idTask = @idTask_Change and  
        Project.onReplication = 0  
    end  
  
    if @idDepotSubDivision > 0  
    begin  
      update Task  
          set nState = IsNull(Task.nState,0) | 16                -- Изменено подразделение  
      from Task, inserted, deleted  
      where  
        Task.ID = inserted.ID and  
        Task.ID = deleted.ID  and  
        inserted.idDepotSubdivision <> deleted.idDepotSubdivision and  
        deleted.idDepotSubdivision is not null  
    end  
  end  
  
  if update(AccountNum)  
  begin  
    update  
      Task  
    set  
      iAccountNum = dbo.f_ParseAccountNum(I.AccountNum)  
    from  
      Task T  
      inner join inserted I on T.ID = I.ID  
      inner join deleted  D on I.ID = D.ID  
    where  
      IsNull(I.AccountNum, '') != IsNull(D.AccountNum, '')  
  end  
  
  if update(idClient)  
     and exists (select I.ID from inserted I inner join deleted D on I.ID = D.ID where I.idClient != D.idClient)  
  begin  
    -- Подставим заказу свойства из таблицы клиента:  
    declare @idClientBank          int,  
            @idPricePeriod         int,  
            @idPricePeriodDiscount int,  
            @dtCurDate             datetime,  
            @idNDS                 int,  
            @idAreaCategory        int  
  
    set @idClientBank = 0  
  
    select top 1 @idClientBank = CB.ID  
    from inserted I  
      left join ClientBank CB on CB.idClient = I.idClient  
    order by  
      IsNull(CB.bDef, 0) desc  
  
    -- Проставим заказу ссылку на договор.  
    declare @idClientContract int  
    select top 1 @idClientContract = CC.ID  
    from inserted I  
      left join ClientContract CC on CC.idClient = I.idClient  
    order by  
      IsNull(CC.bDef, 0) desc  
  
    -- Проставим заказу прайс.  
    select @dtCurDate = floor(cast(GetDate() as float))  
  
    select top 1 @idPricePeriod = CPP.idPricePeriod  
    from inserted I  
      left join ClientPricePeriod CPP on CPP.idClient = I.idClient  
      left join PricePeriod PP        on PP.ID        = CPP.idPricePeriod  
    where IsNull(CPP.bActive, 0) != 0 and IsNull(PP.bDiscount, 0) = 0  
      and PP.DateBegin <= @dtCurDate and PP.DateEnd >= @dtCurDate  
    order by IsNull(PP.nPriority, 0)  
      
    select top 1 @idPricePeriodDiscount = CPP.idPricePeriod  
    from inserted I  
      left join ClientPricePeriod CPP on CPP.idClient = I.idClient  
      left join PricePeriod PP        on PP.ID        = CPP.idPricePeriod  
    where IsNull(CPP.bActive, 0) != 0 and IsNull(PP.bDiscount, 0) = 1  
      and PP.DateBegin <= @dtCurDate and PP.DateEnd >= @dtCurDate  
    order by IsNull(PP.nPriority, 0)  
  
    select top 1 @idAreaCategory = C.idAreaCategory  
    from inserted I  
      left join Client C on C.ID = I.idClient     
  
    -- НДС сказали брать от продавца(бухгалтера Максгласса и Спектра подтвердили)  
    --select top 1 @idNDS = C.idNDS from inserted I inner join Client C on C.ID = I.idClient  
  
    update T  
    set  
      T.idClientBank_Client    = IsNull(@idClientBank,          0),  
      T.idClientBank_Consignee = IsNull(@idClientBank,          0),  
      T.idClientContract       = IsNull(@idClientContract,      0),  
      T.idPricePeriod          = IsNull(@idPricePeriod,         0),  
      T.idPricePeriodDiscount  = IsNull(@idPricePeriodDiscount, 0),  
      T.idAreaCategory         = IsNull(@idAreaCategory,        0)--,  
      --T.idNDS                  = IsNull(@idNDS,                 T.idNDS)  
    from inserted I  
      inner join Task T on T.ID = I.ID  
  end  
  
  if update (idSeller)  
    and exists (select I.ID from inserted I inner join deleted D on I.ID = D.ID where I.idSeller != D.idSeller)  
  begin  
    -- Подставим заказу свойства из таблицы клиента:  
    set @idClientBank = 0  
    select top 1 @idClientBank = CB.ID  
    from inserted I  
      left join ClientBank CB on CB.idClient = I.idSeller  
    order by  
      IsNull(CB.bDef, 0) desc  
  
    -- НДС сказали брать от продавца(бухгалтера Максгласса и Спектра подтвердили)  
    select top 1 @idNDS = S.idNDS from inserted I inner join Client S on S.ID = I.idSeller  
  
    update T  
    set  
      T.idClientBank_Seller  = IsNull(@idClientBank, 0),  
      T.idClientBank_Shipper = IsNull(@idClientBank, 0),  
      T.idNDS                = IsNull(@idNDS,  T.idNDS)  
    from inserted I  
      inner join Task T on T.ID = I.ID  
  end  
  
  if update(idConsignee)  
    and exists (select I.ID from inserted I inner join deleted D on I.ID = D.ID where I.idConsignee != D.idConsignee)  
  begin  
    -- Проставим заказу банковские реквизиты.  
    set @idClientBank = 0  
    select top 1 @idClientBank = CB.ID  
    from inserted I  
      left join ClientBank CB on CB.idClient = I.idConsignee  
    order by  
      IsNull(CB.bDef, 0) desc  
  
    update T  
      set T.idConsignee            = I.idConsignee,  
          T.idClientBank_Consignee = IsNull(@idClientBank, 0)  
    from inserted I  
      inner join Task T on T.ID = I.ID  
  end  
  
  if update(idShipper)  
    and exists (select I.ID from inserted I inner join deleted D on I.ID = D.ID where I.idShipper != D.idShipper)  
  begin  
    -- Проставим заказу банковские реквизиты.  
    set @idClientBank = 0  
    select top 1 @idClientBank = CB.ID  
    from inserted I  
      left join ClientBank CB on CB.idClient = I.idShipper  
    order by  
      IsNull(CB.bDef, 0) desc  
  
    update T  
      set T.idShipper            = I.idShipper,  
          T.idClientBank_Shipper = IsNull(@idClientBank, 0)  
    from inserted I  
      inner join Task T on T.ID = I.ID  
  end  
  
  if update(Priority)  
  begin  
    update ManufTask  
      set ManufTask.Priority = inserted.Priority  
 from ManufTask  
      inner join inserted on inserted.ID = ManufTask.idTask  
  end    
  
  if update(idDeliveryAddress)  
  begin  
    update ManufTask  
      set ManufTask.AddressDelivery = IsNull(DA.Name, '')  
    from ManufTask  
      inner join inserted           on inserted.ID = ManufTask.idTask  
      left  join DeliveryAddress DA on DA.ID       = inserted.idDeliveryAddress  
  end    
  
  if update(bInvoiceReturned)  
  begin  
    update T  
      set T.DateInvoiceReturned      = getdate(),  
          T.ComputerNameReturned     = convert(varchar(32), HOST_NAME()),  
          T.DepotSubDivisionReturned = (select d_iNum from Config where Name = 'idDepotSubDivision')  
    from inserted I  
         inner join Task T on T.ID = I.ID  
    where I.bInvoiceReturned = 1  
  end  
  
  set nocount off  
end  

go
print convert(varchar, getdate(), 20) + ' : finish Trigger\t_upd_Task.sql'
go

print convert(varchar, getdate(), 20) + ' : start Trigger\T_UPD_w_ImportTask.sql'
go

-- ============================================================
-- File: Trigger\T_UPD_w_ImportTask.sql
-- ============================================================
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

go
print convert(varchar, getdate(), 20) + ' : finish Trigger\T_UPD_w_ImportTask.sql'
go

print convert(varchar, getdate(), 20) + ' : start Trigger\tr_Task_UpdateDepTransDocDate.sql'
go

-- ============================================================
-- File: Trigger\tr_Task_UpdateDepTransDocDate.sql
-- ============================================================
create or alter trigger dbo.tr_Task_UpdateDepTransDocDate
on dbo.Task
after update
as
begin
  set nocount on

  if trigger_nestlevel(object_id(N'dbo.tr_Task_UpdateDepTransDocDate')) > 1
    return

  if not (update(NumCalcFact) or update(DateComplite) or update(DateCompliteGP))
    return

  declare @TaskScan table
  (
    idTask int not null primary key,
    FirstScanTime datetime null
  )

  if update(DateCompliteGP)
  begin
    insert into @TaskScan (idTask, FirstScanTime)
    select
      I.ID,
      min(B.TimeScan)
    from inserted I
    left join dbo.Project P on P.idTask = I.ID
    left join dbo.BarCode B on B.idProject = P.ID and B.TimeScan is not null
    group by I.ID

    -- DateCompliteGP хранит время первого сканирования заказа на отгрузку
    update T
    set T.DateCompliteGP = TS.FirstScanTime
    from dbo.Task T
    inner join @TaskScan TS on TS.idTask = T.ID
    where
      (T.DateCompliteGP is null and TS.FirstScanTime is not null) or
      (T.DateCompliteGP is not null and TS.FirstScanTime is null) or
      T.DateCompliteGP <> TS.FirstScanTime
  end

  -- Склад 0
  if update(NumCalcFact) or update(DateComplite)
  begin
    update DT
    set
      DT.bEditManually = case
        when isnull(DT.bEditManually, 0) = 1 then 1
        else 2
      end,
      DT.DocDate = cast(I.DateComplite as date)
    from dbo.DepTrans DT
    inner join inserted I on I.ID = DT.idTask
    where
      DT.is1 = 1 and
      I.DateComplite is not null and
      trim(I.NumCalcFact) not in ('', '-') and
      (
        DT.DocDate is null or
        cast(DT.DocDate as date) <> cast(I.DateComplite as date)
      ) and
      not exists
      (
        select 1
        from dbo.DepClosePeriod DCP
        where
          DCP.idDepotSubDivision = I.idDepotSubDivision and
          DT.DocDate < DCP.DocDate
      )
  end

  if update(NumCalcFact)
  begin
    -- Исторический белый расход мог быть создан до появления счёт-фактуры.
    update DT
    set DT.NumInvoice = 'РН-' + trim(I.NumCalcFact)
    from dbo.DepTrans DT
    inner join inserted I on I.ID = DT.idTask
    where
      DT.idDepDocType = 2 and
      isnull(DT.is1, 0) = 1 and
      trim(isnull(DT.NumInvoice, '')) = '' and
      trim(isnull(I.NumCalcFact, '')) not in ('', '-')

    -- После появления счёт-фактуры возвращаем приход готовой продукции
    -- в ночную очередь, если расход склада 0 ещё не создан или не проведён.
    update ParentDT
    set ParentDT.bMaterWrite = 0
    from dbo.DepTrans ParentDT
    inner join inserted I on I.ID = ParentDT.idTask
    where
      ParentDT.idDepDocType = 1 and
      trim(isnull(I.NumCalcFact, '')) not in ('', '-') and
      (
        not exists
        (
          select 1
          from dbo.DepTrans ChildDT
          where ChildDT.idParent = ParentDT.ID and
                ChildDT.idDepDocType = 2 and
                isnull(ChildDT.is1, 0) = 1
        ) or
        exists
        (
          select 1
          from dbo.DepTrans ChildDT
          where ChildDT.idParent = ParentDT.ID and
                ChildDT.idDepDocType = 2 and
                isnull(ChildDT.is1, 0) = 1 and
                isnull(ChildDT.bWrite, 0) <> 2
        )
      )
  end

  -- Склад 2:
  if update(DateCompliteGP)
  begin
    update DT
    set
      DT.bEditManually = case
        when isnull(DT.bEditManually, 0) = 1 then 1
        else 2
      end,
      DT.DocDate = cast(TS.FirstScanTime as date)
    from dbo.DepTrans DT
    inner join inserted I on I.ID = DT.idTask
    inner join @TaskScan TS on TS.idTask = I.ID
    where
      DT.is2 = 1 and
      TS.FirstScanTime is not null and
      (
        DT.DocDate is null or
        cast(DT.DocDate as date) <> cast(TS.FirstScanTime as date)
      ) and
      not exists
      (
        select 1
        from dbo.DepClosePeriod DCP
        where
          DCP.idDepotSubDivision = I.idDepotSubDivision and
          DT.DocDate < DCP.DocDate
      )
  end
end

go
print convert(varchar, getdate(), 20) + ' : finish Trigger\tr_Task_UpdateDepTransDocDate.sql'
go

print convert(varchar, getdate(), 20) + ' : start Trigger\trg_GlassProcessing_SetTimeMarkManufact.sql'
go

-- ============================================================
-- File: Trigger\trg_GlassProcessing_SetTimeMarkManufact.sql
-- ============================================================
if object_id(N'dbo.trg_GlassProcessing_SetTimeMarkManufact', N'TR') is not null
    drop trigger dbo.trg_GlassProcessing_SetTimeMarkManufact
go

-- Гарантия что установим TimeManufact после того как проставим готовность
create trigger dbo.trg_GlassProcessing_SetTimeMarkManufact
on dbo.GlassProcessing
after insert, update
as
begin
    set nocount on

    -- Защита от повторного входа после update внутри триггера
    if trigger_nestlevel() > 1
        return

    update GP
    set
        GP.TimeMarkManufact =
            case
                -- Готовность только что поставили
                when isnull(I.bFinished, 0) = 1
                 and isnull(D.bFinished, 0) = 0
                then
                    case
                        -- Новая запись, дата уже передана приложением
                        when D.ID is null 
                         and I.TimeMarkManufact is not null
                            then I.TimeMarkManufact

                        -- При обновлении приложение передало новую дату
                        when D.ID is not null
                         and I.TimeMarkManufact is not null
                         and
                         (
                             D.TimeMarkManufact is null
                             or I.TimeMarkManufact <> D.TimeMarkManufact
                         )
                            then I.TimeMarkManufact

                        -- Когда в диалге ИзоГласс просто поставили галку готовности, а дату не передали
                        else getdate()
                    end

                -- Готовность сняли
                when isnull(I.bFinished, 0) = 0
                 and isnull(D.bFinished, 0) = 1
                    then null

                else GP.TimeMarkManufact
            end
    from dbo.GlassProcessing GP
    inner join inserted I on I.ID = GP.ID
    left join deleted D on D.ID = I.ID
    where
        (
            isnull(I.bFinished, 0) = 1
            and isnull(D.bFinished, 0) = 0
        )
        or
        (
            isnull(I.bFinished, 0) = 0
            and isnull(D.bFinished, 0) = 1
        )
end
go

go
print convert(varchar, getdate(), 20) + ' : finish Trigger\trg_GlassProcessing_SetTimeMarkManufact.sql'
go

print convert(varchar, getdate(), 20) + ' : start Trigger\trg_GlassProcessing_UpdateSawTaskCompletion.sql'
go

-- ============================================================
-- File: Trigger\trg_GlassProcessing_UpdateSawTaskCompletion.sql
-- ============================================================
create or alter trigger dbo.trg_GlassProcessing_UpdateSawTaskCompletion
on dbo.GlassProcessing
after insert, update, delete
as
begin
    set nocount on

    -- GlassProcessing триггер обновляет дату готовности и ставит галку готовности
    if exists (select 1 from inserted)
       and exists (select 1 from deleted)
       and not (
           update(bFinished)
           or update(TimeProcessingComplete)
           or update(TimeMarkManufact)
           or update(idGlassDetails)
           or update(idSectorManufact)
       )
        return

    declare @Affected table (idSawTaskMain int primary key)

    insert into @Affected (idSawTaskMain)
    select GD.idSawTaskMain
    from inserted I
        inner join dbo.GlassDetails GD on GD.ID = I.idGlassDetails
    where GD.idSawTaskMain is not null

    union

    select GD.idSawTaskMain
    from deleted D
        inner join dbo.GlassDetails GD on GD.ID = D.idGlassDetails
    where GD.idSawTaskMain is not null

    update STM
    set
        bMaked = Result.IsComplete,
        DateCompliteSaw = Result.CompletedAt
    from dbo.SawTaskMain STM
        inner join @Affected A on A.idSawTaskMain = STM.ID
        cross apply
        (
            select
                count(*) as CutCount,
                sum(case when isnull(GP.bFinished, 0) = 0 then 1 else 0 end) as UnfinishedCount,
                sum(case when GP.TimeMarkManufact is null then 1 else 0 end) as MissingTimeCount,
                max(GP.TimeMarkManufact) as LastCutTime
            from dbo.GlassDetails GD
                inner join dbo.GlassProcessing GP on GP.idGlassDetails = GD.ID
            where GD.idSawTaskMain = STM.ID
                and GP.idSectorManufact = 1
        ) Cuts
        cross apply
        (
            select
                case when Cuts.CutCount > 0 and isnull(Cuts.UnfinishedCount, 0) = 0
                     then 1 else 0 end as IsComplete,
                case when Cuts.CutCount > 0
                           and isnull(Cuts.UnfinishedCount, 0) = 0
                           and isnull(Cuts.MissingTimeCount, 0) = 0
                     then Cuts.LastCutTime else null end as CompletedAt
        ) Result
    where isnull(STM.bMaked, 0) <> Result.IsComplete
       or isnull(STM.DateCompliteSaw, '19000101')
          <> isnull(Result.CompletedAt, '19000101')
end
go

go
print convert(varchar, getdate(), 20) + ' : finish Trigger\trg_GlassProcessing_UpdateSawTaskCompletion.sql'
go

print convert(varchar, getdate(), 20) + ' : update script finished'
go
