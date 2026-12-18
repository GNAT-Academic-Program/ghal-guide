with MT; use MT;

with System;

package Bitmap is
   pragma Pure;

   ------------
   -- Colors --
   ------------

   type Bitmap_Color_Mode is
     (ARGB_8888,
      RGB_888,
      RGB_565,
      ARGB_1555,
      ARGB_4444,
      L_8,
      AL_44,
      AL_88,
      L_4,
      A_8,
      A_4)
     with Size => 4;

   type Bitmap_Color is record
      Alpha : UInt8;
      Red   : UInt8;
      Green : UInt8;
      Blue  : UInt8;
   end record with Size => 32;

   for Bitmap_Color use record
      Blue  at 0 range 0 .. 7;
      Green at 1 range 0 .. 7;
      Red   at 2 range 0 .. 7;
      Alpha at 3 range 0 .. 7;
   end record;

   Transparent : constant Bitmap_Color := (0,   0,   0,   0);
   Black       : constant Bitmap_Color := (255, 0,   0,   0);
   White       : constant Bitmap_Color := (255, 255, 255, 255);

   function Bits_Per_Pixel (Mode : Bitmap_Color_Mode) return Positive is
     (case Mode is
         when ARGB_8888                               => 32,
         when RGB_888                                 => 24,
         when RGB_565 | ARGB_1555 | ARGB_4444 | AL_88 => 16,
         when L_8 | AL_44 | A_8                      => 8,
         when L_4 | A_4                              => 4);

   function UInt8s_Per_Pixel (Mode : Bitmap_Color_Mode) return Positive is
     ((Bits_Per_Pixel (Mode) + 7) / 8);

   -----------
   -- Point --
   -----------

   type Point is record
      X : Integer;
      Y : Integer;
   end record;

   ----------
   -- Rect --
   ----------

   type Rect is record
      X      : Integer;
      Y      : Integer;
      Width  : Natural;
      Height : Natural;
   end record;

   -------------------
   -- Bitmap_Buffer --
   -------------------

   type Bitmap_Buffer is record
      Addr       : System.Address    := System.Null_Address;
      Width      : Natural           := 0;
      Height     : Natural           := 0;
      Color_Mode : Bitmap_Color_Mode := ARGB_8888;
      Swapped    : Boolean           := False;
   end record;

   function Buffer_Size (Buffer : Bitmap_Buffer) return Natural is
     ((Buffer.Width * Buffer.Height * Bits_Per_Pixel (Buffer.Color_Mode)
       + 7) / 8);

end Bitmap;