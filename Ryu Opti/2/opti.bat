@echo Off

if not "%1"=="MAX" (
    start "" /MAX cmd /c "%~f0" MAX
    exit
)
setlocal EnableExtensions EnableDelayedExpansion

 
echo Ryu Optimization for Windows (Dont Forget the Restore Point)
pause


goto main

:main
cls
echo rak baghi dir :
echo  1 - Opti(TWEAK)
echo  2 - Network Opti(TWEAK)
echo  3 - Timer Resolution Script (TWEAK Only Windows 11)
echo  4 - Basic Optimization
echo  0 - exit 

echo ================================
set /p choice="Select number: "

if "%choice%"=="0" goto exitmsg1
if "%choice%"=="1" goto opti0  
if "%choice%"=="2" goto nett0
if "%choice%"=="4" goto Bopti  
if "%choice%"=="3" goto timer11

::Opti#################################################################################################################################################################################################################################
:opti0
cls

REM ; Accounts Tab ( Disable Syncing )
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync" /v "SyncPolicy" /t REG_DWORD /d "5" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Personalization" /v "Enabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\BrowserSettings" /v "Enabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Credentials" /v "Enabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Accessibility" /v "Enabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Windows" /v "Enabled" /t REG_DWORD /d "0" /f

REM ; Ease of Access Tab ( Disable Ease Of Access Features )
Reg.exe add "HKCU\Control Panel\Accessibility\MouseKeys" /v "Flags" /t REG_SZ /d "0" /f
Reg.exe add "HKCU\Control Panel\Accessibility\StickyKeys" /v "Flags" /t REG_SZ /d "0" /f
Reg.exe add "HKCU\Control Panel\Accessibility\Keyboard Response" /v "Flags" /t REG_SZ /d "0" /f
Reg.exe add "HKCU\Control Panel\Accessibility\ToggleKeys" /v "Flags" /t REG_SZ /d "0" /f
REM ; Privacy Tab
REM ; General Tab
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v "Enabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\Control Panel\International\User Profile" /v "HttpAcceptLanguageOptOut" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackProgs" /t REG_DWORD /d "0" /f
REM ; Speech Tab
Reg.exe add "HKCU\SOFTWARE\Microsoft\Speech_OneCore\Settings\OnlineSpeechPrivacy" /v "HasAccepted" /t REG_DWORD /d "0" /f
REM ; Inking & Typing Personalization Tab
Reg.exe add "HKCU\SOFTWARE\Microsoft\Personalization\Settings" /v "AcceptedPrivacyPolicy" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitInkCollection" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\InputPersonalization" /v "RestrictImplicitTextCollection" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\InputPersonalization\TrainedDataStore" /v "HarvestContacts" /t REG_DWORD /d "0" /f
REM ; Diagnostics & Feedback Tab
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack" /v "ShowedToastAtLevel" /t REG_DWORD /d "1" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowDeviceNameInTelemetry" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Privacy" /v "TailoredExperiencesWithDiagnosticDataEnabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Diagnostics\DiagTrack\EventTranscriptKey" /v "EnableEventTranscript" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Siuf\Rules" /v "NumberOfSIUFInPeriod" /t REG_DWORD /d "0" /f
Reg.exe delete "HKCU\SOFTWARE\Microsoft\Siuf\Rules" /v "PeriodInNanoSeconds" /f
REM ; Activity History Tab
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "PublishUserActivities" /t REG_DWORD /d "0" /f
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "UploadUserActivities" /t REG_DWORD /d "0" /f

REM ; Disable Notifications - Location - App Diagnostics - Account Info Access
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userNotificationListener" /v "Value" /t REG_SZ /d "Deny" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location" /v "Value" /t REG_SZ /d "Deny" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appDiagnostics" /v "Value" /t REG_SZ /d "Deny" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation" /v "Value" /t REG_SZ /d "Deny" /f
REM ; Disable Let Unnecessary Apps Run In The Background
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v "BackgroundAppGlobalToggle" /t REG_DWORD /d "0" /f
REM ; Disable Show me suggested content in the settings app.
REM ; Disable Show me the windows welcome experience after updates.
REM ; Disable Show suggestions in start.
REM ; Disable Get fun facts and tips, etc. on lock screen.
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338393Enabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353694Enabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-353696Enabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338387Enabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338389Enabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-310093Enabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-338388Enabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContent-314563Enabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "RotatingLockScreenOverlayEnabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "RotatingLockScreenEnabled" /t REG_DWORD /d "0" /f
REM ; Disable Auto installation of unnecessary bloatware.
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "ContentDeliveryAllowed" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "OemPreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEnabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "PreInstalledAppsEverEnabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SilentInstalledAppsEnabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SoftLandingEnabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SubscribedContentEnabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "FeatureManagementEnabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "SystemPaneSuggestionsEnabled" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v "RemediationRequired" /t REG_DWORD /d "0" /f
Reg.exe delete "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager\Subscriptions" /f
Reg.exe delete "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager\SuggestedApps" /f
REM ; Disable File Explorer Ads (OneDrive, New Features etc.)
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowSyncProviderNotifications" /t REG_DWORD /d "0" /f
REM ; Disable "Get even more out of Windows"
Reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\UserProfileEngagement" /v "ScoobeSystemSettingEnabled" /t REG_DWORD /d "0" /f
REM ; Disable Windows Spotlight Features
REM ; Disable Third Party Suggestions
REM ; Disable More Telemetry Features
Reg.exe add "HKCU\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "ConfigureWindowsSpotlight" /t REG_DWORD /d "2" /f
Reg.exe add "HKCU\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "IncludeEnterpriseSpotlight" /t REG_DWORD /d "0" /f
Reg.exe add "HKCU\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightFeatures" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightWindowsWelcomeExperience" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightOnActionCenter" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsSpotlightOnSettings" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableThirdPartySuggestions" /t REG_DWORD /d "1" /f
Reg.exe add "HKCU\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableTailoredExperiencesWithDiagnosticData" /t REG_DWORD /d "1" /f
REM ; Disable Third Party Suggestions
REM ; Disable app suggestions on start
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableThirdPartySuggestions" /t REG_DWORD /d "1" /f
Reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d "1" /f



:: Microsoft Edge - Debloat
reg add "HKLM\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "CreateDesktopShortcutDefault" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge\ExtensionInstallBlocklist" /v "1" /t REG_SZ /d "ofefcgjbeghpigppfmkologfjadafddi" /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v "PersonalizationReportingEnabled" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v "ShowRecommendationsEnabled" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v "HideFirstRunExperience" /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v "UserFeedbackAllowed" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v "ConfigureDoNotTrack" /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v "AlternateErrorPagesEnabled" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeCollectionsEnabled" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeShoppingAssistantEnabled" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v "MicrosoftEdgeInsiderPromotionEnabled" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v "ShowMicrosoftRewards" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v "WebWidgetAllowed" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v "DiagnosticData" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v "EdgeAssetDeliveryServiceEnabled" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v "WalletDonationEnabled" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v "DefaultBrowserSettingsCampaignEnabled" /t REG_DWORD /d 0 /f


::Telemetry Disable
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v Enabled /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Privacy" /v TailoredExperiencesWithDiagnosticDataEnabled /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Speech_OneCore\Settings\OnlineSpeechPrivacy" /v HasAccepted /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Input\TIPC" /v Enabled /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\InputPersonalization" /v RestrictImplicitInkCollection /t REG_DWORD /d 1 /f
reg add "HKCU\Software\Microsoft\InputPersonalization" /v RestrictImplicitTextCollection /t REG_DWORD /d 1 /f
reg add "HKCU\Software\Microsoft\InputPersonalization\TrainedDataStore" /v HarvestContacts /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsof\Personalization\Settings" /v AcceptedPrivacyPolicy /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v Start_TrackProgs /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v PublishUserActivities /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Siuf\Rules" /v NumberOfSIUFInPeriod /t REG_DWORD /d 0 /f

