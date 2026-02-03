BITS 32

SECTION .data
    prompt1 db 'Enter a two character string: ', 0
    len equ $ - prompt1

SECTION .bss
    reverse_string resb 3

SECTION .text
    GLOBAL _start

_start:
    ;start by printing the prompt
    mov eax, 4
    mov ebx, 1
    mov ecx, prompt1
    mov edx, len
    int 0x80

    ;get user input for two character string
    mov eax, 3
    mov ebx, 0
    mov ecx, reverse_string
    mov edx, 3
    int 0x80

    ;use al and bl to store the strings and swap them around
    mov al, [reverse_string]
    mov bl, [reverse_string+1]
    xchg al, bl
    mov [reverse_string], al
    mov [reverse_string+1], bl

    ;Print the reverse_string
    mov eax, 4
    mov ebx, 1
    mov ecx, reverse_string
    mov edx, 3
    int 0x80

    ;and then we exit because we are done and I want to go to bed
    mov eax, 1
    xor ebx, ebx
    int 0x80