if object_id('dbo.sp_WriteMater_Perim', 'P') is not null
  drop procedure dbo.sp_WriteMater_Perim
go


create procedure sp_WriteMater_Perim  @idProject int,
                                      @idObject  int,
                                      @idProduct int,
                                      @nClass    smallint,
                                      @Perim     int,
                                      @idProjectItem int,
                                      @bCurve          bit = 0,
                                      @bUseTypeSealant bit = 0,
                                      @idSealant       int,
                                      @Width           int = NULL,
                                      @Height          int = NULL
as
begin
  -- Новая sp_WriteMater_On передаёт также ширину и высоту.
  -- Здесь расход считается по готовому @Perim; размеры принимаем для совместимости.
  insert into WriteMater (idProject, idProjectItem, idObj, nObjType, idMaterial, SizeX, SizeY, MaterUse, MaterUseFactCoef, MaterUse0, nCount, idColor, idColorExt, Param1)
  select
    @idProject, @idProjectItem, @idObject, 3,    -- объект
    idMaterial, 0, 0,
    (@Perim + IsNull(SizeAdd, 0)) * IsNull(nCount, 1) * IsNull(Norm,     1) / 1000.0,
    (@Perim + IsNull(SizeAdd, 0)) * IsNull(nCount, 1) * IsNull(FactCoef, 1) / 1000.0,
    (@Perim + IsNull(SizeAdd, 0)) * IsNull(nCount, 1) * IsNull(Norm0,    1) / 1000.0,
    IsNull(nCount, 1),
    NULL, NULL, Param1
  from 
    WriteMaterRule
  where
    idProduct = @idProduct and nClass = @nClass
    and (Param = 0 or Param is NULL)
    and (nWriteType = 3                        -- общий периметр
         or (@bCurve = 0 and nWriteType = 29)  -- общий периметр без гибочника
         or (@bCurve = 1 and nWriteType = 28)  -- общий периметр с гибочником
        )
    and
    (
      @bUseTypeSealant = 0
      or idSealant is null                     -- правило не зависит от типа герметика
      or IsNull(idSealant, 1) = IsNull(@idSealant, 1) -- правило для выбранного типа герметика
    )
end
go
