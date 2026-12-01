if object_id('v_ProductionLoadByDateManager_IZO', 'V') is not null
  drop view v_ProductionLoadByDateManager_IZO
go

create view v_ProductionLoadByDateManager_IZO
as
with HardenedGlass as
(
  -- Номера стекол позиции, для которых введена закалка.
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
    min(HG.nCountHardened) as HardenedGlassCount
  from ProjectItem PI
  left join HardenedGlass HG on HG.idProject = PI.idProject
  where PI.nType = 5
  group by PI.idProject
),
TriplexInfo as
(
  select
    PI.idProject,
    count(1) as TriplexCount
  from ProjectItem PI
  where PI.nType = 7
    and PI.nTypeOper = 3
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
      when IsNull(P.CamCount, 0) > 0
        then IsNull(P.nCount, 0)
      else 0
    end as GlassPackCount,
    IsNull(P.nCount, 0) * IsNull(PII.ArgonChamberCount, 0) as ArgonChamberCount,
    IsNull(P.Area, 0) * P.nCount * IsNull(TI.TriplexCount, 0) as TriplexArea,
    IsNull(P.nCount, 0) * IsNull(PII.EdgeProcessingLength, 0) as EdgeProcessingLength,
    U.ManagerName
  from Task T
  inner join Project P on P.idTask = T.ID
  inner join Client  C on T.idClient = C.ID
  inner join Users   U on C.idUsers_PrimaryManager = U.ID
  left join GlassInfo GI on GI.idProject = P.ID
  left join TriplexInfo TI on TI.idProject = P.ID
  left join ProjectItemInfo PII on PII.idProject = P.ID
  
)
select
  ReportDate,
  cast(round(sum(TotalGlassArea), 2) as decimal(18, 2)) as TotalGlassArea,
  cast(round(sum(TemperedGlassArea), 2) as decimal(18, 2)) as TemperedGlassArea,
  cast(round(sum(GlassPackArea), 2) as decimal(18, 2)) as GlassPackArea,
  sum(GlassPackCount) as GlassPackCount,
  sum(ArgonChamberCount) as ArgonChamberCount,
  cast(round(sum(TriplexArea), 2) as decimal(18, 2)) as TriplexArea,
  cast(round(sum(EdgeProcessingLength), 2) as decimal(18, 2)) as EdgeProcessingLength,
  ManagerName
from ProductionByProject
group by
  ReportDate,
  ManagerName
go

