with Ada.Text_IO;
with FB_Interface;
with FB_Types;
with DC_Types; use DC_Types;
with MT; use MT;
with System; use System;
with System.Storage_Elements; use System.Storage_Elements;

--  Address tokens are never dereferenced. This records the display contract,
--  including the point at which each layer may be presented.
procedure Check_FB is
   use type MT.UInt32, MT.UInt8;
   type Buffers is array (LCD_Layer) of Address;
   Visible : Buffers := [others => Null_Address];
   Started, Pending : Boolean := False;
   Allocations, Clears, Changes, Reloads, Waits : Natural := 0;
   function Token (I : Positive) return Address is
     (To_Address (Integer_Address (I) * 4096));
   function Reserve (Amount : UInt32; Align : UInt32) return Address is
   begin
      pragma Assert (Amount = 16 * 8 * 2 and Align > 0);
      Allocations := Allocations + 1;
      return Token (Allocations);
   end Reserve;
   procedure Fill (Addr : Address; Size : UInt32; Value : UInt8) is
   begin
      Clears := Clears + 1;
      pragma Assert (Addr = Token (Clears) and Size = 256 and Value = 0);
   end Fill;
   procedure Init is
   begin
      pragma Assert (not Started);
      Started := True;
   end Init;
   function Is_Initialized return Boolean is (Started);
   procedure Background (R, G, B : UInt8) is null;
   procedure Layer_Init
     (Layer : LCD_Layer; Format : Pixel_Format; Buffer : Address;
      X, Y : Natural; W, H : Positive; Constant_Alpha : UInt8; BF : Blending_Factor)
   is
   begin
      pragma Assert (Started and Format = RGB565 and W = 16 and H = 8);
      pragma Assert (Clears = Allocations and Buffer = Token (Clears - 1));
      Visible (Layer) := Buffer;
   end Layer_Init;
   function Get_Buffer (Layer : LCD_Layer) return Address is (Visible (Layer));
   procedure Set_Buffer (Layer : LCD_Layer; Addr : Address) is
   begin
      pragma Assert (not Pending and Visible (Layer) /= Addr);
      Changes := Changes + 1;
      Visible (Layer) := Addr;
   end Set_Buffer;
   procedure Reload (Mode : Reload_Mode) is
   begin
      pragma Assert (Mode = Immediate and Changes = 2 and Reloads = 0);
      Reloads := Reloads + 1;
   end Reload;
   procedure Reload_Async is
   begin
      pragma Assert (Changes = 4 and Reloads = 1 and not Pending);
      Pending := True;
      Reloads := Reloads + 1;
   end Reload_Async;
   procedure Wait_For_Reload is
   begin
      pragma Assert (Pending);
      Pending := False;
      Waits := Waits + 1;
   end Wait_For_Reload;

   package FB is new FB_Interface
     (LCD_Width => 16, LCD_Height => 8,
      DC_Initialize => Init, DC_Is_Initialized => Is_Initialized,
      DC_Set_Background => Background, DC_Reload => Reload,
      DC_Reload_Async => Reload_Async, DC_Wait_For_Reload => Wait_For_Reload,
      DC_Set_Frame_Buffer => Set_Buffer, DC_Layer_Init => Layer_Init,
      DC_Get_Frame_Buffer => Get_Buffer, Driver_Reserve => Reserve, Driver_Fill => Fill);
begin
   FB.Initialize (FB_Types.Polling);
   for Layer in LCD_Layer loop
      FB.Initialize_Layer (Layer, RGB565);
   end loop;
   pragma Assert (Allocations = 4 and Clears = 4);
   pragma Assert (Visible = [Token (1), Token (3)]);
   pragma Assert (FB.Get_Hidden_Buffer (Layer_1).Addr = Token (2));
   pragma Assert (FB.Get_Hidden_Buffer (Layer_2).Addr = Token (4));
   FB.Update_Layers;
   pragma Assert (Visible = [Token (2), Token (4)] and Reloads = 1);
   pragma Assert (FB.Get_Hidden_Buffer (Layer_1).Addr = Token (1));
   pragma Assert (FB.Get_Hidden_Buffer (Layer_2).Addr = Token (3));
   FB.Initialize (FB_Types.Interrupt);
   FB.Update_Layers;
   pragma Assert (Visible = [Token (1), Token (3)] and Reloads = 2);
   pragma Assert (Waits = 1 and not Pending);
   Ada.Text_IO.Put_Line ("PASS  framebuffer swaps, one reload per update, async wait");
end Check_FB;
