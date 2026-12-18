; __gmpn_add_nc  --  x86-64 disassembly from libgmp.so.10.5.0
; (SHA256 2d6d19962673262eba388911974a90de5b7ac14d4da32a1c9666264a4e0a71e3)
; Source: instruction comments in the lifted Picinae file
;         Examples/libgmp_so_10_5_0/gmpn_add_nc_amd64.v
; This is a reference listing (address, instruction, note). It is not meant
; to be assembled.
;
; Call: add_nc(d, u, v, n, cin)
;   RDI = d (destination)   RSI = u   RDX = v   RCX = n   R8 = cin
; Result: stored at d; RAX = carry-out.
; Postcondition: result + 2^(64n) * RAX = u + v + cin

; ---- ENTRY (0x1284e0): precondition goes here ------------------------
0x1284e0  MOV EAX,ECX            ; EAX = n
0x1284e2  SHR RCX,0x2            ; RCX = n / 4  (number of 4-limb blocks)
0x1284e6  AND EAX,0x3            ; EAX = n mod 4  (leftover limbs)
0x1284e9  BT R8,0x0              ; CF = low bit of cin (carry-in becomes CF)
0x1284ee  JRCXZ 0x00128517       ; no full blocks: go straight to the tails
0x1284f0  MOV R8,qword ptr [RSI]       ; preload first two limbs of u
0x1284f3  MOV R9,qword ptr [RSI + 0x8]
0x1284f7  DEC RCX
0x1284fa  JMP 0x00128594         ; jump into the loop

; ---- add_n entry (NOT our function: same code with cin = 0) ----------
0x128500  MOV EAX,ECX
0x128502  SHR RCX,0x2
0x128506  AND EAX,0x3
0x128509  JRCXZ 0x00128517
0x12850b  MOV R8,qword ptr [RSI]
0x12850e  MOV R9,qword ptr [RSI + 0x8]
0x128512  DEC RCX
0x128515  JMP 0x00128594

; ---- TAILS: 1 to 3 leftover limbs ------------------------------------
0x128517  DEC EAX
0x128519  MOV R8,qword ptr [RSI]
0x12851c  JNZ 0x00128527         ; more than 1 limb left? go on
0x12851e  ADC R8,qword ptr [RDX]       ; ONE limb: add with carry
0x128521  MOV qword ptr [RDI],R8       ; store it
0x128524  ADC EAX,EAX            ; EAX = carry-out (EAX was 0)
0x128526  RET                    ; EXIT 1

0x128527  DEC EAX
0x128529  MOV R9,qword ptr [RSI + 0x8]
0x12852d  JNZ 0x00128540         ; more than 2 limbs left? go on
0x12852f  ADC R8,qword ptr [RDX]       ; TWO limbs
0x128532  ADC R9,qword ptr [RDX + 0x8]
0x128536  MOV qword ptr [RDI],R8
0x128539  MOV qword ptr [RDI + 0x8],R9
0x12853d  ADC EAX,EAX
0x12853f  RET                    ; EXIT 2

0x128540  MOV R10,qword ptr [RSI + 0x10]   ; THREE limbs
0x128544  ADC R8,qword ptr [RDX]
0x128547  ADC R9,qword ptr [RDX + 0x8]
0x12854b  ADC R10,qword ptr [RDX + 0x10]
0x12854f  MOV qword ptr [RDI],R8
0x128552  MOV qword ptr [RDI + 0x8],R9
0x128556  MOV qword ptr [RDI + 0x10],R10
0x12855a  SETC AL                ; AL = carry-out (EAX was 1)
0x12855d  RET                    ; EXIT 3

; ---- MAIN LOOP: 4 limbs per pass -------------------------------------
0x128560  ADC R8,qword ptr [RDX]       ; add four limb pairs, carry chained
0x128563  ADC R9,qword ptr [RDX + 0x8]
0x128567  ADC R10,qword ptr [RDX + 0x10]
0x12856b  ADC R11,qword ptr [RDX + 0x18]
0x12856f  MOV qword ptr [RDI],R8       ; store the four results
0x128572  LEA RSI,[RSI + 0x20]         ; advance u by 4 limbs
0x128576  MOV qword ptr [RDI + 0x8],R9
0x12857a  MOV qword ptr [RDI + 0x10],R10
0x12857e  DEC RCX                ; one fewer block to go
0x128581  MOV qword ptr [RDI + 0x18],R11
0x128585  LEA RDX,[RDX + 0x20]         ; advance v
0x128589  MOV R8,qword ptr [RSI]       ; preload next block's first two limbs of u
0x12858c  MOV R9,qword ptr [RSI + 0x8]
0x128590  LEA RDI,[RDI + 0x20]         ; advance the destination
0x128594  MOV R10,qword ptr [RSI + 0x10]   ; <-- LOOP HEAD (target of the big red arrow)
0x128598  MOV R11,qword ptr [RSI + 0x18]
0x12859c  JNZ 0x00128560         ; RCX not zero yet? loop again

; ---- FINAL BLOCK -----------------------------------------------------
0x12859e  LEA RSI,[RSI + 0x20]
0x1285a2  ADC R8,qword ptr [RDX]
0x1285a5  ADC R9,qword ptr [RDX + 0x8]
0x1285a9  ADC R10,qword ptr [RDX + 0x10]
0x1285ad  ADC R11,qword ptr [RDX + 0x18]
0x1285b1  LEA RDX,[RDX + 0x20]
0x1285b5  MOV qword ptr [RDI],R8
0x1285b8  MOV qword ptr [RDI + 0x8],R9
0x1285bc  MOV qword ptr [RDI + 0x10],R10
0x1285c0  MOV qword ptr [RDI + 0x18],R11
0x1285c4  LEA RDI,[RDI + 0x20]
0x1285c8  INC EAX                ; INC then DEC tests EAX (n mod 4)
0x1285ca  DEC EAX                ;   without disturbing the carry flag
0x1285cc  JNZ 0x00128517         ; leftover limbs? go do the tails
0x1285d2  ADC EAX,EAX            ; no leftovers: EAX = carry-out
0x1285d4  RET                    ; EXIT 4
