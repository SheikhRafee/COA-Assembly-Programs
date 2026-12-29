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
    JE NEGATIVE_NUM         ; yes: go and read the digit after it
 
    ; ----- No minus sign, so it is a digit -----
    SUB BL, '0'             ; character to number: '7' (37h) - 30h = 7
    MOV num, BL             ; save the number
 
    CMP BL, 0               ; is it zero? (check BEFORE printing Positive)
    JE ZERO_NUM
    
    MOV AH, 09H             ; not '-' and not 0, so it is positive
    LEA DX, msgPOS
    INT 21H
    JMP CHECK_NUM           ; skip the Negative and Zero blocks
 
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
    JMP EXIT                ; negative: nothing more to do
 
; ----- ZERO -----
ZERO_NUM:
    MOV AH, 09H
    LEA DX, msgZ
    INT 21H
    JMP EXIT                ; zero: nothing more to do
 
; ----- POSITIVE: compare with 5 -----
CHECK_NUM:
    MOV AL, num
    CMP AL, CL              ; compare the number with 5
    JG GREATER              ; number > 5  (JG and JL are signed jumps)
    JL LESS_THAN            ; number < 5
    JE EQUAL                ; number = 5
 
; Each block ends with JMP. Without it, the next message prints too.
GREATER:
    MOV AH, 09H
    LEA DX, msg1
    INT 21H
    JMP ODD_EVEN
 
LESS_THAN:
    MOV AH, 09H
    LEA DX, msg2
    INT 21H
    JMP ODD_EVEN
 
EQUAL:
    MOV AH, 09H
    LEA DX, msg3
    INT 21H
    JMP ODD_EVEN
 
; ----- ODD OR EVEN: divide by 2 and look at the leftover -----
ODD_EVEN:
    MOV AL, num             ; use a copy, because SHR changes AL
    SHR AL, 1               ; AL / 2, the leftover goes into CF
    JC IS_ODD               ; CF = 1: leftover 1, so it is odd
 
    MOV AH, 09H             ; CF = 0: no leftover, so it is even
    LEA DX, msgE
    INT 21H
    JMP STARS               ; skip the Odd message
 
IS_ODD:
    MOV AH, 09H
    LEA DX, msgO
    INT 21H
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
 
    LOOP PRINT_LOOP         ; CX = CX - 1, repeat if CX is not 0
       
EXIT:
    MOV AH, 4CH             ; end the program
    INT 21H
 
MAIN ENDP
END MAIN
 