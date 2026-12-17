	.file	"prog.c"
	.text
	.p2align 4
	.type	saxpy.constprop.0, @function
saxpy.constprop.0:
	leaq	-4(%rdi), %rax
	subq	%rsi, %rax
	cmpq	$56, %rax
	movl	$0, %eax
	jbe	.L5
	vbroadcastss	.LC1(%rip), %zmm1
	.p2align 6
	.p2align 4
	.p2align 3
.L3:
	vmovups	(%rsi,%rax), %zmm0
	vfmadd213ps	(%rdi,%rax), %zmm1, %zmm0
	vmovups	%zmm0, (%rdi,%rax)
	addq	$64, %rax
	cmpq	$16000000, %rax
	jne	.L3
	vzeroupper
	ret
	.p2align 4
	.p2align 3
.L5:
	vmovss	.LC1(%rip), %xmm1
	.p2align 6
	.p2align 4
	.p2align 3
.L2:
	vmovss	(%rsi,%rax), %xmm0
	vfmadd213ss	(%rdi,%rax), %xmm1, %xmm0
	vmovss	%xmm0, (%rdi,%rax)
	addq	$4, %rax
	cmpq	$16000000, %rax
	jne	.L2
	ret
	.size	saxpy.constprop.0, .-saxpy.constprop.0
	.p2align 4
	.globl	init
	.type	init, @function
init:
	endbr64
	movslq	%edx, %rcx
	testl	%ecx, %ecx
	jle	.L36
	leaq	-4(%rsi), %rax
	vxorps	%xmm7, %xmm7, %xmm7
	subq	%rdi, %rax
	cmpq	$56, %rax
	jbe	.L12
	leal	-1(%rcx), %eax
	cmpl	$14, %eax
	jbe	.L22
	vmovdqa32	.LC2(%rip), %zmm1
	vmovdqa32	.LC4(%rip), %zmm5
	movl	$1374389535, %edx
	vbroadcastss	.LC7(%rip), %zmm12
	vbroadcastss	.LC11(%rip), %zmm11
	movl	%ecx, %r8d
	xorl	%eax, %eax
	shrl	$4, %r8d
	vpbroadcastd	%edx, %zmm4
	movl	$100, %edx
	vpbroadcastd	%edx, %zmm10
	movl	$-580400985, %edx
	vpbroadcastd	%edx, %zmm3
	movl	$37, %edx
	vpbroadcastd	%edx, %zmm9
	movl	$16, %edx
	vpbroadcastd	%edx, %zmm8
	salq	$6, %r8
	.p2align 4
	.p2align 3
.L14:
	vpsrlq	$32, %zmm1, %zmm2
	vpmuldq	%zmm4, %zmm1, %zmm0
	vpmuldq	%zmm4, %zmm2, %zmm6
	vpmuldq	%zmm3, %zmm2, %zmm2
	vpermt2d	%zmm6, %zmm5, %zmm0
	vpsrad	$5, %zmm0, %zmm0
	vpmulld	%zmm10, %zmm0, %zmm0
	vpsubd	%zmm0, %zmm1, %zmm0
	vcvtdq2ps	%zmm0, %zmm0
	vmulps	%zmm12, %zmm0, %zmm0
	vmovups	%zmm0, (%rdi,%rax)
	vpmuldq	%zmm3, %zmm1, %zmm0
	vpermt2d	%zmm2, %zmm5, %zmm0
	vpaddd	%zmm1, %zmm0, %zmm0
	vpsrad	$5, %zmm0, %zmm0
	vpmulld	%zmm9, %zmm0, %zmm0
	vpsubd	%zmm0, %zmm1, %zmm0
	vpaddd	%zmm8, %zmm1, %zmm1
	vcvtdq2ps	%zmm0, %zmm0
	vmulps	%zmm11, %zmm0, %zmm0
	vmovups	%zmm0, (%rsi,%rax)
	addq	$64, %rax
	cmpq	%rax, %r8
	jne	.L14
	movl	%ecx, %eax
	andl	$-16, %eax
	movl	%eax, %r8d
	cmpl	%eax, %ecx
	je	.L35
