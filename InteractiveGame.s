# Tic Tac Toe Game

.data
    msg:       .asciiz "Tic Tac Toe Game!\n"
    xmove:     .asciiz "X"
    omove:     .asciiz "O"

    board:     .byte '-', '-', '-', '-', '-', '-', '-', '-', '-'
    separator:.asciiz "\n--+---+--\n"
    moveone:   .asciiz "\nPlayer X, select a position (1-9): "
    movetwo:   .asciiz "\nPlayer O, select a position (1-9): "

.text
.globl main

main:
    # Load the address of the board
    la $s0, board

    # Display header
    li $v0, 4
    la $a0, msg
    syscall

    # -------------------------
    # PLAYER X TURN
    # -------------------------

    # Ask Player X for a position
    li $v0, 4
    la $a0, moveone
    syscall

    # Read Player X's position
    li $v0, 5
    syscall
    move $a1, $v0

    # Load X
    lb $a0, xmove

    # Store X
    jal store_input

    # Display board
    jal display_board

    # -------------------------
    # PLAYER O TURN
    # -------------------------

    # Ask Player O for a position
    li $v0, 4
    la $a0, movetwo
    syscall

    # Read Player O's position
    li $v0, 5
    syscall
    move $a1, $v0

    # Load O
    lb $a0, omove

    # Store O
    jal store_input

    # Display board
    jal display_board

    # Exit
    li $v0, 10
    syscall


# -------------------------
# DISPLAY BOARD
# -------------------------

display_board:
    # First row
    li $v0, 11
    lb $a0, 0($s0)
    syscall

    li $a0, 32
    syscall
    li $a0, 124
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

    # Separator
    li $v0, 4
    la $a0, separator
    syscall

    # Second row
    li $v0, 11
    lb $a0, 3($s0)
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

    # Separator
    li $v0, 4
    la $a0, separator
    syscall

    # Third row
    li $v0, 11
    lb $a0, 6($s0)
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

    # New line
    li $a0, 10
    syscall

    jr $ra


# -------------------------
# STORE INPUT
# -------------------------

store_input:
    # $a0 = X or O
    # $a1 = position (1-9)

    addi $t0, $a1, -1
    add $t0, $s0, $t0

    # Save the character in the board
    sb $a0, 0($t0)

    jr $ra
