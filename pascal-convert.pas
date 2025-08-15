program Convert;
uses convert_my;
uses crt;
var I:integer;
f:text;
begin
  writeln('The converter');
  writeln;
  while true do
  begin
  writeln('1.Convert Currency');
  writeln('2.Convert to Miles');
  writeln('3.Convert to Pounds');
  writeln('4.Show the history');
  writeln('5.Exit');
  writeln;
  Write('Enter your menu item:');
  Readln(i);
  
  case i of
    1:Menu_Val();
    2:Menu_Mel();
    3:Menu_Ves();
    4:History_SHOW();
    5: begin
      writeln('You have logged out of the program...');
      Assign(f,'History.txt');
      Erase(f);
      
      break;
    end;
  end;
  end;
end.