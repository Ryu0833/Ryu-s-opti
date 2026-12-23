@echo Off

if not "%1"=="MAX" (
    start "" /MAX cmd /c "%~f0" MAX
    exit
)
setlocal EnableExtensions EnableDelayedExpansion



echo Ryu Tuto.
pause


goto main

:main
cls
echo rak baghi dir :

echo  1 - Ryu Tweaks
echo  2 - Noise Suppriosn
echo  3 - Ryu Windows 
echo  4 - True Stretched 
echo  5 - SnapRes
echo  6 - Enable HVCI
echo  0 - exit 

echo ================================
set /p choice="Select number: "

if "%choice%"=="0" goto exitmsg1
if "%choice%"=="1" goto tweak
if "%choice%"=="2" goto noise
if "%choice%"=="3" goto wind
if "%choice%"=="4" goto stretched
if "%choice%"=="5" goto snap
if "%choice%"=="6" goto hvc



:hvc
cls

reg add "HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v EnableVirtualizationBasedSecurity /t REG_DWORD /d 1 /f
::reg add "HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v RequirePlatformSecurityFeatures /t REG_DWORD /d 1 /f
::reg add "HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v Locked /t REG_DWORD /d 0 /f

reg add "HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity" /v Enabled /t REG_DWORD /d 1 /f
::reg add "HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity" /v Locked /t REG_DWORD /d 0 /f

goto main

:snap
cls
start https://www.tiktok.com/@ryu_val_/video/7675593033622048021?is_from_webapp=1&sender_device=pc&web_id=7694448479373018631

goto main

:noise
cls
start https://www.tiktok.com/@ryu_val_/video/7696565678723042581?is_from_webapp=1&sender_device=pc&web_id=7694448479373018631

goto main

:wind
cls
start https://drive.google.com/file/d/1ifhc8u-ihu-AMhRjpOQ2u5WabsxMvx9L/view?usp=sharing

goto main


:stretched
cls

start https://www.tiktok.com/@ryu_val_/video/7547283587905654023?is_from_webapp=1&sender_device=pc&web_id=7694448479373018631

goto main

:tweak
cls

start https://youtu.be/6E0KZld5W7c


goto main


:exitmsg
endlocal
cls
echo IDA MAKHDAMLKCH BIEN DIR RESTOR
echo Adrob tala 3la TikTok w matnssach follow
pause 
start https://linktr.ee/Ryu0833

exit


:exitmsg1
endlocal
del /f /s /q "%TEMP%\*" >nul 2>&1

echo echo Deleting temporary folders...

for /d %%D in ("%TEMP%\*") do (
    rd /s /q "%%D" 2>nul
)
cls
echo Adrob tala 3la TikTok w matnssach follow
pause
start https://linktr.ee/Ryu0833


exit
