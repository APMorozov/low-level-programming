%include "io64.inc"

 section .rodata 
    ;1
    a: dd 3.0 ; это x для первого задания
    n: dw 25
    one: dd 1.0
    
    ;2
    vector1: dd 0.0, 2.0, 0.0, 0.0
    vector2: dd 3.0, 5.0, 0.0, 0.0
    
    ;3
    b: dd 2.0

    ;4
    e: dd 2.718280
    del: dd 2.0
    y: dd 0.5
    
    
section .text
global main

factorial:
    cmp r8, 0
    je factorial_return_1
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
    factorial_return_1:
    mov rax, 1
    ret

pow:
    cmp r8, 0
    je pow_return_1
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
    pow_return_1:
    movss xmm0, [one]
    ret


main:
    ;1
    ; результат функций pow возращается в регистр xmm0 , xmm1 лежит x    
    ; результат функций factorial возращается в регистр rax
    ;xmm2 вычисленная экспонента
    movss xmm1, [a]
    mov r8, 0 ; индекс k для разложения в ряд 
    start_series:
    
        cmp r8d, [n]
        jge end_series
        
            call pow
            call factorial
            cvtsi2ss xmm3, rax
            divss xmm0, xmm3
            addss xmm2, xmm0
            inc r8

            
        jmp start_series
        
    end_series:        
    ;2.1
    ;xmm2 - значение косинуса
    xorps xmm2, xmm2
    movss xmm0, [vector1]
    movss xmm1, [vector2]
    xorps xmm5, xmm5
    movss xmm5, xmm0
    mulss xmm5, xmm1; xmm5 = xa * xb
    movss xmm3, [vector1 + 4]
    movss xmm4, [vector2 + 4]
    xorps xmm6, xmm6
    movss xmm6, xmm3
    mulss xmm6, xmm4; xmm6 = ya * yb
    movss xmm7, xmm0
    movss xmm8, xmm3
    mulss xmm7, xmm7
    mulss xmm8, xmm8
    addss xmm8, xmm7; xmm8 = xa^2 + ya^2
    sqrtss xmm8, xmm8
    
    
    movss xmm7, xmm1
    movss xmm9, xmm4
    mulss xmm7, xmm7
    mulss xmm9, xmm9
    addss xmm9, xmm7
    sqrtss xmm9, xmm9; xmm9 = sqrt(xb^2 + yb^2)
    
    addss xmm5, xmm6
    movss xmm2, xmm5
    mulss xmm9, xmm8
    divss xmm2, xmm9 

    ;2.2
    xorps xmm0, xmm0
    xorps xmm1, xmm1
    xorps xmm2, xmm2
    xorps xmm3, xmm3
    xorps xmm4, xmm4
    xorps xmm5, xmm5
    xorps xmm6, xmm6
    xorps xmm7, xmm7
    
    movups xmm0, [vector1]
    movups xmm1, [vector2]
    
    movups xmm2, xmm0
    mulps xmm2, xmm1        ; xmm2 = [x1*x2, y1*y2, z1*z2, w1*w2]
    

    movups xmm3, xmm2
    haddps xmm3, xmm3  ;xmm3 = [x1*x2 + y1*y2, z1*z2 + w1*w2]
    haddps xmm3, xmm3       ;xmm3 = [x1*x2+y1*y2+z1*z2+w1*w2]
    
    movups xmm4, xmm0 
    mulps xmm4, xmm4  
    movaps xmm5, xmm4
    haddps xmm5, xmm5
    haddps xmm5, xmm5
    sqrtps xmm5, xmm5       ; xmm5 = len(vector1)
    

    movups xmm6, xmm1 
    mulps xmm6, xmm6
    movaps xmm7, xmm6
    haddps xmm7, xmm7
    haddps xmm7, xmm7
    sqrtps xmm7, xmm7       ; xmm7 = len(vector2)
    

    mulps xmm5, xmm7
    
 
    divps xmm3, xmm5        ; xmm3[0] = cos(x)
    
    
    ;3
    fld1
    fld dword[a]
    fyl2x
    fld dword[b]
    fadd
    fld1
    fpatan
    fstp st0

    
    ;4
    fld dword[b]
    fld dword[e]
    fyl2x ;b*log2(e)
    fld1
    fld st1
    fprem
    f2xm1
    fadd
    fscale
    fstp st1
    
    
    ;mov rax, b
    fld dword[b]
    fchs               
    fld dword[e]
    fyl2x
    fld1
    fld st1
    fprem
    f2xm1
    fadd
    fscale
    fstp st1
    fsub st1, st0
    fstp st0
    fld dword[del]
    fdiv
    fld dword[a]
    fsub
    fld dword[y]
    fcomip st1
    ja more
        PRINT_DEC 4, 0
        jmp skip_more
     
    more:
        PRINT_DEC 4, 1
    skip_more:
    ret    
    
    