with Gpio_Types;
with MT;

generic
   type Pin_T is private;
   with procedure Driver_Configure (P   : Pin_T;
                                    Cfg : Gpio_Types.Gpio_Config);
   with procedure Driver_Set (P : Pin_T);
   with procedure Driver_Clr (P : Pin_T);
   with procedure Driver_Toggle (P : Pin_T);
   with function Driver_Read (P : Pin_T) return MT.Bit;
package Gpio_Interface is

   subtype Pin is Pin_T;

   procedure Configure
     (P      : Pin;
      Cfg    : Gpio_Types.Gpio_Config);

   procedure Set    (P : Pin);
   procedure Clr    (P : Pin);
   procedure Toggle (P : Pin);

   function Read (P : Pin) return MT.Bit;

end Gpio_Interface;