create or alter procedure dbo.sp_ToggleClientLock
    @idClient int
as
begin
    set nocount on
    set xact_abort on

    declare @currentType int
    declare @oldTypeBeforeLock int

    begin try
        begin tran

        select
            @currentType = Type,
            @oldTypeBeforeLock = oldTypeBeforeLock
        from dbo.Client with (updlock, holdlock)
        where ID = @idClient

        if @currentType is null
            throw 51000, N'Клиент не найден', 1

        if @currentType = 9
        begin
            if @oldTypeBeforeLock is null
                or @oldTypeBeforeLock in (0, 9)
                throw 51001, N'Невозможно восстановить исходный тип клиента', 1

            update dbo.Client
            set Type = @oldTypeBeforeLock,
                oldTypeBeforeLock = null
            where ID = @idClient
        end
        else
        begin
            -- Блокировать разрешено только обычных клиентов
            if @currentType <> 4
                throw 51002, N'Блокировать можно только клиента с типом 4', 1

            update dbo.Client
            set oldTypeBeforeLock = Type,
                Type = 9
            where ID = @idClient
        end

        commit tran
    end try
    begin catch
        if @@trancount > 0
            rollback tran

        throw
    end catch
end
go
