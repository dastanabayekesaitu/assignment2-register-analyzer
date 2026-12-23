section .data
    value_a dq 100
    value_b dq 250
    value_c dq 500
    byte_data db 0x3A
    word_data dw 0x1234

    numbers dq 10, 20, 30, 40, 50

    bit_a db 0x3C
    bit_b db 0x0F

section .bss
    direct_result resq 1
    indirect_result resq 1
    indexed_result resq 1
    second_result resq 1
    third_result resq 1
    fifth_result resq 1

    and_result resb 1
    or_result resb 1
    xor_result resb 1
    not_result resb 1

section .text
global main

main:

    mov rax, [rel value_a]
    mov rbx, [rel value_b]
    mov rcx, [rel value_c]
    mov al, [rel byte_data]
    mov dx, [rel word_data]

    mov rax, 0x123456789ABCDEF0

register_initial:
    nop

    mov al, 0x55

register_after_al:
    nop

    mov ax, 0x1122

register_after_ax:
    nop

    mov eax, 0xAABBCCDD

register_after_eax:
    nop

    mov rax, [rel value_a]
    mov rbx, [rel value_b]
    mov rcx, [rel value_c]

register_relationships:
    nop

    mov rax, rbx
    mov rcx, 100
    mov rdx, 0x1234

addressing_register:
    nop

    mov rax, [rel numbers]

addressing_direct:
    mov [rel direct_result], rax

    lea rbx, [rel numbers]
    mov rax, [rbx]

addressing_indirect:
    mov [rel indirect_result], rax

    lea rbx, [rel numbers]
    mov rcx, 2
    mov rax, [rbx + rcx*8]

addressing_indexed:
    mov [rel indexed_result], rax

    lea rbx, [rel numbers]
    mov rax, [rbx + 8]

addressing_second:
    mov [rel second_result], rax

    mov rax, [rbx + 16]

addressing_third:
    mov [rel third_result], rax

    mov rax, [rbx + 32]

addressing_fifth:
    mov [rel fifth_result], rax

    mov rax, 25
    sub rax, 25

flag_zero:
    nop

    mov ax, 3
    sub ax, 5

flag_carry_sign:
    nop

    mov al, 127
    add al, 1

flag_overflow:
    nop

    mov al, [rel bit_a]
    and al, [rel bit_b]

bitwise_and:
    mov [rel and_result], al

    mov al, [rel bit_a]
    or al, [rel bit_b]

bitwise_or:
    mov [rel or_result], al

    mov al, [rel bit_a]
    xor al, [rel bit_b]

bitwise_xor:
    mov [rel xor_result], al

    mov al, [rel bit_a]
    not al

bitwise_not:
    mov [rel not_result], al

program_end:
    xor eax, eax
    ret
