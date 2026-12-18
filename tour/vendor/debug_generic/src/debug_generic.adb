package body Debug_Generic is

   procedure Put (S : String) is
      Buf : Storage_Array (1 .. Storage_Offset (S'Length));
      J   : Storage_Offset := Buf'First;
   begin
      for C of S loop
         Buf (J) := Storage_Element (Character'Pos (C));
         J := J + 1;
      end loop;
      Driver_Write (Buf);
   end Put;

   procedure Put_Line (S : String) is
   begin
      Put (S);
      Put ("" & ASCII.CR & ASCII.LF);
   end Put_Line;

   function Hex (B : Natural) return String is
      function Digit (N : Natural) return Character is
      (if N < 10 then Character'Val (Character'Pos ('0') + N)
         else Character'Val (Character'Pos ('A') + (N - 10)));
      --  Whole bytes, no leading zero bytes: 0x60, 0x0142, 0x12345678.
      function Bytes (N : Natural) return String is
        (if N < 16#100# then Digit (N / 16) & Digit (N mod 16)
         else Bytes (N / 16#100#) & Digit ((N / 16) mod 16) & Digit (N mod 16));
   begin
      return "0x" & Bytes (B);
   end Hex;

   function Img (N : Integer) return String is
   begin
      return Integer'Image (N);
   end Img;

end Debug_Generic;