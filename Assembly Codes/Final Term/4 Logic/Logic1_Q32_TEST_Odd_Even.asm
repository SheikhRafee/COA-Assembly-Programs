; =====================================================================
; LOGIC 1 (Q32): ODD OR EVEN USING TEST
; Reads one digit (0 - 9) and prints whether it is ODD or EVEN.
; Sample:  Enter a digit: 7   ->   7 is ODD
;
; IDEA:  IF last bit = 0 THEN print EVEN ELSE print ODD
;
; REMEMBER
;   TEST looks at bits like AND does, but it does NOT change the
;   register. It only sets the flags.
;   Last bit of an even number is 0:  6 = 0110
;   Last bit of an odd number is 1:   7 = 0111
;   Pattern: TEST x, 1 then JZ = even, JNZ = odd
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
    ; 13, 10 = new line.  $ = end of the string
    prompt  DB 13, 10, 'Enter a digit: $'
    NL      DB 13, 10, '$'      ; only a new line
    msgEven DB ' is EVEN$'
    msgOdd  DB ' is ODD$'
    num     DB ?                ; the typed digit is saved here

.CODE
MAIN PROC
    MOV AX, @DATA           ; let the program find its variables
    MOV DS, AX              ; DS can't be loaded directly, so use AX

    ; ----- Print the prompt -----
    MOV AH, 09H
    LEA DX, prompt
    INT 21H

    ; ----- Read the digit -----
    MOV AH, 01H
    INT 21H                 ; AL = ASCII code of the key, '7' = 37h
    MOV num, AL             ; save it, printing will change AL

    ; ----- Print the digit again on a new line -----
    MOV AH, 09H
    LEA DX, NL
    INT 21H
    MOV AH, 02H
    MOV DL, num
    INT 21H

    ; ----- Look at the last bit -----
    ; No SUB '0' needed: '7' = 37h = 0011 0111, the last bit is
    ; the same as the last bit of the number 7.
    MOV AL, num
    TEST AL, 1              ; 1 = 0000 0001, so only the last bit counts

    ; JZ = Jump if Zero.
    ; JUMPS:     when the last bit is 0 (ZF = 1), the digit is even.
    ; NO JUMP:   when the last bit is 1 (ZF = 0), the digit is odd.
    JZ EVEN_NUM

    ; ----- ELSE: odd -----
    MOV AH, 09H
    LEA DX, msgOdd
    INT 21H
    JMP END_IF              ; skip the even part below

; ----- THEN: even -----
EVEN_NUM:
    MOV AH, 09H
    LEA DX, msgEven
    INT 21H

; ----- END IF: both paths finish here -----
END_IF:
    MOV AH, 4CH             ; end the program
    INT 21H
MAIN ENDP
END MAIN
