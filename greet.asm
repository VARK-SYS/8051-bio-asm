;8051-greet-asm
;To execute it 
;save this as greet.asm 
;install edsim51 and open greet.asm
;click assemble and run
;It soon generate machine code and saves it in current greet.asm dir
;The raw machine (.HEX) also attached with this :)
    
       ORG 0000H
       
       MOV DPTR,#MSG

LOOP:  CLR A
       MOVC A,@A+DPTR
       JZ STOP
       MOV P1,A
       INC DPTR
       SJMP LOOP
STOP:  SJMP STOP

       ORG 0500H
MSG:   DB 'H','E','L','L','O', 0
        
        END
