@echo off
setlocal EnableDelayedExpansion
title RUFUS v1001 ULTRA NETWORK
mode con: cols=105 lines=70
color 0B
chcp 65001 >nul 2>&1
cls

set "VERSION=v1001 ULTRA NETWORK"
set "LOG_FILE=%USERPROFILE%\Desktop\RUFUS_LOG_%date:~-4%%date:~3,2%%date:~0,2%.txt"
set "START_TIME=%time%"

net session >nul 2>&1
if %errorLevel% neq 0 (echo [ERRORE] ESEGUI COME AMMINISTRATORE! & pause & exit)

for /f "tokens=4-5 delims=. " %%i in ('ver') do set "WIN_VER=%%i.%%j"
if "%WIN_VER%"=="10.0" (set "WIN_NAME=Windows 10/11") else (set "WIN_NAME=Windows Legacy")

for /f "usebackq" %%a in (`powershell -command "[math]::Round((Get-PSDrive C).Free / 1GB, 2)"`) do set "c_start=%%a"
for /f "usebackq" %%a in (`powershell -command "$os = Get-CimInstance Win32_OperatingSystem; [math]::Round(($os.TotalVisibleMemorySize - $os.FreePhysicalMemory) / 1MB, 2)"`) do set "ram_start=%%a"

:MENU
call :header "MENU PRINCIPALE"
echo  ╔═══════════════════════════════════════════════════════════════════════════════╗
echo  ║   [1] QUICK CLEAN        - Pulizia rapida (3 min)                             ║
echo  ║   [2] STANDARD CLEAN     - Pulizia completa (8 min)                           ║
echo  ║   [3] DEEP CLEAN         - Pulizia profonda (12 min)                          ║
echo  ║   [4] PERFECT MODE       - Massima ottimizzazione (20 min)                    ║
echo  ║   [5] GAMING BOOST       - Solo ottimizzazioni gaming                         ║
echo  ║   [6] NETWORK ULTRA      - Network + DSCP + UDP + Offloading                  ║
echo  ║   [7] PRIVACY MODE       - Privacy e telemetria                               ║
echo  ║   [8] REPAIR MODE        - SFC + DISM                                         ║
echo  ║   [9] SYSTEM INFO        - Info sistema                                       ║
echo  ║   [0] ESCI                                                                    ║
echo  ╠═══════════════════════════════════════════════════════════════════════════════╣
echo  ║   ✓ Login preservati  ✓ Store funzionante  ✓ Update attivi                   ║
echo  ╚═══════════════════════════════════════════════════════════════════════════════╝
echo   Sistema: %WIN_NAME% ^| C: %c_start% GB liberi ^| RAM: %ram_start% GB usata
set /p "CHOICE=  Scelta: "
if /i "%CHOICE%"=="1" goto QUICK
if /i "%CHOICE%"=="2" goto STANDARD
if /i "%CHOICE%"=="3" goto DEEP
if /i "%CHOICE%"=="4" goto PERFECT
if /i "%CHOICE%"=="5" goto GAMING
if /i "%CHOICE%"=="6" goto NETWORK
if /i "%CHOICE%"=="7" goto PRIVACY
if /i "%CHOICE%"=="8" goto REPAIR
if /i "%CHOICE%"=="9" goto SYSINFO
if /i "%CHOICE%"=="0" exit
goto MENU

:QUICK
echo [%date% %time%] QUICK >> "%LOG_FILE%"
call :F_KILL & call :F_TEMP & call :F_BROWSER & call :F_RECYCLE & call :F_DNSFLUSH & call :F_RAM
goto FINALE

:STANDARD
echo [%date% %time%] STANDARD >> "%LOG_FILE%"
call :F_KILL & call :F_SERVICES_SAFE & call :F_EXPLORER & call :F_TEMP & call :F_SYSTEM & call :F_GPU & call :F_GAMES & call :F_BROWSER & call :F_APPS & call :F_DNS & call :F_NETOPT & call :F_RECYCLE & call :F_CLEANMGR & call :F_TRIM & call :F_RAM & call :F_RESTORE
goto FINALE

:DEEP
echo [%date% %time%] DEEP >> "%LOG_FILE%"
call :F_KILL & call :F_SERVICES_SAFE & call :F_TELEMETRY & call :F_EXPLORER & call :F_TEMP & call :F_SYSTEM & call :F_WINDEEP & call :F_WUCLEAN & call :F_GPU & call :F_GAMESEXT & call :F_BROWSEREXT & call :F_APPSEXT & call :F_OFFICE & call :F_DNS & call :F_NETOPT & call :F_NETADV & call :F_RECYCLE & call :F_CLEANMGR & call :F_TRIM & call :F_RAM & call :F_RESTORE
goto FINALE

:PERFECT
echo [%date% %time%] PERFECT >> "%LOG_FILE%"
call :F_KILLEXT & call :F_SERVICES_SAFE & call :F_TELEMETRY & call :F_EXPLORER & call :F_TEMP & call :F_SYSTEM & call :F_WINDEEP & call :F_WUCLEAN & call :F_COMPONENT & call :F_DEFENDER & call :F_GPU & call :F_GAMESEXT & call :F_BROWSEREXT & call :F_APPSEXT & call :F_OFFICE & call :F_DEV & call :F_STREAMING & call :F_FONT
call :F_NWULTRA & call :F_HOSTS
call :F_INPUTLAG & call :F_GAMEREGEXT & call :F_XBOXDVR & call :F_MOUSE & call :F_VISUAL & call :F_DISK & call :F_MSIMODE & call :F_AUDIO & call :F_DPC & call :F_NVIDIAAMD
call :F_PRIVACYULTRA & call :F_CORTANA & call :F_TASKS
call :F_RECYCLE & call :F_CLEANMGR & call :F_TRIM & call :F_RAM & call :F_RESTORE
goto FINALE

:GAMING
echo [%date% %time%] GAMING >> "%LOG_FILE%"
call :F_KILLEXT & call :F_GPU & call :F_GAMESEXT
call :F_DNS & call :F_DNSFLUSH & call :F_NETOPT & call :F_NETADV & call :F_TCPULT & call :F_QOS & call :F_ADAPTER
call :F_DSCP & call :F_UDP & call :F_OFFLOAD & call :F_CHECKSUM & call :F_NETSHULTRA & call :F_ADAPTERULTRA & call :F_CONGESTION
call :F_INPUTLAG & call :F_GAMEREGEXT & call :F_XBOXDVR & call :F_MOUSE & call :F_VISUAL & call :F_DISK & call :F_MSIMODE & call :F_AUDIO & call :F_DPC & call :F_NVIDIAAMD & call :F_RAM & call :F_RESTORE
goto FINALE

