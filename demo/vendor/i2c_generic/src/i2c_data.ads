with I2C_Types;
with System.Storage_Elements; use System.Storage_Elements;

generic
   with procedure Driver_Begin_Write (Target : I2C_Types.I2C_Address;
                                      Length : Natural;
                                      Stop   : Boolean);
   with procedure Driver_Begin_Read  (Target : I2C_Types.I2C_Address;
                                      Length : Natural;
                                      Stop   : Boolean);
   with procedure Driver_Send        (B      : Storage_Element);
   with procedure Driver_Recv        (B      : out Storage_Element;
                                      Ack    : Boolean);

package I2C_Data
   with SPARK_Mode => On
is

   procedure Write (Target : I2C_Types.I2C_Address;
                    Buf    : Storage_Array)
            with Pre => Buf'Length in 1 .. 255;

   procedure Read  (Target : I2C_Types.I2C_Address;
                    Buf    : out Storage_Array)
            with Pre => Buf'Length in 1 .. 255;

   procedure Write_Read (Target : I2C_Types.I2C_Address;
                         Tx_Buf : Storage_Array;
                         Rx_Buf : out Storage_Array)
            with Pre =>
               Tx_Buf'Length in 1 .. 255 and
               Rx_Buf'Length in 1 .. 255;

end I2C_Data;