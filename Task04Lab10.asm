INCLUDE Irvine32.inc

.data
fibCalls  DWORD 0                    ; total calls made to Fibonacci
gcdCalls  DWORD 0                    ; total calls made to GCD
nVal      DWORD ?                    ; the n typed by user
resVal    DWORD ?                    ; stores a result
aVal      DWORD ?                    ; GCD first number
bVal      DWORD ?                    ; GCD second number
msgSumIn  BYTE "Enter n for sum : ",0
msgFibIn  BYTE "Enter n for Fibonacci : ",0
msgAIn    BYTE "Enter a : ",0
msgBIn    BYTE "Enter b : ",0
msgEnter  BYTE "Enter SumToN(",0
msgReturn BYTE "Return SumToN(",0
msgClose  BYTE ")",0
msgCloseEq BYTE ") = ",0
msgSumOut BYTE "Sum of 1..",0
msgFib    BYTE "Fib(",0
msgGcd    BYTE "GCD(",0
msgComma  BYTE ", ",0
msgCalls  BYTE " (calls: ",0
msgEndCalls BYTE ")",0
msgBadN   BYTE "n must be 0-20",0
msgBadG   BYTE "Both numbers must be greater than 0",0

; (a) Base cases: SumToN: n=0 | Fibonacci: n<=1 | GCD: a=b
; (b) SumToN(4) deepest point = 6 frames (n=4,3,2,1,0).
;     Each frame = argument(4) + return address(4) + saved EBP(4) = 12 bytes
;     Total = 6 x 12 = 72 bytes
; (c) Fibonacci(10) makes 177 calls because each call makes TWO more calls,
;     and the same values (e.g. Fib(5)) are recalculated again and again.

.code
main PROC
    ; ---------- 1) SumToN ----------
    mov edx, OFFSET msgSumIn
    call WriteString
    call ReadDec
    cmp eax, 20
    ja  BadN                         ; n > 20 -> error, no call
    mov nVal, eax
    push eax                         ; argument n
    call SumToN                      ; STDCALL: removes its own argument
    mov resVal, eax
    mov edx, OFFSET msgSumOut
    call WriteString
    mov eax, nVal
    call WriteDec
    mov edx, OFFSET msgEq2
    call WriteString
    mov eax, resVal
    call WriteDec
    call Crlf
    jmp DoFib
BadN:
    mov edx, OFFSET msgBadN
    call WriteString
    call Crlf

    ; ---------- 2) Fibonacci ----------
DoFib:
    mov edx, OFFSET msgFibIn
    call WriteString
    call ReadDec
    mov nVal, eax
    push eax
    call Fibonacci
    mov resVal, eax
    mov edx, OFFSET msgFib
    call WriteString
    mov eax, nVal
    call WriteDec
    mov edx, OFFSET msgCloseEq
    call WriteString
    mov eax, resVal
    call WriteDec
    mov edx, OFFSET msgCalls
    call WriteString
    mov eax, fibCalls
    call WriteDec
    mov edx, OFFSET msgEndCalls
    call WriteString
    call Crlf

    ; ---------- 3) GCD ----------
    mov edx, OFFSET msgAIn
    call WriteString
    call ReadDec
    mov aVal, eax
    mov edx, OFFSET msgBIn
    call WriteString
    call ReadDec
    mov bVal, eax
    cmp aVal, 0
    je  BadG
    cmp bVal, 0
    je  BadG
    push bVal                        ; 2nd argument pushed first
    push aVal                        ; 1st argument
    call GCD
    mov resVal, eax
    mov edx, OFFSET msgGcd
    call WriteString
    mov eax, aVal
    call WriteDec
    mov edx, OFFSET msgComma
    call WriteString
    mov eax, bVal
    call WriteDec
    mov edx, OFFSET msgCloseEq
    call WriteString
    mov eax, resVal
    call WriteDec
    mov edx, OFFSET msgCalls
    call WriteString
    mov eax, gcdCalls
    call WriteDec
    mov edx, OFFSET msgEndCalls
    call WriteString
    call Crlf
    jmp Finish
BadG:
    mov edx, OFFSET msgBadG
    call WriteString
    call Crlf
Finish:
    exit
main ENDP

;-------------------------------------------------
; SumToN
; Receives: [ebp+8] = n   Returns: EAX = n + (n-1) + ... + 0
; Convention: STDCALL (ret 4)   Changes: EAX only
;-------------------------------------------------
SumToN PROC
    push ebp
    mov ebp, esp
    push ebx                         ; save registers AFTER mov ebp, esp
    push edx

    mov edx, OFFSET msgEnter         ; "Enter SumToN("
    call WriteString
    mov eax, [ebp+8]                 ; n
    call WriteDec
    mov edx, OFFSET msgClose
    call WriteString
    call Crlf

    mov eax, [ebp+8]                 ; EAX = n
    cmp eax, 0
    je  Base                         ; base case: n = 0
    dec eax
    push eax                         ; argument n-1
    call SumToN                      ; EAX = SumToN(n-1)
    mov ebx, [ebp+8]                 ; EBX = this call's n
    add eax, ebx                     ; n + SumToN(n-1)
    jmp Show
Base:
    mov eax, 0                       ; SumToN(0) = 0
Show:
    mov ebx, eax                     ; keep the result
    mov edx, OFFSET msgReturn
    call WriteString
    mov eax, [ebp+8]
    call WriteDec
    mov edx, OFFSET msgCloseEq
    call WriteString
    mov eax, ebx
    call WriteDec
    call Crlf

    pop edx
    pop ebx
    pop ebp
    ret 4
SumToN ENDP

;-------------------------------------------------
; Fibonacci
; Receives: [ebp+8] = n   Returns: EAX = Fib(n)
; Convention: STDCALL (ret 4)   Changes: EAX only
;-------------------------------------------------
Fibonacci PROC
    push ebp
    mov ebp, esp
    push ebx
    inc fibCalls                     ; count this call
    mov eax, [ebp+8]                 ; EAX = n
    cmp eax, 1
    jbe FibDone                      ; base case: n<=1 -> Fib(n) = n
    dec eax
    push eax                         ; n-1
    call Fibonacci                   ; EAX = Fib(n-1)
    mov ebx, eax                     ; save Fib(n-1)
    mov eax, [ebp+8]
    sub eax, 2
    push eax                         ; n-2
    call Fibonacci                   ; EAX = Fib(n-2)
    add eax, ebx                     ; Fib(n-1) + Fib(n-2)
FibDone:
    pop ebx
    pop ebp
    ret 4
Fibonacci ENDP

;-------------------------------------------------
; GCD
; Receives: [ebp+8] = a, [ebp+12] = b   Returns: EAX = gcd
; Convention: STDCALL (ret 8)   Changes: EAX only
;-------------------------------------------------
GCD PROC
    push ebp
    mov ebp, esp
    push ebx
    inc gcdCalls
    mov eax, [ebp+8]                 ; a
    mov ebx, [ebp+12]                ; b
    cmp eax, ebx
    je  GcdDone                      ; base case: a = b, EAX = a
    jb  ASmaller
    sub eax, ebx                     ; a > b: new a = a - b
    push ebx                         ; 2nd arg: b
    push eax                         ; 1st arg: a-b
    call GCD
    jmp GcdDone
ASmaller:
    sub ebx, eax                     ; b > a: new b = b - a
    push ebx                         ; 2nd arg: b-a
    push eax                         ; 1st arg: a
    call GCD
GcdDone:
    pop ebx
    pop ebp
    ret 8
GCD ENDP
END main
