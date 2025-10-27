# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserSID = (Get-WmiObject Win32_UserAccount -Filter "Name='$env:USERNAME'").SID
    HomeDirectory = $env:USERPROFILE
    FullName = (Get-WmiObject Win32_UserAccount -Filter "Name='$env:USERNAME'").FullName
    Description = (Get-WmiObject Win32_UserAccount -Filter "Name='$env:USERNAME'").Description
}

# Convert user info to string
$userInfoString = @"
Current User Information:
Username: $($currentUserInfo.UserName)
Domain: $($currentUserInfo.UserDomain)
Computer Name: $($currentUserInfo.ComputerName)
User SID: $($currentUserInfo.UserSID)
Home Directory: $($currentUserInfo.HomeDirectory)
Full Name: $($currentUserInfo.FullName)
Description: $($currentUserInfo.Description)
"@

# Generate random filename
$randomFileName = "user_info_" + (Get-Random -Maximum 10000) + ".ps1"

# Save user information to the randomly named file
$userInfoString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Current user information has been saved to: $randomFileName"
Write-Host $userInfoString