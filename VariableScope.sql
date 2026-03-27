/*
Variable scope - Phạm vi sử dụng của biến bao gồm block code (begin -> end) ở cùng cấp indent với biến được khai báo
Trong trường hợp nested block (block lồng block) mà khai báo trùng biến như v_text thì biến của khối nào sẽ hoạt động theo khối đó
Output ví dụ dưới:

    PL/SQL procedure successfully completed.

    Text inside --> Inner but inside
    Text outside --> Inner but Outside

Một khối code bao gồm từ DECLARE + BEGIN + END
*/

   SET SERVEROUTPUT ON

begin
   << outer >> declare
      v_text varchar(20) := 'Outside text';
   begin
      declare
         v_text varchar(20) := 'Inner text';
      begin
         dbms_output.put_line('Inner -> ' || v_text);
         dbms_output.put_line('Outside -> ' || outer.v_text);
      end;
      dbms_output.put_line('Outside real -> ' || v_text);
   end;
end outer;

/*
Output:

Inner -> Inner text
Outside -> Outside text
Outside real -> Outside text
*/