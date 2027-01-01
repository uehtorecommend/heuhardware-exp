@echo off
setlocal DisableDelayedExpansion
set "pkg=Quartus-lite-17.1.0.590-windows.zip"
set "tarball=Quartus-lite-17.1.0.590-windows.tar"
set "hit="
if defined QUARTUS_PACKAGE if exist "%QUARTUS_PACKAGE%" set "hit=%QUARTUS_PACKAGE%"
if defined hit goto found
for %%D in ("%~dp0local" "%~dp0" "%~dp0.." "%USERPROFILE%\Downloads" "%USERPROFILE%\Desktop" "D:\Download" "E:\Download" "D:\" "E:\" "F:\" "G:\" "C:\") do (
  if exist "%%~fD\%pkg%" (
    for %%P in ("%%~fD\%pkg%") do set "hit=%%~fP"
    goto found
  )
  if exist "%%~fD\%tarball%" (
    for %%P in ("%%~fD\%tarball%") do set "hit=%%~fP"
    goto found
  )
  if exist "%%~fD\setup.bat" if exist "%%~fD\components\QuartusLiteSetup-17.1.0.590-windows.exe" (
    for %%P in ("%%~fD\setup.bat") do set "hit=%%~fP"
    goto found
  )
)
echo No installer found. Open index.html and select the software download link.
echo Put "%pkg%" or "%tarball%" in the local subfolder
echo or set QUARTUS_PACKAGE to the installer path. See README.md in this folder.
if /I not "%~1"=="--check" pause
exit /b 1

:found
echo Found "%hit%"
if /I "%~1"=="--check" exit /b 0
echo Opening Explorer. No installer will be run.
explorer.exe /select,"%hit%"
exit /b 0
