; =====================================================================
; PRINT A CHARACTER 50 TIMES (counter in CL)
; Reads one character and prints it 50 times on a new line.
;
; IDEA:  CL = 50
;        REPEAT print char, CL = CL - 1 UNTIL CL = 0
;
; REMEMBER
;   AH = 01H  read one key, the ASCII code comes in AL
;   AH = 02H  print one character, put it in DL
;   AH = 09H  print a string ending in $, put its address in DX
;   AH = 4CH  end the program
;   Pattern: count DOWN with DEC, then JNZ. No CMP is needed,
;            because DEC sets ZF by itself.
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
    MOV CL, 50              ; counter = 50

; ----- LOOP: print the character one time -----
PRINT_LOOP:
    MOV AH, 02H
    MOV DL, char            ; 02H prints whatever is in DL
    INT 21H

    DEC CL                  ; CL = CL - 1, sets ZF = 1 when CL becomes 0

    ; JNZ = Jump if Not Zero.
    ; WHY:        CL tells how many prints are left. If some are left,
    ;             print again.
    ; JUMPS:      when CL is not 0 (ZF = 0). It goes back up to
    ;             PRINT_LOOP.
    ; NO JUMP:    when CL = 0 (ZF = 1). All 50 are printed, so the
    ;             program continues to the end.
    JNZ PRINT_LOOP

    ; ----- The loop is finished -----
    MOV AH, 4CH             ; end the program
    INT 21H

MAIN ENDP
END MAIN
