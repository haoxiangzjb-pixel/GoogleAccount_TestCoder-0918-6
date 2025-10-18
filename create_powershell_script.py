import os
import random
import string

def generate_random_filename():
    """生成一个随机的.ps1文件名"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.ps1"

def create_powershell_user_info_script():
    """创建获取当前用户信息的PowerShell脚本"""
    powershell_script = '''# 获取当前用户信息
Write-Host "当前用户信息："

# 获取当前用户名
$username = $env:USERNAME
Write-Host "用户名: $username"

# 获取用户域（如果适用）
$userdomain = $env:USERDOMAIN
Write-Host "用户域: $userdomain"

# 获取用户全名（如果在AD中设置）
$fullname = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$username'").FullName
if ($fullname) {
    Write-Host "全名: $fullname"
} else {
    Write-Host "全名: 未设置"
}

# 获取用户SID
$sid = (New-Object System.Security.Principal.NTAccount($username)).Translate([System.Security.Principal.SecurityIdentifier]).Value
Write-Host "SID: $sid"

# 获取用户主目录
$userprofile = $env:USERPROFILE
Write-Host "用户主目录: $userprofile"

# 获取当前工作目录
$currentdir = Get-Location
Write-Host "当前目录: $currentdir"

# 获取用户的组成员身份
Write-Host "用户组:"
$groups = (Get-WmiObject -Class Win32_GroupUser | Where-Object {$_.PartComponent -like "*$username*"} | ForEach-Object {$_.GroupComponent}).Name
foreach ($group in $groups) {
    Write-Host "  - $group"
}
'''
    
    # 生成随机文件名
    filename = generate_random_filename()
    
    # 将PowerShell脚本写入文件
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(powershell_script)
    
    print(f"PowerShell脚本已创建: {filename}")
    return filename

if __name__ == "__main__":
    create_powershell_user_info_script()