.L13:
	movl	%ecx, %edx
	subl	%r8d, %edx
	leal	-1(%rdx), %r9d
	cmpl	$6, %r9d
	jbe	.L23
	vpbroadcastd	%eax, %ymm0
	vpaddd	.LC13(%rip), %ymm0, %ymm0
	movl	$1374389535, %r9d
	movl	%r8d, %r10d
	vpbroadcastd	%r9d, %ymm2
	movl	$100, %r9d
	vpmuldq	%ymm2, %ymm0, %ymm1
	vpsrlq	$32, %ymm0, %ymm4
	vpmuldq	%ymm2, %ymm4, %ymm3
	vmovdqa	.LC15(%rip), %ymm2
	vpermt2d	%ymm3, %ymm2, %ymm1
	vpbroadcastd	%r9d, %ymm3
	movl	$-580400985, %r9d
	vpsrad	$5, %ymm1, %ymm1
	vpmulld	%ymm3, %ymm1, %ymm1
	vpsubd	%ymm1, %ymm0, %ymm1
	vcvtdq2ps	%ymm1, %ymm1
	vmulps	.LC7(%rip){1to8}, %ymm1, %ymm1
	vmovups	%ymm1, (%rdi,%r10,4)
	vpbroadcastd	%r9d, %ymm1
	vpmuldq	%ymm1, %ymm0, %ymm3
	vpmuldq	%ymm1, %ymm4, %ymm4
	vmovdqa	%ymm3, %ymm1
	vpermt2d	%ymm4, %ymm2, %ymm1
	vpaddd	%ymm0, %ymm1, %ymm1
	vpsrad	$5, %ymm1, %ymm1
	vpslld	$3, %ymm1, %ymm2
	vpaddd	%ymm1, %ymm2, %ymm2
	vpslld	$2, %ymm2, %ymm2
	vpaddd	%ymm1, %ymm2, %ymm1
	vpsubd	%ymm1, %ymm0, %ymm0
	vcvtdq2ps	%ymm0, %ymm0
	vmulps	.LC11(%rip){1to8}, %ymm0, %ymm0
	vmovups	%ymm0, (%rsi,%r10,4)
	testb	$7, %dl
	je	.L35
	movl	%edx, %r9d
	andl	$-8, %r9d
	addl	%r9d, %eax
.L16:
	subl	%r9d, %edx
	leal	-1(%rdx), %r10d
	cmpl	$2, %r10d
	jbe	.L18
	vpbroadcastd	%eax, %xmm0
	vpaddd	.LC20(%rip), %xmm0, %xmm0
	addl	%r9d, %r8d
	movl	$1374389535, %r9d
	vpbroadcastd	%r9d, %xmm2
	movl	$100, %r9d
	movl	%r8d, %r8d
	vpmuldq	%xmm2, %xmm0, %xmm1
	vpsrlq	$32, %xmm0, %xmm4
	vpmuldq	%xmm2, %xmm4, %xmm3
	vmovdqa	.LC22(%rip), %xmm2
	vpermt2d	%xmm3, %xmm2, %xmm1
	vpbroadcastd	%r9d, %xmm3
	movl	$-580400985, %r9d
	vpsrad	$5, %xmm1, %xmm1
	vpmulld	%xmm3, %xmm1, %xmm1
	vpsubd	%xmm1, %xmm0, %xmm1
	vcvtdq2ps	%xmm1, %xmm1
	vmulps	.LC7(%rip){1to4}, %xmm1, %xmm1
	vmovups	%xmm1, (%rdi,%r8,4)
	vpbroadcastd	%r9d, %xmm1
	vpmuldq	%xmm1, %xmm0, %xmm3
	vpmuldq	%xmm1, %xmm4, %xmm4
	vmovdqa	%xmm3, %xmm1
	vpermt2d	%xmm4, %xmm2, %xmm1
	vpaddd	%xmm0, %xmm1, %xmm1
	vpsrad	$5, %xmm1, %xmm1
	vpslld	$3, %xmm1, %xmm2
	vpaddd	%xmm1, %xmm2, %xmm2
	vpslld	$2, %xmm2, %xmm2
	vpaddd	%xmm1, %xmm2, %xmm1
	vpsubd	%xmm1, %xmm0, %xmm0
	vcvtdq2ps	%xmm0, %xmm0
	vmulps	.LC11(%rip){1to4}, %xmm0, %xmm0
	vmovups	%xmm0, (%rsi,%r8,4)
	testb	$3, %dl
	je	.L35
	andl	$-4, %edx
	addl	%edx, %eax
