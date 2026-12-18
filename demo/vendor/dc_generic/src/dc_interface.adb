with DC_Control;
with DC_Data;

package body DC_Interface is

   --  Internal instantiations of control and data planes
   package Control is new DC_Control
     (Driver_Initialize      => Driver_Initialize,
      Driver_Is_Initialized  => Driver_Is_Initialized,
      Driver_Start           => Driver_Start,
      Driver_Stop            => Driver_Stop,
      Driver_Set_Background  => Driver_Set_Background,
      Driver_Reload          => Driver_Reload,
      Driver_Reload_Async    => Driver_Reload_Async,
      Driver_Wait_For_Reload => Driver_Wait_For_Reload);

   package Data is new DC_Data
     (Driver_Layer_Init       => Driver_Layer_Init,
      Driver_Set_Frame_Buffer => Driver_Set_Frame_Buffer,
      Driver_Get_Frame_Buffer => Driver_Get_Frame_Buffer,
      Driver_Set_Layer_State  => Driver_Set_Layer_State);

   --  Control plane wrappers
   procedure Initialize      is begin Control.Initialize;      end Initialize;
   function  Initialized return Boolean is (Control.Initialized);
   procedure Start           is begin Control.Start;           end Start;
   procedure Stop            is begin Control.Stop;            end Stop;
   procedure Reload_Async    is begin Control.Reload_Async;    end Reload_Async;
   procedure Wait_For_Reload is begin Control.Wait_For_Reload; end Wait_For_Reload;

   procedure Set_Background (R, G, B : UInt8) is
   begin
      Control.Set_Background (R, G, B);
   end Set_Background;

   procedure Reload (Mode : Reload_Mode := On_VSync) is
   begin
      Control.Reload (Mode);
   end Reload;

   --  Data plane wrappers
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
      Data.Layer_Init (Layer, Format, Buffer, X, Y, W, H, Constant_Alpha, BF);
   end Layer_Init;

   procedure Set_Frame_Buffer (Layer : LCD_Layer; Addr : System.Address) is
   begin
      Data.Set_Frame_Buffer (Layer, Addr);
   end Set_Frame_Buffer;

   function Get_Frame_Buffer (Layer : LCD_Layer) return System.Address is
     (Data.Get_Frame_Buffer (Layer));

   procedure Set_Layer_State (Layer : LCD_Layer; Enabled : Boolean) is
   begin
      Data.Set_Layer_State (Layer, Enabled);
   end Set_Layer_State;

end DC_Interface;
