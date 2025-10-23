section .text
    global add_numbers      ; Export the function to be callable from other programs

; Function: add_numbers
; Parameters: Two integers passed in EAX and EBX registers
; Returns: Sum of the two integers in EAX register
add_numbers:
    add eax, ebx            ; Add the values in EAX and EBX, store result in EAX
    ret                     ; Return to caller with result in EAX