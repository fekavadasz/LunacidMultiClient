@echo off
cd /d "%~dp0"
:again
rem The game's client brings the newest server program. If it's beside this folder and newer, it's taken from there. Settings, scripts and data stay.
for %%f in (exe dll config) do xcopy /d /y /q "..\BepInEx\server-program\*.%%f" . >nul 2>nul
LunacidServer.exe --comes-back %*
if %errorlevel%==3 goto again
pause
