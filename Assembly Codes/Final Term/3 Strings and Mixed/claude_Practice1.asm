; =====================================================================
; PROBLEM 1: NUMBER CHECKER
; Reads one digit (it may have a minus sign) and prints:
;   1. Negative, Zero or Positive
;   2. Less than, Equal to or Greater than 5   (only if positive)
;   3. Odd or Even                             (only if positive)
;   4. That many stars                         (only if positive)
;
; REMEMBER
;   AH = 01H  read one key, the ASCII code comes in AL
;   AH = 02H  print one character, put it in DL
;   AH = 09H  print a string ending in $, put its address in DX
;   AH = 4CH  end the program
;   Key to number: SUB '0'      Number to key: ADD '0'
;   Pattern: set the flags (CMP or SHR), then jump (JE, JG, JL, JC)
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
    ; 13, 10 = new line.  $ = end of the string
    prompt DB 13, 10, 'Enter a number: $'
    msgPOS DB 13, 10, 'Positive $'
    msgNEG DB 13, 10, 'Negative $'
    msgZ DB 13, 10, 'ZERO $'
    msg1 DB 13, 10, 'Greater than 5 $'
    msg2 DB 13, 10, 'Less than 5 $'
    msg3 DB 13, 10, 'Equal to 5 $'
    msgE DB 13, 10, 'Even $'
    msgO DB 13, 10, 'Odd $'
    NL DB 13, 10, '$'       ; only a new line
    num DB ?                ; the number is saved here

.CODE
MAIN PROC
    MOV AX, @DATA           ; let the program find its variables
    MOV DS, AX              ; DS can't be loaded directly, so use AX

    MOV CL, 5               ; the value we compare with later

    ; ----- Print the prompt -----
    MOV AH, 09H
    LEA DX, prompt
    INT 21H

    ; ----- Read the first key: a digit or '-' -----
    MOV AH, 01H
    INT 21H                 ; AL = ASCII code of the key
    MOV BL, AL              ; keep a copy, because AL changes later

    CMP BL, '-'             ; is it a minus sign?

    ; JE = Jump if Equal.
    ; WHY:        '-' is not a digit. If it came first, the real digit
    ;             is still to be read.
    ; JUMPS:      when BL = '-' (ZF = 1). It goes to NEGATIVE_NUM.
    ; NO JUMP:    when it is any other key. It is the digit itself, so
    ;             continue below.
    JE NEGATIVE_NUM

    ; ----- No minus sign, so it is a digit -----
    SUB BL, '0'             ; character to number: '7' (37h) - 30h = 7
    MOV num, BL             ; save the number

    CMP BL, 0               ; is it zero? (check BEFORE printing Positive)

    ; JE = Jump if Equal.
    ; WHY:        0 is not positive or negative, so it needs its own
    ;             message.
    ; JUMPS:      when BL = 0 (ZF = 1). It goes to ZERO_NUM.
    ; NO JUMP:    when it is 1 to 9. It is positive, so continue below.
    JE ZERO_NUM

    MOV AH, 09H             ; not '-' and not 0, so it is positive
    LEA DX, msgPOS
    INT 21H

    ; JMP = jump always, it does not check any condition.
    ; WHY:        Positive is printed, now compare the number with 5.
    ; JUMPS:      to CHECK_NUM, over the Negative and Zero blocks.
    ; WITHOUT IT: the program walks into NEGATIVE_NUM and waits for one
    ;             more key.
    JMP CHECK_NUM

; ----- NEGATIVE: read the digit after '-' -----
NEGATIVE_NUM:
    MOV AH, 01H
    INT 21H                 ; AL = the digit's ASCII code
    SUB AL, '0'             ; '4' becomes 4
    NEG AL                  ; 4 becomes -4
    MOV num, AL

    MOV AH, 09H
    LEA DX, msgNEG
    INT 21H

    ; JMP = jump always, it does not check any condition.
    ; WHY:        for a negative number there is nothing more to do.
    ; JUMPS:      to EXIT.
    ; WITHOUT IT: the program walks into ZERO_NUM and prints ZERO too.
    JMP EXIT

; ----- ZERO -----
ZERO_NUM:
    MOV AH, 09H
    LEA DX, msgZ
    INT 21H

    ; JMP = jump always, it does not check any condition.
    ; WHY:        for zero there is nothing more to do.
    ; JUMPS:      to EXIT.
    ; WITHOUT IT: the program walks into CHECK_NUM and prints Less than
    ;             5 too.
    JMP EXIT

