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
