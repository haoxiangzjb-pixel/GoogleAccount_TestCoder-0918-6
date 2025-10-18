# PowerShell脚本：获取当前用户信息
Write-Host "当前用户信息："

# 获取当前用户名
$username = $env:USERNAME
Write-Host "用户名: $username"

# 获取当前用户域（如果适用）
$userdomain = $env:USERDOMAIN
Write-Host "用户域: $userdomain"

# 获取用户全名（如果在AD中配置）
$fullname = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$username'").FullName
if ($fullname) {
    Write-Host "全名: $fullname"
} else {
    Write-Host "全名: 未配置"
}

# 获取用户SID
try {
    $currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
    $sid = $currentUser.User.Value
    Write-Host "SID: $sid"
} catch {
    Write-Host "无法获取SID"
}

# 获取用户组成员信息
try {
    $groups = (Get-WmiObject win32_groupuser -Filter "partcomponent=""win32_useraccount.domain='$userdomain',name='$username'""").groupcomponent
    Write-Host "用户组:"
    foreach ($group in $groups) {
        $groupName = ($group -split '=')[1].Trim('"')
        Write-Host "  - $groupName"
    }
} catch {
    Write-Host "无法获取用户组信息"
}

# 显示用户主目录
Write-Host "主目录: $env:USERPROFILE"