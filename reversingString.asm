INCLUDE Irvine32.inc

.data
    str BYTE "HELLO", 0
    len DWORD 5

.code
main PROC

    ; PUSH each character onto stack

    mov esi, OFFSET str
    mov ecx, len

L1:
    movzx eax, BYTE PTR [esi]
    push eax

    inc esi
    loop L1

    ; POP characters back into string

    mov esi, OFFSET str
    mov ecx, len

L2:
    pop eax
    mov BYTE PTR [esi], al

    inc esi
    loop L2

    ; Display reversed string

    mov edx, OFFSET str
    call WriteString
    call Crlf

    exit
main ENDP

END main
