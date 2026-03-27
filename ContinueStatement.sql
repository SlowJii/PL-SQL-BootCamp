-- Bang cuu chuong CHAN
   SET SERVEROUTPUT ON
begin
   dbms_output.put_line('Cuu chuong toan thuat - phien ban so Chan');
   << outer >> for i in 1..9 loop
      << inner >> for j in 1..10 loop
         continue inner when mod(
            i,
            2
         ) = 1;
         dbms_output.put_line(i
                              || ' x '
                              || j
                              || ' = ' || i * j);
      end loop inner;
      dbms_output.put_line('-----------------------------------------');
   end loop outer;
end;