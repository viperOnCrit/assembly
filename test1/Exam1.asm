.data
	prompt1: .asciiz "Enter a string: "
	prompt2: .asciiz "\nEnter a word to search for: "
	found_msg: .asciiz "\nWord found!\nOccurrences: "
	not_found_msg: .asciiz "\nWord not found.\n"
	index_msg: .asciiz "\nFound at index: "
	input_str: .space 256 # Reserve 256 bytes for the input string
	search_word: .space 50 # Reserve 50 bytes for the search word
	
	match_indices: .space 1024  # Reserve 1024 bytes for match indices
	next_index: .asciiz ", " # used to add a comma and space bettween each index
.text

.globl main

main:
# Prompts user for input string
	li $v0, 4 	# syscall for printing a string
	la $a0, prompt1 # Load address of prompt1 message
	syscall
# Read input string
	li $v0, 8 # syscall for reading a string
	la $a0, input_str # Store string in input_str
	li $a1, 256 # Max length of input
	syscall
# Prompt for search word
	li $v0, 4 # syscall for printing a string
	la $a0, prompt2 # Load address of prompt2 message
	syscall
# Read search word
	li $v0, 8 # syscall for reading search word
	la $a0, search_word # Store word in search_word
	li $a1, 50 # Max length of word
	syscall
# Initialize variables
	la $t0, input_str # Address of input string
	la $t1, search_word # Address of search word
	la $t6, match_indices #indexes of the matches
	li $t2, 0 # Occurrence counter
	li $t3, 0 # Index pointer for input string
	li $t4, 0 # Found flag (0 = not found, 1 = found)
	li $t5, 0 # word index
	
	li $a0, 0 #length of input string
	li $a1, 0 #length of input word
	li $s0, 0 #current character of input String
	li $s1, 0 #current character of search word
#find the end of input string
#00 is null so it can be used to check if it is the end
stringLengthFinder:

	addi $a0, $a0, 1
	beq $a0, 256, EndOfStringLengthFinder
	addi $t0, $t0, 1
	lb $s0, 0($t0) 
	beq $s0, 0, EndOfStringLengthFinder
	bne $s0, 10, stringLengthFinder
	
#this should loop until the end if found
EndOfStringLengthFinder:
	la $t0, input_str


#find end of input word
wordLengthFinder:
	addi $a1, $a1, 1
	beq $a1, 256, EndOfWordLengthFinder
	addi $t1, $t1, 1
	lb $s1, 0($t1)
	beq $s1, 0, EndOfWordLengthFinder
	bne $s1, 10, wordLengthFinder
	
EndOfWordLengthFinder:
	la $t1, search_word 
# Begin search
Search:
	lb $s0, 0($t0)
	lb $s1, 0($t1)
	#check if the current letter and current word match
	bne $s0, $s1, noMatch
		addi $t5, $t5, 1
		bne $t5, $a1, NotFullMatch
		#match found
		addi $t2, $t2 1 #update match found bool
		li $t4, 1
		sub $t3, $t3, $a1 #store the start of the found word
		addi $t3, $t3, 1 #moves the index by one to properly store
		sw $t3, 0($t6) #Store the current index in match_indices
		subi $t3, $t3, 1 #restore index
		add $t3, $t3, $a1 #restore the index to where it was
		addi $t6, $t6, 4 # Increment the match_indices pointer
		
		b searchItr
		
		NotFullMatch: #found the start of a match so keep going
			addi $t1, $t1,1
			b searchItr
			
	noMatch: #else stament part
	la $t1, search_word
	li $t5, 0
	
	searchItr:
	addi $t0, $t0, 1
	addi $t3, $t3, 1
	bne $t3, $a0, Search #repeat loop if not at end of string yet
	
#freed mem
#a
#display if match was found
	bne  $t2, 0, WasMatch
	#no matches where found 
	li $v0, 4 # syscall for printing a string
	la $a0, not_found_msg # Load address of not_found_msg
	syscall # Print not_found_msg
	b END



WasMatch:
	#print match found
	li $v0, 4 # syscall for printing a string
	la $a0, found_msg # Load address of found_msg
	syscall
	
	# Print the number of matches
	li $v0, 1 # syscall for printing an integer
	move $a0, $t2 # Move the occurrence counter to $a0
	syscall
	
	#print occurances
	li $v0, 4 # syscall for printing a string
	la $a0, index_msg # Load address of index_msg
	syscall
	
	# Print each occurrence index
	la $t6, match_indices # Reset match_indices pointer
	li $t7, 0 # Initialize loop counter

PrintLoop:
	
	lw $a0, 0($t6) # Load the current index from match_indices
	li $v0, 1 # syscall for printing an integer
	syscall # Print the index
	addi $t6, $t6, 4 # Move to the next index in match_indices
	addi $t7, $t7, 1 # Increment loop counter
	bge $t7, $t2, END # If all occurrences are printed, exit loop
	li $v0, 4 # syscall for printing a string
	la $a0, next_index # Print newline for better readability
	syscall
	
	b PrintLoop # Repeat loop
	

END:
# End the program
	li $v0, 10 # Exit syscall
	syscall
