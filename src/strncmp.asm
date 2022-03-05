section .text
    global strncmp
	
strncmp:
    xor rax, rax

loop:
    cmp byte [rdi + rax], 0
    je check
    cmp rax, rdx
    je check
    inc rax
    jmp loop

check:
    cmp byte [rdi + rax], sil
    je same
    jmp return_value

same:
    xor rax, rax
    ret

return_value:
    mov rax, -1
    ret