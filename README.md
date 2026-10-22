# Online Pharmacy Store

A modern Java-based pharmacy e-commerce application designed to manage products, categories, user accounts, admin accounts, and customer orders in a simple and efficient workflow.

This project is built using Java, JSP, Apache Tomcat, MySQL, and frontend web technologies, with a focus on local deployment and easy project setup.

<p align="center">
  <img src="https://img.shields.io/badge/Java-17-orange" alt="Java 17" />
  <img src="https://img.shields.io/badge/Tomcat-9.0-blue" alt="Tomcat 9" />
  <img src="https://img.shields.io/badge/MySQL-Database-4479A1" alt="MySQL" />
  <img src="https://img.shields.io/badge/JSP-Web-Application-2E8B57" alt="JSP" />
</p>

## Project Overview

The application allows:

- Users to register, log in, browse medicines, and place orders
- Admins to manage products, categories, and order status
- Product filtering by category and order tracking
- Order placement and cancellation workflows
- Secure database-backed backend using JDBC

## Features

### Customer Features
- User registration and login
- Product browsing and category-wise listing
- Order placement
- Update shipping address
- View and track order history
- Cancel pending orders

### Admin Features
- Admin login and registration
- Add, update, and manage categories
- Add and manage products
- View all orders
- Confirm or cancel orders
- Manage product catalog efficiently

## Architecture Diagram

```mermaid
flowchart LR
    User[Customer/User] --> UI[Web Pages / JSP]
    Admin[Administrator] --> UI
    UI --> Controller[Controller / JSP Logic]
    Controller --> DAO[DAO Layer]
    DAO --> DB[(MySQL Database)]
    DB --> Reports[Orders / Products / Users]
```

## Application Flow

```mermaid
flowchart TD
    A[Landing Page] --> B[User/Admin Login]
    B --> C{Role}
    C -->|User| D[Browse Products]
    D --> E[Place Order]
    E --> F[View My Orders]
    C -->|Admin| G[Manage Products]
    G --> H[Manage Categories]
    H --> I[Review Orders]
```

## Tech Stack

- Java 17
- JSP / JavaServer Pages
- Apache Tomcat 9
- MySQL
- JDBC
- HTML, CSS, JavaScript
- Bootstrap

## Repository Structure

```text
Online-Pharmacy-Store/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/pharmacystore/
│       │       ├── connection/
│       │       ├── dao/
│       │       ├── daoimpl/
│       │       └── pojo/
│       └── webapp/
│           ├── Homepage/
│           ├── WEB-INF/
│           ├── *.jsp
│           └── static assets / CSS / JS
├── build/
├── run-project.bat
├── README.md
├── .classpath
├── .project
└── .settings/
```

## Prerequisites

Before running the project locally, make sure you have:

1. Java JDK 17 installed
2. Apache Tomcat 9 installed
3. MySQL Server running
4. Git installed
5. A browser such as Chrome or Edge

## Database Configuration

The project uses MySQL with the following default configuration in:

```java
src/main/java/com/pharmacystore/connection/DbDetails.java
```

Default values:

```java
String CONSTR = "jdbc:mysql://localhost:3306/pharmacystoredb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
String USERNAME = "root";
String PASSWORD = "root";
```

### Create the database

Open MySQL and run:

```sql
CREATE DATABASE pharmacystoredb;
```

Then ensure your database is reachable on `localhost:3306`.

> Note: If your local MySQL uses a different username/password, update the values in `DbDetails.java` before running the application.

## Easy Local Run Guide

### Option 1: Run with the provided script (Recommended)

This repository already includes a startup script:

```bat
run-project.bat
```

Steps:

1. Open the project folder
2. Make sure Java and Tomcat are installed in the expected runtime folder structure
3. Double-click `run-project.bat`
4. The app will start Tomcat and open:

```text
http://localhost:8080/PharmacyStore/
```

### Option 2: Run manually in Apache Tomcat

1. Copy the project files into your Tomcat webapps directory
2. Compile the Java classes if needed
3. Start Tomcat
4. Open the browser and visit:

```text
http://localhost:8080/PharmacyStore/
```

### Option 3: Run from Eclipse / IDE

1. Import the project as an existing Eclipse project
2. Configure Apache Tomcat 9 in the IDE
3. Right-click the project
4. Select `Run As > Run on Server`
5. Choose Tomcat 9
6. Visit the app in the browser

## Local Setup Example

On Windows, a typical flow looks like this:

```powershell
cd path\to\Online-Pharmacy-Store-

# Ensure Tomcat is available and the project is deployed
# Then run:
run-project.bat
```

If you want to start Tomcat manually:

```powershell
cd "C:\path\to\apache-tomcat-9.0.121\bin"
startup.bat
```

Then open:

```text
http://localhost:8080/PharmacyStore/
```

## Default App Behavior

The app is structured around a pharmacy storefront and management dashboard, where:

- customers browse and purchase medicinal products
- admins manage stock and orders
- the frontend is primarily JSP-based
- backend logic is driven by Java DAO classes and database access

## Screens/Pages Included

The project contains several JSP pages, including:

- `index.jsp`
- `userlogin.jsp`
- `userregistration.jsp`
- `adminlogin.jsp`
- `adminhome.jsp`
- `userhome.jsp`
- `vieworders.jsp`
- `viewyourorders.jsp`
- `addcategoryform.jsp`
- `additemtoproduct.jsp`
- `displayproductcategorywise.jsp`

## Troubleshooting

### 1. App does not open on localhost
- Confirm Tomcat is running
- Ensure the app is deployed at `/PharmacyStore/`
- Check if port `8080` is free

### 2. Database connection failed
- Confirm MySQL is running
- Check the database name and credentials in `DbDetails.java`
- Ensure the database exists

### 3. JSP errors or blank page
- Use Java 17 with Tomcat 9
- Rebuild the project/classes directory
- Restart Tomcat after changes

### 4. Port already in use
- Stop the existing process using port `8080`
- Or change Tomcat server port in `server.xml`

## Notes

This project is a practical Java web application for learning full-stack workflow basics, including:

- Java backend logic
- JSP frontend rendering
- JDBC database connection
- e-commerce and admin order management

## Project Creator

Developed by: Mohd Dilshad Khan

## License

This project is intended for educational and personal learning purposes. If you plan to use it commercially, confirm the original licensing terms of any included assets or dependencies.

## Final Note

This repository is a great example of a Java-based pharmacy management system with full customer and admin functionality. It is ready to run locally with Tomcat and MySQL when configured correctly.

If you want, I can also improve this README further by adding:
- a screenshot section
- a more premium GitHub banner
- a feature timeline
- a better local deployment guide for Windows/Linux/macOS
- a project logo section
