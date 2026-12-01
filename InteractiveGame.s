# Program header

.data
    msg:   .asciiz "Tic Tac Toe Game!\n"
    xmove: .asciiz "X"
    omove: .asciiz "O"
    empty: .asciiz "-"
    board: .byte '-', '-', '-', '-', '-', '-', '-', '-', '-'

.text
.globl main

main:
    la $s0, board

    # Header
    li $v0, 4
    la $a0, msg
    syscall

    # start x turn and give it position 5 as a test
    lb $a0, xmove
    li $a1, 5
    jal store_input 

    # Exit program
    li $v0, 10
    syscall

display_board:
    #Print the board

store_input: # Stores user input to the position on the board of their choosing
    # $a0 = X or O, $a1 = position(1-9)
    li $t0, 0 # initialize $t0 to 0
    addi $t0, $a1, -1 # uses add imediate integer to subtract 1 from position to get the index
    add $t0, $s0, $t0 # adds the base address of the board array to the index in order to get the address of board[position]
    sb $a0, 0($t0) # store $a0(X or O) at memory address $t0 + 0(board[position])
    li $v0, 11 # print character
    lb $a0, 0($t0) # loads board[position]
    syscall # prints board[position]
    jr $ra # returns back to caller