with Board;
with Gpio;
with Debug;

procedure Console is
begin
   Board.Initialize;
   loop
      Gpio.Toggle (Board.Led);
      Debug.Put_Line ("tick");
      delay 0.5;
   end loop;
end Console;
