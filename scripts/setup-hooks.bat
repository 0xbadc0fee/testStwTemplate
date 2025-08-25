@echo off
echo Installing Git hooks...

if not exist scripts\hooks (
	echo Error: scripts\hooks directory not found. Are you in the project root?  
		exit /b1
)

xcopy /Y /Q scripts\hooks\* .git\hooks\

chcp 65001 >nul
echo ✅ Git hooks installed! 