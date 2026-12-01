@echo off
rem ============================================================
rem  Disk Launcher build (C# 5 / .NET Framework 4.8, csc)
rem  Result: DiskLauncher.exe in the project root and dist\DiskLauncher
rem ============================================================
setlocal
set "CSC=C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe"
if not exist "%CSC%" (
  echo [ERROR] csc.exe not found: %CSC%
  exit /b 1
)

set "ROOT=%~dp0"
if not exist "%ROOT%launcher-app\bin" mkdir "%ROOT%launcher-app\bin"

"%CSC%" /nologo /target:winexe /codepage:65001 /optimize+ /platform:anycpu ^
  /out:"%ROOT%launcher-app\bin\DiskLauncher.exe" ^
  /win32icon:"%ROOT%launcher\disklauncher.ico" ^
  /r:System.Windows.Forms.dll /r:System.Drawing.dll /r:System.Management.dll ^
  "%ROOT%launcher-app\Program.cs" ^
  "%ROOT%launcher-app\Theme.cs" ^
  "%ROOT%launcher-app\SplashScreen.cs" ^
  "%ROOT%launcher-app\Controls.cs" ^
  "%ROOT%launcher-app\Controls.Nav.cs" ^
  "%ROOT%launcher-app\Controls.Widgets.cs" ^
  "%ROOT%launcher-app\LogView.cs" ^
  "%ROOT%launcher-app\Settings.cs" ^
  "%ROOT%launcher-app\MainForm.cs" ^
  "%ROOT%launcher-app\MainForm.Pages.cs"

if errorlevel 1 (
  echo [ERROR] Build failed.
  exit /b 1
)

copy /y "%ROOT%launcher-app\bin\DiskLauncher.exe" "%ROOT%DiskLauncher.exe" >nul
if errorlevel 1 (
  echo [WARN] Could not replace DiskLauncher.exe. Close the launcher and try again.
  exit /b 1
)

if exist "%ROOT%dist\DiskLauncher" (
  copy /y "%ROOT%launcher-app\bin\DiskLauncher.exe" "%ROOT%dist\DiskLauncher\DiskLauncher.exe" >nul
)

echo Built: %ROOT%DiskLauncher.exe
