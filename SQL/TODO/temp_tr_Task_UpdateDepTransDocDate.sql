create or alter trigger dbo.tr_Task_UpdateDepTransDocDate
on dbo.Task
after update
as
begin
  set nocount on

  if not (update(NumCalcFact) or update(DateComplite))
    return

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
    nullif(nullif(ltrim(rtrim(isnull(I.NumCalcFact, ''))), ''), '-') is not null and
    cast(DT.DocDate as date) <> cast(I.DateComplite as date) and
    not exists (
      select 1
      from dbo.DepClosePeriod DCP
      where
        DCP.idDepotSubDivision = I.idDepotSubDivision and
        DT.DocDate < DCP.DocDate
    )
end
