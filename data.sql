INSERT INTO customers VALUES
(1,'Ravi','Hyderabad','2025-01-05'),(2,'Sneha','Bengaluru','2025-01-20'),
(3,'Arjun','Chennai','2025-02-11'),(4,'Priya','Hyderabad','2025-03-02'),
(5,'Kiran','Vijayawada','2025-03-18'),(6,'Divya','Anantapur','2025-04-09'),
(7,'Manoj','Pune','2025-05-01'),(8,'Lakshmi','Tirupati','2025-05-22');
INSERT INTO products VALUES
(1,'Laptop','Electronics',55000),(2,'Headphones','Electronics',2000),
(3,'Office Chair','Furniture',7000),(4,'Study Table','Furniture',5000),
(5,'Backpack','Accessories',1500),(6,'Water Bottle','Accessories',500),
(7,'Monitor','Electronics',12000);
INSERT INTO orders VALUES
(101,1,'2025-01-10','Delivered'),(102,2,'2025-01-25','Delivered'),
(103,3,'2025-02-15','Delivered'),(104,1,'2025-02-20','Cancelled'),
(105,4,'2025-03-05','Delivered'),(106,5,'2025-03-21','Delivered'),
(107,2,'2025-04-02','Delivered'),(108,6,'2025-04-15','Delivered'),
(109,1,'2025-05-08','Delivered'),(110,7,'2025-05-19','Cancelled'),
(111,3,'2025-06-01','Delivered'),(112,4,'2025-06-17','Delivered');
INSERT INTO order_items VALUES
(101,1,1),(101,2,2),(102,3,1),(102,6,3),(103,7,2),(104,1,1),
(105,4,1),(105,3,1),(106,5,2),(107,1,1),(108,2,1),(108,5,1),
(109,7,1),(110,3,2),(111,6,4),(111,2,1),(112,1,1),(112,4,1);
