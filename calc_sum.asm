; x86 Assembly program to calculate sum using registers
section .data
    ; Define two numbers to add
    first_num dd 42       ; First number
    second_num dd 58      ; Second number
    sum_result dd 0       ; Variable to store the sum

section .text
    global _start

_start:
    ; Load the first number into register EAX
    mov eax, [first_num]  ; EAX now contains first number
    
    ; Load the second number into register EBX
    mov ebx, [second_num] ; EBX now contains second number
    
    ; Perform addition: EAX = EAX + EBX
    add eax, ebx          ; EAX now contains the sum
    
    ; Store the result in memory location sum_result
    mov [sum_result], eax ; Save the sum to memory
    
    ; Exit the program
    mov eax, 1            ; System call for exit
    xor ebx, ebx          ; Exit status 0
    int 0x80              ; Invoke system call