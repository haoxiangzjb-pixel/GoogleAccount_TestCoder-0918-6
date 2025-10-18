section .text
    global _start

_start:
    ; 使用多个寄存器进行加法运算
    mov eax, 5       ; 将5放入EAX寄存器
    mov ebx, 10      ; 将10放入EBX寄存器
    mov ecx, 15      ; 将15放入ECX寄存器
    mov edx, 20      ; 将20放入EDX寄存器
    
    ; 计算总和
    add eax, ebx     ; EAX = EAX + EBX = 5 + 10 = 15
    add eax, ecx     ; EAX = EAX + ECX = 15 + 15 = 30
    add eax, edx     ; EAX = EAX + EDX = 30 + 20 = 50
    
    ; 将最终结果保存到内存
    mov [sum], eax
    
    ; 退出程序
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核

section .data
    sum dd 0         ; 定义一个双字(32位)数据位置存储总和