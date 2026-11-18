.MODEL SMALL
.STACK 100H

.DATA

    num1 DB 5 ; first number
    num2 DB 3 ; secomd number
    Result DB ? ; to store the result
    msg1 DB 'Number 1 = 5 $'
    msg2 DB 0DH, 0AH, 'Number 2 = 3 $'  ;0DH -> Go to the start of the line, OAH -> Move down one line
    msg3 DB 0DH, 0AH,'Result = $' ; message to display

.CODE

MAIN PROC
    
    MOV AX, @DATA  ; intialize data segment
    MOV DS, AX
    
    ;Calculations -> Adding
    MOV AL, num1 ; Load num1 into AL -> AL = 5
    ADD AL, num2 ; Add num2 and store into AL -> AL = 5 + 3 = 8
    MOV Result, AL ; Store result -> Result = 8
    
    
    ;Displaying Message "Number 1.....to Result = "
    MOV AH, 09H ; 09H DOS function number for "Display String" using INT 21H
    LEA DX, msg1
    INT 21H      ; Execute the instruction of LEA

    
    MOV AH, 09H
    LEA DX, msg2
    INT 21H      ; Starts a new line, then prints msg2
    
    MOV AH, 09H
    LEA DX, msg3
    INT 21H      ; Start a new line, than print 'Result = '
    
    ;Display result(calulation) -> Convert numbers into ASCII
    
    MOV AL, Result ; Load the saved answer: AL = 08h
    ADD AL, 30h ;Convert to ASCII -> 08h + 30h = 38h, the ASCII code for '8'
    MOV DL, AL  ; Put the character code into DL
    MOV AH, 02H ; Select the DOS print-one-character function
    INT 21H     ; Print the character in DL
    
    ;Exit Program
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
                         