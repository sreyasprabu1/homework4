# fibonacci.asm program
# CMPSC 64, (c) 2025, Z.Matni

.data
    prompt:     .asciiz "Enter a number:\n"
    first:      .asciiz "The first "
    numbers:    .asciiz " numbers in the Fibonacci series are:\n"
    spacech:    .asciiz " "
    newline:    .asciiz "\n"

.text
main:
    la $a0, prompt
    li $v0, 4
    syscall

    li $v0, 5
    syscall
    move $t0, $v0       # n

    li $t1, 1           # f1
    li $t2, 1           # f2
    li $t3, 2           # i

    # if (n > 1) else go to exit
    slt $t4, $t1, $t0   # t4 = (1 < n) = (n > 1)
    beq $t4, $zero, exit

    la $a0, first
    li $v0, 4
    syscall

    move $a0, $t0
    li $v0, 1
    syscall

    la $a0, numbers
    li $v0, 4
    syscall

    move $a0, $t1
    li $v0, 1
    syscall

    la $a0, spacech
    li $v0, 4
    syscall

    move $a0, $t2
    li $v0, 1
    syscall

while_loop:
    slt $t4, $t3, $t0   # t4 = (i < n)
    beq $t4, $zero, exit

    add $t5, $t1, $t2   # nextfib = f1 + f2
    move $t1, $t2       # f1 = f2
    move $t2, $t5       # f2 = nextfib

    la $a0, spacech
    li $v0, 4
    syscall

    move $a0, $t5
    li $v0, 1
    syscall

    addi $t3, $t3, 1    # i++
    j while_loop

exit:
    la $a0, newline
    li $v0, 4
    syscall

    li $v0, 10
    syscall
