if object_id('v_ProductionLoadByDate_IZO', 'V') is not null
  drop view v_ProductionLoadByDate_IZO
go

create view v_ProductionLoadByDate_IZO
as
with HardenedGlass as
(
  -- Ќомера стекол позиции, дл€ которых введена закалка.
  select distinct
    PI.idProject,
    count(1) as nCountHardened
  from ProjectItem PI
  where PI.nType = 8
    and PI.nTypeOper = 2
    group by PI.idProject
),
GlassInfo as
(
  select
    PI.idProject,
    count(1) as GlassCount,
    min(nCountHardened) as HardenedGlassCount
  from ProjectItem PI
  left join HardenedGlass HG
    on HG.idProject = PI.idProject
  where PI.nType = 5
  group by PI.idProject
),
TriplexInfo as
(
  select
    PI.idProject,
    sum
    (
      cast(IsNull(PI.FinalWidth, 0) as decimal(19, 3)) *
      cast(IsNull(PI.FinalHeight, 0) as decimal(19, 3)) / 1000000.0
    ) as TriplexArea
  from ProjectItem PI
  where PI.nType = 7
  group by PI.idProject
),
ProjectItemInfo as
(
  select
    PI.idProject,
    sum(case when PI.nType = 10 then 1 else 0 end) as ArgonChamberCount,
    sum
    (
      case
        when PI.nType = 8
         and PI.nTypeOper in (5, 7)
          then 2.0 *
               (
                 IsNull(PI.FinalWidth, 0) +
                 IsNull(PI.FinalHeight, 0)
               ) / 1000.0
        else 0
      end
    ) as EdgeProcessingLength
  from ProjectItem PI
  where PI.nType in (8, 10)
  group by PI.idProject
),
ProductionByProject as
(
  select
    convert(datetime, convert(date, T.DateComplite)) as ReportDate,
    IsNull(P.Area, 0) * P.nCount * IsNull(GI.GlassCount, 0) as TotalGlassArea,
    IsNull(P.Area, 0) * P.nCount * IsNull(GI.HardenedGlassCount, 0) as TemperedGlassArea,
    case
      when IsNull(P.CamCount, 0) > 0
        then IsNull(P.SumArea, 0)
      else 0
    end as GlassPackArea,
    case
      when IsNull(P.CamCount, 0) > 0 then IsNull(P.nCount, 0)
      else 0
    end as GlassPackCount,
    IsNull(P.nCount, 0) * IsNull(PII.ArgonChamberCount, 0) as ArgonChamberCount,
    IsNull(P.nCount, 0) * IsNull(TI.TriplexArea, 0) as TriplexArea,
    IsNull(P.nCount, 0) * IsNull(PII.EdgeProcessingLength, 0) as EdgeProcessingLength
  from Task T
  inner join Project P on P.idTask = T.ID
  left join GlassInfo GI on GI.idProject = P.ID
  left join TriplexInfo TI on TI.idProject = P.ID
  left join ProjectItemInfo PII on PII.idProject = P.ID
  where T.nState & 2 = 2 -- только то что в производство запущено
)
select
  ReportDate,
  cast(round(sum(TotalGlassArea), 2) as decimal(18, 2)) as TotalGlassArea,
  cast(round(sum(TemperedGlassArea), 2) as decimal(18, 2)) as TemperedGlassArea,
  cast(round(sum(GlassPackArea), 2) as decimal(18, 2)) as GlassPackArea,
  sum(GlassPackCount) as GlassPackCount,
  sum(ArgonChamberCount) as ArgonChamberCount,
  cast(sum(TriplexArea) as decimal(18, 6)) as TriplexArea,
  cast(round(sum(EdgeProcessingLength), 2) as decimal(18, 2)) as EdgeProcessingLength
from ProductionByProject
group by ReportDate
go
