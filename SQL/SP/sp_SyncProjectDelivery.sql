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
