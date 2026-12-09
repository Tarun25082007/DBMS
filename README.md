# DBMS Record (2026-2027, Semester 3)

**Student:** G Tarun  **USN:** 1WN25CS079
**Course:** Database Management Systems (23CS3PCDBM)
**Faculty in-charge:** Antara Roy Choudhury, Assistant Professor, Department of Computer Science and Engineering, B. M. S. College of Engineering

## What is in this repository

| Folder | Contents |
|---|---|
| `insurance_database/` | Insurance database SQL scripts and execution screenshots (01/10/2026 & 08/10/2026) |
| `bank_database/` | Banking enterprise database SQL scripts and execution screenshots (15/10/2026) |
| `employee_database/` | Employee database SQL scripts and execution screenshots (29/10/2026 & 05/11/2026) |
| `supplier_database/` | Supplier database SQL scripts (view, triggers) and execution screenshots (12/11/2026 & 26/11/2026) |
| `mongodb/` | MongoDB scripts (Restaurant, Customers, Student, Employee) and the CSV files they export (03/12/2026) |
| `record/` | Complete screenshots and query outputs record (`DBMS_Lab_Record_1WN25CS079.pdf`) |

## Index and files

| Date | Topic | File |
|---|---|---|
| 01/10/2026 & 08/10/2026 | Insurance database (design, queries) | `insurance_database/week01-02_insurance.sql` |
| 15/10/2026 | Banking enterprise database | `bank_database/week03-04_bank.sql` |
| 29/10/2026 & 05/11/2026 | Employee database | `employee_database/week05-06_employee.sql` |
| 12/11/2026 & 26/11/2026 | Supplier database (view, triggers) | `supplier_database/week07-08_supplier.sql` |
| 03/12/2026 | NoSQL Restaurant database | `mongodb/lab09_restaurant.js` |
| 03/12/2026 | NoSQL Customer database | `mongodb/lab10_customers.js`, `mongodb/lab10_customers_export_import.sh` |
| 03/12/2026 | NoSQL Student database | `mongodb/lab11_student.js`, `mongodb/lab11_student_export_import.sh` |
| 03/12/2026 | NoSQL Employee database | `mongodb/lab12_employee.js`, `mongodb/lab12_employee_export_import.sh` |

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