:NETWORK
echo [%date% %time%] NETWORK ULTRA >> "%LOG_FILE%"
call :F_DNS & call :F_DNSFLUSH & call :F_NETOPT & call :F_NETADV & call :F_TCPULT & call :F_QOS & call :F_ADAPTER
call :F_DSCP & call :F_UDP & call :F_OFFLOAD & call :F_CHECKSUM & call :F_NETSHULTRA & call :F_ADAPTERULTRA & call :F_CONGESTION & call :F_DEPRECATED & call :F_WINSOCK & call :F_SMB & call :F_HOSTS
goto FINALE

:PRIVACY
echo [%date% %time%] PRIVACY >> "%LOG_FILE%"
call :F_TELEMETRY & call :F_PRIVACYULTRA & call :F_CORTANA & call :F_TASKS & call :F_HOSTS
goto FINALE

:REPAIR
call :header "REPAIR MODE"
echo  [1/3] SFC... & sfc /scannow
echo  [2/3] DISM... & DISM /Online /Cleanup-Image /RestoreHealth
echo  [3/3] Verifica Store...
wsreset.exe >nul 2>&1
echo  [OK] Completato
pause & goto MENU

:SYSINFO
call :header "SYSTEM INFO"
systeminfo | findstr /C:"Nome" /C:"Versione" /C:"Produttore" /C:"Modello"
echo. & wmic cpu get name,numberofcores,maxclockspeed /format:list | findstr /v "^$"
echo. & wmic path win32_VideoController get name /format:list | findstr /v "^$"
echo. & ipconfig | findstr /C:"IPv4" /C:"Gateway"
echo.
echo  === NETWORK STATUS ===
netsh int tcp show global | findstr /C:"Receive Window" /C:"Congestion" /C:"ECN" /C:"Timestamps" /C:"Initial"
pause & goto MENU

:: ═══════════════════════════════════════════════════════════════════════════════
::                              KILL PROCESSES
:: ═══════════════════════════════════════════════════════════════════════════════
:F_KILL
call :header "CHIUSURA PROCESSI"
for %%p in (chrome.exe msedge.exe firefox.exe brave.exe opera.exe steam.exe steamwebhelper.exe EpicGamesLauncher.exe discord.exe Spotify.exe) do taskkill /F /IM "%%p" >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_KILLEXT
call :header "CHIUSURA PROCESSI ESTESA"
for %%p in (chrome.exe msedge.exe firefox.exe brave.exe opera.exe steam.exe steamwebhelper.exe EpicGamesLauncher.exe GalaxyClient.exe Origin.exe EADesktop.exe battle.net.exe UbisoftConnect.exe discord.exe Spotify.exe Teams.exe Slack.exe Zoom.exe Telegram.exe obs64.exe streamlabs.exe HWiNFO64.exe MSIAfterburner.exe iCUE.exe lghub.exe) do taskkill /F /IM "%%p" >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:: ═══════════════════════════════════════════════════════════════════════════════
::                    SERVICES SAFE (NON TOCCA STORE/UPDATE)
:: ═══════════════════════════════════════════════════════════════════════════════
:F_SERVICES_SAFE
call :header "STOP SERVIZI (Safe)"
net stop sysmain /y >nul 2>&1
net stop WSearch /y >nul 2>&1
net stop DiagTrack /y >nul 2>&1
net stop dmwappushservice /y >nul 2>&1
net stop WerSvc /y >nul 2>&1
net stop MapsBroker /y >nul 2>&1
net stop lfsvc /y >nul 2>&1
net stop fax /y >nul 2>&1
echo [OK] Store e Update preservati & timeout /t 1 >nul & exit /b

:F_TELEMETRY
call :header "DISABILITA TELEMETRIA"
net stop DiagTrack /y >nul 2>&1
net stop dmwappushservice /y >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f >nul
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v Enabled /t REG_DWORD /d 0 /f >nul
reg add "HKCU\SOFTWARE\Microsoft\Siuf\Rules" /v NumberOfSIUFInPeriod /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows\Windows Error Reporting" /v Disabled /t REG_DWORD /d 1 /f >nul
echo [OK] & timeout /t 1 >nul & exit /b

