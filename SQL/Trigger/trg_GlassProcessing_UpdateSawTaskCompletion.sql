create or alter trigger dbo.trg_GlassProcessing_UpdateSawTaskCompletion
on dbo.GlassProcessing
after insert, update, delete
as
begin
    set nocount on

    -- GlassProcessing триггер обновл€ет дату готовности и ставит галку готовности
    if exists (select 1 from inserted)
       and exists (select 1 from deleted)
       and not (
           update(bFinished)
           or update(TimeProcessingComplete)
           or update(TimeMarkManufact)
           or update(idGlassDetails)
           or update(idSectorManufact)
       )
        return

    declare @Affected table (idSawTaskMain int primary key)

    insert into @Affected (idSawTaskMain)
    select GD.idSawTaskMain
    from inserted I
        inner join dbo.GlassDetails GD on GD.ID = I.idGlassDetails
    where GD.idSawTaskMain is not null

    union

    select GD.idSawTaskMain
    from deleted D
        inner join dbo.GlassDetails GD on GD.ID = D.idGlassDetails
    where GD.idSawTaskMain is not null

    update STM
    set
        bMaked = Result.IsComplete,
        DateCompliteSaw = Result.CompletedAt
    from dbo.SawTaskMain STM
        inner join @Affected A on A.idSawTaskMain = STM.ID
        cross apply
        (
            select
                count(*) as CutCount,
                sum(case when isnull(GP.bFinished, 0) = 0 then 1 else 0 end) as UnfinishedCount,
                sum(case when GP.TimeMarkManufact is null then 1 else 0 end) as MissingTimeCount,
                max(GP.TimeMarkManufact) as LastCutTime
            from dbo.GlassDetails GD
                inner join dbo.GlassProcessing GP on GP.idGlassDetails = GD.ID
            where GD.idSawTaskMain = STM.ID
                and GP.idSectorManufact = 1
        ) Cuts
        cross apply
        (
            select
                case when Cuts.CutCount > 0 and isnull(Cuts.UnfinishedCount, 0) = 0
                     then 1 else 0 end as IsComplete,
                case when Cuts.CutCount > 0
                           and isnull(Cuts.UnfinishedCount, 0) = 0
                           and isnull(Cuts.MissingTimeCount, 0) = 0
                     then Cuts.LastCutTime else null end as CompletedAt
        ) Result
    where isnull(STM.bMaked, 0) <> Result.IsComplete
       or isnull(STM.DateCompliteSaw, '19000101')
          <> isnull(Result.CompletedAt, '19000101')
end
go