.L18:
	movslq	%eax, %rdx
	movl	%eax, %r9d
	vmovss	.LC7(%rip), %xmm2
	vmovss	.LC11(%rip), %xmm1
	imulq	$1374389535, %rdx, %r8
	leaq	0(,%rdx,4), %r10
	movl	%eax, %r11d
	imulq	$-580400985, %rdx, %rdx
	sarl	$31, %r9d
	sarq	$37, %r8
	shrq	$32, %rdx
	subl	%r9d, %r8d
	addl	%eax, %edx
	imull	$100, %r8d, %r8d
	sarl	$5, %edx
	subl	%r8d, %r11d
	subl	%r9d, %edx
	leal	(%rdx,%rdx,8), %r8d
	vcvtsi2ssl	%r11d, %xmm7, %xmm0
	vmulss	%xmm2, %xmm0, %xmm0
	leal	(%rdx,%r8,4), %r8d
	movl	%eax, %edx
	subl	%r8d, %edx
	leal	1(%rax), %r8d
	vmovss	%xmm0, (%rdi,%r10)
	vcvtsi2ssl	%edx, %xmm7, %xmm0
	vmulss	%xmm1, %xmm0, %xmm0
	vmovss	%xmm0, (%rsi,%r10)
	cmpl	%r8d, %ecx
	jle	.L35
	movl	%r8d, %edx
	movl	%r8d, %r9d
	addl	$2, %eax
	imulq	$1374389535, %rdx, %rdx
	shrq	$37, %rdx
	imull	$100, %edx, %edx
	subl	%edx, %r9d
	movslq	%r8d, %rdx
	imulq	$-580400985, %rdx, %rdx
	vcvtsi2ssl	%r9d, %xmm7, %xmm0
	movl	%r8d, %r9d
	vmulss	%xmm2, %xmm0, %xmm0
	sarl	$31, %r9d
	shrq	$32, %rdx
	vmovss	%xmm0, 4(%rdi,%r10)
	addl	%r8d, %edx
	sarl	$5, %edx
	subl	%r9d, %edx
	leal	(%rdx,%rdx,8), %r9d
	leal	(%rdx,%r9,4), %edx
	subl	%edx, %r8d
	vcvtsi2ssl	%r8d, %xmm7, %xmm0
	vmulss	%xmm1, %xmm0, %xmm0
	vmovss	%xmm0, 4(%rsi,%r10)
	cmpl	%eax, %ecx
	jle	.L35
	movl	%eax, %edx
	movl	%eax, %ecx
	imulq	$1374389535, %rdx, %rdx
	shrq	$37, %rdx
	imull	$100, %edx, %edx
	subl	%edx, %ecx
	movslq	%eax, %rdx
	imulq	$-580400985, %rdx, %rdx
	vcvtsi2ssl	%ecx, %xmm7, %xmm0
	movl	%eax, %ecx
	vmulss	%xmm2, %xmm0, %xmm0
	sarl	$31, %ecx
	shrq	$32, %rdx
	vmovss	%xmm0, 8(%rdi,%r10)
	addl	%eax, %edx
	sarl	$5, %edx
	subl	%ecx, %edx
	leal	(%rdx,%rdx,8), %ecx
	leal	(%rdx,%rcx,4), %edx
	subl	%edx, %eax
	vcvtsi2ssl	%eax, %xmm7, %xmm7
	vmulss	%xmm1, %xmm7, %xmm7
	vmovss	%xmm7, 8(%rsi,%r10)
	vzeroupper
	ret
	.p2align 4
	.p2align 3
.L35:
	vzeroupper
.L36:
	ret
	.p2align 4
	.p2align 3
.L12:
	vmovss	.LC7(%rip), %xmm2
	vmovss	.LC11(%rip), %xmm1
	xorl	%edx, %edx
	.p2align 4
	.p2align 3
.L20:
	movl	%edx, %eax
	movl	%edx, %r8d
	imulq	$1374389535, %rax, %rax
	shrq	$37, %rax
	imull	$100, %eax, %eax
	subl	%eax, %r8d
	movslq	%edx, %rax
	imulq	$-580400985, %rax, %rax
	vcvtsi2ssl	%r8d, %xmm7, %xmm0
	movl	%edx, %r8d
	vmulss	%xmm2, %xmm0, %xmm0
	sarl	$31, %r8d
	shrq	$32, %rax
	vmovss	%xmm0, (%rdi,%rdx,4)
	addl	%edx, %eax
	sarl	$5, %eax
	subl	%r8d, %eax
	leal	(%rax,%rax,8), %r8d
	leal	(%rax,%r8,4), %r8d
	movl	%edx, %eax
	subl	%r8d, %eax
	vcvtsi2ssl	%eax, %xmm7, %xmm0
	vmulss	%xmm1, %xmm0, %xmm0
	vmovss	%xmm0, (%rsi,%rdx,4)
	incq	%rdx
	cmpq	%rdx, %rcx
	jne	.L20
	ret
