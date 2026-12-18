with Gpio_Types;

generic

   type Pin is private;

   with procedure Driver_Configure
     (P      : Pin;
      Cfg    : Gpio_Types.Gpio_Config);

package Gpio_Control is

   procedure Configure
     (P      : Pin;
      Cfg    : Gpio_Types.Gpio_Config);

end Gpio_Control;