.data
	A: 10
	B: 15
	C: 6
	Z: 0
.text

main:
lw $t0, A #A
lw $t1, B #B
lw $t2, C #C
li $t3, 0 #Z

#if ((A>B) || (C<5))
sgt $t4, $0, $t1 #(A > B)
slti $t5, $t2, 5 #( C < 5) 
or $t5, $t4,$t5 # or the two above fucntions together
bnez  $t5, TEST2 #branch if or was false
li $t3 1 #update Z to 1
b SWITCH #go to the next thing


TEST2: #if ((A > B) && ((C+1) == 7))
bnez $t4, TEST3 
addi $t2,$t2, 1 # C + 1
li $t5, 7 #only used for instruction directly bellow
bne $t2, $t5, TEST3 #C==7 

li $t3, 2 #update Z to 2


TEST3: #else
li $t3, 3

SWITCH:
li $t0 1
beq $t3 $t0, CASE1
addi $t0, $t0, 1
beq $t3, $t0, CASE2
b DEFAULT


CASE1: #
li $t3, -1

b END
CASE2:
li $t3 -2

b END
DEFAULT:
li $t3, 0


END:
sw $t3, Z
break