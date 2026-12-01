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
