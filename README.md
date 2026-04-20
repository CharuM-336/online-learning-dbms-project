# Online Learning Content Database

### With Versioning and Role-Based Access Control (RBAC)

---

## Project Overview

This project is a **DBMS Mini Project** that models a real-world **online learning platform database system**. It is designed to manage users, courses, modules, and learning content efficiently while supporting:

* Content organization
* Content versioning
* Role-based access control (RBAC)
* Student enrollment system

The system ensures **data consistency, minimal redundancy, and secure access** using core DBMS concepts.

---

## Objectives

* Design a structured relational database
* Implement content version tracking
* Manage course enrollments
* Enforce role-based access control
* Demonstrate SQL queries (JOIN, GROUP BY, etc.)
* Apply normalization (up to 3NF)

---

## System Features

### User Management

* Supports roles: **Student, Instructor, Admin**
* Each user has controlled access based on role

### Course & Module Structure

* Instructors create courses
* Courses contain multiple modules
* Modules contain learning content

### Content Versioning (Key Feature)

* Each content item can have **multiple versions**
* Tracks updates with:

  * version number
  * timestamp
* Ensures **history of changes is preserved**

### Enrollment System

* Students enroll in courses
* Many-to-many relationship handled using Enrollment table

### Role-Based Access Control (RBAC)

* Permissions stored in Access_Control table
* Defines what each role can do

---

## Database Schema

### Tables:

* **User** (user_id, name, email, role)
* **Course** (course_id, title, instructor_id)
* **Module** (module_id, course_id, title)
* **Content** (content_id, module_id, title)
* **Content_Version** (version_id, content_id, version_number, data, created_at)
* **Enrollment** (enrollment_id, user_id, course_id)
* **Access_Control** (access_id, role, permission)

---

## Entity Relationships

* A **User (Instructor)** teaches Courses
* A **Course** contains Modules
* A **Module** contains Content
* A **Content** has multiple Versions
* A **User (Student)** enrolls in Courses
* Access is controlled via role-permission mapping

---

## ER Diagram

Location:

```
diagram/er_diagram.drawio.png
```

---

## Normalization

The database is normalized up to **Third Normal Form (3NF)**:

* **1NF:** Atomic attributes
* **2NF:** No partial dependency
* **3NF:** No transitive dependency

This ensures:
Reduced redundancy
Improved consistency

---

## Technology Stack

* **Database:** MariaDB
* **Client Tool:** HeidiSQL
* **Language:** SQL
* **Documentation:** MS Word / PDF

---

## Project Structure

```
Online Learning Content Database/
│
├── diagram/
│   └── er_diagram.drawio.png
│
├── outputs/
│   ├── 01_tables_created.png
│   ├── 02_user_data.png
│   ├── 03_course_data.png
│   ├── 04_content_version.png
│   ├── 05_content_version-query.png
│   ├── 06_join_query.png
│   ├── 07_student_courses.png
│   ├── 08_module_query.png
│   ├── 09_enrollment.png
│   └── 10_access_control.png
│
├── report/
│   └── Online_Learning_Content_Database_Report_Charu_Mittal.pdf
│
├── sql/
│   ├── schema.sql
│   ├── insert.sql
│   └── queries.sql
│
└── README.md
```

---

## How to Run the Project

1. Open **HeidiSQL**
2. Create database:

   ```sql
   CREATE DATABASE online_learning_db;
   ```
3. Select the database
4. Run:

   * `schema.sql`
   * `insert.sql`
   * `queries.sql`

---

## Sample Queries

### List courses of a student

```sql
SELECT c.title
FROM Course c
JOIN Enrollment e ON c.course_id = e.course_id
WHERE e.user_id = 1;
```

### Show content versions

```sql
SELECT *
FROM Content_Version
WHERE content_id = 301;
```

### Join Query

```sql
SELECT u.name, c.title
FROM User u
JOIN Enrollment e ON u.user_id = e.user_id
JOIN Course c ON e.course_id = c.course_id;
```

---

## Output Screenshots

All outputs are available in:

```
outputs/
```

Includes:

* Table data
* Query results
* Versioning output
* Enrollment data

---

## Limitations

* No graphical user interface (GUI)
* No authentication system
* Works on sample dataset only

---

## Future Scope

* Web-based interface
* Login & authentication system
* Dashboard for analytics
* Real-time content updates

---

## Author

**Charu Mittal**
Department of Information Technology
Maharaja Agrasen Institute of Technology

---

## Conclusion

This project successfully demonstrates the application of **DBMS concepts** in a real-world system. It highlights how structured databases can efficiently manage learning content, ensure data integrity, and provide controlled access using RBAC.

---
