# Teacher–Department Database

A small MySQL practice project demonstrating a one-to-many relationship between departments and teachers.

## Schema

- `dept`: department records (`id` primary key, `dept_name`)
- `teacher`: teacher records (`id` primary key, `name`, `dept_id` foreign key referencing `dept.id`)

## ERD

See [ERD.md](ERD.md) for the Mermaid entity-relationship diagram.

## Run

Execute `schema.sql` in MySQL Workbench or a MySQL client to create the database and tables.