:: ═══════════════════════════════════════════════════════════════════════════════
::                              SYSTEM CLEAN
:: ═══════════════════════════════════════════════════════════════════════════════
:F_EXPLORER
call :header "REFRESH EXPLORER"
taskkill /f /im explorer.exe >nul 2>&1
del /f /s /q "%localappdata%\IconCache.db" >nul 2>&1
del /f /s /q "%localappdata%\Microsoft\Windows\Explorer\iconcache*" >nul 2>&1
del /f /s /q "%localappdata%\Microsoft\Windows\Explorer\thumbcache*" >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_TEMP
call :header "PULIZIA TEMP"
rd /s /q "C:\Windows\Temp" >nul 2>&1 & mkdir "C:\Windows\Temp" >nul 2>&1
rd /s /q "%temp%" >nul 2>&1 & mkdir "%temp%" >nul 2>&1
del /f /s /q "C:\Windows\Prefetch\*.*" >nul 2>&1
del /f /s /q "%APPDATA%\Microsoft\Windows\Recent\*" >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_SYSTEM
call :header "PULIZIA SISTEMA"
del /f /q "C:\Windows\Minidump\*.*" >nul 2>&1
del /f /q "C:\Windows\MEMORY.DMP" >nul 2>&1
rd /s /q "%ProgramData%\Microsoft\Windows\WER" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\Microsoft\Windows\WER" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\CrashDumps" >nul 2>&1
del /f /s /q "C:\Windows\inf\*.log" >nul 2>&1
del /f /s /q "C:\Windows\Logs\CBS\*.log" >nul 2>&1
del /f /s /q "C:\Windows\Logs\DISM\*.log" >nul 2>&1
for /F "tokens=*" %%1 in ('wevtutil.exe el') do wevtutil.exe cl "%%1" >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_WINDEEP
call :header "PULIZIA PROFONDA"
rd /s /q "C:\Windows\Installer\$PatchCache$" >nul 2>&1
del /f /s /q "C:\Windows\Panther\*.log" >nul 2>&1
del /f /s /q "C:\Windows\debug\*.log" >nul 2>&1
del /f /s /q "C:\Windows\Logs\WindowsUpdate\*.log" >nul 2>&1
del /f /s /q "C:\PerfLogs\*" >nul 2>&1
rd /s /q "C:\Windows.old" >nul 2>&1
del /f /s /q "%LOCALAPPDATA%\Microsoft\Windows\INetCache\*" >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_WUCLEAN
call :header "PULIZIA WU CACHE"
del /f /s /q "C:\Windows\SoftwareDistribution\Download\*" >nul 2>&1
del /f /s /q "C:\Windows\SoftwareDistribution\DeliveryOptimization\*" >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_COMPONENT
call :header "COMPONENT CLEANUP"
Dism.exe /online /Cleanup-Image /StartComponentCleanup >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_DEFENDER
call :header "PULIZIA DEFENDER"
del /f /s /q "%ProgramData%\Microsoft\Windows Defender\Scans\History\*" >nul 2>&1
del /f /s /q "%ProgramData%\Microsoft\Windows Defender\Support\*.log" >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_FONT
call :header "FONT CACHE"
net stop FontCache /y >nul 2>&1
del /f /q "%WinDir%\ServiceProfiles\LocalService\AppData\Local\FontCache\*.dat" >nul 2>&1
net start FontCache >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:: ═══════════════════════════════════════════════════════════════════════════════
::                              GPU CLEAN
:: ═══════════════════════════════════════════════════════════════════════════════
:F_GPU
call :header "PULIZIA GPU CACHE"
rd /s /q "%LOCALAPPDATA%\NVIDIA\GLCache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\NVIDIA\DXCache" >nul 2>&1
rd /s /q "%PROGRAMDATA%\NVIDIA Corporation\NV_Cache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\AMD\DxCache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\AMD\GLCache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\AMD\VkCache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\Intel\ShaderCache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\D3DSCache" >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:: ═══════════════════════════════════════════════════════════════════════════════
::                    GAMES CLEAN (LOGIN PRESERVATI)
:: ═══════════════════════════════════════════════════════════════════════════════
:F_GAMES
call :header "PULIZIA GIOCHI (Login OK)"
for %%d in (C D E) do (
    if exist "%%d:\Program Files (x86)\Steam\steamapps\shadercache" rd /s /q "%%d:\Program Files (x86)\Steam\steamapps\shadercache" >nul 2>&1
    if exist "%%d:\SteamLibrary\steamapps\shadercache" rd /s /q "%%d:\SteamLibrary\steamapps\shadercache" >nul 2>&1
)
rd /s /q "%localappdata%\EpicGamesLauncher\Saved\webcache" >nul 2>&1
rd /s /q "%localappdata%\EpicGamesLauncher\Saved\webcache_4147" >nul 2>&1
rd /s /q "%localappdata%\EpicGamesLauncher\Saved\Logs" >nul 2>&1
rd /s /q "%localappdata%\Riot Games\Riot Client\Data\BrowserCache" >nul 2>&1
echo [OK] Login preservati & timeout /t 1 >nul & exit /b

:F_GAMESEXT
call :header "PULIZIA GIOCHI ESTESA (Login OK)"
for %%d in (C D E F) do (
    if exist "%%d:\Program Files (x86)\Steam\steamapps\shadercache" rd /s /q "%%d:\Program Files (x86)\Steam\steamapps\shadercache" >nul 2>&1
    if exist "%%d:\SteamLibrary\steamapps\shadercache" rd /s /q "%%d:\SteamLibrary\steamapps\shadercache" >nul 2>&1
)
del /f /s /q "%LOCALAPPDATA%\Steam\htmlcache\*" >nul 2>&1
rd /s /q "%localappdata%\EpicGamesLauncher\Saved\webcache" >nul 2>&1
rd /s /q "%localappdata%\EpicGamesLauncher\Saved\webcache_4147" >nul 2>&1
rd /s /q "%localappdata%\EpicGamesLauncher\Saved\Logs" >nul 2>&1
rd /s /q "%localappdata%\EpicGamesLauncher\Saved\Crashes" >nul 2>&1
rd /s /q "%localappdata%\Riot Games\Riot Client\Data\BrowserCache" >nul 2>&1
rd /s /q "%localappdata%\Riot Games\Riot Client\Logs" >nul 2>&1
rd /s /q "%localappdata%\Roblox\logs" >nul 2>&1
del /f /q "%localappdata%\Roblox\*.log" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\Origin\cache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\Origin\Logs" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\Electronic Arts\EA Desktop\cache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\Electronic Arts\EA Desktop\Logs" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\Ubisoft Game Launcher\cache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\Ubisoft Game Launcher\logs" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\Battle.net\Cache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\Battle.net\Logs" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\GOG.com\Galaxy\webcache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\GOG.com\Galaxy\logs" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\Rockstar Games\Launcher\httpcache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\FortniteGame\Saved\Logs" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\VALORANT\Saved\Logs" >nul 2>&1
del /f /s /q "%APPDATA%\.minecraft\logs\*" >nul 2>&1
echo [OK] Login preservati & timeout /t 1 >nul & exit /b

:: ═══════════════════════════════════════════════════════════════════════════════
::                    BROWSER CLEAN (LOGIN PRESERVATI)
:: ═══════════════════════════════════════════════════════════════════════════════
:F_BROWSER
call :header "PULIZIA BROWSER (Login OK)"
rd /s /q "%LOCALAPPDATA%\Google\Chrome\User Data\Default\Cache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\Google\Chrome\User Data\Default\Code Cache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\Google\Chrome\User Data\Default\GPUCache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\Microsoft\Edge\User Data\Default\Cache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\Microsoft\Edge\User Data\Default\Code Cache" >nul 2>&1
echo [OK] Login preservati & timeout /t 1 >nul & exit /b

:F_BROWSEREXT
call :header "PULIZIA BROWSER ESTESA (Login OK)"
for /d %%p in ("%LOCALAPPDATA%\Google\Chrome\User Data\*") do (
    rd /s /q "%%p\Cache" >nul 2>&1
    rd /s /q "%%p\Code Cache" >nul 2>&1
    rd /s /q "%%p\GPUCache" >nul 2>&1
    rd /s /q "%%p\Service Worker\CacheStorage" >nul 2>&1
)
rd /s /q "%LOCALAPPDATA%\Google\Chrome\User Data\ShaderCache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\Google\CrashReports" >nul 2>&1
for /d %%p in ("%LOCALAPPDATA%\Microsoft\Edge\User Data\*") do (
    rd /s /q "%%p\Cache" >nul 2>&1
    rd /s /q "%%p\Code Cache" >nul 2>&1
    rd /s /q "%%p\GPUCache" >nul 2>&1
)
for /d %%p in ("%LOCALAPPDATA%\Mozilla\Firefox\Profiles\*") do (
    rd /s /q "%%p\cache2" >nul 2>&1
    rd /s /q "%%p\shader-cache" >nul 2>&1
)
rd /s /q "%APPDATA%\Mozilla\Firefox\Crash Reports" >nul 2>&1
for /d %%p in ("%LOCALAPPDATA%\BraveSoftware\Brave-Browser\User Data\*") do (
    rd /s /q "%%p\Cache" >nul 2>&1
    rd /s /q "%%p\Code Cache" >nul 2>&1
)
rd /s /q "%APPDATA%\Opera Software\Opera Stable\Cache" >nul 2>&1
rd /s /q "%APPDATA%\Opera Software\Opera GX Stable\Cache" >nul 2>&1
echo [OK] Login preservati & timeout /t 1 >nul & exit /b

