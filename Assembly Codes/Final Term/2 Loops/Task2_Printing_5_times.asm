; =====================================================================
; PRINT HELLO WORLD 5 TIMES, THEN BYE WORLD
; Prints HELLO WORLD 5 times, then prints Bye World once.
;
; IDEA:  count = 0
;        REPEAT print hello, count = count + 1 UNTIL count = 5
;        print bye
;
; REMEMBER
;   AH = 09H  print a string ending in $, put its address in DX
;   AH = 4CH  end the program
;   Pattern: count UP with INC, then CMP with the limit
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
     count DB 0             ; how many times we have printed
     helloMsg DB 13,10, 'HELLO WORLD $'
     byeMsg DB 13, 10, 'Bye World $'

.CODE
MAIN PROC

    MOV AX, @DATA           ; let the program find its variables
    MOV DS, AX              ; DS can't be loaded directly, so use AX

; ----- LOOP: print hello and count it -----
PRINT_HELLO:
    MOV AH, 09H
    LEA DX, helloMsg
    INT 21H

    INC count               ; count this print
    CMP count, 5            ; have we printed 5 times?

    ; JE = Jump if Equal.
    ; WHY:        after the 5th print we must stop repeating.
    ; JUMPS:      when count = 5 (ZF = 1). It goes to PRINT_BYE, which
    ;             is outside the loop.
    ; NO JUMP:    when count is 1, 2, 3 or 4. The next line (JMP) runs
    ;             and repeats the loop.
    JE PRINT_BYE

    ; JMP = jump always, it does not check any condition.
    ; WHY:        count is not 5 yet, so print hello again.
    ; JUMPS:      back up to PRINT_HELLO. The program only reaches this
    ;             line when JE did not jump.
    ; WITHOUT IT: the program walks into PRINT_BYE after the first
    ;             hello.
    JMP PRINT_HELLO

; ----- After the loop: print bye -----
PRINT_BYE:
    MOV AH, 09H
    LEA DX, byeMsg
    INT 21H

    MOV AH, 4CH             ; end the program
    INT 21H

MAIN ENDP
END MAIN
