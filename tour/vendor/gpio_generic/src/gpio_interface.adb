with Gpio_Control;
with Gpio_Data;

package body Gpio_Interface is

   package Control is new Gpio_Control 
      (Pin              => Pin, 
       Driver_Configure => Driver_Configure);

   package Data is new Gpio_Data
      (Pin           => Pin, 
       Driver_Set    => Driver_Set,
       Driver_Clr    => Driver_Clr,
       Driver_Toggle => Driver_Toggle,
       Driver_Read   => Driver_Read);

   ----------------
   -- Control API --
   ----------------

   procedure Configure
     (P      : Pin;
      Cfg    : Gpio_Types.Gpio_Config) is
   begin
      Control.Configure (P, Cfg);
   end Configure;

   ----------------
   -- Data Plane --
   ----------------

   procedure Set (P : Pin) is
   begin
      Data.Set (P);
   end Set;

   procedure Clr (P : Pin) is
   begin
      Data.Clr (P);
   end Clr;

   procedure Toggle (P : Pin) is
   begin
      Data.Toggle (P);
   end Toggle;

   function Read (P : Pin) return MT.Bit is
   begin
      return Data.Read (P);
   end Read;

end Gpio_Interface;