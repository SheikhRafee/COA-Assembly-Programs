.MODEL SMALL
.STACK 100H
.DATA

    num1 DB 4 ; first number
    num2 DB 3 ; secomd number
    
    sum DB ? ; to store the Addition
    difference DB ? ; to store Subtraction
    product DB ?
    division DB ?
    
    msg1 DB 'Number 1 = 4 $'
    msg2 DB 0DH, 0AH, 'Number 2 = 3 $'  ;0DH -> Go to the start of the line, OAH -> Move down one line
    msgADD DB 0DH, 0AH,'Summation = $' ; message to display
    msgSUB DB 0DH, 0AH, 'Subtraction = $'
    msgMUL DB 0DH, 0AH, 'Multiplication = $'
    msgDIV DB 0DH, 0AH, 'Division: $'
    

.CODE
MAIN PROC

      MOV AX, @DATA
      MOV DS, AX

      ; Addition
      MOV AL, num1
      ADD AL, num2
      MOV sum, AL

      ;Subtration
      MOV AL, num1
      SUB AL, num2
      MOV difference, AL

      ;Multiplication
      MOV AL, num1 ;AL = 4
      MUL num2 ; AX = 12
      MOV product, AL ; Save 12

      ;Division
      MOV AL, num1
      DIV num2
      MOV division, AL

      ;display msg1
      MOV AH, 09H
      LEA DX, msg1
      INT 21H

      ;display msg2
      MOV AH, 09H
      LEA DX, msg2
      INT 21H

      ;Diplaying addition
      MOV AH, 09H
      LEA DX, msgADD
      INT 21H
      
      MOV AL, sum
      ADD AL, 30H
      MOV DL, AL
      MOV AH, 02H
      INT 21H

      ;displaying Subtraction
      MOV AH, 09H
      LEA DX, msgSUB
      INT 21H
      
      MOV AL, difference
      ADD AL, 30H
      MOV DL, AL
      MOV AH, 02H
      INT 21H

      ;displaying multiplication
      MOV AH, 09H
      LEA DX, msgMUL
      INT 21H

      ;Split product into two digits
      MOV AX, 0 ; clear both AH and AL
      ADD AL, product  ; load product, keeping AH = 0
      MOV BL, 10
      DIV BL     ; AL = tens digit 1, AH = ones digit 2

      MOV BH, AH  ; Save the ones digit BH = 2

      ;Print tens digit
      MOV DL, AL
      ADD DL, 30H
      MOV AH, 02H
      INT 21H

      ;Print ones digit
      MOV DL, BH
      ADD DL, 30H
      MOV AH, 02H
      INT 21H

      ;displaying division
      MOV AH, 09H
      LEA DX, msgDIV
      INT 21H
      
      MOV AL, division
      ADD AL, 30H
      MOV DL, AL
      MOV AH, 02H
      INT 21H

      ;Exit
      MOV AH, 4CH
      INT 21H

MAIN ENDP
END MAIN


      