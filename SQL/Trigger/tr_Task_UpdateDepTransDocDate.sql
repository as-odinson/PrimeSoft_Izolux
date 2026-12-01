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