; ----- POSITIVE: compare with 5 -----
CHECK_NUM:
    MOV AL, num
    CMP AL, CL              ; compare the number with 5

    ; JG = Jump if Greater (signed).
    ; WHY:        the first of the three possible answers.
    ; JUMPS:      when the number > 5. It goes to GREATER.
    ; NO JUMP:    when it is 5 or less. The next line (JL) runs.
    JG GREATER

    ; JL = Jump if Less (signed).
    ; WHY:        the second possible answer. It uses the same CMP,
    ;             because a jump does not change the flags.
    ; JUMPS:      when the number < 5. It goes to LESS_THAN.
    ; NO JUMP:    when it is 5. The next line (JE) runs.
    JL LESS_THAN

    ; JE = Jump if Equal.
    ; WHY:        GREATER is right below, so the equal case must jump
    ;             away.
    ; JUMPS:      when the number = 5 (ZF = 1). It goes to EQUAL.
    ; NO JUMP:    never happens here, JG and JL already took the other
    ;             cases.
    JE EQUAL

; Each block ends with JMP. Without it, the next message prints too.
GREATER:
    MOV AH, 09H
    LEA DX, msg1
    INT 21H

    ; JMP = jump always, it does not check any condition.
    ; WHY:        the message is printed, now check odd or even.
    ; JUMPS:      to ODD_EVEN, over the other two messages.
    ; WITHOUT IT: Less than 5 prints too.
    JMP ODD_EVEN

LESS_THAN:
    MOV AH, 09H
    LEA DX, msg2
    INT 21H

    ; JMP = jump always, it does not check any condition.
    ; WHY:        the message is printed, now check odd or even.
    ; JUMPS:      to ODD_EVEN, over EQUAL, which is right below.
    ; WITHOUT IT: Equal to 5 prints too.
    JMP ODD_EVEN

EQUAL:
    MOV AH, 09H
    LEA DX, msg3
    INT 21H

    ; JMP = jump always, it does not check any condition.
    ; WHY:        the message is printed, now check odd or even.
    ; JUMPS:      to ODD_EVEN.
    ; NOTE:       ODD_EVEN is the next label, so the program would reach
    ;             it even without this jump.
    JMP ODD_EVEN

; ----- ODD OR EVEN: divide by 2 and look at the leftover -----
ODD_EVEN:
    MOV AL, num             ; use a copy, because SHR changes AL
    SHR AL, 1               ; AL / 2, the leftover goes into CF

    ; JC = Jump if Carry (CF = 1).
    ; WHY:        SHR divided by 2 and put the leftover in CF. A
    ;             leftover means the number is odd.
    ; JUMPS:      when CF = 1 (leftover 1). It goes to IS_ODD.
    ; NO JUMP:    when CF = 0 (no leftover). It is even, so the lines
    ;             below print Even.
    JC IS_ODD

    MOV AH, 09H             ; CF = 0: no leftover, so it is even
    LEA DX, msgE
    INT 21H

    ; JMP = jump always, it does not check any condition.
    ; WHY:        Even is printed, now print the stars.
    ; JUMPS:      to STARS, over IS_ODD, which is right below.
    ; WITHOUT IT: Odd prints too.
    JMP STARS

IS_ODD:
    MOV AH, 09H
    LEA DX, msgO
    INT 21H

    ; JMP = jump always, it does not check any condition.
    ; WHY:        Odd is printed, now print the stars.
    ; JUMPS:      to STARS.
    ; NOTE:       STARS is the next label, so the program would reach it
    ;             even without this jump.
    JMP STARS

; ----- STARS: odd and even numbers both come here -----
STARS:
    MOV AH, 09H             ; start on a new line
    LEA DX, NL
    INT 21H

    MOV CH, 0               ; LOOP counts with CX (CH and CL together),
    MOV CL, num             ; so CH = 0 and CL = num makes CX = num

PRINT_LOOP:
    MOV AH, 02H             ; print one character
    MOV DL, '*'             ; 02H needs the character itself in DL
    INT 21H

    ; LOOP = CX minus 1, then jump if CX is not 0.
    ; WHY:        CX tells how many stars are left. LOOP does the
    ;             counting and the jumping in one instruction.
    ; JUMPS:      when CX is still not 0. It goes back up to PRINT_LOOP.
    ; NO JUMP:    when CX becomes 0. All the stars are printed, so
    ;             continue to EXIT.
    LOOP PRINT_LOOP

EXIT:
    MOV AH, 4CH             ; end the program
    INT 21H

MAIN ENDP
END MAIN
