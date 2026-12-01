if columnproperty(object_id('Client'), 'oldTypeBeforeLock', 'IsComputed') is null
begin
  -- Тип до того как клиент был заблокирован
  alter table Client add oldTypeBeforeLock int null
end
go

