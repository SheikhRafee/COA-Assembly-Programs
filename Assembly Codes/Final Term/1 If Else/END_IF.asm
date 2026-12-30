; =====================================================================
; PROGRAM 1: DISPLAY THE CHARACTER AGAIN IF IT IS 'A'
; Reads one character. If it is 'A', prints it again.
; If it is anything else, prints nothing and ends.
;
; IDEA:  IF char = 'A' THEN print char
;
; REMEMBER
;   AH = 01H  read one key, the ASCII code comes in AL
;   AH = 02H  print one character, put it in DL
;   AH = 09H  print a string ending in $, put its address in DX
;   AH = 4CH  end the program
;   Pattern: set the flags (CMP), then jump (JE, JNE)
; =====================================================================
 
.MODEL SMALL
.STACK 100H
.DATA
    ; 13, 10 = new line.  $ = end of the string
    prompt DB 13, 10, 'Enter a character: $'
    char DB ?               ; the typed character is saved here
 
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
    MOV char, AL            ; save it
 
    ; ----- IF char = 'A' -----
    MOV AL, char            ; bring it back into AL to compare
    CMP AL, 'A'             ; is it capital A? ('a' is a different code)
 
    ; JE = Jump if Equal.
    ; WHY:       we want to print only when the character is 'A'.
    ; JUMPS:     when AL = 'A' (CMP found no difference, ZF = 1).
    ;            It goes to AGAIN, which prints the character.
    ; NO JUMP:   when AL is not 'A'. The next line (JNE) runs.
    JE AGAIN
 
    ; JNE = Jump if Not Equal.
    ; WHY:       AGAIN is right below. Without this jump, the program
    ;            would walk into AGAIN and print every character.
    ; JUMPS:     when AL is not 'A' (ZF = 0). It goes to END_IF,
    ;            so the printing is skipped.
    ; NO JUMP:   never happens here, JE already took the 'A' case.
    JNE END_IF
 
; ----- THEN: print the character again -----
AGAIN:
    MOV DL, AL              ; 02H prints whatever is in DL
    MOV AH, 02H
    INT 21H
 
; ----- END IF: both paths finish here -----
END_IF:
    MOV AH, 4CH             ; end the program
    INT 21H
MAIN ENDP
END MAIN
 