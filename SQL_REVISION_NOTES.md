# SQL REVISION NOTES

## My SQL Practice – 10 Questions

**Score: 9/10 (90%)**

**Main topic to improve:** INNER JOIN

---

## 1. CREATE DATABASE

Used to create a new database.

```sql
CREATE DATABASE college;
```

**Remember:**
- `CREATE` means create something.
- `DATABASE` specifies the object.
- `college` is the database name.

To select the database:

```sql
USE college;
```

## 2. CREATE TABLE

Used to create a table inside a database.

```sql
CREATE TABLE student (
    id INT,
    name VARCHAR(50)
);
```

**Remember:**
- `INT` stores integer values.
- `VARCHAR(50)` stores text up to 50 characters.
- Every column needs a data type.

## 3. PRIMARY KEY

A PRIMARY KEY uniquely identifies every row in a table.

```sql
CREATE TABLE student (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);
```

**Rules:**
- Cannot contain duplicate values.
- Cannot contain NULL values.
- A table can have only one PRIMARY KEY constraint, but it can contain multiple columns.

## 4. FOREIGN KEY

A FOREIGN KEY connects two tables.

Example:

**Department table**

| id | dept_name |
|---|---|
| 1 | CSE |
| 2 | ECE |

Create the department table first:

```sql
CREATE TABLE dept (
    id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);
```

Create the teacher table:

```sql
CREATE TABLE teacher (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES dept(id)
);
```

**Remember:**
- `dept` is the parent table.
- `teacher` is the child table.
- `teacher.dept_id` references `dept.id`.

## 5. COMPLETE CREATE TABLE SYNTAX

Example:

```sql
CREATE TABLE teacher (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES dept(id)
);
```

**Important rules:**
1. Every column needs a data type.
2. Use commas between definitions.
3. Close the table with `);`.
4. Create the referenced parent table before the child table.

### Common MySQL Error 1064

A missing closing parenthesis can cause a syntax error.

Incorrect:

```sql
CREATE TABLE teacher (
    id INT,
    name VARCHAR(50)
```

Correct:

```sql
CREATE TABLE teacher (
    id INT,
    name VARCHAR(50)
);
```

## 6. INSERT INTO

Used to insert data into a table.

```sql
INSERT INTO student
VALUES (1, 'Ravi');
```

Another recommended method:

```sql
INSERT INTO student (id, name)
VALUES (1, 'Ravi');
```

**Remember:**
- `INSERT INTO` adds a new row.
- `VALUES` supplies the data.
- Put text inside single quotes.

## 7. SELECT

Used to retrieve data from a table.

Display all columns:

```sql
SELECT * FROM student;
```

Display only the name column:

```sql
SELECT name FROM student;
```

**Remember:** `*` means all columns.

## 8. WHERE

Used to filter records based on a condition.

```sql
SELECT *
FROM student
WHERE id = 2;
```

Other examples:

```sql
SELECT *
FROM student
WHERE name = 'Ravi';
```

```sql
SELECT *
FROM student
WHERE id > 1;
```

**Remember:** WHERE selects only the rows that match the condition.

## 9. INNER JOIN

Used to retrieve matching records from two tables.

Example:

**Department table**

| id | dept_name |
|---|---|
| 1 | CSE |
| 2 | ECE |

**Teacher table**

| id | name | dept_id |
|---|---|---|
| 101 | Ravi | 1 |
| 102 | Priya | 2 |

SQL:

```sql
SELECT teacher.name, dept.dept_name
FROM teacher
INNER JOIN dept
ON teacher.dept_id = dept.id;
```

Result:

| name | dept_name |
|---|---|
| Ravi | CSE |
| Priya | ECE |

**Important:**

```sql
ON teacher.dept_id = dept.id
```

This condition connects the two tables.

You can also write `JOIN` instead of `INNER JOIN` in MySQL.

**My mistake in Question 9:** I selected an incomplete JOIN without the matching condition.

Correct pattern:

```sql
SELECT columns
FROM table1
INNER JOIN table2
ON table1.common_column = table2.common_column;
```

## 10. LEFT JOIN

Used to display all records from the left table, including records without a match in the right table.

```sql
SELECT *
FROM dept
LEFT JOIN teacher
ON dept.id = teacher.dept_id;
```

Result:

| dept_name | teacher name |
|---|---|
| CSE | Ravi |
| ECE | Priya |
| MECH | NULL |

**Remember:**
- All rows from the left table are displayed.
- Matching rows from the right table are displayed.
- If there is no match, right-table columns contain NULL.

---

# IMPORTANT DIFFERENCE: INNER JOIN vs LEFT JOIN

| INNER JOIN | LEFT JOIN |
|---|---|
| Only matching records | All left-table records |
| Unmatched rows excluded | Unmatched left rows included |
| Uses matching condition | Uses matching condition |

**Easy memory trick:**

- INNER JOIN = Only matches.
- LEFT JOIN = Everything from the left table.

---

# SQL QUICK REVISION CHEAT SHEET

| Command | Purpose |
|---|---|
| CREATE DATABASE | Create database |
| USE | Select database |
| CREATE TABLE | Create table |
| PRIMARY KEY | Uniquely identify rows |
| FOREIGN KEY | Connect tables |
| INSERT INTO | Insert records |
| SELECT | Retrieve records |
| WHERE | Filter records |
| INNER JOIN | Retrieve matching records |
| LEFT JOIN | Keep all left-table records |

---

# MY PRACTICE RESULT

| Question | Topic | Result |
|---|---|---|
| 1 | CREATE DATABASE | Correct |
| 2 | CREATE TABLE | Correct |
| 3 | PRIMARY KEY | Correct |
| 4 | FOREIGN KEY | Correct |
| 5 | Closing parenthesis | Correct |
| 6 | INSERT INTO | Correct |
| 7 | SELECT | Correct |
| 8 | WHERE | Correct |
| 9 | INNER JOIN | Incorrect |
| 10 | LEFT JOIN | Correct |

**Final score: 9/10 = 90%**

## WHAT I SHOULD PRACTISE NEXT

1. INNER JOIN – highest priority.
2. LEFT JOIN – revise the difference.
3. FOREIGN KEY – practise creating relationships.
4. CREATE TABLE – practise complete syntax.

**My next goal:** Answer 5 INNER JOIN questions correctly without help.

---

*End of SQL Revision Notes*
