with System;
with MT;       use MT;
with DC_Types; use DC_Types;

--  DC_Data — display controller layer operations.
--  Handles layer initialization, frame buffer management, and layer state.
--  No lifecycle or global configuration operations.

generic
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

package DC_Data is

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

end DC_Data;
