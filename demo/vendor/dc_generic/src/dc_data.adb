package body DC_Data is

   procedure Layer_Init
     (Layer          : LCD_Layer;
      Format         : Pixel_Format;
      Buffer         : System.Address;
      X, Y           : Natural;
      W, H           : Positive;
      Constant_Alpha : UInt8           := 255;
      BF             : Blending_Factor := BF_Pixel_Alpha_X_Constant_Alpha)
   is
   begin
      Driver_Layer_Init (Layer, Format, Buffer, X, Y, W, H, Constant_Alpha, BF);
   end Layer_Init;

   procedure Set_Frame_Buffer (Layer : LCD_Layer; Addr : System.Address) is
   begin
      Driver_Set_Frame_Buffer (Layer, Addr);
   end Set_Frame_Buffer;

   function Get_Frame_Buffer (Layer : LCD_Layer) return System.Address is
     (Driver_Get_Frame_Buffer (Layer));

   procedure Set_Layer_State (Layer : LCD_Layer; Enabled : Boolean) is
   begin
      Driver_Set_Layer_State (Layer, Enabled);
   end Set_Layer_State;

end DC_Data;
