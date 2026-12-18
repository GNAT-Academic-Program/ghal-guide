with MT;       use MT;
with DC_Types; use DC_Types;

--  DC_Control — display controller lifecycle and global configuration.
--  Handles initialization, start/stop, background color, and reload operations.
--  No layer-specific operations.

generic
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

package DC_Control is

   procedure Initialize;
   --  Calls Driver_Initialize if not Driver_Is_Initialized.

   function Initialized return Boolean;

   procedure Start;
   procedure Stop;

   procedure Set_Background (R, G, B : UInt8);

   procedure Reload (Mode : Reload_Mode := On_VSync);
   procedure Reload_Async;
   procedure Wait_For_Reload;

end DC_Control;
