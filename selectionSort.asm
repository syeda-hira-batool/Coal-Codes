INCLUDE Irvine32.inc

.data
    arr DWORD 7, 3, 8, 2, 6, 4, 5
    msg1 BYTE "Before Sorting: ", 0
    msg2 BYTE "After Selection Sort: ", 0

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

    ; Selection Sort
    mov esi, 0                  ; Outer loop index

outerLoop:
    cmp esi, LENGTHOF arr - 1
    jge sortingDone

    mov ebx, esi                ; Assume current index is minimum
    mov edi, esi
    inc edi                     ; Start searching next element

innerLoop:
    cmp edi, LENGTHOF arr
    jge swapElements

    mov eax, arr[edi*4]
    mov edx, arr[ebx*4]

    cmp eax, edx
    jge noUpdate

    mov ebx, edi                ; Update minimum index

noUpdate:
    inc edi
    jmp innerLoop

swapElements:

    ; Swap minimum with current element
    mov eax, arr[esi*4]
    mov edx, arr[ebx*4]

    mov arr[esi*4], edx
    mov arr[ebx*4], eax

    inc esi
    jmp outerLoop

sortingDone:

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
