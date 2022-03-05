section .text
    global strcmp
	
strcmp:
    xor rax, rax

loop:
    cmp byte [rdi + rax], 0
    je return_value
    cmp byte [rsi + rax], 0
    je return_value
    cmp rdi, rsi
    je not_same
    inc rax
    jmp loop

not_same:
    mov rax, 48
    ret

return_value:
    mov rax, 1
    ret