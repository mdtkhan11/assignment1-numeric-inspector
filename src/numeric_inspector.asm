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
mov rbp, rsp ; needed for correct debugging 
push rbx ;must be preserved, restored at the end
; ======== Part B ==========
; ======== Task 1 ==========    
mov rax, [first_number] ; 64-bit load
mov rbx, [second_number] ; 64-bit load
movzx r8, byte [byte_value] ; 8 bit zero-extended
movzx r9, word [word_value] ; 16 bit zero-extended
mov r10d, [dword_value] ; 32-bit write auto-zeroes upper 32 bits
mov r11, [qword_value] ; 64-bit load
; ======== Task 2 ========
mov [saved_first], rax
mov [saved_second], rbx
mov [saved_byte], r8b ; r8b = lowest byte of r8
mov [saved_word], r9w ; r9w = lowest 16 bits of r9
mov [saved_dword], r10d ; r10d = lowest 32 bits of r10
mov [saved_qword], r11