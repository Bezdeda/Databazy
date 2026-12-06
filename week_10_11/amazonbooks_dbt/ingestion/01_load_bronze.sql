\set ON_ERROR_STOP on
BEGIN;
CREATE SCHEMA IF NOT EXISTS bronze;
CREATE TABLE IF NOT EXISTS bronze.books (isbn text, title text, author text, release_year text, publisher text);
CREATE TABLE IF NOT EXISTS bronze.users (user_id text, first_name text, last_name text, age text, gender text, occupation_id text, education_id text);
CREATE TABLE IF NOT EXISTS bronze.occupations (occupation_id text, name text);
CREATE TABLE IF NOT EXISTS bronze.education_levels (education_id text, name text);
CREATE TABLE IF NOT EXISTS bronze.ratings (rating_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY, isbn text, user_id text, rating text, rated_at text);
TRUNCATE bronze.books, bronze.users, bronze.occupations, bronze.education_levels, bronze.ratings RESTART IDENTITY;
\copy bronze.books (isbn, title, author, release_year, publisher) FROM 'ingestion/data/books.csv' WITH (FORMAT csv, HEADER true, ENCODING 'WIN1252')
\copy bronze.users (user_id, first_name, last_name, age, gender, occupation_id, education_id) FROM 'ingestion/data/users.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bronze.occupations (occupation_id, name) FROM 'ingestion/data/occupations.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bronze.education_levels (education_id, name) FROM 'ingestion/data/education_levels.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bronze.ratings (isbn, user_id, rating, rated_at) FROM 'ingestion/data/ratings.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
COMMIT;
