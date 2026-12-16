@echo off
chcp 65001 > nul
echo ========================================================
echo   키움 테마·수급 단독 실행 안드로이드 앱(APK) 빌드 도구
echo ========================================================
echo.
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo [오류] Node.js가 설치되어 있지 않습니다. https://nodejs.org 에서 설치하세요.
    pause
    exit /b
)
echo [1/3] 패키지 설치 중...
call npm install
echo [2/3] 안드로이드 프로젝트 생성 및 동기화 중...
if not exist android (
    call npx cap add android
)
call npx cap sync android
echo [3/3] APK 파일 빌드 중 (Android SDK 및 JDK 17 필요)...
cd android
call gradlew.bat assembleDebug
echo.
echo 빌드 완료! APK 경로: android\app\build\outputs\apk\debug\app-debug.apk
pause
