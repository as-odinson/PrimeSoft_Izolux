set dateformat dmy;

if object_id('tempdb..#DepTransDocDateBackup') is not null
  drop table #DepTransDocDateBackup

create table #DepTransDocDateBackup (
  ID int not null primary key,
  OldDocDate datetime null,
  NewDocDate datetime null,
  OldBEditManually int null,
  NewBEditManually int null
)

declare @updatedDocuments int

update DT
set
  bEditManually = case
    when isnull(DT.bEditManually, 0) = 1 then 1
    else 2
  end,
  DocDate = cast(T.DateComplite as date)
output
  deleted.ID,
  deleted.DocDate,
  inserted.DocDate,
  deleted.bEditManually,
  inserted.bEditManually
into #DepTransDocDateBackup (
  ID,
  OldDocDate,
  NewDocDate,
  OldBEditManually,
  NewBEditManually
)
from DepTrans DT
inner join Task T on T.ID = DT.idTask
where
  DT.DocDate >= '01.07.2026' and
  DT.DocDate < dateadd(day, 1, '31.07.2026') and
  DT.is1 = 1 and
  T.DateComplite is not null and
  nullif(nullif(ltrim(rtrim(isnull(T.NumCalcFact, ''))), ''), '-') is not null and
  cast(DT.DocDate as date) <> cast(T.DateComplite as date)

set @updatedDocuments = @@rowcount

select @updatedDocuments as UpdatedDocuments

select *
from #DepTransDocDateBackup
order by ID


