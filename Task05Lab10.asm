INCLUDE Irvine32.inc

ReadArray  PROTO, pArray:PTR SDWORD, cnt:DWORD
PrintArray PROTO, pArray:PTR SDWORD, cnt:DWORD
Swap       PROTO, pX:PTR SDWORD, pY:PTR SDWORD
BubbleSort PROTO, pArray:PTR SDWORD, cnt:DWORD
FindMinMax PROTO, pArray:PTR SDWORD, cnt:DWORD, pMin:PTR SDWORD, pMax:PTR SDWORD
ShowStats  PROTO, pArray:PTR SDWORD, cnt:DWORD

COUNT = 6

.data
values    SDWORD COUNT DUP(?)        ; filled by ReadArray
msgEnter1 BYTE "Enter ",0
msgEnter2 BYTE " integers:",0
msgVal    BYTE "Value ",0
msgColon  BYTE " : ",0
msgOrig   BYTE "Original : ",0
msgSorted BYTE "Sorted   : ",0
msgSum    BYTE "Sum      : ",0
msgMin    BYTE "Smallest : ",0
msgMax    BYTE "Largest  : ",0
msgRange  BYTE "Range    : ",0

.code
main PROC
    INVOKE ReadArray, ADDR values, COUNT
    mov edx, OFFSET msgOrig
    call WriteString
    INVOKE PrintArray, ADDR values, COUNT
    INVOKE BubbleSort, ADDR values, COUNT
    mov edx, OFFSET msgSorted
    call WriteString
    INVOKE PrintArray, ADDR values, COUNT
    INVOKE ShowStats, ADDR values, COUNT
    exit
main ENDP

;-------------------------------------------------
; ReadArray: Receives pArray, cnt. Returns nothing.
;-------------------------------------------------
ReadArray PROC USES eax ebx ecx edx esi,
    pArray:PTR SDWORD,
    cnt:DWORD
    mov edx, OFFSET msgEnter1
    call WriteString
    mov eax, cnt
    call WriteDec
    mov edx, OFFSET msgEnter2
    call WriteString
    call Crlf
    mov esi, pArray                  ; ESI = array address
    mov ecx, cnt
    mov ebx, 1                       ; value number for display
L1:
    mov edx, OFFSET msgVal
    call WriteString
    mov eax, ebx
    call WriteDec
    mov edx, OFFSET msgColon
    call WriteString
    call ReadInt                     ; signed input -> EAX
    mov [esi], eax
    add esi, TYPE SDWORD             ; next element
    inc ebx
    loop L1
    ret
ReadArray ENDP

;-------------------------------------------------
; PrintArray: Receives pArray, cnt. Prints on one line.
;-------------------------------------------------
PrintArray PROC USES eax ecx esi,
    pArray:PTR SDWORD,
    cnt:DWORD
    mov esi, pArray
    mov ecx, cnt
L1:
    mov eax, [esi]
    call WriteInt                    ; prints +/- sign
    mov al, ' '
    call WriteChar
    add esi, TYPE SDWORD
    loop L1
    call Crlf
    ret
PrintArray ENDP

;-------------------------------------------------
; Swap: Receives pX, pY (addresses). Exchanges the values.
;-------------------------------------------------
Swap PROC USES eax esi edi,
    pX:PTR SDWORD,
    pY:PTR SDWORD
    mov esi, pX                      ; ESI = address of X
    mov edi, pY                      ; EDI = address of Y
    mov eax, [esi]
    xchg eax, [edi]                  ; Y = X, EAX = old Y
    mov [esi], eax                   ; X = old Y
    ret
Swap ENDP

;-------------------------------------------------
; BubbleSort: ascending signed order, swaps via INVOKE Swap
;-------------------------------------------------
BubbleSort PROC USES eax ecx esi edi,
    pArray:PTR SDWORD,
    cnt:DWORD
    mov ecx, cnt
    dec ecx                          ; passes = cnt - 1
    jle SortDone
Outer:
    push ecx                         ; save outer counter
    mov esi, pArray                  ; start of array
Inner:
    mov eax, [esi]
    cmp eax, [esi+4]                 ; compare pair
    jle NoSwap                       ; already in order (signed)
    mov edi, esi
    add edi, 4                       ; EDI = address of next element
    INVOKE Swap, esi, edi
NoSwap:
    add esi, 4
    loop Inner
    pop ecx                          ; restore outer counter
    loop Outer
SortDone:
    ret
BubbleSort ENDP

;-------------------------------------------------
; FindMinMax: stores smallest/largest through pMin, pMax
;-------------------------------------------------
FindMinMax PROC USES eax ebx ecx esi edi,
    pArray:PTR SDWORD,
    cnt:DWORD,
    pMin:PTR SDWORD,
    pMax:PTR SDWORD
    mov esi, pArray
    mov eax, [esi]                   ; EAX = min (start with first)
    mov ebx, eax                     ; EBX = max (start with first)
    mov ecx, cnt
    dec ecx
    jle StoreIt
    add esi, 4                       ; start from 2nd element
L1:
    mov edi, [esi]
    cmp edi, eax
    jge NotSmaller
    mov eax, edi                     ; new min
NotSmaller:
    cmp edi, ebx
    jle NotLarger
    mov ebx, edi                     ; new max
NotLarger:
    add esi, 4
    loop L1
StoreIt:
    mov edi, pMin
    mov [edi], eax                   ; *pMin = min
    mov edi, pMax
    mov [edi], ebx                   ; *pMax = max
    ret
FindMinMax ENDP

;-------------------------------------------------
; ShowStats: prints sum, smallest, largest, range
;-------------------------------------------------
ShowStats PROC USES eax ecx edx esi,
    pArray:PTR SDWORD,
    cnt:DWORD
    LOCAL minVal:SDWORD, maxVal:SDWORD   ; must be right after PROC

    INVOKE FindMinMax, pArray, cnt, ADDR minVal, ADDR maxVal

    mov esi, pArray
    mov ecx, cnt
    mov eax, 0                       ; sum = 0
SumL:
    add eax, [esi]
    add esi, 4
    loop SumL

    mov edx, OFFSET msgSum
    call WriteString
    call WriteInt                    ; sum is in EAX
    call Crlf
    mov edx, OFFSET msgMin
    call WriteString
    mov eax, minVal
    call WriteInt
    call Crlf
    mov edx, OFFSET msgMax
    call WriteString
    mov eax, maxVal
    call WriteInt
    call Crlf
    mov edx, OFFSET msgRange
    call WriteString
    mov eax, maxVal
    sub eax, minVal                  ; range = max - min
    call WriteDec
    call Crlf
    ret
ShowStats ENDP
END main
