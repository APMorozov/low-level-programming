%include "io64.inc"

section .bss
    matrix: resb 10000 
section .text
global main
main:
;    int n = 2 r8
;    int i = 0; r9
;    int j; r11
;    int k; edx


GET_DEC 4, edx

lea edx, [edx - 1]


mov r8, 2


mov r9, 0
pow_cycle_start:
cmp r9d, edx
jge pow_cycle_end
lea r8, [r8 * 2]
add r9d, 1;    ++i;
jmp pow_cycle_start
pow_cycle_end:


mov byte[matrix], 1
mov r10, 1;    int current_size = 1; r10
cycle1_start:
cmp r10, r8;    if (current_size >= n) goto cycle1_end;
jge cycle1_end
mov r9, 0;        i = 0;
outer_cycle_start:
cmp r9, r10;        if (i >= current_size) goto outer_cycle_end;
jge outer_cycle_end
mov r11, 0;        j = 0;
inner_cycle_start:
cmp r11, r10;        if (j >= current_size) goto inner_cycle_end;
jge inner_cycle_end
mov rax, r9
PRINT_DEC 8, r9
NEWLINE
PRINT_DEC 8, rax
NEWLINE
mov rbx, r8
PRINT_DEC 8, rbx
NEWLINE
mul rbx
mov rbx, 0
mov bl, [matrix + rax + r11]
PRINT_DEC 8, rax
NEWLINE
PRINT_DEC 8, bl
NEWLINE
mov r15, rax
mov rax, r10
add rax, r11 
mov [matrix + r15 + rax], bl;            matrix[i][j + current_size] = matrix[i][j];ПОЧИНИТЬ НЕ ПОДДЕРЖИВАЕТСЯ R9*R8
mov rcx, 0
add rcx, r9
add rcx, r10
mov r12, rcx
mov rax, r12
mov r15, r8
mul r15
mov [matrix + rax + r11], bl;            matrix[i + current_size][j] = matrix[i][j]; ПОЧИНИТЬ НЕ ПОДДЕРЖИВАЕТСЯ R12*R8
neg bl
mov r13, rcx
mov rcx, 0
add rcx, r11
add rcx, r10
mov r14, rcx
mov [matrix + r13 + r14], bl;            matrix[i + current_size][j + current_size] = -matrix[i][j];
add r11,1;            ++j;
jmp inner_cycle_start;            goto inner_cycle_start;
inner_cycle_end:
add r9, 1;            ++i;
jmp outer_cycle_start;            goto outer_cycle_start;
outer_cycle_end:
shl r10, 1;        current_size *= 2;
jmp cycle1_start;        goto cycle1_start;
cycle1_end:
;
;
mov r9, 0;    i = 0;
print_outer_cycle_start:
cmp r9, r8;    if (i >= n) goto print_outer_cycle_end;
jge print_outer_cycle_end
mov r11, 0;    j = 0;
print_inner_cycle_start:
cmp r11, r8;    if (j >= n) goto print_inner_cycle_end;
jge print_inner_cycle_end
PRINT_DEC 1, [matrix + r15 + r11];            printf("%2d ", matrix[i][j]); ПОЧИНИТЬ НЕ ПОДДЕРЖИВАЕТСЯ R9*R8
PRINT_CHAR ' '
PRINT_CHAR ' '
add r11, 1;            ++j;
jmp print_inner_cycle_start;            goto print_inner_cycle_start;
print_inner_cycle_end:
NEWLINE;        printf("\n");
add r9, 1;        ++i;
jmp print_outer_cycle_start;        goto print_outer_cycle_start;
print_outer_cycle_end:
ret
;}