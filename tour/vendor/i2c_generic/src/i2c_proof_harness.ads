with I2C_Data;
with I2C_Types;
with System.Storage_Elements;

package I2C_Proof_Harness
  with SPARK_Mode => On
is

   procedure Begin_Write
     (Target : I2C_Types.I2C_Address;
      Length : Natural;
      Stop   : Boolean)
   with
     Global => null,
     Pre    => Length in 1 .. 255;

   procedure Send
     (B : System.Storage_Elements.Storage_Element)
   with Global => null;

   procedure Begin_Read
     (Target : I2C_Types.I2C_Address;
      Length : Natural;
      Stop   : Boolean)
   with
     Global => null,
     Pre    => Length in 1 .. 255;

   procedure Recv
     (B   : out System.Storage_Elements.Storage_Element;
      Ack : Boolean)
   with Global => null;

   package Bus is new I2C_Data
     (Driver_Begin_Write => Begin_Write,
      Driver_Send        => Send,
      Driver_Begin_Read  => Begin_Read,
      Driver_Recv        => Recv);

end I2C_Proof_Harness;