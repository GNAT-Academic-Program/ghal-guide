with Ada.Text_IO;
with Board;
with BMP;

procedure Check_Id is
   Sensor : BMP.Sensor;
   Id     : BMP.Chip_Id;
   use type BMP.Chip_Id;
begin
   Board.Initialize;
   BMP.Open (Sensor, 16#77#, (Temp_En => 1, Modee => BMP.Normal, others => <>));
   Id := BMP.Read_Chip_Id (Sensor);
   Board.Check_Complete;
   pragma Assert (Id = 16#60#);
   Ada.Text_IO.Put_Line ("PASS  BMP390 chip ID = 0x60 (simulated)");
end Check_Id;
