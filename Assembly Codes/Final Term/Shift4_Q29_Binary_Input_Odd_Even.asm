; =====================================================================
; SHIFT 4 (Q29): BINARY INPUT, COUNT THE 1 BITS, ODD OR EVEN
; Reads a binary number (at most 8 bits, Enter stops earlier).
; Prints how many 1 bits it has, then ODD or EVEN for that count.
; Type only 0 and 1.
; Sample:  10110110   ->   5   ->   ODD
;
; IDEA:  PART 1  read each key and build the number in BL
;        PART 2  shift BL 8 times and count the 1s
;        PART 3  TEST the count for odd or even
;
; REMEMBER
;   To add a new bit on the right side of BL:
;       SHL BL, 1      makes an empty place (0) on the right
;       OR  BL, AL     puts the new bit in that place
;   Example:  BL = 101, new bit = 1
;       after SHL:  1010
;       after OR:   1011
;   Key to bit: AND AL, 1    '0' = 30h -> 0     '1' = 31h -> 1
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
    ; 13, 10 = new line.  $ = end of the string
    msg1    DB 13, 10, 'USER INPUT: $'
    msg2    DB 13, 10, 'NUMBER OF 1 BITS: $'
    msgOdd  DB 13, 10, 'OUTPUT: ODD$'
    msgEven DB 13, 10, 'OUTPUT: EVEN$'

.CODE
MAIN PROC
    MOV AX, @DATA           ; let the program find its variables
    MOV DS, AX              ; DS can't be loaded directly, so use AX

    MOV AH, 09H
    LEA DX, msg1
    INT 21H

    ; ===== PART 1: READ THE BINARY NUMBER INTO BL =====
    MOV BL, 0               ; start with an empty number
    MOV CX, 8               ; read at most 8 bits

READ_BIT:
    MOV AH, 01H
    INT 21H                 ; AL = '0' or '1'
    CMP AL, 13              ; 13 = the Enter key
    JE COUNT                ; Enter pressed, so stop reading

    AND AL, 1               ; key to bit: keep only the last bit
    SHL BL, 1               ; make an empty place on the right
    OR BL, AL               ; put the new bit there
    LOOP READ_BIT           ; CX = CX - 1, go back while CX is not 0

    ; ===== PART 2: COUNT THE 1 BITS =====
COUNT:
    MOV BH, 0               ; no 1s counted yet
    MOV CX, 8               ; check all 8 bits

NEXT_BIT:
    SHL BL, 1               ; the leftmost bit falls into CF
    JNC SKIP                ; CF = 0, the bit was 0, don't count it
    INC BH                  ; CF = 1, count this 1
SKIP:
    LOOP NEXT_BIT

    ; ----- Print the count -----
    MOV AH, 09H
    LEA DX, msg2
    INT 21H
    MOV AH, 02H
    MOV DL, BH
    ADD DL, '0'             ; number to key: 5 -> '5'
    INT 21H

    ; ===== PART 3: IS THE COUNT ODD OR EVEN? =====
    TEST BH, 1              ; look at the last bit of the count
    JZ EVEN_NUM             ; last bit 0 (ZF = 1), so even

    LEA DX, msgOdd          ; last bit 1, so odd
    JMP SHOW                ; skip the even message
EVEN_NUM:
    LEA DX, msgEven

SHOW:
    MOV AH, 09H             ; print the message that DX points to
    INT 21H

    MOV AH, 4CH             ; end the program
    INT 21H
MAIN ENDP
END MAIN
