if exists(select 1 from dbo.sysobjects where id = object_id(N'[dbo].[f_GetNextAccountNum_BW]') and xtype in (N'FN', N'IF', N'TF'))
  drop function dbo.f_GetNextAccountNum_BW
go

create function dbo.f_GetNextAccountNum_BW (@idClient int, @TypeOrder int, @idTaskExlude int)
returns varchar(100)
as
begin
  declare @num                 varchar(100),
          @TypeOrder1          int,
          @TypeOrder2          int,
          @TargetDate          datetime,
          @DateFrom            datetime,
          @DateTo              datetime,
          @TaskAccountNum_Type int,
          @sTaskPrefix         varchar(10),
          @nTaskAccountNum     int,
          @nDeletedAccountNum  int,
          @DeletedNumberRange  int

  -- Допустимое отклонение удаленного номера от последнего действующего номера.
  -- Если установить 0, удаленные номера не будут влиять на формирование следующего номера.
  set @DeletedNumberRange = 5

  select @sTaskPrefix = d_string from Config where Name = 'AccountNumPrefix'

  set @sTaskPrefix = isnull(@sTaskPrefix, '')

  -- 0 - отдельная нумерация для каждого клиента; 1 - общая нумерация.
  select @TaskAccountNum_Type = d_iNum
  from Config
  where Name = 'TaskAccountNum'

  set @TaskAccountNum_Type = isnull(@TaskAccountNum_Type, 0)

  -- При изменении существующего заказа используем год заказа.
  -- Для нового заказа используем текущий год.
  select @TargetDate = T.Date
  from Task T
  where T.ID = @idTaskExlude

  set @TargetDate = isnull(@TargetDate, getdate())
  set @DateFrom   = dateadd(year, datediff(year, 0, @TargetDate), 0)
  set @DateTo     = dateadd(year, 1, @DateFrom)

  -- Заказы с TypeOrder 1 и 2 используют одну серию нумерации.
  if @TypeOrder = 1
  begin
    set @TypeOrder1 = 1
    set @TypeOrder2 = 2
  end
  else
  begin
    set @TypeOrder1 = 0
    set @TypeOrder2 = 0
  end

  if @TypeOrder <> 1
  begin
    -- Для TypeOrder 0 используются номера с префиксом С0, например С099 или С0100.
    select @nTaskAccountNum = max(try_cast(stuff(T.AccountNum, 1, len(@sTaskPrefix), '') as int))
    from Task T
    where
      (T.idClient = @idClient or @TaskAccountNum_Type = 1) and
      T.ID <> @idTaskExlude and
      (T.TypeOrder in (@TypeOrder1, @TypeOrder2) or @TaskAccountNum_Type = 1) and
      T.Date >= @DateFrom and
      T.Date < @DateTo and
      left(T.AccountNum, len(@sTaskPrefix) + 1) = @sTaskPrefix + '0' and
      T.AccountNum not like '%[_]%' and
      try_cast(stuff(T.AccountNum, 1, len(@sTaskPrefix), '') as int) is not null and

      -- Временные исключения для ошибочно присвоенных номеров.
      not (T.idClient = 1269 and T.AccountNum in ('С0411', 'С0412', 'С0413', 'С0414')) and
      not (T.idClient = 900 and T.AccountNum in ('С384794', 'С384795'))

    set @nTaskAccountNum = isnull(@nTaskAccountNum, 0)

    -- В Task_Deleted отсутствует TypeOrder, поэтому определяем его по префиксу С0.
    -- Поврежденные номера, отличающиеся от последнего действующего больше чем на 5, не учитываем.
    select @nDeletedAccountNum = max(try_cast(stuff(TD.AccountNum, 1, len(@sTaskPrefix), '') as int))
    from Task_Deleted TD
    where
      (TD.idClient = @idClient or @TaskAccountNum_Type = 1) and
      TD.ID <> @idTaskExlude and
      TD.Date >= @DateFrom and
      TD.Date < @DateTo and
      left(TD.AccountNum, len(@sTaskPrefix) + 1) = @sTaskPrefix + '0' and
      TD.AccountNum not like '%[_]%' and
      try_cast(stuff(TD.AccountNum, 1, len(@sTaskPrefix), '') as int) is not null and
      try_cast(stuff(TD.AccountNum, 1, len(@sTaskPrefix), '') as int) >=
        case
          when @nTaskAccountNum > @DeletedNumberRange then @nTaskAccountNum - @DeletedNumberRange
          else 1
        end and
      try_cast(stuff(TD.AccountNum, 1, len(@sTaskPrefix), '') as int) <= @nTaskAccountNum + @DeletedNumberRange

    set @num = cast
    (
      case
        when isnull(@nDeletedAccountNum, 0) > @nTaskAccountNum then @nDeletedAccountNum
        else @nTaskAccountNum
      end + 1
      as varchar(100)
    )

    set @num = @sTaskPrefix + '0' + @num
  end
  else
  begin
    -- Для TypeOrder 1 и 2 используются номера с префиксом С, но не С0, например С99 или С100.
    select @nTaskAccountNum = max(try_cast(stuff(T.AccountNum, 1, len(@sTaskPrefix), '') as int))
    from Task T
    where
      (T.idClient = @idClient or @TaskAccountNum_Type = 1) and
      T.ID <> @idTaskExlude and
      (T.TypeOrder in (@TypeOrder1, @TypeOrder2) or @TaskAccountNum_Type = 1) and
      T.Date >= @DateFrom and
      T.Date < @DateTo and
      left(T.AccountNum, len(@sTaskPrefix)) = @sTaskPrefix and
      left(T.AccountNum, len(@sTaskPrefix) + 1) <> @sTaskPrefix + '0' and
      T.AccountNum not like '%[_]%' and
      try_cast(stuff(T.AccountNum, 1, len(@sTaskPrefix), '') as int) is not null

    set @nTaskAccountNum = isnull(@nTaskAccountNum, 0)

    -- Для удаленных заказов определяем TypeOrder 1 или 2 по префиксу С, исключая номера с префиксом С0.
    select @nDeletedAccountNum = max(try_cast(stuff(TD.AccountNum, 1, len(@sTaskPrefix), '') as int))
    from Task_Deleted TD
    where
      (TD.idClient = @idClient or @TaskAccountNum_Type = 1) and
      TD.ID <> @idTaskExlude and
      TD.Date >= @DateFrom and
      TD.Date < @DateTo and
      left(TD.AccountNum, len(@sTaskPrefix)) = @sTaskPrefix and
      left(TD.AccountNum, len(@sTaskPrefix) + 1) <> @sTaskPrefix + '0' and
      TD.AccountNum not like '%[_]%' and
      try_cast(stuff(TD.AccountNum, 1, len(@sTaskPrefix), '') as int) is not null and
      try_cast(stuff(TD.AccountNum, 1, len(@sTaskPrefix), '') as int) >=
        case
          when @nTaskAccountNum > @DeletedNumberRange then @nTaskAccountNum - @DeletedNumberRange
          else 1
        end and
      try_cast(stuff(TD.AccountNum, 1, len(@sTaskPrefix), '') as int) <= @nTaskAccountNum + @DeletedNumberRange

    set @num = cast
    (
      case
        when isnull(@nDeletedAccountNum, 0) > @nTaskAccountNum then @nDeletedAccountNum
        else @nTaskAccountNum
      end + 1
      as varchar(100)
    )

    set @num = @sTaskPrefix + @num
  end

  return @num
end
go
