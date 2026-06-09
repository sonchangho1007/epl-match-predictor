@echo off
chcp 65001 > NUL
echo ===================================================
echo  ? EPL MATCH PREDICTOR - FIFA STYLE AUTOPILOT ?
echo ===================================================
echo.
echo [STEP 1] 필요한 파이썬 라이브러리 설치 중...
echo (인터넷 연결 속도에 따라 30초~1분 정도 소요될 수 있습니다)
python -m pip install -r requirements.txt
if %ERRORLEVEL% NEQ 0 (
    echo [경고] 라이브러리 설치 중 일부 문제가 발생했으나 진행을 시도합니다.
)
echo.
echo [STEP 2] 피파 능력치 기반 EPL 과거 경기 데이터 시뮬레이션 생성 중...
python src/generate_data.py
if %ERRORLEVEL% NEQ 0 (
    echo [에러] 데이터 생성에 실패했습니다. 파이썬 설치 상태를 확인해 주세요.
    pause
    exit /b
)
echo.
echo [STEP 3] 사이킷런(Scikit-Learn) 머신러닝 AI 모델 학습 중...
python src/train_model.py
if %ERRORLEVEL% NEQ 0 (
    echo [에러] 모델 학습에 실패했습니다.
    pause
    exit /b
)
echo.
echo [STEP 4] 피파 테마 Streamlit 웹 서비스 기동 중...
echo 웹 브라우저 창이 자동으로 열립니다. (안 열릴 경우 터미널 주소를 복사해 브라우저에 붙여넣으세요)
streamlit run src/app.py
pause
