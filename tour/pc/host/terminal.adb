with Ada.Text_IO;
procedure Terminal (Buf : Storage_Array) is
begin
   for Byte of Buf loop
      case Character'Val (Byte) is
         when ASCII.CR => null;
         when ASCII.LF => Ada.Text_IO.New_Line;
         when others   => Ada.Text_IO.Put (Character'Val (Byte));
      end case;
   end loop;
end Terminal;
