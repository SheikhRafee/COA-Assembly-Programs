; =====================================================================
; ROTATE 2 (Q27): REVERSE A BINARY NUMBER, COUNT THE 1s AND 0s (RCR)
; Same problem as Shift 5, but the reversed number is really stored
; in a register. This is the method from Lecture 7(b), slide 9.
; Type exactly 8 bits (only 0 and 1). No Enter is needed.
; Sample:  11010010   ->   01001011   ->   4 and 4
;
; IDEA:  PART 1  read 8 keys and build the number in BL
;        PART 2  move the bits from BL to BH through CF:
;                    SHL BL, 1    leftmost bit of BL goes into CF
;                    RCR BH, 1    CF enters BH from the left side
;                The first bit is pushed furthest to the right, so
;                BH has the bits in reverse order.
;        PART 3  print BH with ROL and count its 1s and 0s
;
; SMALL EXAMPLE WITH 3 BITS:  BL = 110
;        bit 1 enters BH:  1
;        bit 1 enters BH:  11
;        bit 0 enters BH:  011     <- reversed
;
; REMEMBER
;   CF is the bridge between BL and BH.
;   Nothing may change CF between SHL and RCR.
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

    ; ===== PART 1: READ 8 BITS INTO BL =====
    MOV BL, 0               ; start with an empty number
    MOV CX, 8               ; 8 bits

READ_BIT:
    MOV AH, 01H
    INT 21H                 ; AL = '0' or '1'
    AND AL, 1               ; key to bit: '0' -> 0, '1' -> 1
    SHL BL, 1               ; make an empty place on the right
    OR BL, AL               ; put the new bit there
    LOOP READ_BIT           ; CX = CX - 1, go back while CX is not 0

    ; ===== PART 2: REVERSE BL INTO BH =====
    MOV BH, 0               ; the reversed number will be here
    MOV CX, 8               ; 8 bits to move

REVERSE_BIT:
    SHL BL, 1               ; leftmost bit of BL -> CF
    RCR BH, 1               ; CF -> leftmost place of BH
    LOOP REVERSE_BIT        ; BL = 1101 0010, so BH = 0100 1011

    ; ===== PART 3: PRINT BH AND COUNT =====
    MOV AH, 09H
    LEA DX, msg2
    INT 21H
    MOV CX, 8               ; 8 bits to print

NEXT_BIT:
    ROL BH, 1               ; leftmost bit of BH -> CF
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
