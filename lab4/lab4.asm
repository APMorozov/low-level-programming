section .data
    var_20: dq -20h
    var_18: dq -18h
    var_10: dq -10h


section .text
global main

main:
push    rbp
mov     rbp, rsp
sub     rsp, 40h
mov     rax, 207373656363410Ah
mov     rdx, 0A6465746E617267h
mov     [rbp+var_20], rax
mov     [rbp+var_18], rdx
mov     [rbp+var_10], 0
xor     eax, eax
add     rsp, 40h
pop     rbp
ret