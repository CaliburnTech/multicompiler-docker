
hello-1234:	file format elf32-littlearm

Disassembly of section .text:

00010350 <_start>:
   10350: f04f 0b00    	mov.w	r11, #0x0
   10354: f04f 0e00    	mov.w	lr, #0x0
   10358: bc02         	pop	{r1}
   1035a: 466a         	mov	r2, sp
   1035c: b404         	push	{r2}
   1035e: b401         	push	{r0}
   10360: f8df c010    	ldr.w	r12, [pc, #0x10]        @ 0x10374 <_start+0x24>
   10364: f84d cd04    	str	r12, [sp, #-4]!
   10368: 4803         	ldr	r0, [pc, #0xc]          @ 0x10378 <_start+0x28>
   1036a: 4b04         	ldr	r3, [pc, #0x10]         @ 0x1037c <_start+0x2c>
   1036c: f7ff efde    	blx	0x1032c <strcpy@GLIBC_2.4+0x1032c> @ imm = #-0x44
   10370: f7ff efe8    	blx	0x10344 <strcpy@GLIBC_2.4+0x10344> @ imm = #-0x30
   10374: e5 04 01 00  	.word	0x000104e5
   10378: 10 04 01 00  	.word	0x00010410
   1037c: a5 04 01 00  	.word	0x000104a5

00010380 <call_weak_fn>:
   10380: e59f3014     	ldr	r3, [pc, #0x14]         @ 0x1039c <call_weak_fn+0x1c>
   10384: e59f2014     	ldr	r2, [pc, #0x14]         @ 0x103a0 <call_weak_fn+0x20>
   10388: e08f3003     	add	r3, pc, r3
   1038c: e7932002     	ldr	r2, [r3, r2]
   10390: e3520000     	cmp	r2, #0
   10394: 012fff1e     	bxeq	lr
   10398: eaffffe6     	b	0x10338 <strcpy@GLIBC_2.4+0x10338> @ imm = #-0x68
   1039c: 70 0c 01 00  	.word	0x00010c70
   103a0: 20 00 00 00  	.word	0x00000020

000103a4 <deregister_tm_clones>:
   103a4: f241 002c    	movw	r0, #0x102c
   103a8: f2c0 0002    	movt	r0, #0x2
   103ac: f241 032c    	movw	r3, #0x102c
   103b0: f2c0 0302    	movt	r3, #0x2
   103b4: 4283         	cmp	r3, r0
   103b6: d005         	beq	0x103c4 <deregister_tm_clones+0x20> @ imm = #0xa
   103b8: f240 0300    	movw	r3, #0x0
   103bc: f2c0 0300    	movt	r3, #0x0
   103c0: b103         	cbz	r3, 0x103c4 <deregister_tm_clones+0x20> @ imm = #0x0
   103c2: 4718         	bx	r3
   103c4: 4770         	bx	lr
   103c6: bf00         	nop

000103c8 <register_tm_clones>:
   103c8: f241 002c    	movw	r0, #0x102c
   103cc: f2c0 0002    	movt	r0, #0x2
   103d0: f241 012c    	movw	r1, #0x102c
   103d4: f2c0 0102    	movt	r1, #0x2
   103d8: 1a0b         	subs	r3, r1, r0
   103da: 0fd9         	lsrs	r1, r3, #0x1f
   103dc: eb01 01a3    	add.w	r1, r1, r3, asr #2
   103e0: 1049         	asrs	r1, r1, #0x1
   103e2: d005         	beq	0x103f0 <register_tm_clones+0x28> @ imm = #0xa
   103e4: f240 0300    	movw	r3, #0x0
   103e8: f2c0 0300    	movt	r3, #0x0
   103ec: b103         	cbz	r3, 0x103f0 <register_tm_clones+0x28> @ imm = #0x0
   103ee: 4718         	bx	r3
   103f0: 4770         	bx	lr
   103f2: bf00         	nop

000103f4 <__do_global_dtors_aux>:
   103f4: b510         	push	{r4, lr}
   103f6: f241 042c    	movw	r4, #0x102c
   103fa: f2c0 0402    	movt	r4, #0x2
   103fe: 7823         	ldrb	r3, [r4]
   10400: b91b         	cbnz	r3, 0x1040a <__do_global_dtors_aux+0x16> @ imm = #0x6
   10402: f7ff ffcf    	bl	0x103a4 <deregister_tm_clones> @ imm = #-0x62
   10406: 2301         	movs	r3, #0x1
   10408: 7023         	strb	r3, [r4]
   1040a: bd10         	pop	{r4, pc}

0001040c <frame_dummy>:
   1040c: e7dc         	b	0x103c8 <register_tm_clones> @ imm = #-0x48
   1040e: bf00         	nop

00010410 <main>:
   10410: e92d4da0     	push	{r5, r7, r8, r10, r11, lr}
   10414: e28db010     	add	r11, sp, #16
   10418: e24dd080     	sub	sp, sp, #128
   1041c: e59f5074     	ldr	r5, [pc, #0x74]         @ 0x10498 <main+0x88>
   10420: e58d5000     	str	r5, [sp]
   10424: e58d0010     	str	r0, [sp, #0x10]
   10428: e58d1004     	str	r1, [sp, #0x4]
   1042c: e59d0010     	ldr	r0, [sp, #0x10]
   10430: e3500002     	cmp	r0, #2
   10434: aa000007     	bge	0x10458 <main+0x48>     @ imm = #0x1c
   10438: e59f0060     	ldr	r0, [pc, #0x60]         @ 0x104a0 <main+0x90>
   1043c: e59d1004     	ldr	r1, [sp, #0x4]
   10440: e5911000     	ldr	r1, [r1]
   10444: ebffffb2     	bl	0x10314 <strcpy@GLIBC_2.4+0x10314> @ imm = #-0x138
   10448: e59f104c     	ldr	r1, [pc, #0x4c]         @ 0x1049c <main+0x8c>
   1044c: e58d1000     	str	r1, [sp]
   10450: e50b0014     	str	r0, [r11, #-0x14]
   10454: ea00000c     	b	0x1048c <main+0x7c>     @ imm = #0x30
   10458: e28d7014     	add	r7, sp, #20
   1045c: e59d8004     	ldr	r8, [sp, #0x4]
   10460: e5981004     	ldr	r1, [r8, #0x4]
   10464: e1a00007     	mov	r0, r7
   10468: e58d700c     	str	r7, [sp, #0xc]
   1046c: ebffffab     	bl	0x10320 <strcpy@GLIBC_2.4+0x10320> @ imm = #-0x154
   10470: e59de00c     	ldr	lr, [sp, #0xc]
   10474: e50b0018     	str	r0, [r11, #-0x18]
   10478: e1a0000e     	mov	r0, lr
   1047c: ebffffa4     	bl	0x10314 <strcpy@GLIBC_2.4+0x10314> @ imm = #-0x170
   10480: e59f8010     	ldr	r8, [pc, #0x10]         @ 0x10498 <main+0x88>
   10484: e58d8000     	str	r8, [sp]
   10488: e58d0008     	str	r0, [sp, #0x8]
   1048c: e59d0000     	ldr	r0, [sp]
   10490: e24bd010     	sub	sp, r11, #16
   10494: e8bd8da0     	pop	{r5, r7, r8, r10, r11, pc}
   10498: 00 00 00 00  	.word	0x00000000
   1049c: 01 00 00 00  	.word	0x00000001
   104a0: 84 05 01 00  	.word	0x00010584

000104a4 <__libc_csu_init>:
   104a4: e92d 43f8    	push.w	{r3, r4, r5, r6, r7, r8, r9, lr}
   104a8: 4607         	mov	r7, r0
   104aa: 4e0c         	ldr	r6, [pc, #0x30]         @ 0x104dc <__libc_csu_init+0x38>
   104ac: 4d0c         	ldr	r5, [pc, #0x30]         @ 0x104e0 <__libc_csu_init+0x3c>
   104ae: 4688         	mov	r8, r1
   104b0: 447e         	add	r6, pc
   104b2: 4691         	mov	r9, r2
   104b4: 447d         	add	r5, pc
   104b6: f7ff ef1e    	blx	0x102f4 <_init>         @ imm = #-0x1c4
   104ba: 1b76         	subs	r6, r6, r5
   104bc: 10b6         	asrs	r6, r6, #0x2
   104be: d00a         	beq	0x104d6 <__libc_csu_init+0x32> @ imm = #0x14
   104c0: 3d04         	subs	r5, #0x4
   104c2: 2400         	movs	r4, #0x0
   104c4: f855 3f04    	ldr	r3, [r5, #4]!
   104c8: 464a         	mov	r2, r9
   104ca: 4641         	mov	r1, r8
   104cc: 4638         	mov	r0, r7
   104ce: 3401         	adds	r4, #0x1
   104d0: 4798         	blx	r3
   104d2: 42a6         	cmp	r6, r4
   104d4: d1f6         	bne	0x104c4 <__libc_csu_init+0x20> @ imm = #-0x14
   104d6: e8bd 83f8    	pop.w	{r3, r4, r5, r6, r7, r8, r9, pc}
   104da: bf00         	nop
   104dc: 58 0a 01 00  	.word	0x00010a58
   104e0: 50 0a 01 00  	.word	0x00010a50

000104e4 <__libc_csu_fini>:
   104e4: 4770         	bx	lr
   104e6: bf00         	nop
