section .text
    global memset
	
memset:
    xor rax, rax
    xor rbx, rbx

loop:
    cmp rbx,rdx
    je return_value
    mov byte [rdi + rbx], sil
    inc rbx
    jmp loop

return_value:
    mov rax, rdi
    ret