# maximum.asm program
# CS 64, Z.Matni

.data
    prompt: .asciiz "Enter number:\n"
    maxstr: .asciiz "Maximum: "
    newline:.asciiz "\n"

.text
main:
    la $a0, prompt
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    move $t0, $v0       # num1

    la $a0, prompt
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    move $t1, $v0       # num2

    la $a0, prompt
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    move $t2, $v0       # num3

    # Absolute value of t0
    srl $t3, $t0, 31
    beq $t3, $zero, abs1done
    sub $t0, $zero, $t0
abs1done:
    # Absolute value of t1
    srl $t3, $t1, 31
    beq $t3, $zero, abs2done
    sub $t1, $zero, $t1
abs2done:
    # Absolute value of t2
    srl $t3, $t2, 31
    beq $t3, $zero, abs3done
    sub $t2, $zero, $t2
abs3done:

    # Find max: start with t0
    move $t4, $t0
    slt $t3, $t4, $t1
    beq $t3, $zero, skip1
    move $t4, $t1
skip1:
    slt $t3, $t4, $t2
    beq $t3, $zero, skip2
    move $t4, $t2
skip2:

    la $a0, maxstr
    li $v0, 4
    syscall
    move $a0, $t4
    li $v0, 1
    syscall
    la $a0, newline
    li $v0, 4
    syscall

exit:
    li $v0, 10
    syscall
