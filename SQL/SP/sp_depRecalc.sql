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
