section .text
    global strcmp

strcmp:
    xor rax, rax
    xor rbx, rbx

loop:
    cmp byte [rdi + rax], 0
    je return_value
    cmp byte [rsi + rax], 0
    je return_value
    cmp rdi, rsi
    je same
    inc rax
    jmp loop

same:
    mov rax, 0
    ret

inc:
    inc rax
incr:
    inc rbx

loop_rax:
    cmp byte [rdi + rax], 0
    je inc
    cmp byte [rdi + rax - 1], 0
    je loop_rbx
    jmp loop_rax

loop_rbx:
    cmp byte [rsi + rbx], 0
    je incr
    cmp byte [rsi + rbx - 1], 0
    je return_value
    jmp loop_rbx

return_value:
    sub rax, rbx
    ret