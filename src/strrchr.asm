section .text
    global strrchr
	
strrchr:
    xor rax, rax
    xor rbx, rbx
    cmp rdi, 0
    je return_null
    jmp loop

inc:
    mov rax, rbx

loop:
    cmp byte [rdi + rbx], 0
    je give_left
    inc rbx
    cmp byte [rdi + rbx], sil
    je inc
    jmp loop

give_left:
    cmp rax, 48
    je return_null
    add rdi, rax
    mov rax, rdi
    je return_value

return_value:
    ret

return_null:
    mov rax, 0
    ret