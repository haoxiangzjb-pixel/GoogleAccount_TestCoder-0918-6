# PowerShell script to get current user information
# Get current user details
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserSID = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").SID
    FullName = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").FullName
    Description = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").Description
    ProfileDirectory = $env:USERPROFILE
    LogonServer = $env:LOGONSERVER
}

# Display user information
Write-Host "Current User Information:" -ForegroundColor Green
Write-Host "===========================" -ForegroundColor Green
foreach ($key in $currentUserInfo.Keys) {
    Write-Host "$key : $($currentUserInfo[$key])"
}

# Save to a randomly named file
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".txt"
$currentUserInfo | Out-File -FilePath $randomFileName -Encoding UTF8
Write-Host "User information saved to: $randomFileName" -ForegroundColor Yellow