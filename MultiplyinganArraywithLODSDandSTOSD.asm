TITLE Multiply an Array (Mult.asm)
; This program multiplies each element of an array
; of 32-bit integers by a constant value.
INCLUDE Irvine32.inc
  .data
    array DWORD 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 ; test data
    multiplier DWORD 10 ; test data
  .code
    main PROC
      cld ; direction = forward
      mov esi, OFFSET array ; source index
      mov edi, esi ; destination index
      mov ecx, LENGTHOF array ; loop counter
      L1:
        lodsd ; load [ESI] into EAX
        mul multiplier ; EDX:EAX = EAX * multiplier
        stosd ; store EAX into [EDI]
        loop L1
      mov esi, OFFSET array ; display the results
      mov ecx, LENGTHOF array
      L2:
        lodsd ; EAX = next element
        call WriteDec
        mov al, ' '
        call WriteChar
        loop L2
      call Crlf
      exit
    main ENDP
  END main
