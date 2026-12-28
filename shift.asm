;Count the number of 1 bits in EAX and store the count in BL.
    mov ecx,32
    mov bl,0
L1: shl eax,1
    adc bl,0
    loop L1
