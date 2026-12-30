; =====================================================================
; LESS THAN, GREATER THAN OR EQUAL TO 5
; Reads one digit (it may have a minus sign) and is meant to print
; if it is less than, greater than or equal to 5.
;
; IDEA:  IF num < 5 THEN print Less than 5
;        ELSE IF num > 5 THEN print Greater than 5
;        ELSE print Equal to 5
;
; REMEMBER
;   AH = 01H  read one key, the ASCII code comes in AL
;   AH = 09H  print a string ending in $, put its address in DX
;   AH = 4CH  end the program
;   Key to number: SUB '0'
;   JL and JG are signed jumps, so they understand -3 < 5
;
; MISTAKE IN THIS PROGRAM: every digit without a minus sign prints
; Greater than 5. See the line marked MISTAKE below.
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
    prompt DB 'Enter a Number: $'
    msg1 DB 13, 10, 'Less than 5 $'
    msg2 DB 13, 10, 'Greater than 5 $'
    msg3 DB 13, 10, 'Equal to 5 $'
    num DB ?                ; the number is saved here

.CODE
MAIN PROC
    MOV AX, @DATA           ; let the program find its variables
    MOV DS, AX              ; DS can't be loaded directly, so use AX

    MOV CL, 5               ; the value we compare with later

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
    ;             NEGATIVE.
    ; NO JUMP:    when it is any other key. It is the digit itself, so
    ;             the next line turns it into a number.
    JE NEGATIVE

    ; ----- No minus sign, so it is a digit -----
    SUB BL, '0'             ; BL: '3' (33h) becomes 3. AL is still 33h
    MOV num, AL             ; MISTAKE: should be MOV num, BL (AL is still ASCII)

    ; JMP = jump always, it does not check any condition.
    ; WHY:        the number is saved, so go and compare it.
    ; JUMPS:      over NEGATIVE, which is right below.
    ; WITHOUT IT: the program walks into NEGATIVE and waits for one more
    ;             key.
    JMP CHECKING

; ----- NEGATIVE: read the digit after '-' -----
NEGATIVE:
    MOV AH, 01H
    INT 21H                 ; AL = the digit after the minus sign
    SUB AL, '0'             ; '3' becomes 3
    NEG AL                  ; 3 becomes -3
    MOV num, AL             ; correct here, because SUB and NEG used AL

    ; JMP = jump always, it does not check any condition.
    ; WHY:        the negative number is saved, so go and compare it.
    ; JUMPS:      to CHECKING.
    ; NOTE:       CHECKING is the very next line, so the program would
    ;             reach it even without this jump.
    JMP CHECKING

; ----- Both paths meet here: compare with 5 -----
CHECKING:
    CMP num, CL             ; compare the number with 5

    ; JL = Jump if Less (signed).
    ; WHY:        the first of the three possible answers.
    ; JUMPS:      when num < 5. It goes to LESS_THAN.
    ; NO JUMP:    when num is 5 or more. The next line (JG) runs.
    JL LESS_THAN

    ; JG = Jump if Greater (signed).
    ; WHY:        the second possible answer. It uses the same CMP,
    ;             because a jump does not change the flags.
    ; JUMPS:      when num > 5. It goes to GREATER_THAN.
    ; NO JUMP:    when num = 5. The next line (JE) runs.
    JG GREATER_THAN

    ; JE = Jump if Equal.
    ; WHY:        LESS_THAN is right below, so the equal case must jump
    ;             away.
    ; JUMPS:      when num = 5 (ZF = 1). It goes to EQUAL.
    ; NO JUMP:    never happens here, JL and JG already took the other
    ;             cases.
    JE EQUAL

; ----- Print Less than 5 -----
LESS_THAN:
    MOV AH, 09H
    LEA DX, msg1
    INT 21H

    ; JMP = jump always, it does not check any condition.
    ; WHY:        the message is printed, so the work is finished.
    ; JUMPS:      to EXIT, over the other two messages.
    ; WITHOUT IT: Greater than 5 prints too.
    JMP EXIT

; ----- Print Greater than 5 -----
GREATER_THAN:
    MOV AH, 09H
    LEA DX, msg2
    INT 21H

    ; JMP = jump always, it does not check any condition.
    ; WHY:        the message is printed, so the work is finished.
    ; JUMPS:      to EXIT, over EQUAL, which is right below.
    ; WITHOUT IT: Equal to 5 prints too.
    JMP EXIT

; ----- Print Equal to 5 -----
EQUAL:
    MOV AH, 09H
    LEA DX, msg3
    INT 21H

    ; JMP = jump always, it does not check any condition.
    ; WHY:        the message is printed, so go to the end.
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
