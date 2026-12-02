INCLUDE Irvine32.inc

.data
    arr DWORD 7, 3, 8, 2, 6, 4, 5
    msg1 BYTE "Before Sorting: ", 0
    msg2 BYTE "After Bubble Sort: ", 0

.code
main PROC

    ; Display original array
    mov edx, OFFSET msg1
    call WriteString

    mov esi, 0
    mov ecx, LENGTHOF arr

displayBefore:
    mov eax, arr[esi*4]
    call WriteInt
    mov al, ' '
    call WriteChar
    inc esi
    loop displayBefore

    call Crlf

    ; Bubble Sort
    mov ecx, LENGTHOF arr
    dec ecx                     ; Number of passes

outerLoop:

    mov esi, 0                  ; Start from first element
    mov ebx, ecx                ; Comparisons in this pass

innerLoop:

    mov eax, arr[esi*4]
    mov edx, arr[esi*4+4]

    cmp eax, edx
    jle noSwap

    ; Swap adjacent elements
    mov arr[esi*4], edx
    mov arr[esi*4+4], eax

noSwap:
    inc esi
    dec ebx
    jnz innerLoop

    loop outerLoop

    ; Display sorted array
    mov edx, OFFSET msg2
    call WriteString

    mov esi, 0
    mov ecx, LENGTHOF arr

displayAfter:
    mov eax, arr[esi*4]
    call WriteInt
    mov al, ' '
    call WriteChar
    inc esi
    loop displayAfter

    call Crlf

    exit

main ENDP
END main
