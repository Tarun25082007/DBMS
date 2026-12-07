create database suppliertg;
use suppliertg;
CREATE TABLE SUPPLIER (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);
CREATE TABLE PART (
    part_id INT PRIMARY KEY,
    part_name VARCHAR(100) NOT NULL,
    color VARCHAR(30)
);
CREATE TABLE CATALOG (
    supplier_id INT,
    part_id INT,
    cost DECIMAL(10, 2) NOT NULL CHECK (cost >= 0),
    PRIMARY KEY (supplier_id, part_id),
    FOREIGN KEY (supplier_id) REFERENCES SUPPLIER(supplier_id) ON DELETE RESTRICT,
    FOREIGN KEY (part_id) REFERENCES PART(part_id) ON DELETE RESTRICT
);