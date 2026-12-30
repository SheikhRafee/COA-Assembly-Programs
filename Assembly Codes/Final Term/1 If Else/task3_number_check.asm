; =====================================================================
; POSITIVE OR NEGATIVE
; Reads one digit (it may have a minus sign) and prints
; Positive or Negative.
;
; IDEA:  IF first key = '-' THEN read the digit, make it negative
;        IF num < 0 THEN print Negative ELSE print Positive
;
; REMEMBER
;   AH = 01H  read one key, the ASCII code comes in AL
;   AH = 09H  print a string ending in $, put its address in DX
;   AH = 4CH  end the program
;   Key to number: SUB '0'
;   JL and JG are signed jumps, so they understand -3 < 0
;
; TAKE CARE: 0 prints Positive here, see the note at JG.
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
     prompt DB 13, 10,  'Enter a Number: $'
     msgPos DB 13, 10, 'Positive $'
     msgNeg DB 13, 10, 'Negative $'
     NL DB 13, 10, '$'      ; only a new line, not used in this program
     num DB ?               ; the number is saved here

.CODE
MAIN PROC

    MOV AX, @DATA           ; let the program find its variables
    MOV DS, AX              ; DS can't be loaded directly, so use AX

    ; ----- Print the prompt -----
    MOV AH, 09H
    LEA DX, prompt
    INT 21H

    ; ----- Read the first key: a digit or '-' -----
    MOV AH, 01H
    INT 21H                 ; AL = ASCII code of the key
    MOV BL, AL              ; keep a copy of the first key

    CMP BL, '-'             ; is it a minus sign?

    ; JE = Jump if Equal.
    ; WHY:        '-' is not a digit. If it came first, the real digit
    ;             is still to be read.
    ; JUMPS:      when the first key is '-' (ZF = 1). It goes to
    ;             READ_NEGATIVE.
    ; NO JUMP:    when it is any other key. It is the digit itself, so
    ;             the next line turns it into a number.
    JE READ_NEGATIVE

    ; ----- No minus sign, so it is a digit -----
    SUB BL, '0'             ; character to number: '3' becomes 3
    MOV num, BL

    ; JMP = jump always, it does not check any condition.
    ; WHY:        the positive number is saved, so go and check it.
    ; JUMPS:      over READ_NEGATIVE, which is right below.
    ; WITHOUT IT: the program walks into READ_NEGATIVE and waits for one
    ;             more key.
    JMP CHECK_NUMBER

; ----- NEGATIVE: read the digit after '-' -----
READ_NEGATIVE:
    MOV AH, 01H
    INT 21H                 ; AL = the digit after the minus sign
    SUB AL, '0'             ; '3' becomes 3
    NEG AL                  ; 3 becomes -3
    MOV num, AL

; ----- Both paths meet here: is num below or above 0? -----
CHECK_NUMBER:
    MOV AL, num
    CMP AL, 0               ; compare the number with 0

    ; JL = Jump if Less (signed).
    ; WHY:        a number less than 0 is negative.
    ; JUMPS:      when AL < 0, for example -3. It goes to
    ;             PRINT_NEGATIVE.
    ; NO JUMP:    when AL is 0 or more. The next line (JG) runs.
    JL PRINT_NEGATIVE

    ; JG = Jump if Greater (signed).
    ; WHY:        a number greater than 0 is positive.
    ; JUMPS:      when AL > 0, for example 3. It goes to PRINT_POSITIVE.
    ; NO JUMP:    when AL = 0. The program then walks into
    ;             PRINT_POSITIVE, because it is the next line, so 0 also
    ;             prints Positive.
    ; NOTE:       to treat 0 separately, add a JE to a new Zero label.
    JG PRINT_POSITIVE

; ----- Print Positive -----
PRINT_POSITIVE:
    MOV AH, 09H
    LEA DX, msgPos
    INT 21H

    ; JMP = jump always, it does not check any condition.
    ; WHY:        Positive is printed, so the work is finished.
    ; JUMPS:      to EXIT, over PRINT_NEGATIVE, which is right below.
    ; WITHOUT IT: Negative prints too.
    JMP EXIT

; ----- Print Negative -----
PRINT_NEGATIVE:
    MOV AH, 09H
    LEA DX, msgNeg
    INT 21H

    ; JMP = jump always, it does not check any condition.
    ; WHY:        Negative is printed, so go to the end.
    ; JUMPS:      to EXIT.
    ; NOTE:       EXIT is the very next line, so the program would reach
    ;             it even without this jump.
    JMP EXIT

; ----- Every path finishes here -----
EXIT:
    MOV AH, 4CH             ; end the program
    INT 21H

MAIN ENDP
END MAIN
