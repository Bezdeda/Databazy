\set ON_ERROR_STOP on
BEGIN;
CREATE SCHEMA IF NOT EXISTS bronze;
CREATE TABLE IF NOT EXISTS bronze.categories (categoryid text, categoryname text, description text);
CREATE TABLE IF NOT EXISTS bronze.customers (customerid text, customername text, contactname text, address text, city text, postalcode text, country text);
CREATE TABLE IF NOT EXISTS bronze.employees (employeeid text, lastname text, firstname text, birthdate text, photo text, notes text);
CREATE TABLE IF NOT EXISTS bronze.order_details (orderdetailid text, orderid text, productid text, quantity text);
CREATE TABLE IF NOT EXISTS bronze.orders (orderid text, customerid text, employeeid text, orderdate text, shipperid text);
CREATE TABLE IF NOT EXISTS bronze.products (productid text, productname text, supplierid text, categoryid text, unit text, price text);
CREATE TABLE IF NOT EXISTS bronze.shippers (shipperid text, shippername text, phone text);
CREATE TABLE IF NOT EXISTS bronze.suppliers (supplierid text, suppliername text, contactname text, address text, city text, postalcode text, country text, phone text);
TRUNCATE bronze.categories, bronze.customers, bronze.employees, bronze.order_details, bronze.orders, bronze.products, bronze.shippers, bronze.suppliers;
\copy bronze.categories (categoryid, categoryname, description) FROM 'ingestion/data/categories.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bronze.customers (customerid, customername, contactname, address, city, postalcode, country) FROM 'ingestion/data/customers.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bronze.employees (employeeid, lastname, firstname, birthdate, photo, notes) FROM 'ingestion/data/employees.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bronze.order_details (orderdetailid, orderid, productid, quantity) FROM 'ingestion/data/order_details.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bronze.orders (orderid, customerid, employeeid, orderdate, shipperid) FROM 'ingestion/data/orders.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bronze.products (productid, productname, supplierid, categoryid, unit, price) FROM 'ingestion/data/products.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bronze.shippers (shipperid, shippername, phone) FROM 'ingestion/data/shippers.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy bronze.suppliers (supplierid, suppliername, contactname, address, city, postalcode, country, phone) FROM 'ingestion/data/suppliers.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
COMMIT;
