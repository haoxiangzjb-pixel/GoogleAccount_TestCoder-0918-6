# PowerShell script to get list of processes and save to a file with random name

# Generate a random filename
$randomName = [System.IO.Path]::GetRandomFileName() + ".txt"
$outputPath = Join-Path $PSScriptRoot $randomName

# Get list of processes and export to the file with random name
Get-Process | Out-File -FilePath $outputPath -Encoding UTF8

Write-Output "Process list saved to: $outputPath"