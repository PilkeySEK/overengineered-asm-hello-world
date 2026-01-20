extern strlen
extern sys_write
extern prints

section .data
message: db "Hello world", 10, 0

section .text
global main
main:
    mov rdi, message
    call prints
    ret