.L22:
	xorl	%r8d, %r8d
	xorl	%eax, %eax
	jmp	.L13
.L23:
	xorl	%r9d, %r9d
	jmp	.L16
	.size	init, .-init
	.p2align 4
	.globl	saxpy
	.type	saxpy, @function
saxpy:
	endbr64
	vmovaps	%xmm0, %xmm2
	testl	%edx, %edx
	jle	.L63
	leaq	-4(%rdi), %rax
	subq	%rsi, %rax
	cmpq	$56, %rax
	jbe	.L39
	leal	-1(%rdx), %eax
	cmpl	$14, %eax
	jbe	.L49
	movl	%edx, %ecx
	vbroadcastss	%xmm0, %zmm1
	xorl	%eax, %eax
	shrl	$4, %ecx
	salq	$6, %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L41:
	vmovups	(%rsi,%rax), %zmm0
	vfmadd213ps	(%rdi,%rax), %zmm1, %zmm0
	vmovups	%zmm0, (%rdi,%rax)
	addq	$64, %rax
	cmpq	%rax, %rcx
	jne	.L41
	movl	%edx, %ecx
	andl	$-16, %ecx
	movl	%ecx, %r8d
	cmpl	%ecx, %edx
	je	.L62
.L40:
	movl	%edx, %eax
	subl	%r8d, %eax
	leal	-1(%rax), %r9d
	cmpl	$6, %r9d
	jbe	.L50
	movl	%r8d, %r10d
	vbroadcastss	%xmm2, %ymm0
	vmovups	(%rdi,%r10,4), %ymm3
	vfmadd132ps	(%rsi,%r10,4), %ymm3, %ymm0
	vmovups	%ymm0, (%rdi,%r10,4)
	testb	$7, %al
	je	.L62
	movl	%eax, %r9d
	andl	$-8, %r9d
	addl	%r9d, %ecx
.L43:
	subl	%r9d, %eax
	leal	-1(%rax), %r10d
	cmpl	$2, %r10d
	jbe	.L45
	addl	%r9d, %r8d
	vbroadcastss	%xmm2, %xmm0
	movl	%r8d, %r8d
	vmovups	(%rdi,%r8,4), %xmm4
	vfmadd132ps	(%rsi,%r8,4), %xmm4, %xmm0
	vmovups	%xmm0, (%rdi,%r8,4)
	testb	$3, %al
	je	.L62
	andl	$-4, %eax
	addl	%eax, %ecx
.L45:
	movslq	%ecx, %rax
	leal	1(%rcx), %r8d
	salq	$2, %rax
	vmovss	(%rsi,%rax), %xmm0
	vfmadd213ss	(%rdi,%rax), %xmm2, %xmm0
	vmovss	%xmm0, (%rdi,%rax)
	cmpl	%r8d, %edx
	jle	.L62
	vmovss	4(%rsi,%rax), %xmm0
	vfmadd213ss	4(%rdi,%rax), %xmm2, %xmm0
	addl	$2, %ecx
	vmovss	%xmm0, 4(%rdi,%rax)
	cmpl	%ecx, %edx
	jle	.L62
	vmovss	8(%rdi,%rax), %xmm5
	vfmadd132ss	8(%rsi,%rax), %xmm5, %xmm2
	vmovss	%xmm2, 8(%rdi,%rax)
	vzeroupper
	ret
	.p2align 4
	.p2align 3
.L62:
	vzeroupper
.L63:
	ret
	.p2align 4
	.p2align 3
.L39:
	movslq	%edx, %rdx
	xorl	%eax, %eax
	salq	$2, %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L47:
	vmovss	(%rsi,%rax), %xmm0
	vfmadd213ss	(%rdi,%rax), %xmm2, %xmm0
	vmovss	%xmm0, (%rdi,%rax)
	addq	$4, %rax
	cmpq	%rax, %rdx
	jne	.L47
	ret
.L49:
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
	jmp	.L40
.L50:
	xorl	%r9d, %r9d
	jmp	.L43
	.size	saxpy, .-saxpy
	.p2align 4
	.globl	sum
	.type	sum, @function
