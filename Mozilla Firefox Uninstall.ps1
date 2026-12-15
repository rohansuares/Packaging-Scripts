$ErrorActionPreference = "Continue"
 
# Stop running firefox processes across all sessions so helper.exe does not hit locked binaries

Get-Process -Name "firefox" -ErrorAction SilentlyContinue | Stop-Process -Force
 
$foundAny = $false
 
Get-ChildItem -Path "C:\Users" -Directory -ErrorAction SilentlyContinue | ForEach-Object {

    $firefoxDir = Join-Path $_.FullName "AppData\Local\Mozilla Firefox"

    $helperExe  = Join-Path $firefoxDir "uninstall\helper.exe"
 
    if (Test-Path -Path $firefoxDir -PathType Container) {

        $foundAny = $true
 
        if (Test-Path -Path $helperExe -PathType Leaf) {

            Start-Process -FilePath $helperExe -ArgumentList "/S" -Wait -NoNewWindow

        }
 
        if (Test-Path -Path $firefoxDir) {

            Remove-Item -Path $firefoxDir -Recurse -Force -ErrorAction SilentlyContinue

        }
 
        Write-Output "Removed Firefox from $firefoxDir"

    }

}
 
if (-not $foundAny) {

    Write-Output "Firefox not found in any user AppData\Local\Mozilla Firefox folder. No action taken."

}
 
exit 0
 