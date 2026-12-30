; =====================================================================
; LOGIC 4 (Q13): CHECK FOR A LETTER AND SWAP ITS CASE
; Reads one character. Small becomes capital, capital becomes small.
; If it is not a letter, prints Not a letter.
; Sample:  b -> B     B -> b     5 -> Not a letter
;
; IDEA:  IF char is 'A' to 'Z'  OR  char is 'a' to 'z'
;            THEN flip bit 5 and print
;            ELSE print Not a letter
;
; REMEMBER
;   XOR flips bits: a 1 in the mask flips the bit,
;                   a 0 in the mask keeps the bit.
;   20h = 0010 0000, only bit 5 is 1
;   'A' = 41h, 'Z' = 5Ah, 'a' = 61h, 'z' = 7Ah
;   There are other symbols between 'Z' and 'a' ( [ \ ] ^ _ ` ),
;   so two separate ranges must be checked.
;   One way only:  AND AL, 0DFh = to capital    OR AL, 20h = to small
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
    ; 13, 10 = new line.  $ = end of the string
    prompt DB 13, 10, 'Enter a character: $'
    msg    DB 13, 10, 'Converted: $'
    msgErr DB 13, 10, 'Not a letter$'
    char   DB ?             ; the character is saved here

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

    ; ----- Range 1: is it 'A' to 'Z'? -----
    CMP AL, 'A'
    JL NOT_LETTER           ; below 'A', it can't be any letter
    CMP AL, 'Z'
    JLE SWAP                ; 'A' to 'Z', so it is a capital letter

    ; ----- Range 2: is it 'a' to 'z'? (AL is above 'Z' here) -----
    CMP AL, 'a'
    JL NOT_LETTER           ; a symbol between 'Z' and 'a'
    CMP AL, 'z'
    JG NOT_LETTER           ; above 'z'
                            ; passed both, so it is a small letter

; ----- THEN: a letter, swap its case -----
SWAP:
    XOR AL, 20h             ; flip bit 5: 'b' -> 'B' and 'B' -> 'b'
    MOV char, AL            ; save it before printing the message

    MOV AH, 09H
    LEA DX, msg
    INT 21H
    MOV AH, 02H             ; 02H prints whatever is in DL
    MOV DL, char
    INT 21H
    JMP END_IF              ; skip the error message below

; ----- ELSE: not a letter -----
NOT_LETTER:
    MOV AH, 09H
    LEA DX, msgErr
    INT 21H

; ----- END IF: both paths finish here -----
END_IF:
    MOV AH, 4CH             ; end the program
    INT 21H
MAIN ENDP
END MAIN
