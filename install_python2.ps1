$installer = "$env:TEMP\python-3.11.9-amd64.exe"
$targetDir = "C:\Users\hi\AppData\Local\Programs\Python\Python311"
$logFile = "$env:TEMP\python_install.log"
Write-Host "Installing to $targetDir..."
$proc = Start-Process -FilePath $installer -ArgumentList "/passive", "InstallAllUsers=0", "TargetDir=$targetDir", "Include_test=0", "Include_pip=1", "Include_launcher=0", "/log", $logFile -PassThru -Wait
Write-Host "ExitCode: $($proc.ExitCode)"
if (Test-Path $logFile) {
    Get-Content $logFile -Tail 20
}
