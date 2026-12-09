# DBMS Practical Exam — Assignments 1–10

Short, exam-friendly implementations with questions in comments. Use fresh practice schemas/collections; do not execute on real data. Run sections one at a time so you can verify outputs and avoid destructive steps until the end.

| Assignment | Environment | Main file |
|---|---|---|
| 1 | MySQL 8.x | ass1.sql |
| 2 | MySQL 8.x | ass2.sql |
| 3 | Oracle SQL Developer | ass3.sql |
| 4 | Oracle SQL Developer | ass4.sql (ass4_alternative.sql for second method) |
| 5 | Oracle SQL Developer | ass5.sql |
| 6 | MongoDB mongosh | ass6.js |
| 7 | Python + MySQL | ass7.py |
| 8 | Python/Pandas | ass8.py |
| 9 | Python/Pandas | ass9.py |
| 10 | Python/Pandas | ass10.py |

## Running the practicals
- MySQL: open each .sql file in MySQL Workbench. Execute sections in order; use the separate database specified in each file. Assignment 1's last step also removes dependent bills before truncating SERVICE, then restores its foreign key.
- Oracle: open the script and use F5 (Run Script). `SET SERVEROUTPUT ON` enables printing. Assignment 3 expects substitution inputs without extra quotes. For example, 1 and DBMS. If you already have tables named Borrower or Fine, use a clean practice schema or check the column names first.
- MongoDB: start local MongoDB and run `mongosh "mongodb://localhost:27017" ass6.js` in the DBMS_Practicals folder. Use a fresh collection.
- Python: install `pip install pandas mysql-connector-python`. Open a terminal inside the DBMS_Practicals folder and run `python ass7.py`, `python ass8.py`, `python ass9.py` or `python ass10.py` as appropriate. Assignment 7 additionally requires a running MySQL server and valid credentials with database creation permissions. Assignments 8–10 do not need internet; CSVs are included where needed.

## Exam reminders
- MySQL: INT, VARCHAR, CURDATE(), LIMIT, DROP INDEX idx ON table.
- Oracle: NUMBER, VARCHAR2, SYSDATE, :=, ELSIF, END; followed by /.
- Cursor: DECLARE, OPEN, FETCH, EXIT WHEN c%NOTFOUND, CLOSE.
- Trigger: CREATE OR REPLACE TRIGGER, timing/event, ON, FOR EACH ROW, :OLD / :NEW.
- MongoDB: insertMany, find, updateOne + $set, deleteOne, aggregate + $group.
- Pandas: read_csv, isnull, fillna, describe, groupby, agg, quantile, cut.

## Decisions and validation
- Assignment 3 uses the supplied Rs 50 rate after day 30 (first 30 days at Rs 5 when overdue), not the earlier Rs 15 draft. FineDate avoids the reserved DATE identifier.
- Assignment 4 uses roll number as the unique student identifier. Both alternatives are included.
- Assignment 5 includes all four row/statement and before/after combinations.
- Assignment 7 uses Python + MySQL, one of the allowed choices.
- Assignments 8 and 10 use the open Fisher Iris dataset, exported from scikit-learn's bundled corrected Iris data. Assignment 8 deliberately simulates missing values on an in-memory copy; the original CSV is unchanged. Assignment 9 uses a synthetic academic dataset with deliberate inconsistencies. Assignment 10 treats the repeated versicolor in the prompt as virginica, the actual third species.
- Sources: https://archive.ics.uci.edu/dataset/53/iris and https://scikit-learn.org/stable/datasets/toy_dataset.html#iris-dataset (Fisher, R., 1936; scikit-learn corrected dataset).
- Python assignments 8–10 were executed and their captured outputs are included. Python assignment 7 was syntax-checked only. SQL and MongoDB scripts were reviewed, not run against live servers. SQL comments show illustrative expected results where useful.
- All sample records are illustrative. Existing tables/collections may conflict on repeated execution. No credentials are stored in the package.

- Assignment 2 also includes `ass2_extra_practice.sql` with 36 additional commented MySQL questions.

All files are in one folder. Assignments 8 and 10 share the identical iris.csv dataset.
