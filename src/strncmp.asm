section .text
    global strncmp
	
strncmp:
    xor rax, rax
    cmp rdi, 0
    je return_null
    cmp rsi, 0
    je return_null

loop:
    cmp byte [rdi + rax], 0
    je same
    cmp rax, rdx
    je same
    mov r8b, [rsi + rax]
    cmp r8b, [rdi + rax]
    jne return_value
    inc rax
    jmp loop

check:
    cmp byte [rdi + rax], sil
    je same
    jmp return_value

same:
    sub rax, rax
    ret

return_value:
    mov r8b, [rdi + rax]
    mov r9b, [rsi + rax]
    sub r9b, r8b
    movsx rax, r9b
    ret

return_null:
    mov rax, 0
    ret