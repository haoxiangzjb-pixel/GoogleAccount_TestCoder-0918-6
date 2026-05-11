; Programa em assembly x86_64 que armazena dados na memória e salva em arquivo com nome aleatório
section .data
    ; Dados a serem armazenados
    data_to_save db 'Hello from Assembly!', 0xA  ; Dados + newline
    data_len equ $ - data_to_save
    
    ; Nome do arquivo (será gerado aleatoriamente)
    filename_template db '/tmp/data_XXXXXXXX', 0
    
    ; Syscall numbers para Linux x86_64
    SYS_OPEN  equ 2
    SYS_WRITE equ 1
    SYS_CLOSE equ 3
    SYS_GETRANDOM equ 318
    
    ; Flags para open
    O_CREAT equ 64
    O_WRONLY equ 1
    O_TRUNC equ 512
    
    ; Mode flags
    MODE equ 0644

section .bss
    filename resb 64
    random_bytes resb 8
    fd resq 1

section .text
    global _start

_start:
    ; Gerar nome aleatório para o arquivo
    call generate_filename
    
    ; Abrir/criar o arquivo
    mov rax, SYS_OPEN
    lea rdi, [filename]      ; caminho do arquivo
    mov rsi, O_CREAT | O_WRONLY | O_TRUNC  ; flags
    mov rdx, MODE            ; modo
    syscall
    
    ; Salvar file descriptor
    mov [fd], rax
    mov r12, rax             ; guardar fd em r12
    
    ; Escrever dados no arquivo
    mov rax, SYS_WRITE
    mov rdi, r12             ; fd
    lea rsi, [data_to_save]  ; buffer
    mov rdx, data_len        ; tamanho
    syscall
    
    ; Fechar arquivo
    mov rax, SYS_CLOSE
    mov rdi, r12
    syscall
    
    ; Imprimir nome do arquivo criado (para informação)
    mov rax, SYS_WRITE
    mov rdi, 1               ; stdout
    lea rsi, [filename]
    mov rdx, 26              ; tamanho aproximado do nome
    syscall
    
    ; Exit
    mov rax, 60
    xor rdi, rdi
    syscall

; Função para gerar nome de arquivo aleatório
generate_filename:
    ; Copiar template para filename
    lea rsi, [filename_template]
    lea rdi, [filename]
    mov rcx, 20              ; tamanho do template
    rep movsb
    
    ; Gerar bytes aleatórios
    mov rax, SYS_GETRANDOM
    lea rdi, [random_bytes]
    mov rsi, 8
    xor rdx, rdx
    syscall
    
    ; Converter bytes aleatórios para hex e colocar no nome
    lea rsi, [random_bytes]
    lea rdi, [filename + 10] ; posição dos X's no template
    
    mov rcx, 8               ; 8 bytes aleatórios
convert_loop:
    mov al, [rsi]
    
    ; Nibble alto
    shr al, 4
    call nibble_to_hex
    mov [rdi], al
    inc rdi
    
    ; Nibble baixo
    mov al, [rsi]
    and al, 0x0F
    call nibble_to_hex
    mov [rdi], al
    inc rdi
    
    inc rsi
    loop convert_loop
    
    ; Adicionar null terminator
    mov byte [rdi], 0
    ret

; Converte nibble (0-15) para caractere hex (0-9, A-F)
nibble_to_hex:
    cmp al, 10
    jl .is_digit
    add al, 'A' - 10
    ret
.is_digit:
    add al, '0'
    ret
