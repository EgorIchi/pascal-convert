unit convert_my;

interface
var f:text;
procedure Menu_Val();
procedure Menu_Mel();
procedure Menu_Ves();
procedure History_SHOW();

implementation

procedure Menu_Mel();
var i:integer;
s:string;
sum:real;
begin
 writeln;
 Write('Enter kilometers:'); 
 Readln(i);
 if (i<0) or (i=0) then writeln('Your value cannot be less than 0')
 else begin
 sum:=i*0.621371;
 s:=DateTime.Now.ToString()+' : '+i+' kms'+' -> '+sum+' mils';
 Writeln(s);
 writeln;
  Assign(f,'History.txt');
  Append(f);
     Writeln(f,s);
     Close(f);
 end;
  
end;
procedure Menu_Val();
var i:integer;
s:string;
sum:real;
r:real;
begin
  writeln;
 Writeln('Money Converter');
 writeln();
 while true do
 begin
 Write('Enter how many dollars to transfer:'); 
 Readln(r);
 
 if (r<0) or (r=0) then begin
 writeln;
 writeln('Your value cannot be less than 0');
 writeln;
  break;
 end
 else begin
 Writeln('What currency do you want to transfer:');
 Writeln('1-RUS');
 Writeln('2-EUR');
 WRiteln('3-JAP');
 Writeln('4-Exit');
 Writeln();
 Write('Your chosen currency number:');
 Readln(i);
    case i of 
   1:begin
     Assign(f,'History.txt');
     Append(f);
     
     sum:=r*90;
     s:=DateTime.Now.ToString()+' : '+r+' USD'+' -> '+sum+' RUS';
     Writeln(s);
     Writeln(f,s);
     Close(f);
     writeln;
     break;
   end;
   2:begin
      Assign(f,'History.txt');
     Append(f);
     sum:=r*0.85;
      s:=DateTime.Now.ToString()+' : '+r+' USD'+' -> '+sum+' EUR';
      WRiteln(s);
      Writeln(f,s);
      Close(f);
      writeln;
      break;
   end;
   3:begin
     
     sum:=r*150;
     s:=DateTime.Now.ToString()+' : '+r+' USD'+' -> '+sum+' JAP';
     WRiteln(s);
     writeln;
     Assign(f,'History.txt');
     Append(f);
     Writeln(f,s);
     Close(f);
     break;
   end;
   4:begin
     writeln('You have logged out of the section');
     writeln;
     break;
   end;
   else writeln('There is no such operation number.....');
 end;
 end;
 
end;
end;

procedure Menu_Ves();
var i:integer;
s:string;
sum:real;
begin
 writeln;
 Write('Enter the kill charts:'); 
 Readln(i);
 if (i<0) or (i=0) then writeln('Your value cannot be less than 0')
 else begin
   sum:=i*2.2;
 s:=DateTime.Now.ToString()+' : '+i+' kgs'+' -> '+sum+' fns';
 Writeln(s);
 writeln;
  Assign(f,'History.txt');
     Append(f);
     Writeln(f,s);
     Close(f);
 end;
end;
procedure History_SHOW();
var s:String;
begin
  Writeln();
  Writeln('History:');
  Assign(f,'History.txt');
  Reset(f);
  while not(Eof(f)) do
  begin
    Readln(f,s);

  end;
  Writeln(s);
  close(f);
  Writeln();
end;
begin
Assign(f,'History.txt');
Rewrite(f);
Writeln(f,'Your history');
Writeln(f,'---------------------------------------------------------');
Writeln(f,'---------------------------------------------------------');
Close(f);
end.