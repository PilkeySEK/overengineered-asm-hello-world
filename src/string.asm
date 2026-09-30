; arguments:
; rdi: pointer to string
global strlen
strlen:
    xor rax, rax
    .loop:
        cmp byte [rdi+rax], 0
        je .done
        inc rax
        jmp .loop
    .done:
        ret