if exists (select * from dbo.sysobjects where id = object_id(N'[dbo].[t_upd_Task]') and OBJECTPROPERTY(id, N'IsTrigger') = 1)
drop trigger [dbo].t_upd_Task
go

create trigger t_upd_Task on Task after update  -- отрабатывает после всех обновлений  
as  
begin  
  set nocount on -- чтобы быстрей работало  
  
  -- [ok] при изменении подразделения считать заказ новым  
  
  if update(idDepotSubdivision)  
  begin  
    -- ID заказа с изменённым подразделением:  
    declare  @idTask_Change  int,   
             @idDepotSubDivision int  
  
    select     
      @idTask_Change      = Task.ID,  
      @idDepotSubDivision = IsNull(Deleted.idDepotSubDivision,0)  
    from Task, inserted, deleted  
    where Task.ID = inserted.ID and inserted.idDepotSubdivision <> deleted.idDepotSubdivision  
  
    if @idTask_Change is not NULL  
    begin  
      update B  
        set B.onReplication = 1  
      from Project P  
        inner join BarCode B on B.idProject = P.ID  
      where P.idTask = @idTask_Change and B.onReplication = 0  
  
      update Project  
        set onReplication = 1  
      from Project  
      where  
        Project.idTask = @idTask_Change and  
        Project.onReplication = 0  
    end  
  
    if @idDepotSubDivision > 0  
    begin  
      update Task  
          set nState = IsNull(Task.nState,0) | 16                -- Изменено подразделение  
      from Task, inserted, deleted  
      where  
        Task.ID = inserted.ID and  
        Task.ID = deleted.ID  and  
        inserted.idDepotSubdivision <> deleted.idDepotSubdivision and  
        deleted.idDepotSubdivision is not null  
    end  
  end  
  
  if update(AccountNum)  
  begin  
    update  
      Task  
    set  
      iAccountNum = dbo.f_ParseAccountNum(I.AccountNum)  
    from  
      Task T  
      inner join inserted I on T.ID = I.ID  
      inner join deleted  D on I.ID = D.ID  
    where  
      IsNull(I.AccountNum, '') != IsNull(D.AccountNum, '')  
  end  
  
  if update(idClient)  
     and exists (select I.ID from inserted I inner join deleted D on I.ID = D.ID where I.idClient != D.idClient)  
  begin  
    -- Подставим заказу свойства из таблицы клиента:  
    declare @idClientBank          int,  
            @idPricePeriod         int,  
            @idPricePeriodDiscount int,  
            @dtCurDate             datetime,  
            @idNDS                 int,  
            @idAreaCategory        int  
  
    set @idClientBank = 0  
  
    select top 1 @idClientBank = CB.ID  
    from inserted I  
      left join ClientBank CB on CB.idClient = I.idClient  
    order by  
      IsNull(CB.bDef, 0) desc  
  
    -- Проставим заказу ссылку на договор.  
    declare @idClientContract int  
    select top 1 @idClientContract = CC.ID  
    from inserted I  
      left join ClientContract CC on CC.idClient = I.idClient  
    order by  
      IsNull(CC.bDef, 0) desc  
  
    -- Проставим заказу прайс.  
    select @dtCurDate = floor(cast(GetDate() as float))  
  
    select top 1 @idPricePeriod = CPP.idPricePeriod  
    from inserted I  
      left join ClientPricePeriod CPP on CPP.idClient = I.idClient  
      left join PricePeriod PP        on PP.ID        = CPP.idPricePeriod  
    where IsNull(CPP.bActive, 0) != 0 and IsNull(PP.bDiscount, 0) = 0  
      and PP.DateBegin <= @dtCurDate and PP.DateEnd >= @dtCurDate  
    order by IsNull(PP.nPriority, 0)  
      
    select top 1 @idPricePeriodDiscount = CPP.idPricePeriod  
    from inserted I  
      left join ClientPricePeriod CPP on CPP.idClient = I.idClient  
      left join PricePeriod PP        on PP.ID        = CPP.idPricePeriod  
    where IsNull(CPP.bActive, 0) != 0 and IsNull(PP.bDiscount, 0) = 1  
      and PP.DateBegin <= @dtCurDate and PP.DateEnd >= @dtCurDate  
    order by IsNull(PP.nPriority, 0)  
  
    select top 1 @idAreaCategory = C.idAreaCategory  
    from inserted I  
      left join Client C on C.ID = I.idClient     
  
    -- НДС сказали брать от продавца(бухгалтера Максгласса и Спектра подтвердили)  
    --select top 1 @idNDS = C.idNDS from inserted I inner join Client C on C.ID = I.idClient  
  
    update T  
    set  
      T.idClientBank_Client    = IsNull(@idClientBank,          0),  
      T.idClientBank_Consignee = IsNull(@idClientBank,          0),  
      T.idClientContract       = IsNull(@idClientContract,      0),  
      T.idPricePeriod          = IsNull(@idPricePeriod,         0),  
      T.idPricePeriodDiscount  = IsNull(@idPricePeriodDiscount, 0),  
      T.idAreaCategory         = IsNull(@idAreaCategory,        0)--,  
      --T.idNDS                  = IsNull(@idNDS,                 T.idNDS)  
    from inserted I  
      inner join Task T on T.ID = I.ID  
  end  
  
  if update (idSeller)  
    and exists (select I.ID from inserted I inner join deleted D on I.ID = D.ID where I.idSeller != D.idSeller)  
  begin  
    -- Подставим заказу свойства из таблицы клиента:  
    set @idClientBank = 0  
    select top 1 @idClientBank = CB.ID  
    from inserted I  
      left join ClientBank CB on CB.idClient = I.idSeller  
    order by  
      IsNull(CB.bDef, 0) desc  
  
    -- НДС сказали брать от продавца(бухгалтера Максгласса и Спектра подтвердили)  
    select top 1 @idNDS = S.idNDS from inserted I inner join Client S on S.ID = I.idSeller  
  
    update T  
    set  
      T.idClientBank_Seller  = IsNull(@idClientBank, 0),  
      T.idClientBank_Shipper = IsNull(@idClientBank, 0),  
      T.idNDS                = IsNull(@idNDS,  T.idNDS)  
    from inserted I  
      inner join Task T on T.ID = I.ID  
  end  
  
  if update(idConsignee)  
    and exists (select I.ID from inserted I inner join deleted D on I.ID = D.ID where I.idConsignee != D.idConsignee)  
  begin  
    -- Проставим заказу банковские реквизиты.  
    set @idClientBank = 0  
    select top 1 @idClientBank = CB.ID  
    from inserted I  
      left join ClientBank CB on CB.idClient = I.idConsignee  
    order by  
      IsNull(CB.bDef, 0) desc  
  
    update T  
      set T.idConsignee            = I.idConsignee,  
          T.idClientBank_Consignee = IsNull(@idClientBank, 0)  
    from inserted I  
      inner join Task T on T.ID = I.ID  
  end  
  
  if update(idShipper)  
    and exists (select I.ID from inserted I inner join deleted D on I.ID = D.ID where I.idShipper != D.idShipper)  
  begin  
    -- Проставим заказу банковские реквизиты.  
    set @idClientBank = 0  
    select top 1 @idClientBank = CB.ID  
    from inserted I  
      left join ClientBank CB on CB.idClient = I.idShipper  
    order by  
      IsNull(CB.bDef, 0) desc  
  
    update T  
      set T.idShipper            = I.idShipper,  
          T.idClientBank_Shipper = IsNull(@idClientBank, 0)  
    from inserted I  
      inner join Task T on T.ID = I.ID  
  end  
  
  if update(Priority)  
  begin  
    update ManufTask  
      set ManufTask.Priority = inserted.Priority  
 from ManufTask  
      inner join inserted on inserted.ID = ManufTask.idTask  
  end    
  
  if update(idDeliveryAddress)  
  begin  
    update ManufTask  
      set ManufTask.AddressDelivery = IsNull(DA.Name, '')  
    from ManufTask  
      inner join inserted           on inserted.ID = ManufTask.idTask  
      left  join DeliveryAddress DA on DA.ID       = inserted.idDeliveryAddress  
  end    
  
  if update(bInvoiceReturned)  
  begin  
    update T  
      set T.DateInvoiceReturned      = getdate(),  
          T.ComputerNameReturned     = convert(varchar(32), HOST_NAME()),  
          T.DepotSubDivisionReturned = (select d_iNum from Config where Name = 'idDepotSubDivision')  
    from inserted I  
         inner join Task T on T.ID = I.ID  
    where I.bInvoiceReturned = 1  
  end  
  
  set nocount off  
end  
