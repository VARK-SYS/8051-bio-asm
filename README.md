#8051-greet-asm -->>

---x-------------x--------------x---
        ORG 0000H
		       MOV DPTR,#MSG

LOOP:
		       CLR A
		       MOVC A,@A+DPTR
		       JZ STOP
		       MOV P1,A
		       INC DPTR
		       SJMP LOOP

STOP:		  SJMP STOP

        ORG 0500H

MSG:		    DB "HI FRIENDS, THIS IS ABDULLAH", 0
		      
         END                         
---x-------------x--------------x---
