$gitDir = "C:\Users\hi\AppData\Local\Programs\Git"
if (!(Test-Path $gitDir)) {
    New-Item -ItemType Directory -Path $gitDir -Force | Out-Null
}

$zipPath = "$env:TEMP\mingit.zip"
$url = "https://github.com/git-for-windows/git/releases/download/v2.45.2.windows.1/MinGit-2.45.2-64-bit.zip"

Write-Host "Downloading MinGit..."
$wc = New-Object System.Net.WebClient
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$wc.DownloadFile($url, $zipPath)

Write-Host "Extracting MinGit to $gitDir..."
Expand-Archive -Path $zipPath -DestinationPath $gitDir -Force

Write-Host "MinGit extraction complete."
& "$gitDir\cmd\git.exe" --version
