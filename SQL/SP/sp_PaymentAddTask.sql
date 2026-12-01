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
