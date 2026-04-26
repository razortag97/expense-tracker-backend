# Expense Tracker — Backend (Spring Boot)

This project is a Spring Boot backend scaffold for the Expense Tracker PRD. It contains:

- A minimal domain model (`User`, `Category`, `Expense`)
- REST endpoints for CRUD operations on `Expense`
- A PostgreSQL-friendly SQL script with `CREATE TABLE` and ~200 sample expense rows
- Unit and integration test skeletons

How to run (locally for quick development):

```bash
mvn -U -DskipTests=false spring-boot:run
```

Notes:
- The included SQL in `src/main/resources/db/init_postgres.sql` is written for PostgreSQL and uses `generate_series` to create sample rows.
- Application runs against an in-memory H2 DB by default for tests and local runs (see `application.yml`).
- To run against MySQL, use the `mysql` profile and the provided `src/main/resources/db/init_mysql.sql` script.

MySQL quickstart:


1. Create the database:

```sql
CREATE DATABASE expensesdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

2. Import the schema & sample data:

```bash
mysql -u root -p expensesdb < src/main/resources/db/init_mysql.sql
```

3. Run with the `mysql` profile:

```bash
mvn -Dspring-boot.run.profiles=mysql spring-boot:run
```

