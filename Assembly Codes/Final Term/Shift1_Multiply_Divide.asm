; =====================================================================
; SHIFT 1: MULTIPLY AND DIVIDE BY SHIFTING
; No input. Shows 6 small examples, one on each line:
;   2 x 2 = 4        (SHL, 1 time)
;   2 x 4 = 8        (SHL, 2 times)
;   8 / 2 = 4        (SHR, 1 time)
;   8 / 4 = 2        (SHR, 2 times)
;   9 / 2 = 4 remainder 1   (the lost bit is in CF)
;   -8 / 2 = -4      (SAR, for negative numbers)
;
; IDEA:  In decimal, 23 moved left is 230, which is 23 x 10.
;        In binary, a number moved left is multiplied by 2,
;        and a number moved right is divided by 2.
;
; REMEMBER
;   Shift 1 time = 2,   2 times = 4,   3 times = 8
;   SHL (or SAL)  multiply
;   SHR           divide an unsigned number
;   SAR           divide a signed number, it keeps the minus sign
;   Shift by 1:         SHL BL, 1
;   Shift by 2 or more: put the count in CL, then SHL BL, CL
;   The bit that falls out goes into CF
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
    ; 13, 10 = new line.  $ = end of the string
    msg1 DB 13, 10, '2 x 2 = $'
    msg2 DB 13, 10, '2 x 4 = $'
    msg3 DB 13, 10, '8 / 2 = $'
    msg4 DB 13, 10, '8 / 4 = $'
    msg5 DB 13, 10, '9 / 2 = $'
    msgR DB ' remainder $'
    msg6 DB 13, 10, '-8 / 2 = -$'

.CODE
MAIN PROC
    MOV AX, @DATA           ; let the program find its variables
    MOV DS, AX              ; DS can't be loaded directly, so use AX

    ; ===== MULTIPLY: SHIFT LEFT =====

    ; ----- Example 1: 2 x 2 -----
    MOV BL, 2               ; BL = 0000 0010 = 2
    SHL BL, 1               ; BL = 0000 0100 = 4
                            ; every bit moves left, a 0 fills the right
    LEA DX, msg1
    CALL SHOW               ; print the message and BL

    ; ----- Example 2: 2 x 4 -----
    ; 4 = 2 x 2, so shift 2 times.
    MOV BL, 2               ; BL = 0000 0010 = 2
    MOV CL, 2               ; how many times to shift
    SHL BL, CL              ; 0000 0100 = 4, then 0000 1000 = 8
    LEA DX, msg2
    CALL SHOW

    ; ===== DIVIDE: SHIFT RIGHT =====

    ; ----- Example 3: 8 / 2 -----
    MOV BL, 8               ; BL = 0000 1000 = 8
    SHR BL, 1               ; BL = 0000 0100 = 4
                            ; every bit moves right, a 0 fills the left
    LEA DX, msg3
    CALL SHOW

    ; ----- Example 4: 8 / 4 -----
    MOV BL, 8               ; BL = 0000 1000 = 8
    MOV CL, 2               ; 4 = 2 x 2, so shift 2 times
    SHR BL, CL              ; 0000 0100 = 4, then 0000 0010 = 2
    LEA DX, msg4
    CALL SHOW

    ; ===== ODD NUMBER: WHERE DOES THE REMAINDER GO? =====

    ; ----- Example 5: 9 / 2 -----
    MOV BL, 9               ; BL = 0000 1001 = 9
    MOV BH, 0               ; BH will hold the remainder
    SHR BL, 1               ; BL = 0000 0100 = 4
                            ; the last bit (1) fell out into CF
    ADC BH, 0               ; BH = BH + 0 + CF = 1, the remainder
                            ; do this at once, before CF changes
    LEA DX, msg5
    CALL SHOW               ; prints 4

    MOV BL, BH              ; SHOW prints BL, so put the remainder there
    LEA DX, msgR
    CALL SHOW               ; prints 1

    ; ===== NEGATIVE NUMBER: USE SAR =====

    ; ----- Example 6: -8 / 2 -----
    ; SAR fills the left with a copy of the sign bit, so a negative
    ; number stays negative.
    ; WITH SHR:  a 0 fills the left, 0111 1100 = 124, which is wrong.
    MOV BL, -8              ; BL = 1111 1000 = -8
    SAR BL, 1               ; BL = 1111 1100 = -4
    NEG BL                  ; -4 becomes 4, because SHOW can only print
                            ; one digit. The minus sign is in msg6.
    LEA DX, msg6
    CALL SHOW

    MOV AH, 4CH             ; end the program
    INT 21H
MAIN ENDP

; ----- SHOW: print the message in DX, then the number in BL -----
; Works only for 0 to 9, because it prints one digit.
SHOW PROC
    MOV AH, 09H             ; print the message that DX points to
    INT 21H
    MOV DL, BL
    ADD DL, '0'             ; number to key: 4 -> '4'
    MOV AH, 02H             ; 02H prints whatever is in DL
    INT 21H
    RET                     ; go back to the line after CALL
SHOW ENDP
END MAIN
