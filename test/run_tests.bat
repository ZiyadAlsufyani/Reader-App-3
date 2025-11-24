@echo off
REM Test Runner Script for Reader App
REM Provides various test execution options

echo ========================================
echo   Reader App - Automated Test Suite
echo ========================================
echo.

:menu
echo Please select an option:
echo.
echo 1. Run all tests
echo 2. Run tests with coverage
echo 3. Run unit tests only
echo 4. Run validators tests
echo 5. Run provider tests
echo 6. Run model tests
echo 7. Generate HTML coverage report
echo 8. View coverage report
echo 9. Install dependencies
echo 0. Exit
echo.

set /p choice="Enter your choice (0-9): "

if "%choice%"=="1" goto runall
if "%choice%"=="2" goto coverage
if "%choice%"=="3" goto unit
if "%choice%"=="4" goto validators
if "%choice%"=="5" goto providers
if "%choice%"=="6" goto models
if "%choice%"=="7" goto htmlreport
if "%choice%"=="8" goto viewreport
if "%choice%"=="9" goto install
if "%choice%"=="0" goto end

echo Invalid choice! Please try again.
echo.
goto menu

:runall
echo.
echo Running all tests...
echo.
flutter test
echo.
pause
goto menu

:coverage
echo.
echo Running tests with coverage...
echo.
flutter test --coverage
echo.
echo Coverage report generated at: coverage/lcov.info
echo.
pause
goto menu

:unit
echo.
echo Running unit tests only...
echo.
flutter test test/unit/
echo.
pause
goto menu

:validators
echo.
echo Running validator tests...
echo.
flutter test test/unit/network/auth/validators_test.dart
echo.
pause
goto menu

:providers
echo.
echo Running provider tests...
echo.
flutter test test/unit/providers/
echo.
pause
goto menu

:models
echo.
echo Running model tests...
echo.
flutter test test/unit/models/
echo.
pause
goto menu

:htmlreport
echo.
echo Generating HTML coverage report...
echo.
flutter test --coverage
echo.
echo Checking for genhtml...
where genhtml >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: genhtml not found!
    echo Please install lcov from: https://github.com/linux-test-project/lcov
    echo.
    pause
    goto menu
)

echo Generating HTML report...
genhtml coverage/lcov.info -o coverage/html
echo.
echo HTML report generated at: coverage/html/index.html
echo.
pause
goto menu

:viewreport
echo.
echo Opening coverage report...
echo.
if exist coverage\html\index.html (
    start coverage\html\index.html
) else (
    echo Coverage report not found!
    echo Run option 7 first to generate the report.
)
echo.
pause
goto menu

:install
echo.
echo Installing/updating dependencies...
echo.
flutter pub get
echo.
echo Dependencies installed successfully!
echo.
pause
goto menu

:end
echo.
echo Thank you for using the test suite!
echo.
exit /b 0
