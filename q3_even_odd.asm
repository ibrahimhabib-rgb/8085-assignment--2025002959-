; Name: Ibrahem ahmed mahmoud
; Student ID: 2025002959
; Section: (5)
; Question: Q3 Count Even and Odd Numbers

LDA 2500H       ; Load array length N from 2500H
MOV C, A        ; Use register C as loop counter
LXI H, 2501H    ; Point HL pair to start of array at 2501H
MVI D, 00H      ; D = Even counter
MVI E, 00H      ; E = Odd counter

LOOP_START:
MOV A, M        ; Read current array element from memory [HL]
ANI 01H         ; Mask all bits except LSB (bit 0)
JZ IS_EVEN      ; If LSB == 0, number is even
INR E           ; Otherwise increment odd counter
JMP NEXT_ITEM

IS_EVEN:
INR D           ; Increment even counter

NEXT_ITEM:
INX H           ; Move pointer to next element
DCR C           ; Decrement remaining element count
JNZ LOOP_START  ; Repeat while C != 0

MOV A, D        ; Move even count to A
STA 2600H       ; Store even count at 2600H
MOV A, E        ; Move odd count to A
STA 2601H       ; Store odd count at 2601H
HLT             ; Halt execution