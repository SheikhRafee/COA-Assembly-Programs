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
    msgL DB 13, 10, 'Locked $'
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
    JE END_CHECK                    ; yes: every letter matched so far
    CMP AL, BL                      ; are the two letters the same?
    JNE NOT_MATCH                   ; no: wrong password
    INC SI                          ; yes: move both to the next letter
    INC DI
    JMP COMPARE_LOOP

; ----- Did the user finish too? (stops Exam20267) -----
END_CHECK:
    CMP AL, 0DH                     ; is the user's next key Enter?
    JNE NOT_MATCH                   ; no: extra letters, so it is wrong
    
    MOV AH, 09H                     ; yes: the passwords are the same
    LEA DX, msgPASS
    INT 21H 

    ; ----- COUNT THE DIGITS -----
    LEA SI, userPASS+2              ; go back to the first letter

COUNT_LOOP:
    MOV AL, [SI]                    ; get one character
    CMP AL, 0DH                     ; Enter? then it is finished
    JE SHOW_COUNT

    ; a digit is NOT below '0' AND NOT above '9'
    CMP AL, '0'
    JB NEXT_CHAR                    ; below '0': not a digit
    CMP AL, '9'
    JA NEXT_CHAR                    ; above '9': not a digit
    INC count                       ; it is a digit, so add 1

NEXT_CHAR:
    INC SI                          ; move to the next character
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
    JMP EXIT                        ; skip the Wrong Password part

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