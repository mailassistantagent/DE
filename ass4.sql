-- Assignment 4: Merge N_RollCall into O_RollCall, skipping existing RollNo.
-- Oracle SQL Developer: Run Script (F5).
CREATE TABLE O_RollCall(RollNo NUMBER PRIMARY KEY, Name VARCHAR2(50));
CREATE TABLE N_RollCall(RollNo NUMBER PRIMARY KEY, Name VARCHAR2(50));
INSERT INTO O_RollCall VALUES(1,'Yash');
INSERT INTO O_RollCall VALUES(2,'Om');
INSERT INTO N_RollCall VALUES(2,'Om');
INSERT INTO N_RollCall VALUES(3,'Rahul');
INSERT INTO N_RollCall VALUES(4,'Amit');
COMMIT;
SET SERVEROUTPUT ON;
-- Method 1: Explicit cursor + implicit SELECT INTO/INSERT cursors.
DECLARE
    CURSOR c1 IS SELECT RollNo, Name FROM N_RollCall ORDER BY RollNo;
    v_roll NUMBER;
    v_name VARCHAR2(50);
    v_count NUMBER;
BEGIN
    OPEN c1;
    LOOP
        FETCH c1 INTO v_roll, v_name;
        EXIT WHEN c1%NOTFOUND;
        SELECT COUNT(*) INTO v_count FROM O_RollCall WHERE RollNo = v_roll;
        IF v_count = 0 THEN
            INSERT INTO O_RollCall VALUES(v_roll,v_name);
            DBMS_OUTPUT.PUT_LINE('Inserted: ' || v_roll);
        ELSE
            DBMS_OUTPUT.PUT_LINE('Skipped: ' || v_roll);
        END IF;
    END LOOP;
    CLOSE c1;
    COMMIT;
END;
/
SELECT * FROM O_RollCall ORDER BY RollNo;
-- Expected: skipped 2; inserted 3 and 4.
-- Method 2 is an alternative. Run alternative.sql separately after setup.
