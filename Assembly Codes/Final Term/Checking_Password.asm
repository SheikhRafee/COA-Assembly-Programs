.MODEL SMALL
.STACK 100H 
.DATA
    prompt DB 'Enter your Password: $'
    passMSG DB 13, 10, 'Password Matched $'
    failMSG DB 13, 10, 'Password Not Matched $'
    password DB 'mypassword$'
    userPASS DB 20 DUP('$')

.CODE
MAIN PROC
    MOV AX, @DATA 
    MOV DS, AX

    MOV AH, 09H 
    LEA DX, prompt
    INT 21H 

    ;entering the string password
    LEA DX, userPASS
    MOV AH, 0AH ; for reading the full string
    INT 21H

    ;Box 0: "How many characters are allowed?"
    ;Box 1: "How many did the user type?"
    ;Box 2: your text starts here
    ;hence +2
    LEA SI, userPASS+2 ; as taking input in userPASS, storing to SI with
    LEA DI, password

COMPARE_LOOP:
    MOV AL, [SI] ; moving user's letters 
    MOV BL, [DI] ; moving corrected letters
    CMP BL, '$' ;checking every letter 
    JE END_CHECK ; correctly checking finished
    CMP AL, BL ; compare both password
    JNE NOT_MATCH 
    INC SI ; increment to the next letter
    INC DI ;  ''
    JMP COMPARE_LOOP

END_CHECK:
    MOV AH, 09H
    LEA DX, passMSG
    INT 21H 
    JMP EXIT

NOT_MATCH:
    MOV AH, 09H 
    LEA DX, failMSG
    INT 21H 

EXIT:
    MOV AH, 4CH 
    INT 21H
    
MAIN ENDP
END MAIN
    



    