INCLUDE Irvine32.inc

.data
    arr DWORD 7, 3, 8, 2, 6, 4, 5
    temp DWORD LENGTHOF arr DUP(?)

    msg1 BYTE "Before Sorting: ", 0
    msg2 BYTE "After Merge Sort: ", 0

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
    call Crlf
    inc esi
    loop displayBefore

    ; Call MergeSort(arr, 0, LENGTHOF arr - 1)
    push 0
    push LENGTHOF arr - 1
    call MergeSort

    ; Display sorted array
    mov edx, OFFSET msg2
    call WriteString

    mov esi, 0
    mov ecx, LENGTHOF arr

displayAfter:
    mov eax, arr[esi*4]
    call WriteInt
    call Crlf
    inc esi
    loop displayAfter

    exit
main ENDP


; ==================================
; MergeSort(left, right)
; ==================================

MergeSort PROC

    push ebp
    mov ebp, esp
    push ebx
    push esi
    push edi

    mov esi, [ebp+8]       ; left
    mov edi, [ebp+12]      ; right

    ; Base condition: if left >= right, return
    cmp esi, edi
    jge sortReturn

    ; Calculate middle = (left + right) / 2
    mov eax, esi
    add eax, edi
    shr eax, 1
    mov ebx, eax           ; middle

    ; MergeSort(left, middle)
    push esi
    push ebx
    call MergeSort

    ; MergeSort(middle+1, right)
    mov eax, ebx
    inc eax
    push eax
    push edi
    call MergeSort

    ; Merge(left, middle, right)
    push esi
    push ebx
    push edi
    call Merge

sortReturn:
    pop edi
    pop esi
    pop ebx
    pop ebp
    ret 8

MergeSort ENDP


; ==================================
; Merge(left, middle, right)
; ==================================

Merge PROC

    push ebp
    mov ebp, esp
    pushad

    mov esi, [ebp+8]       ; left index
    mov ebx, [ebp+12]      ; middle
    mov edi, [ebp+16]      ; right index

    mov ecx, esi           ; i = left
    mov edx, ebx
    inc edx                ; j = middle + 1

    mov eax, esi           ; k = left

mergeLoop:

    ; Check left half
    cmp ecx, ebx
    jg copyRight

    ; Check right half
    cmp edx, edi
    jg copyLeft

    ; Compare arr[i] and arr[j]
    mov esi, arr[ecx*4]
    mov ebp, arr[edx*4]

    cmp esi, ebp
    jle takeLeft

    ; Take right element
    mov temp[eax*4], ebp
    inc edx
    inc eax
    jmp mergeLoop

takeLeft:
    ; Take left element
    mov temp[eax*4], esi
    inc ecx
    inc eax
    jmp mergeLoop


copyLeft:
    cmp ecx, ebx
    jg copyBack

    mov esi, arr[ecx*4]
    mov temp[eax*4], esi

    inc ecx
    inc eax
    jmp copyLeft


copyRight:
    cmp edx, edi
    jg copyBack

    mov esi, arr[edx*4]
    mov temp[eax*4], esi

    inc edx
    inc eax
    jmp copyRight


copyBack:
    ; Copy temp back into original array
    mov ecx, [ebp+8]
    mov edx, [ebp+16]

copyLoop:
    cmp ecx, edx
    jg mergeDone

    mov esi, temp[ecx*4]
    mov arr[ecx*4], esi

    inc ecx
    jmp copyLoop

mergeDone:
    popad
    pop ebp
    ret 12

Merge ENDP

END main
