; x86 Assembly program to calculate sum using registers
section .data
    num1 dd 15          ; First number
    num2 dd 25          ; Second number
    result dd 0         ; Storage for result

section .text
    global _start

_start:
    ; Load values into registers
    mov eax, [num1]     ; Load first number into EAX
    mov ebx, [num2]     ; Load second number into EBX
    
    ; Add the numbers
    add eax, ebx        ; EAX = EAX + EBX
    
    ; Store the result
    mov [result], eax   ; Store sum in result variable
    
    ; Exit program
    mov eax, 1          ; sys_exit system call
    xor ebx, ebx        ; Exit status 0
    int 0x80            ; Call kernel