sum:
	endbr64
	testl	%esi, %esi
	jle	.L72
	leal	-1(%rsi), %eax
	cmpl	$14, %eax
	jbe	.L73
	movl	%esi, %edx
	movq	%rdi, %rax
	vxorpd	%xmm5, %xmm5, %xmm5
	shrl	$4, %edx
	salq	$6, %rdx
	addq	%rdi, %rdx
	.p2align 4
	.p2align 3
.L67:
	vmovups	(%rax), %zmm1
	addq	$64, %rax
	vcvtps2pd	%ymm1, %zmm2
	vextractf32x8	$0x1, %zmm1, %ymm1
	vcvtps2pd	%ymm1, %zmm1
	vaddsd	%xmm2, %xmm5, %xmm0
	vunpckhpd	%xmm2, %xmm2, %xmm4
	valignq	$3, %ymm2, %ymm2, %ymm3
	vaddsd	%xmm4, %xmm0, %xmm0
	vextractf64x2	$1, %ymm2, %xmm4
	vextractf64x4	$0x1, %zmm2, %ymm2
	vaddsd	%xmm4, %xmm0, %xmm0
	vaddsd	%xmm3, %xmm0, %xmm0
	vunpckhpd	%xmm2, %xmm2, %xmm3
	vaddsd	%xmm2, %xmm0, %xmm0
	vaddsd	%xmm3, %xmm0, %xmm0
	vextractf64x2	$1, %ymm2, %xmm3
	valignq	$3, %ymm2, %ymm2, %ymm2
	vaddsd	%xmm3, %xmm0, %xmm0
	vunpckhpd	%xmm1, %xmm1, %xmm3
	vaddsd	%xmm2, %xmm0, %xmm0
	valignq	$3, %ymm1, %ymm1, %ymm2
	vaddsd	%xmm1, %xmm0, %xmm0
	vaddsd	%xmm3, %xmm0, %xmm0
	vextractf64x2	$1, %ymm1, %xmm3
	vextractf64x4	$0x1, %zmm1, %ymm1
	vaddsd	%xmm3, %xmm0, %xmm0
	vaddsd	%xmm2, %xmm0, %xmm0
	vunpckhpd	%xmm1, %xmm1, %xmm2
	vaddsd	%xmm1, %xmm0, %xmm0
	vaddsd	%xmm2, %xmm0, %xmm0
	vextractf64x2	$1, %ymm1, %xmm2
	valignq	$3, %ymm1, %ymm1, %ymm1
	vaddsd	%xmm2, %xmm0, %xmm0
	vaddsd	%xmm1, %xmm0, %xmm5
	cmpq	%rax, %rdx
	jne	.L67
	movl	%esi, %eax
	andl	$-16, %eax
	movl	%eax, %ecx
	cmpl	%eax, %esi
	je	.L84
.L66:
	movl	%esi, %edx
	subl	%ecx, %edx
	leal	-1(%rdx), %r8d
	cmpl	$6, %r8d
	jbe	.L70
	vmovups	(%rdi,%rcx,4), %ymm1
	vcvtps2pd	%xmm1, %ymm2
	vextractf32x4	$0x1, %ymm1, %xmm1
	vcvtps2pd	%xmm1, %ymm1
	vaddsd	%xmm2, %xmm5, %xmm0
	vunpckhpd	%xmm2, %xmm2, %xmm3
	vaddsd	%xmm3, %xmm0, %xmm0
	vextractf64x2	$1, %ymm2, %xmm3
	valignq	$3, %ymm2, %ymm2, %ymm2
	vaddsd	%xmm3, %xmm0, %xmm0
	vaddsd	%xmm2, %xmm0, %xmm0
	vunpckhpd	%xmm1, %xmm1, %xmm2
	vaddsd	%xmm1, %xmm0, %xmm0
	vaddsd	%xmm2, %xmm0, %xmm0
	vextractf64x2	$1, %ymm1, %xmm2
	valignq	$3, %ymm1, %ymm1, %ymm1
	vaddsd	%xmm2, %xmm0, %xmm0
	vaddsd	%xmm1, %xmm0, %xmm5
	testb	$7, %dl
	je	.L84
	andl	$-8, %edx
	addl	%edx, %eax
