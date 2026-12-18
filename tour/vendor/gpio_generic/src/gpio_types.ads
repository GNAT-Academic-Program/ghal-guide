package Gpio_Types is

   GPIO_Error       : exception;  -- bad pin, bad state, internal fault
   GPIO_Unsupported : exception;  -- valid request but hardware can't do it

   type Pin_Mode is (Input, Output, Alternate, Analog);
   type Pull_Resistor is (None, Pull_Up, Pull_Down);
   type Drive_Type is (Push_Pull, Open_Drain);
   type Speed_Level is (Low_Speed, Medium_Speed, High_Speed, Very_High_Speed);
   type Logic_Level is (Low, High);

   subtype Alternate_Function is Natural range 0 .. 15;

   type Gpio_Config (Mode : Pin_Mode := Input) is record
      Pull          : Pull_Resistor := None;
      case Mode is
         when Output | Alternate =>
            Drive      : Drive_Type  := Push_Pull;
            Speed      : Speed_Level := Medium_Speed;
            Init_State : Logic_Level := Low;
            case Mode is
               when Alternate =>
                  AF : Alternate_Function := 0;
               when others => null;
            end case;
         when others => null;
      end case;
   end record;

end Gpio_Types;