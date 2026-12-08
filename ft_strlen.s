section .text
	global ft_strlen

ft_strlen:
	mov rax, 0 ; set return value to 0
_loop:
	cmp rdi, 0 ; check for string null
	je _ret
	inc rax
	inc rdi
	jmp _loop
_ret:	
	ret
