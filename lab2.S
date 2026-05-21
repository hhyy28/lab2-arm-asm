.global lab2
.syntax unified
.thumb

#define A #6
#define B #3
#define C #5

.type lab2, %function
lab2:
    push {lr}
    mov r0, A
    mov r1, B
    mov r2, C
    bl calc
    pop {pc}
    .size lab2, .-lab2

.type calc, %function
calc:
    push {r4, lr}
    mul r3, r0, r1
    cmp r3, #10
    blt branch_less
    orr r4, r0, r1
    mul r0, r4, r2
    b calc_done
branch_less:
    mul r0, r3, r2
calc_done:
    pop {r4, pc}
    .size calc, .-calc

