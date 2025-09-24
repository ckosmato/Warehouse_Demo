# 📝 Naming Conventions

This document describes the **standards and conventions** followed when naming schemas, tables, columns, and other SQL objects in the data warehouse.  
Consistent naming makes the project easier to maintain, scale, and understand.  

---

## 🔑 General Principles
- Use **snake_case** (lowercase + underscores).  
- All names are in **English**.  
- Avoid using **SQL reserved words**.  
- Choose **descriptive names** that are meaningful to both technical and business users.  

---

## 📦 Table Naming Conventions

### Bronze Layer
- Tables mirror the **original source system**.  
- Format: `<entity>`  
- Example:  
  - `customers` → Raw data for customers.   

### Silver Layer
- Tables still keep **source system prefixes**, but may include cleaned or standardized versions.  
- Format: `<entity>`  
- Example:  
  - `billing`    

### Gold Layer
- Tables use **business-aligned names** for clarity.  
- Format: `<category>_<entity>`  
- Examples:  
  - `dim_customers` → Customer dimension.  
  - `fact_billing` → Billing fact table.  

#### Common Gold Prefixes
| Prefix   | Meaning             | Example              |
|----------|---------------------|----------------------|
| `dim_`   | Dimension table     | `dim_customers`       |
| `fact_`  | Fact table          | `fact_billing`         |
| `report_`| Reporting table     | `report_customers_summary` |

---

## 📑 Column Naming Conventions

### Surrogate Keys  
- Always end with `_key`.  
- Example: `customer_key`, `date_key`.  

### Business Keys  
- Retain source identifiers, e.g., `customer_id`.  

---

## ⚙️ Stored Procedures

- Use the prefix `load_` followed by the layer.  
- Examples:  
  - `load_bronze` → Handles ingestion from raw sources.  
  - `load_silver` → Runs cleansing & standardization.  
  - `load_gold` → Builds business-ready tables.  
