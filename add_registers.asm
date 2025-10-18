section .text
    global _start

_start:
    ; 使用寄存器进行加法运算
    mov eax, 10      ; 将10放入EAX寄存器
    mov ebx, 20      ; 将20放入EBX寄存器
    add eax, ebx     ; EAX = EAX + EBX (结果是30)
    
    ; 将结果保存到内存位置（可选）
    mov [result], eax
    
    ; 退出程序
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核

section .data
    result dd 0      ; 定义一个双字(32位)数据位置存储结果