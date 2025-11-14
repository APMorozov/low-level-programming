%include "io64.inc"

 section .rodata 
    a: dd 2.0
    b: dd 1.0
    c: dd 3.0
    n: dw 5
    one: dd 1.0
    
section .bss
    y: resd 0

section .text
global main

factorial:
    cmp r8, 0
    je return_1
    mov rcx, 1
    mov rax, 1
    factorial_cycle_start:
        cmp rcx, r8
        jg factorial_cycle_end
        mul rcx
        inc rcx
        jmp factorial_cycle_start
    factorial_cycle_end:
    ret
    return_1:
    mov rax, 1
    ret

main:
    GET_DEC 4, r8
    call factorial
    PRINT_DEC 4, rax
    ret