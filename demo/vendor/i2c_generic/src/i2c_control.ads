with I2C_Types;

generic
   with procedure Driver_Init    (Cfg : I2C_Types.I2C_Config);
   with procedure Driver_Enable;
   with procedure Driver_Disable;
   with procedure Driver_Reset;
   with procedure Driver_Recover;
   with procedure Driver_Probe   (Target : I2C_Types.I2C_Address;
                                  Result : out I2C_Types.Ack_State);

package I2C_Control
   with SPARK_Mode => On
is

   procedure Init    (Cfg : I2C_Types.I2C_Config);

   procedure Enable;

   procedure Disable;

   procedure Reset;

   procedure Recover;

   procedure Probe   (Target : I2C_Types.I2C_Address;
                      Result : out I2C_Types.Ack_State);

end I2C_Control;