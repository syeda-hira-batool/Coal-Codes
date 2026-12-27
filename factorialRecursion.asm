INCLUDE Irvine32.inc

.data
    num DWORD 5
    result DWORD ?

.code
main PROC

    mov eax, num
    call Factorial

    mov result, eax

    call WriteDec
    call Crlf

    exit
main ENDP


Factorial PROC
    ; Base case: if n <= 1, return 1

    cmp eax, 1
    jbe BaseCase

    ; Recursive case: n * Factorial(n-1)

    push eax            ; Save current n

    dec eax             ; n = n - 1
    call Factorial      ; Factorial(n-1)

    pop ebx             ; Restore original n

    mul ebx             ; EAX = EAX * EBX

    ret

BaseCase:
    mov eax, 1
    ret

Factorial ENDP

END main
