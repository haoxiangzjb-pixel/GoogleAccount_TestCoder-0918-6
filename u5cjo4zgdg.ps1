# PowerShell script to get current user information
Write-Host "Getting current user information..."

# Get the current user
$currentUserName = $env:USERNAME
$currentUserDomain = $env:USERDOMAIN
$currentUserSID = (Get-WmiObject -Class Win32_ComputerSystem).UserName

Write-Host "Username: $currentUserName"
Write-Host "Domain: $currentUserDomain"

# Get additional user information using WMI
$userInfo = Get-WmiObject -Class Win32_UserAccount | Where-Object {$_.Name -eq $currentUserName}

if ($userInfo) {
    Write-Host "Full Name: $($userInfo.FullName)"
    Write-Host "Description: $($userInfo.Description)"
    Write-Host "SID: $($userInfo.SID)"
    Write-Host "Account Type: $($userInfo.AccountType)"
    Write-Host "Disabled: $($userInfo.Disabled)"
    Write-Host "Local Account: $($userInfo.LocalAccount)"
    Write-Host "Lockout: $($userInfo.Lockout)"
}

# Alternative method using .NET
Write-Host "`nAlternative method using .NET:"
$identity = [System.Security.Principal.WindowsIdentity]::GetCurrent()
Write-Host "User Name: $($identity.Name)"
Write-Host "User Type: $($identity.UserType)"
Write-Host "Authentication Type: $($identity.AuthenticationType)"
Write-Host "Is Anonymous: $($identity.IsAnonymous)"
Write-Host "Is Guest: $($identity.IsGuest)"
Write-Host "Is System: $($identity.IsSystem)"

# Get user groups
Write-Host "`nGroup Memberships:"
$identity.Groups | ForEach-Object {
    try {
        $groupName = $_.Translate([System.Security.Principal.NTAccount]).Value
        Write-Host "  - $groupName"
    } catch {
        Write-Host "  - $($_.Value) (Could not translate)"
    }
}