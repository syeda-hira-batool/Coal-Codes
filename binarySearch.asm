
INCLUDE Irvine32.inc

.data
    arr DWORD 10, 20, 30, 40, 50, 60, 70
    arrSize DWORD 7

    msg1 BYTE "Enter number to search: ", 0
    foundMsg BYTE "Element found at index: ", 0
    notFoundMsg BYTE "Element not found!", 0

    key DWORD ?

.code
main PROC

    ; Input key
    mov edx, OFFSET msg1
    call WriteString
    call ReadInt
    mov key, eax

    ; Initialize low and high
    mov esi, 0
    mov edi, arrSize
    dec edi              ; high = size - 1

L1:
    ; Check low <= high
    cmp esi, edi
    jg NOTFOUND

    ; mid = (low + high) / 2
    mov eax, esi
    add eax, edi
    shr eax, 1

    ; Compare arr[mid] with key
    mov ebx, eax         ; ebx = mid

    mov eax, arr[ebx*4]

    cmp eax, key
    je FOUND

    jl RIGHT_HALF

    ; Search left half
    mov edi, ebx
    dec edi
    jmp L1

RIGHT_HALF:
    ; Search right half
    mov esi, ebx
    inc esi
    jmp L1

FOUND:
    mov edx, OFFSET foundMsg
    call WriteString

    mov eax, ebx
    call WriteInt
    jmp EXIT_PROGRAM

NOTFOUND:
    mov edx, OFFSET notFoundMsg
    call WriteString

EXIT_PROGRAM:
    call Crlf

    exit
main ENDP
END main
