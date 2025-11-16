# Restaurant Order & Inventory Management System (SQL Project)

This project is a real-time SQL-based system designed to simulate how restaurants handle daily orders, track menu items, and manage ingredient inventory. It recreates real operational scenarios such as stock reduction after orders, customer purchase history, and revenue reporting.

## Features

- Customer database with purchase history  
- Menu items with pricing and availability  
- Ingredient-level inventory tracking  
- Automatic inventory deduction using SQL triggers  
- Order and OrderDetails tables to handle multi-item orders  
- Support for generating sales and stock reports

## Database Structure

### Main Tables
- **Customers** – Stores customer profiles  
- **MenuItems** – Restaurant menu items with prices  
- **Inventory** – Ingredient stock levels  
- **ItemIngredients** – Maps menu items to ingredients  
- **Orders** – Stores order metadata  
- **OrderDetails** – Tracks items ordered and their quantities  

### Trigger
- **update_inventory_after_order** – Auto-updates stock after each order

## How to Use
1. Import the SQL schema from `schema.sql`
2. Insert sample menu items, ingredients, and customers
3. Add new orders using `Orders` and `OrderDetails`
4. Run SELECT queries to analyze sales, revenue, and low stock items

## Purpose
This project provides hands-on experience with:
- SQL joins  
- Triggers  
- Constraints & relationships  
- Real-world database design  

Use it as a learning project, resume project, or backend component for a restaurant management app.
