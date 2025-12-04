# Fix Flutter Build Lock Error
# This script forcefully closes processes and deletes locked build folders

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "   FIXING FLUTTER BUILD LOCK ERROR" -ForegroundColor Yellow
Write-Host "========================================`n" -ForegroundColor Cyan

# Step 1: Stop Flutter/Dart processes
Write-Host "Step 1: Stopping Flutter/Dart processes..." -ForegroundColor Yellow
Get-Process | Where-Object {$_.ProcessName -like "*dart*" -or $_.ProcessName -like "*flutter*" -or $_.ProcessName -like "*gradle*"} | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 2
Write-Host "✅ Processes stopped`n" -ForegroundColor Green

# Step 2: Try to delete build folder with retries
Write-Host "Step 2: Deleting build folder..." -ForegroundColor Yellow
$buildPath = "build"
$maxRetries = 5

for ($i = 1; $i -le $maxRetries; $i++) {
    if (Test-Path $buildPath) {
        Write-Host "  Attempt $i of $maxRetries..." -ForegroundColor White
        Remove-Item -Path $buildPath -Recurse -Force -ErrorAction SilentlyContinue
        Start-Sleep -Seconds 1
        
        if (-not (Test-Path $buildPath)) {
            Write-Host "✅ Build folder deleted successfully!`n" -ForegroundColor Green
            break
        }
    } else {
        Write-Host "✅ Build folder doesn't exist`n" -ForegroundColor Green
        break
    }
}

if (Test-Path $buildPath) {
    Write-Host "⚠️ Build folder still locked. Manual steps needed:`n" -ForegroundColor Yellow
    Write-Host "   1. Close Android Studio completely" -ForegroundColor White
    Write-Host "   2. Close all File Explorer windows in this folder" -ForegroundColor White
    Write-Host "   3. Pause OneDrive sync (right-click OneDrive icon → Pause)" -ForegroundColor White
    Write-Host "   4. Manually delete the 'build' folder in File Explorer`n" -ForegroundColor White
} else {
    Write-Host "Step 3: Running flutter pub get..." -ForegroundColor Yellow
    flutter pub get
    Write-Host "`n✅ Ready to build! Try: flutter run`n" -ForegroundColor Green
}

Write-Host "========================================`n" -ForegroundColor Cyan

