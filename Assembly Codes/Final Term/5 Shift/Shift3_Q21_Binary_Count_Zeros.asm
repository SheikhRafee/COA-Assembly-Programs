; =====================================================================
; SHIFT 3 (Q21): PRINT ASCII CODE IN BINARY AND COUNT THE 0 BITS
; Reads one character. Prints its ASCII code in binary, then how
; many 0 bits it has. Uses 2 procedures: MAIN and TASK.
; Sample:  A   ->   01000001   ->   6
;
; IDEA:  REPEAT 8 times (a character has 8 bits)
;            push the leftmost bit out into CF
;            IF CF = 1 THEN print 1
;                      ELSE print 0 and count it
;
; REMEMBER
;   Same as Shift 2. Only INC BH moved to the part for 0.
;   SHL BL, 1 moves every bit left, the leftmost bit goes into CF
;   JC = Jump if Carry (CF = 1)
;   The leftmost bit comes out first, so the bits print in the
;   correct order.
;   LOOP takes 1 away from CX and jumps back while CX is not 0
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
    ; 13, 10 = new line.  $ = end of the string
    msg1 DB 13, 10, 'TYPE A CHARACTER: $'
    msg2 DB 13, 10, 'THE ASCII CODE OF $'
    msg3 DB ' IN BINARY IS: $'
    msg4 DB 13, 10, 'THE NUMBER OF 0 BITS IS: $'

.CODE
MAIN PROC
    MOV AX, @DATA           ; let the program find its variables
    MOV DS, AX              ; DS can't be loaded directly, so use AX

    ; ----- Read one character -----
    MOV AH, 09H
    LEA DX, msg1
    INT 21H
    MOV AH, 01H
    INT 21H                 ; AL = ASCII code of the key
    MOV BL, AL              ; keep it in BL, 'A' = 41h = 0100 0001

    ; ----- Print: THE ASCII CODE OF A IN BINARY IS: -----
    MOV AH, 09H
    LEA DX, msg2
    INT 21H
    MOV AH, 02H
    MOV DL, BL
    INT 21H
    MOV AH, 09H
    LEA DX, msg3
    INT 21H

    CALL TASK               ; print the 8 bits, BH = how many 0s

    ; ----- Print the count -----
    MOV AH, 09H
    LEA DX, msg4
    INT 21H
    MOV AH, 02H
    MOV DL, BH
    ADD DL, '0'             ; number to key: 6 -> '6'
    INT 21H

    MOV AH, 4CH             ; end the program
    INT 21H
MAIN ENDP

; ----- TASK: print the bits of BL and count the 0s in BH -----
TASK PROC
    MOV BH, 0               ; no 0s counted yet
    MOV CX, 8               ; 8 bits, so repeat 8 times

NEXT_BIT:
    SHL BL, 1               ; the leftmost bit falls into CF

    ; JC = Jump if Carry.
    ; JUMPS:     when the bit was 1 (CF = 1).
    ; NO JUMP:   when the bit was 0 (CF = 0).
    JC BIT_ONE

    INC BH                  ; the bit was 0, so count it
    MOV DL, '0'
    JMP PRINT_BIT           ; skip the part for 1

BIT_ONE:
    MOV DL, '1'

PRINT_BIT:
    MOV AH, 02H             ; 02H prints whatever is in DL
    INT 21H
    LOOP NEXT_BIT           ; CX = CX - 1, go back while CX is not 0

    RET                     ; go back to MAIN
TASK ENDP
END MAIN
