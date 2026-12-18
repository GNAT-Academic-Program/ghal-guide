with I2C_Types;
with System.Storage_Elements; use System.Storage_Elements;

--  I2C_Interface models a physical I2C bus (I2C1, I2C2, etc.).
--  The instantiation IS the bus. There is no Device_T.
--
--  Device-level abstractions (chip address, state) belong in chip drivers
--  like FT5336 or BMP390, not here.

generic
   with procedure Driver_Init        (Cfg    : I2C_Types.I2C_Config);
   with procedure Driver_Enable;
   with procedure Driver_Disable;
   with procedure Driver_Reset;
   with procedure Driver_Recover;
   with procedure Driver_Probe       (Target : I2C_Types.I2C_Address;
                                      Result : out I2C_Types.Ack_State);
   with procedure Driver_Begin_Write (Target : I2C_Types.I2C_Address;
                                      Length : Natural;
                                      Stop   : Boolean);
   with procedure Driver_Begin_Read  (Target : I2C_Types.I2C_Address;
                                      Length : Natural;
                                      Stop   : Boolean);
   with procedure Driver_Send        (B      : Storage_Element);
   with procedure Driver_Recv        (B      : out Storage_Element;
                                      Ack    : Boolean);

package I2C_Interface
   with SPARK_Mode => On
is

   procedure Open    (Cfg : I2C_Types.I2C_Config);

   procedure Close;

   procedure Reset;

   procedure Recover;

   procedure Probe   (Target : I2C_Types.I2C_Address;
                      Result : out Boolean);
   --  Result is True if Target ACKed its address. Never raises on NAK;
   --  raises Bus_Fault only on a genuine bus fault.

   procedure Write   (Target : I2C_Types.I2C_Address;
                      Buf    : Storage_Array);

   procedure Read    (Target : I2C_Types.I2C_Address;
                      Buf    : out Storage_Array);

   procedure Write_Read (Target : I2C_Types.I2C_Address;
                         Tx_Buf : Storage_Array;
                         Rx_Buf : out Storage_Array);

end I2C_Interface;