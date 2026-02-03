BITS 32

SECTION .data
    prompt1: db 'Please enter a single digit number: ', 0xA
    len1 equ $ - prompt1
    prompt2: db 'Please enter a single digit number: ', 0xA
    len2 equ $ - prompt2
    msg db 'quotien is: ', 0
    len3 equ $ - msg
    msg2 db "The remainder is: ", 0
    len4 equ $ - msg2
    newline db '', 0xA
    newln equ $ - newline
    newline2 db '', 0xA
    newln2 equ $ - newline2

SECTION .bss
    number1 resb 2
    number2 resb 2
    answer resb 2
    remainder resb 2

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
    mov ax, [number1]
    sub ax, '0'
    mov bl, [number2]
    sub bl, '0'
    cbw

    ;Now we are using IDIV
    IDIV bl
    add ax, '0'
    add ah, '0'
    mov [answer], al
    mov [remainder], ah

    ;Print the the quotient message to the user len3 is for the quotient
    mov eax, 4
    mov ebx, 1
    mov ecx, msg
    mov edx, len3
    int 0x80

    ;Print the quotient next to the message
    mov eax, 4
    mov ebx, 1
    mov ecx, answer
    mov edx, 1
    int 0x80

    ;newline
    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, newln
    int 0x80

    ;print the remainder message len4 for remainder message
    mov eax, 4
    mov ebx, 1
    mov ecx, msg2
    mov edx, len4
    int 0x80

    ;Add the remainder to the end of the remainder message
    mov eax, 4
    mov ebx, 1
    mov ecx, remainder
    mov edx, 1
    int 0x80

    ;newline 2
    mov eax, 4
    mov ebx, 1
    mov ecx, newline2
    mov edx, newln2
    int 0x80

    ;Invoke exit code and clear ebx
    mov eax, 1
    xor ebx, ebx
    int 0x80