powershell -NoProfile -ExecutionPolicy Bypass -Command "Set-MpPreference -SubmitSamplesConsent 2 -ErrorAction SilentlyContinue ; Write-Host '[DEFENDER] Disabled Auto Sample Submission.' ; Set-Service -Name diagtrack -StartupType Disabled -ErrorAction SilentlyContinue ; Stop-Service -Name diagtrack -Force -ErrorAction SilentlyContinue ; Write-Host '[SERVICE] Disabled Telemetry service (diagtrack).' ; Set-Service -Name WerSvc -StartupType Disabled -ErrorAction SilentlyContinue ; Stop-Service -Name WerSvc -Force -ErrorAction SilentlyContinue ; Write-Host '[SERVICE] Disabled Windows Error Reporting service (WerSvc).' ; [Environment]::SetEnvironmentVariable('POWERSHELL_TELEMETRY_OPTOUT', '1', 'Machine') ; Write-Host '[ENVIRONMENT] Disabled PowerShell 7 telemetry.' ; Remove-ItemProperty -Path 'HKCU:\Software\Microsoft\Siuf\Rules' -Name 'PeriodInNanoSeconds' -ErrorAction SilentlyContinue ; Write-Host '[REGISTRY] Removed Siuf PeriodInNanoSeconds property.'"


Set-MpPreference -SubmitSamplesConsent 2
Set-Service -Name diagtrack -StartupType Disabled
Set-Service -Name wermgr -StartupType Disabled

::AI disable
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v SettingsPageVisibility /t REG_SZ /d "hide:aicomponents" /f
reg add "HKLM\SOFTWARE\Policies\WindowsNotepad" /v DisableAIFeatures /t REG_DWORD /d 1 /f

powershell -NoProfile -ExecutionPolicy Bypass -Command "$Appx = (Get-AppxPackage MicrosoftWindows.Client.CoreAI).PackageFullName; $Sid = (Get-LocalUser $Env:UserName).Sid.Value; if ($Appx -and $Sid) { New-Item \"HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\EndOfLife\$Sid\$Appx\" -Force -ErrorAction SilentlyContinue | Out-Null ; Write-Host '[REGISTRY] Set EndOfLife key for CoreAI.' }; $targets = 'MicrosoftWindows.Client.CoreAI','Copilot','Microsoft.MicrosoftOfficeHub'; foreach ($t in $targets) { Get-AppxPackage -Name \"*$t*\" -AllUsers | ForEach-Object { if ($_.NonRemovable -or $_.IsInbox) { Write-Host \"[SKIPPED - PROTECTED SYSTEM APP] $($_.Name)\" } else { Write-Host \"[REMOVING] $($_.Name)...\" ; Remove-AppxPackage -Package $_.PackageFullName -AllUsers -ErrorAction SilentlyContinue } }; Get-AppxProvisionedPackage -Online | Where-Object DisplayName -like \"*$t*\" | ForEach-Object { Remove-AppxProvisionedPackage -Online -PackageName $_.PackageName -ErrorAction SilentlyContinue } }; winget uninstall -e --name 'Copilot' --silent --force --accept-source-agreements 2>$null ; Write-Host '[WINGET] Uninstalled Copilot via Winget.' ; Set-Service -Name WSAIFabricSvc -StartupType Disabled -ErrorAction SilentlyContinue ; Stop-Service -Name WSAIFabricSvc -Force -ErrorAction SilentlyContinue ; Write-Host '[SERVICE] Disabled Windows AI Fabric service (WSAIFabricSvc).' ; Disable-WindowsOptionalFeature -FeatureName Recall -Online -NoRestart -ErrorAction SilentlyContinue | Out-Null ; Write-Host '[FEATURE] Disabled Windows Recall feature.'"

@powerShell -command "Disable-MMAgent -mc"

powershell -Command "Get-PnpDevice | Where-Object {$_.ConfigManagerErrorCode -eq 45 -or $_.Status -eq 'Disconnected'} | ForEach-Object { Write-Host 'Removing:' $_.Name; pnputil /remove-device $_.InstanceId }"

reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "TurnOffWindowsAnimations" /t REG_DWORD /d 1 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarAnimations" /t REG_DWORD /d 0 /f

reg add "HKCU\Software\Classes\CLSID\{f874310e-b6b7-47dc-bc84-b9e6b38f5903}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Classes\CLSID\{e88865ea-0e1c-4e20-9aa6-edcd0212c87c}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "LaunchTo" /t REG_DWORD /d 1 /f

reg add "HKLM\SOFTWARE\Microsoft\Input" /v "InputServiceEnabled" /t REG_DWORD /d 0 /f

reg add "HKLM\SOFTWARE\Microsoft\Input" /v "InputServiceEnabled" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Microsoft\Input" /v "InputServiceEnabledForCCI" /t REG_DWORD /d 0 /f

reg add "HKLM\SYSTEM\CurrentControlSet\Services\TextInputManagementService\Parameters" /v "ServiceDll" /t REG_EXPAND_SZ /d %SystemRoot%\System32\MSCTF.dll /f

reg add "HKCU\Software\Microsoft\GameBar" /v "AutoGameModeEnabled" /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v LetAppsRunInBackground /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\fssProv" /v "EncryptProtocol" /t REG_DWORD /d "0" /f
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Schedule" /v "DisableRpcOver" /t REG_DWORD /d "1" /f

reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Reliability" /v "TimeStampEnabled" /t REG_DWORD /d "0" /f
 

bcdedit /set x2apicpolicy Enable

bcdedit /set configaccesspolicy Default

bcdedit /set MSI Default

bcdedit /set usephysicaldestination No

bcdedit /set usefirmwarepcisettings No

::bcdedit /deletevalue disabledynamictick 
::bcdedit /set useplatformclock false
bcdedit /deletevalue useplatformclock
bcdedit /deletevalue useplatformtick
bcdedit /deletevalue tscsyncpolicy

powershell -Command "$timer = Get-PnpDevice -Class System | Where-Object {$_.FriendlyName -like '*High precision event timer*'}; foreach ($m in $timer) { Enable-PnpDevice -InstanceId $m.InstanceId -Confirm:$false }"


powershell -NoProfile -ExecutionPolicy Bypass -Command "$targets = 'WindowsSubsystemForLinux','CrossDevice','ParentalControls','SecureAssessmentBrowser','RawImageExtension','XboxGamingOverlay'; foreach ($t in $targets) { Get-AppxPackage -Name \"*$t*\" -AllUsers | ForEach-Object { if ($_.NonRemovable -or $_.IsInbox) { Write-Host \"[SKIPPED - PROTECTED SYSTEM APP] $($_.Name)\" } else { Write-Host \"[REMOVING] $($_.Name)...\" ; Remove-AppxPackage -Package $_.PackageFullName -AllUsers -ErrorAction SilentlyContinue } }; Get-AppxProvisionedPackage -Online | Where-Object DisplayName -like \"*$t*\" | ForEach-Object { Remove-AppxProvisionedPackage -Online -PackageName $_.PackageName -ErrorAction SilentlyContinue } }; Set-Service -Name WpcMonSvc -StartupType Disabled -ErrorAction SilentlyContinue; Stop-Service -Name WpcMonSvc -Force -ErrorAction SilentlyContinue; Write-Host '[SERVICE] Disabled Parental Controls service (WpcMonSvc).'"

@powershell -command "Set-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control' -Name 'SvcHostSplitThresholdInKB' -Value ((Get-CimInstance -ClassName Win32_PhysicalMemory | Measure-Object -Property Capacity -Sum).Sum / 1KB) -Type DWord -Force"

sc config "WSearch" start= disabled
sc stop "WSearch"

sc config "TapiSrv" start= disabled
sc stop "TapiSrv"

sc config "DPS" start= disabled
sc stop "DPS"

sc config "SysMain" start= disabled
sc stop "SysMain"

sc config "Spooler" start= disabled
sc stop "Spooler"

sc config "RmSvc" start= disabled

reg add "HKLM\SYSTEM\CurrentControlSet\Services\RasMan" /v "Start" /t REG_DWORD /d "4" /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\luafv" /v "Start" /t REG_DWORD /d "4" /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\midisrv" /v "Start" /t REG_DWORD /d "4" /f

reg add "HKLM\SYSTEM\CurrentControlSet\Services\MMCSS" /v "Start" /t REG_DWORD /d "2" /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\bam" /v "Start" /t REG_DWORD /d "1" /f

Reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v "NetworkThrottlingIndex" /t REG_DWORD /d "4294967295" /f
Reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v "SystemResponsiveness" /t REG_DWORD /d "10" /f
Reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Priority" /t REG_DWORD /d "7" /f
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Scheduling Category" /t REG_SZ /d "High" /f
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "SFIO Priority" /t REG_SZ /d "High" /f
Reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Window Manager" /v "Priority" /t REG_DWORD /d "5" /f

Reg add "HKLM\SOFTWARE\Microsoft\Windows\Dwm" /v "OverlayMinFPS" /t REG_DWORD /d "0" /f
::Reg add "HKLM\SOFTWARE\Microsoft\Windows\Dwm" /v "OverlayTestMode" /t REG_DWORD /d "5" /f
::Reg add "HKCU\System\GameConfigStore" /v "GameDVR_FSEBehaviorMode" /t REG_DWORD /d "2" /f

Reg add "HKLM\SYSTEM\CurrentControlSet\Control\FileSystem" /v "NtfsDisableLastAccessUpdate" /t REG_DWORD /d "0" /f
::Reg add "HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v "EnableVirtualizationBasedSecurity" /t REG_DWORD /d "0" /f
Reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "DisablePagingExecutive" /t REG_DWORD /d "1" /f


del /f /s /q "%windir%\temp\*" >nul 2>&1
del /f /s /q "%SystemRoot%\Prefetch\*" >nul 2>&1

cls
echo KHAWI ESPACE TA3 C !!!!!!!!!!!!
pause

powershell.exe -NoProfile -ExecutionPolicy Bypass -Command ^
"$ErrorActionPreference = 'Stop'; ^
try { ^
    $ramMB = [math]::Floor((Get-CimInstance Win32_PhysicalMemory ^| Measure-Object -Property Capacity -Sum).Sum / 1MB); ^
    $freeMB = [math]::Floor((Get-PSDrive -Name C).Free / 1MB); ^
    $path = 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management'; ^
    if ($ramMB -le 8192) { ^
        if ($freeMB -ge 32768) { $sizeMB = 16384 } else { $sizeMB = 0 } ^
    } else { ^
        if ($freeMB -ge ($ramMB * 2)) { $sizeMB = $ramMB } else { $sizeMB = 0 } ^
    }; ^
    $auto = ($sizeMB -eq 0); ^
    Get-CimInstance Win32_ComputerSystem ^| Set-CimInstance -Property @{AutomaticManagedPagefile = $auto}; ^
    if (-not $auto) { ^
        Set-ItemProperty -Path $path -Name PagingFiles -Value @('C:\pagefile.sys ' + $sizeMB + ' ' + $sizeMB) -Type MultiString -Force ^
    }; ^
    exit 0 ^
} catch { ^
    Write-Host $_.Exception.Message; ^
    exit 1 ^
}"

if errorlevel 1 (
    echo Pagefile configuration failed.
) else (
    echo Pagefile configuration completed successfully. Restart the PC to apply it.
)

goto optin



:optin
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v "ExistingPageFile" /t REG_SZ /d "C:\pagefile.sys" /f

Reg add "HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl" /v "PriorityControl" /t REG_DWORD /d "32" /f
Reg add "HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl" /v "Win32PrioritySeparation" /t REG_DWORD /d "36" /f

netsh interface tcp set global autotuninglevel=enable

::powershell -Command "$timer = Get-PnpDevice -Class System | Where-Object {$_.FriendlyName -like '*High precision event timer*'}; foreach ($m in $timer) { Disable-PnpDevice -InstanceId $m.InstanceId -Confirm:$false }"

::bcdedit /set useplatformclock false
bcdedit /set disabledynamictick yes
::bcdedit /set useplatformtick Yes
::bcdedit /set tscsyncpolicy enhanced


:: 1. Set Visual Effects radio button to "Custom"
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 3 /f

:: SETTINGS
:: Show thumbnails instead of icons
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v IconsOnly /t REG_DWORD /d 0 /f

:: Show window contents while dragging
reg add "HKCU\Control Panel\Desktop" /v DragFullWindows /t REG_SZ /d 1 /f

:: Smooth edges of screen fonts
reg add "HKCU\Control Panel\Desktop" /v FontSmoothing /t REG_SZ /d 2 /f

:: Animate windows when minimising and maximising
reg add "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d 0 /f

:: Animations in the taskbar
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAnimations /t REG_DWORD /d 0 /f

:: Enable Peek
reg add "HKCU\Software\Microsoft\Windows\DWM" /v EnableAeroPeek /t REG_DWORD /d 0 /f

:: Save taskbar thumbnail previews
reg add "HKCU\Software\Microsoft\Windows\DWM" /v AlwaysHibernateThumbnails /t REG_DWORD /d 0 /f

:: Show translucent selection rectangle
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ListviewAlphaSelect /t REG_DWORD /d 0 /f

:: Use drop shadows for icon labels on the desktop
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ListviewShadow /t REG_DWORD /d 0 /f

:: Show shadows under windows
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v DropShadow /t REG_DWORD /d 0 /f

:: Disable Windows 11 Animation effects

:: Disable Animation Effects / Window Animations (User Level)
reg add "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d 0 /f

:: Enforce "Do not allow window animations" (Machine Policy Level)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DWM" /v DisallowAnimations /t REG_DWORD /d 1 /f

:: Enforce "Turn off all unnecessary animations" (User Policy Level)
reg add "HKCU\Software\Policies\Microsoft\Windows\Control Panel\Desktop" /v UserAnimation /t REG_DWORD /d 0 /f

powershell -NoProfile -ExecutionPolicy Bypass -Command "$code = '[DllImport(\"user32.dll\")] public static extern bool SystemParametersInfo(uint action, uint param, uint value, uint winIni);'; $type = Add-Type -MemberDefinition $code -Name 'Win32' -Namespace 'CustomAPI' -PassThru; $type::SystemParametersInfo(0x103F, 0, 0, 3); $type::SystemParametersInfo(0x1043, 0, 0, 3); Write-Host 'Animation effects have been forced OFF system-wide.'"

echo Restarting File Explorer to apply changes...
taskkill /f /im explorer.exe
start explorer.exe

goto opti1

:opti1

powershell -Command "$ndisv = Get-PnpDevice -Class System | Where-Object {$_.FriendlyName -like '*NDIS Virtual Network Adapter Enumerator*'}; foreach ($m in $ndisv) { Disable-PnpDevice -InstanceId $m.InstanceId -Confirm:$false }"
powershell -Command "$remote = Get-PnpDevice -Class System | Where-Object {$_.FriendlyName -like '*Remote Desktop Device Redirector Bus*'}; foreach ($m in $remote) { Disable-PnpDevice -InstanceId $m.InstanceId -Confirm:$false }"


::reg add "HKLM\SYSTEM\CurrentControlSet\Services\pci\Parameters" /v "ASPMOptOut" /t REG_DWORD /d "0" /f
::reg add "HKLM\SYSTEM\CurrentControlSet\Control\Processor" /v "AllowPepPerfStates" /t REG_DWORD /d "0" /f

::Reg add "HKLM\System\CurrentControlSet\Control\Session Manager\kernel" /v "PriorityControl" /t REG_DWORD /d "50" /f
::Reg add "HKLM\System\CurrentControlSet\Control\Session Manager\kernel" /v "DisableOverlappedExecution" /t REG_DWORD /d "0" /f
::Reg add "HKLM\System\CurrentControlSet\Control\Session Manager\kernel" /v "TimeIncrement" /t REG_DWORD /d "15" /f
::Reg add "HKLM\System\CurrentControlSet\Control\Session Manager\kernel" /v "QuantumLength" /t REG_DWORD /d "20" /f


::Reg add "HKLM\System\CurrentControlSet\Control\Session Manager\kernel" /v "InterruptSteeringDisabled" /t REG_DWORD /d "1" /f
::Reg add "HKLM\System\CurrentControlSet\Control\Session Manager\kernel" /v "ThreadDpcEnable" /t REG_DWORD /d "0" /f
::Reg add "HKLM\System\CurrentControlSet\Control\Session Manager\kernel" /v "SplitLargeCaches" /t REG_DWORD /d "1" /f
::REG DELETE "HKLM\System\CurrentControlSet\Control\Session Manager\kernel" /v SplitLargeCaches /f >nul 2>&1

