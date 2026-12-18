with Board;
with Gpio;
with Debug;
with System.Storage_Elements; use System.Storage_Elements;
with BMP;
with I2C_Types;

procedure Shared_Bus is
   Inlet, Outlet : BMP.Sensor;
   Temp_C : BMP.Temperature;

   function Identify (Addr : I2C_Types.I2C_Address) return Boolean is
      Found : Boolean;
      Id : Storage_Array (1 .. 1);
   begin
      Board.I2C_1.Probe (Addr, Found);
      if not Found then
         Debug.Put_Line ("No ACK at " & Debug.Hex (Natural (Addr)));
         return False;
      end if;
      Board.I2C_1.Write_Read (Addr, [1 => 16#00#], Id);
      Debug.Put_Line ("Chip ID " & Debug.Hex (Natural (Id (1))));
      return Id (1) = 16#60#;
   end Identify;

   Settings : constant BMP.Pwr_Control :=
     (Temp_En => 1, Modee => BMP.Normal, others => <>);
begin
   Board.Initialize;
   if Identify (16#77#) and then Identify (16#76#) then
      BMP.Open (Inlet,  16#77#, Settings);
      BMP.Open (Outlet, 16#76#, Settings);
      loop
         Gpio.Toggle (Board.Led);
         BMP.Read_Temperature (Inlet, Temp_C);
         Debug.Put_Line ("Inlet " & Debug.Img (Integer (Temp_C)) & " C");
         BMP.Read_Temperature (Outlet, Temp_C);
         Debug.Put_Line ("Outlet" & Debug.Img (Integer (Temp_C)) & " C");
         delay 0.5;
      end loop;
   else
      Debug.Put_Line ("Check the sensor before sampling");
      loop
         delay 1.0;
      end loop;
   end if;
end Shared_Bus;
