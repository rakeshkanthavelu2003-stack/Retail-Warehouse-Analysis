-- Step 1 :- Created and used the Database for Retail_Warehouse_data
Create database retail_warehouse_data;
Use retail_warehouse_data;

-- Step 2 :- Importing the Datas to database

-- Creating table for all files
Create table order_item(
	order_item_id int primary key,
    order_id int,
    product_id int,
    qty int,
    price int,
    foreign key (order_id) 
		references orders(order_id),
    foreign key (product_id) 
		references products(product_id));

Create table orders(
	order_id int primary key,
    customer_id int,
    store_id int,
    order_date date,
    promotion_id int,
    foreign key (customer_id) 
		references customers(customer_id),
    foreign key (store_id) 
		references stores(store_id),
    foreign key (promotion_id) 
		references promotions(promotion_id));
    
Create table payments(
	payment_id int primary key,
    order_id int,
    amount int,
    foreign key (order_id)
		references orders(order_id));

Create table promotions(
	promotion_id int Primary key,
    discount int);
    
Create table shipments(
	shipment_id int primary key,
	order_id int,
	`status` varchar(50),
    foreign key (order_id)
		references orders(order_id));
    
Create table categories(
	category_id int primary key,
    category_name varchar(50));
    
Create table customers(
	customer_id int primary key,
    city varchar(50),
    signup_date date);
    
Create table employees(
	employee_id int primary key,
    store_id int,
    salary int,
    foreign key (store_id) 
		references stores(store_id));
    
Create table products(
	product_id int primary key,
    category_id int,
    supplier_id int,
    price int,
    foreign key (category_id)
		references categories(category_id),
    foreign key (supplier_id) 
		references suppliers(supplier_id));
    
Create table `returns`(
	return_id int primary key,
    order_item_id int,
    refund int,
    foreign key (order_item_id)
		references order_item(order_item_id));
    
Create table stores(
	store_id int primary key,
    city varchar(50));
    
Create table suppliers(
	supplier_id int primary key,
    country varchar(50));
    
-- Enabled local_infile to import data files
SET GLOBAL local_infile = 1;

-- importing datas to table

load data local infile 'C:/Users/rakesh.k/Downloads/Retail_Data_Warehouse-20261227T140010Z-1-001/Retail_Data_Warehouse/categories.csv'
into table categories
fields terminated by ',' enclosed by '"' lines terminated by '\n' ignore 1 rows;

load data local infile 'C:/Users/rakesh.k/Downloads/Retail_Data_Warehouse-20261227T140010Z-1-001/Retail_Data_Warehouse/promotions.csv'
into table promotions
fields terminated by ',' enclosed by '"' lines terminated by '\n' ignore 1 rows;

load data local infile 'C:/Users/rakesh.k/Downloads/Retail_Data_Warehouse-20261227T140010Z-1-001/Retail_Data_Warehouse/stores.csv'
into table stores
fields terminated by ',' enclosed by '"' lines terminated by '\n' ignore 1 rows;

load data local infile 'C:/Users/rakesh.k/Downloads/Retail_Data_Warehouse-20261227T140010Z-1-001/Retail_Data_Warehouse/suppliers.csv'
into table suppliers
fields terminated by ',' enclosed by '"' lines terminated by '\n' ignore 1 rows;
select * from suppliers;

load data local infile 'C:/Users/rakesh.k/Downloads/Retail_Data_Warehouse-20261227T140010Z-1-001/Retail_Data_Warehouse/customers.csv'
into table customers
fields terminated by ',' enclosed by '"' lines terminated by '\n' ignore 1 rows;

load data local infile 'C:/Users/rakesh.k/Downloads/Retail_Data_Warehouse-20261227T140010Z-1-001/Retail_Data_Warehouse/employees.csv'
into table employees
fields terminated by ',' enclosed by '"' lines terminated by '\n' ignore 1 rows;

load data local infile 'C:/Users/rakesh.k/Downloads/Retail_Data_Warehouse-20261227T140010Z-1-001/Retail_Data_Warehouse/products.csv'
into table products
fields terminated by ',' enclosed by '"' lines terminated by '\n' ignore 1 rows;

load data local infile 'C:/Users/rakesh.k/Downloads/Retail_Data_Warehouse-20261227T140010Z-1-001/Retail_Data_Warehouse/orders.csv'
into table orders
fields terminated by ',' enclosed by '"' lines terminated by '\n' ignore 1 rows;

load data local infile 'C:/Users/rakesh.k/Downloads/Retail_Data_Warehouse-20261227T140010Z-1-001/Retail_Data_Warehouse/order_items.csv'
into table order_item
fields terminated by ',' enclosed by '"' lines terminated by '\n' ignore 1 rows;

load data local infile 'C:/Users/rakesh.k/Downloads/Retail_Data_Warehouse-20261227T140010Z-1-001/Retail_Data_Warehouse/payments.csv'
into table payments
fields terminated by ',' enclosed by '"' lines terminated by '\n' ignore 1 rows;

load data local infile 'C:/Users/rakesh.k/Downloads/Retail_Data_Warehouse-20261227T140010Z-1-001/Retail_Data_Warehouse/shipments.csv'
into table shipments
fields terminated by ',' enclosed by '"' lines terminated by '\n' ignore 1 rows;

load data local infile 'C:/Users/rakesh.k/Downloads/Retail_Data_Warehouse-20261227T140010Z-1-001/Retail_Data_Warehouse/returns.csv'
into table `returns`
fields terminated by ',' enclosed by '"' lines terminated by '\n' ignore 1 rows;

