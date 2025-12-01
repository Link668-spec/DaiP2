@echo off
setlocal
if "%~1"=="" (
  set "SQLITE_PATH=%~dp0chat.db"
) else (
  set "SQLITE_PATH=%~1"
)
echo Using SQLite DB: %SQLITE_PATH%
set "PYEXE=%~dp0venv\Scripts\python.exe"
if not exist "%PYEXE%" (
  echo Creating Python venv...
  python -m venv "%~dp0venv"
)
"%PYEXE%" -m pip install --upgrade pip
"%PYEXE%" -m pip install tornado bcrypt cffi
echo Starting DaiP Chat Room...
"%PYEXE%" app.py

:: Check if virtual environment exists
if not exist "venv" (
    echo Virtual environment not found. Please run: python -m venv venv
    pause
    exit /b 1
)

:: Activate virtual environment
echo Activating virtual environment...
call venv\Scripts\activate

:: Start the application
echo Starting DaiP Chat Room...
python app.py

:: Keep window open if application exits unexpectedly
pause
