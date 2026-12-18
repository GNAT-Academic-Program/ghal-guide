with Board;
with Gpio;
with Debug;
with System.Storage_Elements; use System.Storage_Elements;

procedure Chip_Id is
   Found : Boolean;
   Id : Storage_Array (1 .. 1);
begin
   Board.Initialize;
   loop
      Gpio.Toggle (Board.Led);
      Board.I2C_1.Probe (16#77#, Found);
      if Found then
         Board.I2C_1.Write_Read (16#77#, [1 => 16#00#], Id);
         Debug.Put_Line ("Chip ID " & Debug.Hex (Natural (Id (1))));
      else
         Debug.Put_Line ("No ACK at 0x77");
      end if;
      delay 0.5;
   end loop;
end Chip_Id;
