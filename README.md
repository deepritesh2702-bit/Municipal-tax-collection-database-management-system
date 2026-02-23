# 🏛️ MunicipalTaxDB — Municipal Tax Management System

A relational database system built in MySQL for managing municipal tax records, property data, taxpayer information, and payment tracking.

---

## 📁 Project Structure

```
MunicipalTaxDB/
├── 9.1  Database Creation
├── 9.2  Table Creation (Taxpayer, Property, Tax_Type, Payment)
├── 9.3  Data Insertion
├── 9.4  Data Retrieval Queries
├── 9.5  Advanced Queries (GROUP BY, HAVING, Subqueries)
└── 9.6  View Creation
```

---

## 🗄️ Database Schema

### `Taxpayer`
| Column | Type | Constraints |
|---|---|---|
| Taxpayer_ID | INT | PRIMARY KEY |
| Name | VARCHAR(50) | NOT NULL |
| Address | VARCHAR(100) | NOT NULL |
| Contact_No | VARCHAR(15) | UNIQUE |

### `Property`
| Column | Type | Constraints |
|---|---|---|
| Property_ID | INT | PRIMARY KEY |
| Taxpayer_ID | INT | FOREIGN KEY → Taxpayer |
| Property_Type | VARCHAR(30) | NOT NULL |
| Location | VARCHAR(50) | — |

### `Tax_Type`
| Column | Type | Constraints |
|---|---|---|
| Tax_ID | INT | PRIMARY KEY |
| Tax_Name | VARCHAR(30) | NOT NULL |
| Rate | DECIMAL(5,2) | NOT NULL |

### `Payment`
| Column | Type | Constraints |
|---|---|---|
| Payment_ID | INT | PRIMARY KEY |
| Property_ID | INT | FOREIGN KEY → Property |
| Tax_ID | INT | FOREIGN KEY → Tax_Type |
| Amount | DECIMAL(10,2) | NOT NULL |
| Payment_Date | DATE | — |
| Status | VARCHAR(10) | CHECK ('Paid', 'Pending') |

---

## 🔗 Entity Relationships

```
Taxpayer (1) ──── (M) Property (M) ──── (M) Payment (M) ──── (1) Tax_Type
```

- One taxpayer can own multiple properties.
- Each property can have multiple payments.
- Each payment is linked to one tax type.

---

## 🧪 Sample Data

**Taxpayers:** Amit Kulkarni, Sneha Patil, Rahul Mehta, Pooja Sharma, Nikhil Joshi  
**Locations:** Ulhasnagar, Kalyan, Thane, Dombivli, Ambernath  
**Tax Types:** Property Tax (10.50%), Water Tax (5.25%), Professional Tax (2.75%), Sanitation Tax (3.00%), Fire Safety Tax (1.50%)

---

## 🔍 Queries Overview

### Basic Join Query (9.4)
Retrieves taxpayer name, property type, tax name, amount, and payment status by joining all four tables.

### GROUP BY — Total Collection by Tax Type (9.5)
Aggregates total payment amounts grouped by each tax type.

### HAVING — High-Value Tax Types (9.5)
Filters tax types where total collection exceeds ₹4,000.

### Subquery — Taxpayers with Pending Payments (9.5)
Uses nested subqueries to identify taxpayers who have at least one pending payment.

### View — `Tax_Report_View` (9.6)
A reusable view that joins all tables to produce a consolidated tax report:
```sql
SELECT * FROM Tax_Report_View;
```

---

## 🚀 Getting Started

### Prerequisites
- MySQL 5.7+ or MariaDB 10+
- MySQL Workbench or any SQL client

### Setup
```sql
-- 1. Create and select the database
CREATE DATABASE MunicipalTaxDB;
USE MunicipalTaxDB;

-- 2. Run table creation scripts (Section 9.2)
-- 3. Insert sample data (Section 9.3)
-- 4. Run queries as needed (Sections 9.4 – 9.5)
-- 5. Create the view (Section 9.6)
```

---

## 📊 Tax Rates Reference

| Tax Name | Rate |
|---|---|
| Property Tax | 10.50% |
| Water Tax | 5.25% |
| Professional Tax | 2.75% |
| Sanitation Tax | 3.00% |
| Fire Safety Tax | 1.50% |

---

## 📝 Notes

- Payment `Status` is constrained to `'Paid'` or `'Pending'` via a `CHECK` constraint.
- `Contact_No` in the `Taxpayer` table is enforced as `UNIQUE` to avoid duplicate entries.
- The `Tax_Report_View` simplifies reporting without rewriting complex joins each time.

---

## 📄 License

This project is for educational purposes as part of a database management systems assignment.
