; =====================================================================
; LOGIC 6 (Q35): POSITIVE EVEN NUMBER AND SMALL LETTER
; Reads one digit and one character.
; If the number is positive and even, and the character is a small
; letter: prints both 5 times, then prints the letter as a capital.
; Otherwise prints an error message and ends.
; Sample:  4 and b   ->   4 b  (5 times), then Uppercase: B
;
; IDEA:  IF (number is 1 to 9) AND (number is even)
;           AND (char is 'a' to 'z')
;            THEN print 5 times, convert, print
;            ELSE print the error
;
; REMEMBER
;   0 is not positive, so the range starts at '1'
;   A minus sign is not in '1' to '9', so a negative number is an error
;   TEST x, 1    -> JNZ = odd
;   AND x, 0DFh  -> small letter to capital
;   Every failed check jumps to the SAME label, ERROR.
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
    ; 13, 10 = new line.  $ = end of the string
    prompt1 DB 13, 10, 'Enter a number: $'
    prompt2 DB 13, 10, 'Enter a character: $'
    NL      DB 13, 10, '$'  ; only a new line
    msgUp   DB 13, 10, 'Uppercase: $'
    msgErr  DB 13, 10, 'Invalid input!$'
    num     DB ?            ; the digit is saved here
    char    DB ?            ; the letter is saved here

.CODE
MAIN PROC
    MOV AX, @DATA           ; let the program find its variables
    MOV DS, AX              ; DS can't be loaded directly, so use AX

    ; ----- Read the number -----
    MOV AH, 09H
    LEA DX, prompt1
    INT 21H
    MOV AH, 01H
    INT 21H                 ; AL = ASCII code of the key
    MOV num, AL             ; save it

    ; ----- Read the character -----
    MOV AH, 09H
    LEA DX, prompt2
    INT 21H
    MOV AH, 01H
    INT 21H
    MOV char, AL            ; save it

    ; ----- Check 1: is the number positive (1 to 9)? -----
    MOV AL, num
    CMP AL, '1'
    JL ERROR                ; 0, a minus sign or another symbol
    CMP AL, '9'
    JG ERROR                ; not a digit

    ; ----- Check 2: is the number even? -----
    TEST AL, 1              ; look at the last bit only
    JNZ ERROR               ; last bit is 1, so it is odd

    ; ----- Check 3: is the character a small letter? -----
    MOV AL, char
    CMP AL, 'a'
    JL ERROR
    CMP AL, 'z'
    JG ERROR

    ; ----- All checks passed: print both 5 times -----
    MOV CX, 5               ; LOOP will repeat 5 times
PRINT_AGAIN:
    MOV AH, 09H             ; go to a new line
    LEA DX, NL
    INT 21H
    MOV AH, 02H             ; 02H prints whatever is in DL
    MOV DL, num
    INT 21H
    MOV DL, ' '             ; a space between them
    INT 21H
    MOV DL, char
    INT 21H
    LOOP PRINT_AGAIN        ; CX = CX - 1, go back while CX is not 0

    ; ----- Convert to capital and print -----
    AND char, 0DFh          ; bit 5 becomes 0: 'b' -> 'B'
    MOV AH, 09H
    LEA DX, msgUp
    INT 21H
    MOV AH, 02H
    MOV DL, char
    INT 21H
    JMP END_IF              ; skip the error message below

; ----- ELSE: any check failed -----
ERROR:
    MOV AH, 09H
    LEA DX, msgErr
    INT 21H

; ----- END IF: both paths finish here -----
END_IF:
    MOV AH, 4CH             ; end the program
    INT 21H
MAIN ENDP
END MAIN
