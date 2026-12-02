INCLUDE Irvine32.inc
ROWS = 5
.data
  outerCount DWORD ?
.code
  main PROC
    mov ebx, 1 ; stars in the current row
    mov ecx, ROWS ; outer loop: one pass per row
    Outer:
      mov outerCount, ecx ; save outer counter
      mov ecx, ebx ; inner loop runs EBX times
      Inner:
        mov al, '*'
        call WriteChar
        loop Inner
      call Crlf ; end of the row
      inc ebx ; next row has one more star
      mov ecx, outerCount ; restore outer counter
    loop Outer
    exit
  main ENDP
END main
