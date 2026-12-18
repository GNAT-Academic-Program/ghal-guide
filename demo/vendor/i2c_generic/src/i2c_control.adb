package body I2C_Control
   with SPARK_Mode => On
is

   procedure Init (Cfg : I2C_Types.I2C_Config) is
   begin
      Driver_Init (Cfg);
   end Init;

   procedure Enable is
   begin
      Driver_Enable;
   end Enable;

   procedure Disable is
   begin
      Driver_Disable;
   end Disable;

   procedure Reset is
   begin
      Driver_Reset;
   end Reset;

   procedure Recover is
   begin
      Driver_Recover;
   end Recover;

   procedure Probe
     (Target : I2C_Types.I2C_Address;
      Result : out I2C_Types.Ack_State)
   is
   begin
      Driver_Probe (Target, Result);
   end Probe;

end I2C_Control;