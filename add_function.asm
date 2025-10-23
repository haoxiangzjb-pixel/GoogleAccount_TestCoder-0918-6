section .text
    global add_numbers

; Function to add two integers
; Parameters: 
;   rdi - first number
;   rsi - second number
; Returns: rax - sum of the two numbers
add_numbers:
    mov rax, rdi    ; Move first parameter to rax
    add rax, rsi    ; Add second parameter to rax
    ret             ; Return with result in rax