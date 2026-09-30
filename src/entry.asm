extern main
extern sys_exit

section .text
global _start
_start:
    xor rbp, rbp
    call main

    ; exit code 0
    mov rdi, 0
    call sys_exit
    ; unreachable
