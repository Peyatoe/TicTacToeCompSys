# ==========================================
# TIC TAC TOE GAME
# Two Human Players - QtSpim
# ==========================================

.data
    # Messages displayed to the players
    msg:       .asciiz "Tic Tac Toe Game!\n"
    xmove:     .asciiz "X"
    omove:     .asciiz "O"

    # Board contains 9 bytes, initially all empty ('-')
    board:     .byte '-', '-', '-', '-', '-', '-', '-', '-', '-'

    # Messages for the game
    separator: .asciiz "\n--+---+--\n"
    moveone:   .asciiz "\nPlayer X, select a position (1-9): "
    movetwo:   .asciiz "\nPlayer O, select a position (1-9): "

    invalid:   .asciiz "\nInvalid position or space occupied! Try again.\n"
    xwin:      .asciiz "\nPlayer X wins!\n"
    owin:      .asciiz "\nPlayer O wins!\n"
    draw:      .asciiz "\nIt's a draw!\n"

.text
.globl main

main:
    # Load the starting address of the board into $s0
    la $s0, board

    # $s1 keeps track of the current player
    # 0 = Player X, 1 = Player O
    li $s1, 0

    # $s2 counts how many moves have been made
    li $s2, 0

    # Display the game title
    li $v0, 4              # Syscall 4 = print string
    la $a0, msg            # Load title address
    syscall

# ==========================================
# MAIN GAME LOOP
# ==========================================

game_loop:

    # Check which player's turn it is
    beq $s1, $zero, player_x_prompt
    # If $s1 is 0, go to Player X
    # Otherwise, continue to Player O

    # PLAYER O PROMPT
    li $v0, 4
    la $a0, movetwo
    syscall
    j read_move            # Jump to read the player's input

player_x_prompt:

    # PLAYER X PROMPT
    li $v0, 4
    la $a0, moveone
    syscall

# ==========================================
# READ AND VALIDATE MOVE
# ==========================================

read_move:

    # Read an integer from the keyboard
    li $v0, 5              # Syscall 5 = read integer
    syscall
    move $a1, $v0          # Copy entered number into $a1

    # Check if position is at least 1
    slti $t0, $a1, 1       # $t0 = 1 if position < 1
    bne $t0, $zero, invalid_move

    # Check if position is at most 9
    slti $t0, $a1, 10      # $t0 = 1 if position < 10
    beq $t0, $zero, invalid_move

    # Convert board position (1-9) to array index (0-8)
    addi $t1, $a1, -1      # Subtract 1 from position
    add $t1, $s0, $t1      # Calculate board address

    # Check whether the selected space is empty
    lb $t2, 0($t1)         # Load selected board character
    li $t3, 45             # ASCII value 45 represents '-'
    bne $t2, $t3, invalid_move
    # If the space is not '-', it is already occupied

    # Decide which character to store
    beq $s1, $zero, store_x

    # Store O if it is Player O's turn
    lb $a0, omove
    j save_move

store_x:

    # Store X if it is Player X's turn
    lb $a0, xmove

save_move:

    # Call function to save the player's move
    jal store_input

    # Increase the number of moves by 1
    addi $s2, $s2, 1

    # Display the updated board
    jal display_board

    # Load the current player's character for winner checking
    beq $s1, $zero, check_x
    lb $s3, omove           # Load O into $s3
    j check_game

check_x:
    lb $s3, xmove           # Load X into $s3

check_game:

    # Call function to check for a winner
    jal check_winner

    # If $v0 = 1, a player has won
    bne $v0, $zero, game_won

    # Check if all 9 positions have been filled
    li $t0, 9
    beq $s2, $t0, game_draw

    # Switch players
    xori $s1, $s1, 1
    # Changes 0 to 1 or 1 to 0

    # Start the next player's turn
    j game_loop

# ==========================================
# INVALID MOVE
# ==========================================

invalid_move:

    # Display an error message
    li $v0, 4
    la $a0, invalid
    syscall

    # Ask the same player to try again
    j game_loop

# ==========================================
# GAME WON
# ==========================================

game_won:

    # Check which player won
    beq $s1, $zero, print_xwin

    # Display Player O wins
    li $v0, 4
    la $a0, owin
    syscall
    j exit_game

print_xwin:

    # Display Player X wins
    li $v0, 4
    la $a0, xwin
    syscall
    j exit_game

# ==========================================
# GAME DRAW
# ==========================================

game_draw:

    # Display draw message
    li $v0, 4
    la $a0, draw
    syscall

    j exit_game

# ==========================================
# EXIT GAME
# ==========================================

exit_game:

    # Syscall 10 = terminate program
    li $v0, 10
    syscall

# ==========================================
# DISPLAY BOARD FUNCTION
# ==========================================

