# Smart Dining Kiosk API

## 1- Overview
A restaurant kiosk backend system designed to manage tables, orders, menu items, and payments. This project is a Flask & PostgreSQL application that simulates a real-world dining experience where customers are assigned tables, place orders, and complete payments.

The system includes:
- A relational PostgreSQL database
- Raw SQL queries (no ORM)
- Flask REST API endpoints
- Sample data for tables, menu items, and payments

---

## 2- Features
- Manage restaurant tables (available / occupied)
- Create and track table-based orders
- Add items to a table’s order
- Process payments for each table
- Basic performance optimization with indexing

---

## 3- ER Diagram
- 1:many → contacts → users  
- 1:many → users → tables  
- many:many → tables ↔ items (via tables_items)  
- 1:1 → tables → payments  

---

## 4- Database Setup
Run inside PostgreSQL / pgAdmin:

```sql
-- Run schema file
-- Run seed file
````

### Running Flask

```bash
source venv/bin/activate
pip install -r requirements.txt
flask run --host=0.0.0.0 --port=3000
```

Your API will be live at:

```
http://localhost:3000
```

---

## 5- API Reference

| Endpoint                 | Method | Description             |
| ------------------------ | ------ | ----------------------- |
| /items                   | GET    | Get all menu items      |
| /tables                  | GET    | Get all tables          |
| /tables                  | POST   | Create a table          |
| /tables/<table_id>/items | POST   | Add item to table order |
| /tables/<table_id>/items | GET    | Get table orders        |
| /payments                | POST   | Process payment         |
| /payments                | GET    | Get payment history     |

---

## 6- Performance Improvements

* Improved data types (BOOLEAN → TEXT for table status)
* Simplified queries for better readability
* Added index for faster filtering:

```sql
CREATE INDEX idx_tables_status ON tables(status);
```

This improves performance when querying available tables.

---

## 7- Visualization

Potential dashboard features:

* Revenue over time
* Top-selling menu items
* Table usage (occupied vs available)
* Average spending per table

---

## 8- Retrospective

### How did the design evolve?

The project started as a simple table and item tracking system. Over time, it evolved into a more realistic restaurant backend by improving schema design, adding relationships, and refining table status handling.

### ORM or Raw SQL?

I chose **raw SQL** to better understand database operations, relationships, and query performance. It gave me more control and helped strengthen my SQL skills.

### Challenges

* Debugging Flask and database integration
* Designing flexible table relationships
* Deciding how to structure orders and payments realistically

### Future Improvements

* Replace `tables_items` with proper `orders` and `order_items` tables
* Add authentication (login/register)
* Build a dashboard with data visualization
* Add reporting endpoints (revenue, top items)
* Improve API validation and error handling

