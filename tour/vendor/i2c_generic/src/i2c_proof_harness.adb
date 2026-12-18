package body I2C_Proof_Harness
  with SPARK_Mode => On
is
   procedure Begin_Write
     (Target : I2C_Types.I2C_Address;
      Length : Natural;
      Stop   : Boolean)
   is
   begin
      null;
   end Begin_Write;

   procedure Send
     (B : System.Storage_Elements.Storage_Element)
   is
   begin
      null;
   end Send;

   procedure Begin_Read
     (Target : I2C_Types.I2C_Address;
      Length : Natural;
      Stop   : Boolean)
   is
   begin
      null;
   end Begin_Read;

   procedure Recv
     (B   : out System.Storage_Elements.Storage_Element;
      Ack : Boolean)
   is
   begin
      B := 0;
   end Recv;

end I2C_Proof_Harness;