; =====================================================================
; SHIFT 6 (Q30): HEX INPUT AND HEX OUTPUT
; Reads a hex number (at most 4 digits, Enter stops earlier) into BX,
; then prints BX in hex. Type only 0-9 and A-F (small a-f also works).
; Always prints 4 digits, so 1F is printed as 001F.
; Sample:  2A7F   ->   2A7F
;
; WHY 4:  1 hex digit = 4 bits, so everything here moves by 4.
;
; ALGORITHM FOR HEX INPUT
;   1. BX = 0
;   2. Read a key. If it is Enter, stop.
;   3. Change the key to its value (0 to 15).
;   4. Shift BX left 4 times to make an empty place.
;   5. Put the value in that place with OR.
;   6. Repeat from step 2, at most 4 times.
;
; ALGORITHM FOR HEX OUTPUT
;   Repeat 4 times:
;   1. Copy BH to DL and shift DL right 4 times.
;      DL now has only the leftmost hex digit of BX.
;   2. Change the value to a key and print it.
;   3. Rotate BX left 4 times, so the next digit comes to the left.
;
; REMEMBER
;   '0'-'9':  key to value SUB 30h      value to key ADD 30h
;   'A'-'F':  key to value SUB 37h      value to key ADD 37h
;             'A' = 41h, and 41h - 37h = 0Ah = 10
;   ROL is like SHL, but the bits that leave on the left come back
;   on the right. After 4 turns of 4, BX has its old value again.
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
    ; 13, 10 = new line.  $ = end of the string
    msg1 DB 13, 10, 'Enter a hex number: $'
    msg2 DB 13, 10, 'The hex number is: $'

.CODE
MAIN PROC
    MOV AX, @DATA           ; let the program find its variables
    MOV DS, AX              ; DS can't be loaded directly, so use AX

    MOV AH, 09H
    LEA DX, msg1
    INT 21H

    ; ===== HEX INPUT =====
    MOV BX, 0               ; start with an empty number
    MOV CL, 4               ; shift count: 1 hex digit = 4 bits
    MOV DH, 4               ; read at most 4 digits
                            ; LOOP is not used, because it needs CX
                            ; and CL is already busy

READ_DIGIT:
    MOV AH, 01H
    INT 21H                 ; AL = ASCII code of the key
    CMP AL, 13              ; 13 = the Enter key
    JE OUTPUT               ; Enter pressed, so stop reading

    CMP AL, '9'
    JG IN_LETTER            ; above '9', so it is a letter

    SUB AL, 30h             ; '7' = 37h -> 7
    JMP INSERT              ; skip the letter part

IN_LETTER:
    AND AL, 0DFh            ; small to capital, 'a' -> 'A'
    SUB AL, 37h             ; 'A' = 41h -> 0Ah = 10

INSERT:
    SHL BX, CL              ; 002A -> 02A0, an empty place on the right
    OR BL, AL               ; 02A0 -> 02A7, put the new digit there
    DEC DH                  ; one digit less to read
    JNZ READ_DIGIT          ; go back while DH is not 0

    ; ===== HEX OUTPUT =====
OUTPUT:
    MOV AH, 09H
    LEA DX, msg2
    INT 21H
    MOV DH, 4               ; print 4 digits (set after LEA, because
                            ; LEA DX changes DH too)

PRINT_DIGIT:
    MOV DL, BH              ; BX = 2A7F, so DL = 2A
    SHR DL, CL              ; DL = 02, only the first digit is left

    CMP DL, 9
    JG OUT_LETTER           ; 10 to 15 is printed as A to F

    ADD DL, 30h             ; 2 -> '2'
    JMP PRINT               ; skip the letter part

OUT_LETTER:
    ADD DL, 37h             ; 10 -> 41h = 'A'

PRINT:
    MOV AH, 02H             ; 02H prints whatever is in DL
    INT 21H
    ROL BX, CL              ; 2A7F -> A7F2, the next digit is on the left
    DEC DH                  ; one digit less to print
    JNZ PRINT_DIGIT         ; go back while DH is not 0

    MOV AH, 4CH             ; end the program
    INT 21H
MAIN ENDP
END MAIN
