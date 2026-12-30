; =====================================================================
; SHIFT 5 (Q27): REVERSE A BINARY NUMBER, COUNT THE 1s AND 0s
; Reads a binary number (at most 8 bits, Enter stops earlier).
; Prints it in reverse order, then how many 1s and 0s it has.
; Type only 0 and 1.
; Sample:  11010010   ->   01001011   ->   4 and 4
;
; IDEA:  PART 1  read each key and build the number in BL
;                (same as Shift 4)
;        PART 2  take the bits out from the RIGHT side with SHR.
;                The last bit comes out first, so it is reversed.
;                Count each bit while printing it.
;
; REMEMBER
;   SHL takes bits out from the left   -> normal order  (Shift 2)
;   SHR takes bits out from the right  -> reverse order (here)
;   In both, the bit that comes out goes into CF.
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
    ; 13, 10 = new line.  $ = end of the string
    msg1  DB 13, 10, 'Enter a binary number: $'
    msg2  DB 13, 10, 'Reversed binary: $'
    msg3  DB 13, 10, 'Number of 1s: $'
    msg4  DB 13, 10, 'Number of 0s: $'
    ones  DB 0              ; how many 1s
    zeros DB 0              ; how many 0s

.CODE
MAIN PROC
    MOV AX, @DATA           ; let the program find its variables
    MOV DS, AX              ; DS can't be loaded directly, so use AX

    MOV AH, 09H
    LEA DX, msg1
    INT 21H

    ; ===== PART 1: READ THE BINARY NUMBER INTO BL =====
    MOV BL, 0               ; start with an empty number
    MOV BH, 0               ; BH = how many bits were typed
    MOV CX, 8               ; read at most 8 bits

READ_BIT:
    MOV AH, 01H
    INT 21H                 ; AL = '0' or '1'
    CMP AL, 13              ; 13 = the Enter key
    JE REVERSE              ; Enter pressed, so stop reading

    AND AL, 1               ; key to bit: '0' -> 0, '1' -> 1
    SHL BL, 1               ; make an empty place on the right
    OR BL, AL               ; put the new bit there
    INC BH                  ; one more bit typed
    LOOP READ_BIT           ; CX = CX - 1, go back while CX is not 0

    ; ===== PART 2: PRINT IN REVERSE AND COUNT =====
REVERSE:
    MOV AH, 09H
    LEA DX, msg2
    INT 21H

    MOV CH, 0
    MOV CL, BH              ; CX = how many bits to print
    CMP CX, 0
    JE SHOW_COUNT           ; nothing was typed, so skip the loop

NEXT_BIT:
    SHR BL, 1               ; the rightmost bit falls into CF
    JC BIT_ONE              ; CF = 1, so the bit was 1

    INC zeros               ; the bit was 0, count it
    MOV DL, '0'
    JMP PRINT_BIT           ; skip the part for 1

BIT_ONE:
    INC ones                ; the bit was 1, count it
    MOV DL, '1'

PRINT_BIT:
    MOV AH, 02H             ; 02H prints whatever is in DL
    INT 21H
    LOOP NEXT_BIT

    ; ----- Print both counts -----
SHOW_COUNT:
    MOV AH, 09H
    LEA DX, msg3
    INT 21H
    MOV AH, 02H
    MOV DL, ones
    ADD DL, '0'             ; number to key: 4 -> '4'
    INT 21H

    MOV AH, 09H
    LEA DX, msg4
    INT 21H
    MOV AH, 02H
    MOV DL, zeros
    ADD DL, '0'
    INT 21H

    MOV AH, 4CH             ; end the program
    INT 21H
MAIN ENDP
END MAIN
