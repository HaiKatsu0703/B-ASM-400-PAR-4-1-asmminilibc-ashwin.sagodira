section .text
    global memcpy
	
memcpy:
    xor rax, rax
    xor rbx, rbx

;loop:
;    cmp rbx,rdx
;    je return_value
;    inc rbx
;    je loop
;
;return_value:
;    movsx eax, byte [rdi + rbx]
;    mov rax, rdi
;    ret

return_value:
    ret