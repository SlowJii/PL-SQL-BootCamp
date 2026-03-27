SET SERVEROUTPUT ON;
VARIABLE var_text VARCHAR2(30);
-- VARIABLE var_num NUMBER(10,5);

DECLARE
    v_text VARCHAR2(30);
BEGIN
    :var_text := 'Global Variable here !';
    v_text := :var_text;
    DBMS_OUTPUT.PUT_LINE(v_text);
    DBMS_OUTPUT.PUT_LINE(:var_text);
END;
/
print var_text;