Reg add "HKLM\SYSTEM\CurrentControlSet\Control\Power\EnergyEstimation\TaggedEnergy" /v "DisableTaggedEnergyLogging" /t REG_DWORD /d "1" /f
Reg add "HKLM\SYSTEM\CurrentControlSet\Control\Power\EnergyEstimation\TaggedEnergy" /v "TelemetryMaxApplication" /t REG_DWORD /d "0" /f
Reg add "HKLM\SYSTEM\CurrentControlSet\Control\Power\EnergyEstimation\TaggedEnergy" /v "TelemetryMaxTagPerApplication" /t REG_DWORD /d "0" /f

Reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\I/O System" /v "CountOperations" /t REG_DWORD /d "0" /f


logman stop "DiagLog" -ets
logman stop "Diagtrack-Listener" -ets
logman stop "SleepStudyTraceSession" -ets
logman stop "ReadyBoot" -ets
logman stop "Microsoft-Windows-Rdp-Graphics-RdpIdd-Trace" -ets
logman stop "SpoolerLogger" -ets
logman stop "CldFltLog" -ets
logman stop "CimFSUnionFS-Filter" -ets
::logman stop "WiFiSession" -ets
::logman stop "RadioMgr" -ets

reg add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DiagLog" /v "Start" /t REG_DWORD /d 0 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\AutoLogger-Diagtrack-Listener" /v "Start" /t REG_DWORD /d 0 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SleepStudy" /v "Start" /t REG_DWORD /d 0 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\ReadyBoot" /v "Start" /t REG_DWORD /d 0 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SpoolerLogger" /v "Start" /t REG_DWORD /d 0 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Microsoft-Windows-Rdp-Graphics-RdpIdd-Trace" /v "Start" /t REG_DWORD /d 0 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\CldFltLog" /v "Start" /t REG_DWORD /d 0 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\CimFSUnionFS-Filter" /v "Start" /t REG_DWORD /d 0 /f
::reg add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\WiFiSession" /v "Start" /t REG_DWORD /d 0 /f
::reg add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\RadioMgr" /v "Start" /t REG_DWORD /d 0 /f

setlocal enabledelayedexpansion

:: ================================
:: Games
:: ================================

set GAMES[0]=VALORANT-Win64-Shipping.exe
set GAMES[1]=cs2.exe
set GAMES[2]=FortniteClient-Win64-Shipping.exe
set GAMES[3]=RainbowSix.exe
set GAMES[4]=AoE3DE_s.exe
set GAMES[5]=League of Legends.exe
set GAMES[6]=GTA5.exe
set GAMES[7]=sp24-cod.exe
set GAMES[8]=bf6.exe
set GAMES[9]=cd.exe


:: ================================
:: Loop
:: ================================
for /L %%i in (0,1,9) do (

    set EXE_NAME=!GAMES[%%i]!
    set POLICY_NAME=!EXE_NAME:.exe=!

    
    Reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\!EXE_NAME!\PerfOptions" /f
    Reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\!EXE_NAME!\PerfOptions" /v "CpuPriorityClass" /t REG_DWORD /d "3" /f
    Reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\!EXE_NAME!\PerfOptions" /v "IoPriority" /t REG_DWORD /d "3" /f
    Reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\!EXE_NAME!\PerfOptions" /v "PagePriority" /t REG_DWORD /d "5" /f

)
)

endlocal

setlocal
set ROOT=HKLM\SYSTEM\CurrentControlSet\Enum


for /f "delims=" %%K in ('reg query "%ROOT%" /s 2^>nul ^| findstr /b /i /c:"HKEY_LOCAL_MACHINE"') do (
    reg query "%%K" /v IdleInWorkingState >nul 2>&1

    if not errorlevel 1 (
        echo Found: %%K
        reg add "%%K" /v IdleInWorkingState /t REG_DWORD /d 0 /f >nul 2>&1

        if errorlevel 1 (
            echo   FAILED
        ) else (
            echo   CHANGED TO 1
        )

        echo.
    )
)
endlocal




::Reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\EpicWebHelper.exe\PerfOptions" /v "CpuPriorityClass" /t REG_DWORD /d "2" /f
Reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\discord.exe\PerfOptions" /v "CpuPriorityClass" /t REG_DWORD /d "5" /f
Reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\msedgewebview2.exe\PerfOptions" /v "CpuPriorityClass" /t REG_DWORD /d "1" /f
Reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\SearchHost.exe\PerfOptions" /v "CpuPriorityClass" /t REG_DWORD /d "1" /f
::Reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\csrss.exe\PerfOptions" /v "CpuPriorityClass" /t REG_DWORD /d "4" /f
::Reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\csrss.exe\PerfOptions" /v "IoPriority" /t REG_DWORD /d "3" /f
::Reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\dwm.exe\PerfOptions" /v "IoPriority" /t REG_DWORD /d "3" /f


Reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR" /v "AppCaptureEnabled" /t REG_DWORD /d "0" /f
Reg add "HKCU\System\GameConfigStore" /v "GameDVR_Enabled" /t REG_DWORD /d "0" /f
Reg add "HKLM\SOFTWARE\Wow6432Node\Policies\Microsoft\Windows\GameDVR" /v "AllowgameDVR" /t REG_DWORD /d "0" /f

Reg add "HKLM\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters" /v "KeyboardDataQueueSize" /t REG_DWORD /d "25" /f
Reg add "HKLM\SYSTEM\CurrentControlSet\Services\mouclass\Parameters" /v "MouseDataQueueSize" /t REG_DWORD /d "25" /f
Reg add "HKCU\Control Panel\Mouse" /v "MouseAccel" /t REG_SZ /d "0" /f
Reg add "HKCU\Control Panel\Mouse" /v "MouseSpeed" /t REG_SZ /d "-" /f   
Reg add "HKCU\Control Panel\Mouse" /v "MouseThreshold1" /t REG_SZ /d "0" /f 
Reg add "HKCU\Control Panel\Mouse" /v "MouseThreshold2" /t REG_SZ /d "0" /f 
Reg add "HKCU\Control Panel\Mouse" /v "RawMouseThrottleDuration" /t REG_DWORD /d "20" /f


:: Audio Priority Boost
REG ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\HDAudBus\Parameters" /v ThreadPriority /t REG_DWORD /d 0x0000001f /f >nul

:: Mouse Priority Boost
REG ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\mouclass\Parameters" /v ThreadPriority /t REG_DWORD /d 0x0000001f /f >nul
REG ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\mouhid\Parameters" /v ThreadPriority /t REG_DWORD /d 0x0000001f /f >nul

REG ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NDIS\Parameters" /v ThreadPriority /t REG_DWORD /d 0x0000001f /f >nul
REG ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v ThreadPriority /t REG_DWORD /d 0x0000001f /f >nul


:: Keyboard Priority Boost
REG ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters" /v ThreadPriority /t REG_DWORD /d 0x0000001f /f >nul
REG ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\kbdhid\Parameters" /v ThreadPriority /t REG_DWORD /d 0x0000001f /f >nul

:: DirectX Kernel Priority Boost
REG ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DXGKrnl\Parameters" /v ThreadPriority /t REG_DWORD /d 0x0000001f /f >nul
REG ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dxgmms2\Parameters" /v ThreadPriority /t REG_DWORD /d 0x0000001f /f >nul

:: USB Controller Priority Boost
REG ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\USBHUB3\Parameters" /v ThreadPriority /t REG_DWORD /d 0x0000001f /f >nul
REG ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\USBXHCI\Parameters" /v ThreadPriority /t REG_DWORD /d 0x0000001f /f >nul
::REG ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Wdf01000\Parameters" /v ThreadPriority /t REG_DWORD /d 0x0000001f /f >nul


::REG ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\USBHUB3\Parameters\Wdf" /v ThreadPriority /t REG_DWORD /d 0x0000001f /f >nul
::REG ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\USBXHCI\Parameters\Wdf" /v ThreadPriority /t REG_DWORD /d 0x0000001f /f >nul


