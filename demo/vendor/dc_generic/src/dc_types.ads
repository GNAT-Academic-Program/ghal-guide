package DC_Types is
   pragma Pure;

   type LCD_Layer is (Layer_1, Layer_2);

   type Pixel_Format is
     (ARGB8888,
      RGB888,
      RGB565,
      ARGB1555,
      ARGB4444,
      L8,
      AL44,
      AL88);

   type Reload_Mode is (Immediate, On_VSync);

   type Blending_Factor is
     (BF_Constant_Alpha,
      BF_Pixel_Alpha_X_Constant_Alpha);

end DC_Types;