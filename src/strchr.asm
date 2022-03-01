section .text
    global strchr
	
strchr:
    xor rax, rax
    xor rbx, rbx

loop:
    movsx eax, byte [rdi + rbx]
    cmp eax, 0
    je return_value
    cmp eax, esi
    je give_left
    inc rbx
    jne loop

give_left:
    mov rax, rdi
    add rax, rbx
    je return_value

return_value:
    ret