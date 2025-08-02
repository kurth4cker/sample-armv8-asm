.section .text

.global _start
_start:
	mov x0, #1 // stdout
	ldr x1, =msg
	mov x2, #12 // length of message
	bl sys_write

	mov x0, #0
	b sys_exit

sys_write:
	mov x8, 64
	svc #0
	ret

sys_exit:
	mov x8, 93
	svc #0

.section .rodata
msg:
	.ascii "hello world\n"
