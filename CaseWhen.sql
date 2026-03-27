   SET SERVEROUTPUT ON

-- simple case
declare
   v_job_code varchar2(20) := 'SA';
   v_salary   number;
begin
   v_salary :=
      case v_job_code
         when 'SA'  then
            0.5
         when 'SAP' then
            1.0
         else
            2.0
      end;
   dbms_output.put_line(v_salary);
end;

-- searched case
declare
   v_job_code varchar(20) := 'SAP';
   v_salary   number(
      3,
      2
   );
begin
   v_salary :=
      case
         when v_job_code = 'SA'  then
            0.5
         when v_job_code = 'SAP' then
            1.0
         else
            2.0
      end;
   dbms_output.put_line(v_salary);
end;

-- Case Statement
declare
   v_job_code varchar2(20) := 'Engineer';
   v_salary   number(
      3,
      2
   );
begin
   case v_job_code
      when 'Developer' then
         v_salary := 1.0;
         dbms_output.put_line('Developer salary is: ' || v_salary);
      when 'Engineer' then
         v_salary := 2.0;
         dbms_output.put_line('Engineer salary is: ' || v_salary);
      else
         v_salary := 0.5;
         dbms_output.put_line('Senior Intern salary is: ' || v_salary);
   end case;
end;