setlocal EnableExtensions EnableDelayedExpansion

FOR /F "tokens=*" %%D IN ('reg query "HKLM\SYSTEM\CurrentControlSet\Enum\USB" /s /f "Device Parameters" /k 2^>NUL ^| FINDSTR /I "\\Device Parameters$"') DO (

    REG ADD "%%D" /V "EnhancedPowerManagementEnabled" /T REG_DWORD /D 0 /F >NUL 2>&1
    REG ADD "%%D" /V "AllowIdleIrpInD3" /T REG_DWORD /D 0 /F >NUL 2>&1
    REG ADD "%%D" /V "SelectiveSuspendOn" /T REG_DWORD /D 0 /F >NUL 2>&1
    REG ADD "%%D" /V "DeviceSelectiveSuspended" /T REG_DWORD /D 0 /F >NUL 2>&1
    REG ADD "%%D" /V "SelectiveSuspendEnabled" /T REG_DWORD /D 0 /F >NUL 2>&1
    REG ADD "%%D" /V "IdleInWorkingState" /T REG_DWORD /D 0 /F >NUL 2>&1

    echo Processed: %%D
)

endlocal

setlocal

set KEY=HKLM\SYSTEM\CurrentControlSet\Control\Class\{4d36e972-e325-11ce-bfc1-08002be10318}

for /f "tokens=*" %%K in ('reg query "%KEY%"') do (

    reg query "%%K" /v PnPCapabilities >nul 2>&1
    if not errorlevel 1 (
        echo power management disabled for : %%K
        reg add "%%K" /v PnPCapabilities /t REG_DWORD /d 0x18 /f
    )

)

endlocal

setlocal EnableExtensions EnableDelayedExpansion

FOR /F "tokens=*" %%D IN ('reg query "HKLM\SYSTEM\CurrentControlSet\Control\Class\{36fc9e60-c465-11cf-8056-444553540000}"') DO (
    FOR /F "tokens=*" %%I IN ('reg query "%%D" 2^>NUL') DO (

        REG ADD "%%I" /F /V "PnPCapabilities" /T REG_DWORD /D 0x18 >NUL 2>&1
        
        echo USB power management disabled for %%I
    )
)

endlocal


gpupdate /force


call :GpuPriority

pause
goto main


rem ============ GPU ThreadPriority - start ============
:GpuPriority
cls
setlocal EnableExtensions DisableDelayedExpansion
set "ROOT=HKLM\SYSTEM\CurrentControlSet\Services"
set "AMD_PREFIX=amduw23g"
set "NV_SERVICE=nvlddmkm"
set "PRIORITY=0x1f"

echo === AMD ===
set "FOUND=0"
for /f "delims=" %%K in ('reg query "%ROOT%" /k /f "%AMD_PREFIX%" 2^>nul ^| findstr /b /i "HKEY_"') do call :GpuCheck "%%K"
if "%FOUND%"=="0" echo No AMD GPU found.
echo.

echo === NVIDIA ===
set "FOUND=0"
call :GpuCheck "%ROOT%\%NV_SERVICE%"
if "%FOUND%"=="0" echo No NVIDIA GPU found.
echo.

endlocal
exit /b

:GpuCheck
set "KEY=%~1"
set "DESC="
for /f "tokens=2,*" %%A in ('reg query "%KEY%\Video" /v DeviceDesc 2^>nul ^| findstr /i "DeviceDesc"') do set "DESC=%%B"
if not defined DESC exit /b

set "FOUND=1"
set "GPU=%DESC:*;=%"

echo Key : %KEY%
echo GPU : %GPU%
echo Old value, if any:
reg query "%KEY%\Parameters" /v ThreadPriority 2>nul | findstr /i "ThreadPriority"

reg add "%KEY%\Parameters" /v ThreadPriority /t REG_DWORD /d %PRIORITY% /f >nul
if errorlevel 1 goto :GpuFailed
echo [OK] ThreadPriority set to %PRIORITY%. Restart the PC.
exit /b

:GpuFailed
echo [ERROR] Could not write the value.
exit /b
rem ============ GPU ThreadPriority - end ============



cls
echo rak baghi network optimization ?
echo  1 - yes
echo  2 - no

echo ================================
set /p choice="Select number: "

if "%choice%"=="1" goto nett
if "%choice%"=="2" goto opti2


::Network#############################################################################################################################################################################################################
:nett0
cls

reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings" /v AutoDetect /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings" /v ProxyEnable /t REG_DWORD /d 0 /f
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings" /v AutoConfigURL /f 2>nul

Reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip6\Parameters" /v "DisabledComponents" /t REG_DWORD /d "32" /f

::powershell -NoProfile -ExecutionPolicy Bypass -Command "Disable-NetAdapterBinding -Name '*' -ComponentID ms_pacer"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Disable-NetAdapterBinding -Name '*' -ComponentID ms_tcpip6"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Disable-NetAdapterBinding -Name '*' -ComponentID ms_server"



netsh interface tcp set global autotuninglevel=restricted
for /f "skip=3 tokens=1-4,*" %%a in ('netsh interface ipv4 show subinterfaces') do (
    set "iface=%%e"
    
    :: Check if the interface name contains "Ethernet"
    echo !iface! | findstr /i "Ethernet" >nul
    if !errorlevel! equ 0 (
        echo Found Ethernet connection: "!iface!"
        echo Applying MTU 1492...
        netsh interface ipv4 set subinterface "!iface!" mtu=1492 store=persistent
        echo.
    )
    
    :: Check if the interface name contains "Wi-Fi" or "WiFi"
    echo !iface! | findstr /i "Wi-Fi WiFi" >nul
    if !errorlevel! equ 0 (
        echo Found Wi-Fi connection: "!iface!"
        echo Applying MTU 1300...
        netsh interface ipv4 set subinterface "!iface!" mtu=1300 store=persistent
        echo.
    )
)

netsh int ipv4 set dynamicport udp start=1025 num=64511
netsh int ipv4 set dynamicport tcp start=1025 num=64511
::goto bbr
goto cubic

echo congestion control algorithm
echo  1 - CUBIC (default setting for windows 10 and 11)
echo  2 - BBR2 (new algorithm works only in windows 11)

echo ================================
set /p choice="Select number: "

if "%choice%"=="1" goto cubic
if "%choice%"=="2" goto bbr

:cubic
echo Applying CUBIC...
netsh int tcp set supplemental Template=Internet CongestionProvider=CUBIC
netsh int tcp set supplemental Template=Datacenter CongestionProvider=CUBIC
netsh int tcp set supplemental Template=Compat CongestionProvider=CUBIC
netsh int tcp set supplemental Template=DatacenterCustom CongestionProvider=CUBIC
netsh int tcp set supplemental Template=InternetCustom CongestionProvider=CUBIC

netsh int ipv4 set gl loopbacklargemtu=enable
netsh int ipv6 set gl loopbacklargemtu=enable
::pause
goto nett1

:bbr
:: Try applying BBR2 directly using Batch
netsh int tcp set supplemental Template=Internet CongestionProvider=bbr2 >nul 2>&1
if %errorlevel% neq 0 (
    echo BBR2 is not supported, failed to apply, or you forgot to run as Administrator.
    echo Falling back to CUBIC...
    goto cubic
)

:: If successful, apply remaining BBR2 configurations
echo BBR2 supported! Applying configurations...
netsh int tcp set supplemental Template=Datacenter CongestionProvider=bbr2
netsh int tcp set supplemental Template=Compat CongestionProvider=bbr2
netsh int tcp set supplemental Template=DatacenterCustom CongestionProvider=bbr2
netsh int tcp set supplemental Template=InternetCustom CongestionProvider=bbr2

netsh int ipv4 set gl loopbacklargemtu=disable
netsh int ipv6 set gl loopbacklargemtu=disable
::pause
goto nett1

