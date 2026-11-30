@echo off
REM 🚀 1-Click Reproducible Setup for Gravitas on Windows
echo ==================================================
echo 🛡️ Installing Gravitas Reliability Runtime (Windows)
echo ==================================================

set "REPO_DIR=%~dp0"
set "REPO_DIR=%REPO_DIR:~0,-1%"

python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python is not installed or not in PATH.
    exit /b 1
)

echo [1/2] Verifying core CLI...
python "%REPO_DIR%\gravitas_cli.py" doctor

echo [2/2] Linking skills to .gemini config if present...
if exist "%USERPROFILE%\.gemini\config\skills" (
    mklink /D "%USERPROFILE%\.gemini\config\skills\gravitas" "%REPO_DIR%\skills\gravitas" >nul 2>&1
    mklink /D "%USERPROFILE%\.gemini\config\skills\gravitas-highstakes" "%REPO_DIR%\skills\gravitas-highstakes" >nul 2>&1
    mklink /D "%USERPROFILE%\.gemini\config\skills\gravitas-python" "%REPO_DIR%\skills\gravitas-python" >nul 2>&1
    mklink /D "%USERPROFILE%\.gemini\config\skills\gravitas-typescript" "%REPO_DIR%\skills\gravitas-typescript" >nul 2>&1
)

echo ==================================================
echo ✅ Gravitas setup complete on Windows!
echo ==================================================
