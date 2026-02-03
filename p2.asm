BITS 32

SECTION .data
    prompt1: db 'Please enter a single digit number: ', 0xA
    len1 equ $ - prompt1
    prompt2: db 'Please enter a single digit number: ', 0xA
    len2 equ $ - prompt2
    msg db 'Answer is: ', 0
    len3 equ $ - msg
    newline db "", 0xA
    len4 equ $ - newline

SECTION .bss
    number1 resb 2
    number2 resb 2
    answer resb 2

SECTION .text
    GLOBAL _start

_start:

    ;print message for the first digit
    mov eax, 4
    mov ebx, 1
    mov ecx, prompt1
    mov edx, len1
    int 0x80

    ;Asking input for the first digit
    mov eax, 3
    mov ebx, 0
    mov ecx, number1
    mov edx, 2
    int 0x80

    ;Print message for the second digit
    mov eax, 4
    mov ebx, 1
    mov ecx, prompt2
    mov edx, len2
    int 0x80

    ;Asking input for the second digit.
    mov eax, 3
    mov ebx, 0
    mov ecx, number2
    mov edx, 2
    int 0x80

    ;Converting ASCII to an integer value with ASCII subtraction
    mov al, [number1]
    sub al, '0'
    mov bl, [number2]
    sub bl, '0'

    ;Multiply using IMUL we still use the lowers bits to Multiply but the answer gets stored into AX
    IMUL bl
    add al, '0'
    mov [answer], al

    ;Print the the answer message to the user
    mov eax, 4
    mov ebx, 1
    mov ecx, msg
    mov edx, len3
    int 0x80

    ;Print the answer next to the message
    mov eax, 4
    mov ebx, 1
    mov ecx, answer
    mov edx, 1
    int 0x80

    ;new line for formating purposes
    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, len4
    int 0x80

    ;Invoke exit code and clear ebx
    mov eax, 1
    xor ebx, ebx
    int 0x80