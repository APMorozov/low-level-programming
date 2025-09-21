%include "io64.inc"

section .bss
    matrix: resb 10000 ;    char matrix[100000];
section .text
global main
main:
;    int n = 2; r8
;    int i = 0; r9
;    int j; r10
;    int k; r11 --
;    int sum_j_curr_size; r12
;    int sum_i_curr_size; r13
;    int mult_i_n; r14
;    int neg_value; ?было r15 Попробую без него по логике должен перезаписаться 
;    int mult_sum_n; r15
;    int current_size = 1; RBX заменить на r11
;    matrix[mult_i_n + j]; r11 ++ заменить на bl


GET_DEC 8, r11;    scanf_s("%d", &k);
sub r11, 1;    --k;
mov r9, 0
mov r8, 2
pow_cycle_start:
cmp r9, r11;    if (i >= k) goto pow_cycle_end;
jge pow_cycle_end
shl r8, 1 ;    n = n * 2;
inc r9;    ++i;
jmp pow_cycle_start;    goto pow_cycle_start;
pow_cycle_end:
;
;
;
mov byte [matrix], 1;    matrix[0] = 1;
mov r11, 1
cycle1_start:
cmp r11, r8;    if (current_size >= n) goto cycle1_end;
jge cycle1_end
mov r9, 0;        i = 0;
outer_cycle_start:
cmp r9, r11;        if (i >= current_size) goto outer_cycle_end;
jge outer_cycle_end
mov r10, 0;        j = 0;
inner_cycle_start:
cmp r10, r11;        if (j >= current_size) goto inner_cycle_end;
jge inner_cycle_end
mov r12, r10;            sum_j_curr_size = j;
add r12, r11;            sum_j_curr_size += current_size;
mov rax, r9;            mult_i_n = i;
imul r8;            mult_i_n *= n;
mov r14, rax
mov bl, [matrix + r14 + r10]
;PRINT_DEC 4, r11
;NEWLINE
mov [matrix + r14 + r12], bl;            matrix[mult_i_n + sum_j_curr_size] = matrix[mult_i_n + j];
mov r13, r9;            sum_i_curr_size = i;
add r13, r11;            sum_i_curr_size += current_size;
mov rax, r13;            mult_sum_n = sum_i_curr_size;
imul r8
mov r15, rax;            mult_sum_n *= n;
mov [matrix + r15 + r10], bl;            matrix[mult_sum_n + j] = matrix[mult_i_n + j];
neg bl;            neg_value = -matrix[mult_i_n + j];
mov [matrix + r15 + r12], bl ;            matrix[mult_sum_n + sum_j_curr_size] = neg_value;
inc r10;            ++j;
jmp inner_cycle_start;            goto inner_cycle_start;
inner_cycle_end:
inc r9;            ++i;
jmp outer_cycle_start;            goto outer_cycle_start;
outer_cycle_end:
shl r11, 1;        current_size *= 2;
jmp cycle1_start;        goto cycle1_start;
cycle1_end:
;
;
mov r9, 0;    i = 0;
print_outer_cycle_start:
cmp r9, r8;    if (i >= n) goto print_outer_cycle_end;
jge print_outer_cycle_end
mov r10, 0;    j = 0;
print_inner_cycle_start:
cmp r10, r8;    if (j >= n) goto print_inner_cycle_end;
jge print_inner_cycle_end
mov rax, r9;            mult_i_n = i;
imul r8;            mult_i_n *= n;
PRINT_DEC 1, [matrix + rax + r10];            printf("%2d ", matrix[i*n + j]);
PRINT_CHAR ' '
inc r10;            ++j;
jmp print_inner_cycle_start;            goto print_inner_cycle_start;
print_inner_cycle_end:
NEWLINE;        printf("\n");
inc r9;        ++i;
jmp print_outer_cycle_start;        goto print_outer_cycle_start;
print_outer_cycle_end:
ret;    return 0;