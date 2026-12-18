with System.Storage_Elements;
with Ada.Text_IO; use Ada.Text_IO;

--  This is a scripted check for Open followed by Read_Chip_Id.
--  Zero calibration bytes are sufficient here. No temperature is computed.
package body Board is
   use type System.Storage_Elements.Storage_Element;
   type Step is (Power_Reg, Power_Value, Calibration_Reg, Calibration_Data,
                 Id_Reg, Id_Data, Done);
   Next : Step := Power_Reg;
   Remaining : Natural := 0;
   Reading : Boolean := False;

   procedure Initialize is
   begin
      I2C_1.Open ((Speed => Standard_Mode, Role => Master_Only));
   end Initialize;

   procedure Probe (Target : I2C_Address; Result : out Ack_State) is
   begin
      Result := (if Target = 16#77# then Ack else Nak);
   end Probe;

   procedure Begin_Write (Target : I2C_Address; Length : Natural; Stop : Boolean) is
   begin
      pragma Assert (Target = 16#77# and Remaining = 0);
      pragma Assert (Next in Power_Reg | Calibration_Reg | Id_Reg);
      pragma Assert (Length = (if Next = Power_Reg then 2 else 1));
      pragma Assert (Stop = (Next = Power_Reg));
      Reading := False;
      Remaining := Length;
      if Next = Id_Reg then
         Put_Line ("Begin_Write  target 0x77   length 1   stop FALSE");
      end if;
   end Begin_Write;

   procedure Send (B : Storage_Element) is
   begin
      pragma Assert (not Reading and Remaining > 0);
      case Next is
         when Power_Reg =>
            pragma Assert (B = 16#1B#);
            Next := Power_Value;
         when Power_Value =>
            pragma Assert (B = 16#32#);
            Next := Calibration_Reg;
         when Calibration_Reg =>
            pragma Assert (B = 16#31#);
            Next := Calibration_Data;
         when Id_Reg =>
            pragma Assert (B = 16#00#);
            Put_Line ("Send         0x00");
            Next := Id_Data;
         when others => raise Program_Error;
      end case;
      Remaining := Remaining - 1;
   end Send;

   procedure Begin_Read (Target : I2C_Address; Length : Natural; Stop : Boolean) is
   begin
      pragma Assert (Target = 16#77# and Remaining = 0 and Stop);
      pragma Assert (Next in Calibration_Data | Id_Data);
      pragma Assert (Length = (if Next = Calibration_Data then 5 else 1));
      Reading := True;
      Remaining := Length;
      if Next = Id_Data then
         Put_Line ("Begin_Read   target 0x77   length 1   stop TRUE");
      end if;
   end Begin_Read;

   procedure Recv (B : out Storage_Element; Ack : Boolean) is
   begin
      pragma Assert (Reading and Remaining > 0);
      pragma Assert (Ack = (Remaining > 1));
      Remaining := Remaining - 1;
      case Next is
         when Calibration_Data =>
            B := 0;
            if Remaining = 0 then
               Next := Id_Reg;
            end if;
         when Id_Data =>
            B := 16#60#;
            Put_Line ("Recv         0x60                     ack FALSE");
            Next := Done;
         when others => raise Program_Error;
      end case;
   end Recv;

   procedure Check_Complete is
   begin
      pragma Assert (Next = Done and Remaining = 0);
   end Check_Complete;
end Board;
