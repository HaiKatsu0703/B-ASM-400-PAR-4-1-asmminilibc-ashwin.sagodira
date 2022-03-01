section .text
    global strrchr
	
strrchr:
    xor rax, rax
    xor rbx, rbx
    xor rcx, rcx

loop:
    movsx eax, byte [rdi + rbx]
    cmp eax, 0
    je give_left
    cmp eax, esi
    mov rcx, rbx
    inc rbx
    jne loop

give_left:
    movsx eax, byte [rdi + rcx]
    mov rax, rdi
    add rax, rcx
    je return_value

return_value:
    ret