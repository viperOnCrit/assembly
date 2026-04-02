.data
	msg: .asciiz "please input a string less than 40 char: " # Define a null-terminated string

.text
	.globl main
main:
	# Print the string
	li $v0, 4 # Load syscall code for printing a string into $v0 (4 is for print_string)
	la $a0, msg # Load address of the string into $a0 (first argument for syscall)
	syscall # Make the syscall to print the string
	
	#get input
	li $a1, 40 #store buffer
	li $v0, 8 #load system read call
	syscall 


	li $v0, 4 #load print syscall
	syscall 


	# Exit the program
	li $v0, 10 # Load syscall code for exit into $v0 (10 is for exit)
	syscall # Make the syscall to exit the program