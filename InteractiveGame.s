# Program header

.data
    msg:   .asciiz "Tic Tac Toe Game!\n"
    xmove: .asciiz "X"
    omove: .asciiz "O"

    board: .byte '-', '-', '-', '-', '-', '-', '-', '-', '-'
    separator: .asciiz "--+---+--\n"

.text
.globl main

main:
    la $s0, board

    # Header
    li $v0, 4
    la $a0, msg
    syscall

    # Start X turn and give it position 5 as a test
    lb $a0, xmove
    li $a1, 5
    jal store_input

    # Display the board
    jal display_board

    # Exit program
    li $v0, 10
    syscall


display_board:
    # First row
    lb $a0, 0($s0)
    li $v0, 11
    syscall

    li $a0, 32       # Space
    syscall
    li $a0, 124      # |
    syscall
    li $a0, 32
    syscall

    lb $a0, 1($s0)
    syscall

    li $a0, 32
    syscall
    li $a0, 124
    syscall
    li $a0, 32
    syscall

    lb $a0, 2($s0)
    syscall

    li $a0, 10       # Newline
    syscall

    # Separator
    li $v0, 4
    la $a0, separator
    syscall

    # Second row
    lb $a0, 3($s0)
    li $v0, 11
    syscall

    li $a0, 32
    syscall
    li $a0, 124
    syscall
    li $a0, 32
    syscall

    lb $a0, 4($s0)
    syscall

    li $a0, 32
    syscall
    li $a0, 124
    syscall
    li $a0, 32
    syscall

    lb $a0, 5($s0)
    syscall

    li $a0, 10
    syscall

    # Separator
    li $v0, 4
    la $a0, separator
    syscall

    # Third row
    lb $a0, 6($s0)
    li $v0, 11
    syscall

    li $a0, 32
    syscall
    li $a0, 124
    syscall
    li $a0, 32
    syscall

    lb $a0, 7($s0)
    syscall

    li $a0, 32
    syscall
    li $a0, 124
    syscall
    li $a0, 32
    syscall

    lb $a0, 8($s0)
    syscall

    li $a0, 10
    syscall

    jr $ra


store_input:
    # $a0 = X or O, $a1 = position (1-9)

    addi $t0, $a1, -1
    add $t0, $s0, $t0

    # Store X or O in the selected position
    sb $a0, 0($t0)

    jr $ra
    jr $ra # returns back to caller
