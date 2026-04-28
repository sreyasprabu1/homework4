# arithmetic.asm program
# CS 64, Z.Matni
#
# 1. Prompt the user for 3 inputs: a, b, c
# 2. Calculate 64*( a - 4*b) + 9*c using only one mult instruction
# 3. Print out the result

.text
main:
    li $v0, 5
    syscall
    move $t0, $v0       # a

    li $v0, 5
    syscall
    move $t1, $v0       # b

    li $v0, 5
    syscall
    move $t2, $v0       # c

    sll $t1, $t1, 2     # 4*b
    sub $t0, $t0, $t1   # a - 4*b
    sll $t0, $t0, 6     # 64*(a - 4*b)

    li $t3, 9
    mult $t3, $t2       # 9*c
    mflo $t3

    add $t0, $t0, $t3   # 64*(a-4*b) + 9*c

    move $a0, $t0
    li $v0, 1
    syscall

exit:
    li $v0, 10
    syscall
