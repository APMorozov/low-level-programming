section .data
    struc Data
        .int_field:   resq 1
        .float_field1: resd 1
        .float_field2: resd 1
    endstruc


    my_initialized_data:
        istruc Data
            at Data.int_field,   dq 2 
            at Data.float_field1, dd 4.0 
            at Data.float_field2, dd 2.0 
        iend
        
    vector: dq -1.0

section .text
    global main
    EXTERN access6
main:
    lea rcx, [my_initialized_data]
    mov r8d, 5
    movq xmm1, [vector] 
    push rbp
    mov rbp, rsp
    sub rsp, 32
    call access6
    mov rsp, rbp
    pop rbp
    
    xor rax, rax
    ret