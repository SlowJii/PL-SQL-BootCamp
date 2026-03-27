-- Bai toan bang cuu chuong
   set serveroutput ON
begin
   dbms_output.put_line('Cuu Chuong toan thuat');
   << outer >> for i in 1..9 loop
      dbms_output.put_line('-----------------------');
      dbms_output.put_line('Cuu chuong hang ' || i);
      << inner >> for j in 1..10 loop
         dbms_output.put_line(i
                              || ' x '
                              || j
                              || ' = ' || i * j);
      end loop inner;
   end loop outer;
end;