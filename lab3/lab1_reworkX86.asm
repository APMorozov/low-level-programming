section .data
    scan_format db "%d", 0
    print_format db "%d ", 0
    newline db 10, 0

section .text
global main
extern printf, scanf, malloc, free

main:
    ; ebp-4 = k
    ; ebp-8 = n
    ; ebp-12 = current_size
    ; ebp-16 = i
    ; ebp-20 = j
    ; ebp-24 = sum_j_curr_size
    ; ebp-28 = sum_i_curr_size
    ; ebp-32 = matrix_ptr   

    push ebp
    mov ebp, esp
    sub esp, 40
    
    lea eax, [ebp-4]
    push eax
    push scan_format
    call scanf
    add esp, 8
    
    mov ecx, [ebp-4]
    mov eax, 1
    shl eax, cl
    mov [ebp-8], eax
    
    mov eax, 65536
    push eax
    call malloc
    add esp, 4
    mov [ebp-32], eax  ; matrix_ptr
    
    mov ecx, [ebp-32]
    mov byte [ecx], 1  ; matrix[0] = 1
    
    mov dword [ebp-12], 1 ; current_size = 1
    
    cycle1_start:
        mov eax, [ebp-12]
        cmp eax, [ebp-8]
        jge cycle1_end
        
        mov dword [ebp-16], 0 ; i = 0
        
        outer_cycle_start:
            mov eax, [ebp-16]
            cmp eax, [ebp-12]
            jge outer_cycle_end
            
            mov dword [ebp-20], 0 ; j = 0
            
            inner_cycle_start:
                mov eax, [ebp-20]
                cmp eax, [ebp-12]
                jge inner_cycle_end
                
                ; sum_j_curr_size = j + current_size
                mov eax, [ebp-20]
                add eax, [ebp-12]
                mov [ebp-24], eax
                
                ; mult_i_n = i * n
                mov eax, [ebp-16]
                imul eax, [ebp-8]
                mov ebx, eax  ; сохраняем в ebx
                
                ; matrix[mult_i_n + sum_j_curr_size] = matrix[mult_i_n + j]
                mov ecx, [ebp-32]  ; matrix_ptr
                mov edx, ebx       ; mult_i_n
                add edx, [ebp-20]  ; + j
                mov dl, [ecx + edx] ; matrix[mult_i_n + j]
                
                mov edi, ebx       ; mult_i_n
                add edi, [ebp-24]  ; + sum_j_curr_size
                mov [ecx + edi], dl
                
                ; sum_i_curr_size = i + current_size
                mov eax, [ebp-16]
                add eax, [ebp-12]
                mov [ebp-28], eax
                
                ; mult_sum_n = sum_i_curr_size * n
                imul eax, [ebp-8]
                mov esi, eax  ; mult_sum_n
                
                ; matrix[mult_sum_n + j] = matrix[mult_i_n + j]
                mov edi, esi
                add edi, [ebp-20]
                mov [ecx + edi], dl
                
                ; matrix[mult_sum_n + sum_j_curr_size] = -matrix[mult_i_n + j]
                neg dl
                mov edi, esi
                add edi, [ebp-24]
                mov [ecx + edi], dl
                
                inc dword [ebp-20]
                jmp inner_cycle_start
                
            inner_cycle_end:
                inc dword [ebp-16]
                jmp outer_cycle_start
                
        outer_cycle_end:
            shl dword [ebp-12], 1
            jmp cycle1_start
        
    cycle1_end:
        mov dword [ebp-16], 0 ; i = 0
    
print_outer_cycle_start:
    mov eax, [ebp-16]
    cmp eax, [ebp-8]
    jge print_outer_cycle_end
    
    mov dword [ebp-20], 0 ; j = 0
    
    print_inner_cycle_start:
        mov eax, [ebp-20]
        cmp eax, [ebp-8]
        jge print_inner_cycle_end
        
        ; matrix[i*n + j]
        mov eax, [ebp-16]
        imul eax, [ebp-8]
        add eax, [ebp-20]
        
        mov ecx, [ebp-32]
        movsx eax, byte [ecx + eax]
        
        push eax
        push print_format
        call printf
        add esp, 8
        
        inc dword [ebp-20]
        jmp print_inner_cycle_start
        
    print_inner_cycle_end:
        push newline
        call printf
        add esp, 4
        
        inc dword [ebp-16]
        jmp print_outer_cycle_start
    
print_outer_cycle_end:
    push dword [ebp-32]
    call free
    add esp, 4
    
    mov esp, ebp
    pop ebp
    ret