.L70:
	movslq	%eax, %rcx
	vxorps	%xmm0, %xmm0, %xmm0
	vcvtss2sd	(%rdi,%rcx,4), %xmm0, %xmm1
	leaq	0(,%rcx,4), %rdx
	leal	1(%rax), %ecx
	vaddsd	%xmm1, %xmm5, %xmm5
	cmpl	%esi, %ecx
	jge	.L84
	vcvtss2sd	4(%rdi,%rdx), %xmm0, %xmm1
	leal	2(%rax), %ecx
	vaddsd	%xmm1, %xmm5, %xmm5
	cmpl	%ecx, %esi
	jle	.L84
	vcvtss2sd	8(%rdi,%rdx), %xmm0, %xmm1
	leal	3(%rax), %ecx
	vaddsd	%xmm1, %xmm5, %xmm5
	cmpl	%ecx, %esi
	jle	.L84
	vcvtss2sd	12(%rdi,%rdx), %xmm0, %xmm1
	leal	4(%rax), %ecx
	vaddsd	%xmm1, %xmm5, %xmm5
	cmpl	%ecx, %esi
	jle	.L84
	vcvtss2sd	16(%rdi,%rdx), %xmm0, %xmm1
	leal	5(%rax), %ecx
	vaddsd	%xmm1, %xmm5, %xmm5
	cmpl	%ecx, %esi
	jle	.L84
	vcvtss2sd	20(%rdi,%rdx), %xmm0, %xmm1
	addl	$6, %eax
	vaddsd	%xmm1, %xmm5, %xmm5
	cmpl	%eax, %esi
	jle	.L84
	vcvtss2sd	24(%rdi,%rdx), %xmm0, %xmm0
	vaddsd	%xmm0, %xmm5, %xmm5
	vzeroupper
	vmovapd	%xmm5, %xmm0
	ret
	.p2align 4
	.p2align 3
.L84:
	vzeroupper
	vmovapd	%xmm5, %xmm0
	ret
	.p2align 4
	.p2align 3
.L72:
	vxorpd	%xmm5, %xmm5, %xmm5
	vmovapd	%xmm5, %xmm0
	ret
.L73:
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	vxorpd	%xmm5, %xmm5, %xmm5
	jmp	.L66
	.size	sum, .-sum
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC28:
	.string	"result = %f\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
	endbr64
	pushq	%rbp
	pushq	%rbx
	movl	$16000000, %edi
	subq	$8, %rsp
	call	malloc@PLT
	movl	$16000000, %edi
	movq	%rax, %rbp
	call	malloc@PLT
	testq	%rbp, %rbp
	je	.L88
	movq	%rax, %rbx
	testq	%rax, %rax
	je	.L88
	movl	$4000000, %edx
	movq	%rax, %rsi
	movq	%rbp, %rdi
	call	init
	movl	$200, %edx
	.p2align 4
	.p2align 3
.L87:
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	saxpy.constprop.0
	decl	%edx
	jne	.L87
	movl	$4000000, %esi
	call	sum
	leaq	.LC28(%rip), %rsi
	movl	$2, %edi
	movl	$1, %eax
	call	__printf_chk@PLT
	movq	%rbp, %rdi
	call	free@PLT
	movq	%rbx, %rdi
	call	free@PLT
	xorl	%eax, %eax
.L85:
	addq	$8, %rsp
	popq	%rbx
	popq	%rbp
	ret
.L88:
	movl	$1, %eax
	jmp	.L85
	.size	main, .-main
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	953267991
	.section	.rodata
	.align 64
.LC2:
	.long	0
	.long	1
	.long	2
	.long	3
	.long	4
	.long	5
	.long	6
	.long	7
	.long	8
	.long	9
	.long	10
	.long	11
	.long	12
	.long	13
	.long	14
	.long	15
	.align 64
.LC4:
	.long	1
	.long	17
	.long	3
	.long	19
	.long	5
	.long	21
	.long	7
	.long	23
	.long	9
	.long	25
	.long	11
	.long	27
	.long	13
	.long	29
	.long	15
	.long	31
	.section	.rodata.cst4
	.align 4
.LC7:
	.long	1056964608
	.align 4
.LC11:
	.long	1048576000
	.set	.LC13,.LC2
	.section	.rodata.cst32,"aM",@progbits,32
	.align 32
.LC15:
	.long	1
	.long	9
	.long	3
	.long	11
	.long	5
	.long	13
	.long	7
	.long	15
	.set	.LC20,.LC2
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC22:
	.long	1
	.long	5
	.long	3
	.long	7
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
