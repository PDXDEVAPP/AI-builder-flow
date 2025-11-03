@echo off
echo ============================================
echo    Starting AI Builder Flow
echo ============================================
echo.

cd backend
echo Starting backend server...
start "AI Builder Backend" python -m uvicorn main:app --reload --port 8000

timeout /t 3 /nobreak >nul

echo.
echo Opening frontend...
cd ..\frontend
start index.html

echo.
echo ============================================
echo   AI Builder Flow is running!
echo ============================================
echo.
echo    Backend:  http://localhost:8000
echo    API Docs: http://localhost:8000/docs
echo    Frontend: Opening in browser...
echo.
pause
