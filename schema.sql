-- Database: Restaurant Order & Inventory Management System

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    email VARCHAR(100)
);

CREATE TABLE MenuItems (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    item_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    is_available BOOLEAN DEFAULT TRUE
);

CREATE TABLE Inventory (
    ingredient_id INT PRIMARY KEY AUTO_INCREMENT,
    ingredient_name VARCHAR(100) NOT NULL,
    quantity_in_stock DECIMAL(10,2) NOT NULL,
    unit VARCHAR(20) NOT NULL
);

CREATE TABLE ItemIngredients (
    id INT PRIMARY KEY AUTO_INCREMENT,
    item_id INT,
    ingredient_id INT,
    quantity_required DECIMAL(10,2),
    FOREIGN KEY (item_id) REFERENCES MenuItems(item_id),
    FOREIGN KEY (ingredient_id) REFERENCES Inventory(ingredient_id)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE OrderDetails (
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    item_id INT,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (item_id) REFERENCES MenuItems(item_id)
);

-- Trigger to auto-update inventory when an order is placed
CREATE TRIGGER update_inventory_after_order
AFTER INSERT ON OrderDetails
FOR EACH ROW
BEGIN
    UPDATE Inventory i
    JOIN ItemIngredients ii ON i.ingredient_id = ii.ingredient_id
    SET i.quantity_in_stock = i.quantity_in_stock - (ii.quantity_required * NEW.quantity)
    WHERE ii.item_id = NEW.item_id;
END;
