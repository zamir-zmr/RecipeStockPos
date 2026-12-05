@echo off
REM ASH BAKES - open app MAXIMIZED / FULL SCREEN on Windows 7 / 8 / 10 / 11
REM First run asks for the app link once and remembers it in ash_url.txt (same folder).
setlocal
cd /d "%~dp0"
if not exist ash_url.txt (
  set /p APPURL=Paste your ASH BAKES app link and press Enter: 
  >ash_url.txt echo %APPURL%
)
set /p APPURL=<ash_url.txt
set "BR="
for %%P in ("%ProgramFiles%\Google\Chrome\Application\chrome.exe" "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" "%LocalAppData%\Google\Chrome\Application\chrome.exe" "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe") do (
  if exist %%P if not defined BR set "BR=%%~P"
)
if defined BR (
  start "" "%BR%" --start-maximized --app="%APPURL%"
) else (
  start "" "%APPURL%"
)
endlocal
