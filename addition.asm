section .data
    num1 dd 10          ; 第一个数
    num2 dd 20          ; 第二个数

section .bss
    result resd 1       ; 用于存储结果的空间

section .text
    global _start

_start:
    ; 将num1加载到EAX寄存器
    mov eax, [num1]
    
    ; 将num2加载到EBX寄存器
    mov ebx, [num2]
    
    ; 计算EAX + EBX，结果存储在EAX中
    add eax, ebx
    
    ; 将结果存储到result变量中
    mov [result], eax

    ; 程序退出
    mov eax, 1          ; sys_exit系统调用号
    mov ebx, 0          ; 退出状态
    int 0x80            ; 调用内核