# Celestial Bodies Database 🌌

A relational database schema for astronomical objects, featuring galaxies, stars, planets, and moons. This project was developed as part of the **freeCodeCamp Relational Database Certification**.

## Database Schema

The database follows a hierarchical structure where each entity is linked through Foreign Keys:

* **Galaxy**: The top-level container.
* **Star**: Belongs to a Galaxy (1:N).
* **Planet**: Orbits a Star (1:N).
* **Moon**: Orbits a Planet (1:N).
* **Discovery Mission**: Tracks the human exploration of these bodies.



## Technologies Used
* **PostgreSQL**: Relational Database Management System.
* **SQL**: Language for schema definition and data manipulation.

## How to use
1. Clone the repository:
   ```bash
   git clone https://github.com/abcd1924/sql-celestial-bodies-db
   ```
2. Import the database to your local PostgreSQL instance:
   ```bash
   psql -U username -d database_name < universe.sql
   ```
## Features
- Unique constraints on names for data integrity.
- Use of multiple data types: INT, NUMERIC, BOOLEAN, VARCHAR, and TEXT.
- At least 5 related tables with 20+ records in the most populated tables.
