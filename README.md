# DBMS Lab Record (2026-2027, Semester 3)

**Student:** G Tarun  **USN:** 1WN25CS079
**Course:** Database Management Systems (23CS3PCDBM)
**Faculty in-charge:** Antara Roy Choudhury, Assistant Professor, Department of Computer Science and Engineering, B. M. S. College of Engineering

## What is in this repository

| Folder | Contents |
|---|---|
| `insurance_database/` | Weeks 1-2 Insurance database SQL scripts and execution screenshots |
| `bank_database/` | Weeks 3-4 Banking enterprise database SQL scripts and execution screenshots |
| `employee_database/` | Weeks 5-6 Employee database SQL scripts and execution screenshots |
| `supplier_database/` | Weeks 7-8 Supplier database SQL scripts (view, triggers) and execution screenshots |
| `mongodb/` | MongoDB scripts for Labs 9-12 (Restaurant, Customers, Student, Employee) and the CSV files they export |
| `record/` | Lab screenshots and query outputs record (`DBMS_Lab_Record_1WN25CS079.pdf`) |

## Weeks and files

| Week | Date | Topic | File |
|---|---|---|---|
| 1-2 | 01/10/2026 & 08/10/2026 | Insurance database (design, queries) | `insurance_database/week01-02_insurance.sql` |
| 3-4 | 15/10/2026 | Banking enterprise database | `bank_database/week03-04_bank.sql` |
| 5-6 | 29/10/2026 & 05/11/2026 | Employee database | `employee_database/week05-06_employee.sql` |
| 7-8 | 12/11/2026 & 26/11/2026 | Supplier database (view, triggers) | `supplier_database/week07-08_supplier.sql` |
| 9 | — | NoSQL Restaurant database | `mongodb/lab09_restaurant.js` |
| 10 | — | NoSQL Customer database | `mongodb/lab10_customers.js`, `mongodb/lab10_customers_export_import.sh` |
| 11 | — | NoSQL Student database | `mongodb/lab11_student.js`, `mongodb/lab11_student_export_import.sh` |
| 12 | — | NoSQL Employee database | `mongodb/lab12_employee.js`, `mongodb/lab12_employee_export_import.sh` |

## How to run

**MySQL** (each combined script drops and recreates its database, so it can be re-run):

```bash
mysql -u root -p < insurance_database/week01-02_insurance.sql
```

or open any `.sql` file in MySQL Workbench and run it.

**MongoDB** (needs `mongosh`; the export/import scripts also need the MongoDB Database Tools):

```bash
mongosh < mongodb/lab12_employee.js
bash mongodb/lab12_employee_export_import.sh
```

The `.js` file creates the database, inserts the documents and runs the queries. The `.sh` file then exports the collection to CSV (`mongodb/data/`), drops it and imports the CSV back.

## Notes

- All combined SQL scripts (`week01-02_insurance.sql`, `week03-04_bank.sql`, `week05-06_employee.sql`, `week07-08_supplier.sql`) use the exact database schemas (`insurancetg`, `banktg`, `employeetg`, `suppliertg`) and data matching the execution screenshots in each folder.
