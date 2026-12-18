with Board;
with Gpio;
with Debug;

procedure Probe is
   Found : Boolean;
begin
   Board.Initialize;
   loop
      Gpio.Toggle (Board.Led);
      Board.I2C_1.Probe (16#77#, Found);
      if Found then
         Debug.Put_Line ("ACK at 0x77");
      else
         Debug.Put_Line ("No ACK at 0x77");
      end if;
      delay 0.5;
   end loop;
end Probe;
