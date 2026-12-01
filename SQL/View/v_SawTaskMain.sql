-- izoglass2024test. OnSawArea: сумма площадей стекол GlassDetails по раскрою. ALTER VIEW сохраняет триггеры.

-- Под новую систему раскроя.
alter view dbo.v_SawTaskMain with view_metadata
as
select
  1                               as forTree,       -- Первый уровень, задания на раскрой
  STM.ID,
  STM.Name,
	cast(dbo.f_LeaveOnlyDigits(STM.Name, 0) as int) as iName,
  --NULL                            as NameExcess,
  dbo.f_GetExcessStr(STM.ID)      as Excess,
  STM.Data,
  STM.DateCompliteSaw,
  STM.Comment,
  STM.idStream,
  IsNull(STM.bCurve, 0)           as bCurve,
  STM.nUsedGlass,                                   -- количество использованных листов (заготовок)
  STM.bMaked,
  IsNull(Team.ID, 0)              as idTeam,
  IsNull(TC.ID, 0)                as idTeam_Cutter,
  IsNull(STM.nMarkType, 0)        as nMarkType,
  STM.bWriteMater,
  IsNull(STM.bTransferMater, 0)   as bTransferMater,
  IsNull(STM.bLocked, 0)          as bLocked,
  case when IsNull(CF.d_iNum, 0) = 0 
       then floor(convert(float, STM.Data))
       else convert(float, STM.Data)
  end as DateSort,
  STM.nCount_Assembly,

  -- Выкидывало проверьте состояния. Исправляем так
  isnull(STM.SawedGP_nCount, 0)           as OnSawCount,
  isnull(STM.SawedOnlyGP_nCount, 0)       as OnSawCountGP,
  isnull(STM.SawedSingleGlass_nCount, 0)  as OnSawCountSingleGlass,
  isnull(GlassArea.Area, 0)             as OnSawArea,

  NULL                            as OnGPCountNotSaw,
  Stream.Name                     as StreamName,
  Team.Name                       as TeamName,
  TC.Name                         as TeamCutterName,
  0                               as idExceedingSawLimit,
  STM.bPartiallyPacked,    -- Раскрой частично упакован?
  STM.bPartiallyUnpacked,  -- Раскрой частично неупакован?
  case when STM.bPartiallyPacked = 1 and STM.bPartiallyUnpacked = 0
       then 1
       else 0
  end                             as bFullyPacked,        -- Полностью упакован.
  case when STM.bPartiallyPacked = 0 and STM.bPartiallyUnpacked = 1
       then 1
       else 0
  end                             as bFullyUnpacked,      -- Полностью неупакован.
  case when (STM.bPartiallyPacked = 1 and STM.bPartiallyUnpacked = 0)
       then 'Упакован'
       when (STM.bPartiallyPacked = 1 and STM.bPartiallyUnpacked = 1)
       then 'Частично упакован'
       when (STM.bPartiallyPacked = 0 and STM.bPartiallyUnpacked = 1)
       then 'Не упакован'
       else 'Пустой'
  end                             as PackingStateText,    -- Текст сообщения о состоянии раскроя
  STM.GlassCount,
  dbo.f_GetPackingNamesOfSawTask(STM.ID) as PackingName,
  WS.Name                         as WorkShopName,
  IsNull(WS.ColorBack, 16777215)  as WorkShopColorBack,
  IsNull(WS.ColorText, 0)					as WorkShopColorText,

  AL.Name                         as AssemblyLineName,
  STM.idDepotSubDivision          as idDepot,
  STM.idWorkShop,
  STM.idAssemblyLine,
  STM.nSmena,
  STM.idCuttingTable,
  STM.bPrint,
  STM.bOptim,
  STM.bStart,
  STM.bAutoSaw,
  STM.ListGlass,
  STM.ListOperation,
  STM.ListComplex,

  STM.nMaxArfaWidth, 
  STM.nMaxArfaHeight, 
  STM.nMaxArfaWeight, 
  STM.nMaxArfaThickness, 
  STM.nMaxArfaSerialCount,

  STM.bMain,
  STM.nBatch,
  STM.TimeCreate,
  STM.DateGiveManufact,
  STM.TaskDate,
  isnull(STM.nSortType,     -1) as nSortType,
  isnull(STM.nGlassPutType, -1) as nGlassPutType,

  case when IsNull(STM.nArfaStart,        0) = 0 then IsNull(CP.d_iNum, 0) else IsNull(STM.nArfaStart,        0) end as nArfaStart,
  case when IsNull(STM.nPackStartAPyrGP,  0) = 0 then 1                    else IsNull(STM.nPackStartAPyrGP,  0) end as nPackStartAPyrGP,
  case when IsNull(STM.nPackStartAPyrNar, 0) = 0 then 1                    else IsNull(STM.nPackStartAPyrNar, 0) end as nPackStartAPyrNar,
  STM.bPlanByWorkStation,
  IsNull(STM.bSortDesc, 0) as bSortDesc,
  IsNull(Users.ManagerName, Users.Name) as CreateManager,
  STM.bPartiallyOptimized,                                -- Флаг "Часть раскроев в задании на раскрой оптимизирована".
  STM.bPartiallyUnOptimized,                              -- Флаг "Часть раскроев в задании на раскрой не оптимизирована".
  IsNull(CT.CoordinateType, CS.d_iNum) as bRightSideCoord,     -- флаг "Правосторонний стол раскроя"
  IsNull(CT.bYMirrorPlot, 0)           as bYMirrorPlot,        -- флаг отражения чертежа по горизонтали
  IsNull(CT.bMirrorFigure, 0)          as bMirrorFigure,        -- флаг отражения чертежа по горизонтали
  IsNull(CT.nFormat, 0)                as nFormat,
  IsNull(CT.CutWidth, 0)               as CutWidth,
  IsNull(CT.CircularWidth, 0)          as CircularWidth,       -- толщина пилы / пропила / реза
  IsNull(CT.bNoRestMargin, 0)          as bNoRestMargin,

  IsNull(CT.CircularDiameter, 0)         as CircularDiameter,  -- радиус пилы

  STM.Priority,
  Users.idDepotSubDivision,
  DSD.NameInterface                    as DepotSubDivisionName,
  dbo.f_GetTemperNamesByIdSawTask(STM.ID) as TemperTaskName,
  IsNull(nExportType, 0)                  as nExportType
from
  SawTaskMain STM left join Stream               on Stream.ID = STM.idStream
                  left join Team                 on Team.ID   = STM.idTeam
                  left join AssemblyLine     AL  on AL.ID     = STM.idAssemblyLine
                  left join WorkShop         WS  on WS.ID     = STM.idWorkShop
                  left join Team             TC  on TC.ID     = STM.idTeam_Cutter
                  left join Config           CF  on CF.Name   = 'SortSawTaskByDateTime'
                  left join Config           CP  on CP.Name   = 'CyclePyramid_NumBegin'
                  left join Users                on Users.ID  = STM.idUsers
                  left join CuttingTable     CT  on CT.ID     = STM.idCuttingTable
                  left join Config           CS  on CS.Name   = 'bRightSideCoord_Def'     -- флаг "Правосторонний стол раскроя" по умолчанию
                  left join DepotSubDivision DSD on DSD.ID    = Users.idDepotSubDivision
  outer apply (
    select round(sum(GD.Width * GD.Height) / 1000000.0, 2) as Area
    from GlassDetails GD
    where GD.idSawTaskMain = STM.ID
  ) GlassArea
go
