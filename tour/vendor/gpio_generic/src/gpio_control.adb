package body Gpio_Control is

   procedure Configure
     (P      : Pin;
      Cfg    : Gpio_Types.Gpio_Config) is
   begin
      Driver_Configure (P, Cfg);
   end Configure;

end Gpio_Control;