display_board:

    # FIRST ROW (positions 1, 2, 3)

    li $v0, 11             # Syscall 11 = print character
    lb $a0, 0($s0)         # Load position 1
    syscall

    li $a0, 32             # ASCII 32 = space
    syscall
    li $a0, 124            # ASCII 124 = |
    syscall
    li $a0, 32
    syscall

    lb $a0, 1($s0)         # Load position 2
    syscall

    li $a0, 32
    syscall
    li $a0, 124
    syscall
    li $a0, 32
    syscall

    lb $a0, 2($s0)         # Load position 3
    syscall

    # Print horizontal separator
    li $v0, 4
    la $a0, separator
    syscall

    # SECOND ROW (positions 4, 5, 6)

    li $v0, 11
    lb $a0, 3($s0)         # Load position 4
    syscall

    li $a0, 32
    syscall
    li $a0, 124
    syscall
    li $a0, 32
    syscall

    lb $a0, 4($s0)         # Load position 5
    syscall

    li $a0, 32
    syscall
    li $a0, 124
    syscall
    li $a0, 32
    syscall

    lb $a0, 5($s0)         # Load position 6
    syscall

    # Print horizontal separator
    li $v0, 4
    la $a0, separator
    syscall

    # THIRD ROW (positions 7, 8, 9)

    li $v0, 11
    lb $a0, 6($s0)         # Load position 7
    syscall

    li $a0, 32
    syscall
    li $a0, 124
    syscall
    li $a0, 32
    syscall

    lb $a0, 7($s0)         # Load position 8
    syscall

    li $a0, 32
    syscall
    li $a0, 124
    syscall
    li $a0, 32
    syscall

    lb $a0, 8($s0)         # Load position 9
    syscall

    # Print newline
    li $a0, 10
    syscall

    jr $ra                 # Return to the instruction after jal

# ==========================================
# STORE INPUT FUNCTION
# ==========================================

store_input:

    # $a0 contains X or O
    # $a1 contains the selected position (1-9)

    addi $t0, $a1, -1      # Convert position to index
    add $t0, $s0, $t0      # Calculate memory address

    # Save the player's character in the board
    sb $a0, 0($t0)         # Store one byte

    jr $ra                 # Return to main game loop

# ==========================================
# CHECK WINNER FUNCTION
# ==========================================

check_winner:

    # $s3 contains the current player's character
    # Check whether three matching characters are in a line

    # CHECK FIRST ROW: positions 1, 2, 3
    lb $t0, 0($s0)
    bne $t0, $s3, check_345
    lb $t1, 1($s0)
    bne $t1, $s3, check_345
    lb $t2, 2($s0)
    beq $t2, $s3, winner_found

check_345:

    # CHECK SECOND ROW: positions 4, 5, 6
    lb $t0, 3($s0)
    bne $t0, $s3, check_678
    lb $t1, 4($s0)
    bne $t1, $s3, check_678
    lb $t2, 5($s0)
    beq $t2, $s3, winner_found

check_678:

    # CHECK THIRD ROW: positions 7, 8, 9
    lb $t0, 6($s0)
    bne $t0, $s3, check_036
    lb $t1, 7($s0)
    bne $t1, $s3, check_036
    lb $t2, 8($s0)
    beq $t2, $s3, winner_found

check_036:

    # CHECK FIRST COLUMN: positions 1, 4, 7
    lb $t0, 0($s0)
    bne $t0, $s3, check_147
    lb $t1, 3($s0)
    bne $t1, $s3, check_147
    lb $t2, 6($s0)
    beq $t2, $s3, winner_found

check_147:

    # CHECK SECOND COLUMN: positions 2, 5, 8
    lb $t0, 1($s0)
    bne $t0, $s3, check_258
    lb $t1, 4($s0)
    bne $t1, $s3, check_258
    lb $t2, 7($s0)
    beq $t2, $s3, winner_found

check_258:

    # CHECK THIRD COLUMN: positions 3, 6, 9
    lb $t0, 2($s0)
    bne $t0, $s3, check_048
    lb $t1, 5($s0)
    bne $t1, $s3, check_048
    lb $t2, 8($s0)
    beq $t2, $s3, winner_found

check_048:

    # CHECK FIRST DIAGONAL: positions 1, 5, 9
    lb $t0, 0($s0)
    bne $t0, $s3, check_246
    lb $t1, 4($s0)
    bne $t1, $s3, check_246
    lb $t2, 8($s0)
    beq $t2, $s3, winner_found

check_246:

    # CHECK SECOND DIAGONAL: positions 3, 5, 7
    lb $t0, 2($s0)
    bne $t0, $s3, no_winner
    lb $t1, 4($s0)
    bne $t1, $s3, no_winner
    lb $t2, 6($s0)
    beq $t2, $s3, winner_found

no_winner:

    # Return 0 if no winning combination was found
    li $v0, 0
    jr $ra

winner_found:

    # Return 1 if a winning combination was found
    li $v0, 1
    jr $ra

