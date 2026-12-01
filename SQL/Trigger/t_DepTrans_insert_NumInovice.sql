if exists (select * from dbo.sysobjects where id = object_id(N'[dbo].[t_DepTrans_insert_NumInovice]') and OBJECTPROPERTY(id, N'IsTrigger') = 1)
drop trigger [dbo].[t_DepTrans_insert_NumInovice]
go

create trigger dbo.t_DepTrans_insert_NumInovice on DepTrans after insert
as
begin
  set nocount on

  declare
    @idDepTrans       int,
    @idDepDocType     int,
    @idUsers          int,
    @NumInvoice       varchar(10),
    @NumCalcFact      varchar(64),
    @is2              int

  select @idUsers = ID from Users where Name = SYSTEM_USER

  declare DepTransCursor cursor local fast_forward for
  select
    I.ID,
    I.idDepDocType,
    T.NumCalcFact,
    IsNull(I.is2, 0)
  from Inserted I
  left join Task T on T.ID = I.idTask
  where
    (
      (
        I.idDepDocType = 2 and
        IsNull(I.is2, 0) = 1
      )
      or
      (
        (
          nullif(trim(I.NumInvoice), '') is null or
          trim(I.NumInvoice) in ('ÐÍ-', 'ÐÍ--')
        ) and
        (
          (
            I.idDepDocType = 2 and
            IsNull(I.is1, 0) = 1 and
            nullif(trim(T.NumCalcFact), '') is not null and
            trim(T.NumCalcFact) <> '-'
          )
          or
          (
            I.idDepDocType = 1 and
            IsNull(I.is1, 0) = 1 and
            exists
            (
              select 1
              from DepName DN
              where
                DN.nType = 0 and
                (DN.ID = I.idDepName_Credit or DN.ID = I.idDepName_Debet)
            )
          )
        )
      )
    )
  order by I.DocDate, I.ID

  open DepTransCursor

  fetch next from DepTransCursor into @idDepTrans, @idDepDocType, @NumCalcFact, @is2

  while @@fetch_status = 0
  begin
    set @NumInvoice = null

    exec sp_GetNextDepTransNumInvoice @idDepDocType, @NumCalcFact, @NumInvoice output, @is2

    if nullif(trim(@NumInvoice), '') is not null
    begin
      update DepTrans
      set
        idUsers    = isNull(@idUsers, 0),
        NumInvoice = @NumInvoice
      where ID = @idDepTrans
    end

    fetch next from DepTransCursor into @idDepTrans, @idDepDocType, @NumCalcFact, @is2
  end

  close DepTransCursor
  deallocate DepTransCursor

  set nocount off
end
go
