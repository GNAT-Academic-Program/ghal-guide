with MT;

generic
   type Pin is private;

   with procedure Driver_Set (P : Pin);
   with procedure Driver_Clr (P : Pin);
   with procedure Driver_Toggle (P : Pin);

   with function Driver_Read (P : Pin) return MT.Bit;

package Gpio_Data is

   procedure Set    (P : Pin);
   procedure Clr    (P : Pin);
   procedure Toggle (P : Pin);

   function Read (P : Pin) return MT.Bit;

end Gpio_Data;