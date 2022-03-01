section .text
    global strncmp
	
strncmp:
    xor rax, rax

loop:
    cmp byte [rdi + rax], 0
    je return_value
    cmp byte [rsi + rax], 0
    je return_value
    cmp rax, rdx
    je check
    inc rax
    jmp loop

check:
    cmp rdi, rsi
    je not_same
    jmp return_value

not_same:
    mov rax, 0
    ret

return_value:
    mov rax, 1
    ret