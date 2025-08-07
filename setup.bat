@echo off
echo ========================================
echo Greenhouse Smartech Flutter App Setup
echo ========================================
echo.

echo [1/5] Checking Flutter installation...
flutter --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Flutter is not installed or not in PATH
    echo Please install Flutter from https://flutter.dev/docs/get-started/install
    pause
    exit /b 1
)
echo ✓ Flutter is installed

echo.
echo [2/5] Installing FlutterFire CLI...
dart pub global activate flutterfire_cli
if %errorlevel% neq 0 (
    echo WARNING: Failed to install FlutterFire CLI
    echo This is optional - the app can run without Firebase
)

echo.
echo [3/5] Adding Dart pub global bin to PATH...
set "DART_PUB_CACHE=%USERPROFILE%\AppData\Local\Pub\Cache\bin"
echo Adding %DART_PUB_CACHE% to PATH for this session...
set "PATH=%PATH%;%DART_PUB_CACHE%"

echo.
echo [4/5] Installing Flutter dependencies...
flutter pub get
if %errorlevel% neq 0 (
    echo ERROR: Failed to install Flutter dependencies
    pause
    exit /b 1
)
echo ✓ Flutter dependencies installed

echo.
echo [5/5] Running Flutter doctor...
flutter doctor

echo.
echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo To run the app:
echo   flutter run
echo.
echo To run on web:
echo   flutter run -d chrome
echo.
echo To run on specific device:
echo   flutter devices
echo   flutter run -d [device-id]
echo.
echo Demo Login Credentials:
echo   Email: admin@greenhouse.com
echo   Password: admin123
echo.
echo For Firebase setup (optional):
echo   See setup-firebase.md for detailed instructions
echo.
pause
