require 'pg'

PG.connect(host: "localhost", user: "postgres", password: "root", dbname: "postgres").exec("CREATE DATABASE orm")

PG.connect(
    host: "localhost",
    user: "postgres",
    password: "root",
    dbname: "orm"
).exec("CREATE TABLE products (id SERIAL PRIMARY KEY, name VARCHAR(255), description VARCHAR(255));")

PG.connect(
    host: "localhost",
    user: "postgres",
    password: "root",
    dbname: "orm"
).exec("CREATE TABLE users (id SERIAL PRIMARY KEY, name VARCHAR(255), email VARCHAR(255));")

orm = ORM.new(host: "localhost", user: "postgres", password: "root", dbname: "orm")
conn = PG.connect(host: "localhost", user: "postgres", password: "root", dbname: "orm")

conn.exec("INSERT INTO products (name, description) VALUES ('iPhone 16', 'Legal');")
puts orm.select_all_from("products").inspect
puts orm.insert_into("users", "Joyce", "joyce@gmail.com").inspect
puts orm.insert_into("users", "Joyce2", "joyce2@gmail.com").inspect
puts orm.update_one_from("users", 1, "name", "Dodo")
puts orm.delete_one_from("users", 1)
