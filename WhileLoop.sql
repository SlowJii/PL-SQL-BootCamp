   SET SERVEROUTPUT ON

declare
   v_count number := 1;
begin
   while v_count <= 10 loop
      dbms_output.put_line('Countdown: ' || v_count);
      v_count := v_count + 1;
   end loop;
end;