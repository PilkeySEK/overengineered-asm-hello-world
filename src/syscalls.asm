global sys_write
global sys_exit

; arguments:
; rdx: file descriptor
; rsi: length
; rdi: pointer to string
sys_write:
    ; mov rdx (arg3) into rcx because we are modifying it later
    mov rcx, rdx
    mov rdx, rsi
    mov rsi, rdi
    ; restore arg3 into rdi
    mov rdi, rcx
    mov rax, 1
    syscall
    ret

; arguments:
; rdi: exit code
sys_exit:
    ; arg1 is expected to be in rdi already
    ; 60 = exit
    mov rax, 60
    syscall