:nett1
netsh int tcp set global rsc=enabled 
netsh int tcp set global rss=enabled 
::netsh int tcp set global dca=enabled 
::netsh int tcp set global timestamps=disabled 
::netsh int tcp set global initialRto=2000 
::netsh int tcp set global nonsackrttresiliency=disabled 
::netsh int tcp set global maxsynretransmissions=2
@powershell -command "Get-NetAdapter | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -DisplayName 'Flow Control' -DisplayValue 'Disabled' -ErrorAction SilentlyContinue }"
@powershell -command "Get-NetAdapter | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -DisplayName 'Interrupt Moderation' -DisplayValue 'Enabled' -ErrorAction SilentlyContinue }"
@powershell -command "Get-NetAdapter | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -DisplayName 'Green Ethernet' -DisplayValue 'Disabled' -ErrorAction SilentlyContinue }"
@powershell -command "Get-NetAdapter | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -DisplayName 'Gigabit Lite' -DisplayValue 'Disabled' -ErrorAction SilentlyContinue }"
@powershell -command "Get-NetAdapter | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -DisplayName 'Jumbo Frame' -DisplayValue 'Disabled' -ErrorAction SilentlyContinue }"
@powershell -command "Get-NetAdapter | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -DisplayName 'Power Saving Mode' -DisplayValue 'Disabled' -ErrorAction SilentlyContinue }"
@powershell -command "Get-NetAdapter | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -DisplayName 'Energy-Efficient Ethernet' -DisplayValue 'Disabled' -ErrorAction SilentlyContinue }" 
@powershell -command "Get-NetAdapter | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -DisplayName 'EEE Max Support Speed' -DisplayValue '10 Mbps Full Duplex' -ErrorAction SilentlyContinue }" 
@powershell -command "Get-NetAdapter | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -DisplayName 'Wake on Magic Packet' -DisplayValue 'Disabled' -ErrorAction SilentlyContinue }"
@powershell -command "Get-NetAdapter | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -DisplayName 'Wake on pattern match' -DisplayValue 'Disabled' -ErrorAction SilentlyContinue }"
@powershell -command "Get-NetAdapter | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -DisplayName 'WOL & Shutdown Link Speed' -DisplayValue 'Not Speed Down' -ErrorAction SilentlyContinue }"
@powershell -command "Get-NetAdapter | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -DisplayName 'Shutdown Wake-On-Lan' -DisplayValue 'Disabled' -ErrorAction SilentlyContinue }"
::@powershell -command "Get-NetAdapter | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -DisplayName 'Receive Buffers' -DisplayValue '128' -ErrorAction SilentlyContinue }" 
::@powershell -command "Get-NetAdapter | ForEach-Object { Set-NetAdapterAdvancedProperty -Name $_.Name -DisplayName 'Transmit buffers' -DisplayValue '64' -ErrorAction SilentlyContinue }" 

reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\Psched" /t REG_DWORD /v NonBestEffortLimit /d 0 /f

for /f "tokens=*" %%i in ('@powershell -command "Get-NetAdapter | Where-Object { $_.Status -eq 'Up' } | Select-Object -First 1 -ExpandProperty Name"') do set NIC=%%i

netsh interface ipv4 set dnsservers name="%NIC%" static 8.8.8.8 primary
netsh interface ipv4 add dnsservers name="%NIC%" 8.8.4.4 index=2

@powershell -command "Get-NetAdapterRss -Name '%NIC%' | Format-List"

@powershell -command "Set-NetAdapterRss -Name '%NIC%' -NumberOfReceiveQueues 2"

reg add "HKLM\SYSTEM\CurrentControlSet\Services\NDIS\Parameters" /v "RssBaseCpu" /t REG_DWORD /d "2" /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "RssBaseCpu" /t REG_DWORD /d "2" /f
::reg add "HKLM\SYSTEM\CurrentControlSet\Services\NDIS\Parameters" /v "MaxRssProcessors" /t REG_DWORD /d "2" /f
::reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "MaxRssProcessors" /t REG_DWORD /d "2" /f

ipconfig/release
ipconfig/Renew
ipconfig/flushdns

gpupdate /force

goto main


::Basic Optimization########################################################################################################################################################################################

:Bopti
cls
setlocal EnableExtensions EnableDelayedExpansion

echo Basic Optimization for Windows.
pause


goto main1

:main1
cls
echo rak baghi dir :

echo  1 - Scan System File(ta9der tawl)
echo  2 - Microsoft Edge Remove/Restor
echo  3 - Brave Browser Debloat (ida 3andk)
echo  4 - Disable Windows Defender (9ader matkhdmch)
echo  5 - Old Right-Click Menu (Only Windows 11)
echo  6 - GPU Shader Cache Cleanup
echo  0 - exit 

echo ================================
set /p choice="Select number: "

if "%choice%"=="0" goto main
if "%choice%"=="1" goto scanf
if "%choice%"=="2" goto edge
if "%choice%"=="3" goto brave
if "%choice%"=="4" goto deff
if "%choice%"=="5" goto rc
if "%choice%"=="5" goto gpushader

:deff

cls
echo  1 - Disable Windows Defender
echo  2 - Restor Windows Defender
echo  0 - Main


echo ================================
set /p choice="Select number: "

if "%choice%"=="1" goto dff0
if "%choice%"=="2" goto dff1
if "%choice%"=="0" goto main1


:dff0
cls
echo Disable Windows Defender....
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" /v "DisableAntiSpyware" /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" /v "DisableAntiVirus" /t REG_DWORD /d 1 /f

goto main1

:dff1
cls
echo Restor Windows Defender....
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" /v "DisableAntiSpyware" /f
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" /v "DisableAntiVirus" /f

goto main1

:edge
cls
echo  1 - Microsoft Edge Remove
echo  2 - Microsoft Edge Restor
echo  0 - Main


echo ================================
set /p choice="Select number: "

if "%choice%"=="1" goto edg0
if "%choice%"=="2" goto edg1
if "%choice%"=="0" goto main1

:edg1
cls
@echo off
echo Remove Microsoft Edge...
winget install Microsoft.Edge --source winget
echo.
echo Installation complete.
pause

goto main1

:edg0
cls
setlocal

echo Looking for Microsoft Edge installer...
set "edge_setup="

:: Search for the setup.exe in the Edge Application folder
for /f "delims=" %%I in ('dir /b /s /a-d "%ProgramFiles(x86)%\Microsoft\Edge\Application\setup.exe" 2^>nul') do (
    set "edge_setup=%%I"
)

:: Check if the installer was found
if not defined edge_setup (
    echo Microsoft Edge is not installed.
    pause
    exit /b
)

:: Create the dummy folder and file to unlock the uninstaller
if not exist "%SystemRoot%\SystemApps\Microsoft.MicrosoftEdge_8wekyb3d8bbwe" (
    mkdir "%SystemRoot%\SystemApps\Microsoft.MicrosoftEdge_8wekyb3d8bbwe"
)
type nul > "%SystemRoot%\SystemApps\Microsoft.MicrosoftEdge_8wekyb3d8bbwe\MicrosoftEdge.exe"

:: Run the uninstaller silently
echo Uninstalling Microsoft Edge...
"%edge_setup%" --uninstall --system-level --force-uninstall --delete-profile

echo Microsoft Edge was removed.
pause

goto main1

:rc

reg add "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" /f /ve
taskkill /f /im explorer.exe
start explorer.exe

goto main1


:brave
cls
echo  Debloat Brave...
reg add "HKLM\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveRewardsDisabled" /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveWalletDisabled" /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveVPNDisabled" /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveAIChatEnabled" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveStatsPingEnabled" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveNewsDisabled" /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveTalkDisabled" /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\BraveSoftware\Brave" /v "TorDisabled" /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\BraveSoftware\Brave" /v "BraveP3AEnabled" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\BraveSoftware\Brave" /v "UrlKeyedAnonymizedDataCollectionEnabled" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\BraveSoftware\Brave" /v "SafeBrowsingExtendedReportingEnabled" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\BraveSoftware\Brave" /v "MetricsReportingEnabled" /t REG_DWORD /d 0 /f

goto main1

:scanf
cls
echo  Scan System File(This may take a while).... 
DISM.exe /Online /Cleanup-image /Restorehealth
sfc /scannow
goto main1


::GPU Shader Cache Cleanup########################################################################################################################################################################################
:gpushader
cls

setlocal EnableDelayedExpansion

