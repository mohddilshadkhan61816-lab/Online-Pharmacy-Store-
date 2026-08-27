# Pharmacy Store

A Java/JSP-based pharmacy store web application for managing users, administrators, categories, products, and orders.

## Technologies

- Java 17
- JSP and JSTL
- Apache Tomcat 9
- MySQL
- HTML, CSS, JavaScript, and Bootstrap

## Project structure

```text
PharmacyStore/
├── src/main/java/          Java source code, DAO classes, and models
├── src/main/webapp/        JSP pages, controllers, CSS, JavaScript, and images
├── src/main/webapp/WEB-INF/web.xml
├── src/main/webapp/WEB-INF/lib/
└── build/classes/          Compiled Java classes used by Tomcat
```

## Requirements

Install or have access to:

1. Java 17 (a JDK is recommended).
2. Apache Tomcat 9.
3. MySQL Server.
4. Git, if cloning the project from GitHub.

## Database setup

1. Start MySQL.
2. Create the database and tables required by the application.
3. Update the database connection values in:

```text
src/main/java/com/pharmacystore/connection/DbDetails.java
```

Do not commit real passwords or other secrets to GitHub.

## Run with Eclipse

1. Import the project as an existing Eclipse project.
2. Configure Apache Tomcat 9 in Eclipse.
3. Right-click the project.
4. Select **Run As → Run on Server**.
5. Choose Tomcat 9.

Open:

```text
http://localhost:8080/PharmacyStore/
```

## Run from PowerShell

The application is deployed to Tomcat; `index.jsp` is the welcome page. Replace the paths below with your own paths if necessary.

```powershell
$project = "D:\Final PS\Pharmacy-Store-main\PharmacyStore"
$tomcat = "D:\Final PS\Pharmacy-Store-main\.runtime\apache-tomcat-9.0.121"
$env:JAVA_HOME = "D:\Final PS\Pharmacy-Store-main\.runtime\jdk-17.0.20.1+1-jre"

New-Item -ItemType Directory -Force -Path "$tomcat\webapps\PharmacyStore" | Out-Null
Copy-Item "$project\src\main\webapp\*" "$tomcat\webapps\PharmacyStore" -Recurse -Force
New-Item -ItemType Directory -Force -Path "$tomcat\webapps\PharmacyStore\WEB-INF\classes" | Out-Null
Copy-Item "$project\build\classes\*" "$tomcat\webapps\PharmacyStore\WEB-INF\classes" -Recurse -Force

cd "$tomcat\bin"
./startup.bat
```

Then open `http://localhost:8080/PharmacyStore/`.

To stop Tomcat:

```powershell
cd "$tomcat\bin"
./shutdown.bat
```

## One-click startup

Create a file named `run-project.bat` in the `PharmacyStore` folder and place the following in it:

```bat
@echo off
set "PROJECT=%~dp0"
set "TOMCAT=%~dp0..\.runtime\apache-tomcat-9.0.121"
set "JAVA_HOME=%~dp0..\.runtime\jdk-17.0.20.1+1-jre"

if not exist "%TOMCAT%\webapps\PharmacyStore" mkdir "%TOMCAT%\webapps\PharmacyStore"
xcopy "%PROJECT%src\main\webapp\*" "%TOMCAT%\webapps\PharmacyStore\" /E /I /Y
xcopy "%PROJECT%build\classes\*" "%TOMCAT%\webapps\PharmacyStore\WEB-INF\classes\" /E /I /Y
call "%TOMCAT%\bin\startup.bat"
timeout /t 5 >nul
start http://localhost:8080/PharmacyStore/
```

Double-click `run-project.bat` whenever you want to start the application.

## GitHub

```powershell
git clone https://github.com/YOUR_USERNAME/YOUR_REPOSITORY.git
cd PharmacyStore
```

After cloning, configure Java, Tomcat, and MySQL, update `DbDetails.java`, and follow one of the run methods above.

## Troubleshooting

- **404 error:** Confirm Tomcat is running and the URL contains `/PharmacyStore/`.
- **Port 8080 already in use:** Stop the other application using port 8080 or change Tomcat's connector port in `conf/server.xml`.
- **Database errors:** Check MySQL is running and verify the values in `DbDetails.java`.
- **JSP compilation errors:** Use a compatible Java 17 JDK and Tomcat 9 installation.
