-- Assignment 4 alternative: Cursor FOR loop and parameterized cursor.
-- Assumes tables/sample records from ass4.sql exist.
-- Reset only the two newly merged sample records for this demonstration.
DELETE FROM O_RollCall WHERE RollNo IN (3,4);
COMMIT;
SET SERVEROUTPUT ON;
DECLARE
    CURSOR c1 IS SELECT RollNo, Name FROM N_RollCall ORDER BY RollNo;
    CURSOR c2(p_roll NUMBER) IS
        SELECT RollNo FROM O_RollCall WHERE RollNo = p_roll;
    v_roll NUMBER;
BEGIN
    FOR rec IN c1 LOOP
        OPEN c2(rec.RollNo);
        FETCH c2 INTO v_roll;
        IF c2%NOTFOUND THEN
            INSERT INTO O_RollCall VALUES(rec.RollNo,rec.Name);
            DBMS_OUTPUT.PUT_LINE('Inserted: ' || rec.RollNo);
        ELSE
            DBMS_OUTPUT.PUT_LINE('Skipped: ' || rec.RollNo);
        END IF;
        CLOSE c2;
    END LOOP;
    COMMIT;
END;
/
SELECT * FROM O_RollCall ORDER BY RollNo;