echo =====================================================
echo           GPU Shader Cache Cleanup
echo =====================================================
echo.
echo Recommended usage:
echo.
echo 1. Run this script in Normal or SAFE MODE before installing
echo    or updating your GPU drivers. SAFE MODE allows Windows
echo    to remove more Shader Caches because GPU drivers are not
echo    actively running or locking the cache files.
echo.
echo 2. If you have already installed your GPU drivers 
echo    and you have stutter, frame pacing issues, glitches,
echo    or occasional instability issues then you can also
echo    run this Shader Cache cleaner to see if it solves
echo    your problems. You should clean Shader Caches
echo    before or right after each GPU driver update.
echo.
echo Run the Cleanup ?
echo  1 - yes
echo  2 - no 

echo ================================
set /p choice="Select number: "

if "%choice%"=="1" goto cl
if "%choice%"=="2" goto main


:cl
cls
echo.
echo ==========================================
echo        Clearing GPU Shader Caches
echo ==========================================
echo.

:: Windows / DirectX
del /q /s /f "%LOCALAPPDATA%\D3DSCache\*.*" >nul 2>&1
for /d %%p in ("%LOCALAPPDATA%\D3DSCache\*") do rmdir "%%p" /s /q >nul 2>&1
del /q /s /f "%LOCALAPPDATA%\Temp\DXCache\*.*" >nul 2>&1
for /d %%p in ("%LOCALAPPDATA%\Temp\DXCache\*") do rmdir "%%p" /s /q >nul 2>&1
del /q /s /f "%LOCALAPPDATA%\Microsoft\DirectX Shader Cache\*.*" >nul 2>&1
for /d %%p in ("%LOCALAPPDATA%\Microsoft\DirectX Shader Cache\*") do rmdir "%%p" /s /q >nul 2>&1

:: Additional pipeline caches
del /q /s /f "%LOCALAPPDATA%\Temp\D3DCache\*.*" >nul 2>&1
for /d %%p in ("%LOCALAPPDATA%\Temp\D3DCache\*") do rmdir "%%p" /s /q >nul 2>&1
del /q /s /f "%LOCALAPPDATA%\Temp\NVIDIA Corporation\NV_Cache\*.*" >nul 2>&1
for /d %%p in ("%LOCALAPPDATA%\Temp\NVIDIA Corporation\NV_Cache\*") do rmdir "%%p" /s /q >nul 2>&1

:: AMD caches
del /q /s /f "%LOCALAPPDATA%\AMD\DXCache\*.*" >nul 2>&1
for /d %%p in ("%LOCALAPPDATA%\AMD\DXCache\*") do rmdir "%%p" /s /q >nul 2>&1
del /q /s /f "%LOCALAPPDATA%\AMD\GLCache\*.*" >nul 2>&1
for /d %%p in ("%LOCALAPPDATA%\AMD\GLCache\*") do rmdir "%%p" /s /q >nul 2>&1
del /q /s /f "%LOCALAPPDATA%\AMD\VkCache\*.*" >nul 2>&1
for /d %%p in ("%LOCALAPPDATA%\AMD\VkCache\*") do rmdir "%%p" /s /q >nul 2>&1

:: NVIDIA caches
del /q /s /f "%LOCALAPPDATA%\NVIDIA\DXCache\*.*" >nul 2>&1
for /d %%p in ("%LOCALAPPDATA%\NVIDIA\DXCache\*") do rmdir "%%p" /s /q >nul 2>&1
del /q /s /f "%LOCALAPPDATA%\NVIDIA\GLCache\*.*" >nul 2>&1
for /d %%p in ("%LOCALAPPDATA%\NVIDIA\GLCache\*") do rmdir "%%p" /s /q >nul 2>&1
del /q /s /f "%LOCALAPPDATA%\NVIDIA\VkCache\*.*" >nul 2>&1
for /d %%p in ("%LOCALAPPDATA%\NVIDIA\VkCache\*") do rmdir "%%p" /s /q >nul 2>&1
del /q /s /f "%APPDATA%\NVIDIA\ComputeCache\*.*" >nul 2>&1
for /d %%p in ("%APPDATA%\NVIDIA\ComputeCache\*") do rmdir "%%p" /s /q >nul 2>&1

:: Intel cache
del /q /s /f "%LOCALAPPDATA%\Intel\ShaderCache\*.*" >nul 2>&1
for /d %%p in ("%LOCALAPPDATA%\Intel\ShaderCache\*") do rmdir "%%p" /s /q >nul 2>&1


cls
echo.
echo ==========================================
echo Cleanup complete
echo ==========================================
echo.
echo.
echo Adrob tala 3la TikTok w matnssach follow

goto main


::TIMERRRRRR########################################################################################################################################################################################################################################################
:timer11
cls
setlocal enabledelayedexpansion

REM --- Définir les chemins ---
set "BAT_DIR=%~dp0"
set "EXE_NAME=SetTimerResolution.exe"
set "EXE_URL=https://github.com/valleyofdoom/TimerResolution/releases/download/SetTimerResolution-v1.0.0/SetTimerResolution.exe"
set "TARGET_EXE=C:\%EXE_NAME%"
set "STARTUP_DIR=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
set "SHORTCUT=%STARTUP_DIR%\SetTimerResolution.lnk"

echo  1 - Install TimerResolution
echo  2 - Restor 
echo  0 - Exit
echo ================================
set /p choice="Select number: "

if "%choice%"=="1" goto install
if "%choice%"=="2" goto restore
if "%choice%"=="0" goto main 


:install
cls
echo  1 - 1ms(most stable recommended)
echo  2 - 0.5ms(best perfermance mchi stable w ta9der dirlk problems sama fkahtrk kidirha) 
echo ================================
set /p choice="Select number: "

if "%choice%"=="1" goto 1
if "%choice%"=="2" goto 0.5

:1
REM . Supprimer le raccourci
if exist "%SHORTCUT%" (
    del /F /Q "%SHORTCUT%"
    REM echo [OK] Raccourci supprimé.
) else (
     echo [INFO] Aucun raccourci trouvé.
)

::bcdedit /set useplatformtick Yes
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" /v "GlobalTimerResolutionRequests" /t REG_DWORD /d "1" /f
goto main

:0.5

::bcdedit /set useplatformtick Yes
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" /v "GlobalTimerResolutionRequests" /t REG_DWORD /d "1" /f

REM --- Télécharger l'exécutable dans le dossier du .bat s'il n'existe pas ---
set "DOWNLOADED=0"
if not exist "%BAT_DIR%%EXE_NAME%" (
    set "DOWNLOADED=1"
    echo [INFO] Telechargement de %EXE_NAME%...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '%EXE_URL%' -OutFile '%BAT_DIR%%EXE_NAME%' -UseBasicParsing"
)

REM --- Si PowerShell a échoué, essayer avec curl ---
if not exist "%BAT_DIR%%EXE_NAME%" (
    curl -L -s -o "%BAT_DIR%%EXE_NAME%" "%EXE_URL%"
)

REM --- Vérifier si l'exécutable existe ---
if not exist "%BAT_DIR%%EXE_NAME%" (
    echo [ERREUR] Impossible de telecharger %EXE_NAME% dans %BAT_DIR%
    echo Verifiez votre connexion internet.
    pause
    exit /b
)

REM --- Copier vers C:\ ---
REM echo [INFO] Copie de %EXE_NAME% vers C:\
copy /Y "%BAT_DIR%%EXE_NAME%" "%TARGET_EXE%" >nul
if errorlevel 1 (
    echo [ERREUR] Impossible de copier %EXE_NAME% vers C:\
    pause
    exit /b
)

REM --- Supprimer le fichier téléchargé (la copie dans C:\ reste) ---
if "%DOWNLOADED%"=="1" (
    del /F /Q "%BAT_DIR%%EXE_NAME%" >nul 2>&1
)
REM --- Créer le raccourci ---
REM echo [INFO] Création du raccourci dans le démarrage automatique...
powershell -NoProfile -Command "$ws = New-Object -ComObject WScript.Shell; $s = $ws.CreateShortcut('%SHORTCUT%'); $s.TargetPath = '%TARGET_EXE%'; $s.Arguments = '--resolution 5070 --no-console'; $s.WorkingDirectory = 'C:\'; $s.WindowStyle = 1; $s.Save()"
goto main

