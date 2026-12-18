with I2C_Control;
with I2C_Data;

package body I2C_Interface
   with SPARK_Mode => On
is

   package Control is new I2C_Control
     (Driver_Init    => Driver_Init,
      Driver_Enable  => Driver_Enable,
      Driver_Disable => Driver_Disable,
      Driver_Reset   => Driver_Reset,
      Driver_Recover => Driver_Recover,
      Driver_Probe   => Driver_Probe);

   package Data is new I2C_Data
     (Driver_Begin_Write => Driver_Begin_Write,
      Driver_Begin_Read  => Driver_Begin_Read,
      Driver_Send        => Driver_Send,
      Driver_Recv        => Driver_Recv);

   procedure Open (Cfg : I2C_Types.I2C_Config) is
   begin
      Control.Init   (Cfg);
      Control.Enable;
   end Open;

   procedure Close is
   begin
      Control.Disable;
   end Close;

   procedure Reset is
   begin
      Control.Reset;
   end Reset;

   procedure Recover is
   begin
      Control.Recover;
   end Recover;

   procedure Probe
     (Target : I2C_Types.I2C_Address;
      Result : out Boolean)
   is
      use type I2C_Types.Ack_State;
      Ack_Result : I2C_Types.Ack_State;
   begin
      Control.Probe (Target, Ack_Result);
      Result := (Ack_Result = I2C_Types.Ack);
   end Probe;

   procedure Write
     (Target : I2C_Types.I2C_Address;
      Buf    : Storage_Array)
   is
   begin
      Data.Write (Target, Buf);
   end Write;

   procedure Read
     (Target : I2C_Types.I2C_Address;
      Buf    : out Storage_Array)
   is
   begin
      Data.Read (Target, Buf);
   end Read;

   procedure Write_Read
     (Target : I2C_Types.I2C_Address;
      Tx_Buf : Storage_Array;
      Rx_Buf : out Storage_Array)
   is
   begin
      Data.Write_Read (Target, Tx_Buf, Rx_Buf);
   end Write_Read;

end I2C_Interface;