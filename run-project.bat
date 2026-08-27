@echo off
set "PROJECT=%~dp0"
set "TOMCAT=%~dp0..\.runtime\apache-tomcat-9.0.121"
set "JAVA_HOME=%~dp0..\.runtime\jdk-17.0.20.1+1-jre"

if not exist "%TOMCAT%\webapps\PharmacyStore" mkdir "%TOMCAT%\webapps\PharmacyStore"

xcopy "%PROJECT%src\main\webapp\*" "%TOMCAT%\webapps\PharmacyStore\" /E /I /Y
xcopy "%PROJECT%build\classes\*" "%TOMCAT%\webapps\PharmacyStore\WEB-INF\classes\" /E /I /Y

call "%TOMCAT%\bin\startup.bat"

timeout /t 5
start http://localhost:8080/PharmacyStore/