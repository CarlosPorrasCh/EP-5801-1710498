	.file	"calculator.c"
	.text
	.section	.rodata
	.align 8
.LC0:
	.string	"Ingrese la operacion:\na. Suma\nb. Resta\nc. Multiplicacion\nd. Division"
.LC1:
	.string	" %c"
.LC2:
	.string	"\nOperacion incorrecta."
.LC3:
	.string	"\nIngrese el primer valor: "
.LC4:
	.string	"%f"
.LC5:
	.string	"Ingrese el segundo valor: "
	.align 8
.LC7:
	.string	"Error. El divisor no puede ser cero."
.LC8:
	.string	"\nEl resultado final es: %.2f\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
.L4:
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	leaq	-17(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	__isoc99_scanf@PLT
	movzbl	-17(%rbp), %eax
	cmpb	$97, %al
	je	.L2
	movzbl	-17(%rbp), %eax
	cmpb	$98, %al
	je	.L2
	movzbl	-17(%rbp), %eax
	cmpb	$99, %al
	je	.L2
	movzbl	-17(%rbp), %eax
	cmpb	$100, %al
	je	.L2
	leaq	.LC2(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
.L2:
	movzbl	-17(%rbp), %eax
	cmpb	$97, %al
	je	.L3
	movzbl	-17(%rbp), %eax
	cmpb	$98, %al
	je	.L3
	movzbl	-17(%rbp), %eax
	cmpb	$99, %al
	je	.L3
	movzbl	-17(%rbp), %eax
	cmpb	$100, %al
	jne	.L4
.L3:
	leaq	.LC3(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-16(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC4(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	__isoc99_scanf@PLT
.L8:
	leaq	.LC5(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-12(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC4(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	__isoc99_scanf@PLT
	movzbl	-17(%rbp), %eax
	cmpb	$100, %al
	jne	.L5
	movss	-12(%rbp), %xmm0
	pxor	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	jp	.L5
	pxor	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	jne	.L5
	leaq	.LC7(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
.L5:
	movzbl	-17(%rbp), %eax
	cmpb	$100, %al
	jne	.L7
	movss	-12(%rbp), %xmm0
	pxor	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	jp	.L7
	pxor	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	je	.L8
.L7:
	movzbl	-17(%rbp), %eax
	movsbl	%al, %edx
	movss	-12(%rbp), %xmm0
	movl	-16(%rbp), %eax
	movl	%edx, %edi
	movaps	%xmm0, %xmm1
	movd	%eax, %xmm0
	call	calculator
	pxor	%xmm2, %xmm2
	cvtss2sd	%xmm0, %xmm2
	movq	%xmm2, %rax
	movq	%rax, %xmm0
	leaq	.LC8(%rip), %rax
	movq	%rax, %rdi
	movl	$1, %eax
	call	printf@PLT
	movl	$0, %eax
	movq	-8(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L11
	call	__stack_chk_fail@PLT
.L11:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.globl	calculator
	.type	calculator, @function
calculator:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movss	%xmm0, -4(%rbp)
	movss	%xmm1, -8(%rbp)
	movl	%edi, %eax
	movb	%al, -12(%rbp)
	movsbl	-12(%rbp), %eax
	cmpl	$100, %eax
	je	.L14
	cmpl	$100, %eax
	jg	.L15
	cmpl	$99, %eax
	je	.L16
	cmpl	$99, %eax
	jg	.L15
	cmpl	$97, %eax
	je	.L17
	cmpl	$98, %eax
	je	.L18
	jmp	.L15
.L17:
	movss	-4(%rbp), %xmm0
	addss	-8(%rbp), %xmm0
	jmp	.L19
.L18:
	movss	-4(%rbp), %xmm0
	subss	-8(%rbp), %xmm0
	jmp	.L19
.L16:
	movss	-4(%rbp), %xmm0
	mulss	-8(%rbp), %xmm0
	jmp	.L19
.L14:
	movss	-4(%rbp), %xmm0
	divss	-8(%rbp), %xmm0
	jmp	.L19
.L15:
	pxor	%xmm0, %xmm0
.L19:
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	calculator, .-calculator
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
