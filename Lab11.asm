INCLUDE Irvine32.inc

.data
marks    DWORD 78, 85, 92           ; student 0 (row 0)
RowSize = ($ - marks)               ; 12 bytes per row (calculated by assembler)
         DWORD 64, 70, 58           ; student 1 (row 1)
         DWORD 90, 88, 95           ; student 2 (row 2)
         DWORD 55, 73, 81           ; student 3 (row 3)
NUM_ROWS = 4                        ; number of students
NUM_COLS = 3                        ; number of quizzes

msgTitle BYTE "Marks Table (4 students x 3 quizzes)",0
msgStu   BYTE "Student ",0
msgColon BYTE " : ",0
msgTotal BYTE "Total : ",0
msgAsk   BYTE "Enter quiz number (0-2) : ",0
msgSum   BYTE "Sum of quiz ",0
msgEq    BYTE " = ",0
msgBad   BYTE "Quiz must be 0-2",0
rowTotal DWORD ?                    ; sum of the current row
quizNo   DWORD ?                    ; quiz number entered by user

; (a) If marks starts at 00404000h:
;     address of marks[2][1] = 00404000h + (2 * 12) + (1 * 4)
;                            = 00404000h + 28 = 0040401Ch
; (b) ESI is a column NUMBER (count of elements), so it must be
;     multiplied by TYPE marks (4) to become bytes.
;     EBX already holds BYTES (it is built from RowSize), so no scale.

.code
main PROC
    ; ---------- PART A: table + row totals ----------
    mov edx, OFFSET msgTitle
    call WriteString
    call Crlf

    mov ebx, 0                      ; EBX = row offset, starts at row 0
    mov edi, 0                      ; EDI = student number (for display)
    mov ecx, NUM_ROWS               ; outer loop: 4 rows

RowLoop:
    push ecx                        ; save outer counter
    mov edx, OFFSET msgStu
    call WriteString
    mov eax, edi
    call WriteDec                   ; print student number
    mov edx, OFFSET msgColon
    call WriteString

    mov rowTotal, 0                 ; reset row sum
    mov esi, 0                      ; ESI = column 0
    mov ecx, NUM_COLS               ; inner loop: 3 columns

ColLoop:
    mov eax, marks[ebx + esi*TYPE marks] ; element [row EBX][column ESI]
    add rowTotal, eax               ; add to row total
    call WriteDec                   ; print the mark
    mov al, ' '
    call WriteChar
    inc esi                         ; next column
    loop ColLoop

    mov edx, OFFSET msgTotal
    call WriteString
    mov eax, rowTotal
    call WriteDec                   ; print row total
    call Crlf

    add ebx, RowSize                ; move EBX to the next row
    inc edi                         ; next student number
    pop ecx                         ; restore outer counter
    loop RowLoop

    ; ---------- PART B: column sum ----------
    mov edx, OFFSET msgAsk
    call WriteString
    call ReadDec                    ; EAX = quiz number (unsigned)
    cmp eax, 2
    ja  Invalid                     ; above 2 -> invalid

    mov quizNo, eax
    mov esi, eax                    ; ESI fixed = chosen column
    mov ebx, 0                      ; EBX = row 0
    mov eax, 0                      ; sum = 0
    mov ecx, NUM_ROWS               ; 4 rows to add

SumLoop:
    add eax, marks[ebx + esi*TYPE marks] ; element [row EBX][column ESI]
    add ebx, RowSize                ; jump down to the next row
    loop SumLoop

    mov edx, OFFSET msgSum
    call WriteString
    push eax                        ; save the sum
    mov eax, quizNo
    call WriteDec                   ; print quiz number
    pop eax                         ; get the sum back
    mov edx, OFFSET msgEq
    call WriteString
    call WriteDec                   ; print the sum
    jmp Done

Invalid:
    mov edx, OFFSET msgBad
    call WriteString

Done:
    call Crlf
    exit
main ENDP
END main
