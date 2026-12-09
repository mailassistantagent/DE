# Assignment 7: Python + MySQL connectivity and database navigation.
# pip install mysql-connector-python
# Start MySQL and enter your own username/password below when prompted.
import mysql.connector
from getpass import getpass

con = mysql.connector.connect(host='localhost', user=input('MySQL user: '),
                              password=getpass('MySQL password: '))
cur = con.cursor()
# Create database and table.
cur.execute('CREATE DATABASE IF NOT EXISTS CollegeConnectivity')
cur.execute('USE CollegeConnectivity')
cur.execute('CREATE TABLE IF NOT EXISTS Student(id INT PRIMARY KEY, name VARCHAR(50), marks INT)')

while True:
    print('\n1.Insert 2.Display 3.Search 4.Update 5.Delete 6.Exit')
    ch = input('Choice: ')
    try:
        if ch == '1':
            cur.execute('INSERT INTO Student VALUES(%s,%s,%s)',
                        (int(input('ID: ')), input('Name: '), int(input('Marks: '))))
        elif ch == '2':
            cur.execute('SELECT * FROM Student')
            for row in cur.fetchall():
                print(row)
        elif ch == '3':
            cur.execute('SELECT * FROM Student WHERE id=%s', (int(input('ID: ')),))
            print(cur.fetchone() or 'Not found')
        elif ch == '4':
            cur.execute('UPDATE Student SET marks=%s WHERE id=%s',
                        (int(input('New marks: ')), int(input('ID: '))))
        elif ch == '5':
            cur.execute('DELETE FROM Student WHERE id=%s', (int(input('ID: ')),))
        elif ch == '6':
            break
        else:
            print('Invalid choice')
            continue
        con.commit()
        if ch in ('1', '4', '5'):
            print('Rows affected:', cur.rowcount)
    except (ValueError, mysql.connector.Error) as e:
        con.rollback()
        print('Error:', e)

cur.close()
con.close()
# execute runs SQL; %s placeholders bind values safely; fetchall retrieves rows;
# commit saves changes; close releases resources.
