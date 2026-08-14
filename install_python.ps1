$wc = New-Object System.Net.WebClient
$installer = "$env:TEMP\python-3.11.9-amd64.exe"
Write-Host "Downloading Python 3.11.9..."
$wc.DownloadFile("https://www.python.org/ftp/python/3.11.9/python-3.11.9-amd64.exe", $installer)
Write-Host "Download complete. Installing..."
$proc = Start-Process -FilePath $installer -ArgumentList "/quiet", "InstallAllUsers=0", "PrependPath=1", "Include_test=0", "Include_pip=1", "AssociateFiles=1" -PassThru -Wait
Write-Host "Installation exited with code $($proc.ExitCode)"
