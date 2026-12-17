	.file	"prog.c"
	.text
	.globl	init
	.type	init, @function
init:
	endbr64
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movl	%edx, -36(%rbp)
	movl	$0, -4(%rbp)
	jmp	.L2
.L3:
	movl	-4(%rbp), %eax
	movslq	%eax, %rdx
	imulq	$1374389535, %rdx, %rdx
	shrq	$32, %rdx
	sarl	$5, %edx
	movl	%eax, %ecx
	sarl	$31, %ecx
	subl	%ecx, %edx
	imull	$100, %edx, %ecx
	subl	%ecx, %eax
	movl	%eax, %edx
	pxor	%xmm1, %xmm1
	cvtsi2ssl	%edx, %xmm1
	movl	-4(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movss	.LC0(%rip), %xmm0
	mulss	%xmm1, %xmm0
	movss	%xmm0, (%rax)
	movl	-4(%rbp), %edx
	movslq	%edx, %rax
	imulq	$-580400985, %rax, %rax
	shrq	$32, %rax
	addl	%edx, %eax
	sarl	$5, %eax
	movl	%eax, %ecx
	movl	%edx, %eax
	sarl	$31, %eax
	subl	%eax, %ecx
	movl	%ecx, %eax
	sall	$3, %eax
	addl	%ecx, %eax
	sall	$2, %eax
	addl	%ecx, %eax
	movl	%edx, %ecx
	subl	%eax, %ecx
	pxor	%xmm1, %xmm1
	cvtsi2ssl	%ecx, %xmm1
	movl	-4(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	movq	-32(%rbp), %rax
	addq	%rdx, %rax
	movss	.LC1(%rip), %xmm0
	mulss	%xmm1, %xmm0
	movss	%xmm0, (%rax)
	addl	$1, -4(%rbp)
.L2:
	movl	-4(%rbp), %eax
	cmpl	-36(%rbp), %eax
	jl	.L3
	nop
	nop
	popq	%rbp
	ret
	.size	init, .-init
	.globl	saxpy
	.type	saxpy, @function
saxpy:
	endbr64
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movss	%xmm0, -36(%rbp)
	movl	%edx, -40(%rbp)
	movl	$0, -4(%rbp)
	jmp	.L5
.L6:
	movl	-4(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	movq	-32(%rbp), %rax
	addq	%rdx, %rax
	movss	(%rax), %xmm0
	movaps	%xmm0, %xmm1
	mulss	-36(%rbp), %xmm1
	movl	-4(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movss	(%rax), %xmm0
	movl	-4(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	addss	%xmm1, %xmm0
	movss	%xmm0, (%rax)
	addl	$1, -4(%rbp)
.L5:
	movl	-4(%rbp), %eax
	cmpl	-40(%rbp), %eax
	jl	.L6
	nop
	nop
	popq	%rbp
	ret
	.size	saxpy, .-saxpy
	.globl	sum
	.type	sum, @function
sum:
	endbr64
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -24(%rbp)
	movl	%esi, -28(%rbp)
	pxor	%xmm0, %xmm0
	movsd	%xmm0, -8(%rbp)
	movl	$0, -12(%rbp)
	jmp	.L8
.L9:
	movl	-12(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movss	(%rax), %xmm0
	cvtss2sd	%xmm0, %xmm0
	movsd	-8(%rbp), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, -8(%rbp)
	addl	$1, -12(%rbp)
.L8:
	movl	-12(%rbp), %eax
	cmpl	-28(%rbp), %eax
	jl	.L9
	movsd	-8(%rbp), %xmm0
	popq	%rbp
	ret
	.size	sum, .-sum
	.section	.rodata
.LC4:
	.string	"result = %f\n"
	.text
	.globl	main
	.type	main, @function
main:
	endbr64
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movl	$16000000, %edi
	call	malloc@PLT
	movq	%rax, -16(%rbp)
	movl	$16000000, %edi
	call	malloc@PLT
	movq	%rax, -8(%rbp)
	cmpq	$0, -16(%rbp)
	je	.L12
	cmpq	$0, -8(%rbp)
	jne	.L13
.L12:
	movl	$1, %eax
	jmp	.L14
.L13:
	movq	-8(%rbp), %rcx
	movq	-16(%rbp), %rax
	movl	$4000000, %edx
	movq	%rcx, %rsi
	movq	%rax, %rdi
	call	init
	movl	$0, -20(%rbp)
	jmp	.L15
.L16:
	movq	-16(%rbp), %rcx
	movq	-8(%rbp), %rax
	movl	$4000000, %edx
	movl	.LC3(%rip), %esi
	movd	%esi, %xmm0
	movq	%rcx, %rsi
	movq	%rax, %rdi
	call	saxpy
	addl	$1, -20(%rbp)
.L15:
	cmpl	$199, -20(%rbp)
	jle	.L16
	movq	-8(%rbp), %rax
	movl	$4000000, %esi
	movq	%rax, %rdi
	call	sum
	movq	%xmm0, %rax
	leaq	.LC4(%rip), %rdx
	movq	%rax, %xmm0
	movq	%rdx, %rdi
	movl	$1, %eax
	call	printf@PLT
	movq	-16(%rbp), %rax
	movq	%rax, %rdi
	call	free@PLT
	movq	-8(%rbp), %rax
	movq	%rax, %rdi
	call	free@PLT
	movl	$0, %eax
.L14:
	leave
	ret
	.size	main, .-main
	.section	.rodata
	.align 4
.LC0:
	.long	1056964608
	.align 4
.LC1:
	.long	1048576000
	.align 4
.LC3:
	.long	953267991
	.ident	"GCC: (Ubuntu 15.2.0-16ubuntu1) 15.2.0"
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
