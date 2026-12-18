with Board;
with Gpio;

procedure Blink is
begin
   Board.Initialize;
   loop
      Gpio.Toggle (Board.Led);
      delay 0.5;
   end loop;
end Blink;