:restore

REG DELETE "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" /v GlobalTimerResolutionRequests /f >nul 2>&1

REM 1. Tuer le processus si en cours
tasklist /FI "IMAGENAME eq %EXE_NAME%" | find /I "%EXE_NAME%" >nul
if not errorlevel 1 (
     REM echo [INFO] Processus %EXE_NAME% détecté, arrêt en cours...
    taskkill /F /IM "%EXE_NAME%" >nul
) else (
     echo [INFO] Aucun processus %EXE_NAME% trouvé.
)

REM 2. Supprimer l’exécutable
if exist "%TARGET_EXE%" (
    del /F /Q "%TARGET_EXE%"
     REM echo [OK] Fichier %TARGET_EXE% supprimé.
) else (
     echo [INFO] Fichier %TARGET_EXE% introuvable.
)

REM 3. Supprimer le raccourci
if exist "%SHORTCUT%" (
    del /F /Q "%SHORTCUT%"
    REM echo [OK] Raccourci supprimé.
) else (
     echo [INFO] Aucun raccourci trouvé.
)

echo [OK] Restauration terminée.
pause

goto main
:opti2

::goto exitmsg





gpupdate /force

goto next1

cls

echo  1 - 4 cores cpu(mli7a ida rak 7ab tna9ss 3la cpu ta3k)
echo  2 - 6-8 core cpu
echo  0 - Next

echo.
set /p s=Choose an option: 


if "%s%"=="1" goto 2core
if "%s%"=="2" goto 4core
if "%s%"=="0" goto exitmsg

echo Invalid choice, exiting...
pause

:2core
cls
for /f "tokens=*" %%i in ('@powershell -command "Get-NetAdapter | Where-Object { $_.Status -eq 'Up' } | Select-Object -First 1 -ExpandProperty Name"') do set NIC=%%i

@powershell -command "Get-NetAdapterRss -Name '%NIC%' | Format-List"

@powershell -command "Set-NetAdapterRss -Name '%NIC%' -NumberOfReceiveQueues 2"

reg add "HKLM\SYSTEM\CurrentControlSet\Services\NDIS\Parameters" /v "RssBaseCpu" /t REG_DWORD /d "1" /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "RssBaseCpu" /t REG_DWORD /d "1" /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\NDIS\Parameters" /v "MaxRssProcessors" /t REG_DWORD /d "2" /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "MaxRssProcessors" /t REG_DWORD /d "2" /f

goto exitmsg

:4core
cls
for /f "tokens=*" %%i in ('@powershell -command "Get-NetAdapter | Where-Object { $_.Status -eq 'Up' } | Select-Object -First 1 -ExpandProperty Name"') do set NIC=%%i

@powershell -command "Get-NetAdapterRss -Name '%NIC%' | Format-List"

@powershell -command "Set-NetAdapterRss -Name '%NIC%' -NumberOfReceiveQueues 4"

reg add "HKLM\SYSTEM\CurrentControlSet\Services\NDIS\Parameters" /v "RssBaseCpu" /t REG_DWORD /d "1" /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "RssBaseCpu" /t REG_DWORD /d "1" /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\NDIS\Parameters" /v "MaxRssProcessors" /t REG_DWORD /d "4" /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "MaxRssProcessors" /t REG_DWORD /d "4" /f

goto exitmsg

:next0
cls
echo nta Streamer ?(y/n)
set /p "choice=> "

if /i "%choice%"=="y" (
    netsh interface tcp set global autotuninglevel=restricted
    Reg add "HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl" /v "Win32PrioritySeparation" /t REG_DWORD /d "37" /f
    
    reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\csrss.exe" /f
    reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\dwm.exe" /f
    goto next1
) else if /i "%choice%"=="n" (
    goto next1
)

:next1
cls
echo  1 - AMD GPU'S
echo  2 - Nvidia GPU'S
::echo  3 - Intel GPU'S
::echo  3 - Restor
echo  0 - Skip

echo.
set /p s=Choose an number: 


if "%s%"=="1" goto amd
if "%s%"=="2" goto nvidia
::if "%s%"=="3" goto intel
::if "%s%"=="3" goto restor
if "%s%"=="0" goto next3

echo Invalid choice, exiting...
pause
exit /b

:nvidia
cls
echo Nvidia...
:: Nvidia GPU Driver Priority Boost
 REG ADD "HKLM\SYSTEM\CurrentControlSet\Services\nvlddmkm\Parameters" /v ThreadPriority /t REG_DWORD /d 0x00000018 /f >nul
goto next3

:amd
cls
echo AMD...
:: AMD GPU Driver Priority Boost
REG ADD "HKLM\SYSTEM\CurrentControlSet\Services\AMDKMDAG\Parameters" /v ThreadPriority /t REG_DWORD /d 0x00000018 /f >nul
REG ADD "HKLM\SYSTEM\CurrentControlSet\Services\amdfendr\Parameters" /v ThreadPriority /t REG_DWORD /d 0x00000018 /f >nul



set "BASE=HKLM\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}"

for /f "delims=" %%K in ('reg query "%BASE%" /s 2^>nul ^| findstr /i /r "\\UMD$"') do (
    
    reg add "%%K" /v ShaderCache /t REG_BINARY /d 3200 /f >nul

    if !errorlevel! equ 0 (
        echo ShaderCache successfully changed to 3200.
    ) else (
        echo ERROR: Failed to change ShaderCache.
    )

    echo.
)

goto next3

:intel
cls
echo Intel...
:: INTEL GPU Driver Priority Boost
REG ADD "HKLM\SYSTEM\CurrentControlSet\Services\igdkmd64\Parameters" /v ThreadPriority /t REG_DWORD /d 0x00000018 /f >nul
goto next3

:restor
cls
echo Restor...
:: Remove Mouse Priority Boost
REG DELETE "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\mouclass\Parameters" /v ThreadPriority /f >nul 2>&1
:: Remove Keyboard Priority Boost
REG DELETE "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters" /v ThreadPriority /f >nul 2>&1
:: Remove Nvidia GPU Driver Priority Boost
REG DELETE "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\nvlddmkm\Parameters" /v ThreadPriority /f >nul 2>&1
:: Remove DirectX Kernel Priority Boost
REG DELETE "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DXGKrnl\Parameters" /v ThreadPriority /f >nul 2>&1
:: Remove USB Controller Priority Boost
REG DELETE "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\USBHUB3\Parameters" /v ThreadPriority /f >nul 2>&1
REG DELETE "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\USBXHCI\Parameters" /v ThreadPriority /f >nul 2>&1
REG DELETE "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\igdkmd64\Parameters" /v ThreadPriority /f >nul 2>&1
REG DELETE "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AMDKMDAG\Parameters" /v ThreadPriority /f >nul 2>&1
REG DELETE "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\amdkmdap\Parameters" /v ThreadPriority /f >nul 2>&1
REG DELETE "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v ThreadPriority /f >nul 2>&1
REG DELETE "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NDIS\Parameters" /v ThreadPriority /f >nul 2>&1

Reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v "SystemResponsiveness" /t REG_DWORD /d "20" /f
Reg add "HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl" /v "Win32PrioritySeparation" /t REG_DWORD /d "38" /f
reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\VALORANT-Win64-Shipping.exe" /f
reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\VALORANT.exe" /f
reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\RainbowSix.exe" /f
reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\AoE3DE_s.exe" /f
reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\cs2.exe" /f
reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\League of Legends.exe" /f
reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\GTA5.exe" /f
reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\cod.exe" /f
reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\sp24-cod.exe" /f
reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\FortniteClient-Win64-Shipping.exe" /f
reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\csrss.exe" /f
reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\dwm.exe" /f

bcdedit /deletevalue useplatformtick
bcdedit /deletevalue useplatformclock
bcdedit /deletevalue tscsyncpolicy

goto exitmsg

:next3
cls
echo  1 - Scan System File
echo  2 - Skip

echo.
set /p s=Choose an number: 


if "%s%"=="1" goto scanf
if "%s%"=="2" goto exitmsg

:scanf
cls
DISM.exe /Online /Cleanup-image /Restorehealth
sfc /scannow
goto main
goto exitmsg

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
