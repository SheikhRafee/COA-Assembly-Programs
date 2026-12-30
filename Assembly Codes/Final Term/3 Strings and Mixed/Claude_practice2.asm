; =====================================================================
; PROBLEM 2: PASSWORD CHECKER
; Reads a password and compares it with Exam2026.
;   Right: prints Password Matched, then how many digits it has
;   Wrong: prints Wrong Password
;
; REMEMBER
;   AH = 0AH  read a whole string, put the buffer's address in DX
;   Buffer:   box 0 = maximum, box 1 = how many typed, box 2 = the text
;             so the text always starts at +2
;   0DH (13)  the Enter key, saved right after the user's last letter
;   SI = a place in memory       [SI] = the letter at that place
;   Characters are unsigned: use JB and JA, not JL and JG
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
    ; 13, 10 = new line, only for messages we PRINT.  $ = end of string
    prompt DB 13, 10, 'Enter Password: $'
    msgPASS DB 13, 10, 'Password Matched $'
    msgFAIL DB 13, 10, 'Wrong Password $'
    password DB 'Exam2026$'         ; no 13, 10 here, because we COMPARE it
    msgD DB 13, 10, 'Digits: $'
    msgL DB 13, 10, 'Locked $'      ; not used in this program
    count DB 0                      ; how many digits we have found
    userPASS DB 20, 21 DUP('$')     ; space for typing: maximum 20 with Enter

.CODE
MAIN PROC
    MOV AX, @DATA                   ; let the program find its variables
    MOV DS, AX

    ; ----- Print the prompt -----
    MOV AH, 09H
    LEA DX, prompt
    INT 21H

    ; ----- Read the whole password -----
    LEA DX, userPASS                ; where to store it
    MOV AH, 0AH                     ; read a string until Enter
    INT 21H

    ; ----- Put one finger on the first letter of each password -----
    LEA SI, userPASS+2              ; user's text (+2 skips the 2 length boxes)
    LEA DI, password                ; correct password

; ----- COMPARE: one letter at a time -----
COMPARE_LOOP:
    MOV AL, [SI]                    ; AL = user's letter
    MOV BL, [DI]                    ; BL = correct letter
    CMP BL, '$'                     ; is the correct password finished?

    ; JE = Jump if Equal.
    ; WHY:        $ marks the end of the correct password. If we reached
    ;             it, every letter so far was the same.
    ; JUMPS:      when BL = '$' (ZF = 1). It goes to END_CHECK.
    ; NO JUMP:    when BL is a normal letter. There is still a letter to
    ;             compare, so continue.
    JE END_CHECK

    CMP AL, BL                      ; are the two letters the same?

    ; JNE = Jump if Not Equal.
    ; WHY:        one different letter is enough to know it is wrong.
    ; JUMPS:      when AL and BL are different (ZF = 0). It goes to
    ;             NOT_MATCH.
    ; NO JUMP:    when they are the same. Move on to the next letters.
    JNE NOT_MATCH

    INC SI                          ; yes: move both to the next letter
    INC DI

    ; JMP = jump always, it does not check any condition.
    ; WHY:        these letters matched, so check the next pair.
    ; JUMPS:      back up to COMPARE_LOOP. The loop ends only through JE
    ;             or JNE above.
    ; WITHOUT IT: the program walks into END_CHECK after only one
    ;             letter.
    JMP COMPARE_LOOP

; ----- Did the user finish too? (stops Exam20267) -----
END_CHECK:
    CMP AL, 0DH                     ; is the user's next key Enter?

    ; JNE = Jump if Not Equal.
    ; WHY:        the correct password is finished, so the user must be
    ;             finished too. This stops Exam20267.
    ; JUMPS:      when the next key is not Enter (extra letters). It
    ;             goes to NOT_MATCH.
    ; NO JUMP:    when it is Enter. Both ended together, so it is a
    ;             match.
    JNE NOT_MATCH

    MOV AH, 09H                     ; yes: the passwords are the same
    LEA DX, msgPASS
    INT 21H

    ; ----- COUNT THE DIGITS -----
    LEA SI, userPASS+2              ; go back to the first letter

COUNT_LOOP:
    MOV AL, [SI]                    ; get one character
    CMP AL, 0DH                     ; Enter? then it is finished

    ; JE = Jump if Equal.
    ; WHY:        Enter comes after the last letter, so there is nothing
    ;             left to count.
    ; JUMPS:      when AL = 0DH. It goes to SHOW_COUNT.
    ; NO JUMP:    when it is a normal character. Check if it is a digit.
    JE SHOW_COUNT

    ; a digit is NOT below '0' AND NOT above '9'
    CMP AL, '0'

    ; JB = Jump if Below (unsigned).
    ; WHY:        digits start at '0', so anything below it is not a
    ;             digit.
    ; JUMPS:      when AL < '0'. It goes to NEXT_CHAR, so INC count is
    ;             skipped.
    ; NO JUMP:    when AL is '0' or above. Go on to the second test.
    JB NEXT_CHAR

    CMP AL, '9'

    ; JA = Jump if Above (unsigned).
    ; WHY:        digits stop at '9', so anything above it is not a
    ;             digit.
    ; JUMPS:      when AL > '9', for example 'E'. It goes to NEXT_CHAR,
    ;             so INC count is skipped.
    ; NO JUMP:    when AL is '9' or below. Both tests are passed, so it
    ;             is a digit and INC count runs.
    JA NEXT_CHAR

    INC count                       ; it is a digit, so add 1

NEXT_CHAR:
    INC SI                          ; move to the next character

    ; JMP = jump always, it does not check any condition.
    ; WHY:        there may be more characters to check.
    ; JUMPS:      back up to COUNT_LOOP. The loop ends only at Enter.
    ; WITHOUT IT: the count is printed after checking only one
    ;             character.
    JMP COUNT_LOOP

; ----- Print the count -----
SHOW_COUNT:
    MOV AH, 09H
    LEA DX, msgD
    INT 21H

    MOV AH, 02H                     ; print one character
    MOV DL, count
    ADD DL, '0'                     ; number to character: 4 becomes '4'
    INT 21H

    ; JMP = jump always, it does not check any condition.
    ; WHY:        the count is printed, so the work is finished.
    ; JUMPS:      to EXIT, over NOT_MATCH, which is right below.
    ; WITHOUT IT: Wrong Password prints too.
    JMP EXIT

; ----- WRONG PASSWORD -----
NOT_MATCH:
    MOV AH, 09H
    LEA DX, msgFAIL
    INT 21H

EXIT:
    MOV AH, 4CH                     ; end the program
    INT 21H

MAIN ENDP
END MAIN
