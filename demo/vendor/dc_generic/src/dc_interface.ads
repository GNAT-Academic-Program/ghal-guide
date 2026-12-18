with MT;       use MT;
with System;
with DC_Types; use DC_Types;

--  DC_Interface — generic display controller interface.
--  Composes DC_Control and DC_Data via internal instantiations.
--  One instantiation per physical display controller.
--  State (Is_Initialized) lives at board level via Driver_Is_Initialized formal.

generic
   --  Lifecycle
   with procedure Driver_Initialize;
   --  Configure PLL, GPIO, timing registers, enable output.
   --  Called once. Idempotency is guarded by Driver_Is_Initialized.

   with function  Driver_Is_Initialized return Boolean;
   --  Returns True if Driver_Initialize has already been called.
   --  State owned by the board crate (e.g. LTDC_GPIO or board.adb).

   with procedure Driver_Start;
   with procedure Driver_Stop;

   with procedure Driver_Set_Background (R, G, B : UInt8);

   with procedure Driver_Reload (Mode : Reload_Mode);
   with procedure Driver_Reload_Async;
   with procedure Driver_Wait_For_Reload;

   --  Layer operations
   with procedure Driver_Layer_Init
     (Layer          : LCD_Layer;
      Format         : Pixel_Format;
      Buffer         : System.Address;
      X, Y           : Natural;
      W, H           : Positive;
      Constant_Alpha : UInt8;
      BF             : Blending_Factor);

   with procedure Driver_Set_Frame_Buffer
     (Layer : LCD_Layer;
      Addr  : System.Address);

   with function Driver_Get_Frame_Buffer
     (Layer : LCD_Layer)
      return System.Address;

   with procedure Driver_Set_Layer_State
     (Layer   : LCD_Layer;
      Enabled : Boolean);

package DC_Interface is

   --  Control plane operations
   procedure Initialize;
   --  Calls Driver_Initialize if not Driver_Is_Initialized.

   function Initialized return Boolean;

   procedure Start;
   procedure Stop;

   procedure Set_Background (R, G, B : UInt8);

   procedure Reload (Mode : Reload_Mode := On_VSync);
   procedure Reload_Async;
   procedure Wait_For_Reload;

   --  Data plane operations
   procedure Layer_Init
     (Layer          : LCD_Layer;
      Format         : Pixel_Format;
      Buffer         : System.Address;
      X, Y           : Natural;
      W, H           : Positive;
      Constant_Alpha : UInt8           := 255;
      BF             : Blending_Factor := BF_Pixel_Alpha_X_Constant_Alpha);

   procedure Set_Frame_Buffer
     (Layer : LCD_Layer;
      Addr  : System.Address);

   function Get_Frame_Buffer
     (Layer : LCD_Layer)
      return System.Address;

   procedure Set_Layer_State
     (Layer   : LCD_Layer;
      Enabled : Boolean);

end DC_Interface;
