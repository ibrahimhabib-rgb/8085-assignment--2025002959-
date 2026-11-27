; Name: Ibrahem ahmed mahmoed
; Student ID: 2025002959
; Section: (5)
; Question: Q2 1's and 2's Complement

LDA 2500H       ; Read input number from 2500H into A
CMA             ; Invert all bits in A (1's complement)
STA 2501H       ; Store 1's complement at 2501H

INR A           ; Add 1 to 1's complement to get 2's complement
STA 2502H       ; Store 2's complement at 2502H
HLT             ; Halt execution