@echo off

echo ================================
echo Employee Management System
echo ================================

echo.
echo Running JUnit test cases...

call mvnw.cmd clean test

if errorlevel 1 (
    echo.
    echo TEST FAILED! Application will not start.
    pause
    exit /b 1
)

echo.
echo All tests passed successfully!

echo.
echo Packaging application...

call mvnw.cmd package -DskipTests

if errorlevel 1 (
    echo Build failed!
    pause
    exit /b 1
)

echo.
echo Starting Employee Management System...

java -jar target\management-0.0.1-SNAPSHOT.war

pause