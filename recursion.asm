;==============================================================================
; COAL QUIZ - 3
; Q-1: The binomial coefficient is defined by Pascal's rule:
;
;       C(n,k) = 1,                         if k = 0 or k = n
;       C(n,k) = C(n-1,k-1) + C(n-1,k),    otherwise
;
; Requirements:
;   1. Pass n in AX and k in BX. Return the result in AX.
;   2. Before the first recursive call, save n and k on the stack.
;   3. Before the second recursive call, save the result of the first call.
;   4. Do not use memory variables. Use the stack only.
;   5. Compute C(7,3).
;
; Tasks:
;   (a) Write the procedure BINOM and the calling code.
;   (b) What is the final AX?
;   (c) Find the maximum stack depth in cells and the SP value at that point.
;   (d) Draw the stack at one deepest point and name the call chain that
;       reaches it.
;   (e) How many times is BINOM called in total?
;
;==============================================================================
; PART (a): CALLING CODE AND RECURSIVE BINOM PROCEDURE
;==============================================================================

INCLUDE Irvine32.inc

.code

main PROC
    ; Compute C(7,3)
    ; n = 7 in AX, k = 3 in BX
    ; Result is returned in AX

    mov ax, 7
    mov bx, 3
    call BINOM

    ; AX now contains 35

    exit
main ENDP


BINOM PROC
    ; Base case: C(n,0) = 1
    cmp bx, 0
    je BASE_CASE

    ; Base case: C(n,n) = 1
    cmp bx, ax
    je BASE_CASE

    ; Save original n and k before the first recursive call
    push ax
    push bx

    ; First recursive call: C(n-1,k-1)
    dec ax
    dec bx
    call BINOM

    ; Save the first recursive result on the stack
    ; Restore the original k and n
    push ax
    pop cx
    pop bx
    pop ax

    ; Put the first result back on the stack.
    ; Prepare the second call with n-1 and original k.
    push cx
    dec ax

    ; Second recursive call: C(n-1,k)
    call BINOM

    ; AX = second result; CX = first result
    pop cx
    add ax, cx

    ret

BASE_CASE:
    mov ax, 1
    ret
BINOM ENDP

END main


;==============================================================================
; PART (b): WHAT IS THE FINAL AX?
;
; C(7,3) = C(6,2) + C(6,3)
;        = 15 + 20
;        = 35
;
; Answer: AX = 35
;
;==============================================================================
; PART (c): MAXIMUM STACK DEPTH AND SP VALUE
;
; One deepest call chain is:
; BINOM(7,3) -> BINOM(6,2) -> BINOM(5,1) -> BINOM(4,0)
;
; At entry to BINOM(4,0):
;   4 return addresses are on the stack: 4 x 4 bytes = 16 bytes
;   3 parent calls have saved n and k:  3 x 4 bytes = 12 bytes
;   Total = 16 + 12 = 28 bytes
;
; 1 stack cell = 1 word = 2 bytes
; Maximum depth = 28 / 2 = 14 cells
;
; SP at maximum depth = initial SP - 14 cells
;                    = initial SP - 28 bytes
; (The exact numerical SP cannot be given because the initial SP is not
; specified in the question.)
;
;==============================================================================
; PART (d): STACK AT ONE DEEPEST POINT
;
; Call chain:
; BINOM(7,3)
;    -> BINOM(6,2)
;       -> BINOM(5,1)
;          -> BINOM(4,0)   [base case]
;
; Stack from TOP (current SP) to BOTTOM:
;
;   Return address: BINOM(4,0)
;   Saved k = 1       [parent BINOM(5,1)]
;   Saved n = 5       [parent BINOM(5,1)]
;   Return address: BINOM(5,1)
;   Saved k = 2       [parent BINOM(6,2)]
;   Saved n = 6       [parent BINOM(6,2)]
;   Return address: BINOM(6,2)
;   Saved k = 3       [parent BINOM(7,3)]
;   Saved n = 7       [parent BINOM(7,3)]
;   Return address: BINOM(7,3)
;
; Total: 14 word-cells = 28 bytes.
;
;==============================================================================
; PART (e): HOW MANY TIMES IS BINOM CALLED IN TOTAL?
;
; T(n,k) = 1 + T(n-1,k-1) + T(n-1,k)
; T(n,0) = 1 and T(n,n) = 1
;
; T(7,3) = 1 + T(6,2) + T(6,3)
;        = 1 + 21 + 27
;        = 49
;
; Answer: BINOM is called 49 times in total, including the initial call
; and all base-case calls.
;
;==============================================================================
