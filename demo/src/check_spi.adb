with Ada.Text_IO;
with Spi_Interface;
with Spi_Types;
with System.Storage_Elements; use System.Storage_Elements;

--  A minimal SPI implementation. The transfer transcript is the test oracle.
procedure Check_SPI is
   type Phase is (Cold, Configured, Ready, Disabled, Reset_Done);
   State : Phase := Cold;
   Expected_TX : constant Storage_Array (0 .. 3) := [16#9F#, 16#FF#, 16#FF#, 16#FF#];
   Return_RX   : constant Storage_Array (0 .. 3) := [16#AA#, 16#EF#, 16#40#, 16#18#];
   N : Storage_Offset := 0;

   procedure Init (Cfg : Spi_Types.Spi_Config) is
      use type Spi_Types.Clock_Frequency;
   begin
      pragma Assert (State = Cold and Cfg.Frequency = Spi_Types.F_1M);
      State := Configured;
   end Init;
   procedure Enable is
   begin
      pragma Assert (State = Configured);
      State := Ready;
   end Enable;
   procedure Disable is
   begin
      pragma Assert (State = Ready);
      State := Disabled;
   end Disable;
   procedure Reset is
   begin
      pragma Assert (State = Disabled);
      State := Reset_Done;
   end Reset;
   procedure Transfer (TX : Storage_Element; RX : out Storage_Element) is
   begin
      pragma Assert (State = Ready and then TX = Expected_TX (N));
      RX := Return_RX (N);
      N := N + 1;
   end Transfer;

   package Bus is new Spi_Interface
     (Driver_Init => Init, Driver_Enable => Enable,
      Driver_Disable => Disable, Driver_Reset => Reset,
      Driver_Transfer => Transfer);
   Id : Storage_Array (7 .. 9);
begin
   Bus.Open ((Mode => Spi_Types.Mode_0, Data_Size => Spi_Types.Data_8,
              Bit_Order => Spi_Types.MSB_First, Frequency => Spi_Types.F_1M));
   Bus.Write ([1 => 16#9F#]);
   Bus.Read (Id);
   pragma Assert (N = 4 and Id = Return_RX (1 .. 3));
   Bus.Reset;
   pragma Assert (State = Reset_Done);
   Ada.Text_IO.Put_Line ("PASS  SPI lifecycle, command and three dummy transfers");
end Check_SPI;
