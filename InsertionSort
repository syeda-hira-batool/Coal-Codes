INCLUDE Irvine32.inc

.data
    arr DWORD 7, 3, 8, 2, 6, 4, 5
    msg1 BYTE "Before Sorting: ", 0
    msg2 BYTE "After Insertion Sort: ", 0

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

    ; Insertion Sort
    mov esi, 1                  ; Start from second element

outerLoop:
    cmp esi, LENGTHOF arr
    jge sortingDone

    mov eax, arr[esi*4]         ; Store current element (key)
    mov ebx, esi                ; Previous index

innerLoop:
    cmp ebx, 0
    jle insertKey

    mov edx, arr[ebx*4-4]      ; Previous element
    cmp edx, eax
    jle insertKey               ; If previous <= key, stop

    mov arr[ebx*4], edx        ; Shift element right
    dec ebx
    jmp innerLoop

insertKey:
    mov arr[ebx*4], eax        ; Insert key at correct position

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
