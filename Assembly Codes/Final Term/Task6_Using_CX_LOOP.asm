; =====================================================================
; PRINT A CHARACTER 50 TIMES (using LOOP and CX)
; Reads one character and prints it 50 times on a new line.
;
; IDEA:  CX = 50
;        REPEAT print char UNTIL CX = 0
;
; REMEMBER
;   AH = 01H  read one key, the ASCII code comes in AL
;   AH = 02H  print one character, put it in DL
;   AH = 09H  print a string ending in $, put its address in DX
;   AH = 4CH  end the program
;   LOOP always counts with CX, no other register.
;   LOOP label  does the same work as  DEC CX + JNZ label
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
    msg DB 13, 10, 'Enter a character: $'
    char DB ?               ; the typed character is saved here
    NL DB 13, 10, '$'       ; only a new line

.CODE
MAIN PROC
    MOV AX, @DATA           ; let the program find its variables
    MOV DS, AX              ; DS can't be loaded directly, so use AX

    ; ----- Print the message -----
    MOV AH, 09H
    LEA DX, msg
    INT 21H

    ; ----- Read one character -----
    MOV AH, 01H
    INT 21H                 ; AL = ASCII code of the key
    MOV char, AL            ; save it, because AL changes later

    ; ----- Move to a new line -----
    MOV AH, 09H
    LEA DX, NL
    INT 21H

    ; ----- Set the counter -----
    MOV CX, 50              ; repeat 50 times, LOOP needs the count in CX

; ----- LOOP: print the character one time -----
PRINT_LOOP:
    MOV AH, 02H
    MOV DL, char            ; 02H prints whatever is in DL
    INT 21H

    ; LOOP = CX minus 1, then jump if CX is not 0.
    ; WHY:        CX tells how many prints are left. LOOP does the
    ;             counting and the jumping in one instruction.
    ; JUMPS:      when CX is still not 0. It goes back up to PRINT_LOOP.
    ; NO JUMP:    when CX becomes 0. All 50 are printed, so the program
    ;             continues to the end.
    LOOP PRINT_LOOP

    ; ----- The loop is finished -----
    MOV AH, 4CH             ; end the program
    INT 21H

MAIN ENDP
END MAIN
