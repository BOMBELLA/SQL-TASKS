CREATE DATABASE e_commerce_db;

CREATE TABLE all_users (
	user_id SERIAL PRIMARY KEY,
	user_name VARCHAR(100),
	full_name VARCHAR(50) ,
	email VARCHAR(100)
); 


CREATE TABLE products (
	product_id SERIAL PRIMARY KEY,
	product_name VARCHAR(50),
    product_description VARCHAR (60),
    product_quanity VARCHAR(500),
    product_price VARCHAR(100),
    expiry_date DATE
);

	
CREATE TABLE orders (
	order_id SERIAL PRIMARY KEY,
	order_date_and_time VARCHAR(30),
	order__quantity VARCHAR(500),
	order_price VARCHAR(200),
	total_amount VARCHAR(200),
	order_date DATE
);
   	
