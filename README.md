# DBMS Lab Record (2026-2027, Semester 3)

**Student:** Tarun  **USN:** 1WN25CS079
**Course:** Database Management Systems (23CS3PCDBM)
**Faculty in-charge:** Antara Roy Choudhury, Assistant Professor, Department of Computer Science and Engineering, B. M. S. College of Engineering

## What is in this repository

| Folder | Contents |
|---|---|
| `insurance_database/` | Weeks 1-2 Insurance database SQL scripts and execution screenshots |
| `bank_database/` | Weeks 3-4 Banking enterprise database SQL scripts and execution screenshots |
| `employee_database/` | Weeks 5-6 Employee database SQL scripts and execution screenshots |
| `supplier_database/` | Weeks 7-8 Supplier database SQL scripts (including views and triggers) and execution screenshots |
| `record/` | The complete lab record as `.docx` and `.pdf` |

## Weeks and files

| Week | Topic | Folder |
|---|---|---|
| 1-2 | Insurance database (design, queries) | `insurance_database/week01-02_insurance.sql` |
| 3-4 | Banking enterprise database | `bank_database/week03-04_bank.sql` |
| 5-6 | Employee database | `employee_database/week05-06_employee.sql` |
| 7-8 | Supplier database (view, triggers) | `supplier_database/week07-08_supplier.sql` |

## How to run

**MySQL** (each combined week script drops and recreates its database, so it can be re-run):

```bash
mysql -u root -p < insurance_database/week01-02_insurance.sql
```

or open any `.sql` file in MySQL Workbench and run it.

## Notes

- The Banking database includes a `Borrower` table (customer, loan) because the specification has no link between customers and loans, which two of the Week 4 queries need.
- Existing lab scripts and screenshots in each folder are preserved alongside the complete week scripts.
