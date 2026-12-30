; =====================================================================
; ROTATE 1 (Q20): PRINT ASCII CODE IN BINARY, COUNT THE 1 BITS (ROL)
; Same problem as Shift 2, but solved with ROL instead of SHL.
; Reads one character. Prints its ASCII code in binary, then how
; many 1 bits it has. Uses 2 procedures: MAIN and TASK.
; Sample:  A   ->   01000001   ->   2
;
; IDEA:  REPEAT 8 times
;            rotate left, the leftmost bit is copied into CF
;            IF CF = 1 THEN print 1 and count it
;                      ELSE print 0
;
; REMEMBER
;   SHL: the leftmost bit goes to CF, a 0 enters on the right.
;        After 8 times the register is 0, the value is lost.
;   ROL: the leftmost bit goes to CF AND comes back on the right.
;        After 8 times the register has its old value again.
;   For Q21 (count the 0 bits), move INC BH to the part for 0.
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
    ; 13, 10 = new line.  $ = end of the string
    msg1 DB 13, 10, 'TYPE A CHARACTER: $'
    msg2 DB 13, 10, 'THE ASCII CODE OF $'
    msg3 DB ' IN BINARY IS: $'
    msg4 DB 13, 10, 'THE NUMBER OF 1 BITS IS: $'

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

    CALL TASK               ; print the 8 bits, BH = how many 1s

    ; ----- Print the count -----
    MOV AH, 09H
    LEA DX, msg4
    INT 21H
    MOV AH, 02H
    MOV DL, BH
    ADD DL, '0'             ; number to key: 2 -> '2'
    INT 21H

    MOV AH, 4CH             ; end the program
    INT 21H
MAIN ENDP

; ----- TASK: print the bits of BL and count the 1s in BH -----
TASK PROC
    MOV BH, 0               ; no 1s counted yet
    MOV CX, 8               ; 8 bits, so repeat 8 times

NEXT_BIT:
    ROL BL, 1               ; the leftmost bit goes to CF and also
                            ; comes back on the right side
                            ; 0100 0001 -> 1000 0010, CF = 0
    JC BIT_ONE              ; CF = 1, so the bit was 1

    MOV DL, '0'             ; the bit was 0
    JMP PRINT_BIT           ; skip the part for 1

BIT_ONE:
    INC BH                  ; count this 1
    MOV DL, '1'

PRINT_BIT:
    MOV AH, 02H             ; 02H prints whatever is in DL
    INT 21H
    LOOP NEXT_BIT           ; CX = CX - 1, go back while CX is not 0

                            ; 8 rotations are done, so BL is 41h again
    RET                     ; go back to MAIN
TASK ENDP
END MAIN
