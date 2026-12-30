; =====================================================================
; PASSWORD CHECKER
; Reads a password and compares it with mypassword, letter by letter.
; Prints Password Matched or Password Not Matched.
;
; IDEA:  REPEAT compare one letter from each password
;        UNTIL two letters are different   (Not Matched)
;           OR the correct password ends   (Matched)
;
; REMEMBER
;   AH = 09H  print a string ending in $, put its address in DX
;   AH = 0AH  read a whole string, put the buffer's address in DX
;   AH = 4CH  end the program
;   Buffer after 0AH:
;     Box 0: how many characters are allowed?
;     Box 1: how many did the user type?
;     Box 2: the text starts here, hence +2
;   SI = a place in memory       [SI] = the letter at that place
;
; TAKE CARE
;   1. mypassword123 also prints Matched, because the program stops
;      checking when the correct password ends.
;   2. Box 0 is never set to 20. It holds '$', which 0AH reads as 36,
;      so a very long password can go past the end of userPASS.
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
    prompt DB 'Enter your Password: $'
    passMSG DB 13, 10, 'Password Matched $'
    failMSG DB 13, 10, 'Password Not Matched $'
    password DB 'mypassword$' ; the correct password, $ marks its end
    userPASS DB 20 DUP('$') ; space for the user's typing

.CODE
MAIN PROC
    MOV AX, @DATA           ; let the program find its variables
    MOV DS, AX              ; DS can't be loaded directly, so use AX

    ; ----- Print the prompt -----
    MOV AH, 09H
    LEA DX, prompt
    INT 21H

    ; ----- Read the whole password -----
    LEA DX, userPASS        ; where to store it
    MOV AH, 0AH             ; read a full string until Enter
    INT 21H

    ; ----- Put one finger on the first letter of each password -----
    LEA SI, userPASS+2      ; SI = first letter of the user's text
    LEA DI, password        ; DI = first letter of the correct password

; ----- LOOP: compare one letter from each -----
COMPARE_LOOP:
    MOV AL, [SI]            ; AL = user's letter
    MOV BL, [DI]            ; BL = correct letter
    CMP BL, '$'             ; is the correct password finished?

    ; JE = Jump if Equal.
    ; WHY:        $ marks the end of the correct password. If we reached
    ;             it, every letter before it was the same.
    ; JUMPS:      when BL = '$' (ZF = 1). It goes to END_CHECK, which
    ;             prints Password Matched.
    ; NO JUMP:    when BL is a normal letter. There is still a letter to
    ;             compare, so continue.
    JE END_CHECK

    CMP AL, BL              ; are the two letters the same?

    ; JNE = Jump if Not Equal.
    ; WHY:        one different letter is enough to know it is wrong.
    ; JUMPS:      when AL and BL are different (ZF = 0). It goes to
    ;             NOT_MATCH.
    ; NO JUMP:    when they are the same. Move on to the next letters.
    JNE NOT_MATCH

    INC SI                  ; next letter of the user's text
    INC DI                  ; next letter of the correct password

    ; JMP = jump always, it does not check any condition.
    ; WHY:        these letters matched, so check the next pair.
    ; JUMPS:      back up to COMPARE_LOOP. The loop ends only through JE
    ;             or JNE above.
    ; WITHOUT IT: the program walks into END_CHECK and prints Matched
    ;             after checking only one letter.
    JMP COMPARE_LOOP

; ----- Matched -----
END_CHECK:
    MOV AH, 09H
    LEA DX, passMSG
    INT 21H

    ; JMP = jump always, it does not check any condition.
    ; WHY:        Matched is printed, so the work is finished.
    ; JUMPS:      to EXIT, over NOT_MATCH, which is right below.
    ; WITHOUT IT: Password Not Matched prints too.
    JMP EXIT

; ----- Not matched -----
NOT_MATCH:
    MOV AH, 09H
    LEA DX, failMSG
    INT 21H

; ----- Every path finishes here -----
EXIT:
    MOV AH, 4CH             ; end the program
    INT 21H

MAIN ENDP
END MAIN
