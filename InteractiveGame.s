# Program header

.data
    msg:   .asciiz "Tic Tac Toe Game!"
    xmove: .asciiz "X"
    omove: .asciiz "O"
    empty: .asciiz "-"
    board: .byte '-', '-', '-', '-', '-', '-', '-', '-', '-'

.text
.globl main

main:
    # Header
    li $v0, 4
    la $a0, msg
    syscall

    # Exit program
    li $v0, 10
    syscall
