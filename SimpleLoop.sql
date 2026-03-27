   SET SERVEROUTPUT ON

declare
   v_counter number := 1;
begin
   loop
      dbms_output.put_line('Countdown: ' || v_counter);
      v_counter := v_counter + 1;
      exit when v_counter = 10;
   end loop;
end;