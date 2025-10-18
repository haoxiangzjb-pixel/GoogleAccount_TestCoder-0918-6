# PowerShell script that generates another PowerShell script with current user info
# Get current user details
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    ProfileDirectory = $env:USERPROFILE
}

# Create a randomly named .ps1 file
$randomNumber = Get-Random -Maximum 1000000
$randomFileName = "user_info_$randomNumber.ps1"

# Content for the new PowerShell script
$newScriptContent = @"
# Generated PowerShell script with user information
# User Information:
Write-Host "User Information:" -ForegroundColor Green
Write-Host "Username: $($currentUserInfo.UserName)"
Write-Host "User Domain: $($currentUserInfo.UserDomain)"
Write-Host "Computer Name: $($currentUserInfo.ComputerName)"
Write-Host "Profile Directory: $($currentUserInfo.ProfileDirectory)"
"@

# Write the content to the randomly named file
Set-Content -Path $randomFileName -Value $newScriptContent -Encoding UTF8

Write-Host "Created PowerShell script: $randomFileName" -ForegroundColor Yellow
Write-Host "The script contains current user information." -ForegroundColor Green