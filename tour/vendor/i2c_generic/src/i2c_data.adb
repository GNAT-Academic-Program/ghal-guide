package body I2C_Data
   with SPARK_Mode => On
is

   procedure Write
     (Target : I2C_Types.I2C_Address;
      Buf    : Storage_Array)
   is
   begin
      Driver_Begin_Write (Target, Buf'Length, Stop => True);
      for I in Buf'Range loop
         Driver_Send (Buf (I));
      end loop;
   end Write;

   procedure Read
     (Target : I2C_Types.I2C_Address;
      Buf    : out Storage_Array)
   is
      B : Storage_Element;
   begin
      Driver_Begin_Read (Target, Buf'Length, Stop => True);
      for I in Buf'Range loop
         Driver_Recv (B, Ack => I /= Buf'Last);
         Buf (I) := B;
      end loop;
   end Read;

   procedure Write_Read
     (Target : I2C_Types.I2C_Address;
      Tx_Buf : Storage_Array;
      Rx_Buf : out Storage_Array)
   is
      B : Storage_Element;
   begin
      Driver_Begin_Write (Target, Tx_Buf'Length, Stop => False);
      for I in Tx_Buf'Range loop
         Driver_Send (Tx_Buf (I));
      end loop;

      Driver_Begin_Read (Target, Rx_Buf'Length, Stop => True);
      for I in Rx_Buf'Range loop
         Driver_Recv (B, Ack => I /= Rx_Buf'Last);
         Rx_Buf (I) := B;
      end loop;
   end Write_Read;

end I2C_Data;