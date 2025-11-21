%include "io64.inc"
extern printf
extern scanf
extern malloc
extern free

section .rodata
space_message db " ", 0
newline_message db 13, 10, 0 
num_message db "%d", 0


section .text
global main
main:
   
      ; Выделяем память для матрицы
    push rbp
    mov rbp, rsp
    sub rsp, 48
    
    
    mov rcx, 65536
    sub rsp, 32
    call malloc 

    
    mov rsi, rax  ; сохраняем matrix в rsi

    ; Считываем k

    mov byte [rbp - 16], '%'
    mov byte [rbp-15], 'd'
    mov byte [rbp-14], '0'
    lea rcx, [rbp-16]
    lea rdx, [rbp - 8]
    call scanf
    mov r11, [rbp - 8]

    
    dec r11            ; --k
    
    ; Вычисляем n = 2^k
    mov r8, 2          ; n = 2
    mov r9, 0
pow_cycle_start:
    cmp r9, r11
    jge pow_cycle_end
    shl r8, 1          ; n = n * 2
    inc r9
    jmp pow_cycle_start
pow_cycle_end:

    ; Инициализация матрицы Адамара
    mov byte [rsi], 1  ; matrix[0] = 1
    mov r11, 1         ; current_size = 1

cycle1_start:
    cmp r11, r8
    jge cycle1_end
    
    mov r9, 0          ; i = 0
outer_cycle_start:
    cmp r9, r11
    jge outer_cycle_end
    
    mov r10, 0         ; j = 0
inner_cycle_start:
    cmp r10, r11
    jge inner_cycle_end
    
    ; Вычисляем mult_i_n = i * n
    mov rax, r9
    imul rax, r8
    mov r14, rax       ; r14 = mult_i_n
    
    ; Вычисляем sum_j_curr_size = j + current_size
    mov r12, r10
    add r12, r11       ; r12 = sum_j_curr_size
    
    ; matrix[mult_i_n + j] -> rbx
    mov rax, r14
    add rax, r10
    mov bl, [rsi + rax]  ; bl = matrix[mult_i_n + j]
    
    ; matrix[mult_i_n + sum_j_curr_size] = matrix[mult_i_n + j]
    mov rax, r14
    add rax, r12
    mov [rsi + rax], bl
    
    ; Вычисляем sum_i_curr_size = i + current_size
    mov r13, r9
    add r13, r11       ; r13 = sum_i_curr_size
    
    ; Вычисляем mult_sum_n = sum_i_curr_size * n
    mov rax, r13
    imul rax, r8
    mov r15, rax       ; r15 = mult_sum_n
    
    ; matrix[mult_sum_n + j] = matrix[mult_i_n + j]
    mov rax, r15
    add rax, r10
    mov [rsi + rax], bl
    
    ; matrix[mult_sum_n + sum_j_curr_size] = -matrix[mult_i_n + j]
    neg bl
    mov rax, r15
    add rax, r12
    mov [rsi + rax], bl
    
    inc r10
    jmp inner_cycle_start

inner_cycle_end:
    inc r9
    jmp outer_cycle_start

outer_cycle_end:
    shl r11, 1         ; current_size *= 2
    jmp cycle1_start

cycle1_end:

    ; Печать матрицы
    mov r12, r8        ; r12 = n
    mov r13, 0         ; i = 0

print_outer_cycle_start:
    cmp r13, r12
    jge print_outer_cycle_end
    
    mov r14, 0         ; j = 0

print_inner_cycle_start:
    cmp r14, r12
    jge print_inner_cycle_end
    
    ; Вычисляем offset = i*n + j
    mov rax, r13
    imul rax, r12
    add rax, r14
    
    ; Печать числа

    lea rcx, [num_message]
    movsx rdx, byte [rsi + rax]
    call printf

    
    ; Печать пробела
    lea rcx, [space_message]
    call printf
    
    inc r14
    jmp print_inner_cycle_start

print_inner_cycle_end:
    ; Новая строка
    lea rcx, [newline_message]
    call printf
    
    inc r13
    jmp print_outer_cycle_start

print_outer_cycle_end:

    ; Освобождаем память
    mov rcx, rsi
    call free

    mov rsp, rbp
    pop rbp

   
    ret