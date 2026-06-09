@echo off
:: Ensure the script runs in the directory where this batch file is located
cd /d "%~dp0"

echo ===================================================
echo  ⚽ EPL MATCH PREDICTOR - EA SPORTS AUTOPILOT ⚽
echo ===================================================
echo.
echo [STEP 1] Installing required Python libraries...
echo (This may take 30-60 seconds depending on your connection)
echo.
python -m pip install -r requirements.txt
if %ERRORLEVEL% NEQ 0 (
    echo [WARNING] Some libraries might have skipped, trying to proceed...
)
echo.
echo [STEP 2] Simulating EPL historical match records (data/epl_matches.csv)...
python src/generate_data.py
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Failed to generate data. Please check your Python installation.
    pause
    exit /b
)
echo.
echo [STEP 3] Training the Scikit-Learn Machine Learning AI Model...
python src/train_model.py
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Model training failed.
    pause
    exit /b
)
echo.
echo [STEP 4] Launching FIFA-themed Streamlit Web App...
echo (A browser window will open automatically. If not, copy-paste the URL shown below.)
echo.
streamlit run src/app.py
pause
