section .text
    global strcmp

strcmp:
    xor rax, rax
    xor rbx, rbx
    xor r8, r8

loop:
    cmp byte [rdi + rax], 0
    je loop_rbx
    cmp byte [rsi + r8], 0
    je loop_rbx
    cmp rdi, rsi
    jne loop_rbx
    inc rax
    inc r8
    jmp loop

loop_rbx:
    cmp byte [rsi + rbx], 0
    je loop_rax
    inc rbx
    xor rax, rax
    jmp loop_rbx

loop_rax:
    cmp byte [rdi + rax], 0
    je return_value
    inc rax
    jmp loop_rax


return_value:
    sub rax, rbx
    ret