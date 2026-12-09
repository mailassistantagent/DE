-- Assignment 3: Unnamed PL/SQL block, control structures and exceptions.
-- Oracle SQL Developer: Run Script (F5); enter RollNo 1, NameOfBook DBMS.
-- Accept roll number and book name, calculate days and fine, mark returned,
-- store fine if positive, and handle exceptions.
CREATE TABLE Borrower(
    Roll_no NUMBER, Name VARCHAR2(50), DateofIssue DATE,
    NameofBook VARCHAR2(50), Status CHAR(1) CHECK(Status IN ('I','R')),
    PRIMARY KEY(Roll_no, NameofBook)
);
-- FineDate is used instead of the reserved word DATE.
CREATE TABLE Fine(Roll_no NUMBER, FineDate DATE, Amt NUMBER);
INSERT INTO Borrower VALUES(1,'Yash',SYSDATE-35,'DBMS','I');
INSERT INTO Borrower VALUES(2,'Om',SYSDATE-20,'CN','I');
INSERT INTO Borrower VALUES(3,'Rahul',SYSDATE-10,'OS','I');
COMMIT;
SET SERVEROUTPUT ON;
DECLARE
    v_roll NUMBER := &RollNo;
    v_book VARCHAR2(50) := '&NameOfBook';
    v_issue DATE;
    v_status CHAR(1);
    v_days NUMBER;
    v_fine NUMBER := 0;
    already_returned EXCEPTION;
BEGIN
    SELECT DateofIssue, Status INTO v_issue, v_status
    FROM Borrower WHERE Roll_no = v_roll AND NameofBook = v_book;
    IF v_status = 'R' THEN
        RAISE already_returned;
    END IF;
    v_days := TRUNC(SYSDATE) - TRUNC(v_issue);
    IF v_days > 30 THEN
        v_fine := 30*5 + (v_days-30)*50;
    ELSIF v_days >= 15 THEN
        v_fine := v_days*5;
    ELSE
        v_fine := 0;
    END IF;
    IF v_fine > 0 THEN
        INSERT INTO Fine(Roll_no,FineDate,Amt) VALUES(v_roll,SYSDATE,v_fine);
    END IF;
    UPDATE Borrower SET Status = 'R'
    WHERE Roll_no = v_roll AND NameofBook = v_book;
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Days: ' || v_days);
    DBMS_OUTPUT.PUT_LINE('Fine: ' || v_fine);
EXCEPTION
    WHEN already_returned THEN
        DBMS_OUTPUT.PUT_LINE('Book already returned');
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Borrower not found');
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;
/
SELECT * FROM Borrower;
SELECT * FROM Fine;
-- Expected for same-day tests: 35 days = 400, 20 days = 100, 10 days = 0.
-- Fine interpretation: first 30 days at Rs 5 if overdue; excess at Rs 50.
