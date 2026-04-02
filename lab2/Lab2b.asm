li $t0, 15 	#A
li $t1, 10	#B
li $t2, 7	#C
li $t3, 2	#D
li $t4, 18	#E
li $t5, -3	#F
li, $t6, 0	#Z


add $t6, $t0, $t1 #add A + B to Z

sub $t7, $t2, $t3 #C - D
add $t6, $t6, $t7 #add (C-D) to Z

add $t7, $t4, $t5 # E+F
add $t6, $t6, $t7 #add (E+F) to Z


sub $t7, $t0, $t2 # A - C
sub $t6, $t6, $t7 #sub (A-C) from Z 
sw $t6, 0x10010000

