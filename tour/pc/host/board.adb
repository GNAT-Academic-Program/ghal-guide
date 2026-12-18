with System.Storage_Elements; use type System.Storage_Elements.Storage_Element;
with Ada.Environment_Variables;
package body Board is
   Mode : constant String := Ada.Environment_Variables.Value ("SENSOR", "bmp390");
   Reg : Storage_Element := 0;
   Remaining : Natural := 0;
   Reading, Configured : Boolean := False;
   Active : I2C_Address := 0;

   function Present (Target : I2C_Address) return Boolean is
     (Mode /= "absent" and Target in 16#76# .. 16#77#);

   procedure Initialize is
   begin
      I2C_1.Open ((Speed => Standard_Mode, Role => Master_Only));
   end Initialize;

   procedure Probe (Target : I2C_Address; Result : out Ack_State) is
   begin
      Result := (if Present (Target) then Ack else Nak);
   end Probe;

   procedure Begin_Write (Target : I2C_Address; Length : Natural; Stop : Boolean) is
   begin
      pragma Assert (Present (Target) and Remaining = 0);
      pragma Assert (Length in 1 .. 2 and (Stop = (Length = 2)));
      Active := Target;
      Reading := False;
      Configured := False;
      Remaining := Length;
   end Begin_Write;

   procedure Send (B : Storage_Element) is
   begin
      pragma Assert (not Reading and Remaining > 0);
      if Configured then
         pragma Assert (Reg = 16#1B# and B = 16#32#);
      else
         Reg := B;
         Configured := True;
      end if;
      Remaining := Remaining - 1;
   end Send;

   procedure Begin_Read (Target : I2C_Address; Length : Natural; Stop : Boolean) is
   begin
      pragma Assert (Active = Target and Remaining = 0 and Stop);
      pragma Assert (Length = (case Reg is
         when 0 => 1, when 16#31# => 5, when 7 => 3, when others => 0));
      Reading := True;
      Remaining := Length;
   end Begin_Read;

   procedure Recv (B : out Storage_Element; Ack : Boolean) is
   begin
      pragma Assert (Reading and Remaining > 0 and Ack = (Remaining > 1));
      --  Both devices return the same raw reading. They have different T1.
      B := (case Reg is
         when 0 => (if Mode = "other" then 16#42# else 16#60#),
         when 16#32# => (if Active = 16#77# then 16#40# else 16#3F#),
         when 16#34# => 16#40#,
         when 9 => 16#59#,
         when others => 0);
      Reg := Reg + 1;
      Remaining := Remaining - 1;
   end Recv;
end Board;
