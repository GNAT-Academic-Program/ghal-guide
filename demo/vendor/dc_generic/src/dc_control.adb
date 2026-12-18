package body DC_Control is

   procedure Initialize is
   begin
      if Driver_Is_Initialized then
         return;
      end if;
      Driver_Initialize;
   end Initialize;

   function Initialized return Boolean is (Driver_Is_Initialized);

   procedure Start           is begin Driver_Start;           end Start;
   procedure Stop            is begin Driver_Stop;            end Stop;
   procedure Reload_Async    is begin Driver_Reload_Async;    end Reload_Async;
   procedure Wait_For_Reload is begin Driver_Wait_For_Reload; end Wait_For_Reload;

   procedure Set_Background (R, G, B : UInt8) is
   begin
      Driver_Set_Background (R, G, B);
   end Set_Background;

   procedure Reload (Mode : Reload_Mode := On_VSync) is
   begin
      Driver_Reload (Mode);
   end Reload;

end DC_Control;
