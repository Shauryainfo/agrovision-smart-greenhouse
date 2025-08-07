# Greenhouse Smartech Flutter App Setup Script
# PowerShell version for Windows

Write-Host "========================================" -ForegroundColor Green
Write-Host "Greenhouse Smartech Flutter App Setup" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

# Function to check if command exists
function Test-Command($cmdname) {
    return [bool](Get-Command -Name $cmdname -ErrorAction SilentlyContinue)
}

# Step 1: Check Flutter installation
Write-Host "[1/6] Checking Flutter installation..." -ForegroundColor Blue
if (Test-Command "flutter") {
    Write-Host "✓ Flutter is installed" -ForegroundColor Green
    flutter --version
} else {
    Write-Host "ERROR: Flutter is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Please install Flutter from https://flutter.dev/docs/get-started/install" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""

# Step 2: Check Dart installation
Write-Host "[2/6] Checking Dart installation..." -ForegroundColor Blue
if (Test-Command "dart") {
    Write-Host "✓ Dart is installed" -ForegroundColor Green
} else {
    Write-Host "ERROR: Dart is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Dart should come with Flutter. Please reinstall Flutter." -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""

# Step 3: Install FlutterFire CLI
Write-Host "[3/6] Installing FlutterFire CLI..." -ForegroundColor Blue
try {
    dart pub global activate flutterfire_cli
    Write-Host "✓ FlutterFire CLI installed successfully" -ForegroundColor Green
} catch {
    Write-Host "WARNING: Failed to install FlutterFire CLI" -ForegroundColor Yellow
    Write-Host "This is optional - the app can run without Firebase" -ForegroundColor Yellow
}

Write-Host ""

# Step 4: Add Dart pub global bin to PATH
Write-Host "[4/6] Adding Dart pub global bin to PATH..." -ForegroundColor Blue
$dartPubCache = "$env:USERPROFILE\AppData\Local\Pub\Cache\bin"
if (Test-Path $dartPubCache) {
    $env:PATH += ";$dartPubCache"
    Write-Host "✓ Added $dartPubCache to PATH for this session" -ForegroundColor Green
    Write-Host "Note: To make this permanent, add it to your system PATH" -ForegroundColor Yellow
} else {
    Write-Host "WARNING: Dart pub cache directory not found" -ForegroundColor Yellow
}

Write-Host ""

# Step 5: Install Flutter dependencies
Write-Host "[5/6] Installing Flutter dependencies..." -ForegroundColor Blue
try {
    flutter pub get
    Write-Host "✓ Flutter dependencies installed successfully" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Failed to install Flutter dependencies" -ForegroundColor Red
    Write-Host "Error details: $($_.Exception.Message)" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""

# Step 6: Run Flutter doctor
Write-Host "[6/6] Running Flutter doctor..." -ForegroundColor Blue
flutter doctor

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "Setup Complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

Write-Host "🚀 Quick Start Commands:" -ForegroundColor Cyan
Write-Host ""
Write-Host "To run the app:" -ForegroundColor White
Write-Host "  flutter run" -ForegroundColor Yellow
Write-Host ""
Write-Host "To run on web:" -ForegroundColor White
Write-Host "  flutter run -d chrome" -ForegroundColor Yellow
Write-Host ""
Write-Host "To see available devices:" -ForegroundColor White
Write-Host "  flutter devices" -ForegroundColor Yellow
Write-Host ""
Write-Host "To run on specific device:" -ForegroundColor White
Write-Host "  flutter run -d [device-id]" -ForegroundColor Yellow
Write-Host ""

Write-Host "🔐 Demo Login Credentials:" -ForegroundColor Cyan
Write-Host "  Email: admin@greenhouse.com" -ForegroundColor White
Write-Host "  Password: admin123" -ForegroundColor White
Write-Host ""

Write-Host "🔥 Firebase Setup (Optional):" -ForegroundColor Cyan
Write-Host "  See setup-firebase.md for detailed instructions" -ForegroundColor White
Write-Host ""

Write-Host "📱 App Features:" -ForegroundColor Cyan
Write-Host "  • Dashboard with metrics and activities" -ForegroundColor White
Write-Host "  • Greenhouse management" -ForegroundColor White
Write-Host "  • Analytics and reporting" -ForegroundColor White
Write-Host "  • AI Assistant integration" -ForegroundColor White
Write-Host "  • Settings and user management" -ForegroundColor White
Write-Host ""

# Test FlutterFire CLI installation
Write-Host "🧪 Testing FlutterFire CLI..." -ForegroundColor Cyan
if (Test-Command "flutterfire") {
    Write-Host "✓ FlutterFire CLI is working" -ForegroundColor Green
    Write-Host "You can now run: flutterfire configure --project=greenhousesmartech" -ForegroundColor Yellow
} else {
    Write-Host "⚠️  FlutterFire CLI not found in PATH" -ForegroundColor Yellow
    Write-Host "To fix this, restart your terminal or run:" -ForegroundColor Yellow
    Write-Host "`$env:PATH += ';$env:USERPROFILE\AppData\Local\Pub\Cache\bin'" -ForegroundColor Gray
}

Write-Host ""
Write-Host "Ready to develop! 🎉" -ForegroundColor Green

Read-Host "Press Enter to exit"
