%include "io64.inc"
section .data
byte_value db 0x2A; 1 byte
word_value dw 0x1234; 2 bytes
dword_value dd 0x12345678; 4 bytes
qword_value dq 0x1122334455667788; 8 bytes
first_number dq 125; 8 bytes
second_number dq 8; 8 bytes
signed_number dq -37; 8 bytes, two's complement
MULTIPLIER equ 3; constant: no memory, just a name for 3
section .bss
; copies of loaded values
saved_byte resb 1
saved_word resw 1
saved_dword resd 1
saved_qword resq 1
saved_first resq 1
saved_second resq 1
; arithmetic results
add_result resq 1
sub_result resq 1
imul_result resq 1
quotient_result resq 1
remainder_result resq 1
signed_add_result resq 1
; 1 = all stored values match the originals
verify_status resq 1
section .text
global main
main:
    mov rbp, rsp
    xor eax, eax
    ret