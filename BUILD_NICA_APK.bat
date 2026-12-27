@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title Build NICA Android APK

echo ========================================
echo          NICA ANDROID APK BUILDER
echo ========================================
echo.

REM Locate Android SDK
if not defined ANDROID_HOME if defined ANDROID_SDK_ROOT set "ANDROID_HOME=%ANDROID_SDK_ROOT%"
if not defined ANDROID_HOME if exist "%LOCALAPPDATA%\Android\Sdk" set "ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk"
if not defined ANDROID_HOME (
  echo Android SDK was not found.
  echo Install Android Studio and complete its Setup Wizard first.
  echo Then run this file again.
  pause
  exit /b 1
)
if not exist "%ANDROID_HOME%\platforms\android-35" (
  echo Android SDK Platform 35 is missing.
  echo Open Android Studio ^> Tools ^> SDK Manager and install Android 15 / API 35.
  pause
  exit /b 1
)

REM Locate Java (Android Studio's bundled JBR is preferred)
if not defined JAVA_HOME if exist "%ProgramFiles%\Android\Android Studio\jbr\bin\java.exe" set "JAVA_HOME=%ProgramFiles%\Android\Android Studio\jbr"
if not defined JAVA_HOME if exist "%LOCALAPPDATA%\Programs\Android Studio\jbr\bin\java.exe" set "JAVA_HOME=%LOCALAPPDATA%\Programs\Android Studio\jbr"
if defined JAVA_HOME if exist "%JAVA_HOME%\bin\java.exe" set "PATH=%JAVA_HOME%\bin;%PATH%"
where java >nul 2>nul
if errorlevel 1 (
  echo Java was not found. Install/open Android Studio and its bundled JDK.
  pause
  exit /b 1
)

REM Download Gradle 8.9 once; Android Gradle Plugin 8.7.3 supports it.
set "TOOLS=%LOCALAPPDATA%\NICA-Android-Build"
set "GRADLE_HOME=%TOOLS%\gradle-8.9"
if not exist "%GRADLE_HOME%\bin\gradle.bat" (
  echo Downloading Gradle 8.9. Internet access is required for this first build.
  if not exist "%TOOLS%" mkdir "%TOOLS%"
  powershell -NoProfile -ExecutionPolicy Bypass -Command "$ProgressPreference='SilentlyContinue'; Invoke-WebRequest 'https://services.gradle.org/distributions/gradle-8.9-bin.zip' -OutFile '%TOOLS%\gradle-8.9-bin.zip'; Expand-Archive -Force '%TOOLS%\gradle-8.9-bin.zip' '%TOOLS%'"
  if errorlevel 1 (
    echo Gradle download failed. Check your internet connection and try again.
    pause
    exit /b 1
  )
)

>local.properties echo sdk.dir=%ANDROID_HOME:\=/%
echo.
echo Building NICA APK. This may take several minutes on the first run...
call "%GRADLE_HOME%\bin\gradle.bat" --no-daemon assembleDebug
if errorlevel 1 (
  echo.
  echo BUILD FAILED. Please send a screenshot of this window.
  pause
  exit /b 1
)

if not exist "app\build\outputs\apk\debug\app-debug.apk" (
  echo APK output was not found.
  pause
  exit /b 1
)
copy /y "app\build\outputs\apk\debug\app-debug.apk" "NICA.apk" >nul
echo.
echo ========================================
echo BUILD SUCCESSFUL!
echo Your installable APK is:
echo %CD%\NICA.apk
echo ========================================
echo Transfer NICA.apk to your Android phone and tap it to install.
pause
