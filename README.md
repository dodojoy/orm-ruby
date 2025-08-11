# Simple ORM in Ruby with PostgreSQL

This project is a basic ORM (Object-Relational Mapper) built in Ruby to interact with a PostgreSQL database. It's designed to simplify common database operations—such as inserting, reading, updating, and deleting records. This provides a hands-on understanding of how Ruby communicates directly with PostgreSQL.

## Features
- `select_all_from(table_name)`:
returns all records from a table as an array of hashes.
- `select_one_from(table_name, id)`: retrieves a single record by its id.
- `insert_into(table_name, name, email)`: inserts a new record into the table with name and email fields.
- `update_one_from(table_name, id, column, new_data)`: updates a specific column of a record based on its id.
- `delete_one_from(table_name, id)`: deletes a record from the table by its id.

## Technologies
- Ruby
- pg
- PostgreSQL