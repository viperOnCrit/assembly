.data
	msg1: .asciiz "please input a string less than 100 char: "  # Define a null-terminated string
	msg2: .asciiz "\nWord count: "
	input: .space 100
	

.text
	.globl main
main:
	# Print the string
	li $v0, 4 # Load syscall code for printing a string into $v0 (4 is for print_string)
	la $a0, msg1 # Load address of the string into $a0 (first argument for syscall)
	syscall # Make the syscall to print the string
	la $a0, input
	#get input
	li $a1, 100 #store buffer
	li $v0, 8 #load system read call (this is stored to A0
	syscall 
		#move a0 to somewhere else
	
checkLetter: #t0 is char, t1 is wordCount, t2 is LastIsChar
	lb $t0, 0($a0) # Load the next byte (character) from the string into $t0
	addi $a0, $a0, 1 # Increment the address in $a0 to point to the next character
	beqz $t0, printNum # If the character is null (end of string), jump to printNum
	#get the next letter in the list
	#check if alpha (jump over increment if not) 
	#ASCII: A starts at 41, Z is 90, a is 97, z is 122 
	blt $t0, 41, notAlpha # If less than 'A', it's not an alpha character
	bgt $t0, 90, checkLowerCase # If greater than 'Z', check if it's a lowercase letter
	blt $t0, 65, notAlpha # If less than 'A', it's not an alpha character
	b isAlpha # It's an uppercase letter

checkLowerCase:
	blt $t0, 97, notAlpha # If less than 'a', it's not an alpha character
	bgt $t0, 122, notAlpha # If greater than 'z', it's not an alpha character
	b isAlpha # It's a lowercase letter
	isAlpha:
		li $t2, 1
		b checkLetter
		
	notAlpha:#if not alpha
		beq $t2, 0, checkLetter 	#check if last char was a letter (jump to end of loop if not)
		addi $t1, $t1, 1 		#add 1 to word count
		li $t2, 0 			#change LastIsChar to false

	#check if at end of text, if so jump to printNum
b  checkLetter

printNum:
	li $v0, 4 #load print string syscall
	li $a0, 0
	la $a0, msg2
	syscall
	
	addi $a0, $t1, 0
	li $v0, 1 #load print INT syscall
	syscall 


	# Exit the program
	li $v0, 10 # Load syscall code for exit into $v0 (10 is for exit)
	syscall # Make the syscall to exit the program
