;var4 = (var1 * -5) / (-var2 % var3);

mov  eax, var2    ; begin right side
neg  eax
cdq               ; sign-extend dividend
idiv var3         ; EDX = remainder
mov  ebx, edx     ; EBX = right side
mov  eax, -5      ; begin left side
imul var1         ; EDX:EAX = left side
idiv ebx          ; final division
mov  var4, eax    ; quotient
```[cite: 4]

### How It Works
* **Right side (`-var2 % var3`):** Loads `var2` into `EAX`, negates it, sign-extends it into `EDX:EAX` using `cdq`, and divides by `var3` with `idiv`. The remainder in `EDX` is saved in `EBX`.
* **Left side (`var1 * -5`):** Loads `-5` into `EAX` and multiplies it by `var1` using `imul`, producing the 64-bit product in `EDX:EAX`.
* **Final division:** Divides `EDX:EAX` by `EBX` and stores the resulting quotient from `EAX` into `var4`[cite: 4].
