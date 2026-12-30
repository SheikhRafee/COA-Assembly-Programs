; =====================================================================
; PROGRAM 4: VOWEL OR NOT
; Reads one character. If it is a, e, i, o or u, prints Vowel.
; If it is anything else, prints N.
;
; IDEA:  IF char = 'a' OR 'e' OR 'i' OR 'o' OR 'u'
;            THEN print Vowel
;            ELSE print N
;
; REMEMBER
;   AH = 01H  read one key, the ASCII code comes in AL
;   AH = 02H  print one character, put it in DL
;   AH = 09H  print a string ending in $, put its address in DX
;   AH = 4CH  end the program
;   OR pattern: test one by one, and every test jumps to the SAME
;               label. One match is enough.
;   Only small letters are tested, so capital 'A' prints N.
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
    ; 13, 10 = new line.  $ = end of the string
    prompt DB 13, 10, 'Enter a character: $'
    char   DB ?             ; the typed character is saved here
    msg DB 13, 10, 'Vowel $'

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

    ; ----- IF char is a vowel: five tests, one after another -----
    MOV AL, char            ; bring it back into AL to compare

    ; Test 1: is it 'a'?
    CMP AL, 'a'

    ; JE = Jump if Equal.
    ; WHY:       one match is enough to know it is a vowel, so there
    ;            is no need to test the other letters.
    ; JUMPS:     when AL = 'a' (CMP found no difference, ZF = 1).
    ;            It goes to VOWEL, which prints the message.
    ; NO JUMP:   when AL is not 'a'. It can still be another vowel,
    ;            so the next line tests 'e'.
    JE VOWEL

    ; Test 2: is it 'e'?
    CMP AL, 'e'

    ; JE = Jump if Equal.
    ; JUMPS:     when AL = 'e'. It goes to VOWEL.
    ; NO JUMP:   when AL is not 'e'. Go on and test 'i'.
    JE VOWEL

    ; Test 3: is it 'i'?
    CMP AL, 'i'

    ; JE = Jump if Equal.
    ; JUMPS:     when AL = 'i'. It goes to VOWEL.
    ; NO JUMP:   when AL is not 'i'. Go on and test 'o'.
    JE VOWEL

    ; Test 4: is it 'o'?
    CMP AL, 'o'

    ; JE = Jump if Equal.
    ; JUMPS:     when AL = 'o'. It goes to VOWEL.
    ; NO JUMP:   when AL is not 'o'. Go on and test 'u'.
    JE VOWEL

    ; Test 5: is it 'u'? (the last one)
    CMP AL, 'u'

    ; JE = Jump if Equal.
    ; JUMPS:     when AL = 'u'. It goes to VOWEL.
    ; NO JUMP:   when AL is not 'u'. All five tests have failed, so
    ;            it is not a vowel. The next line (JNE) runs.
    JE VOWEL

    ; JNE = Jump if Not Equal.
    ; WHY:       VOWEL is right below. Without this jump, the program
    ;            would walk into VOWEL and print Vowel for 'b' too.
    ; JUMPS:     always, when the program reaches this line. AL is not
    ;            'u' here (ZF = 0). It goes to NOT_VOWEL.
    ; NO JUMP:   never happens here, JE already took the 'u' case.
    JNE NOT_VOWEL

; ----- THEN: all five JE jumps come here -----
VOWEL:
    MOV AH, 09H
    LEA DX, msg
    INT 21H

    ; JMP = jump always, it does not check any condition.
    ; WHY:       Vowel is printed, so the work is finished. NOT_VOWEL
    ;            is right below, and this jump skips over it.
    ; WITHOUT IT: the program walks into NOT_VOWEL and prints N too,
    ;            so a vowel would show Vowel N.
    JMP END_IF

; ----- ELSE: not a vowel, print N -----
NOT_VOWEL:
    MOV DL, 'N'             ; 02H prints whatever is in DL
    MOV AH, 02H
    INT 21H
                            ; no jump needed, END_IF is the next line

; ----- END IF: both paths finish here -----
END_IF:
    MOV AH, 4CH             ; end the program
    INT 21H

MAIN ENDP
END MAIN
