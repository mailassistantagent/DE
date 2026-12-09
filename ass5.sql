-- Assignment 5: Track old values of updated/deleted Library records in audit.
-- Demonstrate BEFORE/AFTER and row/statement-level triggers (Oracle).
CREATE TABLE Library(BookID NUMBER PRIMARY KEY, NameOfBook VARCHAR2(50), Price NUMBER);
CREATE TABLE Library_Audit(
    BookID NUMBER, NameOfBook VARCHAR2(50), Price NUMBER,
    Action VARCHAR2(10), ActionDate DATE
);
INSERT INTO Library VALUES(1,'DBMS',500);
INSERT INTO Library VALUES(2,'CN',400);
INSERT INTO Library VALUES(3,'OS',600);
COMMIT;
SET SERVEROUTPUT ON;
-- Main solution: AFTER row-level trigger, once per affected row.
CREATE OR REPLACE TRIGGER Library_Trigger
AFTER UPDATE OR DELETE ON Library
FOR EACH ROW
BEGIN
    IF UPDATING THEN
        INSERT INTO Library_Audit VALUES(:OLD.BookID,:OLD.NameOfBook,:OLD.Price,'UPDATE',SYSDATE);
    ELSIF DELETING THEN
        INSERT INTO Library_Audit VALUES(:OLD.BookID,:OLD.NameOfBook,:OLD.Price,'DELETE',SYSDATE);
    END IF;
END;
/
-- Test audit trigger.
UPDATE Library SET Price = 700 WHERE BookID = 1;
DELETE FROM Library WHERE BookID = 2;
COMMIT;
SELECT * FROM Library;
SELECT * FROM Library_Audit;
-- Expected: audit rows (1,DBMS,500,UPDATE) and (2,CN,400,DELETE).

-- BEFORE row-level trigger: validate new price.
CREATE OR REPLACE TRIGGER Check_Price
BEFORE INSERT OR UPDATE ON Library
FOR EACH ROW
BEGIN
    IF :NEW.Price < 0 THEN
        RAISE_APPLICATION_ERROR(-20001,'Price cannot be negative');
    END IF;
END;
/
-- AFTER statement-level: runs once for entire UPDATE.
CREATE OR REPLACE TRIGGER Library_Statement
AFTER UPDATE ON Library
BEGIN
    DBMS_OUTPUT.PUT_LINE('Library updated');
END;
/
-- BEFORE statement-level: runs once for entire DELETE.
CREATE OR REPLACE TRIGGER Library_Before
BEFORE DELETE ON Library
BEGIN
    DBMS_OUTPUT.PUT_LINE('Delete started');
END;
/
-- Test additional triggers (ROLLBACK also undoes their audit inserts).
UPDATE Library SET Price = Price + 10;
DELETE FROM Library WHERE BookID = 3;
ROLLBACK;
-- Negative-price test (intentional error; run separately):
-- UPDATE Library SET Price = -10 WHERE BookID = 1;
