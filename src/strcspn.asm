section .text
    global strcspn
	
strcspn:
    xor rax, rax
    cmp rdi, 0
    je return_null
    cmp rsi, 0
    je return_null
    jmp return_value

return_value:
    ret

return_null:
    mov rax, 0
    ret