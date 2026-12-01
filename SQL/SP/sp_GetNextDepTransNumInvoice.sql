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
