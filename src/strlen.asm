section .text
    global strlen
	
strlen:
    xor rax, rax

loop:
    cmp byte [rdi + rax], 0
    je return_value
    inc rax
    jmp loop

return_value:
    ret