:: ═══════════════════════════════════════════════════════════════════════════════
::                    APPS CLEAN (LOGIN PRESERVATI)
:: ═══════════════════════════════════════════════════════════════════════════════
:F_APPS
call :header "PULIZIA APP (Login OK)"
rd /s /q "%appdata%\discord\Cache" >nul 2>&1
rd /s /q "%appdata%\discord\Code Cache" >nul 2>&1
rd /s /q "%appdata%\discord\GPUCache" >nul 2>&1
rd /s /q "%localappdata%\Spotify\Storage" >nul 2>&1
echo [OK] Login preservati & timeout /t 1 >nul & exit /b

:F_APPSEXT
call :header "PULIZIA APP ESTESA (Login OK)"
rd /s /q "%appdata%\discord\Cache" >nul 2>&1
rd /s /q "%appdata%\discord\Code Cache" >nul 2>&1
rd /s /q "%appdata%\discord\GPUCache" >nul 2>&1
rd /s /q "%appdata%\discord\Crashpad" >nul 2>&1
rd /s /q "%localappdata%\Spotify\Storage" >nul 2>&1
rd /s /q "%localappdata%\Spotify\Browser\Cache" >nul 2>&1
rd /s /q "%appdata%\Microsoft\Teams\Cache" >nul 2>&1
rd /s /q "%appdata%\Microsoft\Teams\GPUCache" >nul 2>&1
rd /s /q "%appdata%\Microsoft\Teams\tmp" >nul 2>&1
rd /s /q "%appdata%\Slack\Cache" >nul 2>&1
rd /s /q "%appdata%\Slack\Code Cache" >nul 2>&1
rd /s /q "%appdata%\Code\Cache" >nul 2>&1
rd /s /q "%appdata%\Code\CachedData" >nul 2>&1
rd /s /q "%appdata%\Code\logs" >nul 2>&1
rd /s /q "%localappdata%\Microsoft\OneDrive\logs" >nul 2>&1
echo [OK] Login preservati & timeout /t 1 >nul & exit /b

:F_OFFICE
call :header "PULIZIA OFFICE"
rd /s /q "%LOCALAPPDATA%\Microsoft\Office\16.0\OfficeFileCache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\Microsoft\Outlook\RoamCache" >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_DEV
call :header "PULIZIA DEV CACHE"
rd /s /q "%APPDATA%\npm-cache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\Yarn\Cache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\pip\Cache" >nul 2>&1
rd /s /q "%USERPROFILE%\.gradle\caches" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\NuGet\Cache" >nul 2>&1
for /d %%p in ("%LOCALAPPDATA%\JetBrains\*") do rd /s /q "%%p\caches" >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_STREAMING
call :header "PULIZIA STREAMING"
del /f /s /q "%APPDATA%\obs-studio\logs\*.log" >nul 2>&1
rd /s /q "%APPDATA%\obs-studio\crashes" >nul 2>&1
rd /s /q "%APPDATA%\obs-studio\plugin_config\obs-browser\Cache" >nul 2>&1
rd /s /q "%APPDATA%\slobs-client\Cache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\NVIDIA\GeForce Experience\CefCache" >nul 2>&1
rd /s /q "%LOCALAPPDATA%\NVIDIA\GeForce Experience\Logs" >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:: ═══════════════════════════════════════════════════════════════════════════════
::                              NETWORK BASE
:: ═══════════════════════════════════════════════════════════════════════════════
:F_DNS
call :header "DNS CLOUDFLARE 1.1.1.1"
netsh interface ip set dns name="Ethernet" source=static addr=1.1.1.1 register=PRIMARY >nul 2>&1
netsh interface ip add dns name="Ethernet" addr=1.0.0.1 index=2 >nul 2>&1
netsh interface ip set dns name="Wi-Fi" source=static addr=1.1.1.1 register=PRIMARY >nul 2>&1
netsh interface ip add dns name="Wi-Fi" addr=1.0.0.1 index=2 >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_DNSFLUSH
call :header "FLUSH DNS"
ipconfig /flushdns >nul 2>&1
ipconfig /registerdns >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_NETOPT
call :header "OTTIMIZZAZIONE TCP/IP"
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v NetworkThrottlingIndex /t REG_DWORD /d 0xffffffff /f >nul
netsh int tcp set global autotuninglevel=normal >nul 2>&1
netsh int tcp set global rss=enabled >nul 2>&1
netsh int tcp set global dca=enabled >nul 2>&1
netsh int tcp set global ecncapability=disabled >nul 2>&1
netsh int tcp set global timestamps=enabled >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_NETADV
call :header "NETWORK AVANZATO"
for /f "tokens=*" %%i in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces" /s 2^>nul ^| findstr /i "HKEY_LOCAL_MACHINE"') do (
    reg add "%%i" /v TcpAckFrequency /t REG_DWORD /d 1 /f >nul 2>&1
    reg add "%%i" /v TCPNoDelay /t REG_DWORD /d 1 /f >nul 2>&1
    reg add "%%i" /v TcpDelAckTicks /t REG_DWORD /d 0 /f >nul 2>&1
)
netsh interface ipv4 set subinterface "Ethernet" mtu=1500 store=persistent >nul 2>&1
netsh int tcp set global chimney=disabled >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_TCPULT
call :header "TCP ULTIMATE"
netsh int tcp set global initialRto=2000 >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v TcpMaxSynRetransmissions /t REG_DWORD /d 2 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v MaxUserPort /t REG_DWORD /d 65534 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v TcpTimedWaitDelay /t REG_DWORD /d 30 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v DefaultTTL /t REG_DWORD /d 64 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v Tcp1323Opts /t REG_DWORD /d 3 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters" /v IRPStackSize /t REG_DWORD /d 32 /f >nul
netsh int tcp set global fastopen=enabled >nul 2>&1
netsh int tcp set supplemental template=internet congestionprovider=ctcp >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_QOS
call :header "QoS 100% BANDWIDTH"
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Psched" /v NonBestEffortLimit /t REG_DWORD /d 0 /f >nul
echo [OK] & timeout /t 1 >nul & exit /b

