   SET SERVEROUTPUT ON

declare
   a number := 6;
   b number := 8;
   c number := 10;
begin
   if a + b > c then
      dbms_output.put_line('Triangle');
   elsif a + b < c then
      dbms_output.put_line('Not is Triangle');
   else
      dbms_output.put_line('Nothing');
   end if;
end;