section .data
    struc Data1
        .int_field1:   resd 1
        .int_field2: resd 1 
        .int_field3: resd 1
        .int_field4: resq 1
    endstruc

    my_initialized_data1:
        istruc Data1
            at Data1.int_field1,   dd 2
            at Data1.int_field2, dd 12
            at Data1.int_field3, dd 12
            at Data1.int_field4, dd 128E3FB7h
        iend
        
      string   times 16 db 0


section .text
global main
main:
section .text
    global main
    EXTERN access3
main:
    lea rcx,[string] ; должн быть указатель 
    lea rdx,[my_initialized_data1] ; должн быть указатель 
    
    push rbp
    mov rbp, rsp
    sub rsp, 32
    call access3
    mov rsp, rbp
    pop rbp
    
    xor rax, rax
    ret