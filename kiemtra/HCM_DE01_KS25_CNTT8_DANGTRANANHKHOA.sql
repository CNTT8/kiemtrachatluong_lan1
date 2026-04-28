CREATE DATABASE Sales_Management;
USE Sales_Management;

CREATE TABLE Product(
product_id INT AUTO_INCREMENT PRIMARY KEY ,
product_name VARCHAR(255) NOT NULL ,
manufacturer VARCHAR(255) NOT NULL,
price DECIMAL(15,2),
inventory INT NOT NULL DEFAULT 0 CHECK (inventory >=0)
);
CREATE TABLE Customer(
customer_id INT AUTO_INCREMENT PRIMARY KEY,
customer_fullname VARCHAR(255) NOT NULL ,
customer_gmail VARCHAR(255) NOT NULL UNIQUE,
customer_phone VARCHAR(255)  UNIQUE,
customer_address VARCHAR(255) NOT NULL UNIQUE
);
CREATE TABLE Orderr(
order_id INT AUTO_INCREMENT PRIMARY KEY,
order_date DATE NOT NULL,
total_amount DECIMAL(15,2),
customer_id INT,
CONSTRAINT FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);
CREATE TABLE Order_Detail(
order_id INT ,
product_id INT ,
PRIMARY KEY (order_id,product_id),
quantity INT,
CONSTRAINT FOREIGN KEY (order_id) REFERENCES Orderr(order_id),
CONSTRAINT FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

ALTER TABLE Orderr
ADD note TEXT;
ALTER TABLE Product
CHANGE manufacturer nhasanxuat VARCHAR(100);
DROP TABLE Order_Detail;
DROP TABLE Orderr;

INSERT INTO `sales_management`.`product` (`product_id`, `product_name`, `nhasanxuat`, `price`, `inventory`) VALUES ('1', 'MACBOOK', 'Apple', '25000000', '10');
INSERT INTO `sales_management`.`product` (`product_id`, `product_name`, `nhasanxuat`, `price`, `inventory`) VALUES ('2', 'iPhone 16', 'Apple', '20000000', '15');
INSERT INTO `sales_management`.`product` (`product_id`, `product_name`, `nhasanxuat`, `price`, `inventory`) VALUES ('3', 'S22 ULTRA', 'Samsung', '18000000', '20');
INSERT INTO `sales_management`.`product` (`product_id`, `product_name`, `nhasanxuat`, `price`, `inventory`) VALUES ('4', 'XPS 13', 'Dell', '23000000', '8');
INSERT INTO `sales_management`.`product` (`product_id`, `product_name`, `nhasanxuat`, `price`, `inventory`) VALUES ('5', 'Asus ROG', 'Asus', '30000000', '5');

INSERT INTO `sales_management`.`customer` (`customer_id`, `customer_fullname`, `customer_gmail`, `customer_phone`, `customer_address`) VALUES ('1', 'Nguyen Van A', 'a@gmail.com', '0901', 'Dak Lak');
INSERT INTO `sales_management`.`customer` (`customer_id`, `customer_fullname`, `customer_gmail`, `customer_phone`, `customer_address`) VALUES ('2', 'Tran Thi B', 'b@gmail.com', NULL, 'Ha Noi');
INSERT INTO `sales_management`.`customer` (`customer_id`, `customer_fullname`, `customer_gmail`, `customer_phone`, `customer_address`) VALUES ('3', 'Le Van C', 'c@gmail.com', '0903', 'TP HCM');
INSERT INTO `sales_management`.`customer` (`customer_id`, `customer_fullname`, `customer_gmail`, `customer_phone`, `customer_address`) VALUES ('4', 'Pham Thi D', 'd@gmail.com', NULL, 'Hue');
INSERT INTO `sales_management`.`customer` (`customer_id`, `customer_fullname`, `customer_gmail`, `customer_phone`, `customer_address`) VALUES ('5', 'Hoang Van E', 'e@gmail.com', '0905', 'Da Nang');

INSERT INTO `sales_management`.`orderr` (`order_id`, `order_date`, `total_amount`, `customer_id`) VALUES ('101', '2025-12-24', '30000000', '5');
INSERT INTO `sales_management`.`orderr` (`order_id`, `order_date`, `total_amount`, `customer_id`) VALUES ('102', '2026-05-05', '20000000', '2');
INSERT INTO `sales_management`.`orderr` (`order_id`, `order_date`, `total_amount`, `customer_id`) VALUES ('103', '2025-03-01', '18000000', '3');
INSERT INTO `sales_management`.`orderr` (`order_id`, `order_date`, `total_amount`, `customer_id`) VALUES ('104', '2025-05-06', '25000000', '1');
INSERT INTO `sales_management`.`orderr` (`order_id`, `order_date`, `total_amount`, `customer_id`) VALUES ('105', '2024-04-16', '23000000', '4');

INSERT INTO `sales_management`.`order_detail` (`order_id`, `product_id`, `quantity`) VALUES ('101', '1', '1');
INSERT INTO `sales_management`.`order_detail` (`order_id`, `product_id`, `quantity`) VALUES ('102', '2', '1');
INSERT INTO `sales_management`.`order_detail` (`order_id`, `product_id`, `quantity`) VALUES ('103', '3', '1');
INSERT INTO `sales_management`.`order_detail` (`order_id`, `product_id`, `quantity`) VALUES ('104', '4', '1');
INSERT INTO `sales_management`.`order_detail` (`order_id`, `product_id`, `quantity`) VALUES ('105', '5', '1');

SET SQL_SAFE_UPDATES = 0;
UPDATE Product
SET price = price * 1.1
WHERE nhasanxuat = 'Apple';
DELETE FROM Customer WHERE customer_phone IS NULL;

SELECT * FROM Product
WHERE price BETWEEN 10000000 AND 20000000;
SELECT product_name FROM Product
WHERE product_id IN (
SELECT product_id
FROM Order_Detail
WHERE order_id = 101
);


