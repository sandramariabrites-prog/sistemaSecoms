@echo off
setlocal
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
  echo Node.js 20 or 22 LTS is required. Install it, then run this file again.
  echo The installation guide is in PANDUAN_ADMIN.md.
  pause
  exit /b 1
)

for /f "delims=" %%V in ('node -p "process.versions.node"') do set "NODE_VERSION=%%V"
for /f "tokens=1 delims=." %%M in ("%NODE_VERSION%") do set "NODE_MAJOR=%%M"
if not "%NODE_MAJOR%"=="20" if not "%NODE_MAJOR%"=="22" (
  echo Detected Node.js %NODE_VERSION%. This package is documented for Node.js 20 or 22 LTS.
  pause
  exit /b 1
)

if not exist ".env" (
  echo Creating private local configuration...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "$rng=[System.Security.Cryptography.RandomNumberGenerator]::Create(); $bytes=New-Object byte[] 32; $rng.GetBytes($bytes); $secret=[Convert]::ToBase64String($bytes); @('PORT=5000','NODE_ENV=production','DATABASE_URL=file:./dev.db',('JWT_SECRET=' + [char]34 + $secret + [char]34),'JWT_EXPIRES_IN=8h','CORS_ORIGIN=http://localhost:5000') | Set-Content -Path '.env' -Encoding ASCII; $rng.Dispose()"
  if errorlevel 1 (
    echo Could not create .env.
    pause
    exit /b 1
  )
)

if not exist ".admin-initialized" (
  echo Initializing the local database...
  call npm run db:push
  if errorlevel 1 (
    echo Database setup failed.
    pause
    exit /b 1
  )
  echo.
  echo Create the first administrator account. Keep the password private.
  call npm run create-admin
  if errorlevel 1 (
    echo Administrator setup failed. Run this file again after correcting the issue.
    pause
    exit /b 1
  )
  echo Initialized on %DATE% > ".admin-initialized"
)

netstat -ano | findstr /R /C:":5000 .*LISTENING" >nul
if errorlevel 1 (
  start "SECOMS Server" /D "%~dp0" cmd /k "npm start"
  powershell -NoProfile -ExecutionPolicy Bypass -Command "$deadline=(Get-Date).AddSeconds(45); do { Start-Sleep -Seconds 1; try { Invoke-RestMethod 'http://localhost:5000/api/health' -TimeoutSec 2 | Out-Null; Start-Process 'http://localhost:5000/login'; exit 0 } catch {} } while ((Get-Date) -lt $deadline); Write-Host 'Server is not responding yet. Check the SECOMS Server window.'; Read-Host 'Press Enter to close'"
) else (
  start "" "http://localhost:5000/login"
)
