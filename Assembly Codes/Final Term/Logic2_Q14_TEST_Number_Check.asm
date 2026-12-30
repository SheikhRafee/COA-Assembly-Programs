; =====================================================================
; LOGIC 2 (Q14): CHECK FOR A NUMBER, THEN ODD OR EVEN USING TEST
; Reads one character. If it is not a digit, prints Not a number.
; If it is a digit, prints Odd or Even.
;
; IDEA:  IF (char >= '0') AND (char <= '9')
;            THEN use TEST to find odd or even
;            ELSE print Not a number
;
; REMEMBER
;   '0' = 30h and '9' = 39h, all digits are between them
;   Range check: jump out on the OPPOSITE condition (JL, JG)
;   Same as Logic 1, only the range check is new.
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
    ; 13, 10 = new line.  $ = end of the string
    prompt  DB 13, 10, 'Enter a character: $'
    msgEven DB 13, 10, 'Even$'
    msgOdd  DB 13, 10, 'Odd$'
    msgErr  DB 13, 10, 'Not a number$'

.CODE
MAIN PROC
    MOV AX, @DATA           ; let the program find its variables
    MOV DS, AX              ; DS can't be loaded directly, so use AX

    ; ----- Print the prompt -----
    MOV AH, 09H
    LEA DX, prompt
    INT 21H

    ; ----- Read one character -----
    MOV AH, 01H
    INT 21H                 ; AL = ASCII code of the key

    ; ----- Is it a digit? -----
    CMP AL, '0'
    JL NOT_NUM              ; below '0', so not a digit
    CMP AL, '9'
    JG NOT_NUM              ; above '9', so not a digit

    ; ----- It is a digit: look at the last bit -----
    TEST AL, 1              ; AL does not change, only the flags
    JZ EVEN_NUM             ; last bit 0 (ZF = 1), so even

    ; ----- Last bit is 1, so odd -----
    LEA DX, msgOdd          ; DX = the message to print
    JMP SHOW                ; skip the other messages

EVEN_NUM:
    LEA DX, msgEven
    JMP SHOW

NOT_NUM:
    LEA DX, msgErr          ; no jump needed, SHOW is the next line

; ----- Print the message that DX points to -----
SHOW:
    MOV AH, 09H
    INT 21H

    MOV AH, 4CH             ; end the program
    INT 21H
MAIN ENDP
END MAIN
