; =====================================================================
; PRINT A CHARACTER 50 TIMES (counter in a variable)
; Reads one character and prints it 50 times on a new line.
;
; IDEA:  count = 50
;        REPEAT print char, count = count - 1 UNTIL count = 0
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
      msg DB 13, 10, 'Enter a Character: $'
      char DB ?             ; the typed character is saved here
      count DB 50           ; the counter, starts at 50
      NL DB 13, 10, '$'     ; only a new line
.CODE
MAIN PROC
    MOV AX, @DATA           ; let the program find its variables
    MOV DS, AX              ; DS can't be loaded directly, so use AX

    ; ----- Print the message -----
    MOV AH, 09H
    LEA DX, msg
    INT 21h

    ; ----- Read one character -----
    MOV AH, 01H
    INT 21H                 ; AL = ASCII code of the key
    MOV char, AL            ; save it, because AL changes later

    ; ----- Move to a new line -----
    MOV AH, 09H
    LEA DX, NL
    INT 21H

; ----- LOOP: print the character one time -----
PRINT_LOOP:
    MOV AH, 02H
    MOV DL, char            ; 02H prints whatever is in DL
    INT 21H

    DEC count               ; count = count - 1, sets ZF = 1 at 0

    ; JNZ = Jump if Not Zero.
    ; WHY:        count tells how many prints are left. If some are
    ;             left, print again.
    ; JUMPS:      when count is not 0 (ZF = 0). It goes back up to
    ;             PRINT_LOOP.
    ; NO JUMP:    when count = 0 (ZF = 1). All 50 are printed, so the
    ;             program continues to EXIT.
    JNZ PRINT_LOOP

; ----- The loop is finished -----
EXIT:
    MOV AH, 4CH             ; end the program
    INT 21H

MAIN ENDP
END MAIN
