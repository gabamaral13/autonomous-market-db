# Autonomous Market Database (MySQL)

## 📌 Overview
This project features a comprehensive relational database schema designed for an autonomous 24h market ecosystem located within residential condominiums. It handles everything from customer registration and complex financial transactions to real-time inventory tracking and supplier management.

## 🚀 Key Features

* **Relational Data Modeling:** A robust schema with interconnected tables ensuring data consistency through primary and foreign keys.
* **Transaction Management:** Full tracking of purchases, payment methods (PIX, Credit, Debit, Cash), and payment installments.
* **Inventory & Supply Chain:** Automated link between products, batches (lotes), suppliers, and specific market locations (mercadinhos).
* **Regional Support:** Categorization of stores and condominiums by regional codes (DDD) for scalable management.

## 🧠 Database Schema
![Diagrama Entidade-Relacionamento](entity-relationship-diagram.png)
The database (`mufattron24h`) includes the following core entities:
* **Customers (cliente):** Personal data and unique identifiers.
* **Retail Points (mercadinho & condominio):** Store location and inventory capacity.
* **Product Catalog (produto & fornecedor):** Detailed product info, expiration dates, and sourcing.
* **Sales (compra, transacao & pagamento):** Multi-layered transaction logic for financial auditing.

## 🛠️ Technologies
* **Language:** SQL (MySQL Dialect)
* **Tools:** MySQL Workbench / Command Line
* **Concepts:** DDL, DML, Referential Integrity, Normalization.

## ⚙️ How to Run

1. Clone this repository:
```bash
git clone [https://github.com/gabamaral13/autonomous-market-db.git](https://github.com/gabamaral13/autonomous-market-db.git)
```

2. Import the database schema to your MySQL server:
```bash
mysql -u your_username -p < mufattron24h_dump.sql
```
