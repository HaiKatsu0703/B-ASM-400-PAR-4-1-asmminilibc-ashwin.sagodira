section .text
    global strchr
	
strchr:
    xor rax, rax
    cmp rdi, 0
    je return_null
    jmp loop

loop:
    cmp byte [rdi + rax], sil
    je give_left
    cmp byte [rdi + rax], 0
    je return_null
    inc rax
    jmp loop

give_left:
    add rdi, rax
    mov rax, rdi
    je return_value

return_value:
    ret

return_null:
    xor rax, rax
    ret