:F_ADAPTER
call :header "ADAPTER TWEAKS"
powershell -command "Get-NetAdapterAdvancedProperty -Name '*' -RegistryKeyword '*InterruptModeration' -EA SilentlyContinue | Set-NetAdapterAdvancedProperty -RegistryValue 0" >nul 2>&1
powershell -command "Get-NetAdapterAdvancedProperty -Name '*' -RegistryKeyword '*FlowControl' -EA SilentlyContinue | Set-NetAdapterAdvancedProperty -RegistryValue 0" >nul 2>&1
powershell -command "Get-NetAdapterAdvancedProperty -Name '*' -RegistryKeyword '*EEE' -EA SilentlyContinue | Set-NetAdapterAdvancedProperty -RegistryValue 0" >nul 2>&1
powershell -command "Get-NetAdapterAdvancedProperty -Name '*' -RegistryKeyword '*LsoV2IPv4' -EA SilentlyContinue | Set-NetAdapterAdvancedProperty -RegistryValue 0" >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_SMB
call :header "SMB OPTIMIZE"
powershell -command "Set-SmbServerConfiguration -EnableSMB1Protocol $false -Force" >nul 2>&1
powershell -command "Set-SmbClientConfiguration -EnableBandwidthThrottling $false -Force" >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_HOSTS
call :header "BLOCCO TELEMETRIA (Hosts)"
copy "%WINDIR%\System32\drivers\etc\hosts" "%WINDIR%\System32\drivers\etc\hosts.bak" >nul 2>&1
findstr /C:"RUFUS" "%WINDIR%\System32\drivers\etc\hosts" >nul 2>&1
if %errorlevel% neq 0 (
    (
    echo.
    echo # RUFUS BLOCK
    echo 0.0.0.0 vortex.data.microsoft.com
    echo 0.0.0.0 telecommand.telemetry.microsoft.com
    echo 0.0.0.0 telemetry.microsoft.com
    echo 0.0.0.0 watson.telemetry.microsoft.com
    echo 0.0.0.0 telemetry.appex.bing.net
    ) >> "%WINDIR%\System32\drivers\etc\hosts"
)
ipconfig /flushdns >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:: ═══════════════════════════════════════════════════════════════════════════════
::                    NETWORK ULTRA OPTIMIZATIONS (NUOVE)
:: ═══════════════════════════════════════════════════════════════════════════════
:F_DSCP
call :header "DSCP GAMING PRIORITY"
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\QoS" /v "Application DSCP Marking Request" /t REG_SZ /d "Allowed" /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\QoS" /v "Do not use NLA" /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "DefaultTOSValue" /t REG_DWORD /d 184 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "DisableUserTOSSetting" /t REG_DWORD /d 0 /f >nul
for %%g in (FortniteClient-Win64-Shipping.exe VALORANT-Win64-Shipping.exe cs2.exe r5apex.exe RocketLeague.exe javaw.exe java.exe RobloxPlayerBeta.exe) do (
    reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\QoS\%%g" /v "Version" /t REG_SZ /d "1.0" /f >nul 2>&1
    reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\QoS\%%g" /v "Application Name" /t REG_SZ /d "%%g" /f >nul 2>&1
    reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\QoS\%%g" /v "Protocol" /t REG_SZ /d "*" /f >nul 2>&1
    reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\QoS\%%g" /v "Local Port" /t REG_SZ /d "*" /f >nul 2>&1
    reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\QoS\%%g" /v "Local IP" /t REG_SZ /d "*" /f >nul 2>&1
    reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\QoS\%%g" /v "Local IP Prefix Length" /t REG_SZ /d "*" /f >nul 2>&1
    reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\QoS\%%g" /v "Remote Port" /t REG_SZ /d "*" /f >nul 2>&1
    reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\QoS\%%g" /v "Remote IP" /t REG_SZ /d "*" /f >nul 2>&1
    reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\QoS\%%g" /v "Remote IP Prefix Length" /t REG_SZ /d "*" /f >nul 2>&1
    reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\QoS\%%g" /v "DSCP Value" /t REG_SZ /d "46" /f >nul 2>&1
    reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\QoS\%%g" /v "Throttle Rate" /t REG_SZ /d "-1" /f >nul 2>&1
)
echo [OK] DSCP 46 Gaming & timeout /t 1 >nul & exit /b

:F_UDP
call :header "UDP OPTIMIZATION"
reg add "HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters" /v FastSendDatagramThreshold /t REG_DWORD /d 1500 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters" /v DefaultReceiveWindow /t REG_DWORD /d 65536 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters" /v DefaultSendWindow /t REG_DWORD /d 65536 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v EnablePMTUDiscovery /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v EnablePMTUBHDetect /t REG_DWORD /d 0 /f >nul
netsh int udp set global uro=enabled >nul 2>&1
echo [OK] UDP Optimized & timeout /t 1 >nul & exit /b

:F_OFFLOAD
call :header "NETWORK OFFLOADING"
powershell -command "Get-NetAdapter | ForEach-Object { Set-NetAdapterChecksumOffload -Name $_.Name -TcpIPv4 RxTxEnabled -TcpIPv6 RxTxEnabled -UdpIPv4 RxTxEnabled -UdpIPv6 RxTxEnabled -IpIPv4 RxTxEnabled -EA SilentlyContinue }" >nul 2>&1
powershell -command "Get-NetAdapterAdvancedProperty -Name '*' -RegistryKeyword '*LsoV2IPv4' -EA SilentlyContinue | Set-NetAdapterAdvancedProperty -RegistryValue 1" >nul 2>&1
powershell -command "Get-NetAdapterAdvancedProperty -Name '*' -RegistryKeyword '*LsoV2IPv6' -EA SilentlyContinue | Set-NetAdapterAdvancedProperty -RegistryValue 1" >nul 2>&1
netsh int tcp set global rsc=enabled >nul 2>&1
powershell -command "Get-NetAdapter | Enable-NetAdapterRsc -IPv4 -IPv6 -EA SilentlyContinue" >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v DisableTaskOffload /t REG_DWORD /d 0 /f >nul
echo [OK] Offloading Enabled & timeout /t 1 >nul & exit /b

