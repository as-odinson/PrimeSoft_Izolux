declare  @ID int
select   @ID = ID from Config where Name = 'bNeedEqual_DepTransNumInvoice_To_TaskNumCalcFact'
if       @ID is NULL
begin
  insert into Config (Name, d_iNum, Descr) values ('bNeedEqual_DepTransNumInvoice_To_TaskNumCalcFact', 1, 'нужно соответствие счет фактуры заказа с расходной накладной')
end
go

if not exists
(
  select 1
  from Config
  where Name = 'LastNumInvoiceDepTrans_RN' and DataCalc = 0
)
begin
  insert into Config (Name, DataCalc, d_iNum, Descr)
  values ('LastNumInvoiceDepTrans_RN', 0, 0, 'Последний номер расходной накладной склада №2')
end
go

if not exists (select top 1 1 from Config where Name = 'nStateForReportType')
begin
  insert into Config (Name, d_iNum, Descr) values ('nStateForReportType', 1, 'включать фильтр по предзаказу для отчета Объем производства Рубли ИЗО')
end
go

-- Опция: Не использовать воскресенье для формирования календаря планирования
if exists (select 1 from Config where Name = 'WeekEndSunDayIsWork')
  update Config set d_iNum = 1 where Name = 'WeekEndSunDayIsWork'
else
  insert into Config (Name, d_iNum) values ('WeekEndSunDayIsWork', 1)
go

-- Опция: Не вставлять дату отгрузки при импорте из Excel нужно чтобы вставлялась
if exists (select 1 from Config where Name = 'bHideDateCompliteOnImport')
  update Config set d_iNum = 0 where Name = 'bHideDateCompliteOnImport'
else
  insert into Config (Name, d_iNum) values ('bHideDateCompliteOnImport', 0)
go

--дата списания по складу 2 должна быть как дата изготовления
update DepNameMaterGroup set nDateType = 6 where GUID in ('34756F27-7EAA-4025-8590-11EE465750B5', 'E24ACAB5-3DFB-4801-8D2F-DB276FD7B753')
