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
