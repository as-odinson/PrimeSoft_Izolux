if OBJECT_ID('v_Task_Plot', 'V') is not NULL
  drop view dbo.v_Task_Plot
go

create view v_Task_Plot    
as    
select    
  Project.idTask,    
  Project.Num,    
  isNull(ReportParam.PlotBmp, Project.Plot) as Plot,    
  isNull(ReportParam.PlotBmp, Project.Plot) as PlotBmp,    
    
  P.*,    
  Project.Commentary,    
    
  case  when IsNull(Project.idGlassFrame1, 0) = 0    
        then           IsNull(G1.Name, '')    
        else    
             case when IsNull(Project.idGlassFrame2, 0) = 0    
                  then IsNull(G1.Name, '') + '-' +    
                       IsNull(F1.Name, '') + case Project.bIsArgon1 when 1 then 'A' else '' end + '-' +    
                       IsNull(G2.Name, '')    
                  else IsNull(G1.Name, '') + '-' +    
                       IsNull(F1.Name, '') + case Project.bIsArgon1 when 1 then 'A' else '' end + '-' +    
                       IsNull(G2.Name, '') + '-' +    
                       IsNull(F2.Name, '') + case Project.bIsArgon2 when 1 then 'A' else '' end + '-' +    
                       IsNull(G3.Name, '')    
             end    
  end as GPName,    
  Project.nCount,    
  Project.bNonStandard,    
  Project.Width,    
  Project.Height,    
      
  case
    when isNull(Project.bShpros, 0) <> 0
    then 'Шпросы: ' +
         case
           when nullif(ltrim(rtrim(P.ColorInsideName)), '') is not null
           then replace(
                  dbo.f_GetGPRasInfo(Project.ID, Project.bShpros),
                  P.ColorName,
                  'наруж:' + P.ColorName + '/внутр:' + P.ColorInsideName
                )
           else dbo.f_GetGPRasInfo(Project.ID, Project.bShpros)
         end
    else ''
  end as RasInfoText,
  Project.bShpros,    
  '№ Камеры:' + ltrim(str(dbo.f_GetProjectPropInt(Project.ID, 'nCameraShpros'))) as CamNum,    
  Plot.Plot                                                                      as RasPlot,    
  Project.CommentClient    
    
from Project left join ReportParam on ReportParam.guidProject = Project.GUID    
  left outer join v_Task_Plot_Prop P  on Project.ID            = P.idProject    
  left outer join Product          G1 on G1.ID                 = Project.idGlass1    
  left outer join Product          F1 on F1.ID                 = Project.idGlassFrame1    
  left outer join Product          G2 on G2.ID                 = Project.idGlass2    
  left outer join Product          F2 on F2.ID                 = Project.idGlassFrame2    
  left outer join Product          G3 on G3.ID                 = Project.idGlass3    
  left       join Plot                on Plot.guidProject      = Project.GUID     
where    
  Project.Plot is not Null or ReportParam.PlotBmp is not Null or Plot.Plot is not null 
go