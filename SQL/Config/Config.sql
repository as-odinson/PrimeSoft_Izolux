declare  @ID int
select   @ID = ID from Config where Name = 'bNeedEqual_DepTransNumInvoice_To_TaskNumCalcFact'
if       @ID is NULL
begin
  insert into Config (Name, d_iNum, Descr) values ('bNeedEqual_DepTransNumInvoice_To_TaskNumCalcFact', 1, 'нужно соответствие счет фактуры заказа с расходной накладной')
end
go


if not exists (select top 1 1 from Config where Name = 'nStateForReportType')
begin
  insert into Config (Name, d_iNum, Descr) values ('nStateForReportType', 1, 'включать фильтр по предзаказу для отчета Объем производства Рубли ИЗО')
end
go

--дата списания по складу 2 должна быть как дата изготовления
update DepNameMaterGroup set nDateType = 6 where GUID in ('34756F27-7EAA-4025-8590-11EE465750B5', 'E24ACAB5-3DFB-4801-8D2F-DB276FD7B753')