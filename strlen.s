section .bss
	buf resb 1064
	res resb 10

section .text
	global ft_strlen

ft_strlen:
	mov rax
end:
	mov rax, 60
	mov rdi, 0
	syscall
