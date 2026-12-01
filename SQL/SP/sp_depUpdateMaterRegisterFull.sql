if object_id('sp_depUpdateMaterRegisterFull', 'P') is not null
  drop procedure sp_depUpdateMaterRegisterFull
go

create procedure sp_depUpdateMaterRegisterFull
                 (
                   @idMaterial   int,              -- idMaterial или idProject
                   @idDecor      int, 
                   @DocDate      datetime,
                   @idDepList    int,              -- idDepList
                   @Rest         decimal(15,4), 
                   @PriceUnit    decimal(15,4), 
                   @PriceSum     decimal(15,4), 
                   @NDSUnit      decimal(15,4), 
                   @NDSSum       decimal(15,4), 
                   @PriceNDSUnit decimal(15,4), 
                   @PriceNDSSum  decimal(15,4),
                   @Reserv       decimal(15,4),                     
                   @Wait         decimal(15,4),       
                   @FreeRest     decimal(15,4) = 0,
                   
                   @idDepTrans   int = 0                  
--                 @Type         int               -- 1-ќстаток, 3-–езерв, 4-ќж.ѕрих.   
--                 @preCreate    bit = 0        
                 )
as
-- «апись материала в регистр любым числом
-- ≈сли списание задним числом, то регистры "будущих дней" пересчитываютс€
-- @preCreate <> 0 предварительно проверить регистр и пересоздать если надо
-- @isPrj     <> 0 создавать регистр продукции
begin
  set nocount on
  
  if ( @Rest = 0 and @PriceSum = 0 and @Wait = 0 and @Reserv = 0 ) -- Ќе пересчитывало разницу при нулевом остатке
    return

  declare
    @ID            int,
    @DocDateR      datetime,
    @idDepListR    int,             
    @RestR         decimal(15,4), 
    @PriceUnitR    decimal(15,4), 
    @PriceSumR     decimal(15,4), 
    @NDSUnitR      decimal(15,4), 
    @NDSSumR       decimal(15,4), 
    @PriceNDSUnitR decimal(15,4), 
    @PriceNDSSumR  decimal(15,4),
    @ReservR       decimal(15,4),
    @WaitR         decimal(15,4),
    @FreeRestR     decimal(15,4),
    @NewRest       decimal(15,4),     
    @bEmptyReg     bit

  Select top 1
    @ID            = ID,
    @DocDateR      = DocDate,
    @RestR         = Rest, 
    @PriceUnitR    = PriceUnit, 
    @PriceSumR     = PriceSum, 
    @NDSUnitR      = NDSUnit, 
    @NDSSumR       = NDSSum, 
    @PriceNDSUnitR = PriceNDSUnit, 
    @PriceNDSSumR  = PriceNDSSum,
    @ReservR       = Reserv,
    @WaitR         = Wait, 
    @FreeRestR     = FreeRest    
  From
    DepReg 
  Where
    idMaterial = @idMaterial and
    idDepList  = @idDepList  and
    DocDate   <= @DocDate    and
    IsNull(idDecor, 0) = IsNull(@idDecor, 0)
  order by 
    DocDate desc
    option (fast 1)    

  /*
  if ( @idMaterial = 1376 and @idDepList = 1 and @DocDate = '2022-08-03')
  begin
    select
      @idDepTrans,
      *
    From
      DepReg 
    Where
      idMaterial = @idMaterial and
      idDepList  = @idDepList  and
      DocDate   <= @DocDate    and
      IsNull(idDecor, 0) = IsNull(@idDecor, 0)
    order by 
      DocDate desc
      option (fast 1)
  end
  */

  select 
    @RestR         = IsNull(@RestR,         0), 
    @PriceUnitR    = IsNull(@PriceUnitR,    0),
    @PriceSumR     = IsNull(@PriceSumR,     0), 
    @NDSUnitR      = IsNull(@NDSUnitR,      0), 
    @NDSSumR       = IsNull(@NDSSumR,       0), 
    @PriceNDSUnitR = IsNull(@PriceNDSUnitR, 0), 
    @PriceNDSSumR  = IsNull(@PriceNDSSumR,  0), 
    @ReservR       = IsNull(@ReservR,       0), 
    @WaitR         = IsNull(@WaitR,         0), 
    @FreeRestR     = IsNull(@FreeRestR,     0) 
        
    -- –асход не мен€ет цену регистра
    if ( @Rest < 0 )
    begin
      select 
        @PriceSumR     = @PriceSumR    + @PriceSum,
        @NDSSumR       = @NDSSumR      + @NDSSum,
        @PriceNDSSumR  = @PriceNDSSumR + @PriceNDSSum
    end
    else 
    -- ѕриход на ненулевой регистр - считаем цену по среднему
    if ( @Rest >= 0 and @Rest + @RestR > 0 and @RestR >= 0)
    begin
      set @NewRest = @RestR + @Rest
      
      select 
        @PriceUnitR    = (@PriceSumR    + @PriceSum   ) / @NewRest,
        @PriceSumR     =  @PriceSumR    + @PriceSum,        
        @NDSUnitR      = (@NDSSumR      + @NDSSum     ) / @NewRest,
        @NDSSumR       =  @NDSSumR      + @NDSSum, 
        @PriceNDSUnitR = (@PriceNDSSumR + @PriceNDSSum) / @NewRest,
        @PriceNDSSumR  =  @PriceNDSSumR + @PriceNDSSum
    end
    else 
    -- ѕриход на минусовой регистр с переходом через 0
    if ( @Rest >= 0 /*and @Rest + @RestR > 0*/ and @RestR < 0)
    begin
      set @NewRest = @RestR + @Rest
      
      select 
        @PriceUnitR    = @PriceSum    / @Rest,
        @NDSUnitR      = @NDSSum      / @Rest,
        @PriceNDSUnitR = @PriceNDSSum / @Rest
        
      select  
        @PriceSumR     = @PriceUnitR    * @NewRest,
        @NDSSumR       = @NDSUnitR      * @NewRest,
        @PriceNDSSumR  = @PriceNDSUnitR * @NewRest
    end    
  
    select
     @RestR     = @RestR     + @Rest,    
     @ReservR   = @ReservR   + @Reserv,
     @WaitR     = @WaitR     + @Wait,
     @FreeRestR = @FreeRestR + @FreeRest    

    -- Ќулевой остаток
    if @RestR = 0
    begin
      select
        @PriceSumR    = 0,
        @NDSSumR      = 0,
        @PriceNDSSumR = 0
    end
    
  --select @ReservR  

  /*
  if ( @idMaterial = 1376 and @idDepList = 1 and @DocDate = '2022-08-03')
  begin
    select
    @idDepList, @idMaterial, @idDecor, @DocDate, @RestR, @ReservR, @WaitR, @PriceUnitR, @PriceSumR, @NDSUnitR, @NDSSumR, @PriceNDSUnitR, @PriceNDSSumR, @FreeRestR
  end
  */

  if ( @DocDateR is null or @DocDateR <> @DocDate ) -- нету такого регистра на эту дату
  Begin
    Insert Into DepReg (idDepList,   idMaterial,  idDecor,  DocDate,   Rest,   Reserv,   Wait,   PriceUnit,   PriceSum,   NDSUnit,   NDSSum,   PriceNDSUnit,   PriceNDSSum, FreeRest)
    values             (@idDepList, @idMaterial, @idDecor, @DocDate, @RestR, @ReservR, @WaitR, @PriceUnitR, @PriceSumR, @NDSUnitR, @NDSSumR, @PriceNDSUnitR, @PriceNDSSumR, @FreeRestR)
  end
  else
  begin
    Update DepReg
    set
      Rest         = @RestR,       
      PriceUnit    = @PriceUnitR,
      PriceSum     = @PriceSumR,      
      NDSUnit      = @NDSUnitR,
      NDSSum       = @NDSSumR,            
      PriceNDSUnit = @PriceNDSUnitR,
      PriceNDSSum  = @PriceNDSSumR,

      Reserv       = @ReservR,
      Wait         = @WaitR,
      FreeRest     = @FreeRestR
    From
      DepReg
    Where
      ID = @ID
  end

  set nocount off
end
go

