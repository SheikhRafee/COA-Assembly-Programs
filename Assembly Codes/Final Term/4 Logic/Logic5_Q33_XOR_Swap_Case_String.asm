; =====================================================================
; LOGIC 5 (Q33): SWAP THE CASE OF A STRING (UP TO 5 CHARACTERS)
; Reads up to 5 characters. Pressing Enter stops earlier.
; Letters change case, everything else stays the same.
; Sample:  HeLLo   ->   Converted: hEllO
;
; IDEA:  REPEAT 5 times
;            read a character
;            IF it is Enter THEN stop
;            IF it is a letter THEN flip bit 5
;            save it in the string
;
; REMEMBER
;   This is Logic 4 inside a loop.
;   LOOP takes 1 away from CX and jumps back while CX is not 0
;   SI holds the address of the next free place in the string
;   [SI] = the memory place that SI points to
; =====================================================================

.MODEL SMALL
.STACK 100H
.DATA
    ; 13, 10 = new line.  $ = end of the string
    prompt DB 13, 10, 'Enter string (5 chars): $'
    msg    DB 13, 10, 'Converted: $'
    word5  DB 6 DUP('$')    ; 5 characters and one $ to end the string

.CODE
MAIN PROC
    MOV AX, @DATA           ; let the program find its variables
    MOV DS, AX              ; DS can't be loaded directly, so use AX

    ; ----- Print the prompt -----
    MOV AH, 09H
    LEA DX, prompt
    INT 21H

    LEA SI, word5           ; SI points to the first place
    MOV CX, 5               ; read at most 5 characters

; ----- Read one character each time -----
READ_NEXT:
    MOV AH, 01H
    INT 21H                 ; AL = ASCII code of the key

    CMP AL, 13              ; 13 = the Enter key
    JE SHOW                 ; Enter pressed, so stop reading

    ; ----- Range 1: is it 'A' to 'Z'? -----
    CMP AL, 'A'
    JL SAVE                 ; not a letter, save it unchanged
    CMP AL, 'Z'
    JLE SWAP                ; capital letter, go and swap

    ; ----- Range 2: is it 'a' to 'z'? -----
    CMP AL, 'a'
    JL SAVE                 ; not a letter, save it unchanged
    CMP AL, 'z'
    JG SAVE                 ; not a letter, save it unchanged

SWAP:
    XOR AL, 20h             ; flip bit 5: small <-> capital

SAVE:
    MOV [SI], AL            ; put the character in the string
    INC SI                  ; move to the next place
    LOOP READ_NEXT          ; CX = CX - 1, go back while CX is not 0

; ----- Print the converted string -----
SHOW:
    MOV AH, 09H
    LEA DX, msg
    INT 21H
    MOV AH, 09H
    LEA DX, word5           ; prints until it finds a $
    INT 21H

    MOV AH, 4CH             ; end the program
    INT 21H
MAIN ENDP
END MAIN