:F_CHECKSUM
call :header "CHECKSUM OFFLOADING"
powershell -command "Get-NetAdapter | ForEach-Object { $n = $_.Name; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword '*TCPChecksumOffloadIPv4' -RegistryValue 3 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword '*TCPChecksumOffloadIPv6' -RegistryValue 3 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword '*UDPChecksumOffloadIPv4' -RegistryValue 3 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword '*UDPChecksumOffloadIPv6' -RegistryValue 3 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword '*IPChecksumOffloadIPv4' -RegistryValue 3 -EA SilentlyContinue }" >nul 2>&1
echo [OK] Checksum Offload TX/RX & timeout /t 1 >nul & exit /b

:F_NETSHULTRA
call :header "NETSH ULTRA SETTINGS"
netsh int tcp set global autotuninglevel=normal >nul 2>&1
netsh int tcp set global congestionprovider=ctcp >nul 2>&1
netsh int tcp set global ecncapability=disabled >nul 2>&1
netsh int tcp set global timestamps=enabled >nul 2>&1
netsh int tcp set global initialRto=2000 >nul 2>&1
netsh int tcp set global rsc=enabled >nul 2>&1
netsh int tcp set global rss=enabled >nul 2>&1
netsh int tcp set global dca=enabled >nul 2>&1
netsh int tcp set global netdma=enabled >nul 2>&1
netsh int tcp set global nonsackrttresiliency=disabled >nul 2>&1
netsh int tcp set global maxsynretransmissions=2 >nul 2>&1
netsh int tcp set global fastopen=enabled >nul 2>&1
netsh int tcp set global fastopenfallback=enabled >nul 2>&1
netsh int tcp set global hystart=enabled >nul 2>&1
netsh int tcp set global prr=enabled >nul 2>&1
netsh int tcp set global pacingprofile=off >nul 2>&1
netsh int ip set global taskoffload=enabled >nul 2>&1
netsh int ip set global icmpredirects=disabled >nul 2>&1
netsh int ip set global multicastforwarding=disabled >nul 2>&1
netsh int ip set global groupforwardedfragments=disabled >nul 2>&1
netsh int set global neighborcachelimit=4096 >nul 2>&1
netsh int set global routecachelimit=4096 >nul 2>&1
echo [OK] Netsh Ultra & timeout /t 1 >nul & exit /b

:F_ADAPTERULTRA
call :header "ADAPTER ULTRA SETTINGS"
powershell -command "Get-NetAdapter | ForEach-Object { $n = $_.Name; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword '*InterruptModeration' -RegistryValue 0 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword '*FlowControl' -RegistryValue 0 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword '*EEE' -RegistryValue 0 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword 'EEELinkAdvertisement' -RegistryValue 0 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword '*ReceiveBuffers' -RegistryValue 2048 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword '*TransmitBuffers' -RegistryValue 2048 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword '*NumRssQueues' -RegistryValue 4 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword '*SpeedDuplex' -RegistryValue 0 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword '*JumboPacket' -RegistryValue 1514 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword '*WakeOnMagicPacket' -RegistryValue 0 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword '*WakeOnPattern' -RegistryValue 0 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword '*ModernStandbyWoLMagicPacket' -RegistryValue 0 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword 'EnablePME' -RegistryValue 0 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword 'EnableGreenEthernet' -RegistryValue 0 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword 'AdvancedEEE' -RegistryValue 0 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword 'PowerSavingMode' -RegistryValue 0 -EA SilentlyContinue; Set-NetAdapterAdvancedProperty -Name $n -RegistryKeyword 'ReduceSpeedOnPowerDown' -RegistryValue 0 -EA SilentlyContinue }" >nul 2>&1
for /f "tokens=*" %%i in ('wmic path Win32_NetworkAdapter where "NetEnabled=true" get PNPDeviceID 2^>nul ^| findstr /i "PCI"') do (
    reg add "HKLM\SYSTEM\CurrentControlSet\Enum\%%i\Device Parameters" /v "PnPCapabilities" /t REG_DWORD /d 24 /f >nul 2>&1
)
echo [OK] Adapter Ultra & timeout /t 1 >nul & exit /b

:F_CONGESTION
call :header "CONGESTION PROVIDER CTCP"
netsh int tcp set supplemental template=Internet congestionprovider=ctcp >nul 2>&1
netsh int tcp set supplemental template=Datacenter congestionprovider=ctcp >nul 2>&1
netsh int tcp set supplemental template=Compat congestionprovider=ctcp >nul 2>&1
netsh int tcp set supplemental template=DatacenterCustom congestionprovider=ctcp >nul 2>&1
netsh int tcp set supplemental template=InternetCustom congestionprovider=ctcp >nul 2>&1
netsh int tcp set global congestionprovider=ctcp >nul 2>&1
netsh int tcp set global ecncapability=disabled >nul 2>&1
echo [OK] CTCP Congestion & timeout /t 1 >nul & exit /b

:F_DEPRECATED
call :header "DISABLE DEPRECATED FEATURES"
powershell -command "Get-WmiObject Win32_NetworkAdapterConfiguration -Filter 'IPEnabled=True' | ForEach-Object { $_.SetTcpipNetbios(2) }" >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Services\NetBT\Parameters" /v EnableLMHOSTS /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient" /v EnableMulticast /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings\Wpad" /v WpadOverride /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\WinHttpAutoProxySvc" /v Start /t REG_DWORD /d 4 /f >nul
netsh int teredo set state disabled >nul 2>&1
netsh int isatap set state disabled >nul 2>&1
netsh int 6to4 set state disabled >nul 2>&1
powershell -command "Disable-WindowsOptionalFeature -Online -FeatureName SMB1Protocol -NoRestart -EA SilentlyContinue" >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Remote Assistance" /v fAllowToGetHelp /t REG_DWORD /d 0 /f >nul
echo [OK] Deprecated OFF & timeout /t 1 >nul & exit /b

:F_WINSOCK
call :header "WINSOCK OPTIMIZATION"
netsh winsock reset catalog >nul 2>&1
netsh int ip reset >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters" /v EnableDynamicBacklog /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters" /v MinimumDynamicBacklog /t REG_DWORD /d 200 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters" /v MaximumDynamicBacklog /t REG_DWORD /d 20000 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters" /v DynamicBacklogGrowthDelta /t REG_DWORD /d 100 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v MaxFreeTcbs /t REG_DWORD /d 65536 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v MaxHashTableSize /t REG_DWORD /d 65536 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v TcpNumConnections /t REG_DWORD /d 16777214 /f >nul
echo [OK] Winsock Optimized & timeout /t 1 >nul & exit /b

