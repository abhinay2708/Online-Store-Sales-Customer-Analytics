CREATE DATABASE HR;

USE HR;

# Creating 1st customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50),
    signup_date DATE
);

INSERT INTO customers (full_name, email, phone, city, signup_date) VALUES
('Amit Sharma','amit@gmail.com','9876543210','Delhi','2023-01-10'),
('Neha Verma','neha@gmail.com','9876543211','Mumbai','2023-01-12'),
('Rohit Kumar','rohit@gmail.com','9876543212','Bangalore','2023-01-15'),
('Pooja Singh','pooja@gmail.com','9876543213','Pune','2023-01-18'),
('Rahul Das','rahul@gmail.com','9876543214','Kolkata','2023-01-20'),
('Sneha Patel','sneha@gmail.com','9876543215','Ahmedabad','2023-02-01'),
('Arjun Mehta','arjun@gmail.com','9876543216','Delhi','2023-02-05'),
('Kavya Nair','kavya@gmail.com','9876543217','Kochi','2023-02-10'),
('Vikas Yadav','vikas@gmail.com','9876543218','Noida','2023-02-12'),
('Anjali Roy','anjali@gmail.com','9876543219','Kolkata','2023-02-15'),
('Suresh Reddy','suresh@gmail.com','9876543220','Hyderabad','2023-02-18'),
('Meena Iyer','meena@gmail.com','9876543221','Chennai','2023-02-20'),
('Ravi Gupta','ravi@gmail.com','9876543222','Jaipur','2023-03-01'),
('Simran Kaur','simran@gmail.com','9876543223','Amritsar','2023-03-03'),
('Karan Malhotra','karan@gmail.com','9876543224','Delhi','2023-03-05'),
('Nikhil Jain','nikhil@gmail.com','9876543225','Indore','2023-03-10'),
('Priya Mishra','priya@gmail.com','9876543226','Bhopal','2023-03-12'),
('Abhishek Verma','abhishek@gmail.com','9876543227','Lucknow','2023-03-15'),
('Divya Joshi','divya@gmail.com','9876543228','Dehradun','2023-03-18'),
('Mohit Agarwal','mohit@gmail.com','9876543229','Agra','2023-03-20');


# Creating 2nd categories table
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50)
);

INSERT INTO categories (category_name) VALUES
('Electronics'),
('Fashion'),
('Home Appliances'),
('Books'),
('Groceries');


# Creating 3rd products table
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category_id INT,
    price DECIMAL(10,2),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

INSERT INTO products (product_name, category_id, price) VALUES
('Smartphone',1,18000),
('Laptop',1,55000),
('Headphones',1,2500),
('Men T-Shirt',2,799),
('Women Dress',2,1599),
('Microwave Oven',3,12000),
('Refrigerator',3,30000),
('Washing Machine',3,28000),
('Fiction Novel',4,499),
('Data Science Book',4,899),
('Rice 5kg',5,450),
('Cooking Oil 1L',5,180),
('Organic Tea',5,250),
('Bluetooth Speaker',1,3500),
('Jeans',2,1999);


# Creating 4th orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1,'2023-03-01',18500),
(2,'2023-03-02',55000),
(3,'2023-03-03',2500),
(4,'2023-03-04',1600),
(5,'2023-03-05',30500),
(6,'2023-03-06',450),
(7,'2023-03-07',12000),
(8,'2023-03-08',799),
(9,'2023-03-09',3500),
(10,'2023-03-10',899),
(1,'2023-03-11',30000),
(2,'2023-03-12',28000),
(3,'2023-03-13',499),
(4,'2023-03-14',180),
(5,'2023-03-15',250),
(6,'2023-03-16',1999),
(7,'2023-03-17',55000),
(8,'2023-03-18',18000),
(9,'2023-03-19',12000),
(10,'2023-03-20',2500),
(11,'2023-03-21',1600),
(12,'2023-03-22',450),
(13,'2023-03-23',3500),
(14,'2023-03-24',30000),
(15,'2023-03-25',28000),
(16,'2023-03-26',899),
(17,'2023-03-27',1999),
(18,'2023-03-28',180),
(19,'2023-03-29',250),
(20,'2023-03-30',799);


# Creating 5th order_items table
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1,1,1,18000),
(1,3,1,500),
(2,2,1,55000),
(3,3,1,2500),
(4,4,2,800),
(5,7,1,30000),
(6,11,1,450),
(7,6,1,12000),
(8,4,1,799),
(9,14,1,3500),
(10,10,1,899),
(11,7,1,30000),
(12,8,1,28000),
(13,9,1,499),
(14,12,1,180),
(15,13,1,250),
(16,15,1,1999),
(17,2,1,55000),
(18,1,1,18000),
(19,6,1,12000),
(20,3,1,2500),
(21,4,2,800),
(22,11,1,450),
(23,14,1,3500),
(24,7,1,30000),
(25,8,1,28000),
(26,10,1,899),
(27,15,1,1999),
(28,12,1,180),
(29,13,1,250),
(30,4,1,799);


# Creating 6th payments table
CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_method VARCHAR(30),
    payment_date DATE,
    amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO payments (order_id, payment_method, payment_date, amount) VALUES
(1,'Credit Card','2023-03-01',18500),
(2,'UPI','2023-03-02',55000),
(3,'Debit Card','2023-03-03',2500),
(4,'UPI','2023-03-04',1600),
(5,'Credit Card','2023-03-05',30500),
(6,'Cash','2023-03-06',450),
(7,'Debit Card','2023-03-07',12000),
(8,'UPI','2023-03-08',799),
(9,'Credit Card','2023-03-09',3500),
(10,'UPI','2023-03-10',899),
(11,'Credit Card','2023-03-11',30000),
(12,'Debit Card','2023-03-12',28000),
(13,'UPI','2023-03-13',499),
(14,'Cash','2023-03-14',180),
(15,'UPI','2023-03-15',250),
(16,'Debit Card','2023-03-16',1999),
(17,'Credit Card','2023-03-17',55000),
(18,'UPI','2023-03-18',18000),
(19,'Debit Card','2023-03-19',12000),
(20,'UPI','2023-03-20',2500),
(21,'UPI','2023-03-21',1600),
(22,'Cash','2023-03-22',450),
(23,'Credit Card','2023-03-23',3500),
(24,'Debit Card','2023-03-24',30000),
(25,'Credit Card','2023-03-25',28000),
(26,'UPI','2023-03-26',899),
(27,'Debit Card','2023-03-27',1999),
(28,'Cash','2023-03-28',180),
(29,'UPI','2023-03-29',250),
(30,'UPI','2023-03-30',799);

#TABLE RELATIONSHIPS
# --One customer → many orders
# --One order → many order_items
# --One product → many order_items
# --One category → many products
# --One order → one payment





