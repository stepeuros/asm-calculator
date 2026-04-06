section .data
    prompt db "Enter number: ",0
    prompt_len equ $-prompt
    result_msg db "Result: ",0
    result_len equ $-result_msg

section .bss
    num1 resb 4
    num2 resb 4
    res resb 4

section .text
    global _start

_start:
    ; Prompt for first number
    mov rax, 1        ; write
    mov rdi, 1        ; stdout
    mov rsi, prompt
    mov rdx, prompt_len
    syscall

    ; TODO: read number into num1 (simplified for demo)
    ; For mobile demo, we can “hardcode” numbers
    mov byte [num1], 5
    mov byte [num2], 3

    ; Add numbers
    mov al, [num1]
    add al, [num2]
    mov [res], al

    ; Print result
    mov rax, 1
    mov rdi, 1
    mov rsi, result_msg
    mov rdx, result_len
    syscall

    mov rax, 1
    mov rdi, 1
    mov rsi, res
    mov rdx, 1
    syscall

    ; Exit
    mov rax, 60
    xor rdi, rdi
    syscall
