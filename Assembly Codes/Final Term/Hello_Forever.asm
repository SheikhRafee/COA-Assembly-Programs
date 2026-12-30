; =====================================================================
; PRINT HELLO WORLD FOREVER
; Prints HELLO WORLD again and again and never stops.
;
; IDEA:  a loop with no condition (an endless loop)
;
; REMEMBER
;   AH = 09H  print a string ending in $, put its address in DX
;   AH = 4CH  end the program
;   Jumping BACK to a label above = repeat
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
     msg DB 13,10, 'HELLO WORLD $' ; 13, 10 = new line, $ = end

.CODE
MAIN PROC

    MOV AX, @DATA           ; let the program find its variables
    MOV DS, AX              ; DS can't be loaded directly, so use AX

; ----- LOOP: print the message -----
PRINT_HELLO:
    MOV AH, 09H
    LEA DX, msg
    INT 21H

    ; JMP = jump always, it does not check any condition.
    ; WHY:        we want to print again, so go back up to PRINT_HELLO.
    ; JUMPS:      every time. There is no CMP before it, so nothing can
    ;             stop the loop. You must stop the emulator yourself.
    ; WITHOUT IT: HELLO WORLD prints once and the program ends.
    JMP PRINT_HELLO

    MOV AH, 4CH             ; never reached, because of the JMP above
    INT 21H

MAIN ENDP
END MAIN
