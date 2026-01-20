extern main

section .text
global _start
_start:
    xor rbp, rbp
    call main


    ; exit code 0
    mov rdi, 0
    call exit

exit:
    ; arg1 is expected to be in rdi already
    ; 60 = exit
    mov rax, 60
    syscall