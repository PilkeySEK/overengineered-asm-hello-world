extern sys_write
extern strlen

global prints

; arguments:
; rdi: pointer to string
; rsi: length
print:
    mov rdx, 1
    call sys_write
    ret

; arguments:
; rdi: pointer to string
prints:
    call strlen
    mov rsi, rax
    call print
    ret
