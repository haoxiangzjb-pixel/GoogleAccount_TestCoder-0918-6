import os
import random
import string

def generate_powershell_script():
    # PowerShell脚本内容，用于获取当前用户信息
    powershell_content = '''# 获取当前用户信息
Write-Host "当前用户信息："

# 获取当前用户名
$username = $env:USERNAME
Write-Host "用户名: $username"

# 获取用户域（如果适用）
$userdomain = $env:USERDOMAIN
Write-Host "用户域: $userdomain"

# 获取用户全名
$fullname = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$username'").FullName
Write-Host "全名: $fullname"

# 获取用户主目录
$userprofile = $env:USERPROFILE
Write-Host "用户主目录: $userprofile"

# 获取计算机名
$computername = $env:COMPUTERNAME
Write-Host "计算机名: $computername"

# 获取当前时间
$currentTime = Get-Date
Write-Host "获取时间: $currentTime"
'''

    # 生成随机文件名
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"{random_name}.ps1"
    
    # 写入PowerShell脚本到文件
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(powershell_content)
    
    print(f"PowerShell脚本已保存到: {filename}")
    return filename

if __name__ == "__main__":
    generate_powershell_script()