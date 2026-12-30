; =====================================================================
; PROGRAM 3: DISPLAY THE CHARACTER ONLY IF IT IS A CAPITAL LETTER
; Reads one character. If it is from 'A' to 'Z', prints it again.
; If it is anything else, prints nothing and ends.
;
; IDEA:  IF (char >= 'A') AND (char <= 'Z') THEN print char
;
; REMEMBER
;   AH = 1    read one key, the ASCII code comes in AL
;   AH = 2    print one character, put it in DL
;   AH = 4CH  end the program
;   'A' = 41h and 'Z' = 5Ah, all capital letters are between them
;   AND pattern: test for the OPPOSITE and jump out if it is true.
;                Only a character that passes both tests is printed.
; =====================================================================
 
.MODEL SMALL
.STACK 100H
.DATA
                            ; no variables, so DS is not set up below
 
.CODE
MAIN PROC
 
    ; ----- Take input -----
    MOV AH, 1
    INT 21H                 ; AL = ASCII code of the key
 
    ; ----- Test 1: check the lower boundary -----
    CMP AL, 'A'
 
    ; JL = Jump if Less.
    ; WHY:       capitals start at 'A', so anything below it is wrong.
    ;            We want AL >= 'A', so we jump on the opposite, AL < 'A'.
    ; JUMPS:     when AL < 'A', for example '5'. It goes to END_IF,
    ;            so nothing is printed.
    ; NO JUMP:   when AL is 'A' or above. Go on to test 2.
    JL END_IF
 
    ; ----- Test 2: check the upper boundary -----
    CMP AL, 'Z'
 
    ; JG = Jump if Greater.
    ; WHY:       capitals stop at 'Z', so anything above it is wrong.
    ;            We want AL <= 'Z', so we jump on the opposite, AL > 'Z'.
    ; JUMPS:     when AL > 'Z', for example 'b'. It goes to END_IF,
    ;            so nothing is printed.
    ; NO JUMP:   when AL is 'Z' or below. Both tests are passed, so it
    ;            is a capital letter and the lines below print it.
    JG END_IF
 
    ; ----- Passed both tests: display the character -----
    MOV DL, AL              ; 2 prints whatever is in DL
    MOV AH, 2
    INT 21H
 
; ----- END IF: every path finishes here -----
END_IF:
    MOV AH, 4CH             ; end the program
    INT 21H
MAIN ENDP
END MAIN
 