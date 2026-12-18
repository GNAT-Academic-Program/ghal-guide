with Gpio;
with I2C_Interface;
with I2C_Types; use I2C_Types;

--  Host substitute for the Nucleo's Board package.
package Board is
   procedure Init (Cfg : I2C_Config) is null;
   procedure No_Op is null;
   procedure Probe (Target : I2C_Address; Result : out Ack_State);
   procedure Begin_Write (Target : I2C_Address; Length : Natural; Stop : Boolean);
   procedure Begin_Read  (Target : I2C_Address; Length : Natural; Stop : Boolean);
   procedure Send (B : Storage_Element);
   procedure Recv (B : out Storage_Element; Ack : Boolean);

   package I2C_1 is new I2C_Interface
     (Driver_Init        => Init,
      Driver_Enable      => No_Op,
      Driver_Disable     => No_Op,
      Driver_Reset       => No_Op,
      Driver_Recover     => No_Op,
      Driver_Probe       => Probe,
      Driver_Begin_Write => Begin_Write,
      Driver_Begin_Read  => Begin_Read,
      Driver_Send        => Send,
      Driver_Recv        => Recv);

   procedure Initialize;
   Led : constant Gpio.Pin := 1;
end Board;
