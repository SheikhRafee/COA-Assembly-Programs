; =====================================================================
; PROGRAM 2: PASS OR FAIL
; Reads a single digit mark (0 - 9).
; Prints P if the mark is 5 or more, F if it is less than 5.
;
; IDEA:  IF mark < 5 THEN print 'F' ELSE print 'P'
;
; REMEMBER
;   AH = 01H  read one key, the ASCII code comes in AL
;   AH = 02H  print one character, put it in DL
;   AH = 09H  print a string ending in $, put its address in DX
;   AH = 4CH  end the program
;   Pattern: set the flags (CMP), then jump (JL)
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
    ; 13, 10 = new line.  $ = end of the string
    prompt DB 13, 10, 'Enter a single digit mark(0 - 9): $'
    num    DB ? ; the typed mark is saved here

.CODE
MAIN PROC
    MOV AX, @DATA ; let the program find its variables
    MOV DS, AX    ; DS can't be loaded directly, so use AX

    ; ----- Print the prompt -----
    MOV AH, 09H
    LEA DX, prompt
    INT 21H

    ; ----- Read the mark -----
    MOV AH, 01H
    INT 21H     ; AL = ASCII code of the key, '7' = 37h
    MOV num, AL ; save it

    ; ----- IF mark < 5 -----
    MOV AL, num ; bring it back into AL to compare
    CMP AL, '5' ; both are characters, so no SUB '0' needed

    ; JL = Jump if Less.
    ; WHY:       a mark below 5 is a fail, so it needs a different path.
    ; JUMPS:     when AL < '5' (marks 0 to 4). It goes to ELSE_PART,
    ;            which prints F.
    ; NO JUMP:   when AL is '5' or more (marks 5 to 9). The program
    ;            continues to the next line, which is the pass part.
    JL ELSE_PART

    ; ----- Not less than 5, so it is a pass -----
    MOV DL, 'P' ; DL = the character to print

    ; JMP = jump always, it does not check any condition.
    ; WHY:       P is ready in DL, so go to DISPLAY to print it.
    ; NOTE:      DISPLAY is the very next line, so the program would
    ;            reach it even without this jump.
    JMP DISPLAY

; ----- PASS: print the P that is waiting in DL -----
DISPLAY:
    MOV AH, 02H
    INT 21H

    ; JMP = jump always.
    ; WHY:       P is printed, so the work is finished. ELSE_PART is
    ;            right below, and this jump skips over it.
    ; WITHOUT IT: the program walks into ELSE_PART and prints F too,
    ;            so a pass would show PF.
    JMP END_IF

; ----- FAIL: print F -----
ELSE_PART:
    MOV AH, 02H
    MOV DL, 'F'
    INT 21H

    ; JMP = jump always.
    ; WHY:       F is printed, so go to the end.
    ; NOTE:      END_IF is the very next line, so the program would
    ;            reach it even without this jump.
    JMP END_IF

; ----- END IF: both paths finish here -----
END_IF:
    MOV AH, 4CH ; end the program
    INT 21H
MAIN ENDP
END MAIN
