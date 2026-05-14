# File path to local temp folder
$appDataTempFolder = "$env:USERPROFILE\AppData\Local\Temp\*"

# Deletes what it can from the Local Temp folder
Remove-Item $appDataTempFolder -Recurse -Force -ErrorAction SilentlyContinue
Write-Host "Files & Folders deleted from $appDataTempFolder" -ForegroundColor Green

# Remove both Files & Folders from Windows Temp file directory
# Prompts the user to enter in their Admin Credentials
Start-Process powershell -Verb RunAs -ArgumentList "-NoProfile -Command `"Remove-Item 'C:\Windows\Temp\*' -Recurse -Force -ErrorAction SilentlyContinue`""
Write-Host "Files & Folders deleted from C:\Windows\Temp" -ForegroundColor Green

# Clears all contents from Recycling Bin
Clear-RecycleBin -Force

# Displaying the top 5 items on the C Drive but excluding C:\Windows\ to show to the user.
Get-ChildItem C:\ -Recurse -File -ErrorAction SilentlyContinue | Where-Object { $_.FullName -notlike "C:\Windows\*" } | Sort-Object Length -Descending |
Select-Object -First 5 FullName, @{Name="Size(GB)";Expression={[math]::Round($_.Length / 1GB, 2)}}
