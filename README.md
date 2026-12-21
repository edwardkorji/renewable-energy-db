# Renewable Energy Management System

CMPE343 Database Management Systems and Programming I, Term Project, Fall 2026-2027
Cyprus International University

A relational database for managing renewable energy plants, their generation units, production and weather logs, staff, maintenance, customers, contracts and invoices.

## Team

| Member | Student number | Role |
| --- | --- | --- |
| Astley | 22408194 | ERD, Supabase and repo setup |
| Jelissa | 22308655 | SQL queries with comments, supabase screenshots and result explanation and report |
| Edward  | 22214087 | relational schema and repository structure |
| Alikhan | 22405883 | SQL queries with comments, Supabase Screenshots and result explanation |
| Sina    | 22111581 | DML Statements |

Each member's contribution is also listed in the final report.

## Database

PostgreSQL, hosted on Supabase (one shared project, all members invited as collaborators).

## Repository structure

```text
erd/        ER diagram (Chen notation) and relational model
ddl/        schema.sql: CREATE TABLE statements with keys, constraints, defaults
dml/        insert_data.sql, update_delete.sql
queries/    queries.sql: 15 or more numbered queries
report/     final report and readable result screenshots
archive/    superseded drafts, kept for reference
```

## How to run

1. Open the Supabase project, then the SQL editor.
2. Run `ddl/schema.sql` (it drops and recreates the tables, so it is safe to re-run).
3. Run the scripts in `dml/` to load the sample data.
4. Run any query from `queries/queries.sql`.

## Working together

See [CONTRIBUTING.md](CONTRIBUTING.md). In short: work on a branch, open a pull request, one teammate reviews, then merge into `main`.
