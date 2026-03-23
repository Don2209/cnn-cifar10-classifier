@echo off
REM CNN Project Setup Script for Windows
REM This script automates the virtual environment creation and package installation

echo ======================================
echo CNN CIFAR-10 Project Setup
echo ======================================
echo.

REM Check if Python 3 is installed
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Error: Python 3 is not installed
    echo Please install Python 3.8 or higher and try again
    pause
    exit /b 1
)

echo Found:
python --version
echo.

REM Get the directory where the script is located
set SCRIPT_DIR=%~dp0

echo Project Directory: %SCRIPT_DIR%
echo.

REM Step 1: Create virtual environment
echo Step 1: Creating virtual environment...
if exist "%SCRIPT_DIR%cnn_env" (
    echo Virtual environment already exists. Skipping creation.
) else (
    python -m venv "%SCRIPT_DIR%cnn_env"
    if %errorlevel% equ 0 (
        echo [SUCCESS] Virtual environment created
    ) else (
        echo Error creating virtual environment
        pause
        exit /b 1
    )
)
echo.

REM Step 2: Activate virtual environment
echo Step 2: Activating virtual environment...
call "%SCRIPT_DIR%cnn_env\Scripts\activate.bat"
if %errorlevel% equ 0 (
    echo [SUCCESS] Virtual environment activated
) else (
    echo Error activating virtual environment
    pause
    exit /b 1
)
echo.

REM Step 3: Upgrade pip
echo Step 3: Upgrading pip...
python -m pip install --upgrade pip --quiet
if %errorlevel% equ 0 (
    echo [SUCCESS] Pip upgraded
) else (
    echo Warning: Failed to upgrade pip, continuing anyway...
)
echo.

REM Step 4: Install requirements
echo Step 4: Installing required packages...
echo This may take 5-10 minutes depending on your internet speed...
echo.

if exist "%SCRIPT_DIR%requirements.txt" (
    pip install -r "%SCRIPT_DIR%requirements.txt"
    if %errorlevel% equ 0 (
        echo [SUCCESS] All packages installed successfully
    ) else (
        echo Error installing packages
        pause
        exit /b 1
    )
) else (
    echo Error: requirements.txt not found
    pause
    exit /b 1
)
echo.

REM Step 5: Verify installation
echo Step 5: Verifying installation...
pip list | find /i "tensorflow" > nul
if %errorlevel% equ 0 (
    echo [SUCCESS] All required packages verified
) else (
    echo Warning: Some packages may not be installed
)
echo.

REM Summary
echo ======================================
echo Setup Complete!
echo ======================================
echo.
echo To activate the virtual environment in the future:
echo   cnn_env\Scripts\activate
echo.
echo To start the Jupyter notebook:
echo   jupyter notebook CNN_Image_Classification.ipynb
echo.
echo To deactivate the environment when done:
echo   deactivate
echo.
echo Next steps:
echo 1. Activate the environment: cnn_env\Scripts\activate
echo 2. Start Jupyter: jupyter notebook CNN_Image_Classification.ipynb
echo 3. Run all cells: Kernel - Restart and Run All
echo.
pause
