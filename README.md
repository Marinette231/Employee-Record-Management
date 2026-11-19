# Employee Record Management System

A simple web-based Employee Record Management System built using HTML, JSP, JDBC, and MySQL. The application allows users to update existing employee records through an HTML form.

## 🚀 Features

- Enter employee details through an HTML form.
- Search for an employee using their Employee Number.
- Update employee name, age, designation, and salary.
- Check whether an employee record exists.
- Display success and error messages.
- Use PreparedStatement for database operations.

## 🛠️ Technologies Used

- **Frontend:** HTML
- **Backend:** Java, JSP
- **Database:** MySQL
- **Database Connectivity:** JDBC
- **Server:** Apache Tomcat

## 📁 Project Structure

```text
Employee-Record-Management/
│
├── index.html
├── UpdateEmp.jsp
├── database.sql
└── WEB-INF/
    └── lib/
        └── mysql-connector-j.jar
```

## 🗄️ Database Setup

1. Open MySQL.
2. Execute the SQL commands provided in `database.sql`.
3. The script creates the `empdb` database and `emp` table.
4. Sample employee records are inserted for testing.

## ⚙️ Setup and Execution

1. Install Java JDK and Apache Tomcat.
2. Install MySQL Server.
3. Add MySQL Connector/J to the project's `WEB-INF/lib` directory.
4. Configure your MySQL username and password in `UpdateEmp.jsp`.
5. Deploy the project on Apache Tomcat.
6. Start the server and open:

```text
http://localhost:8080/EmployeeRecordManagement/
```

7. Enter an existing Employee Number and the updated details.
8. Submit the form to update the database.

## 📌 Note

This project was developed as a practical implementation of Java Server Pages (JSP), JDBC connectivity, HTML forms, and MySQL database operations.

---

**Project:** Employee Record Management System  
**Purpose:** Learning and practicing Java Web Development