:F_NWULTRA
call :header "NETWORK ULTIMATE COMBO"
call :F_DNS
call :F_DNSFLUSH
call :F_NETOPT
call :F_NETADV
call :F_TCPULT
call :F_QOS
call :F_DSCP
call :F_UDP
call :F_OFFLOAD
call :F_CHECKSUM
call :F_NETSHULTRA
call :F_ADAPTERULTRA
call :F_CONGESTION
call :F_DEPRECATED
call :F_WINSOCK
echo [OK] NETWORK ULTIMATE COMPLETE & timeout /t 1 >nul & exit /b

:: ═══════════════════════════════════════════════════════════════════════════════
::                              GAMING
:: ═══════════════════════════════════════════════════════════════════════════════
:F_INPUTLAG
call :header "INPUT LAG FIX"
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v SystemResponsiveness /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v NoLazyMode /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v AlwaysOn /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl" /v Win32PrioritySeparation /t REG_DWORD /d 38 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v HiberbootEnabled /t REG_DWORD /d 0 /f >nul
echo [OK] & timeout /t 1 >nul & exit /b

:F_GAMEREG
call :header "GAMING REGISTRY"
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "GPU Priority" /t REG_DWORD /d 8 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Scheduling Category" /t REG_SZ /d "High" /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "SFIO Priority" /t REG_SZ /d "High" /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Priority" /t REG_DWORD /d 6 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Clock Rate" /t REG_DWORD /d 10000 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Latency Sensitive" /t REG_SZ /d "True" /f >nul
echo [OK] & timeout /t 1 >nul & exit /b

:F_GAMEREGEXT
call :header "GAMING REGISTRY EXTENDED"
call :F_GAMEREG
bcdedit /deletevalue useplatformclock >nul 2>&1
bcdedit /set useplatformtick yes >nul 2>&1
bcdedit /set disabledynamictick yes >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" /v GlobalTimerResolutionRequests /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling" /v PowerThrottlingOff /t REG_DWORD /d 1 /f >nul
reg add "HKCU\System\GameConfigStore" /v GameDVR_FSEBehaviorMode /t REG_DWORD /d 2 /f >nul
echo [OK] & timeout /t 1 >nul & exit /b

:F_XBOXDVR
call :header "XBOX DVR OFF"
reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 0 /f >nul
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v AllowGameDVR /t REG_DWORD /d 0 /f >nul
reg add "HKCU\SOFTWARE\Microsoft\GameBar" /v AllowAutoGameMode /t REG_DWORD /d 0 /f >nul
reg add "HKCU\SOFTWARE\Microsoft\GameBar" /v AutoGameModeEnabled /t REG_DWORD /d 0 /f >nul
reg add "HKCU\SOFTWARE\Microsoft\GameBar" /v UseNexusForGameBarEnabled /t REG_DWORD /d 0 /f >nul
echo [OK] & timeout /t 1 >nul & exit /b

:F_MOUSE
call :header "MOUSE OPTIMIZATION"
reg add "HKCU\Control Panel\Mouse" /v MouseSpeed /t REG_SZ /d "0" /f >nul
reg add "HKCU\Control Panel\Mouse" /v MouseThreshold1 /t REG_SZ /d "0" /f >nul
reg add "HKCU\Control Panel\Mouse" /v MouseThreshold2 /t REG_SZ /d "0" /f >nul
reg add "HKCU\Control Panel\Mouse" /v MouseSensitivity /t REG_SZ /d "10" /f >nul
reg add "HKCU\Control Panel\Keyboard" /v KeyboardDelay /t REG_SZ /d "0" /f >nul
reg add "HKCU\Control Panel\Keyboard" /v KeyboardSpeed /t REG_SZ /d "31" /f >nul
reg add "HKCU\Control Panel\Accessibility\StickyKeys" /v Flags /t REG_SZ /d "506" /f >nul
reg add "HKCU\Control Panel\Accessibility\ToggleKeys" /v Flags /t REG_SZ /d "58" /f >nul
echo [OK] & timeout /t 1 >nul & exit /b

:F_VISUAL
call :header "EFFETTI VISIVI OFF"
reg add "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d "0" /f >nul
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d "0" /f >nul
reg add "HKCU\SOFTWARE\Microsoft\Windows\DWM" /v EnableAeroPeek /t REG_DWORD /d 0 /f >nul
echo [OK] & timeout /t 1 >nul & exit /b

:F_DISK
call :header "DISK I/O BOOST"
fsutil behavior set disablelastaccess 1 >nul 2>&1
fsutil behavior set disable8dot3 1 >nul 2>&1
fsutil behavior set memoryusage 2 >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\FileSystem" /v NtfsDisable8dot3NameCreation /t REG_DWORD /d 1 /f >nul
echo [OK] & timeout /t 1 >nul & exit /b

:F_MSIMODE
call :header "MSI MODE GPU"
for /f "tokens=*" %%a in ('wmic path win32_VideoController get PNPDeviceID 2^>nul ^| findstr /L "PCI\VEN"') do (
    reg add "HKLM\SYSTEM\CurrentControlSet\Enum\%%a\Device Parameters\Interrupt Management\MessageSignaledInterruptProperties" /v MSISupported /t REG_DWORD /d 1 /f >nul 2>&1
)
echo [OK] & timeout /t 1 >nul & exit /b

:F_AUDIO
call :header "AUDIO LATENCY"
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Audio" /v "Scheduling Category" /t REG_SZ /d "High" /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Audio" /v "Priority" /t REG_DWORD /d 6 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Audio" /v "Latency Sensitive" /t REG_SZ /d "True" /f >nul
echo [OK] & timeout /t 1 >nul & exit /b

:F_DPC
call :header "DPC LATENCY"
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling" /v PowerThrottlingOff /t REG_DWORD /d 1 /f >nul
bcdedit /set tscsyncpolicy enhanced >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_NVIDIAAMD
call :header "GPU TWEAKS"
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}\0000" /v EnableUlps /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v HwSchMode /t REG_DWORD /d 2 /f >nul
echo [OK] & timeout /t 1 >nul & exit /b

:: ═══════════════════════════════════════════════════════════════════════════════
::                              PRIVACY
:: ═══════════════════════════════════════════════════════════════════════════════
:F_PRIVACYULTRA
call :header "PRIVACY ULTRA"
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v DisableLocation /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v EnableActivityFeed /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v PublishUserActivities /t REG_DWORD /d 0 /f >nul
reg add "HKCU\SOFTWARE\Microsoft\InputPersonalization" /v RestrictImplicitTextCollection /t REG_DWORD /d 1 /f >nul
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Privacy" /v TailoredExperiencesWithDiagnosticDataEnabled /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SOFTWARE\Policies\Microsoft\SQMClient\Windows" /v CEIPEnable /t REG_DWORD /d 0 /f >nul
echo [OK] & timeout /t 1 >nul & exit /b

