-- Новый тип продукции определим как доставку
if not exists(select ID from Product where Type = 3 and Name = 'Доставка')
  insert into Product ([Name], [Type], ActRebate) values ('Доставка', 3, 0)
go

