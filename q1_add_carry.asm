; Name: ibrahim ahmed mahmod
; Student ID: 2025002959
; Section: (5)
; Question: Q1 8-Bit Addition with Carry

LDA 2500H       ; Load first 8-bit number from 2500H into Accumulator (A)
MOV B, A        ; Save first number in register B
LDA 2501H       ; Load second 8-bit number from 2501H into A
ADD B           ; Add B to A (sets Carry flag CY if sum > FFH)
STA 2502H       ; Store lower 8-bit sum at 2502H

MVI C, 00H      ; Assume no carry (00H)
JNC SAVE_CY     ; Jump if Carry flag is not set
MVI C, 01H      ; Set carry indicator to 01H

SAVE_CY:
MOV A, C        ; Move carry status to A
STA 2503H       ; Store carry status at 2503H
HLT             ; Halt execution