   SET SERVEROUTPUT ON

begin
   for i in REVERSE 1..10 loop
      dbms_output.put_line('Count-up: ' || i);
   end loop;
end;