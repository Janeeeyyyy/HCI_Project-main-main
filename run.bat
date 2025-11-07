@echo off
REM One-command runner for Django MVT Demo
REM This script automatically sets up and runs the Django project

echo 🚀 Starting Django MVT Demo...

REM Navigate to the actual project directory
cd /d "%~dp0HCI_Project-main-main"

REM Check if the directory exists
if not exist "manage.py" (
    echo ❌ Error: Project files not found in HCI_Project-main-main directory
    echo Please make sure you're running this from the correct location.
    pause
    exit /b 1
)

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Python is not installed. Please install Python 3.8 or higher.
    pause
    exit /b 1
)

REM Check if requirements are installed (check if Django is importable)
python -c "import django" >nul 2>&1
if errorlevel 1 (
    echo 📦 Installing requirements...
    python -m pip install -r requirements.txt
    if errorlevel 1 (
        echo ❌ Failed to install requirements
        pause
        exit /b 1
    )
)

REM Run migrations (idempotent - safe to run multiple times)
echo 🗄️ Running database migrations...
python manage.py makemigrations
python manage.py migrate

REM Create sample data only if database is empty
echo 📝 Checking for sample data...
python manage.py shell -c "from tasks.models import Task; count = Task.objects.count(); import sys; sys.exit(0 if count > 0 else 1)" >nul 2>&1
if errorlevel 1 (
    python manage.py shell -c "from tasks.models import Task; Task.objects.create(title='Learn Django MVT Architecture', completed=True); Task.objects.create(title='Build a To-Do List App', completed=False); Task.objects.create(title='Master Template Inheritance', completed=True); Task.objects.create(title='Understand Context Processors', completed=False); Task.objects.create(title='Create Custom Template Filters', completed=True); Task.objects.create(title='Style with CSS and Static Files', completed=False); Task.objects.create(title='Deploy to Production', completed=False); Task.objects.create(title='Write Unit Tests', completed=False); print('✅ Sample tasks created!')"
) else (
    echo ✅ Database already has tasks.
)

echo.
echo 🎉 Starting development server...
echo 📋 Open your browser to: http://127.0.0.1:8000/
echo.
echo Press Ctrl+C to stop the server
echo.

REM Run the development server
python manage.py runserver

