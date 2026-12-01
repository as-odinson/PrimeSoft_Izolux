-- Версия под новую систему раскроя.
alter view dbo.v_SawGlassList with view_metadata
as
select
  0     as CheckBox,
  0     as CheckBoxGP,
  P.ID  as idProject,
  B.ID  as idBarCode,
  T.Date,
  T.DateSawForFilm,
  T.DateComplite,
  B.DateGiveManufact,
  PD.Name + (case when P.CamCount = 0 then IsNull(CF.d_string, '') else '' end) as Name,
  PD.ID as idProd,
  PI.nTypeOper,
  0 as idDepotSubDivision,
  IsNull(PI.bitTypeOper, 0) as bitTypeOper,
  case when IsNull(PI.bitTypeOper, 0) = 0 and PI.nTypeOper > 0
       then case when PI.nTypeOper = 1 then 'Плёнка'
                 when PI.nTypeOper = 2 then 'Закалка'
                 when PI.nTypeOper = 3 then 'Триплекс'
                 when PI.nTypeOper = 4 then 'Сверление'
                 when PI.nTypeOper = 5 then 'Шлифовка'
                 when PI.nTypeOper = 6 then 'Эмалит'
                 when PI.nTypeOper = 7 then 'Притупление'
                 when PI.nTypeOper = 8 then 'Витраж'
                 when PI.nTypeOper = 9 then 'Клапан'
                 when PI.nTypeOper = 10 then 'Закалка c моллированием'
                 when PI.nTypeOper = 11 then 'Вырез'
                 when PI.nTypeOper = 12 then 'Пескоструй'
            end
       else dbo.f_GetBitTypeOperText(PI.bitTypeOper) end as bitTypeOperText,
  IsNull(PI.bDontSaw, 0)  as bDontSaw,
  1                       as nCount,
  P.CamCount              as nCamCount,
  IsNull(PI.idDecor, 0)   as idDecor,
  IsNull(PI.nSemitone, 0) as nSemitone,
  D.Code                  as DecorCode,
  IsNull(DSD.Name, '')    as DepotSubDivisionName,
  IsNull(TKG.idDepotSubDivision, 0) as idDepotSubDivision_TaskKIS
from
 BarCode B
  inner join Project P       on P.ID         = B.idProject
  inner join Task T          on T.ID         = P.idTask
  inner join ProjectItem PI  on PI.idProject = P.ID
  inner join Product PD      on PD.ID        = PI.idProd
  left  join GlassDetails GD on GD.idBarCode = B.ID and GD.idProjectItem = PI.ID and
                                   IsNull(GD.idSawTaskMain, 0) > 0 and IsNull(GD.idGlass, 0) > 0 -- только в основных вариантах, а не во копиях
  
  left  join Config CF       on CF.Name      = 'NarezkaMark'
  left  join Config BCS_Min  on BCS_Min.Name = 'MinBarCodeStateForSaw'
  left  join Config DSD_Saw  on DSD_Saw.Name = 'DepotSubDivisionToSaw'
  left  join Decor         D on D.ID         = PI.idDecor
  
  left  join TaskKisGlass     TKG on TKG.IDGlass = PD.ID and TKG.idTask = T.ID and TKG.bitTypeOper = PI.bitTypeOper
  left  join DepotSubDivision DSD on DSD.ID      = TKG.idDepotSubDivision
where
  PI.nType                    = 5  and
  IsNull(GD.ID, 0)            = 0  and
  IsNull(T.bDontSaw, 0)       = 0  and
  IsNull(P.bProtectManuf, 0) = 0  and
  IsNull(B.nState, 0) & 4    != 4  and                    -- Берем только нераскроенные СП.
  -- Отображает только те СП, у которых статус отличен от "Минимальный статус баркода, идущего в выбор на раскрой"
  -- Игнорируем статус "Упакован" и "Закалка присутствует"
  IsNull(B.nState, 0) & (0xFFFFFFFF ^ 1024) & (0xFFFFFFFF ^ 65536) >= IsNull(BCS_Min.d_iNum, 0)  

-- [MR] Закомментировал, т.к. проверки по bDontSaw будут при выгрузках в раскрой
/*
-- [OK] Из-за этого стисовцы накроили лишних стёкл!
-- потому вернул фильтр по прожект-итему
  and IsNull(PI.bDontSaw, 0) = 0
*/
  
/* [ab] В раскрой даём, не даём на стол раскроя
      and IsNull(B.bNotSaw, 0) = 0    -- Берем только доступные для раскроя СП.
      and IsNull(PI.bDontSaw, 0) = 0  -- Берем только доступные для раскроя стекла
*/
  and IsNull(T.idDepotSubDivision, 0) = case when DSD_Saw.d_iNum > 0
                                             then DSD_Saw.d_iNum
                                             else IsNull(T.idDepotSubDivision, 0)
                                        end
go

