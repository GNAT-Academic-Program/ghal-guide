with Ada.Text_IO;
package body Gpio is
   Lit : Boolean := False;
   procedure Toggle (P : Pin) is
   begin
      pragma Assert (P = 1);
      Lit := not Lit;
      Ada.Text_IO.Put_Line (if Lit then "LED on" else "LED off");
   end Toggle;
end Gpio;
