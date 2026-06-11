# High School Database Management System

This project is a practical implementation of advanced database design and modeling, focusing on structuring an academic system using MySQL Workbench.

## Database Schema and Architecture (ERD)
The relationships between the entities have been designed based on institutional business logic as follows:
* **Teachers to Students (1:n):** A non-identifying relationship that maps academic supervision without compromising the independence of student records.
* **Teachers to School Subjects (1:n):** A flexible non-identifying relationship allowing the creation of academic courses before teaching assignments are legally required.
* **Students to School Subjects (n:m):** Represented via an identifying junction table to guarantee data integrity for registration and grades management.

## Technical Features
* Enforced data integrity constraints using Primary Keys and Foreign Keys.
* Defined precise data types including GPA configurations using DECIMAL(5,2).
* Modeled associative tables to handle complex many-to-many relationships efficiently.
