.data
    msg1: .asciiz "Enter an integer greater than zero: "  # Define a null-terminated string
    msg2: .asciiz "\nElement "
    msg3: .asciiz " of the Fibonacci sequence is: "
    input: .space 100

.text
    .globl main
main:
    # Print the string
    li $v0, 4          # Load syscall code for printing a string into $v0 (4 is for print_string)
    la $a0, msg1       # Load address of the string into $a0 (first argument for syscall)
    syscall            # Make the syscall to print the string

    # Get integer input
    li $v0, 5          # Load syscall code for reading an integer into $v0 (5 is for read_int)
    syscall            # Make the syscall to read the integer
    addi $t2, $v0, 0
    move $a0, $v0      # Move the read integer from $v0 to $a0

    # Call the Fibonacci function
    jal fib            # Jump and link to fib function

    # Print result
    addi $t1, $v0, 0
    li $v0, 4          # Load syscall code for printing a string into $v0 (4 is for print_string)
    la $a0, msg2       # Load address of the result message into $a0
    syscall            # Make the syscall to print the result message


    # print number of times
    move $a0, $t2      # Move the result from $v0 to $a0
    li $v0, 1          # Load syscall code for printing an integer into $v0 (1 is for print_int)
    syscall            # Make the syscall to print the integer

    li $v0, 4          # Load syscall code for printing a string into $v0 (4 is for print_string)
    la $a0, msg3       # Load address of the result message into $a0
    syscall            # Make the syscall to print the result message
    
    #print the int result
    move $a0, $t1      # Move the result from $v0 to $a0
    li $v0, 1          # Load syscall code for printing an integer into $v0 (1 is for print_int)
    syscall            # Make the syscall to print the integer
    # Exit the program
    li $v0, 10         # Load syscall code for exiting the program into $v0 (10 is for exit)
    syscall            # Make the syscall to exit the program

fib:
    bgt $a0, 1, fibRecursive
    move $v0, $a0
    jr $ra

fibRecursive:
    # Recursive case: fib(N) = fib(N-1) + fib(N-2)
    subi    $sp, $sp, 12     # Allocate space on stack
    sw      $ra, 8($sp)      # Save return address
    sw      $s0, 4($sp)      # Save current N
    move    $s0, $a0

    subi    $a0, $a0, 1      # N = N - 1
    jal     fib              # Call fib(N-1)
    sw      $v0, 0($sp)      # Store fib(N-1)

    subi    $a0, $s0, 2      # N = N - 2
    jal     fib              # Call fib(N-2)
    lw      $t1, 0($sp)      # Load fib(N-1)
    add     $v0, $v0, $t1    # fib(N) = fib(N-1) + fib(N-2)

    lw      $ra, 8($sp)      # Restore return address
    lw      $s0, 4($sp)      # Restore saved N
    addi    $sp, $sp, 12     # Deallocate space on stack
    jr      $ra              # Return