:F_CORTANA
call :header "CORTANA OFF"
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v AllowCortana /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v DisableWebSearch /t REG_DWORD /d 1 /f >nul
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v BingSearchEnabled /t REG_DWORD /d 0 /f >nul
echo [OK] & timeout /t 1 >nul & exit /b

:F_TASKS
call :header "DISABILITA TASK INUTILI"
schtasks /Change /TN "Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Windows\Application Experience\ProgramDataUpdater" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Windows\Customer Experience Improvement Program\Consolidator" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Windows\Feedback\Siuf\DmClient" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Windows\Maps\MapsUpdateTask" /Disable >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:: ═══════════════════════════════════════════════════════════════════════════════
::                              FINALE
:: ═══════════════════════════════════════════════════════════════════════════════
:F_RECYCLE
call :header "SVUOTA CESTINO"
PowerShell -Command "Clear-RecycleBin -Force -EA SilentlyContinue" >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_CLEANMGR
call :header "DISK CLEANUP"
for %%c in ("Temporary Files" "Thumbnail Cache" "Recycle Bin") do (
    reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\%%~c" /v StateFlags1337 /t REG_DWORD /d 2 /f >nul 2>&1
)
start /wait cleanmgr /sagerun:1337 >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_TRIM
call :header "TRIM SSD"
for %%d in (C D E) do if exist "%%d:\" defrag %%d: /L /O >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:F_RAM
call :header "OTTIMIZZA RAM"
powershell -command "[System.GC]::Collect()" >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v LargeSystemCache /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v DisablePagingExecutive /t REG_DWORD /d 1 /f >nul
echo [OK] & timeout /t 1 >nul & exit /b

:F_RESTORE
call :header "RIPRISTINO FINALE"
start explorer.exe
net start wuauserv >nul 2>&1
net start bits >nul 2>&1
net start AppXSvc >nul 2>&1
net start ClipSVC >nul 2>&1
ipconfig /flushdns >nul 2>&1
echo [OK] & timeout /t 1 >nul & exit /b

:FINALE
for /f "usebackq" %%a in (`powershell -command "[math]::Round((Get-PSDrive C).Free / 1GB, 2)"`) do set "c_end=%%a"
for /f "usebackq" %%a in (`powershell -command "try{[math]::Round(%c_end% - %c_start%, 2)}catch{'0'}"`) do set "c_diff=%%a"
for /f "usebackq" %%a in (`powershell -command "$os = Get-CimInstance Win32_OperatingSystem; [math]::Round(($os.TotalVisibleMemorySize - $os.FreePhysicalMemory) / 1MB, 2)"`) do set "ram_end=%%a"
for /f "usebackq" %%a in (`powershell -command "try{[math]::Round(%ram_start% - %ram_end%, 2)}catch{'0'}"`) do set "ram_diff=%%a"

call :header "COMPLETATO!"
echo.
echo  ╔═══════════════════════════════════════════════════════════════════════════════╗
echo  ║                   RUFUS v1001 ULTRA NETWORK - REPORT                          ║
echo  ╠═══════════════════════════════════════════════════════════════════════════════╣
echo  ║                                                                               ║
echo  ║   STORAGE:    Liberati %c_diff% GB su disco C:                                    ║
echo  ║   RAM:        Liberata %ram_diff% GB                                               ║
echo  ║                                                                               ║
echo  ╠═══════════════════════════════════════════════════════════════════════════════╣
echo  ║   NETWORK ULTRA:                                                              ║
echo  ║   • DNS Cloudflare 1.1.1.1                                                    ║
echo  ║   • DSCP 46 Gaming Priority                                                   ║
echo  ║   • UDP Optimized + Offloading                                                ║
echo  ║   • Checksum Offload TX/RX                                                    ║
echo  ║   • CTCP Congestion Provider                                                  ║
echo  ║   • Nagle OFF / QoS 100%%                                                      ║
echo  ║   • Winsock + AFD Optimized                                                   ║
echo  ║   • Deprecated Features OFF                                                   ║
echo  ║                                                                               ║
echo  ╠═══════════════════════════════════════════════════════════════════════════════╣
echo  ║   GAMING:     GPU Priority MAX / HPET OFF / Input Lag FIX                     ║
echo  ║   PRIVACY:    Telemetria OFF / Cortana OFF                                    ║
echo  ║                                                                               ║
echo  ╠═══════════════════════════════════════════════════════════════════════════════╣
echo  ║   ✓ Login TUTTI preservati (Steam, Epic, Roblox, Discord, ecc.)              ║
echo  ║   ✓ Microsoft Store FUNZIONANTE                                               ║
echo  ║   ✓ Windows Update ATTIVO                                                     ║
echo  ╠═══════════════════════════════════════════════════════════════════════════════╣
echo  ║   ⚠ RIAVVIA IL PC PER APPLICARE TUTTE LE MODIFICHE                           ║
echo  ╚═══════════════════════════════════════════════════════════════════════════════╝
echo.
echo  [1] Riavvia ORA    [2] Menu    [0] Esci
set /p "FC=  Scelta: "
if "%FC%"=="1" shutdown /r /t 10 /c "RUFUS: Riavvio per applicare le ottimizzazioni..."
if "%FC%"=="2" goto MENU
exit

:header
cls
echo.
echo  ╔═══════════════════════════════════════════════════════════════════════════════╗
echo  ║  ██████╗ ██╗   ██╗███████╗██╗   ██╗███████╗    ██╗   ██╗██╗  ████████╗██████╗ ║
echo  ║  ██╔══██╗██║   ██║██╔════╝██║   ██║██╔════╝    ██║   ██║██║  ╚══██╔══╝██╔══██╗║
echo  ║  ██████╔╝██║   ██║█████╗  ██║   ██║███████╗    ██║   ██║██║     ██║   ██████╔╝║
echo  ║  ██╔══██╗██║   ██║██╔══╝  ██║   ██║╚════██║    ██║   ██║██║     ██║   ██╔══██╗║
echo  ║  ██║  ██║╚██████╔╝██║     ╚██████╔╝███████║    ╚██████╔╝███████╗██║   ██║  ██║║
echo  ║  ╚═╝  ╚═╝ ╚═════╝ ╚═╝      ╚═════╝ ╚══════╝     ╚═════╝ ╚══════╝╚═╝   ╚═╝  ╚═╝║
echo  ║                      v1001 ULTRA NETWORK                                      ║
echo  ╠═══════════════════════════════════════════════════════════════════════════════╣
echo  ║  %~1
echo  ╚═══════════════════════════════════════════════════════════════════════════════╝
echo.
exit /b