 %include "io64.inc"

 
 section .rodata 
    a: dd 2.0
    b: dd 1.0
    c: dd 3.3
    n: dw 5
    one: dd 1.0

section .text
global main

pow:
    cmp r8, 0
    je return_1
    mov rdx, 1
    movss xmm0, xmm1
    start_pow_cycle:
    cmp rdx, r8
    jge end_pow_cycle
        mulss xmm0, xmm1
        inc rdx
    jmp start_pow_cycle
    end_pow_cycle:
    ret
    return_1:
    movss xmm0, [one]
    ret

main:
    GET_DEC 4, rax 
    movss xmm1, [c]
    mov r8, rax
    call pow
    cvtss2si r10 ,xmm0
    PRINT_DEC 4, r10
    ret