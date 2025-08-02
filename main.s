.section .text
.equ SYS_WRITE, 64
.equ SYS_EXIT, 93
.global _start

_start:
	mov x0, #1
	mov x1, #4
	add x2, x0, x1
	cmp x2, #10
	beq equals_ten
	b not_equals_ten

not_equals_ten:
	mov x0, #1
	ldr x1, =not_equal_message
	mov x2, #29
	bl sys_write
	b done

equals_ten:
	mov x0, #1
	ldr x1, =equal_message
	mov x2, #25
	bl sys_write
	b done

sys_write:
	mov x8, SYS_WRITE
	svc #0
	ret

sys_exit:
	mov x8, SYS_EXIT
	svc #0
	// ret // sys_exit shall never return

done:
	mov x0, #0
	b sys_exit

fail:
	mov x0, #1
	b sys_exit

.section .rodata
equal_message:
	.ascii "the value is equal to 10\n"

not_equal_message:
	.ascii "the value is not equal to 10\n"
