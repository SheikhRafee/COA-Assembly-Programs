; =====================================================================
; LOGIC 3 (Q24): SMALL LETTER TO CAPITAL LETTER USING AND
; Reads a small letter and prints it as a capital letter.
; Uses 2 procedures: MAIN (input and output) and TASK (converts).
; Sample:  b   ->   B
;
; IDEA:  small and capital letters differ in ONE bit only (bit 5)
;            'b' = 62h = 0110 0010
;            'B' = 42h = 0100 0010
;                          ^ this bit: 1 = small, 0 = capital
;        So turn that bit OFF.
;
; REMEMBER
;   AND turns bits OFF: a 0 in the mask clears the bit,
;                       a 1 in the mask keeps the bit.
;   0DFh = 1101 1111, only bit 5 is 0
;   Hex that starts with a letter needs a 0 in front: 0DFh, not DFh
;   CALL goes to a procedure, RET comes back to the line after CALL
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
    ; 13, 10 = new line.  $ = end of the string
    prompt DB 13, 10, 'Enter a small letter: $'
    msg    DB 13, 10, 'Capital letter: $'
    char   DB ?             ; the letter is saved here

.CODE
MAIN PROC
    MOV AX, @DATA           ; let the program find its variables
    MOV DS, AX              ; DS can't be loaded directly, so use AX

    ; ----- Print the prompt -----
    MOV AH, 09H
    LEA DX, prompt
    INT 21H

    ; ----- Read the letter -----
    MOV AH, 01H
    INT 21H                 ; AL = ASCII code of the key
    MOV char, AL            ; save it, TASK will use it

    CALL TASK               ; convert char, then come back here

    ; ----- Print the result -----
    MOV AH, 09H
    LEA DX, msg
    INT 21H
    MOV AH, 02H             ; 02H prints whatever is in DL
    MOV DL, char
    INT 21H

    MOV AH, 4CH             ; end the program
    INT 21H
MAIN ENDP

; ----- TASK: change char from small to capital -----
TASK PROC
    MOV AL, char
    AND AL, 0DFh            ; bit 5 becomes 0:  62h 'b' -> 42h 'B'
    MOV char, AL            ; save the capital letter
    RET                     ; go back to MAIN
TASK ENDP
END MAIN
