section .text
    global strcmp

strcmp:
    xor rax, rax
    xor rbx, rbx
    cmp rdi, 0
    je return_null
    cmp rsi, 0
    je return_null
    jmp loop

loop:
    cmp byte [rdi + rax], 0
    je return_value
    cmp byte [rsi + rax], 0
    je return_value
    mov r8b, [rsi + rax]
    cmp r8b, [rdi + rax]
    jne not_same
    inc rax
    jmp loop

return_value:
    sub rax, rax
    ret

not_same:
    mov r9b, [rsi + rax]
    sub r9b, r8b
    mov rax, r9b
    ret

return_null:
    mov rax, 0
    ret