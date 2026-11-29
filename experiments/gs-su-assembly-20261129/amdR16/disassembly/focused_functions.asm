; void gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&) [0x30680, 0x30980)
   30680:	f3 0f 1e fa          	endbr64
   30684:	85 c9                	test   ecx,ecx
   30686:	0f 8e b9 02 00 00    	jle    30945 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x2c5>
   3068c:	41 57                	push   r15
   3068e:	4c 89 c0             	mov    rax,r8
   30691:	49 89 d0             	mov    r8,rdx
   30694:	48 89 f2             	mov    rdx,rsi
   30697:	41 56                	push   r14
   30699:	41 55                	push   r13
   3069b:	45 31 ed             	xor    r13d,r13d
   3069e:	41 54                	push   r12
   306a0:	55                   	push   rbp
   306a1:	53                   	push   rbx
   306a2:	48 83 ec 48          	sub    rsp,0x48
   306a6:	4c 8b 5e 20          	mov    r11,QWORD PTR [rsi+0x20]
   306aa:	8b 36                	mov    esi,DWORD PTR [rsi]
   306ac:	4c 8b 72 38          	mov    r14,QWORD PTR [rdx+0x38]
   306b0:	48 8b 5a 68          	mov    rbx,QWORD PTR [rdx+0x68]
   306b4:	89 4c 24 3c          	mov    DWORD PTR [rsp+0x3c],ecx
   306b8:	48 8b 4a 28          	mov    rcx,QWORD PTR [rdx+0x28]
   306bc:	4c 8b 4a 50          	mov    r9,QWORD PTR [rdx+0x50]
   306c0:	48 63 d6             	movsxd rdx,esi
   306c3:	89 74 24 38          	mov    DWORD PTR [rsp+0x38],esi
   306c7:	4c 8b 27             	mov    r12,QWORD PTR [rdi]
   306ca:	48 8d 3c d5 00 00 00 00 	lea    rdi,[rdx*8+0x0]
   306d2:	48 8b 28             	mov    rbp,QWORD PTR [rax]
   306d5:	c7 44 24 30 00 00 00 00 	mov    DWORD PTR [rsp+0x30],0x0
   306dd:	4c 29 d9             	sub    rcx,r11
   306e0:	48 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],rdi
   306e5:	48 c1 f9 02          	sar    rcx,0x2
   306e9:	4c 89 4c 24 08       	mov    QWORD PTR [rsp+0x8],r9
   306ee:	89 4c 24 34          	mov    DWORD PTR [rsp+0x34],ecx
   306f2:	49 8b 08             	mov    rcx,QWORD PTR [r8]
   306f5:	48 89 44 24 18       	mov    QWORD PTR [rsp+0x18],rax
   306fa:	48 89 4c 24 28       	mov    QWORD PTR [rsp+0x28],rcx
   306ff:	4c 89 74 24 10       	mov    QWORD PTR [rsp+0x10],r14
   30704:	4d 89 e6             	mov    r14,r12
   30707:	49 89 ec             	mov    r12,rbp
   3070a:	48 89 dd             	mov    rbp,rbx
   3070d:	4c 89 db             	mov    rbx,r11
   30710:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
   30715:	48 83 fa 08          	cmp    rdx,0x8
   30719:	0f 8e 0c 02 00 00    	jle    3092b <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x2ab>
   3071f:	48 8b 74 24 28       	mov    rsi,QWORD PTR [rsp+0x28]
   30724:	4c 89 e7             	mov    rdi,r12
   30727:	e8 74 54 fd ff       	call   5ba0 <memmove@plt>
   3072c:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
   30731:	4c 8d 3d 48 52 04 00 	lea    r15,[rip+0x45248]        # 75980 <gsExperiment::overlappingMasks>
   30738:	48 63 40 18          	movsxd rax,DWORD PTR [rax+0x18]
   3073c:	85 c0                	test   eax,eax
   3073e:	0f 8e 79 01 00 00    	jle    308bd <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x23d>
   30744:	4c 8b 4c 24 08       	mov    r9,QWORD PTR [rsp+0x8]
   30749:	4c 8b 54 24 10       	mov    r10,QWORD PTR [rsp+0x10]
   3074e:	4c 8d 1c 85 00 00 00 00 	lea    r11,[rax*4+0x0]
   30756:	45 31 c0             	xor    r8d,r8d
   30759:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   30760:	43 8b 3c 02          	mov    edi,DWORD PTR [r10+r8*1]
   30764:	43 8b 4c 02 04       	mov    ecx,DWORD PTR [r10+r8*1+0x4]
   30769:	c4 81 7b 10 04 44    	vmovsd xmm0,QWORD PTR [r12+r8*2]
   3076f:	39 f9                	cmp    ecx,edi
   30771:	0f 8e 99 01 00 00    	jle    30910 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x290>
   30777:	89 7c 24 04          	mov    DWORD PTR [rsp+0x4],edi
   3077b:	48 63 f7             	movsxd rsi,edi
   3077e:	48 89 f2             	mov    rdx,rsi
   30781:	48 89 f0             	mov    rax,rsi
   30784:	90                   	nop
   30785:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   30790:	48 63 3c 83          	movsxd rdi,DWORD PTR [rbx+rax*4]
   30794:	c4 c1 7b 10 1c fe    	vmovsd xmm3,QWORD PTR [r14+rdi*8]
   3079a:	48 63 7c 83 04       	movsxd rdi,DWORD PTR [rbx+rax*4+0x4]
   3079f:	c4 c1 61 16 1c fe    	vmovhpd xmm3,xmm3,QWORD PTR [r14+rdi*8]
   307a5:	48 63 7c 83 08       	movsxd rdi,DWORD PTR [rbx+rax*4+0x8]
   307aa:	c4 c1 7b 10 14 fe    	vmovsd xmm2,QWORD PTR [r14+rdi*8]
   307b0:	48 63 7c 83 0c       	movsxd rdi,DWORD PTR [rbx+rax*4+0xc]
   307b5:	c4 c1 69 16 14 fe    	vmovhpd xmm2,xmm2,QWORD PTR [r14+rdi*8]
   307bb:	c5 e1 59 5c c5 00    	vmulpd xmm3,xmm3,XMMWORD PTR [rbp+rax*8+0x0]
   307c1:	c5 e9 59 54 c5 10    	vmulpd xmm2,xmm2,XMMWORD PTR [rbp+rax*8+0x10]
   307c7:	67 8d 78 04          	lea    edi,[eax+0x4]
   307cb:	29 cf                	sub    edi,ecx
   307cd:	41 0f 48 fd          	cmovs  edi,r13d
   307d1:	c4 c1 61 54 1c ff    	vandpd xmm3,xmm3,XMMWORD PTR [r15+rdi*8]
   307d7:	c4 c1 69 54 54 ff 10 	vandpd xmm2,xmm2,XMMWORD PTR [r15+rdi*8+0x10]
   307de:	c5 fb 5c c3          	vsubsd xmm0,xmm0,xmm3
   307e2:	c5 e1 15 db          	vunpckhpd xmm3,xmm3,xmm3
   307e6:	48 83 c0 04          	add    rax,0x4
   307ea:	c5 fb 5c c3          	vsubsd xmm0,xmm0,xmm3
   307ee:	c5 fb 5c c2          	vsubsd xmm0,xmm0,xmm2
   307f2:	c5 e9 15 d2          	vunpckhpd xmm2,xmm2,xmm2
   307f6:	c5 fb 5c c2          	vsubsd xmm0,xmm0,xmm2
   307fa:	39 c1                	cmp    ecx,eax
   307fc:	7f 92                	jg     30790 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x110>
   307fe:	89 c8                	mov    eax,ecx
   30800:	2b 44 24 04          	sub    eax,DWORD PTR [rsp+0x4]
   30804:	c4 81 7b 5e 04 41    	vdivsd xmm0,xmm0,QWORD PTR [r9+r8*2]
   3080a:	83 f8 01             	cmp    eax,0x1
   3080d:	74 71                	je     30880 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x200>
   3080f:	90                   	nop
   30810:	c5 fb 59 54 d5 00    	vmulsd xmm2,xmm0,QWORD PTR [rbp+rdx*8+0x0]
   30816:	48 63 04 93          	movsxd rax,DWORD PTR [rbx+rdx*4]
   3081a:	48 89 d7             	mov    rdi,rdx
   3081d:	c4 c1 7b 10 0c c4    	vmovsd xmm1,QWORD PTR [r12+rax*8]
   30823:	c5 f3 5c ca          	vsubsd xmm1,xmm1,xmm2
   30827:	c4 c1 7b 11 0c c4    	vmovsd QWORD PTR [r12+rax*8],xmm1
   3082d:	c5 fb 59 54 d5 08    	vmulsd xmm2,xmm0,QWORD PTR [rbp+rdx*8+0x8]
   30833:	48 63 44 93 04       	movsxd rax,DWORD PTR [rbx+rdx*4+0x4]
   30838:	48 83 c2 02          	add    rdx,0x2
   3083c:	c4 c1 7b 10 0c c4    	vmovsd xmm1,QWORD PTR [r12+rax*8]
   30842:	c5 f3 5c ca          	vsubsd xmm1,xmm1,xmm2
   30846:	c4 c1 7b 11 0c c4    	vmovsd QWORD PTR [r12+rax*8],xmm1
   3084c:	89 c8                	mov    eax,ecx
   3084e:	29 d0                	sub    eax,edx
   30850:	83 f8 01             	cmp    eax,0x1
   30853:	7f bb                	jg     30810 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x190>
   30855:	83 c7 02             	add    edi,0x2
   30858:	39 f9                	cmp    ecx,edi
   3085a:	7e 46                	jle    308a2 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x222>
   3085c:	48 63 f7             	movsxd rsi,edi
   3085f:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   3086a:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   30875:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   30880:	c5 fb 59 54 f5 00    	vmulsd xmm2,xmm0,QWORD PTR [rbp+rsi*8+0x0]
   30886:	48 63 04 b3          	movsxd rax,DWORD PTR [rbx+rsi*4]
   3088a:	48 83 c6 01          	add    rsi,0x1
   3088e:	c4 c1 7b 10 0c c4    	vmovsd xmm1,QWORD PTR [r12+rax*8]
   30894:	c5 f3 5c ca          	vsubsd xmm1,xmm1,xmm2
   30898:	c4 c1 7b 11 0c c4    	vmovsd QWORD PTR [r12+rax*8],xmm1
   3089e:	39 f1                	cmp    ecx,esi
   308a0:	7f de                	jg     30880 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x200>
   308a2:	c4 81 7b 11 04 46    	vmovsd QWORD PTR [r14+r8*2],xmm0
   308a8:	49 83 c0 04          	add    r8,0x4
   308ac:	4d 39 d8             	cmp    r8,r11
   308af:	0f 85 ab fe ff ff    	jne    30760 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xe0>
   308b5:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
   308ba:	8b 40 18             	mov    eax,DWORD PTR [rax+0x18]
   308bd:	48 83 ec 08          	sub    rsp,0x8
   308c1:	49 89 e8             	mov    r8,rbp
   308c4:	48 89 d9             	mov    rcx,rbx
   308c7:	4c 89 e6             	mov    rsi,r12
   308ca:	8b 7c 24 3c          	mov    edi,DWORD PTR [rsp+0x3c]
   308ce:	57                   	push   rdi
   308cf:	8b 7c 24 48          	mov    edi,DWORD PTR [rsp+0x48]
   308d3:	57                   	push   rdi
   308d4:	4c 89 f7             	mov    rdi,r14
   308d7:	50                   	push   rax
   308d8:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   308dd:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
   308e2:	e8 d9 b6 ff ff       	call   2bfc0 <gsExperiment::optimizedTerminalRowsIsolated(double*, double*, int const*, int const*, double const*, double const*, int, int, int)>
   308e7:	83 44 24 50 01       	add    DWORD PTR [rsp+0x50],0x1
   308ec:	8b 44 24 50          	mov    eax,DWORD PTR [rsp+0x50]
   308f0:	48 83 c4 20          	add    rsp,0x20
   308f4:	39 44 24 3c          	cmp    DWORD PTR [rsp+0x3c],eax
   308f8:	0f 85 12 fe ff ff    	jne    30710 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x90>
   308fe:	48 83 c4 48          	add    rsp,0x48
   30902:	5b                   	pop    rbx
   30903:	5d                   	pop    rbp
   30904:	41 5c                	pop    r12
   30906:	41 5d                	pop    r13
   30908:	41 5e                	pop    r14
   3090a:	41 5f                	pop    r15
   3090c:	c3                   	ret
   3090d:	0f 1f 00             	nop    DWORD PTR [rax]
   30910:	c4 81 7b 5e 04 41    	vdivsd xmm0,xmm0,QWORD PTR [r9+r8*2]
   30916:	c4 81 7b 11 04 46    	vmovsd QWORD PTR [r14+r8*2],xmm0
   3091c:	49 83 c0 04          	add    r8,0x4
   30920:	4d 39 d8             	cmp    r8,r11
   30923:	0f 85 37 fe ff ff    	jne    30760 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xe0>
   30929:	eb 8a                	jmp    308b5 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x235>
   3092b:	0f 85 fb fd ff ff    	jne    3072c <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xac>
   30931:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   30936:	c5 fb 10 00          	vmovsd xmm0,QWORD PTR [rax]
   3093a:	c4 c1 7b 11 04 24    	vmovsd QWORD PTR [r12],xmm0
   30940:	e9 e7 fd ff ff       	jmp    3072c <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xac>
   30945:	c3                   	ret
   30946:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   30950:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   3095a:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   30964:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   3096e:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   30978:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]

; void gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&) [0x30980, 0x30c90)
   30980:	f3 0f 1e fa          	endbr64
   30984:	85 c9                	test   ecx,ecx
   30986:	0f 8e f7 02 00 00    	jle    30c83 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x303>
   3098c:	41 57                	push   r15
   3098e:	4c 89 c0             	mov    rax,r8
   30991:	49 89 d0             	mov    r8,rdx
   30994:	48 89 f2             	mov    rdx,rsi
   30997:	41 56                	push   r14
   30999:	45 31 f6             	xor    r14d,r14d
   3099c:	41 55                	push   r13
   3099e:	41 54                	push   r12
   309a0:	55                   	push   rbp
   309a1:	53                   	push   rbx
   309a2:	48 83 ec 48          	sub    rsp,0x48
   309a6:	4c 8b 6e 20          	mov    r13,QWORD PTR [rsi+0x20]
   309aa:	8b 36                	mov    esi,DWORD PTR [rsi]
   309ac:	4c 8b 52 38          	mov    r10,QWORD PTR [rdx+0x38]
   309b0:	4c 8b 4a 50          	mov    r9,QWORD PTR [rdx+0x50]
   309b4:	89 4c 24 3c          	mov    DWORD PTR [rsp+0x3c],ecx
   309b8:	48 8b 4a 28          	mov    rcx,QWORD PTR [rdx+0x28]
   309bc:	4c 8b 62 68          	mov    r12,QWORD PTR [rdx+0x68]
   309c0:	48 63 d6             	movsxd rdx,esi
   309c3:	89 74 24 38          	mov    DWORD PTR [rsp+0x38],esi
   309c7:	49 8b 18             	mov    rbx,QWORD PTR [r8]
   309ca:	48 8b 2f             	mov    rbp,QWORD PTR [rdi]
   309cd:	4c 89 4c 24 08       	mov    QWORD PTR [rsp+0x8],r9
   309d2:	48 8d 3c d5 00 00 00 00 	lea    rdi,[rdx*8+0x0]
   309da:	4c 29 e9             	sub    rcx,r13
   309dd:	48 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],rdi
   309e2:	48 c1 f9 02          	sar    rcx,0x2
   309e6:	c7 44 24 30 00 00 00 00 	mov    DWORD PTR [rsp+0x30],0x0
   309ee:	89 4c 24 34          	mov    DWORD PTR [rsp+0x34],ecx
   309f2:	4c 89 54 24 10       	mov    QWORD PTR [rsp+0x10],r10
   309f7:	48 89 44 24 18       	mov    QWORD PTR [rsp+0x18],rax
   309fc:	48 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],rbx
   30a01:	48 8b 18             	mov    rbx,QWORD PTR [rax]
   30a04:	90                   	nop
   30a05:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   30a10:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
   30a15:	48 83 fa 08          	cmp    rdx,0x8
   30a19:	0f 8e 4c 02 00 00    	jle    30c6b <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x2eb>
   30a1f:	48 8b 74 24 28       	mov    rsi,QWORD PTR [rsp+0x28]
   30a24:	48 89 df             	mov    rdi,rbx
   30a27:	e8 74 51 fd ff       	call   5ba0 <memmove@plt>
   30a2c:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
   30a31:	4c 8d 3d 48 4f 04 00 	lea    r15,[rip+0x44f48]        # 75980 <gsExperiment::overlappingMasks>
   30a38:	48 63 40 18          	movsxd rax,DWORD PTR [rax+0x18]
   30a3c:	85 c0                	test   eax,eax
   30a3e:	0f 8e b8 01 00 00    	jle    30bfc <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x27c>
   30a44:	4c 8b 4c 24 08       	mov    r9,QWORD PTR [rsp+0x8]
   30a49:	4c 8b 54 24 10       	mov    r10,QWORD PTR [rsp+0x10]
   30a4e:	4c 8d 04 85 00 00 00 00 	lea    r8,[rax*4+0x0]
   30a56:	31 ff                	xor    edi,edi
   30a58:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   30a60:	41 8b 34 3a          	mov    esi,DWORD PTR [r10+rdi*1]
   30a64:	41 8b 44 3a 04       	mov    eax,DWORD PTR [r10+rdi*1+0x4]
   30a69:	c5 fb 10 04 7b       	vmovsd xmm0,QWORD PTR [rbx+rdi*2]
   30a6e:	39 f0                	cmp    eax,esi
   30a70:	0f 8e da 01 00 00    	jle    30c50 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x2d0>
   30a76:	48 63 d6             	movsxd rdx,esi
   30a79:	48 89 d1             	mov    rcx,rdx
   30a7c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   30a80:	4d 63 5c 8d 00       	movsxd r11,DWORD PTR [r13+rcx*4+0x0]
   30a85:	c4 a1 7b 10 54 dd 00 	vmovsd xmm2,QWORD PTR [rbp+r11*8+0x0]
   30a8c:	4d 63 5c 8d 04       	movsxd r11,DWORD PTR [r13+rcx*4+0x4]
   30a91:	c4 a1 69 16 54 dd 00 	vmovhpd xmm2,xmm2,QWORD PTR [rbp+r11*8+0x0]
   30a98:	4d 63 5c 8d 08       	movsxd r11,DWORD PTR [r13+rcx*4+0x8]
   30a9d:	c4 a1 7b 10 4c dd 00 	vmovsd xmm1,QWORD PTR [rbp+r11*8+0x0]
   30aa4:	4d 63 5c 8d 0c       	movsxd r11,DWORD PTR [r13+rcx*4+0xc]
   30aa9:	c4 a1 71 16 4c dd 00 	vmovhpd xmm1,xmm1,QWORD PTR [rbp+r11*8+0x0]
   30ab0:	c4 c1 69 59 14 cc    	vmulpd xmm2,xmm2,XMMWORD PTR [r12+rcx*8]
   30ab6:	c4 c1 71 59 4c cc 10 	vmulpd xmm1,xmm1,XMMWORD PTR [r12+rcx*8+0x10]
   30abd:	67 44 8d 59 04       	lea    r11d,[ecx+0x4]
   30ac2:	41 29 c3             	sub    r11d,eax
   30ac5:	45 0f 48 de          	cmovs  r11d,r14d
   30ac9:	c4 81 69 54 14 df    	vandpd xmm2,xmm2,XMMWORD PTR [r15+r11*8]
   30acf:	c4 81 71 54 4c df 10 	vandpd xmm1,xmm1,XMMWORD PTR [r15+r11*8+0x10]
   30ad6:	c5 fb 5c c2          	vsubsd xmm0,xmm0,xmm2
   30ada:	c5 e9 15 d2          	vunpckhpd xmm2,xmm2,xmm2
   30ade:	48 83 c1 04          	add    rcx,0x4
   30ae2:	c5 fb 5c c2          	vsubsd xmm0,xmm0,xmm2
   30ae6:	c5 fb 5c c1          	vsubsd xmm0,xmm0,xmm1
   30aea:	c5 f1 15 c9          	vunpckhpd xmm1,xmm1,xmm1
   30aee:	c5 fb 5c c1          	vsubsd xmm0,xmm0,xmm1
   30af2:	39 c8                	cmp    eax,ecx
   30af4:	7f 8a                	jg     30a80 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x100>
   30af6:	89 c1                	mov    ecx,eax
   30af8:	c4 c1 7b 5e 04 79    	vdivsd xmm0,xmm0,QWORD PTR [r9+rdi*2]
   30afe:	29 f1                	sub    ecx,esi
   30b00:	83 f9 03             	cmp    ecx,0x3
   30b03:	0f 8e b7 00 00 00    	jle    30bc0 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x240>
   30b09:	49 8d 4c 95 00       	lea    rcx,[r13+rdx*4+0x0]
   30b0e:	49 8d 14 d4          	lea    rdx,[r12+rdx*8]
   30b12:	0f 1f 00             	nop    DWORD PTR [rax]
   30b15:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   30b20:	c5 fb 59 12          	vmulsd xmm2,xmm0,QWORD PTR [rdx]
   30b24:	4c 63 19             	movsxd r11,DWORD PTR [rcx]
   30b27:	83 c6 04             	add    esi,0x4
   30b2a:	48 83 c1 10          	add    rcx,0x10
   30b2e:	48 83 c2 20          	add    rdx,0x20
   30b32:	c4 a1 7b 10 0c db    	vmovsd xmm1,QWORD PTR [rbx+r11*8]
   30b38:	c5 f3 5c ca          	vsubsd xmm1,xmm1,xmm2
   30b3c:	c4 a1 7b 11 0c db    	vmovsd QWORD PTR [rbx+r11*8],xmm1
   30b42:	c5 fb 59 52 e8       	vmulsd xmm2,xmm0,QWORD PTR [rdx-0x18]
   30b47:	4c 63 59 f4          	movsxd r11,DWORD PTR [rcx-0xc]
   30b4b:	c4 a1 7b 10 0c db    	vmovsd xmm1,QWORD PTR [rbx+r11*8]
   30b51:	c5 f3 5c ca          	vsubsd xmm1,xmm1,xmm2
   30b55:	c4 a1 7b 11 0c db    	vmovsd QWORD PTR [rbx+r11*8],xmm1
   30b5b:	c5 fb 59 52 f0       	vmulsd xmm2,xmm0,QWORD PTR [rdx-0x10]
   30b60:	4c 63 59 f8          	movsxd r11,DWORD PTR [rcx-0x8]
   30b64:	c4 a1 7b 10 0c db    	vmovsd xmm1,QWORD PTR [rbx+r11*8]
   30b6a:	c5 f3 5c ca          	vsubsd xmm1,xmm1,xmm2
   30b6e:	c4 a1 7b 11 0c db    	vmovsd QWORD PTR [rbx+r11*8],xmm1
   30b74:	c5 fb 59 52 f8       	vmulsd xmm2,xmm0,QWORD PTR [rdx-0x8]
   30b79:	4c 63 59 fc          	movsxd r11,DWORD PTR [rcx-0x4]
   30b7d:	c4 a1 7b 10 0c db    	vmovsd xmm1,QWORD PTR [rbx+r11*8]
   30b83:	c5 f3 5c ca          	vsubsd xmm1,xmm1,xmm2
   30b87:	c4 a1 7b 11 0c db    	vmovsd QWORD PTR [rbx+r11*8],xmm1
   30b8d:	41 89 c3             	mov    r11d,eax
   30b90:	41 29 f3             	sub    r11d,esi
   30b93:	41 83 fb 03          	cmp    r11d,0x3
   30b97:	7f 87                	jg     30b20 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x1a0>
   30b99:	39 f0                	cmp    eax,esi
   30b9b:	7e 44                	jle    30be1 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x261>
   30b9d:	48 63 d6             	movsxd rdx,esi
   30ba0:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   30baa:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   30bb5:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   30bc0:	c4 c1 7b 59 14 d4    	vmulsd xmm2,xmm0,QWORD PTR [r12+rdx*8]
   30bc6:	49 63 4c 95 00       	movsxd rcx,DWORD PTR [r13+rdx*4+0x0]
   30bcb:	48 83 c2 01          	add    rdx,0x1
   30bcf:	c5 fb 10 0c cb       	vmovsd xmm1,QWORD PTR [rbx+rcx*8]
   30bd4:	c5 f3 5c ca          	vsubsd xmm1,xmm1,xmm2
   30bd8:	c5 fb 11 0c cb       	vmovsd QWORD PTR [rbx+rcx*8],xmm1
   30bdd:	39 d0                	cmp    eax,edx
   30bdf:	7f df                	jg     30bc0 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x240>
   30be1:	c5 fb 11 44 7d 00    	vmovsd QWORD PTR [rbp+rdi*2+0x0],xmm0
   30be7:	48 83 c7 04          	add    rdi,0x4
   30beb:	49 39 f8             	cmp    r8,rdi
   30bee:	0f 85 6c fe ff ff    	jne    30a60 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xe0>
   30bf4:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
   30bf9:	8b 40 18             	mov    eax,DWORD PTR [rax+0x18]
   30bfc:	48 83 ec 08          	sub    rsp,0x8
   30c00:	4d 89 e0             	mov    r8,r12
   30c03:	4c 89 e9             	mov    rcx,r13
   30c06:	48 89 de             	mov    rsi,rbx
   30c09:	8b 7c 24 3c          	mov    edi,DWORD PTR [rsp+0x3c]
   30c0d:	57                   	push   rdi
   30c0e:	8b 7c 24 48          	mov    edi,DWORD PTR [rsp+0x48]
   30c12:	57                   	push   rdi
   30c13:	48 89 ef             	mov    rdi,rbp
   30c16:	50                   	push   rax
   30c17:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   30c1c:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
   30c21:	e8 9a b3 ff ff       	call   2bfc0 <gsExperiment::optimizedTerminalRowsIsolated(double*, double*, int const*, int const*, double const*, double const*, int, int, int)>
   30c26:	83 44 24 50 01       	add    DWORD PTR [rsp+0x50],0x1
   30c2b:	8b 44 24 50          	mov    eax,DWORD PTR [rsp+0x50]
   30c2f:	48 83 c4 20          	add    rsp,0x20
   30c33:	39 44 24 3c          	cmp    DWORD PTR [rsp+0x3c],eax
   30c37:	0f 85 d3 fd ff ff    	jne    30a10 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x90>
   30c3d:	48 83 c4 48          	add    rsp,0x48
   30c41:	5b                   	pop    rbx
   30c42:	5d                   	pop    rbp
   30c43:	41 5c                	pop    r12
   30c45:	41 5d                	pop    r13
   30c47:	41 5e                	pop    r14
   30c49:	41 5f                	pop    r15
   30c4b:	c3                   	ret
   30c4c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   30c50:	c4 c1 7b 5e 04 79    	vdivsd xmm0,xmm0,QWORD PTR [r9+rdi*2]
   30c56:	c5 fb 11 44 7d 00    	vmovsd QWORD PTR [rbp+rdi*2+0x0],xmm0
   30c5c:	48 83 c7 04          	add    rdi,0x4
   30c60:	49 39 f8             	cmp    r8,rdi
   30c63:	0f 85 f7 fd ff ff    	jne    30a60 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xe0>
   30c69:	eb 89                	jmp    30bf4 <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x274>
   30c6b:	0f 85 bb fd ff ff    	jne    30a2c <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xac>
   30c71:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   30c76:	c5 fb 10 00          	vmovsd xmm0,QWORD PTR [rax]
   30c7a:	c5 fb 11 03          	vmovsd QWORD PTR [rbx],xmm0
   30c7e:	e9 a9 fd ff ff       	jmp    30a2c <void gsExperiment::optimizedMinimal4M64dScatterUnrolled<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xac>
   30c83:	c3                   	ret
   30c84:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   30c8e:	66 90                	xchg   ax,ax

; void gsExperiment::optimizedMinimal4M64dScatterAssembly<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&) [0x30c90, 0x30ef0)
   30c90:	f3 0f 1e fa          	endbr64
   30c94:	85 c9                	test   ecx,ecx
   30c96:	0f 8e 53 02 00 00    	jle    30eef <void gsExperiment::optimizedMinimal4M64dScatterAssembly<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x25f>
   30c9c:	41 57                	push   r15
   30c9e:	4c 89 c0             	mov    rax,r8
   30ca1:	49 89 d0             	mov    r8,rdx
   30ca4:	48 89 f2             	mov    rdx,rsi
   30ca7:	41 56                	push   r14
   30ca9:	41 55                	push   r13
   30cab:	41 54                	push   r12
   30cad:	55                   	push   rbp
   30cae:	31 ed                	xor    ebp,ebp
   30cb0:	53                   	push   rbx
   30cb1:	48 83 ec 48          	sub    rsp,0x48
   30cb5:	44 8b 1e             	mov    r11d,DWORD PTR [rsi]
   30cb8:	4c 8b 62 68          	mov    r12,QWORD PTR [rdx+0x68]
   30cbc:	4c 8b 6a 50          	mov    r13,QWORD PTR [rdx+0x50]
   30cc0:	4c 8b 52 38          	mov    r10,QWORD PTR [rdx+0x38]
   30cc4:	89 4c 24 3c          	mov    DWORD PTR [rsp+0x3c],ecx
   30cc8:	48 8b 4e 20          	mov    rcx,QWORD PTR [rsi+0x20]
   30ccc:	48 8b 76 28          	mov    rsi,QWORD PTR [rsi+0x28]
   30cd0:	49 63 d3             	movsxd rdx,r11d
   30cd3:	44 89 5c 24 38       	mov    DWORD PTR [rsp+0x38],r11d
   30cd8:	48 8b 1f             	mov    rbx,QWORD PTR [rdi]
   30cdb:	48 8d 3c d5 00 00 00 00 	lea    rdi,[rdx*8+0x0]
   30ce3:	4c 89 54 24 10       	mov    QWORD PTR [rsp+0x10],r10
   30ce8:	48 29 ce             	sub    rsi,rcx
   30ceb:	48 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],rdi
   30cf0:	4c 8b 30             	mov    r14,QWORD PTR [rax]
   30cf3:	48 c1 fe 02          	sar    rsi,0x2
   30cf7:	c7 44 24 30 00 00 00 00 	mov    DWORD PTR [rsp+0x30],0x0
   30cff:	89 74 24 34          	mov    DWORD PTR [rsp+0x34],esi
   30d03:	49 8b 30             	mov    rsi,QWORD PTR [r8]
   30d06:	48 89 44 24 18       	mov    QWORD PTR [rsp+0x18],rax
   30d0b:	48 89 74 24 28       	mov    QWORD PTR [rsp+0x28],rsi
   30d10:	4c 89 6c 24 08       	mov    QWORD PTR [rsp+0x8],r13
   30d15:	4d 89 e5             	mov    r13,r12
   30d18:	49 89 dc             	mov    r12,rbx
   30d1b:	48 89 cb             	mov    rbx,rcx
   30d1e:	66 90                	xchg   ax,ax
   30d20:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
   30d25:	48 83 fa 08          	cmp    rdx,0x8
   30d29:	0f 8e a7 01 00 00    	jle    30ed6 <void gsExperiment::optimizedMinimal4M64dScatterAssembly<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x246>
   30d2f:	48 8b 74 24 28       	mov    rsi,QWORD PTR [rsp+0x28]
   30d34:	4c 89 f7             	mov    rdi,r14
   30d37:	e8 64 4e fd ff       	call   5ba0 <memmove@plt>
   30d3c:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
   30d41:	4c 8d 3d 38 4c 04 00 	lea    r15,[rip+0x44c38]        # 75980 <gsExperiment::overlappingMasks>
   30d48:	48 63 40 18          	movsxd rax,DWORD PTR [rax+0x18]
   30d4c:	85 c0                	test   eax,eax
   30d4e:	0f 8e 32 01 00 00    	jle    30e86 <void gsExperiment::optimizedMinimal4M64dScatterAssembly<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x1f6>
   30d54:	4c 8b 4c 24 08       	mov    r9,QWORD PTR [rsp+0x8]
   30d59:	4c 8b 54 24 10       	mov    r10,QWORD PTR [rsp+0x10]
   30d5e:	48 8d 3c 85 00 00 00 00 	lea    rdi,[rax*4+0x0]
   30d66:	31 f6                	xor    esi,esi
   30d68:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   30d70:	41 8b 0c 32          	mov    ecx,DWORD PTR [r10+rsi*1]
   30d74:	41 8b 54 32 04       	mov    edx,DWORD PTR [r10+rsi*1+0x4]
   30d79:	c4 c1 7b 10 14 76    	vmovsd xmm2,QWORD PTR [r14+rsi*2]
   30d7f:	39 ca                	cmp    edx,ecx
   30d81:	7e 7f                	jle    30e02 <void gsExperiment::optimizedMinimal4M64dScatterAssembly<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x172>
   30d83:	48 63 c1             	movsxd rax,ecx
   30d86:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   30d90:	4c 63 04 83          	movsxd r8,DWORD PTR [rbx+rax*4]
   30d94:	c4 81 7b 10 0c c4    	vmovsd xmm1,QWORD PTR [r12+r8*8]
   30d9a:	4c 63 44 83 04       	movsxd r8,DWORD PTR [rbx+rax*4+0x4]
   30d9f:	c4 81 71 16 0c c4    	vmovhpd xmm1,xmm1,QWORD PTR [r12+r8*8]
   30da5:	4c 63 44 83 08       	movsxd r8,DWORD PTR [rbx+rax*4+0x8]
   30daa:	c4 81 7b 10 04 c4    	vmovsd xmm0,QWORD PTR [r12+r8*8]
   30db0:	4c 63 44 83 0c       	movsxd r8,DWORD PTR [rbx+rax*4+0xc]
   30db5:	c4 81 79 16 04 c4    	vmovhpd xmm0,xmm0,QWORD PTR [r12+r8*8]
   30dbb:	c4 c1 71 59 4c c5 00 	vmulpd xmm1,xmm1,XMMWORD PTR [r13+rax*8+0x0]
   30dc2:	c4 c1 79 59 44 c5 10 	vmulpd xmm0,xmm0,XMMWORD PTR [r13+rax*8+0x10]
   30dc9:	67 44 8d 40 04       	lea    r8d,[eax+0x4]
   30dce:	41 29 d0             	sub    r8d,edx
   30dd1:	44 0f 48 c5          	cmovs  r8d,ebp
   30dd5:	c4 81 71 54 0c c7    	vandpd xmm1,xmm1,XMMWORD PTR [r15+r8*8]
   30ddb:	c4 81 79 54 44 c7 10 	vandpd xmm0,xmm0,XMMWORD PTR [r15+r8*8+0x10]
   30de2:	c5 eb 5c d1          	vsubsd xmm2,xmm2,xmm1
   30de6:	c5 f1 15 c9          	vunpckhpd xmm1,xmm1,xmm1
   30dea:	48 83 c0 04          	add    rax,0x4
   30dee:	c5 eb 5c d1          	vsubsd xmm2,xmm2,xmm1
   30df2:	c5 eb 5c d0          	vsubsd xmm2,xmm2,xmm0
   30df6:	c5 f9 15 c0          	vunpckhpd xmm0,xmm0,xmm0
   30dfa:	c5 eb 5c d0          	vsubsd xmm2,xmm2,xmm0
   30dfe:	39 c2                	cmp    edx,eax
   30e00:	7f 8e                	jg     30d90 <void gsExperiment::optimizedMinimal4M64dScatterAssembly<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x100>
   30e02:	c4 c1 6b 5e 14 71    	vdivsd xmm2,xmm2,QWORD PTR [r9+rsi*2]
   30e08:	67 8d 42 ff          	lea    eax,[edx-0x1]
   30e0c:	39 c1                	cmp    ecx,eax
   30e0e:	7d 3e                	jge    30e4e <void gsExperiment::optimizedMinimal4M64dScatterAssembly<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x1be>
   30e10:	c4 c1 6b 59 44 cd 00 	vmulsd xmm0,xmm2,QWORD PTR [r13+rcx*8+0x0]
   30e17:	4c 63 04 8b          	movsxd r8,DWORD PTR [rbx+rcx*4]
   30e1b:	c4 81 7b 10 0c c6    	vmovsd xmm1,QWORD PTR [r14+r8*8]
   30e21:	c5 f3 5c c8          	vsubsd xmm1,xmm1,xmm0
   30e25:	c4 81 7b 11 0c c6    	vmovsd QWORD PTR [r14+r8*8],xmm1
   30e2b:	c4 c1 6b 59 44 cd 08 	vmulsd xmm0,xmm2,QWORD PTR [r13+rcx*8+0x8]
   30e32:	4c 63 44 8b 04       	movsxd r8,DWORD PTR [rbx+rcx*4+0x4]
   30e37:	c4 81 7b 10 0c c6    	vmovsd xmm1,QWORD PTR [r14+r8*8]
   30e3d:	c5 f3 5c c8          	vsubsd xmm1,xmm1,xmm0
   30e41:	c4 81 7b 11 0c c6    	vmovsd QWORD PTR [r14+r8*8],xmm1
   30e47:	83 c1 02             	add    ecx,0x2
   30e4a:	39 c1                	cmp    ecx,eax
   30e4c:	7c c2                	jl     30e10 <void gsExperiment::optimizedMinimal4M64dScatterAssembly<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x180>
   30e4e:	75 1b                	jne    30e6b <void gsExperiment::optimizedMinimal4M64dScatterAssembly<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x1db>
   30e50:	c4 c1 6b 59 44 cd 00 	vmulsd xmm0,xmm2,QWORD PTR [r13+rcx*8+0x0]
   30e57:	4c 63 04 8b          	movsxd r8,DWORD PTR [rbx+rcx*4]
   30e5b:	c4 81 7b 10 0c c6    	vmovsd xmm1,QWORD PTR [r14+r8*8]
   30e61:	c5 f3 5c c8          	vsubsd xmm1,xmm1,xmm0
   30e65:	c4 81 7b 11 0c c6    	vmovsd QWORD PTR [r14+r8*8],xmm1
   30e6b:	c4 c1 7b 11 14 74    	vmovsd QWORD PTR [r12+rsi*2],xmm2
   30e71:	48 83 c6 04          	add    rsi,0x4
   30e75:	48 39 f7             	cmp    rdi,rsi
   30e78:	0f 85 f2 fe ff ff    	jne    30d70 <void gsExperiment::optimizedMinimal4M64dScatterAssembly<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xe0>
   30e7e:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
   30e83:	8b 40 18             	mov    eax,DWORD PTR [rax+0x18]
   30e86:	48 83 ec 08          	sub    rsp,0x8
   30e8a:	4d 89 e8             	mov    r8,r13
   30e8d:	48 89 d9             	mov    rcx,rbx
   30e90:	4c 89 f6             	mov    rsi,r14
   30e93:	8b 7c 24 3c          	mov    edi,DWORD PTR [rsp+0x3c]
   30e97:	57                   	push   rdi
   30e98:	8b 7c 24 48          	mov    edi,DWORD PTR [rsp+0x48]
   30e9c:	57                   	push   rdi
   30e9d:	4c 89 e7             	mov    rdi,r12
   30ea0:	50                   	push   rax
   30ea1:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   30ea6:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
   30eab:	e8 10 b1 ff ff       	call   2bfc0 <gsExperiment::optimizedTerminalRowsIsolated(double*, double*, int const*, int const*, double const*, double const*, int, int, int)>
   30eb0:	83 44 24 50 01       	add    DWORD PTR [rsp+0x50],0x1
   30eb5:	8b 44 24 50          	mov    eax,DWORD PTR [rsp+0x50]
   30eb9:	48 83 c4 20          	add    rsp,0x20
   30ebd:	39 44 24 3c          	cmp    DWORD PTR [rsp+0x3c],eax
   30ec1:	0f 85 59 fe ff ff    	jne    30d20 <void gsExperiment::optimizedMinimal4M64dScatterAssembly<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x90>
   30ec7:	48 83 c4 48          	add    rsp,0x48
   30ecb:	5b                   	pop    rbx
   30ecc:	5d                   	pop    rbp
   30ecd:	41 5c                	pop    r12
   30ecf:	41 5d                	pop    r13
   30ed1:	41 5e                	pop    r14
   30ed3:	41 5f                	pop    r15
   30ed5:	c3                   	ret
   30ed6:	0f 85 60 fe ff ff    	jne    30d3c <void gsExperiment::optimizedMinimal4M64dScatterAssembly<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xac>
   30edc:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   30ee1:	c5 fb 10 00          	vmovsd xmm0,QWORD PTR [rax]
   30ee5:	c4 c1 7b 11 06       	vmovsd QWORD PTR [r14],xmm0
   30eea:	e9 4d fe ff ff       	jmp    30d3c <void gsExperiment::optimizedMinimal4M64dScatterAssembly<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xac>
   30eef:	c3                   	ret

; void gsExperiment::optimizedMinimal4M64dScatterAssembly<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&) [0x30ef0, 0x33600)
   30ef0:	f3 0f 1e fa          	endbr64
   30ef4:	85 c9                	test   ecx,ecx
   30ef6:	0f 8e d3 02 00 00    	jle    311cf <void gsExperiment::optimizedMinimal4M64dScatterAssembly<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x2df>
   30efc:	41 57                	push   r15
   30efe:	4c 89 c0             	mov    rax,r8
   30f01:	49 89 d0             	mov    r8,rdx
   30f04:	48 89 f2             	mov    rdx,rsi
   30f07:	41 56                	push   r14
   30f09:	41 55                	push   r13
   30f0b:	41 54                	push   r12
   30f0d:	55                   	push   rbp
   30f0e:	31 ed                	xor    ebp,ebp
   30f10:	53                   	push   rbx
   30f11:	48 83 ec 48          	sub    rsp,0x48
   30f15:	44 8b 1e             	mov    r11d,DWORD PTR [rsi]
   30f18:	4c 8b 62 68          	mov    r12,QWORD PTR [rdx+0x68]
   30f1c:	4c 8b 6a 50          	mov    r13,QWORD PTR [rdx+0x50]
   30f20:	4c 8b 52 38          	mov    r10,QWORD PTR [rdx+0x38]
   30f24:	89 4c 24 3c          	mov    DWORD PTR [rsp+0x3c],ecx
   30f28:	48 8b 4e 20          	mov    rcx,QWORD PTR [rsi+0x20]
   30f2c:	48 8b 76 28          	mov    rsi,QWORD PTR [rsi+0x28]
   30f30:	49 63 d3             	movsxd rdx,r11d
   30f33:	44 89 5c 24 38       	mov    DWORD PTR [rsp+0x38],r11d
   30f38:	48 8b 1f             	mov    rbx,QWORD PTR [rdi]
   30f3b:	48 8d 3c d5 00 00 00 00 	lea    rdi,[rdx*8+0x0]
   30f43:	4c 89 54 24 10       	mov    QWORD PTR [rsp+0x10],r10
   30f48:	48 29 ce             	sub    rsi,rcx
   30f4b:	48 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],rdi
   30f50:	4c 8b 30             	mov    r14,QWORD PTR [rax]
   30f53:	48 c1 fe 02          	sar    rsi,0x2
   30f57:	c7 44 24 30 00 00 00 00 	mov    DWORD PTR [rsp+0x30],0x0
   30f5f:	89 74 24 34          	mov    DWORD PTR [rsp+0x34],esi
   30f63:	49 8b 30             	mov    rsi,QWORD PTR [r8]
   30f66:	48 89 44 24 18       	mov    QWORD PTR [rsp+0x18],rax
   30f6b:	48 89 74 24 28       	mov    QWORD PTR [rsp+0x28],rsi
   30f70:	4c 89 6c 24 08       	mov    QWORD PTR [rsp+0x8],r13
   30f75:	4d 89 e5             	mov    r13,r12
   30f78:	49 89 dc             	mov    r12,rbx
   30f7b:	48 89 cb             	mov    rbx,rcx
   30f7e:	66 90                	xchg   ax,ax
   30f80:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
   30f85:	48 83 fa 08          	cmp    rdx,0x8
   30f89:	0f 8e 27 02 00 00    	jle    311b6 <void gsExperiment::optimizedMinimal4M64dScatterAssembly<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x2c6>
   30f8f:	48 8b 74 24 28       	mov    rsi,QWORD PTR [rsp+0x28]
   30f94:	4c 89 f7             	mov    rdi,r14
   30f97:	e8 04 4c fd ff       	call   5ba0 <memmove@plt>
   30f9c:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
   30fa1:	4c 8d 3d d8 49 04 00 	lea    r15,[rip+0x449d8]        # 75980 <gsExperiment::overlappingMasks>
   30fa8:	48 63 40 18          	movsxd rax,DWORD PTR [rax+0x18]
   30fac:	85 c0                	test   eax,eax
   30fae:	0f 8e b2 01 00 00    	jle    31166 <void gsExperiment::optimizedMinimal4M64dScatterAssembly<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x276>
   30fb4:	4c 8b 4c 24 08       	mov    r9,QWORD PTR [rsp+0x8]
   30fb9:	4c 8b 54 24 10       	mov    r10,QWORD PTR [rsp+0x10]
   30fbe:	48 8d 3c 85 00 00 00 00 	lea    rdi,[rax*4+0x0]
   30fc6:	31 f6                	xor    esi,esi
   30fc8:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   30fd0:	41 8b 0c 32          	mov    ecx,DWORD PTR [r10+rsi*1]
   30fd4:	41 8b 54 32 04       	mov    edx,DWORD PTR [r10+rsi*1+0x4]
   30fd9:	c4 c1 7b 10 14 76    	vmovsd xmm2,QWORD PTR [r14+rsi*2]
   30fdf:	39 ca                	cmp    edx,ecx
   30fe1:	7e 7f                	jle    31062 <void gsExperiment::optimizedMinimal4M64dScatterAssembly<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x172>
   30fe3:	48 63 c1             	movsxd rax,ecx
   30fe6:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   30ff0:	4c 63 04 83          	movsxd r8,DWORD PTR [rbx+rax*4]
   30ff4:	c4 81 7b 10 0c c4    	vmovsd xmm1,QWORD PTR [r12+r8*8]
   30ffa:	4c 63 44 83 04       	movsxd r8,DWORD PTR [rbx+rax*4+0x4]
   30fff:	c4 81 71 16 0c c4    	vmovhpd xmm1,xmm1,QWORD PTR [r12+r8*8]
   31005:	4c 63 44 83 08       	movsxd r8,DWORD PTR [rbx+rax*4+0x8]
   3100a:	c4 81 7b 10 04 c4    	vmovsd xmm0,QWORD PTR [r12+r8*8]
   31010:	4c 63 44 83 0c       	movsxd r8,DWORD PTR [rbx+rax*4+0xc]
   31015:	c4 81 79 16 04 c4    	vmovhpd xmm0,xmm0,QWORD PTR [r12+r8*8]
   3101b:	c4 c1 71 59 4c c5 00 	vmulpd xmm1,xmm1,XMMWORD PTR [r13+rax*8+0x0]
   31022:	c4 c1 79 59 44 c5 10 	vmulpd xmm0,xmm0,XMMWORD PTR [r13+rax*8+0x10]
   31029:	67 44 8d 40 04       	lea    r8d,[eax+0x4]
   3102e:	41 29 d0             	sub    r8d,edx
   31031:	44 0f 48 c5          	cmovs  r8d,ebp
   31035:	c4 81 71 54 0c c7    	vandpd xmm1,xmm1,XMMWORD PTR [r15+r8*8]
   3103b:	c4 81 79 54 44 c7 10 	vandpd xmm0,xmm0,XMMWORD PTR [r15+r8*8+0x10]
   31042:	c5 eb 5c d1          	vsubsd xmm2,xmm2,xmm1
   31046:	c5 f1 15 c9          	vunpckhpd xmm1,xmm1,xmm1
   3104a:	48 83 c0 04          	add    rax,0x4
   3104e:	c5 eb 5c d1          	vsubsd xmm2,xmm2,xmm1
   31052:	c5 eb 5c d0          	vsubsd xmm2,xmm2,xmm0
   31056:	c5 f9 15 c0          	vunpckhpd xmm0,xmm0,xmm0
   3105a:	c5 eb 5c d0          	vsubsd xmm2,xmm2,xmm0
   3105e:	39 c2                	cmp    edx,eax
   31060:	7f 8e                	jg     30ff0 <void gsExperiment::optimizedMinimal4M64dScatterAssembly<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x100>
   31062:	c4 c1 6b 5e 14 71    	vdivsd xmm2,xmm2,QWORD PTR [r9+rsi*2]
   31068:	67 8d 42 fd          	lea    eax,[edx-0x3]
   3106c:	39 c1                	cmp    ecx,eax
   3106e:	7d 76                	jge    310e6 <void gsExperiment::optimizedMinimal4M64dScatterAssembly<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x1f6>
   31070:	c4 c1 6b 59 44 cd 00 	vmulsd xmm0,xmm2,QWORD PTR [r13+rcx*8+0x0]
   31077:	4c 63 04 8b          	movsxd r8,DWORD PTR [rbx+rcx*4]
   3107b:	c4 81 7b 10 0c c6    	vmovsd xmm1,QWORD PTR [r14+r8*8]
   31081:	c5 f3 5c c8          	vsubsd xmm1,xmm1,xmm0
   31085:	c4 81 7b 11 0c c6    	vmovsd QWORD PTR [r14+r8*8],xmm1
   3108b:	c4 c1 6b 59 44 cd 08 	vmulsd xmm0,xmm2,QWORD PTR [r13+rcx*8+0x8]
   31092:	4c 63 44 8b 04       	movsxd r8,DWORD PTR [rbx+rcx*4+0x4]
   31097:	c4 81 7b 10 0c c6    	vmovsd xmm1,QWORD PTR [r14+r8*8]
   3109d:	c5 f3 5c c8          	vsubsd xmm1,xmm1,xmm0
   310a1:	c4 81 7b 11 0c c6    	vmovsd QWORD PTR [r14+r8*8],xmm1
   310a7:	c4 c1 6b 59 44 cd 10 	vmulsd xmm0,xmm2,QWORD PTR [r13+rcx*8+0x10]
   310ae:	4c 63 44 8b 08       	movsxd r8,DWORD PTR [rbx+rcx*4+0x8]
   310b3:	c4 81 7b 10 0c c6    	vmovsd xmm1,QWORD PTR [r14+r8*8]
   310b9:	c5 f3 5c c8          	vsubsd xmm1,xmm1,xmm0
   310bd:	c4 81 7b 11 0c c6    	vmovsd QWORD PTR [r14+r8*8],xmm1
   310c3:	c4 c1 6b 59 44 cd 18 	vmulsd xmm0,xmm2,QWORD PTR [r13+rcx*8+0x18]
   310ca:	4c 63 44 8b 0c       	movsxd r8,DWORD PTR [rbx+rcx*4+0xc]
   310cf:	c4 81 7b 10 0c c6    	vmovsd xmm1,QWORD PTR [r14+r8*8]
   310d5:	c5 f3 5c c8          	vsubsd xmm1,xmm1,xmm0
   310d9:	c4 81 7b 11 0c c6    	vmovsd QWORD PTR [r14+r8*8],xmm1
   310df:	83 c1 04             	add    ecx,0x4
   310e2:	39 c1                	cmp    ecx,eax
   310e4:	7c 8a                	jl     31070 <void gsExperiment::optimizedMinimal4M64dScatterAssembly<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x180>
   310e6:	29 c1                	sub    ecx,eax
   310e8:	83 f9 03             	cmp    ecx,0x3
   310eb:	74 5e                	je     3114b <void gsExperiment::optimizedMinimal4M64dScatterAssembly<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x25b>
   310ed:	83 f9 02             	cmp    ecx,0x2
   310f0:	74 3d                	je     3112f <void gsExperiment::optimizedMinimal4M64dScatterAssembly<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x23f>
   310f2:	83 f9 01             	cmp    ecx,0x1
   310f5:	74 1c                	je     31113 <void gsExperiment::optimizedMinimal4M64dScatterAssembly<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x223>
   310f7:	c4 c1 6b 59 44 d5 e8 	vmulsd xmm0,xmm2,QWORD PTR [r13+rdx*8-0x18]
   310fe:	4c 63 44 93 f4       	movsxd r8,DWORD PTR [rbx+rdx*4-0xc]
   31103:	c4 81 7b 10 0c c6    	vmovsd xmm1,QWORD PTR [r14+r8*8]
   31109:	c5 f3 5c c8          	vsubsd xmm1,xmm1,xmm0
   3110d:	c4 81 7b 11 0c c6    	vmovsd QWORD PTR [r14+r8*8],xmm1
   31113:	c4 c1 6b 59 44 d5 f0 	vmulsd xmm0,xmm2,QWORD PTR [r13+rdx*8-0x10]
   3111a:	4c 63 44 93 f8       	movsxd r8,DWORD PTR [rbx+rdx*4-0x8]
   3111f:	c4 81 7b 10 0c c6    	vmovsd xmm1,QWORD PTR [r14+r8*8]
   31125:	c5 f3 5c c8          	vsubsd xmm1,xmm1,xmm0
   31129:	c4 81 7b 11 0c c6    	vmovsd QWORD PTR [r14+r8*8],xmm1
   3112f:	c4 c1 6b 59 44 d5 f8 	vmulsd xmm0,xmm2,QWORD PTR [r13+rdx*8-0x8]
   31136:	4c 63 44 93 fc       	movsxd r8,DWORD PTR [rbx+rdx*4-0x4]
   3113b:	c4 81 7b 10 0c c6    	vmovsd xmm1,QWORD PTR [r14+r8*8]
   31141:	c5 f3 5c c8          	vsubsd xmm1,xmm1,xmm0
   31145:	c4 81 7b 11 0c c6    	vmovsd QWORD PTR [r14+r8*8],xmm1
   3114b:	c4 c1 7b 11 14 74    	vmovsd QWORD PTR [r12+rsi*2],xmm2
   31151:	48 83 c6 04          	add    rsi,0x4
   31155:	48 39 f7             	cmp    rdi,rsi
   31158:	0f 85 72 fe ff ff    	jne    30fd0 <void gsExperiment::optimizedMinimal4M64dScatterAssembly<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xe0>
   3115e:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
   31163:	8b 40 18             	mov    eax,DWORD PTR [rax+0x18]
   31166:	48 83 ec 08          	sub    rsp,0x8
   3116a:	4d 89 e8             	mov    r8,r13
   3116d:	48 89 d9             	mov    rcx,rbx
   31170:	4c 89 f6             	mov    rsi,r14
   31173:	8b 7c 24 3c          	mov    edi,DWORD PTR [rsp+0x3c]
   31177:	57                   	push   rdi
   31178:	8b 7c 24 48          	mov    edi,DWORD PTR [rsp+0x48]
   3117c:	57                   	push   rdi
   3117d:	4c 89 e7             	mov    rdi,r12
   31180:	50                   	push   rax
   31181:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   31186:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
   3118b:	e8 30 ae ff ff       	call   2bfc0 <gsExperiment::optimizedTerminalRowsIsolated(double*, double*, int const*, int const*, double const*, double const*, int, int, int)>
   31190:	83 44 24 50 01       	add    DWORD PTR [rsp+0x50],0x1
   31195:	8b 44 24 50          	mov    eax,DWORD PTR [rsp+0x50]
   31199:	48 83 c4 20          	add    rsp,0x20
   3119d:	39 44 24 3c          	cmp    DWORD PTR [rsp+0x3c],eax
   311a1:	0f 85 d9 fd ff ff    	jne    30f80 <void gsExperiment::optimizedMinimal4M64dScatterAssembly<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x90>
   311a7:	48 83 c4 48          	add    rsp,0x48
   311ab:	5b                   	pop    rbx
   311ac:	5d                   	pop    rbp
   311ad:	41 5c                	pop    r12
   311af:	41 5d                	pop    r13
   311b1:	41 5e                	pop    r14
   311b3:	41 5f                	pop    r15
   311b5:	c3                   	ret
   311b6:	0f 85 e0 fd ff ff    	jne    30f9c <void gsExperiment::optimizedMinimal4M64dScatterAssembly<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xac>
   311bc:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   311c1:	c5 fb 10 00          	vmovsd xmm0,QWORD PTR [rax]
   311c5:	c4 c1 7b 11 06       	vmovsd QWORD PTR [r14],xmm0
   311ca:	e9 cd fd ff ff       	jmp    30f9c <void gsExperiment::optimizedMinimal4M64dScatterAssembly<4>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xac>
   311cf:	c3                   	ret
   311d0:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   311da:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   311e4:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   311ee:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   311f8:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   31200:	f3 0f 1e fa          	endbr64
   31204:	41 57                	push   r15
   31206:	49 89 fb             	mov    r11,rdi
   31209:	48 89 f7             	mov    rdi,rsi
   3120c:	89 ce                	mov    esi,ecx
   3120e:	41 56                	push   r14
   31210:	4c 8d 3d 29 46 04 00 	lea    r15,[rip+0x44629]        # 75840 <gsExperiment::m8TailMasks128>
   31217:	41 55                	push   r13
   31219:	41 54                	push   r12
   3121b:	55                   	push   rbp
   3121c:	53                   	push   rbx
   3121d:	48 83 ec 48          	sub    rsp,0x48
   31221:	48 8b 5f 20          	mov    rbx,QWORD PTR [rdi+0x20]
   31225:	48 8b 4f 28          	mov    rcx,QWORD PTR [rdi+0x28]
   31229:	8b 07                	mov    eax,DWORD PTR [rdi]
   3122b:	4c 8b 57 38          	mov    r10,QWORD PTR [rdi+0x38]
   3122f:	48 8b 6f 68          	mov    rbp,QWORD PTR [rdi+0x68]
   31233:	4c 8b 4f 50          	mov    r9,QWORD PTR [rdi+0x50]
   31237:	48 29 d9             	sub    rcx,rbx
   3123a:	48 8b 3a             	mov    rdi,QWORD PTR [rdx]
   3123d:	48 c1 f9 02          	sar    rcx,0x2
   31241:	4d 8b 23             	mov    r12,QWORD PTR [r11]
   31244:	31 d2                	xor    edx,edx
   31246:	89 4c 24 2c          	mov    DWORD PTR [rsp+0x2c],ecx
   3124a:	4d 8b 30             	mov    r14,QWORD PTR [r8]
   3124d:	48 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],rdi
   31252:	83 f9 07             	cmp    ecx,0x7
   31255:	7e 3e                	jle    31295 <void gsExperiment::minimal8Avx512<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x95>
   31257:	44 8d 41 f9          	lea    r8d,[rcx-0x7]
   3125b:	49 8d 7a 04          	lea    rdi,[r10+0x4]
   3125f:	48 63 d0             	movsxd rdx,eax
   31262:	48 85 d2             	test   rdx,rdx
   31265:	7e 21                	jle    31288 <void gsExperiment::minimal8Avx512<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x88>
   31267:	48 89 d1             	mov    rcx,rdx
   3126a:	48 d1 f9             	sar    rcx,1
   3126d:	44 3b 04 8f          	cmp    r8d,DWORD PTR [rdi+rcx*4]
   31271:	0f 8c 7c 02 00 00    	jl     314f3 <void gsExperiment::minimal8Avx512<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x2f3>
   31277:	48 29 ca             	sub    rdx,rcx
   3127a:	48 8d 7c 8f 04       	lea    rdi,[rdi+rcx*4+0x4]
   3127f:	48 83 ea 01          	sub    rdx,0x1
   31283:	48 85 d2             	test   rdx,rdx
   31286:	7f df                	jg     31267 <void gsExperiment::minimal8Avx512<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x67>
   31288:	4c 29 d7             	sub    rdi,r10
   3128b:	48 89 fa             	mov    rdx,rdi
   3128e:	48 c1 fa 02          	sar    rdx,0x2
   31292:	83 ea 01             	sub    edx,0x1
   31295:	85 f6                	test   esi,esi
   31297:	0f 8e 25 02 00 00    	jle    314c2 <void gsExperiment::minimal8Avx512<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x2c2>
   3129d:	48 63 c8             	movsxd rcx,eax
   312a0:	89 74 24 30          	mov    DWORD PTR [rsp+0x30],esi
   312a4:	45 31 ed             	xor    r13d,r13d
   312a7:	48 8d 3c cd 00 00 00 00 	lea    rdi,[rcx*8+0x0]
   312af:	48 63 ca             	movsxd rcx,edx
   312b2:	c7 44 24 04 00 00 00 00 	mov    DWORD PTR [rsp+0x4],0x0
   312ba:	4c 8d 1c 8d 00 00 00 00 	lea    r11,[rcx*4+0x0]
   312c2:	48 89 7c 24 18       	mov    QWORD PTR [rsp+0x18],rdi
   312c7:	4c 89 54 24 08       	mov    QWORD PTR [rsp+0x8],r10
   312cc:	89 44 24 34          	mov    DWORD PTR [rsp+0x34],eax
   312d0:	89 54 24 28          	mov    DWORD PTR [rsp+0x28],edx
   312d4:	4c 89 5c 24 38       	mov    QWORD PTR [rsp+0x38],r11
   312d9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   312e0:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
   312e5:	48 83 fa 08          	cmp    rdx,0x8
   312e9:	0f 8e 0c 02 00 00    	jle    314fb <void gsExperiment::minimal8Avx512<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x2fb>
   312ef:	48 8b 74 24 20       	mov    rsi,QWORD PTR [rsp+0x20]
   312f4:	4c 89 f7             	mov    rdi,r14
   312f7:	4c 89 4c 24 10       	mov    QWORD PTR [rsp+0x10],r9
   312fc:	e8 9f 48 fd ff       	call   5ba0 <memmove@plt>
   31301:	4c 8b 4c 24 10       	mov    r9,QWORD PTR [rsp+0x10]
   31306:	8b 44 24 28          	mov    eax,DWORD PTR [rsp+0x28]
   3130a:	4c 8b 54 24 08       	mov    r10,QWORD PTR [rsp+0x8]
   3130f:	31 f6                	xor    esi,esi
   31311:	4c 8b 5c 24 38       	mov    r11,QWORD PTR [rsp+0x38]
   31316:	85 c0                	test   eax,eax
   31318:	0f 8e 5a 01 00 00    	jle    31478 <void gsExperiment::minimal8Avx512<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x278>
   3131e:	66 90                	xchg   ax,ax
   31320:	49 63 04 32          	movsxd rax,DWORD PTR [r10+rsi*1]
   31324:	41 8b 4c 32 04       	mov    ecx,DWORD PTR [r10+rsi*1+0x4]
   31329:	c4 c1 7b 10 24 76    	vmovsd xmm4,QWORD PTR [r14+rsi*2]
   3132f:	39 c8                	cmp    eax,ecx
   31331:	0f 8d a1 01 00 00    	jge    314d8 <void gsExperiment::minimal8Avx512<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x2d8>
   31337:	48 89 c2             	mov    rdx,rax
   3133a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   31340:	67 8d 7a 08          	lea    edi,[edx+0x8]
   31344:	29 cf                	sub    edi,ecx
   31346:	41 0f 48 fd          	cmovs  edi,r13d
   3134a:	c4 c1 78 90 0c ff    	kmovw  k1,WORD PTR [r15+rdi*8]
   31350:	c4 c1 78 90 54 ff 02 	kmovw  k2,WORD PTR [r15+rdi*8+0x2]
   31357:	c4 c1 78 90 5c ff 04 	kmovw  k3,WORD PTR [r15+rdi*8+0x4]
   3135e:	c4 c1 78 90 64 ff 06 	kmovw  k4,WORD PTR [r15+rdi*8+0x6]
   31365:	48 63 3c 93          	movsxd rdi,DWORD PTR [rbx+rdx*4]
   31369:	c4 c1 7b 10 04 fc    	vmovsd xmm0,QWORD PTR [r12+rdi*8]
   3136f:	48 63 7c 93 04       	movsxd rdi,DWORD PTR [rbx+rdx*4+0x4]
   31374:	c4 c1 79 16 04 fc    	vmovhpd xmm0,xmm0,QWORD PTR [r12+rdi*8]
   3137a:	48 63 7c 93 08       	movsxd rdi,DWORD PTR [rbx+rdx*4+0x8]
   3137f:	c4 c1 7b 10 0c fc    	vmovsd xmm1,QWORD PTR [r12+rdi*8]
   31385:	48 63 7c 93 0c       	movsxd rdi,DWORD PTR [rbx+rdx*4+0xc]
   3138a:	c4 c1 71 16 0c fc    	vmovhpd xmm1,xmm1,QWORD PTR [r12+rdi*8]
   31390:	48 63 7c 93 10       	movsxd rdi,DWORD PTR [rbx+rdx*4+0x10]
   31395:	c4 c1 7b 10 14 fc    	vmovsd xmm2,QWORD PTR [r12+rdi*8]
   3139b:	48 63 7c 93 14       	movsxd rdi,DWORD PTR [rbx+rdx*4+0x14]
   313a0:	c4 c1 69 16 14 fc    	vmovhpd xmm2,xmm2,QWORD PTR [r12+rdi*8]
   313a6:	48 63 7c 93 18       	movsxd rdi,DWORD PTR [rbx+rdx*4+0x18]
   313ab:	c4 c1 7b 10 1c fc    	vmovsd xmm3,QWORD PTR [r12+rdi*8]
   313b1:	48 63 7c 93 1c       	movsxd rdi,DWORD PTR [rbx+rdx*4+0x1c]
   313b6:	c4 c1 61 16 1c fc    	vmovhpd xmm3,xmm3,QWORD PTR [r12+rdi*8]
   313bc:	62 f1 fd 89 59 44 d5 00 	vmulpd xmm0{k1}{z},xmm0,XMMWORD PTR [rbp+rdx*8+0x0]
   313c4:	62 f1 f5 8a 59 4c d5 01 	vmulpd xmm1{k2}{z},xmm1,XMMWORD PTR [rbp+rdx*8+0x10]
   313cc:	62 f1 ed 8b 59 54 d5 02 	vmulpd xmm2{k3}{z},xmm2,XMMWORD PTR [rbp+rdx*8+0x20]
   313d4:	62 f1 e5 8c 59 5c d5 03 	vmulpd xmm3{k4}{z},xmm3,XMMWORD PTR [rbp+rdx*8+0x30]
   313dc:	c5 db 5c e0          	vsubsd xmm4,xmm4,xmm0
   313e0:	c5 f9 15 c0          	vunpckhpd xmm0,xmm0,xmm0
   313e4:	c5 db 5c e0          	vsubsd xmm4,xmm4,xmm0
   313e8:	c5 db 5c e1          	vsubsd xmm4,xmm4,xmm1
   313ec:	c5 f1 15 c9          	vunpckhpd xmm1,xmm1,xmm1
   313f0:	c5 db 5c e1          	vsubsd xmm4,xmm4,xmm1
   313f4:	c5 db 5c e2          	vsubsd xmm4,xmm4,xmm2
   313f8:	c5 e9 15 d2          	vunpckhpd xmm2,xmm2,xmm2
   313fc:	c5 db 5c e2          	vsubsd xmm4,xmm4,xmm2
   31400:	c5 db 5c e3          	vsubsd xmm4,xmm4,xmm3
   31404:	c5 e1 15 db          	vunpckhpd xmm3,xmm3,xmm3
   31408:	c5 db 5c e3          	vsubsd xmm4,xmm4,xmm3
   3140c:	48 83 c2 08          	add    rdx,0x8
   31410:	39 d1                	cmp    ecx,edx
   31412:	0f 8f 28 ff ff ff    	jg     31340 <void gsExperiment::minimal8Avx512<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x140>
   31418:	c4 c1 5b 5e 24 71    	vdivsd xmm4,xmm4,QWORD PTR [r9+rsi*2]
   3141e:	90                   	nop
   3141f:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   3142a:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   31435:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   31440:	c5 db 59 4c c5 00    	vmulsd xmm1,xmm4,QWORD PTR [rbp+rax*8+0x0]
   31446:	48 63 14 83          	movsxd rdx,DWORD PTR [rbx+rax*4]
   3144a:	48 83 c0 01          	add    rax,0x1
   3144e:	c4 c1 7b 10 04 d6    	vmovsd xmm0,QWORD PTR [r14+rdx*8]
   31454:	c5 fb 5c c1          	vsubsd xmm0,xmm0,xmm1
   31458:	c4 c1 7b 11 04 d6    	vmovsd QWORD PTR [r14+rdx*8],xmm0
   3145e:	39 c1                	cmp    ecx,eax
   31460:	7f de                	jg     31440 <void gsExperiment::minimal8Avx512<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x240>
   31462:	c4 c1 7b 11 24 74    	vmovsd QWORD PTR [r12+rsi*2],xmm4
   31468:	48 83 c6 04          	add    rsi,0x4
   3146c:	4c 39 de             	cmp    rsi,r11
   3146f:	0f 85 ab fe ff ff    	jne    31320 <void gsExperiment::minimal8Avx512<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x120>
   31475:	c5 f8 77             	vzeroupper
   31478:	48 83 ec 08          	sub    rsp,0x8
   3147c:	49 89 e8             	mov    r8,rbp
   3147f:	48 89 d9             	mov    rcx,rbx
   31482:	4c 89 f6             	mov    rsi,r14
   31485:	8b 44 24 34          	mov    eax,DWORD PTR [rsp+0x34]
   31489:	4c 89 e7             	mov    rdi,r12
   3148c:	50                   	push   rax
   3148d:	8b 44 24 44          	mov    eax,DWORD PTR [rsp+0x44]
   31491:	50                   	push   rax
   31492:	8b 44 24 40          	mov    eax,DWORD PTR [rsp+0x40]
   31496:	50                   	push   rax
   31497:	48 8b 54 24 28       	mov    rdx,QWORD PTR [rsp+0x28]
   3149c:	4c 89 4c 24 30       	mov    QWORD PTR [rsp+0x30],r9
   314a1:	e8 1a ab ff ff       	call   2bfc0 <gsExperiment::optimizedTerminalRowsIsolated(double*, double*, int const*, int const*, double const*, double const*, int, int, int)>
   314a6:	83 44 24 24 01       	add    DWORD PTR [rsp+0x24],0x1
   314ab:	8b 44 24 24          	mov    eax,DWORD PTR [rsp+0x24]
   314af:	48 83 c4 20          	add    rsp,0x20
   314b3:	39 44 24 30          	cmp    DWORD PTR [rsp+0x30],eax
   314b7:	4c 8b 4c 24 10       	mov    r9,QWORD PTR [rsp+0x10]
   314bc:	0f 85 1e fe ff ff    	jne    312e0 <void gsExperiment::minimal8Avx512<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xe0>
   314c2:	48 83 c4 48          	add    rsp,0x48
   314c6:	5b                   	pop    rbx
   314c7:	5d                   	pop    rbp
   314c8:	41 5c                	pop    r12
   314ca:	41 5d                	pop    r13
   314cc:	41 5e                	pop    r14
   314ce:	41 5f                	pop    r15
   314d0:	c3                   	ret
   314d1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   314d8:	c4 c1 5b 5e 24 71    	vdivsd xmm4,xmm4,QWORD PTR [r9+rsi*2]
   314de:	c4 c1 7b 11 24 74    	vmovsd QWORD PTR [r12+rsi*2],xmm4
   314e4:	48 83 c6 04          	add    rsi,0x4
   314e8:	4c 39 de             	cmp    rsi,r11
   314eb:	0f 85 2f fe ff ff    	jne    31320 <void gsExperiment::minimal8Avx512<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x120>
   314f1:	eb 82                	jmp    31475 <void gsExperiment::minimal8Avx512<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x275>
   314f3:	48 89 ca             	mov    rdx,rcx
   314f6:	e9 67 fd ff ff       	jmp    31262 <void gsExperiment::minimal8Avx512<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x62>
   314fb:	0f 85 05 fe ff ff    	jne    31306 <void gsExperiment::minimal8Avx512<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x106>
   31501:	48 8b 44 24 20       	mov    rax,QWORD PTR [rsp+0x20]
   31506:	c5 fb 10 00          	vmovsd xmm0,QWORD PTR [rax]
   3150a:	c4 c1 7b 11 06       	vmovsd QWORD PTR [r14],xmm0
   3150f:	e9 f2 fd ff ff       	jmp    31306 <void gsExperiment::minimal8Avx512<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x106>
   31514:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   3151e:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   31528:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   31532:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   3153c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   31540:	f3 0f 1e fa          	endbr64
   31544:	41 57                	push   r15
   31546:	49 89 fb             	mov    r11,rdi
   31549:	48 89 f7             	mov    rdi,rsi
   3154c:	89 ce                	mov    esi,ecx
   3154e:	41 56                	push   r14
   31550:	4c 8d 3d a9 42 04 00 	lea    r15,[rip+0x442a9]        # 75800 <gsExperiment::m8TailMasks256>
   31557:	41 55                	push   r13
   31559:	41 54                	push   r12
   3155b:	55                   	push   rbp
   3155c:	53                   	push   rbx
   3155d:	48 83 ec 48          	sub    rsp,0x48
   31561:	48 8b 5f 20          	mov    rbx,QWORD PTR [rdi+0x20]
   31565:	48 8b 4f 28          	mov    rcx,QWORD PTR [rdi+0x28]
   31569:	8b 07                	mov    eax,DWORD PTR [rdi]
   3156b:	4c 8b 57 38          	mov    r10,QWORD PTR [rdi+0x38]
   3156f:	48 8b 6f 68          	mov    rbp,QWORD PTR [rdi+0x68]
   31573:	4c 8b 4f 50          	mov    r9,QWORD PTR [rdi+0x50]
   31577:	48 29 d9             	sub    rcx,rbx
   3157a:	48 8b 3a             	mov    rdi,QWORD PTR [rdx]
   3157d:	48 c1 f9 02          	sar    rcx,0x2
   31581:	4d 8b 23             	mov    r12,QWORD PTR [r11]
   31584:	31 d2                	xor    edx,edx
   31586:	89 4c 24 2c          	mov    DWORD PTR [rsp+0x2c],ecx
   3158a:	4d 8b 30             	mov    r14,QWORD PTR [r8]
   3158d:	48 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],rdi
   31592:	83 f9 07             	cmp    ecx,0x7
   31595:	7e 3e                	jle    315d5 <void gsExperiment::minimal8Avx512<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x95>
   31597:	44 8d 41 f9          	lea    r8d,[rcx-0x7]
   3159b:	49 8d 7a 04          	lea    rdi,[r10+0x4]
   3159f:	48 63 d0             	movsxd rdx,eax
   315a2:	48 85 d2             	test   rdx,rdx
   315a5:	7e 21                	jle    315c8 <void gsExperiment::minimal8Avx512<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x88>
   315a7:	48 89 d1             	mov    rcx,rdx
   315aa:	48 d1 f9             	sar    rcx,1
   315ad:	44 3b 04 8f          	cmp    r8d,DWORD PTR [rdi+rcx*4]
   315b1:	0f 8c 7c 02 00 00    	jl     31833 <void gsExperiment::minimal8Avx512<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x2f3>
   315b7:	48 29 ca             	sub    rdx,rcx
   315ba:	48 8d 7c 8f 04       	lea    rdi,[rdi+rcx*4+0x4]
   315bf:	48 83 ea 01          	sub    rdx,0x1
   315c3:	48 85 d2             	test   rdx,rdx
   315c6:	7f df                	jg     315a7 <void gsExperiment::minimal8Avx512<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x67>
   315c8:	4c 29 d7             	sub    rdi,r10
   315cb:	48 89 fa             	mov    rdx,rdi
   315ce:	48 c1 fa 02          	sar    rdx,0x2
   315d2:	83 ea 01             	sub    edx,0x1
   315d5:	85 f6                	test   esi,esi
   315d7:	0f 8e 25 02 00 00    	jle    31802 <void gsExperiment::minimal8Avx512<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x2c2>
   315dd:	48 63 c8             	movsxd rcx,eax
   315e0:	89 74 24 30          	mov    DWORD PTR [rsp+0x30],esi
   315e4:	45 31 ed             	xor    r13d,r13d
   315e7:	48 8d 3c cd 00 00 00 00 	lea    rdi,[rcx*8+0x0]
   315ef:	48 63 ca             	movsxd rcx,edx
   315f2:	c7 44 24 04 00 00 00 00 	mov    DWORD PTR [rsp+0x4],0x0
   315fa:	4c 8d 1c 8d 00 00 00 00 	lea    r11,[rcx*4+0x0]
   31602:	48 89 7c 24 18       	mov    QWORD PTR [rsp+0x18],rdi
   31607:	4c 89 54 24 08       	mov    QWORD PTR [rsp+0x8],r10
   3160c:	89 44 24 34          	mov    DWORD PTR [rsp+0x34],eax
   31610:	89 54 24 28          	mov    DWORD PTR [rsp+0x28],edx
   31614:	4c 89 5c 24 38       	mov    QWORD PTR [rsp+0x38],r11
   31619:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   31620:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
   31625:	48 83 fa 08          	cmp    rdx,0x8
   31629:	0f 8e 0c 02 00 00    	jle    3183b <void gsExperiment::minimal8Avx512<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x2fb>
   3162f:	48 8b 74 24 20       	mov    rsi,QWORD PTR [rsp+0x20]
   31634:	4c 89 f7             	mov    rdi,r14
   31637:	4c 89 4c 24 10       	mov    QWORD PTR [rsp+0x10],r9
   3163c:	e8 5f 45 fd ff       	call   5ba0 <memmove@plt>
   31641:	4c 8b 4c 24 10       	mov    r9,QWORD PTR [rsp+0x10]
   31646:	8b 44 24 28          	mov    eax,DWORD PTR [rsp+0x28]
   3164a:	4c 8b 54 24 08       	mov    r10,QWORD PTR [rsp+0x8]
   3164f:	31 f6                	xor    esi,esi
   31651:	4c 8b 5c 24 38       	mov    r11,QWORD PTR [rsp+0x38]
   31656:	85 c0                	test   eax,eax
   31658:	0f 8e 5a 01 00 00    	jle    317b8 <void gsExperiment::minimal8Avx512<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x278>
   3165e:	66 90                	xchg   ax,ax
   31660:	49 63 04 32          	movsxd rax,DWORD PTR [r10+rsi*1]
   31664:	41 8b 4c 32 04       	mov    ecx,DWORD PTR [r10+rsi*1+0x4]
   31669:	c4 c1 7b 10 04 76    	vmovsd xmm0,QWORD PTR [r14+rsi*2]
   3166f:	39 c8                	cmp    eax,ecx
   31671:	0f 8d a1 01 00 00    	jge    31818 <void gsExperiment::minimal8Avx512<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x2d8>
   31677:	48 89 c2             	mov    rdx,rax
   3167a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   31680:	67 8d 7a 08          	lea    edi,[edx+0x8]
   31684:	29 cf                	sub    edi,ecx
   31686:	41 0f 48 fd          	cmovs  edi,r13d
   3168a:	c4 c1 79 90 0c 7f    	kmovb  k1,BYTE PTR [r15+rdi*2]
   31690:	c4 c1 79 90 54 7f 01 	kmovb  k2,BYTE PTR [r15+rdi*2+0x1]
   31697:	48 63 3c 93          	movsxd rdi,DWORD PTR [rbx+rdx*4]
   3169b:	c4 c1 7b 10 24 fc    	vmovsd xmm4,QWORD PTR [r12+rdi*8]
   316a1:	48 63 7c 93 04       	movsxd rdi,DWORD PTR [rbx+rdx*4+0x4]
   316a6:	c4 c1 59 16 24 fc    	vmovhpd xmm4,xmm4,QWORD PTR [r12+rdi*8]
   316ac:	48 63 7c 93 08       	movsxd rdi,DWORD PTR [rbx+rdx*4+0x8]
   316b1:	c4 c1 7b 10 2c fc    	vmovsd xmm5,QWORD PTR [r12+rdi*8]
   316b7:	48 63 7c 93 0c       	movsxd rdi,DWORD PTR [rbx+rdx*4+0xc]
   316bc:	c4 c1 51 16 2c fc    	vmovhpd xmm5,xmm5,QWORD PTR [r12+rdi*8]
   316c2:	c4 e3 5d 18 e5 01    	vinsertf128 ymm4,ymm4,xmm5,0x1
   316c8:	48 63 7c 93 10       	movsxd rdi,DWORD PTR [rbx+rdx*4+0x10]
   316cd:	c4 c1 7b 10 34 fc    	vmovsd xmm6,QWORD PTR [r12+rdi*8]
   316d3:	48 63 7c 93 14       	movsxd rdi,DWORD PTR [rbx+rdx*4+0x14]
   316d8:	c4 c1 49 16 34 fc    	vmovhpd xmm6,xmm6,QWORD PTR [r12+rdi*8]
   316de:	48 63 7c 93 18       	movsxd rdi,DWORD PTR [rbx+rdx*4+0x18]
   316e3:	c4 c1 7b 10 3c fc    	vmovsd xmm7,QWORD PTR [r12+rdi*8]
   316e9:	48 63 7c 93 1c       	movsxd rdi,DWORD PTR [rbx+rdx*4+0x1c]
   316ee:	c4 c1 41 16 3c fc    	vmovhpd xmm7,xmm7,QWORD PTR [r12+rdi*8]
   316f4:	c4 e3 4d 18 f7 01    	vinsertf128 ymm6,ymm6,xmm7,0x1
   316fa:	62 f1 dd a9 59 64 d5 00 	vmulpd ymm4{k1}{z},ymm4,YMMWORD PTR [rbp+rdx*8+0x0]
   31702:	62 f1 cd aa 59 74 d5 01 	vmulpd ymm6{k2}{z},ymm6,YMMWORD PTR [rbp+rdx*8+0x20]
   3170a:	c4 e3 7d 19 e5 01    	vextractf128 xmm5,ymm4,0x1
   31710:	c4 e3 7d 19 f7 01    	vextractf128 xmm7,ymm6,0x1
   31716:	c5 fb 5c c4          	vsubsd xmm0,xmm0,xmm4
   3171a:	c5 d9 15 e4          	vunpckhpd xmm4,xmm4,xmm4
   3171e:	c5 fb 5c c4          	vsubsd xmm0,xmm0,xmm4
   31722:	c5 fb 5c c5          	vsubsd xmm0,xmm0,xmm5
   31726:	c5 d1 15 ed          	vunpckhpd xmm5,xmm5,xmm5
   3172a:	c5 fb 5c c5          	vsubsd xmm0,xmm0,xmm5
   3172e:	c5 fb 5c c6          	vsubsd xmm0,xmm0,xmm6
   31732:	c5 c9 15 f6          	vunpckhpd xmm6,xmm6,xmm6
   31736:	c5 fb 5c c6          	vsubsd xmm0,xmm0,xmm6
   3173a:	c5 fb 5c c7          	vsubsd xmm0,xmm0,xmm7
   3173e:	c5 c1 15 ff          	vunpckhpd xmm7,xmm7,xmm7
   31742:	c5 fb 5c c7          	vsubsd xmm0,xmm0,xmm7
   31746:	48 83 c2 08          	add    rdx,0x8
   3174a:	39 d1                	cmp    ecx,edx
   3174c:	0f 8f 2e ff ff ff    	jg     31680 <void gsExperiment::minimal8Avx512<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x140>
   31752:	c4 c1 7b 5e 04 71    	vdivsd xmm0,xmm0,QWORD PTR [r9+rsi*2]
   31758:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   3175f:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   3176a:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   31775:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   31780:	c5 fb 59 54 c5 00    	vmulsd xmm2,xmm0,QWORD PTR [rbp+rax*8+0x0]
   31786:	48 63 14 83          	movsxd rdx,DWORD PTR [rbx+rax*4]
   3178a:	48 83 c0 01          	add    rax,0x1
   3178e:	c4 c1 7b 10 0c d6    	vmovsd xmm1,QWORD PTR [r14+rdx*8]
   31794:	c5 f3 5c ca          	vsubsd xmm1,xmm1,xmm2
   31798:	c4 c1 7b 11 0c d6    	vmovsd QWORD PTR [r14+rdx*8],xmm1
   3179e:	39 c1                	cmp    ecx,eax
   317a0:	7f de                	jg     31780 <void gsExperiment::minimal8Avx512<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x240>
   317a2:	c4 c1 7b 11 04 74    	vmovsd QWORD PTR [r12+rsi*2],xmm0
   317a8:	48 83 c6 04          	add    rsi,0x4
   317ac:	4c 39 de             	cmp    rsi,r11
   317af:	0f 85 ab fe ff ff    	jne    31660 <void gsExperiment::minimal8Avx512<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x120>
   317b5:	c5 f8 77             	vzeroupper
   317b8:	48 83 ec 08          	sub    rsp,0x8
   317bc:	49 89 e8             	mov    r8,rbp
   317bf:	48 89 d9             	mov    rcx,rbx
   317c2:	4c 89 f6             	mov    rsi,r14
   317c5:	8b 44 24 34          	mov    eax,DWORD PTR [rsp+0x34]
   317c9:	4c 89 e7             	mov    rdi,r12
   317cc:	50                   	push   rax
   317cd:	8b 44 24 44          	mov    eax,DWORD PTR [rsp+0x44]
   317d1:	50                   	push   rax
   317d2:	8b 44 24 40          	mov    eax,DWORD PTR [rsp+0x40]
   317d6:	50                   	push   rax
   317d7:	48 8b 54 24 28       	mov    rdx,QWORD PTR [rsp+0x28]
   317dc:	4c 89 4c 24 30       	mov    QWORD PTR [rsp+0x30],r9
   317e1:	e8 da a7 ff ff       	call   2bfc0 <gsExperiment::optimizedTerminalRowsIsolated(double*, double*, int const*, int const*, double const*, double const*, int, int, int)>
   317e6:	83 44 24 24 01       	add    DWORD PTR [rsp+0x24],0x1
   317eb:	8b 44 24 24          	mov    eax,DWORD PTR [rsp+0x24]
   317ef:	48 83 c4 20          	add    rsp,0x20
   317f3:	39 44 24 30          	cmp    DWORD PTR [rsp+0x30],eax
   317f7:	4c 8b 4c 24 10       	mov    r9,QWORD PTR [rsp+0x10]
   317fc:	0f 85 1e fe ff ff    	jne    31620 <void gsExperiment::minimal8Avx512<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xe0>
   31802:	48 83 c4 48          	add    rsp,0x48
   31806:	5b                   	pop    rbx
   31807:	5d                   	pop    rbp
   31808:	41 5c                	pop    r12
   3180a:	41 5d                	pop    r13
   3180c:	41 5e                	pop    r14
   3180e:	41 5f                	pop    r15
   31810:	c3                   	ret
   31811:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   31818:	c4 c1 7b 5e 04 71    	vdivsd xmm0,xmm0,QWORD PTR [r9+rsi*2]
   3181e:	c4 c1 7b 11 04 74    	vmovsd QWORD PTR [r12+rsi*2],xmm0
   31824:	48 83 c6 04          	add    rsi,0x4
   31828:	4c 39 de             	cmp    rsi,r11
   3182b:	0f 85 2f fe ff ff    	jne    31660 <void gsExperiment::minimal8Avx512<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x120>
   31831:	eb 82                	jmp    317b5 <void gsExperiment::minimal8Avx512<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x275>
   31833:	48 89 ca             	mov    rdx,rcx
   31836:	e9 67 fd ff ff       	jmp    315a2 <void gsExperiment::minimal8Avx512<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x62>
   3183b:	0f 85 05 fe ff ff    	jne    31646 <void gsExperiment::minimal8Avx512<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x106>
   31841:	48 8b 44 24 20       	mov    rax,QWORD PTR [rsp+0x20]
   31846:	c5 fb 10 00          	vmovsd xmm0,QWORD PTR [rax]
   3184a:	c4 c1 7b 11 06       	vmovsd QWORD PTR [r14],xmm0
   3184f:	e9 f2 fd ff ff       	jmp    31646 <void gsExperiment::minimal8Avx512<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x106>
   31854:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   3185e:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   31868:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   31872:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   3187c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   31880:	f3 0f 1e fa          	endbr64
   31884:	41 57                	push   r15
   31886:	49 89 fb             	mov    r11,rdi
   31889:	48 89 f7             	mov    rdi,rsi
   3188c:	89 ce                	mov    esi,ecx
   3188e:	41 56                	push   r14
   31890:	4c 8d 3d 29 3f 04 00 	lea    r15,[rip+0x43f29]        # 757c0 <gsExperiment::m8TailMasks512>
   31897:	41 55                	push   r13
   31899:	41 54                	push   r12
   3189b:	55                   	push   rbp
   3189c:	53                   	push   rbx
   3189d:	48 83 ec 48          	sub    rsp,0x48
   318a1:	48 8b 5f 20          	mov    rbx,QWORD PTR [rdi+0x20]
   318a5:	48 8b 4f 28          	mov    rcx,QWORD PTR [rdi+0x28]
   318a9:	8b 07                	mov    eax,DWORD PTR [rdi]
   318ab:	4c 8b 57 38          	mov    r10,QWORD PTR [rdi+0x38]
   318af:	48 8b 6f 68          	mov    rbp,QWORD PTR [rdi+0x68]
   318b3:	4c 8b 4f 50          	mov    r9,QWORD PTR [rdi+0x50]
   318b7:	48 29 d9             	sub    rcx,rbx
   318ba:	48 8b 3a             	mov    rdi,QWORD PTR [rdx]
   318bd:	48 c1 f9 02          	sar    rcx,0x2
   318c1:	4d 8b 23             	mov    r12,QWORD PTR [r11]
   318c4:	31 d2                	xor    edx,edx
   318c6:	89 4c 24 2c          	mov    DWORD PTR [rsp+0x2c],ecx
   318ca:	4d 8b 30             	mov    r14,QWORD PTR [r8]
   318cd:	48 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],rdi
   318d2:	83 f9 07             	cmp    ecx,0x7
   318d5:	7e 3e                	jle    31915 <void gsExperiment::minimal8Avx512<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x95>
   318d7:	44 8d 41 f9          	lea    r8d,[rcx-0x7]
   318db:	49 8d 7a 04          	lea    rdi,[r10+0x4]
   318df:	48 63 d0             	movsxd rdx,eax
   318e2:	48 85 d2             	test   rdx,rdx
   318e5:	7e 21                	jle    31908 <void gsExperiment::minimal8Avx512<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x88>
   318e7:	48 89 d1             	mov    rcx,rdx
   318ea:	48 d1 f9             	sar    rcx,1
   318ed:	44 3b 04 8f          	cmp    r8d,DWORD PTR [rdi+rcx*4]
   318f1:	0f 8c 7c 02 00 00    	jl     31b73 <void gsExperiment::minimal8Avx512<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x2f3>
   318f7:	48 29 ca             	sub    rdx,rcx
   318fa:	48 8d 7c 8f 04       	lea    rdi,[rdi+rcx*4+0x4]
   318ff:	48 83 ea 01          	sub    rdx,0x1
   31903:	48 85 d2             	test   rdx,rdx
   31906:	7f df                	jg     318e7 <void gsExperiment::minimal8Avx512<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x67>
   31908:	4c 29 d7             	sub    rdi,r10
   3190b:	48 89 fa             	mov    rdx,rdi
   3190e:	48 c1 fa 02          	sar    rdx,0x2
   31912:	83 ea 01             	sub    edx,0x1
   31915:	85 f6                	test   esi,esi
   31917:	0f 8e 25 02 00 00    	jle    31b42 <void gsExperiment::minimal8Avx512<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x2c2>
   3191d:	48 63 c8             	movsxd rcx,eax
   31920:	89 74 24 30          	mov    DWORD PTR [rsp+0x30],esi
   31924:	45 31 ed             	xor    r13d,r13d
   31927:	48 8d 3c cd 00 00 00 00 	lea    rdi,[rcx*8+0x0]
   3192f:	48 63 ca             	movsxd rcx,edx
   31932:	c7 44 24 04 00 00 00 00 	mov    DWORD PTR [rsp+0x4],0x0
   3193a:	4c 8d 1c 8d 00 00 00 00 	lea    r11,[rcx*4+0x0]
   31942:	48 89 7c 24 18       	mov    QWORD PTR [rsp+0x18],rdi
   31947:	4c 89 54 24 08       	mov    QWORD PTR [rsp+0x8],r10
   3194c:	89 44 24 34          	mov    DWORD PTR [rsp+0x34],eax
   31950:	89 54 24 28          	mov    DWORD PTR [rsp+0x28],edx
   31954:	4c 89 5c 24 38       	mov    QWORD PTR [rsp+0x38],r11
   31959:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   31960:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
   31965:	48 83 fa 08          	cmp    rdx,0x8
   31969:	0f 8e 0c 02 00 00    	jle    31b7b <void gsExperiment::minimal8Avx512<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x2fb>
   3196f:	48 8b 74 24 20       	mov    rsi,QWORD PTR [rsp+0x20]
   31974:	4c 89 f7             	mov    rdi,r14
   31977:	4c 89 4c 24 10       	mov    QWORD PTR [rsp+0x10],r9
   3197c:	e8 1f 42 fd ff       	call   5ba0 <memmove@plt>
   31981:	4c 8b 4c 24 10       	mov    r9,QWORD PTR [rsp+0x10]
   31986:	8b 44 24 28          	mov    eax,DWORD PTR [rsp+0x28]
   3198a:	4c 8b 54 24 08       	mov    r10,QWORD PTR [rsp+0x8]
   3198f:	31 f6                	xor    esi,esi
   31991:	4c 8b 5c 24 38       	mov    r11,QWORD PTR [rsp+0x38]
   31996:	85 c0                	test   eax,eax
   31998:	0f 8e 5a 01 00 00    	jle    31af8 <void gsExperiment::minimal8Avx512<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x278>
   3199e:	66 90                	xchg   ax,ax
   319a0:	49 63 04 32          	movsxd rax,DWORD PTR [r10+rsi*1]
   319a4:	41 8b 4c 32 04       	mov    ecx,DWORD PTR [r10+rsi*1+0x4]
   319a9:	c4 c1 7b 10 04 76    	vmovsd xmm0,QWORD PTR [r14+rsi*2]
   319af:	39 c8                	cmp    eax,ecx
   319b1:	0f 8d a1 01 00 00    	jge    31b58 <void gsExperiment::minimal8Avx512<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x2d8>
   319b7:	48 89 c2             	mov    rdx,rax
   319ba:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   319c0:	67 8d 7a 08          	lea    edi,[edx+0x8]
   319c4:	29 cf                	sub    edi,ecx
   319c6:	41 0f 48 fd          	cmovs  edi,r13d
   319ca:	c4 c1 79 90 0c 3f    	kmovb  k1,BYTE PTR [r15+rdi*1]
   319d0:	48 63 3c 93          	movsxd rdi,DWORD PTR [rbx+rdx*4]
   319d4:	c4 c1 7b 10 24 fc    	vmovsd xmm4,QWORD PTR [r12+rdi*8]
   319da:	48 63 7c 93 04       	movsxd rdi,DWORD PTR [rbx+rdx*4+0x4]
   319df:	c4 c1 59 16 24 fc    	vmovhpd xmm4,xmm4,QWORD PTR [r12+rdi*8]
   319e5:	48 63 7c 93 08       	movsxd rdi,DWORD PTR [rbx+rdx*4+0x8]
   319ea:	c4 c1 7b 10 2c fc    	vmovsd xmm5,QWORD PTR [r12+rdi*8]
   319f0:	48 63 7c 93 0c       	movsxd rdi,DWORD PTR [rbx+rdx*4+0xc]
   319f5:	c4 c1 51 16 2c fc    	vmovhpd xmm5,xmm5,QWORD PTR [r12+rdi*8]
   319fb:	c4 e3 5d 18 e5 01    	vinsertf128 ymm4,ymm4,xmm5,0x1
   31a01:	48 63 7c 93 10       	movsxd rdi,DWORD PTR [rbx+rdx*4+0x10]
   31a06:	c4 c1 7b 10 34 fc    	vmovsd xmm6,QWORD PTR [r12+rdi*8]
   31a0c:	48 63 7c 93 14       	movsxd rdi,DWORD PTR [rbx+rdx*4+0x14]
   31a11:	c4 c1 49 16 34 fc    	vmovhpd xmm6,xmm6,QWORD PTR [r12+rdi*8]
   31a17:	48 63 7c 93 18       	movsxd rdi,DWORD PTR [rbx+rdx*4+0x18]
   31a1c:	c4 c1 7b 10 3c fc    	vmovsd xmm7,QWORD PTR [r12+rdi*8]
   31a22:	48 63 7c 93 1c       	movsxd rdi,DWORD PTR [rbx+rdx*4+0x1c]
   31a27:	c4 c1 41 16 3c fc    	vmovhpd xmm7,xmm7,QWORD PTR [r12+rdi*8]
   31a2d:	c4 e3 4d 18 f7 01    	vinsertf128 ymm6,ymm6,xmm7,0x1
   31a33:	62 e1 7c 28 28 c4    	vmovaps ymm16,ymm4
   31a39:	62 e3 fd 40 1a c6 01 	vinsertf64x4 zmm16,zmm16,ymm6,0x1
   31a40:	62 e1 fd c1 59 44 d5 00 	vmulpd zmm16{k1}{z},zmm16,ZMMWORD PTR [rbp+rdx*8+0x0]
   31a48:	62 e3 fd 48 19 c5 01 	vextractf64x2 xmm5,zmm16,0x1
   31a4f:	62 e3 fd 48 19 c6 02 	vextractf64x2 xmm6,zmm16,0x2
   31a56:	62 e3 fd 48 19 c7 03 	vextractf64x2 xmm7,zmm16,0x3
   31a5d:	62 b1 ff 08 5c c0    	vsubsd xmm0,xmm0,xmm16
   31a63:	62 a1 fd 00 15 c0    	vunpckhpd xmm16,xmm16,xmm16
   31a69:	62 b1 ff 08 5c c0    	vsubsd xmm0,xmm0,xmm16
   31a6f:	c5 fb 5c c5          	vsubsd xmm0,xmm0,xmm5
   31a73:	c5 d1 15 ed          	vunpckhpd xmm5,xmm5,xmm5
   31a77:	c5 fb 5c c5          	vsubsd xmm0,xmm0,xmm5
   31a7b:	c5 fb 5c c6          	vsubsd xmm0,xmm0,xmm6
   31a7f:	c5 c9 15 f6          	vunpckhpd xmm6,xmm6,xmm6
   31a83:	c5 fb 5c c6          	vsubsd xmm0,xmm0,xmm6
   31a87:	c5 fb 5c c7          	vsubsd xmm0,xmm0,xmm7
   31a8b:	c5 c1 15 ff          	vunpckhpd xmm7,xmm7,xmm7
   31a8f:	c5 fb 5c c7          	vsubsd xmm0,xmm0,xmm7
   31a93:	48 83 c2 08          	add    rdx,0x8
   31a97:	39 d1                	cmp    ecx,edx
   31a99:	0f 8f 21 ff ff ff    	jg     319c0 <void gsExperiment::minimal8Avx512<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x140>
   31a9f:	c4 c1 7b 5e 04 71    	vdivsd xmm0,xmm0,QWORD PTR [r9+rsi*2]
   31aa5:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   31aaa:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   31ab5:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   31ac0:	c5 fb 59 54 c5 00    	vmulsd xmm2,xmm0,QWORD PTR [rbp+rax*8+0x0]
   31ac6:	48 63 14 83          	movsxd rdx,DWORD PTR [rbx+rax*4]
   31aca:	48 83 c0 01          	add    rax,0x1
   31ace:	c4 c1 7b 10 0c d6    	vmovsd xmm1,QWORD PTR [r14+rdx*8]
   31ad4:	c5 f3 5c ca          	vsubsd xmm1,xmm1,xmm2
   31ad8:	c4 c1 7b 11 0c d6    	vmovsd QWORD PTR [r14+rdx*8],xmm1
   31ade:	39 c1                	cmp    ecx,eax
   31ae0:	7f de                	jg     31ac0 <void gsExperiment::minimal8Avx512<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x240>
   31ae2:	c4 c1 7b 11 04 74    	vmovsd QWORD PTR [r12+rsi*2],xmm0
   31ae8:	48 83 c6 04          	add    rsi,0x4
   31aec:	4c 39 de             	cmp    rsi,r11
   31aef:	0f 85 ab fe ff ff    	jne    319a0 <void gsExperiment::minimal8Avx512<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x120>
   31af5:	c5 f8 77             	vzeroupper
   31af8:	48 83 ec 08          	sub    rsp,0x8
   31afc:	49 89 e8             	mov    r8,rbp
   31aff:	48 89 d9             	mov    rcx,rbx
   31b02:	4c 89 f6             	mov    rsi,r14
   31b05:	8b 44 24 34          	mov    eax,DWORD PTR [rsp+0x34]
   31b09:	4c 89 e7             	mov    rdi,r12
   31b0c:	50                   	push   rax
   31b0d:	8b 44 24 44          	mov    eax,DWORD PTR [rsp+0x44]
   31b11:	50                   	push   rax
   31b12:	8b 44 24 40          	mov    eax,DWORD PTR [rsp+0x40]
   31b16:	50                   	push   rax
   31b17:	48 8b 54 24 28       	mov    rdx,QWORD PTR [rsp+0x28]
   31b1c:	4c 89 4c 24 30       	mov    QWORD PTR [rsp+0x30],r9
   31b21:	e8 9a a4 ff ff       	call   2bfc0 <gsExperiment::optimizedTerminalRowsIsolated(double*, double*, int const*, int const*, double const*, double const*, int, int, int)>
   31b26:	83 44 24 24 01       	add    DWORD PTR [rsp+0x24],0x1
   31b2b:	8b 44 24 24          	mov    eax,DWORD PTR [rsp+0x24]
   31b2f:	48 83 c4 20          	add    rsp,0x20
   31b33:	39 44 24 30          	cmp    DWORD PTR [rsp+0x30],eax
   31b37:	4c 8b 4c 24 10       	mov    r9,QWORD PTR [rsp+0x10]
   31b3c:	0f 85 1e fe ff ff    	jne    31960 <void gsExperiment::minimal8Avx512<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xe0>
   31b42:	48 83 c4 48          	add    rsp,0x48
   31b46:	5b                   	pop    rbx
   31b47:	5d                   	pop    rbp
   31b48:	41 5c                	pop    r12
   31b4a:	41 5d                	pop    r13
   31b4c:	41 5e                	pop    r14
   31b4e:	41 5f                	pop    r15
   31b50:	c3                   	ret
   31b51:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   31b58:	c4 c1 7b 5e 04 71    	vdivsd xmm0,xmm0,QWORD PTR [r9+rsi*2]
   31b5e:	c4 c1 7b 11 04 74    	vmovsd QWORD PTR [r12+rsi*2],xmm0
   31b64:	48 83 c6 04          	add    rsi,0x4
   31b68:	4c 39 de             	cmp    rsi,r11
   31b6b:	0f 85 2f fe ff ff    	jne    319a0 <void gsExperiment::minimal8Avx512<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x120>
   31b71:	eb 82                	jmp    31af5 <void gsExperiment::minimal8Avx512<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x275>
   31b73:	48 89 ca             	mov    rdx,rcx
   31b76:	e9 67 fd ff ff       	jmp    318e2 <void gsExperiment::minimal8Avx512<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x62>
   31b7b:	0f 85 05 fe ff ff    	jne    31986 <void gsExperiment::minimal8Avx512<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x106>
   31b81:	48 8b 44 24 20       	mov    rax,QWORD PTR [rsp+0x20]
   31b86:	c5 fb 10 00          	vmovsd xmm0,QWORD PTR [rax]
   31b8a:	c4 c1 7b 11 06       	vmovsd QWORD PTR [r14],xmm0
   31b8f:	e9 f2 fd ff ff       	jmp    31986 <void gsExperiment::minimal8Avx512<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x106>
   31b94:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   31b9e:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   31ba8:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   31bb2:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   31bbc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   31bc0:	f3 0f 1e fa          	endbr64
   31bc4:	85 c9                	test   ecx,ecx
   31bc6:	0f 8e 79 02 00 00    	jle    31e45 <void gsExperiment::cacheHybridM8<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x285>
   31bcc:	41 57                	push   r15
   31bce:	4c 89 c0             	mov    rax,r8
   31bd1:	49 89 d0             	mov    r8,rdx
   31bd4:	48 89 f2             	mov    rdx,rsi
   31bd7:	41 56                	push   r14
   31bd9:	41 55                	push   r13
   31bdb:	41 54                	push   r12
   31bdd:	45 31 e4             	xor    r12d,r12d
   31be0:	55                   	push   rbp
   31be1:	53                   	push   rbx
   31be2:	48 83 ec 48          	sub    rsp,0x48
   31be6:	44 8b 1e             	mov    r11d,DWORD PTR [rsi]
   31be9:	4c 8b 6a 50          	mov    r13,QWORD PTR [rdx+0x50]
   31bed:	4c 8b 52 38          	mov    r10,QWORD PTR [rdx+0x38]
   31bf1:	48 8b 5a 68          	mov    rbx,QWORD PTR [rdx+0x68]
   31bf5:	89 4c 24 3c          	mov    DWORD PTR [rsp+0x3c],ecx
   31bf9:	48 8b 4e 20          	mov    rcx,QWORD PTR [rsi+0x20]
   31bfd:	48 8b 76 28          	mov    rsi,QWORD PTR [rsi+0x28]
   31c01:	49 63 d3             	movsxd rdx,r11d
   31c04:	44 89 5c 24 38       	mov    DWORD PTR [rsp+0x38],r11d
   31c09:	48 8b 2f             	mov    rbp,QWORD PTR [rdi]
   31c0c:	48 8d 3c d5 00 00 00 00 	lea    rdi,[rdx*8+0x0]
   31c14:	4c 89 54 24 10       	mov    QWORD PTR [rsp+0x10],r10
   31c19:	48 29 ce             	sub    rsi,rcx
   31c1c:	48 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],rdi
   31c21:	4c 8b 30             	mov    r14,QWORD PTR [rax]
   31c24:	48 c1 fe 02          	sar    rsi,0x2
   31c28:	c7 44 24 30 00 00 00 00 	mov    DWORD PTR [rsp+0x30],0x0
   31c30:	89 74 24 34          	mov    DWORD PTR [rsp+0x34],esi
   31c34:	49 8b 30             	mov    rsi,QWORD PTR [r8]
   31c37:	48 89 44 24 18       	mov    QWORD PTR [rsp+0x18],rax
   31c3c:	48 89 74 24 28       	mov    QWORD PTR [rsp+0x28],rsi
   31c41:	4c 89 6c 24 08       	mov    QWORD PTR [rsp+0x8],r13
   31c46:	49 89 ed             	mov    r13,rbp
   31c49:	48 89 cd             	mov    rbp,rcx
   31c4c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   31c50:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
   31c55:	48 83 fa 08          	cmp    rdx,0x8
   31c59:	0f 8e cd 01 00 00    	jle    31e2c <void gsExperiment::cacheHybridM8<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x26c>
   31c5f:	48 8b 74 24 28       	mov    rsi,QWORD PTR [rsp+0x28]
   31c64:	4c 89 f7             	mov    rdi,r14
   31c67:	e8 34 3f fd ff       	call   5ba0 <memmove@plt>
   31c6c:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
   31c71:	4c 8d 3d 08 3d 04 00 	lea    r15,[rip+0x43d08]        # 75980 <gsExperiment::overlappingMasks>
   31c78:	48 63 40 18          	movsxd rax,DWORD PTR [rax+0x18]
   31c7c:	85 c0                	test   eax,eax
   31c7e:	0f 8e 3a 01 00 00    	jle    31dbe <void gsExperiment::cacheHybridM8<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x1fe>
   31c84:	4c 8b 4c 24 08       	mov    r9,QWORD PTR [rsp+0x8]
   31c89:	4c 8b 54 24 10       	mov    r10,QWORD PTR [rsp+0x10]
   31c8e:	4c 8d 04 85 00 00 00 00 	lea    r8,[rax*4+0x0]
   31c96:	31 f6                	xor    esi,esi
   31c98:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   31ca0:	49 63 14 32          	movsxd rdx,DWORD PTR [r10+rsi*1]
   31ca4:	41 8b 44 32 04       	mov    eax,DWORD PTR [r10+rsi*1+0x4]
   31ca9:	c4 c1 7b 10 04 76    	vmovsd xmm0,QWORD PTR [r14+rsi*2]
   31caf:	39 d0                	cmp    eax,edx
   31cb1:	0f 8e 59 01 00 00    	jle    31e10 <void gsExperiment::cacheHybridM8<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x250>
   31cb7:	48 89 d1             	mov    rcx,rdx
   31cba:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   31cc0:	48 63 7c 8d 00       	movsxd rdi,DWORD PTR [rbp+rcx*4+0x0]
   31cc5:	c4 c1 7b 10 4c fd 00 	vmovsd xmm1,QWORD PTR [r13+rdi*8+0x0]
   31ccc:	c5 f3 59 0c cb       	vmulsd xmm1,xmm1,QWORD PTR [rbx+rcx*8]
   31cd1:	48 63 7c 8d 04       	movsxd rdi,DWORD PTR [rbp+rcx*4+0x4]
   31cd6:	c4 c1 7b 10 54 fd 00 	vmovsd xmm2,QWORD PTR [r13+rdi*8+0x0]
   31cdd:	c5 eb 59 54 cb 08    	vmulsd xmm2,xmm2,QWORD PTR [rbx+rcx*8+0x8]
   31ce3:	48 63 7c 8d 08       	movsxd rdi,DWORD PTR [rbp+rcx*4+0x8]
   31ce8:	c4 c1 7b 10 5c fd 00 	vmovsd xmm3,QWORD PTR [r13+rdi*8+0x0]
   31cef:	48 63 7c 8d 0c       	movsxd rdi,DWORD PTR [rbp+rcx*4+0xc]
   31cf4:	c4 c1 61 16 5c fd 00 	vmovhpd xmm3,xmm3,QWORD PTR [r13+rdi*8+0x0]
   31cfb:	c5 e1 59 5c cb 10    	vmulpd xmm3,xmm3,XMMWORD PTR [rbx+rcx*8+0x10]
   31d01:	67 8d 79 04          	lea    edi,[ecx+0x4]
   31d05:	29 c7                	sub    edi,eax
   31d07:	41 0f 48 fc          	cmovs  edi,r12d
   31d0b:	c4 c1 71 54 0c ff    	vandpd xmm1,xmm1,XMMWORD PTR [r15+rdi*8]
   31d11:	c4 c1 69 54 54 ff 08 	vandpd xmm2,xmm2,XMMWORD PTR [r15+rdi*8+0x8]
   31d18:	c4 c1 61 54 5c ff 10 	vandpd xmm3,xmm3,XMMWORD PTR [r15+rdi*8+0x10]
   31d1f:	c5 fb 5c c1          	vsubsd xmm0,xmm0,xmm1
   31d23:	c5 fb 5c c2          	vsubsd xmm0,xmm0,xmm2
   31d27:	c5 fb 5c c3          	vsubsd xmm0,xmm0,xmm3
   31d2b:	c5 e1 15 db          	vunpckhpd xmm3,xmm3,xmm3
   31d2f:	c5 fb 5c c3          	vsubsd xmm0,xmm0,xmm3
   31d33:	48 83 c1 04          	add    rcx,0x4
   31d37:	39 c8                	cmp    eax,ecx
   31d39:	7f 85                	jg     31cc0 <void gsExperiment::cacheHybridM8<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x100>
   31d3b:	c4 c1 7b 5e 04 71    	vdivsd xmm0,xmm0,QWORD PTR [r9+rsi*2]
   31d41:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   31d49:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   31d54:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   31d5f:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   31d6a:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   31d75:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   31d80:	c5 fb 59 14 d3       	vmulsd xmm2,xmm0,QWORD PTR [rbx+rdx*8]
   31d85:	48 63 4c 95 00       	movsxd rcx,DWORD PTR [rbp+rdx*4+0x0]
   31d8a:	48 83 c2 01          	add    rdx,0x1
   31d8e:	c4 c1 7b 10 0c ce    	vmovsd xmm1,QWORD PTR [r14+rcx*8]
   31d94:	c5 f3 5c ca          	vsubsd xmm1,xmm1,xmm2
   31d98:	c4 c1 7b 11 0c ce    	vmovsd QWORD PTR [r14+rcx*8],xmm1
   31d9e:	39 d0                	cmp    eax,edx
   31da0:	7f de                	jg     31d80 <void gsExperiment::cacheHybridM8<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x1c0>
   31da2:	c4 c1 7b 11 44 75 00 	vmovsd QWORD PTR [r13+rsi*2+0x0],xmm0
   31da9:	48 83 c6 04          	add    rsi,0x4
   31dad:	4c 39 c6             	cmp    rsi,r8
   31db0:	0f 85 ea fe ff ff    	jne    31ca0 <void gsExperiment::cacheHybridM8<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xe0>
   31db6:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
   31dbb:	8b 40 18             	mov    eax,DWORD PTR [rax+0x18]
   31dbe:	48 83 ec 08          	sub    rsp,0x8
   31dc2:	49 89 d8             	mov    r8,rbx
   31dc5:	48 89 e9             	mov    rcx,rbp
   31dc8:	4c 89 f6             	mov    rsi,r14
   31dcb:	8b 7c 24 3c          	mov    edi,DWORD PTR [rsp+0x3c]
   31dcf:	57                   	push   rdi
   31dd0:	8b 7c 24 48          	mov    edi,DWORD PTR [rsp+0x48]
   31dd4:	57                   	push   rdi
   31dd5:	4c 89 ef             	mov    rdi,r13
   31dd8:	50                   	push   rax
   31dd9:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   31dde:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
   31de3:	e8 d8 b3 ff ff       	call   2d1c0 <gsExperiment::scalarProductTerminalM74d(double*, double*, int const*, int const*, double const*, double const*, int, int, int)>
   31de8:	83 44 24 50 01       	add    DWORD PTR [rsp+0x50],0x1
   31ded:	8b 44 24 50          	mov    eax,DWORD PTR [rsp+0x50]
   31df1:	48 83 c4 20          	add    rsp,0x20
   31df5:	39 44 24 3c          	cmp    DWORD PTR [rsp+0x3c],eax
   31df9:	0f 85 51 fe ff ff    	jne    31c50 <void gsExperiment::cacheHybridM8<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x90>
   31dff:	48 83 c4 48          	add    rsp,0x48
   31e03:	5b                   	pop    rbx
   31e04:	5d                   	pop    rbp
   31e05:	41 5c                	pop    r12
   31e07:	41 5d                	pop    r13
   31e09:	41 5e                	pop    r14
   31e0b:	41 5f                	pop    r15
   31e0d:	c3                   	ret
   31e0e:	66 90                	xchg   ax,ax
   31e10:	c4 c1 7b 5e 04 71    	vdivsd xmm0,xmm0,QWORD PTR [r9+rsi*2]
   31e16:	c4 c1 7b 11 44 75 00 	vmovsd QWORD PTR [r13+rsi*2+0x0],xmm0
   31e1d:	48 83 c6 04          	add    rsi,0x4
   31e21:	4c 39 c6             	cmp    rsi,r8
   31e24:	0f 85 76 fe ff ff    	jne    31ca0 <void gsExperiment::cacheHybridM8<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xe0>
   31e2a:	eb 8a                	jmp    31db6 <void gsExperiment::cacheHybridM8<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x1f6>
   31e2c:	0f 85 3a fe ff ff    	jne    31c6c <void gsExperiment::cacheHybridM8<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xac>
   31e32:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   31e37:	c5 fb 10 00          	vmovsd xmm0,QWORD PTR [rax]
   31e3b:	c4 c1 7b 11 06       	vmovsd QWORD PTR [r14],xmm0
   31e40:	e9 27 fe ff ff       	jmp    31c6c <void gsExperiment::cacheHybridM8<0>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xac>
   31e45:	c3                   	ret
   31e46:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   31e50:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   31e5a:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   31e64:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   31e6e:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   31e78:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   31e80:	f3 0f 1e fa          	endbr64
   31e84:	85 c9                	test   ecx,ecx
   31e86:	0f 8e 79 02 00 00    	jle    32105 <void gsExperiment::cacheHybridM8<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x285>
   31e8c:	41 57                	push   r15
   31e8e:	4c 89 c0             	mov    rax,r8
   31e91:	49 89 d0             	mov    r8,rdx
   31e94:	48 89 f2             	mov    rdx,rsi
   31e97:	41 56                	push   r14
   31e99:	41 55                	push   r13
   31e9b:	41 54                	push   r12
   31e9d:	45 31 e4             	xor    r12d,r12d
   31ea0:	55                   	push   rbp
   31ea1:	53                   	push   rbx
   31ea2:	48 83 ec 48          	sub    rsp,0x48
   31ea6:	44 8b 1e             	mov    r11d,DWORD PTR [rsi]
   31ea9:	4c 8b 6a 50          	mov    r13,QWORD PTR [rdx+0x50]
   31ead:	4c 8b 52 38          	mov    r10,QWORD PTR [rdx+0x38]
   31eb1:	48 8b 5a 68          	mov    rbx,QWORD PTR [rdx+0x68]
   31eb5:	89 4c 24 3c          	mov    DWORD PTR [rsp+0x3c],ecx
   31eb9:	48 8b 4e 20          	mov    rcx,QWORD PTR [rsi+0x20]
   31ebd:	48 8b 76 28          	mov    rsi,QWORD PTR [rsi+0x28]
   31ec1:	49 63 d3             	movsxd rdx,r11d
   31ec4:	44 89 5c 24 38       	mov    DWORD PTR [rsp+0x38],r11d
   31ec9:	48 8b 2f             	mov    rbp,QWORD PTR [rdi]
   31ecc:	48 8d 3c d5 00 00 00 00 	lea    rdi,[rdx*8+0x0]
   31ed4:	4c 89 54 24 10       	mov    QWORD PTR [rsp+0x10],r10
   31ed9:	48 29 ce             	sub    rsi,rcx
   31edc:	48 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],rdi
   31ee1:	4c 8b 30             	mov    r14,QWORD PTR [rax]
   31ee4:	48 c1 fe 02          	sar    rsi,0x2
   31ee8:	c7 44 24 30 00 00 00 00 	mov    DWORD PTR [rsp+0x30],0x0
   31ef0:	89 74 24 34          	mov    DWORD PTR [rsp+0x34],esi
   31ef4:	49 8b 30             	mov    rsi,QWORD PTR [r8]
   31ef7:	48 89 44 24 18       	mov    QWORD PTR [rsp+0x18],rax
   31efc:	48 89 74 24 28       	mov    QWORD PTR [rsp+0x28],rsi
   31f01:	4c 89 6c 24 08       	mov    QWORD PTR [rsp+0x8],r13
   31f06:	49 89 ed             	mov    r13,rbp
   31f09:	48 89 cd             	mov    rbp,rcx
   31f0c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   31f10:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
   31f15:	48 83 fa 08          	cmp    rdx,0x8
   31f19:	0f 8e cd 01 00 00    	jle    320ec <void gsExperiment::cacheHybridM8<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x26c>
   31f1f:	48 8b 74 24 28       	mov    rsi,QWORD PTR [rsp+0x28]
   31f24:	4c 89 f7             	mov    rdi,r14
   31f27:	e8 74 3c fd ff       	call   5ba0 <memmove@plt>
   31f2c:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
   31f31:	4c 8d 3d 48 3a 04 00 	lea    r15,[rip+0x43a48]        # 75980 <gsExperiment::overlappingMasks>
   31f38:	48 63 40 18          	movsxd rax,DWORD PTR [rax+0x18]
   31f3c:	85 c0                	test   eax,eax
   31f3e:	0f 8e 3a 01 00 00    	jle    3207e <void gsExperiment::cacheHybridM8<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x1fe>
   31f44:	4c 8b 4c 24 08       	mov    r9,QWORD PTR [rsp+0x8]
   31f49:	4c 8b 54 24 10       	mov    r10,QWORD PTR [rsp+0x10]
   31f4e:	4c 8d 04 85 00 00 00 00 	lea    r8,[rax*4+0x0]
   31f56:	31 f6                	xor    esi,esi
   31f58:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   31f60:	49 63 14 32          	movsxd rdx,DWORD PTR [r10+rsi*1]
   31f64:	41 8b 44 32 04       	mov    eax,DWORD PTR [r10+rsi*1+0x4]
   31f69:	c4 c1 7b 10 04 76    	vmovsd xmm0,QWORD PTR [r14+rsi*2]
   31f6f:	39 d0                	cmp    eax,edx
   31f71:	0f 8e 59 01 00 00    	jle    320d0 <void gsExperiment::cacheHybridM8<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x250>
   31f77:	48 89 d1             	mov    rcx,rdx
   31f7a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   31f80:	48 63 7c 8d 00       	movsxd rdi,DWORD PTR [rbp+rcx*4+0x0]
   31f85:	c4 c1 7b 10 5c fd 00 	vmovsd xmm3,QWORD PTR [r13+rdi*8+0x0]
   31f8c:	48 63 7c 8d 04       	movsxd rdi,DWORD PTR [rbp+rcx*4+0x4]
   31f91:	c4 c1 61 16 5c fd 00 	vmovhpd xmm3,xmm3,QWORD PTR [r13+rdi*8+0x0]
   31f98:	c5 e1 59 1c cb       	vmulpd xmm3,xmm3,XMMWORD PTR [rbx+rcx*8]
   31f9d:	48 63 7c 8d 08       	movsxd rdi,DWORD PTR [rbp+rcx*4+0x8]
   31fa2:	c4 c1 7b 10 4c fd 00 	vmovsd xmm1,QWORD PTR [r13+rdi*8+0x0]
   31fa9:	c5 f3 59 4c cb 10    	vmulsd xmm1,xmm1,QWORD PTR [rbx+rcx*8+0x10]
   31faf:	48 63 7c 8d 0c       	movsxd rdi,DWORD PTR [rbp+rcx*4+0xc]
   31fb4:	c4 c1 7b 10 54 fd 00 	vmovsd xmm2,QWORD PTR [r13+rdi*8+0x0]
   31fbb:	c5 eb 59 54 cb 18    	vmulsd xmm2,xmm2,QWORD PTR [rbx+rcx*8+0x18]
   31fc1:	67 8d 79 04          	lea    edi,[ecx+0x4]
   31fc5:	29 c7                	sub    edi,eax
   31fc7:	41 0f 48 fc          	cmovs  edi,r12d
   31fcb:	c4 c1 61 54 1c ff    	vandpd xmm3,xmm3,XMMWORD PTR [r15+rdi*8]
   31fd1:	c4 c1 71 54 4c ff 10 	vandpd xmm1,xmm1,XMMWORD PTR [r15+rdi*8+0x10]
   31fd8:	c4 c1 69 54 54 ff 18 	vandpd xmm2,xmm2,XMMWORD PTR [r15+rdi*8+0x18]
   31fdf:	c5 fb 5c c3          	vsubsd xmm0,xmm0,xmm3
   31fe3:	c5 e1 15 db          	vunpckhpd xmm3,xmm3,xmm3
   31fe7:	c5 fb 5c c3          	vsubsd xmm0,xmm0,xmm3
   31feb:	c5 fb 5c c1          	vsubsd xmm0,xmm0,xmm1
   31fef:	c5 fb 5c c2          	vsubsd xmm0,xmm0,xmm2
   31ff3:	48 83 c1 04          	add    rcx,0x4
   31ff7:	39 c8                	cmp    eax,ecx
   31ff9:	7f 85                	jg     31f80 <void gsExperiment::cacheHybridM8<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x100>
   31ffb:	c4 c1 7b 5e 04 71    	vdivsd xmm0,xmm0,QWORD PTR [r9+rsi*2]
   32001:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   32009:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   32014:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   3201f:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   3202a:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   32035:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   32040:	c5 fb 59 14 d3       	vmulsd xmm2,xmm0,QWORD PTR [rbx+rdx*8]
   32045:	48 63 4c 95 00       	movsxd rcx,DWORD PTR [rbp+rdx*4+0x0]
   3204a:	48 83 c2 01          	add    rdx,0x1
   3204e:	c4 c1 7b 10 0c ce    	vmovsd xmm1,QWORD PTR [r14+rcx*8]
   32054:	c5 f3 5c ca          	vsubsd xmm1,xmm1,xmm2
   32058:	c4 c1 7b 11 0c ce    	vmovsd QWORD PTR [r14+rcx*8],xmm1
   3205e:	39 d0                	cmp    eax,edx
   32060:	7f de                	jg     32040 <void gsExperiment::cacheHybridM8<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x1c0>
   32062:	c4 c1 7b 11 44 75 00 	vmovsd QWORD PTR [r13+rsi*2+0x0],xmm0
   32069:	48 83 c6 04          	add    rsi,0x4
   3206d:	4c 39 c6             	cmp    rsi,r8
   32070:	0f 85 ea fe ff ff    	jne    31f60 <void gsExperiment::cacheHybridM8<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xe0>
   32076:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
   3207b:	8b 40 18             	mov    eax,DWORD PTR [rax+0x18]
   3207e:	48 83 ec 08          	sub    rsp,0x8
   32082:	49 89 d8             	mov    r8,rbx
   32085:	48 89 e9             	mov    rcx,rbp
   32088:	4c 89 f6             	mov    rsi,r14
   3208b:	8b 7c 24 3c          	mov    edi,DWORD PTR [rsp+0x3c]
   3208f:	57                   	push   rdi
   32090:	8b 7c 24 48          	mov    edi,DWORD PTR [rsp+0x48]
   32094:	57                   	push   rdi
   32095:	4c 89 ef             	mov    rdi,r13
   32098:	50                   	push   rax
   32099:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   3209e:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
   320a3:	e8 18 b1 ff ff       	call   2d1c0 <gsExperiment::scalarProductTerminalM74d(double*, double*, int const*, int const*, double const*, double const*, int, int, int)>
   320a8:	83 44 24 50 01       	add    DWORD PTR [rsp+0x50],0x1
   320ad:	8b 44 24 50          	mov    eax,DWORD PTR [rsp+0x50]
   320b1:	48 83 c4 20          	add    rsp,0x20
   320b5:	39 44 24 3c          	cmp    DWORD PTR [rsp+0x3c],eax
   320b9:	0f 85 51 fe ff ff    	jne    31f10 <void gsExperiment::cacheHybridM8<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x90>
   320bf:	48 83 c4 48          	add    rsp,0x48
   320c3:	5b                   	pop    rbx
   320c4:	5d                   	pop    rbp
   320c5:	41 5c                	pop    r12
   320c7:	41 5d                	pop    r13
   320c9:	41 5e                	pop    r14
   320cb:	41 5f                	pop    r15
   320cd:	c3                   	ret
   320ce:	66 90                	xchg   ax,ax
   320d0:	c4 c1 7b 5e 04 71    	vdivsd xmm0,xmm0,QWORD PTR [r9+rsi*2]
   320d6:	c4 c1 7b 11 44 75 00 	vmovsd QWORD PTR [r13+rsi*2+0x0],xmm0
   320dd:	48 83 c6 04          	add    rsi,0x4
   320e1:	4c 39 c6             	cmp    rsi,r8
   320e4:	0f 85 76 fe ff ff    	jne    31f60 <void gsExperiment::cacheHybridM8<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xe0>
   320ea:	eb 8a                	jmp    32076 <void gsExperiment::cacheHybridM8<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x1f6>
   320ec:	0f 85 3a fe ff ff    	jne    31f2c <void gsExperiment::cacheHybridM8<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xac>
   320f2:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   320f7:	c5 fb 10 00          	vmovsd xmm0,QWORD PTR [rax]
   320fb:	c4 c1 7b 11 06       	vmovsd QWORD PTR [r14],xmm0
   32100:	e9 27 fe ff ff       	jmp    31f2c <void gsExperiment::cacheHybridM8<1>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xac>
   32105:	c3                   	ret
   32106:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   32110:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   3211a:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   32124:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   3212e:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   32138:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   32140:	f3 0f 1e fa          	endbr64
   32144:	85 c9                	test   ecx,ecx
   32146:	0f 8e 79 02 00 00    	jle    323c5 <void gsExperiment::cacheHybridM8<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x285>
   3214c:	41 57                	push   r15
   3214e:	4c 89 c0             	mov    rax,r8
   32151:	49 89 d0             	mov    r8,rdx
   32154:	48 89 f2             	mov    rdx,rsi
   32157:	41 56                	push   r14
   32159:	41 55                	push   r13
   3215b:	41 54                	push   r12
   3215d:	45 31 e4             	xor    r12d,r12d
   32160:	55                   	push   rbp
   32161:	53                   	push   rbx
   32162:	48 83 ec 48          	sub    rsp,0x48
   32166:	44 8b 1e             	mov    r11d,DWORD PTR [rsi]
   32169:	4c 8b 6a 50          	mov    r13,QWORD PTR [rdx+0x50]
   3216d:	4c 8b 52 38          	mov    r10,QWORD PTR [rdx+0x38]
   32171:	48 8b 5a 68          	mov    rbx,QWORD PTR [rdx+0x68]
   32175:	89 4c 24 3c          	mov    DWORD PTR [rsp+0x3c],ecx
   32179:	48 8b 4e 20          	mov    rcx,QWORD PTR [rsi+0x20]
   3217d:	48 8b 76 28          	mov    rsi,QWORD PTR [rsi+0x28]
   32181:	49 63 d3             	movsxd rdx,r11d
   32184:	44 89 5c 24 38       	mov    DWORD PTR [rsp+0x38],r11d
   32189:	48 8b 2f             	mov    rbp,QWORD PTR [rdi]
   3218c:	48 8d 3c d5 00 00 00 00 	lea    rdi,[rdx*8+0x0]
   32194:	4c 89 54 24 10       	mov    QWORD PTR [rsp+0x10],r10
   32199:	48 29 ce             	sub    rsi,rcx
   3219c:	48 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],rdi
   321a1:	4c 8b 30             	mov    r14,QWORD PTR [rax]
   321a4:	48 c1 fe 02          	sar    rsi,0x2
   321a8:	c7 44 24 30 00 00 00 00 	mov    DWORD PTR [rsp+0x30],0x0
   321b0:	89 74 24 34          	mov    DWORD PTR [rsp+0x34],esi
   321b4:	49 8b 30             	mov    rsi,QWORD PTR [r8]
   321b7:	48 89 44 24 18       	mov    QWORD PTR [rsp+0x18],rax
   321bc:	48 89 74 24 28       	mov    QWORD PTR [rsp+0x28],rsi
   321c1:	4c 89 6c 24 08       	mov    QWORD PTR [rsp+0x8],r13
   321c6:	49 89 ed             	mov    r13,rbp
   321c9:	48 89 cd             	mov    rbp,rcx
   321cc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   321d0:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
   321d5:	48 83 fa 08          	cmp    rdx,0x8
   321d9:	0f 8e cd 01 00 00    	jle    323ac <void gsExperiment::cacheHybridM8<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x26c>
   321df:	48 8b 74 24 28       	mov    rsi,QWORD PTR [rsp+0x28]
   321e4:	4c 89 f7             	mov    rdi,r14
   321e7:	e8 b4 39 fd ff       	call   5ba0 <memmove@plt>
   321ec:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
   321f1:	4c 8d 3d 88 37 04 00 	lea    r15,[rip+0x43788]        # 75980 <gsExperiment::overlappingMasks>
   321f8:	48 63 40 18          	movsxd rax,DWORD PTR [rax+0x18]
   321fc:	85 c0                	test   eax,eax
   321fe:	0f 8e 3a 01 00 00    	jle    3233e <void gsExperiment::cacheHybridM8<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x1fe>
   32204:	4c 8b 4c 24 08       	mov    r9,QWORD PTR [rsp+0x8]
   32209:	4c 8b 54 24 10       	mov    r10,QWORD PTR [rsp+0x10]
   3220e:	4c 8d 04 85 00 00 00 00 	lea    r8,[rax*4+0x0]
   32216:	31 f6                	xor    esi,esi
   32218:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   32220:	49 63 14 32          	movsxd rdx,DWORD PTR [r10+rsi*1]
   32224:	41 8b 44 32 04       	mov    eax,DWORD PTR [r10+rsi*1+0x4]
   32229:	c4 c1 7b 10 04 76    	vmovsd xmm0,QWORD PTR [r14+rsi*2]
   3222f:	39 d0                	cmp    eax,edx
   32231:	0f 8e 59 01 00 00    	jle    32390 <void gsExperiment::cacheHybridM8<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x250>
   32237:	48 89 d1             	mov    rcx,rdx
   3223a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   32240:	48 63 7c 8d 00       	movsxd rdi,DWORD PTR [rbp+rcx*4+0x0]
   32245:	c4 c1 7b 10 4c fd 00 	vmovsd xmm1,QWORD PTR [r13+rdi*8+0x0]
   3224c:	c5 f3 59 0c cb       	vmulsd xmm1,xmm1,QWORD PTR [rbx+rcx*8]
   32251:	48 63 7c 8d 04       	movsxd rdi,DWORD PTR [rbp+rcx*4+0x4]
   32256:	c4 c1 7b 10 5c fd 00 	vmovsd xmm3,QWORD PTR [r13+rdi*8+0x0]
   3225d:	48 63 7c 8d 08       	movsxd rdi,DWORD PTR [rbp+rcx*4+0x8]
   32262:	c4 c1 61 16 5c fd 00 	vmovhpd xmm3,xmm3,QWORD PTR [r13+rdi*8+0x0]
   32269:	c5 e1 59 5c cb 08    	vmulpd xmm3,xmm3,XMMWORD PTR [rbx+rcx*8+0x8]
   3226f:	48 63 7c 8d 0c       	movsxd rdi,DWORD PTR [rbp+rcx*4+0xc]
   32274:	c4 c1 7b 10 54 fd 00 	vmovsd xmm2,QWORD PTR [r13+rdi*8+0x0]
   3227b:	c5 eb 59 54 cb 18    	vmulsd xmm2,xmm2,QWORD PTR [rbx+rcx*8+0x18]
   32281:	67 8d 79 04          	lea    edi,[ecx+0x4]
   32285:	29 c7                	sub    edi,eax
   32287:	41 0f 48 fc          	cmovs  edi,r12d
   3228b:	c4 c1 71 54 0c ff    	vandpd xmm1,xmm1,XMMWORD PTR [r15+rdi*8]
   32291:	c4 c1 61 54 5c ff 08 	vandpd xmm3,xmm3,XMMWORD PTR [r15+rdi*8+0x8]
   32298:	c4 c1 69 54 54 ff 18 	vandpd xmm2,xmm2,XMMWORD PTR [r15+rdi*8+0x18]
   3229f:	c5 fb 5c c1          	vsubsd xmm0,xmm0,xmm1
   322a3:	c5 fb 5c c3          	vsubsd xmm0,xmm0,xmm3
   322a7:	c5 e1 15 db          	vunpckhpd xmm3,xmm3,xmm3
   322ab:	c5 fb 5c c3          	vsubsd xmm0,xmm0,xmm3
   322af:	c5 fb 5c c2          	vsubsd xmm0,xmm0,xmm2
   322b3:	48 83 c1 04          	add    rcx,0x4
   322b7:	39 c8                	cmp    eax,ecx
   322b9:	7f 85                	jg     32240 <void gsExperiment::cacheHybridM8<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x100>
   322bb:	c4 c1 7b 5e 04 71    	vdivsd xmm0,xmm0,QWORD PTR [r9+rsi*2]
   322c1:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   322c9:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   322d4:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   322df:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   322ea:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   322f5:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   32300:	c5 fb 59 14 d3       	vmulsd xmm2,xmm0,QWORD PTR [rbx+rdx*8]
   32305:	48 63 4c 95 00       	movsxd rcx,DWORD PTR [rbp+rdx*4+0x0]
   3230a:	48 83 c2 01          	add    rdx,0x1
   3230e:	c4 c1 7b 10 0c ce    	vmovsd xmm1,QWORD PTR [r14+rcx*8]
   32314:	c5 f3 5c ca          	vsubsd xmm1,xmm1,xmm2
   32318:	c4 c1 7b 11 0c ce    	vmovsd QWORD PTR [r14+rcx*8],xmm1
   3231e:	39 d0                	cmp    eax,edx
   32320:	7f de                	jg     32300 <void gsExperiment::cacheHybridM8<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x1c0>
   32322:	c4 c1 7b 11 44 75 00 	vmovsd QWORD PTR [r13+rsi*2+0x0],xmm0
   32329:	48 83 c6 04          	add    rsi,0x4
   3232d:	4c 39 c6             	cmp    rsi,r8
   32330:	0f 85 ea fe ff ff    	jne    32220 <void gsExperiment::cacheHybridM8<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xe0>
   32336:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
   3233b:	8b 40 18             	mov    eax,DWORD PTR [rax+0x18]
   3233e:	48 83 ec 08          	sub    rsp,0x8
   32342:	49 89 d8             	mov    r8,rbx
   32345:	48 89 e9             	mov    rcx,rbp
   32348:	4c 89 f6             	mov    rsi,r14
   3234b:	8b 7c 24 3c          	mov    edi,DWORD PTR [rsp+0x3c]
   3234f:	57                   	push   rdi
   32350:	8b 7c 24 48          	mov    edi,DWORD PTR [rsp+0x48]
   32354:	57                   	push   rdi
   32355:	4c 89 ef             	mov    rdi,r13
   32358:	50                   	push   rax
   32359:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   3235e:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
   32363:	e8 58 ae ff ff       	call   2d1c0 <gsExperiment::scalarProductTerminalM74d(double*, double*, int const*, int const*, double const*, double const*, int, int, int)>
   32368:	83 44 24 50 01       	add    DWORD PTR [rsp+0x50],0x1
   3236d:	8b 44 24 50          	mov    eax,DWORD PTR [rsp+0x50]
   32371:	48 83 c4 20          	add    rsp,0x20
   32375:	39 44 24 3c          	cmp    DWORD PTR [rsp+0x3c],eax
   32379:	0f 85 51 fe ff ff    	jne    321d0 <void gsExperiment::cacheHybridM8<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x90>
   3237f:	48 83 c4 48          	add    rsp,0x48
   32383:	5b                   	pop    rbx
   32384:	5d                   	pop    rbp
   32385:	41 5c                	pop    r12
   32387:	41 5d                	pop    r13
   32389:	41 5e                	pop    r14
   3238b:	41 5f                	pop    r15
   3238d:	c3                   	ret
   3238e:	66 90                	xchg   ax,ax
   32390:	c4 c1 7b 5e 04 71    	vdivsd xmm0,xmm0,QWORD PTR [r9+rsi*2]
   32396:	c4 c1 7b 11 44 75 00 	vmovsd QWORD PTR [r13+rsi*2+0x0],xmm0
   3239d:	48 83 c6 04          	add    rsi,0x4
   323a1:	4c 39 c6             	cmp    rsi,r8
   323a4:	0f 85 76 fe ff ff    	jne    32220 <void gsExperiment::cacheHybridM8<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xe0>
   323aa:	eb 8a                	jmp    32336 <void gsExperiment::cacheHybridM8<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x1f6>
   323ac:	0f 85 3a fe ff ff    	jne    321ec <void gsExperiment::cacheHybridM8<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xac>
   323b2:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   323b7:	c5 fb 10 00          	vmovsd xmm0,QWORD PTR [rax]
   323bb:	c4 c1 7b 11 06       	vmovsd QWORD PTR [r14],xmm0
   323c0:	e9 27 fe ff ff       	jmp    321ec <void gsExperiment::cacheHybridM8<2>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xac>
   323c5:	c3                   	ret
   323c6:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   323d0:	f3 0f 1e fa          	endbr64
   323d4:	85 c9                	test   ecx,ecx
   323d6:	0f 8e 11 08 00 00    	jle    32bed <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x81d>
   323dc:	55                   	push   rbp
   323dd:	48 89 f0             	mov    rax,rsi
   323e0:	48 89 e5             	mov    rbp,rsp
   323e3:	41 57                	push   r15
   323e5:	4d 89 c7             	mov    r15,r8
   323e8:	41 56                	push   r14
   323ea:	41 55                	push   r13
   323ec:	41 54                	push   r12
   323ee:	53                   	push   rbx
   323ef:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
   323f3:	48 83 ec 60          	sub    rsp,0x60
   323f7:	4c 8b 58 38          	mov    r11,QWORD PTR [rax+0x38]
   323fb:	4c 8b 40 68          	mov    r8,QWORD PTR [rax+0x68]
   323ff:	4c 8b 6e 20          	mov    r13,QWORD PTR [rsi+0x20]
   32403:	8b 36                	mov    esi,DWORD PTR [rsi]
   32405:	89 4c 24 20          	mov    DWORD PTR [rsp+0x20],ecx
   32409:	48 8b 48 28          	mov    rcx,QWORD PTR [rax+0x28]
   3240d:	48 8b 40 50          	mov    rax,QWORD PTR [rax+0x50]
   32411:	4d 89 c4             	mov    r12,r8
   32414:	4c 8b 37             	mov    r14,QWORD PTR [rdi]
   32417:	c5 f9 6f 15 41 36 04 00 	vmovdqa xmm2,XMMWORD PTR [rip+0x43641]        # 75a60 <gsExperiment::activeMasks+0xa0>
   3241f:	89 74 24 58          	mov    DWORD PTR [rsp+0x58],esi
   32423:	48 89 44 24 48       	mov    QWORD PTR [rsp+0x48],rax
   32428:	48 8b 02             	mov    rax,QWORD PTR [rdx]
   3242b:	4c 29 e9             	sub    rcx,r13
   3242e:	48 c1 f9 02          	sar    rcx,0x2
   32432:	48 89 44 24 18       	mov    QWORD PTR [rsp+0x18],rax
   32437:	48 63 c6             	movsxd rax,esi
   3243a:	48 8d 1c c5 00 00 00 00 	lea    rbx,[rax*8+0x0]
   32442:	49 8d 47 20          	lea    rax,[r15+0x20]
   32446:	48 89 4c 24 30       	mov    QWORD PTR [rsp+0x30],rcx
   3244b:	49 8b 0f             	mov    rcx,QWORD PTR [r15]
   3244e:	48 89 5c 24 10       	mov    QWORD PTR [rsp+0x10],rbx
   32453:	4c 89 db             	mov    rbx,r11
   32456:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   3245b:	c7 44 24 24 00 00 00 00 	mov    DWORD PTR [rsp+0x24],0x0
   32463:	66 90                	xchg   ax,ax
   32465:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   32470:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
   32475:	48 83 fa 08          	cmp    rdx,0x8
   32479:	0f 8e 56 07 00 00    	jle    32bd5 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x805>
   3247f:	48 8b 74 24 18       	mov    rsi,QWORD PTR [rsp+0x18]
   32484:	48 89 cf             	mov    rdi,rcx
   32487:	c5 f8 77             	vzeroupper
   3248a:	e8 11 37 fd ff       	call   5ba0 <memmove@plt>
   3248f:	c5 f9 6f 15 c9 35 04 00 	vmovdqa xmm2,XMMWORD PTR [rip+0x435c9]        # 75a60 <gsExperiment::activeMasks+0xa0>
   32497:	48 89 c1             	mov    rcx,rax
   3249a:	49 63 47 18          	movsxd rax,DWORD PTR [r15+0x18]
   3249e:	85 c0                	test   eax,eax
   324a0:	0f 8e 1b 03 00 00    	jle    327c1 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x3f1>
   324a6:	48 c1 e0 02          	shl    rax,0x2
   324aa:	45 31 d2             	xor    r10d,r10d
   324ad:	c5 e1 76 db          	vpcmpeqd xmm3,xmm3,xmm3
   324b1:	48 89 44 24 38       	mov    QWORD PTR [rsp+0x38],rax
   324b6:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   324c0:	42 8b 54 13 04       	mov    edx,DWORD PTR [rbx+r10*1+0x4]
   324c5:	42 8b 34 13          	mov    esi,DWORD PTR [rbx+r10*1]
   324c9:	c4 a1 7b 10 24 51    	vmovsd xmm4,QWORD PTR [rcx+r10*2]
   324cf:	89 d0                	mov    eax,edx
   324d1:	89 74 24 5c          	mov    DWORD PTR [rsp+0x5c],esi
   324d5:	29 f0                	sub    eax,esi
   324d7:	41 89 c3             	mov    r11d,eax
   324da:	89 c7                	mov    edi,eax
   324dc:	48 63 c6             	movsxd rax,esi
   324df:	41 83 e3 03          	and    r11d,0x3
   324e3:	83 e7 03             	and    edi,0x3
   324e6:	44 29 da             	sub    edx,r11d
   324e9:	48 89 7c 24 50       	mov    QWORD PTR [rsp+0x50],rdi
   324ee:	48 89 c7             	mov    rdi,rax
   324f1:	39 d6                	cmp    esi,edx
   324f3:	0f 8d af 06 00 00    	jge    32ba8 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x7d8>
   324f9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   32500:	4d 63 44 bd 00       	movsxd r8,DWORD PTR [r13+rdi*4+0x0]
   32505:	49 63 74 bd 04       	movsxd rsi,DWORD PTR [r13+rdi*4+0x4]
   3250a:	c4 81 7b 10 0c c6    	vmovsd xmm1,QWORD PTR [r14+r8*8]
   32510:	c4 c1 71 16 0c f6    	vmovhpd xmm1,xmm1,QWORD PTR [r14+rsi*8]
   32516:	4d 63 44 bd 08       	movsxd r8,DWORD PTR [r13+rdi*4+0x8]
   3251b:	c4 c1 71 59 0c fc    	vmulpd xmm1,xmm1,XMMWORD PTR [r12+rdi*8]
   32521:	49 63 74 bd 0c       	movsxd rsi,DWORD PTR [r13+rdi*4+0xc]
   32526:	c4 81 7b 10 04 c6    	vmovsd xmm0,QWORD PTR [r14+r8*8]
   3252c:	c4 c1 79 16 04 f6    	vmovhpd xmm0,xmm0,QWORD PTR [r14+rsi*8]
   32532:	c4 c1 79 59 44 fc 10 	vmulpd xmm0,xmm0,XMMWORD PTR [r12+rdi*8+0x10]
   32539:	48 83 c7 04          	add    rdi,0x4
   3253d:	c5 f1 54 cb          	vandpd xmm1,xmm1,xmm3
   32541:	c5 db 5c e1          	vsubsd xmm4,xmm4,xmm1
   32545:	c5 f1 15 c9          	vunpckhpd xmm1,xmm1,xmm1
   32549:	c5 f9 54 c3          	vandpd xmm0,xmm0,xmm3
   3254d:	c5 db 5c e1          	vsubsd xmm4,xmm4,xmm1
   32551:	c5 db 5c e0          	vsubsd xmm4,xmm4,xmm0
   32555:	c5 f9 15 c0          	vunpckhpd xmm0,xmm0,xmm0
   32559:	c5 db 5c e0          	vsubsd xmm4,xmm4,xmm0
   3255d:	39 fa                	cmp    edx,edi
   3255f:	7f 9f                	jg     32500 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x130>
   32561:	48 8b 74 24 48       	mov    rsi,QWORD PTR [rsp+0x48]
   32566:	c4 a1 7b 10 04 56    	vmovsd xmm0,QWORD PTR [rsi+r10*2]
   3256c:	45 85 db             	test   r11d,r11d
   3256f:	0f 84 fb 05 00 00    	je     32b70 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x7a0>
   32575:	8b 74 24 5c          	mov    esi,DWORD PTR [rsp+0x5c]
   32579:	89 d7                	mov    edi,edx
   3257b:	29 f7                	sub    edi,esi
   3257d:	83 ef 01             	sub    edi,0x1
   32580:	83 e7 fc             	and    edi,0xfffffffc
   32583:	44 8d 4c 3e 04       	lea    r9d,[rsi+rdi*1+0x4]
   32588:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
   3258d:	4d 63 c9             	movsxd r9,r9d
   32590:	48 8d 35 29 34 04 00 	lea    rsi,[rip+0x43429]        # 759c0 <gsExperiment::activeMasks>
   32597:	4f 8d 44 8d 00       	lea    r8,[r13+r9*4+0x0]
   3259c:	4f 8d 0c cc          	lea    r9,[r12+r9*8]
   325a0:	48 c1 e7 05          	shl    rdi,0x5
   325a4:	48 01 fe             	add    rsi,rdi
   325a7:	49 63 78 04          	movsxd rdi,DWORD PTR [r8+0x4]
   325ab:	48 89 74 24 40       	mov    QWORD PTR [rsp+0x40],rsi
   325b0:	49 63 30             	movsxd rsi,DWORD PTR [r8]
   325b3:	c4 c1 7b 10 2c f6    	vmovsd xmm5,QWORD PTR [r14+rsi*8]
   325b9:	48 8b 74 24 40       	mov    rsi,QWORD PTR [rsp+0x40]
   325be:	c4 c1 51 16 2c fe    	vmovhpd xmm5,xmm5,QWORD PTR [r14+rdi*8]
   325c4:	c4 c1 51 59 29       	vmulpd xmm5,xmm5,XMMWORD PTR [r9]
   325c9:	c5 d1 54 2e          	vandpd xmm5,xmm5,XMMWORD PTR [rsi]
   325cd:	49 63 70 08          	movsxd rsi,DWORD PTR [r8+0x8]
   325d1:	4d 63 40 0c          	movsxd r8,DWORD PTR [r8+0xc]
   325d5:	c5 db 5c e5          	vsubsd xmm4,xmm4,xmm5
   325d9:	c4 c1 7b 10 0c f6    	vmovsd xmm1,QWORD PTR [r14+rsi*8]
   325df:	c5 d1 15 ed          	vunpckhpd xmm5,xmm5,xmm5
   325e3:	48 8b 74 24 40       	mov    rsi,QWORD PTR [rsp+0x40]
   325e8:	c4 81 71 16 0c c6    	vmovhpd xmm1,xmm1,QWORD PTR [r14+r8*8]
   325ee:	c4 c1 71 59 49 10    	vmulpd xmm1,xmm1,XMMWORD PTR [r9+0x10]
   325f4:	c5 f1 54 4e 10       	vandpd xmm1,xmm1,XMMWORD PTR [rsi+0x10]
   325f9:	c5 db 5c e5          	vsubsd xmm4,xmm4,xmm5
   325fd:	c5 db 5c e1          	vsubsd xmm4,xmm4,xmm1
   32601:	c5 f1 15 c9          	vunpckhpd xmm1,xmm1,xmm1
   32605:	c5 db 5c e1          	vsubsd xmm4,xmm4,xmm1
   32609:	c5 db 5e c0          	vdivsd xmm0,xmm4,xmm0
   3260d:	c5 fb 12 e8          	vmovddup xmm5,xmm0
   32611:	39 54 24 5c          	cmp    DWORD PTR [rsp+0x5c],edx
   32615:	0f 8d e4 00 00 00    	jge    326ff <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x32f>
   3261b:	c5 fb 12 e8          	vmovddup xmm5,xmm0
   3261f:	90                   	nop
   32620:	c4 c1 7a 6f 4c 85 00 	vmovdqu xmm1,XMMWORD PTR [r13+rax*4+0x0]
   32627:	c4 c1 7d 10 34 c4    	vmovupd ymm6,YMMWORD PTR [r12+rax*8]
   3262d:	48 83 c0 04          	add    rax,0x4
   32631:	c4 c1 79 7e c9       	vmovd  r9d,xmm1
   32636:	c4 c3 79 16 c8 01    	vpextrd r8d,xmm1,0x1
   3263c:	c4 e3 79 16 cf 02    	vpextrd edi,xmm1,0x2
   32642:	c4 e3 79 16 ce 03    	vpextrd esi,xmm1,0x3
   32648:	c5 f9 28 ce          	vmovapd xmm1,xmm6
   3264c:	4d 63 c9             	movsxd r9,r9d
   3264f:	4d 63 c0             	movsxd r8,r8d
   32652:	c5 f1 59 cd          	vmulpd xmm1,xmm1,xmm5
   32656:	c4 a1 7a 7e 24 c9    	vmovq  xmm4,QWORD PTR [rcx+r9*8]
   3265c:	c4 e3 7d 19 f6 01    	vextractf128 xmm6,ymm6,0x1
   32662:	48 63 ff             	movsxd rdi,edi
   32665:	c5 c9 59 fd          	vmulpd xmm7,xmm6,xmm5
   32669:	48 63 f6             	movsxd rsi,esi
   3266c:	c4 c1 79 6f b7 20 01 00 00 	vmovdqa xmm6,XMMWORD PTR [r15+0x120]
   32675:	c5 db 5c e1          	vsubsd xmm4,xmm4,xmm1
   32679:	c5 f1 15 c9          	vunpckhpd xmm1,xmm1,xmm1
   3267d:	c4 a2 49 2f 24 c9    	vmaskmovpd XMMWORD PTR [rcx+r9*8],xmm6,xmm4
   32683:	c4 a1 7a 7e 24 c1    	vmovq  xmm4,QWORD PTR [rcx+r8*8]
   32689:	c5 db 5c e1          	vsubsd xmm4,xmm4,xmm1
   3268d:	c4 c1 79 6f 8f 30 01 00 00 	vmovdqa xmm1,XMMWORD PTR [r15+0x130]
   32696:	c5 c1 15 f7          	vunpckhpd xmm6,xmm7,xmm7
   3269a:	c4 a2 71 2f 24 c1    	vmaskmovpd XMMWORD PTR [rcx+r8*8],xmm1,xmm4
   326a0:	c5 fa 7e 0c f9       	vmovq  xmm1,QWORD PTR [rcx+rdi*8]
   326a5:	c5 f3 5c cf          	vsubsd xmm1,xmm1,xmm7
   326a9:	c4 c1 79 6f a7 40 01 00 00 	vmovdqa xmm4,XMMWORD PTR [r15+0x140]
   326b2:	c4 e2 59 2f 0c f9    	vmaskmovpd XMMWORD PTR [rcx+rdi*8],xmm4,xmm1
   326b8:	c5 fa 7e 0c f1       	vmovq  xmm1,QWORD PTR [rcx+rsi*8]
   326bd:	c5 f3 5c ce          	vsubsd xmm1,xmm1,xmm6
   326c1:	c4 c1 79 6f a7 50 01 00 00 	vmovdqa xmm4,XMMWORD PTR [r15+0x150]
   326ca:	c4 e2 59 2f 0c f1    	vmaskmovpd XMMWORD PTR [rcx+rsi*8],xmm4,xmm1
   326d0:	39 c2                	cmp    edx,eax
   326d2:	0f 8f 48 ff ff ff    	jg     32620 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x250>
   326d8:	45 85 db             	test   r11d,r11d
   326db:	0f 84 c7 00 00 00    	je     327a8 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x3d8>
   326e1:	8b 74 24 5c          	mov    esi,DWORD PTR [rsp+0x5c]
   326e5:	89 d0                	mov    eax,edx
   326e7:	29 f0                	sub    eax,esi
   326e9:	83 e8 01             	sub    eax,0x1
   326ec:	83 e0 fc             	and    eax,0xfffffffc
   326ef:	39 d6                	cmp    esi,edx
   326f1:	ba 00 00 00 00       	mov    edx,0x0
   326f6:	0f 4d c2             	cmovge eax,edx
   326f9:	8d 44 06 04          	lea    eax,[rsi+rax*1+0x4]
   326fd:	48 98                	cdqe
   326ff:	c4 c1 7a 6f 64 85 00 	vmovdqu xmm4,XMMWORD PTR [r13+rax*4+0x0]
   32706:	c4 c1 7d 10 0c c4    	vmovupd ymm1,YMMWORD PTR [r12+rax*8]
   3270c:	4c 8b 44 24 50       	mov    r8,QWORD PTR [rsp+0x50]
   32711:	c5 f9 7e e7          	vmovd  edi,xmm4
   32715:	c4 e3 79 16 e6 01    	vpextrd esi,xmm4,0x1
   3271b:	c4 e3 79 16 e2 02    	vpextrd edx,xmm4,0x2
   32721:	c4 e3 79 16 e0 03    	vpextrd eax,xmm4,0x3
   32727:	c5 f9 28 e1          	vmovapd xmm4,xmm1
   3272b:	48 63 ff             	movsxd rdi,edi
   3272e:	48 63 f6             	movsxd rsi,esi
   32731:	c5 d9 59 e5          	vmulpd xmm4,xmm4,xmm5
   32735:	c4 e3 7d 19 c9 01    	vextractf128 xmm1,ymm1,0x1
   3273b:	49 c1 e0 06          	shl    r8,0x6
   3273f:	48 98                	cdqe
   32741:	c5 f1 59 cd          	vmulpd xmm1,xmm1,xmm5
   32745:	4c 03 44 24 28       	add    r8,QWORD PTR [rsp+0x28]
   3274a:	c5 fa 7e 2c f9       	vmovq  xmm5,QWORD PTR [rcx+rdi*8]
   3274f:	48 63 d2             	movsxd rdx,edx
   32752:	c4 c1 79 6f 30       	vmovdqa xmm6,XMMWORD PTR [r8]
   32757:	c5 d3 5c ec          	vsubsd xmm5,xmm5,xmm4
   3275b:	c5 d9 15 e4          	vunpckhpd xmm4,xmm4,xmm4
   3275f:	c4 e2 49 2f 2c f9    	vmaskmovpd XMMWORD PTR [rcx+rdi*8],xmm6,xmm5
   32765:	c5 fa 7e 2c f1       	vmovq  xmm5,QWORD PTR [rcx+rsi*8]
   3276a:	c5 d3 5c ec          	vsubsd xmm5,xmm5,xmm4
   3276e:	c4 c1 79 6f 60 10    	vmovdqa xmm4,XMMWORD PTR [r8+0x10]
   32774:	c4 e2 59 2f 2c f1    	vmaskmovpd XMMWORD PTR [rcx+rsi*8],xmm4,xmm5
   3277a:	c5 fa 7e 24 d1       	vmovq  xmm4,QWORD PTR [rcx+rdx*8]
   3277f:	c5 db 5c e1          	vsubsd xmm4,xmm4,xmm1
   32783:	c4 c1 79 6f 68 20    	vmovdqa xmm5,XMMWORD PTR [r8+0x20]
   32789:	c5 f1 15 c9          	vunpckhpd xmm1,xmm1,xmm1
   3278d:	c4 e2 51 2f 24 d1    	vmaskmovpd XMMWORD PTR [rcx+rdx*8],xmm5,xmm4
   32793:	c5 fa 7e 24 c1       	vmovq  xmm4,QWORD PTR [rcx+rax*8]
   32798:	c5 db 5c e1          	vsubsd xmm4,xmm4,xmm1
   3279c:	c4 c1 79 6f 48 30    	vmovdqa xmm1,XMMWORD PTR [r8+0x30]
   327a2:	c4 e2 71 2f 24 c1    	vmaskmovpd XMMWORD PTR [rcx+rax*8],xmm1,xmm4
   327a8:	c4 81 7b 11 04 56    	vmovsd QWORD PTR [r14+r10*2],xmm0
   327ae:	49 83 c2 04          	add    r10,0x4
   327b2:	4c 3b 54 24 38       	cmp    r10,QWORD PTR [rsp+0x38]
   327b7:	0f 85 03 fd ff ff    	jne    324c0 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0xf0>
   327bd:	41 8b 47 18          	mov    eax,DWORD PTR [r15+0x18]
   327c1:	4c 63 d0             	movsxd r10,eax
   327c4:	c5 e1 76 db          	vpcmpeqd xmm3,xmm3,xmm3
   327c8:	49 89 db             	mov    r11,rbx
   327cb:	39 44 24 58          	cmp    DWORD PTR [rsp+0x58],eax
   327cf:	0f 8e 6c 03 00 00    	jle    32b41 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x771>
   327d5:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   327e0:	43 8b 54 93 04       	mov    edx,DWORD PTR [r11+r10*4+0x4]
   327e5:	43 8b 34 93          	mov    esi,DWORD PTR [r11+r10*4]
   327e9:	c4 a1 7b 10 24 d1    	vmovsd xmm4,QWORD PTR [rcx+r10*8]
   327ef:	89 d0                	mov    eax,edx
   327f1:	89 74 24 5c          	mov    DWORD PTR [rsp+0x5c],esi
   327f5:	29 f0                	sub    eax,esi
   327f7:	89 c3                	mov    ebx,eax
   327f9:	89 c7                	mov    edi,eax
   327fb:	48 63 c6             	movsxd rax,esi
   327fe:	83 e3 03             	and    ebx,0x3
   32801:	83 e7 03             	and    edi,0x3
   32804:	29 da                	sub    edx,ebx
   32806:	48 89 7c 24 50       	mov    QWORD PTR [rsp+0x50],rdi
   3280b:	48 89 c7             	mov    rdi,rax
   3280e:	39 d6                	cmp    esi,edx
   32810:	0f 8d 7a 03 00 00    	jge    32b90 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x7c0>
   32816:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   32820:	4d 63 44 bd 00       	movsxd r8,DWORD PTR [r13+rdi*4+0x0]
   32825:	49 63 74 bd 04       	movsxd rsi,DWORD PTR [r13+rdi*4+0x4]
   3282a:	c4 81 7b 10 0c c6    	vmovsd xmm1,QWORD PTR [r14+r8*8]
   32830:	c4 c1 71 16 0c f6    	vmovhpd xmm1,xmm1,QWORD PTR [r14+rsi*8]
   32836:	4d 63 44 bd 08       	movsxd r8,DWORD PTR [r13+rdi*4+0x8]
   3283b:	c4 c1 71 59 0c fc    	vmulpd xmm1,xmm1,XMMWORD PTR [r12+rdi*8]
   32841:	49 63 74 bd 0c       	movsxd rsi,DWORD PTR [r13+rdi*4+0xc]
   32846:	c4 81 7b 10 04 c6    	vmovsd xmm0,QWORD PTR [r14+r8*8]
   3284c:	c4 c1 79 16 04 f6    	vmovhpd xmm0,xmm0,QWORD PTR [r14+rsi*8]
   32852:	c4 c1 79 59 44 fc 10 	vmulpd xmm0,xmm0,XMMWORD PTR [r12+rdi*8+0x10]
   32859:	48 83 c7 04          	add    rdi,0x4
   3285d:	c5 f1 54 cb          	vandpd xmm1,xmm1,xmm3
   32861:	c5 db 5c e1          	vsubsd xmm4,xmm4,xmm1
   32865:	c5 f1 15 c9          	vunpckhpd xmm1,xmm1,xmm1
   32869:	c5 f9 54 c3          	vandpd xmm0,xmm0,xmm3
   3286d:	c5 db 5c e1          	vsubsd xmm4,xmm4,xmm1
   32871:	c5 db 5c e0          	vsubsd xmm4,xmm4,xmm0
   32875:	c5 f9 15 c0          	vunpckhpd xmm0,xmm0,xmm0
   32879:	c5 db 5c e0          	vsubsd xmm4,xmm4,xmm0
   3287d:	39 fa                	cmp    edx,edi
   3287f:	7f 9f                	jg     32820 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x450>
   32881:	48 8b 74 24 48       	mov    rsi,QWORD PTR [rsp+0x48]
   32886:	c4 a1 7b 10 04 d6    	vmovsd xmm0,QWORD PTR [rsi+r10*8]
   3288c:	85 db                	test   ebx,ebx
   3288e:	0f 84 ec 02 00 00    	je     32b80 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x7b0>
   32894:	8b 74 24 5c          	mov    esi,DWORD PTR [rsp+0x5c]
   32898:	89 d7                	mov    edi,edx
   3289a:	29 f7                	sub    edi,esi
   3289c:	83 ef 01             	sub    edi,0x1
   3289f:	83 e7 fc             	and    edi,0xfffffffc
   328a2:	44 8d 4c 3e 04       	lea    r9d,[rsi+rdi*1+0x4]
   328a7:	4c 8b 44 24 50       	mov    r8,QWORD PTR [rsp+0x50]
   328ac:	48 8d 35 0d 31 04 00 	lea    rsi,[rip+0x4310d]        # 759c0 <gsExperiment::activeMasks>
   328b3:	49 63 f9             	movsxd rdi,r9d
   328b6:	c5 f9 6f f2          	vmovdqa xmm6,xmm2
   328ba:	49 c1 e0 05          	shl    r8,0x5
   328be:	49 01 f0             	add    r8,rsi
   328c1:	8b 74 24 30          	mov    esi,DWORD PTR [rsp+0x30]
   328c5:	44 29 ce             	sub    esi,r9d
   328c8:	c5 f9 6e ce          	vmovd  xmm1,esi
   328cc:	c4 e2 79 58 c9       	vpbroadcastd xmm1,xmm1
   328d1:	c5 f1 66 ca          	vpcmpgtd xmm1,xmm1,xmm2
   328d5:	c4 c2 71 8c 6c bd 00 	vpmaskmovd xmm5,xmm1,XMMWORD PTR [r13+rdi*4+0x0]
   328dc:	c4 c1 79 7e e9       	vmovd  r9d,xmm5
   328e1:	c4 e3 79 16 ee 03    	vpextrd esi,xmm5,0x3
   328e7:	4d 63 c9             	movsxd r9,r9d
   328ea:	c4 81 7b 10 3c ce    	vmovsd xmm7,QWORD PTR [r14+r9*8]
   328f0:	c4 e2 7d 25 c9       	vpmovsxdq ymm1,xmm1
   328f5:	c4 c2 75 2d 0c fc    	vmaskmovpd ymm1,ymm1,YMMWORD PTR [r12+rdi*8]
   328fb:	c4 e3 79 16 ef 01    	vpextrd edi,xmm5,0x1
   32901:	c4 e3 79 16 6c 24 40 02 	vpextrd DWORD PTR [rsp+0x40],xmm5,0x2
   32909:	48 63 ff             	movsxd rdi,edi
   3290c:	c5 f9 28 e9          	vmovapd xmm5,xmm1
   32910:	4c 63 4c 24 40       	movsxd r9,DWORD PTR [rsp+0x40]
   32915:	c4 e3 7d 19 c9 01    	vextractf128 xmm1,ymm1,0x1
   3291b:	c4 c1 41 16 3c fe    	vmovhpd xmm7,xmm7,QWORD PTR [r14+rdi*8]
   32921:	c5 c1 59 fd          	vmulpd xmm7,xmm7,xmm5
   32925:	48 63 fe             	movsxd rdi,esi
   32928:	c4 c1 41 54 38       	vandpd xmm7,xmm7,XMMWORD PTR [r8]
   3292d:	c4 81 7b 10 2c ce    	vmovsd xmm5,QWORD PTR [r14+r9*8]
   32933:	c4 c1 51 16 2c fe    	vmovhpd xmm5,xmm5,QWORD PTR [r14+rdi*8]
   32939:	c5 d1 59 c9          	vmulpd xmm1,xmm5,xmm1
   3293d:	c5 db 5c e7          	vsubsd xmm4,xmm4,xmm7
   32941:	c5 c1 15 ff          	vunpckhpd xmm7,xmm7,xmm7
   32945:	c4 c1 71 54 48 10    	vandpd xmm1,xmm1,XMMWORD PTR [r8+0x10]
   3294b:	c5 db 5c ff          	vsubsd xmm7,xmm4,xmm7
   3294f:	c5 c3 5c f9          	vsubsd xmm7,xmm7,xmm1
   32953:	c5 f1 15 c9          	vunpckhpd xmm1,xmm1,xmm1
   32957:	c5 c3 5c f9          	vsubsd xmm7,xmm7,xmm1
   3295b:	c5 c3 5e c0          	vdivsd xmm0,xmm7,xmm0
   3295f:	c5 fb 12 e8          	vmovddup xmm5,xmm0
   32963:	39 54 24 5c          	cmp    DWORD PTR [rsp+0x5c],edx
   32967:	0f 8d f9 00 00 00    	jge    32a66 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x696>
   3296d:	c5 fb 12 e8          	vmovddup xmm5,xmm0
   32971:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   32975:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   32980:	c4 c1 7a 6f 4c 85 00 	vmovdqu xmm1,XMMWORD PTR [r13+rax*4+0x0]
   32987:	c4 c1 7d 10 3c c4    	vmovupd ymm7,YMMWORD PTR [r12+rax*8]
   3298d:	48 83 c0 04          	add    rax,0x4
   32991:	c4 c1 79 6f b7 20 01 00 00 	vmovdqa xmm6,XMMWORD PTR [r15+0x120]
   3299a:	c4 c1 79 7e c9       	vmovd  r9d,xmm1
   3299f:	c4 c3 79 16 c8 01    	vpextrd r8d,xmm1,0x1
   329a5:	c4 e3 79 16 cf 02    	vpextrd edi,xmm1,0x2
   329ab:	c4 e3 79 16 ce 03    	vpextrd esi,xmm1,0x3
   329b1:	c5 f9 28 cf          	vmovapd xmm1,xmm7
   329b5:	4d 63 c9             	movsxd r9,r9d
   329b8:	4d 63 c0             	movsxd r8,r8d
   329bb:	c5 f1 59 cd          	vmulpd xmm1,xmm1,xmm5
   329bf:	c4 a1 7a 7e 24 c9    	vmovq  xmm4,QWORD PTR [rcx+r9*8]
   329c5:	c4 e3 7d 19 ff 01    	vextractf128 xmm7,ymm7,0x1
   329cb:	48 63 ff             	movsxd rdi,edi
   329ce:	c5 c1 59 fd          	vmulpd xmm7,xmm7,xmm5
   329d2:	48 63 f6             	movsxd rsi,esi
   329d5:	c5 db 5c e1          	vsubsd xmm4,xmm4,xmm1
   329d9:	c5 f1 15 c9          	vunpckhpd xmm1,xmm1,xmm1
   329dd:	c4 a2 49 2f 24 c9    	vmaskmovpd XMMWORD PTR [rcx+r9*8],xmm6,xmm4
   329e3:	c4 a1 7a 7e 24 c1    	vmovq  xmm4,QWORD PTR [rcx+r8*8]
   329e9:	c5 db 5c e1          	vsubsd xmm4,xmm4,xmm1
   329ed:	c4 c1 79 6f 8f 30 01 00 00 	vmovdqa xmm1,XMMWORD PTR [r15+0x130]
   329f6:	c5 c1 15 f7          	vunpckhpd xmm6,xmm7,xmm7
   329fa:	c4 a2 71 2f 24 c1    	vmaskmovpd XMMWORD PTR [rcx+r8*8],xmm1,xmm4
   32a00:	c5 fa 7e 0c f9       	vmovq  xmm1,QWORD PTR [rcx+rdi*8]
   32a05:	c5 f3 5c cf          	vsubsd xmm1,xmm1,xmm7
   32a09:	c4 c1 79 6f a7 40 01 00 00 	vmovdqa xmm4,XMMWORD PTR [r15+0x140]
   32a12:	c4 e2 59 2f 0c f9    	vmaskmovpd XMMWORD PTR [rcx+rdi*8],xmm4,xmm1
   32a18:	c5 fa 7e 0c f1       	vmovq  xmm1,QWORD PTR [rcx+rsi*8]
   32a1d:	c5 f3 5c ce          	vsubsd xmm1,xmm1,xmm6
   32a21:	c4 c1 79 6f a7 50 01 00 00 	vmovdqa xmm4,XMMWORD PTR [r15+0x150]
   32a2a:	c4 e2 59 2f 0c f1    	vmaskmovpd XMMWORD PTR [rcx+rsi*8],xmm4,xmm1
   32a30:	39 c2                	cmp    edx,eax
   32a32:	0f 8f 48 ff ff ff    	jg     32980 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x5b0>
   32a38:	85 db                	test   ebx,ebx
   32a3a:	0f 84 e9 00 00 00    	je     32b29 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x759>
   32a40:	8b 5c 24 5c          	mov    ebx,DWORD PTR [rsp+0x5c]
   32a44:	89 d0                	mov    eax,edx
   32a46:	c5 f9 6f f2          	vmovdqa xmm6,xmm2
   32a4a:	29 d8                	sub    eax,ebx
   32a4c:	83 e8 01             	sub    eax,0x1
   32a4f:	83 e0 fc             	and    eax,0xfffffffc
   32a52:	39 d3                	cmp    ebx,edx
   32a54:	ba 00 00 00 00       	mov    edx,0x0
   32a59:	0f 4d c2             	cmovge eax,edx
   32a5c:	8d 44 03 04          	lea    eax,[rbx+rax*1+0x4]
   32a60:	89 44 24 5c          	mov    DWORD PTR [rsp+0x5c],eax
   32a64:	48 98                	cdqe
   32a66:	8b 5c 24 30          	mov    ebx,DWORD PTR [rsp+0x30]
   32a6a:	2b 5c 24 5c          	sub    ebx,DWORD PTR [rsp+0x5c]
   32a6e:	c5 f9 6e cb          	vmovd  xmm1,ebx
   32a72:	4c 8b 44 24 50       	mov    r8,QWORD PTR [rsp+0x50]
   32a77:	c4 e2 79 58 c9       	vpbroadcastd xmm1,xmm1
   32a7c:	c5 f1 66 ce          	vpcmpgtd xmm1,xmm1,xmm6
   32a80:	c4 c2 71 8c 64 85 00 	vpmaskmovd xmm4,xmm1,XMMWORD PTR [r13+rax*4+0x0]
   32a87:	c5 f9 7e e7          	vmovd  edi,xmm4
   32a8b:	c4 e3 79 16 e6 01    	vpextrd esi,xmm4,0x1
   32a91:	c4 e3 79 16 e2 02    	vpextrd edx,xmm4,0x2
   32a97:	48 63 ff             	movsxd rdi,edi
   32a9a:	49 c1 e0 06          	shl    r8,0x6
   32a9e:	48 63 f6             	movsxd rsi,esi
   32aa1:	4c 03 44 24 28       	add    r8,QWORD PTR [rsp+0x28]
   32aa6:	48 63 d2             	movsxd rdx,edx
   32aa9:	c4 e2 7d 25 c9       	vpmovsxdq ymm1,xmm1
   32aae:	c4 c2 75 2d 0c c4    	vmaskmovpd ymm1,ymm1,YMMWORD PTR [r12+rax*8]
   32ab4:	c4 c1 79 6f 30       	vmovdqa xmm6,XMMWORD PTR [r8]
   32ab9:	c4 e3 79 16 e0 03    	vpextrd eax,xmm4,0x3
   32abf:	c5 f9 28 e1          	vmovapd xmm4,xmm1
   32ac3:	c4 e3 7d 19 c9 01    	vextractf128 xmm1,ymm1,0x1
   32ac9:	48 98                	cdqe
   32acb:	c5 d9 59 e5          	vmulpd xmm4,xmm4,xmm5
   32acf:	c5 f1 59 cd          	vmulpd xmm1,xmm1,xmm5
   32ad3:	c5 fa 7e 2c f9       	vmovq  xmm5,QWORD PTR [rcx+rdi*8]
   32ad8:	c5 d3 5c ec          	vsubsd xmm5,xmm5,xmm4
   32adc:	c5 d9 15 e4          	vunpckhpd xmm4,xmm4,xmm4
   32ae0:	c4 e2 49 2f 2c f9    	vmaskmovpd XMMWORD PTR [rcx+rdi*8],xmm6,xmm5
   32ae6:	c5 fa 7e 2c f1       	vmovq  xmm5,QWORD PTR [rcx+rsi*8]
   32aeb:	c5 d3 5c ec          	vsubsd xmm5,xmm5,xmm4
   32aef:	c4 c1 79 6f 60 10    	vmovdqa xmm4,XMMWORD PTR [r8+0x10]
   32af5:	c4 e2 59 2f 2c f1    	vmaskmovpd XMMWORD PTR [rcx+rsi*8],xmm4,xmm5
   32afb:	c5 fa 7e 24 d1       	vmovq  xmm4,QWORD PTR [rcx+rdx*8]
   32b00:	c5 db 5c e1          	vsubsd xmm4,xmm4,xmm1
   32b04:	c4 c1 79 6f 68 20    	vmovdqa xmm5,XMMWORD PTR [r8+0x20]
   32b0a:	c5 f1 15 c9          	vunpckhpd xmm1,xmm1,xmm1
   32b0e:	c4 e2 51 2f 24 d1    	vmaskmovpd XMMWORD PTR [rcx+rdx*8],xmm5,xmm4
   32b14:	c5 fa 7e 24 c1       	vmovq  xmm4,QWORD PTR [rcx+rax*8]
   32b19:	c5 db 5c e1          	vsubsd xmm4,xmm4,xmm1
   32b1d:	c4 c1 79 6f 48 30    	vmovdqa xmm1,XMMWORD PTR [r8+0x30]
   32b23:	c4 e2 71 2f 24 c1    	vmaskmovpd XMMWORD PTR [rcx+rax*8],xmm1,xmm4
   32b29:	c4 81 7b 11 04 d6    	vmovsd QWORD PTR [r14+r10*8],xmm0
   32b2f:	49 83 c2 01          	add    r10,0x1
   32b33:	44 39 54 24 58       	cmp    DWORD PTR [rsp+0x58],r10d
   32b38:	0f 8f a2 fc ff ff    	jg     327e0 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x410>
   32b3e:	4c 89 db             	mov    rbx,r11
   32b41:	83 44 24 24 01       	add    DWORD PTR [rsp+0x24],0x1
   32b46:	8b 44 24 24          	mov    eax,DWORD PTR [rsp+0x24]
   32b4a:	39 44 24 20          	cmp    DWORD PTR [rsp+0x20],eax
   32b4e:	0f 85 1c f9 ff ff    	jne    32470 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0xa0>
   32b54:	c5 f8 77             	vzeroupper
   32b57:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
   32b5b:	5b                   	pop    rbx
   32b5c:	41 5c                	pop    r12
   32b5e:	41 5d                	pop    r13
   32b60:	41 5e                	pop    r14
   32b62:	41 5f                	pop    r15
   32b64:	5d                   	pop    rbp
   32b65:	c3                   	ret
   32b66:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   32b70:	c5 db 5e c0          	vdivsd xmm0,xmm4,xmm0
   32b74:	e9 a2 fa ff ff       	jmp    3261b <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x24b>
   32b79:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   32b80:	c5 db 5e c0          	vdivsd xmm0,xmm4,xmm0
   32b84:	e9 e4 fd ff ff       	jmp    3296d <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x59d>
   32b89:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   32b90:	48 8b 74 24 48       	mov    rsi,QWORD PTR [rsp+0x48]
   32b95:	c4 a1 7b 10 04 d6    	vmovsd xmm0,QWORD PTR [rsi+r10*8]
   32b9b:	85 db                	test   ebx,ebx
   32b9d:	75 22                	jne    32bc1 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x7f1>
   32b9f:	c5 db 5e c0          	vdivsd xmm0,xmm4,xmm0
   32ba3:	eb 84                	jmp    32b29 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x759>
   32ba5:	0f 1f 00             	nop    DWORD PTR [rax]
   32ba8:	48 8b 74 24 48       	mov    rsi,QWORD PTR [rsp+0x48]
   32bad:	c4 a1 7b 10 04 56    	vmovsd xmm0,QWORD PTR [rsi+r10*2]
   32bb3:	45 85 db             	test   r11d,r11d
   32bb6:	75 13                	jne    32bcb <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x7fb>
   32bb8:	c5 db 5e c0          	vdivsd xmm0,xmm4,xmm0
   32bbc:	e9 e7 fb ff ff       	jmp    327a8 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x3d8>
   32bc1:	44 8b 4c 24 5c       	mov    r9d,DWORD PTR [rsp+0x5c]
   32bc6:	e9 dc fc ff ff       	jmp    328a7 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x4d7>
   32bcb:	44 8b 4c 24 5c       	mov    r9d,DWORD PTR [rsp+0x5c]
   32bd0:	e9 b3 f9 ff ff       	jmp    32588 <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x1b8>
   32bd5:	0f 85 bf f8 ff ff    	jne    3249a <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0xca>
   32bdb:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
   32be0:	c5 fb 10 00          	vmovsd xmm0,QWORD PTR [rax]
   32be4:	c5 fb 11 01          	vmovsd QWORD PTR [rcx],xmm0
   32be8:	e9 ad f8 ff ff       	jmp    3249a <void gsExperiment::optimizedMinimal4MaskedScatter<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0xca>
   32bed:	c3                   	ret
   32bee:	66 90                	xchg   ax,ax
   32bf0:	f3 0f 1e fa          	endbr64
   32bf4:	85 c9                	test   ecx,ecx
   32bf6:	0f 8e 59 07 00 00    	jle    33355 <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x765>
   32bfc:	55                   	push   rbp
   32bfd:	4d 89 c2             	mov    r10,r8
   32c00:	48 89 e5             	mov    rbp,rsp
   32c03:	41 57                	push   r15
   32c05:	41 56                	push   r14
   32c07:	41 55                	push   r13
   32c09:	41 54                	push   r12
   32c0b:	53                   	push   rbx
   32c0c:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
   32c10:	48 83 c4 80          	add    rsp,0xffffffffffffff80
   32c14:	4c 8b 6e 20          	mov    r13,QWORD PTR [rsi+0x20]
   32c18:	48 8b 46 50          	mov    rax,QWORD PTR [rsi+0x50]
   32c1c:	8b 1e                	mov    ebx,DWORD PTR [rsi]
   32c1e:	4d 8b 00             	mov    r8,QWORD PTR [r8]
   32c21:	89 4c 24 14          	mov    DWORD PTR [rsp+0x14],ecx
   32c25:	48 8b 4e 28          	mov    rcx,QWORD PTR [rsi+0x28]
   32c29:	4c 8b 76 68          	mov    r14,QWORD PTR [rsi+0x68]
   32c2d:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
   32c32:	4d 89 e9             	mov    r9,r13
   32c35:	48 8b 02             	mov    rax,QWORD PTR [rdx]
   32c38:	4c 8b 3f             	mov    r15,QWORD PTR [rdi]
   32c3b:	89 5c 24 3c          	mov    DWORD PTR [rsp+0x3c],ebx
   32c3f:	4c 29 e9             	sub    rcx,r13
   32c42:	c5 f9 6f 0d 06 2f 04 00 	vmovdqa xmm1,XMMWORD PTR [rip+0x42f06]        # 75b50 <gsExperiment::activeMasks+0x190>
   32c4a:	48 c1 f9 02          	sar    rcx,0x2
   32c4e:	48 89 44 24 18       	mov    QWORD PTR [rsp+0x18],rax
   32c53:	48 63 c3             	movsxd rax,ebx
   32c56:	48 89 4c 24 40       	mov    QWORD PTR [rsp+0x40],rcx
   32c5b:	48 8b 4e 38          	mov    rcx,QWORD PTR [rsi+0x38]
   32c5f:	48 c1 e0 03          	shl    rax,0x3
   32c63:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   32c68:	48 89 4c 24 70       	mov    QWORD PTR [rsp+0x70],rcx
   32c6d:	c5 f9 6f 15 eb 2d 04 00 	vmovdqa xmm2,XMMWORD PTR [rip+0x42deb]        # 75a60 <gsExperiment::activeMasks+0xa0>
   32c75:	c7 44 24 38 00 00 00 00 	mov    DWORD PTR [rsp+0x38],0x0
   32c7d:	4c 89 44 24 30       	mov    QWORD PTR [rsp+0x30],r8
   32c82:	4c 89 54 24 28       	mov    QWORD PTR [rsp+0x28],r10
   32c87:	66 0f 1f 84 00 00 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   32c90:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
   32c95:	48 83 fa 08          	cmp    rdx,0x8
   32c99:	0f 8e 99 06 00 00    	jle    33338 <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x748>
   32c9f:	48 8b 74 24 18       	mov    rsi,QWORD PTR [rsp+0x18]
   32ca4:	48 8b 7c 24 30       	mov    rdi,QWORD PTR [rsp+0x30]
   32ca9:	4c 89 4c 24 68       	mov    QWORD PTR [rsp+0x68],r9
   32cae:	c5 f8 77             	vzeroupper
   32cb1:	e8 ea 2e fd ff       	call   5ba0 <memmove@plt>
   32cb6:	c5 f9 6f 0d 92 2e 04 00 	vmovdqa xmm1,XMMWORD PTR [rip+0x42e92]        # 75b50 <gsExperiment::activeMasks+0x190>
   32cbe:	c5 f9 6f 15 9a 2d 04 00 	vmovdqa xmm2,XMMWORD PTR [rip+0x42d9a]        # 75a60 <gsExperiment::activeMasks+0xa0>
   32cc6:	4c 8b 4c 24 68       	mov    r9,QWORD PTR [rsp+0x68]
   32ccb:	48 8b 7c 24 28       	mov    rdi,QWORD PTR [rsp+0x28]
   32cd0:	48 63 47 18          	movsxd rax,DWORD PTR [rdi+0x18]
   32cd4:	85 c0                	test   eax,eax
   32cd6:	0f 8e b3 02 00 00    	jle    32f8f <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x39f>
   32cdc:	48 8d 0c 85 00 00 00 00 	lea    rcx,[rax*4+0x0]
   32ce4:	48 8b 44 24 30       	mov    rax,QWORD PTR [rsp+0x30]
   32ce9:	45 31 ed             	xor    r13d,r13d
   32cec:	48 8d 1d cd 2c 04 00 	lea    rbx,[rip+0x42ccd]        # 759c0 <gsExperiment::activeMasks>
   32cf3:	66 90                	xchg   ax,ax
   32cf5:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   32d00:	48 8b 54 24 70       	mov    rdx,QWORD PTR [rsp+0x70]
   32d05:	c4 a1 7b 10 24 68    	vmovsd xmm4,QWORD PTR [rax+r13*2]
   32d0b:	46 8b 54 2a 04       	mov    r10d,DWORD PTR [rdx+r13*1+0x4]
   32d10:	46 8b 1c 2a          	mov    r11d,DWORD PTR [rdx+r13*1]
   32d14:	45 89 d4             	mov    r12d,r10d
   32d17:	45 29 dc             	sub    r12d,r11d
   32d1a:	41 83 e4 03          	and    r12d,0x3
   32d1e:	45 39 d3             	cmp    r11d,r10d
   32d21:	0f 8d 8c 00 00 00    	jge    32db3 <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x1c3>
   32d27:	44 89 64 24 68       	mov    DWORD PTR [rsp+0x68],r12d
   32d2c:	49 63 f3             	movsxd rsi,r11d
   32d2f:	90                   	nop
   32d30:	44 89 d2             	mov    edx,r10d
   32d33:	41 b8 04 00 00 00    	mov    r8d,0x4
   32d39:	4d 63 24 b1          	movsxd r12,DWORD PTR [r9+rsi*4]
   32d3d:	29 f2                	sub    edx,esi
   32d3f:	44 39 c2             	cmp    edx,r8d
   32d42:	c4 81 7b 10 1c e7    	vmovsd xmm3,QWORD PTR [r15+r12*8]
   32d48:	4d 63 64 b1 08       	movsxd r12,DWORD PTR [r9+rsi*4+0x8]
   32d4d:	41 0f 4f d0          	cmovg  edx,r8d
   32d51:	4d 63 44 b1 04       	movsxd r8,DWORD PTR [r9+rsi*4+0x4]
   32d56:	c4 81 7b 10 04 e7    	vmovsd xmm0,QWORD PTR [r15+r12*8]
   32d5c:	48 63 d2             	movsxd rdx,edx
   32d5f:	c4 81 61 16 1c c7    	vmovhpd xmm3,xmm3,QWORD PTR [r15+r8*8]
   32d65:	4d 63 44 b1 0c       	movsxd r8,DWORD PTR [r9+rsi*4+0xc]
   32d6a:	c4 c1 61 59 1c f6    	vmulpd xmm3,xmm3,XMMWORD PTR [r14+rsi*8]
   32d70:	48 c1 e2 05          	shl    rdx,0x5
   32d74:	48 01 da             	add    rdx,rbx
   32d77:	c4 81 79 16 04 c7    	vmovhpd xmm0,xmm0,QWORD PTR [r15+r8*8]
   32d7d:	c4 c1 79 59 44 f6 10 	vmulpd xmm0,xmm0,XMMWORD PTR [r14+rsi*8+0x10]
   32d84:	c5 e1 54 1a          	vandpd xmm3,xmm3,XMMWORD PTR [rdx]
   32d88:	48 83 c6 04          	add    rsi,0x4
   32d8c:	c5 f9 54 42 10       	vandpd xmm0,xmm0,XMMWORD PTR [rdx+0x10]
   32d91:	c5 db 5c e3          	vsubsd xmm4,xmm4,xmm3
   32d95:	c5 e1 15 db          	vunpckhpd xmm3,xmm3,xmm3
   32d99:	c5 db 5c e3          	vsubsd xmm4,xmm4,xmm3
   32d9d:	c5 db 5c e0          	vsubsd xmm4,xmm4,xmm0
   32da1:	c5 f9 15 c0          	vunpckhpd xmm0,xmm0,xmm0
   32da5:	c5 db 5c e0          	vsubsd xmm4,xmm4,xmm0
   32da9:	41 39 f2             	cmp    r10d,esi
   32dac:	7f 82                	jg     32d30 <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x140>
   32dae:	4c 63 64 24 68       	movsxd r12,DWORD PTR [rsp+0x68]
   32db3:	48 8b 54 24 78       	mov    rdx,QWORD PTR [rsp+0x78]
   32db8:	45 29 e2             	sub    r10d,r12d
   32dbb:	c4 a1 5b 5e 24 6a    	vdivsd xmm4,xmm4,QWORD PTR [rdx+r13*2]
   32dc1:	45 39 d3             	cmp    r11d,r10d
   32dc4:	0f 8d dc 00 00 00    	jge    32ea6 <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x2b6>
   32dca:	44 89 64 24 68       	mov    DWORD PTR [rsp+0x68],r12d
   32dcf:	4d 63 c3             	movsxd r8,r11d
   32dd2:	c5 fa 7e f4          	vmovq  xmm6,xmm4
   32dd6:	4c 89 7c 24 60       	mov    QWORD PTR [rsp+0x60],r15
   32ddb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   32de0:	c4 81 7a 6f 1c 81    	vmovdqu xmm3,XMMWORD PTR [r9+r8*4]
   32de6:	c4 81 7d 10 04 c6    	vmovupd ymm0,YMMWORD PTR [r14+r8*8]
   32dec:	49 83 c0 04          	add    r8,0x4
   32df0:	c4 c1 79 7e df       	vmovd  r15d,xmm3
   32df5:	c4 c3 79 16 dc 01    	vpextrd r12d,xmm3,0x1
   32dfb:	c4 e3 79 16 de 02    	vpextrd esi,xmm3,0x2
   32e01:	c4 e3 79 16 da 03    	vpextrd edx,xmm3,0x3
   32e07:	c5 f9 28 d8          	vmovapd xmm3,xmm0
   32e0b:	4d 63 ff             	movsxd r15,r15d
   32e0e:	4d 63 e4             	movsxd r12,r12d
   32e11:	c5 e1 15 fb          	vunpckhpd xmm7,xmm3,xmm3
   32e15:	c5 fa 7e db          	vmovq  xmm3,xmm3
   32e19:	c4 21 7a 7e 04 f8    	vmovq  xmm8,QWORD PTR [rax+r15*8]
   32e1f:	48 63 f6             	movsxd rsi,esi
   32e22:	c5 e3 59 de          	vmulsd xmm3,xmm3,xmm6
   32e26:	c4 e3 7d 19 c0 01    	vextractf128 xmm0,ymm0,0x1
   32e2c:	48 63 d2             	movsxd rdx,edx
   32e2f:	c5 f9 15 e8          	vunpckhpd xmm5,xmm0,xmm0
   32e33:	c5 fa 7e c0          	vmovq  xmm0,xmm0
   32e37:	c5 fb 59 c6          	vmulsd xmm0,xmm0,xmm6
   32e3b:	c5 3b 5c c3          	vsubsd xmm8,xmm8,xmm3
   32e3f:	c5 fa 7e df          	vmovq  xmm3,xmm7
   32e43:	c5 e3 59 de          	vmulsd xmm3,xmm3,xmm6
   32e47:	c4 22 71 2f 04 f8    	vmaskmovpd XMMWORD PTR [rax+r15*8],xmm1,xmm8
   32e4d:	c4 a1 7a 7e 3c e0    	vmovq  xmm7,QWORD PTR [rax+r12*8]
   32e53:	c5 c3 5c fb          	vsubsd xmm7,xmm7,xmm3
   32e57:	c4 a2 71 2f 3c e0    	vmaskmovpd XMMWORD PTR [rax+r12*8],xmm1,xmm7
   32e5d:	c5 fa 7e 1c f0       	vmovq  xmm3,QWORD PTR [rax+rsi*8]
   32e62:	c5 e3 5c d8          	vsubsd xmm3,xmm3,xmm0
   32e66:	c5 fa 7e c5          	vmovq  xmm0,xmm5
   32e6a:	c5 fb 59 c6          	vmulsd xmm0,xmm0,xmm6
   32e6e:	c4 e2 71 2f 1c f0    	vmaskmovpd XMMWORD PTR [rax+rsi*8],xmm1,xmm3
   32e74:	c5 fa 7e 1c d0       	vmovq  xmm3,QWORD PTR [rax+rdx*8]
   32e79:	c5 e3 5c d8          	vsubsd xmm3,xmm3,xmm0
   32e7d:	c4 e2 71 2f 1c d0    	vmaskmovpd XMMWORD PTR [rax+rdx*8],xmm1,xmm3
   32e83:	45 39 c2             	cmp    r10d,r8d
   32e86:	0f 8f 54 ff ff ff    	jg     32de0 <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x1f0>
   32e8c:	45 29 da             	sub    r10d,r11d
   32e8f:	4c 63 64 24 68       	movsxd r12,DWORD PTR [rsp+0x68]
   32e94:	4c 8b 7c 24 60       	mov    r15,QWORD PTR [rsp+0x60]
   32e99:	41 83 ea 01          	sub    r10d,0x1
   32e9d:	41 83 e2 fc          	and    r10d,0xfffffffc
   32ea1:	47 8d 5c 13 04       	lea    r11d,[r11+r10*1+0x4]
   32ea6:	45 85 e4             	test   r12d,r12d
   32ea9:	0f 84 71 04 00 00    	je     33320 <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x730>
   32eaf:	4d 63 db             	movsxd r11,r11d
   32eb2:	c5 fa 7e fc          	vmovq  xmm7,xmm4
   32eb6:	49 c1 e4 05          	shl    r12,0x5
   32eba:	c4 81 7a 6f 1c 99    	vmovdqu xmm3,XMMWORD PTR [r9+r11*4]
   32ec0:	c4 81 7d 10 04 de    	vmovupd ymm0,YMMWORD PTR [r14+r11*8]
   32ec6:	c4 c1 79 7e da       	vmovd  r10d,xmm3
   32ecb:	c4 c3 79 16 d8 01    	vpextrd r8d,xmm3,0x1
   32ed1:	c4 e3 79 16 de 02    	vpextrd esi,xmm3,0x2
   32ed7:	c4 e3 79 16 da 03    	vpextrd edx,xmm3,0x3
   32edd:	c5 f9 28 d8          	vmovapd xmm3,xmm0
   32ee1:	4d 63 d2             	movsxd r10,r10d
   32ee4:	4d 63 c0             	movsxd r8,r8d
   32ee7:	c5 e1 15 f3          	vunpckhpd xmm6,xmm3,xmm3
   32eeb:	c5 fa 7e db          	vmovq  xmm3,xmm3
   32eef:	c4 21 7a 7e 04 d0    	vmovq  xmm8,QWORD PTR [rax+r10*8]
   32ef5:	48 63 f6             	movsxd rsi,esi
   32ef8:	c5 e3 59 df          	vmulsd xmm3,xmm3,xmm7
   32efc:	c4 e3 7d 19 c0 01    	vextractf128 xmm0,ymm0,0x1
   32f02:	48 63 d2             	movsxd rdx,edx
   32f05:	c5 f9 15 e8          	vunpckhpd xmm5,xmm0,xmm0
   32f09:	c5 fa 7e c0          	vmovq  xmm0,xmm0
   32f0d:	c5 fb 59 c7          	vmulsd xmm0,xmm0,xmm7
   32f11:	c5 3b 5c c3          	vsubsd xmm8,xmm8,xmm3
   32f15:	c4 a1 7a 7e 1c 23    	vmovq  xmm3,QWORD PTR [rbx+r12*1]
   32f1b:	c4 22 61 2f 04 d0    	vmaskmovpd XMMWORD PTR [rax+r10*8],xmm3,xmm8
   32f21:	c5 fa 7e de          	vmovq  xmm3,xmm6
   32f25:	c4 a1 7a 7e 34 c0    	vmovq  xmm6,QWORD PTR [rax+r8*8]
   32f2b:	c5 e3 59 df          	vmulsd xmm3,xmm3,xmm7
   32f2f:	c5 cb 5c f3          	vsubsd xmm6,xmm6,xmm3
   32f33:	c4 a1 7a 7e 5c 23 08 	vmovq  xmm3,QWORD PTR [rbx+r12*1+0x8]
   32f3a:	c4 a2 61 2f 34 c0    	vmaskmovpd XMMWORD PTR [rax+r8*8],xmm3,xmm6
   32f40:	c5 fa 7e 1c f0       	vmovq  xmm3,QWORD PTR [rax+rsi*8]
   32f45:	c5 e3 5c d8          	vsubsd xmm3,xmm3,xmm0
   32f49:	c4 a1 7a 7e 44 23 10 	vmovq  xmm0,QWORD PTR [rbx+r12*1+0x10]
   32f50:	c4 e2 79 2f 1c f0    	vmaskmovpd XMMWORD PTR [rax+rsi*8],xmm0,xmm3
   32f56:	c5 fa 7e c5          	vmovq  xmm0,xmm5
   32f5a:	c5 fa 7e 1c d0       	vmovq  xmm3,QWORD PTR [rax+rdx*8]
   32f5f:	c5 fb 59 c7          	vmulsd xmm0,xmm0,xmm7
   32f63:	c5 e3 5c d8          	vsubsd xmm3,xmm3,xmm0
   32f67:	c4 a1 7a 7e 44 23 18 	vmovq  xmm0,QWORD PTR [rbx+r12*1+0x18]
   32f6e:	c4 e2 79 2f 1c d0    	vmaskmovpd XMMWORD PTR [rax+rdx*8],xmm0,xmm3
   32f74:	c4 81 7b 11 24 6f    	vmovsd QWORD PTR [r15+r13*2],xmm4
   32f7a:	49 83 c5 04          	add    r13,0x4
   32f7e:	4c 39 e9             	cmp    rcx,r13
   32f81:	0f 85 79 fd ff ff    	jne    32d00 <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x110>
   32f87:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   32f8c:	8b 40 18             	mov    eax,DWORD PTR [rax+0x18]
   32f8f:	39 44 24 3c          	cmp    DWORD PTR [rsp+0x3c],eax
   32f93:	0f 8e 41 03 00 00    	jle    332da <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x6ea>
   32f99:	48 63 f8             	movsxd rdi,eax
   32f9c:	c5 f9 6f 2d ac 2b 04 00 	vmovdqa xmm5,XMMWORD PTR [rip+0x42bac]        # 75b50 <gsExperiment::activeMasks+0x190>
   32fa4:	48 8b 44 24 30       	mov    rax,QWORD PTR [rsp+0x30]
   32fa9:	4d 89 f0             	mov    r8,r14
   32fac:	4c 8d 1d 0d 2a 04 00 	lea    r11,[rip+0x42a0d]        # 759c0 <gsExperiment::activeMasks>
   32fb3:	66 90                	xchg   ax,ax
   32fb5:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   32fc0:	48 8b 5c 24 70       	mov    rbx,QWORD PTR [rsp+0x70]
   32fc5:	c5 fb 10 34 f8       	vmovsd xmm6,QWORD PTR [rax+rdi*8]
   32fca:	44 8b 54 bb 04       	mov    r10d,DWORD PTR [rbx+rdi*4+0x4]
   32fcf:	8b 0c bb             	mov    ecx,DWORD PTR [rbx+rdi*4]
   32fd2:	44 89 d6             	mov    esi,r10d
   32fd5:	29 ce                	sub    esi,ecx
   32fd7:	89 f2                	mov    edx,esi
   32fd9:	83 e2 03             	and    edx,0x3
   32fdc:	41 39 ca             	cmp    r10d,ecx
   32fdf:	0f 8e 1a 01 00 00    	jle    330ff <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x50f>
   32fe5:	45 8d 72 ff          	lea    r14d,[r10-0x1]
   32fe9:	45 8d 6a fc          	lea    r13d,[r10-0x4]
   32fed:	89 54 24 68          	mov    DWORD PTR [rsp+0x68],edx
   32ff1:	48 63 d9             	movsxd rbx,ecx
   32ff4:	41 29 ce             	sub    r14d,ecx
   32ff7:	41 29 cd             	sub    r13d,ecx
   32ffa:	44 89 54 24 60       	mov    DWORD PTR [rsp+0x60],r10d
   32fff:	4d 8d 24 99          	lea    r12,[r9+rbx*4]
   33003:	41 83 e6 fc          	and    r14d,0xfffffffc
   33007:	48 89 44 24 58       	mov    QWORD PTR [rsp+0x58],rax
   3300c:	49 8d 1c d8          	lea    rbx,[r8+rbx*8]
   33010:	45 29 f5             	sub    r13d,r14d
   33013:	4c 89 44 24 50       	mov    QWORD PTR [rsp+0x50],r8
   33018:	44 8b 74 24 40       	mov    r14d,DWORD PTR [rsp+0x40]
   3301d:	4c 89 4c 24 48       	mov    QWORD PTR [rsp+0x48],r9
   33022:	45 29 d6             	sub    r14d,r10d
   33025:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   33030:	41 8d 04 36          	lea    eax,[r14+rsi*1]
   33034:	c5 f9 6e c0          	vmovd  xmm0,eax
   33038:	b8 04 00 00 00       	mov    eax,0x4
   3303d:	39 c6                	cmp    esi,eax
   3303f:	c4 e2 79 58 c0       	vpbroadcastd xmm0,xmm0
   33044:	0f 4e c6             	cmovle eax,esi
   33047:	c5 f9 66 c2          	vpcmpgtd xmm0,xmm0,xmm2
   3304b:	c4 c2 79 8c 1c 24    	vpmaskmovd xmm3,xmm0,XMMWORD PTR [r12]
   33051:	c4 c1 79 7e da       	vmovd  r10d,xmm3
   33056:	c4 c3 79 16 d9 01    	vpextrd r9d,xmm3,0x1
   3305c:	c4 c3 79 16 d8 02    	vpextrd r8d,xmm3,0x2
   33062:	4d 63 d2             	movsxd r10,r10d
   33065:	48 98                	cdqe
   33067:	c4 e3 79 16 da 03    	vpextrd edx,xmm3,0x3
   3306d:	4d 63 c9             	movsxd r9,r9d
   33070:	4d 63 c0             	movsxd r8,r8d
   33073:	c4 e2 7d 25 c0       	vpmovsxdq ymm0,xmm0
   33078:	48 c1 e0 05          	shl    rax,0x5
   3307c:	48 63 d2             	movsxd rdx,edx
   3307f:	83 ee 04             	sub    esi,0x4
   33082:	c4 e2 7d 2d 03       	vmaskmovpd ymm0,ymm0,YMMWORD PTR [rbx]
   33087:	c5 f9 28 d8          	vmovapd xmm3,xmm0
   3308b:	4c 01 d8             	add    rax,r11
   3308e:	49 83 c4 10          	add    r12,0x10
   33092:	c4 81 7b 10 24 d7    	vmovsd xmm4,QWORD PTR [r15+r10*8]
   33098:	c4 81 59 16 24 cf    	vmovhpd xmm4,xmm4,QWORD PTR [r15+r9*8]
   3309e:	c5 d9 59 e3          	vmulpd xmm4,xmm4,xmm3
   330a2:	c4 e3 7d 19 c0 01    	vextractf128 xmm0,ymm0,0x1
   330a8:	c5 d9 54 20          	vandpd xmm4,xmm4,XMMWORD PTR [rax]
   330ac:	c4 81 7b 10 1c c7    	vmovsd xmm3,QWORD PTR [r15+r8*8]
   330b2:	c4 c1 61 16 1c d7    	vmovhpd xmm3,xmm3,QWORD PTR [r15+rdx*8]
   330b8:	48 83 c3 20          	add    rbx,0x20
   330bc:	c5 e1 59 c0          	vmulpd xmm0,xmm3,xmm0
   330c0:	c5 cb 5c f4          	vsubsd xmm6,xmm6,xmm4
   330c4:	c5 d9 15 e4          	vunpckhpd xmm4,xmm4,xmm4
   330c8:	c5 f9 54 40 10       	vandpd xmm0,xmm0,XMMWORD PTR [rax+0x10]
   330cd:	c5 cb 5c f4          	vsubsd xmm6,xmm6,xmm4
   330d1:	c5 cb 5c f0          	vsubsd xmm6,xmm6,xmm0
   330d5:	c5 f9 15 c0          	vunpckhpd xmm0,xmm0,xmm0
   330d9:	c5 cb 5c f0          	vsubsd xmm6,xmm6,xmm0
   330dd:	44 39 ee             	cmp    esi,r13d
   330e0:	0f 85 4a ff ff ff    	jne    33030 <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x440>
   330e6:	48 63 54 24 68       	movsxd rdx,DWORD PTR [rsp+0x68]
   330eb:	44 8b 54 24 60       	mov    r10d,DWORD PTR [rsp+0x60]
   330f0:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
   330f5:	4c 8b 44 24 50       	mov    r8,QWORD PTR [rsp+0x50]
   330fa:	4c 8b 4c 24 48       	mov    r9,QWORD PTR [rsp+0x48]
   330ff:	48 8b 5c 24 78       	mov    rbx,QWORD PTR [rsp+0x78]
   33104:	45 89 d6             	mov    r14d,r10d
   33107:	41 29 d6             	sub    r14d,edx
   3310a:	c5 cb 5e 34 fb       	vdivsd xmm6,xmm6,QWORD PTR [rbx+rdi*8]
   3310f:	44 39 f1             	cmp    ecx,r14d
   33112:	0f 8d c4 00 00 00    	jge    331dc <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x5ec>
   33118:	4c 63 e9             	movsxd r13,ecx
   3311b:	c5 fa 7e fe          	vmovq  xmm7,xmm6
   3311f:	90                   	nop
   33120:	c4 81 7a 6f 1c a9    	vmovdqu xmm3,XMMWORD PTR [r9+r13*4]
   33126:	c4 81 7d 10 04 e8    	vmovupd ymm0,YMMWORD PTR [r8+r13*8]
   3312c:	49 83 c5 04          	add    r13,0x4
   33130:	c4 c1 79 7e dc       	vmovd  r12d,xmm3
   33135:	c4 e3 79 16 db 01    	vpextrd ebx,xmm3,0x1
   3313b:	c4 c3 79 16 da 02    	vpextrd r10d,xmm3,0x2
   33141:	c4 e3 79 16 de 03    	vpextrd esi,xmm3,0x3
   33147:	c5 f9 28 d8          	vmovapd xmm3,xmm0
   3314b:	4d 63 e4             	movsxd r12,r12d
   3314e:	48 63 db             	movsxd rbx,ebx
   33151:	c5 61 15 c3          	vunpckhpd xmm8,xmm3,xmm3
   33155:	c5 fa 7e db          	vmovq  xmm3,xmm3
   33159:	c4 21 7a 7e 0c e0    	vmovq  xmm9,QWORD PTR [rax+r12*8]
   3315f:	4d 63 d2             	movsxd r10,r10d
   33162:	c5 e3 59 df          	vmulsd xmm3,xmm3,xmm7
   33166:	c4 e3 7d 19 c0 01    	vextractf128 xmm0,ymm0,0x1
   3316c:	48 63 f6             	movsxd rsi,esi
   3316f:	c5 f9 15 e0          	vunpckhpd xmm4,xmm0,xmm0
   33173:	c5 fa 7e c0          	vmovq  xmm0,xmm0
   33177:	c5 fb 59 c7          	vmulsd xmm0,xmm0,xmm7
   3317b:	c5 33 5c cb          	vsubsd xmm9,xmm9,xmm3
   3317f:	c5 79 d6 c3          	vmovq  xmm3,xmm8
   33183:	c5 e3 59 df          	vmulsd xmm3,xmm3,xmm7
   33187:	c4 22 51 2f 0c e0    	vmaskmovpd XMMWORD PTR [rax+r12*8],xmm5,xmm9
   3318d:	c5 7a 7e 04 d8       	vmovq  xmm8,QWORD PTR [rax+rbx*8]
   33192:	c5 3b 5c c3          	vsubsd xmm8,xmm8,xmm3
   33196:	c4 62 51 2f 04 d8    	vmaskmovpd XMMWORD PTR [rax+rbx*8],xmm5,xmm8
   3319c:	c4 a1 7a 7e 1c d0    	vmovq  xmm3,QWORD PTR [rax+r10*8]
   331a2:	c5 e3 5c d8          	vsubsd xmm3,xmm3,xmm0
   331a6:	c5 fa 7e c4          	vmovq  xmm0,xmm4
   331aa:	c5 fb 59 c7          	vmulsd xmm0,xmm0,xmm7
   331ae:	c4 a2 51 2f 1c d0    	vmaskmovpd XMMWORD PTR [rax+r10*8],xmm5,xmm3
   331b4:	c5 fa 7e 1c f0       	vmovq  xmm3,QWORD PTR [rax+rsi*8]
   331b9:	c5 e3 5c d8          	vsubsd xmm3,xmm3,xmm0
   331bd:	c4 e2 51 2f 1c f0    	vmaskmovpd XMMWORD PTR [rax+rsi*8],xmm5,xmm3
   331c3:	45 39 ee             	cmp    r14d,r13d
   331c6:	0f 8f 54 ff ff ff    	jg     33120 <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x530>
   331cc:	41 29 ce             	sub    r14d,ecx
   331cf:	41 83 ee 01          	sub    r14d,0x1
   331d3:	41 83 e6 fc          	and    r14d,0xfffffffc
   331d7:	42 8d 4c 31 04       	lea    ecx,[rcx+r14*1+0x4]
   331dc:	85 d2                	test   edx,edx
   331de:	0f 84 1c 01 00 00    	je     33300 <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x710>
   331e4:	8b 5c 24 40          	mov    ebx,DWORD PTR [rsp+0x40]
   331e8:	48 63 f1             	movsxd rsi,ecx
   331eb:	c5 7a 7e c6          	vmovq  xmm8,xmm6
   331ef:	48 c1 e2 05          	shl    rdx,0x5
   331f3:	29 cb                	sub    ebx,ecx
   331f5:	c5 f9 6e c3          	vmovd  xmm0,ebx
   331f9:	c4 e2 79 58 c0       	vpbroadcastd xmm0,xmm0
   331fe:	c5 f9 66 c2          	vpcmpgtd xmm0,xmm0,xmm2
   33202:	c4 c2 79 8c 1c b1    	vpmaskmovd xmm3,xmm0,XMMWORD PTR [r9+rsi*4]
   33208:	c5 f9 7e db          	vmovd  ebx,xmm3
   3320c:	c4 c3 79 16 da 01    	vpextrd r10d,xmm3,0x1
   33212:	c4 e3 79 16 d9 03    	vpextrd ecx,xmm3,0x3
   33218:	48 63 db             	movsxd rbx,ebx
   3321b:	4d 63 d2             	movsxd r10,r10d
   3321e:	c5 7a 7e 0c d8       	vmovq  xmm9,QWORD PTR [rax+rbx*8]
   33223:	48 63 c9             	movsxd rcx,ecx
   33226:	c4 e2 7d 25 c0       	vpmovsxdq ymm0,xmm0
   3322b:	c4 c2 7d 2d 04 f0    	vmaskmovpd ymm0,ymm0,YMMWORD PTR [r8+rsi*8]
   33231:	c4 e3 79 16 de 02    	vpextrd esi,xmm3,0x2
   33237:	c5 f9 28 d8          	vmovapd xmm3,xmm0
   3323b:	c5 e1 15 fb          	vunpckhpd xmm7,xmm3,xmm3
   3323f:	c5 fa 7e db          	vmovq  xmm3,xmm3
   33243:	c4 e3 7d 19 c0 01    	vextractf128 xmm0,ymm0,0x1
   33249:	48 63 f6             	movsxd rsi,esi
   3324c:	c4 c1 63 59 d8       	vmulsd xmm3,xmm3,xmm8
   33251:	c5 f9 15 e0          	vunpckhpd xmm4,xmm0,xmm0
   33255:	c5 fa 7e c0          	vmovq  xmm0,xmm0
   33259:	c4 c1 7b 59 c0       	vmulsd xmm0,xmm0,xmm8
   3325e:	c5 33 5c cb          	vsubsd xmm9,xmm9,xmm3
   33262:	c4 c1 7a 7e 1c 13    	vmovq  xmm3,QWORD PTR [r11+rdx*1]
   33268:	c4 62 61 2f 0c d8    	vmaskmovpd XMMWORD PTR [rax+rbx*8],xmm3,xmm9
   3326e:	c5 fa 7e df          	vmovq  xmm3,xmm7
   33272:	c4 a1 7a 7e 3c d0    	vmovq  xmm7,QWORD PTR [rax+r10*8]
   33278:	c4 c1 63 59 d8       	vmulsd xmm3,xmm3,xmm8
   3327d:	c5 c3 5c fb          	vsubsd xmm7,xmm7,xmm3
   33281:	c4 c1 7a 7e 5c 13 08 	vmovq  xmm3,QWORD PTR [r11+rdx*1+0x8]
   33288:	c4 a2 61 2f 3c d0    	vmaskmovpd XMMWORD PTR [rax+r10*8],xmm3,xmm7
   3328e:	c5 fa 7e 1c f0       	vmovq  xmm3,QWORD PTR [rax+rsi*8]
   33293:	c5 e3 5c d8          	vsubsd xmm3,xmm3,xmm0
   33297:	c4 c1 7a 7e 44 13 10 	vmovq  xmm0,QWORD PTR [r11+rdx*1+0x10]
   3329e:	c4 e2 79 2f 1c f0    	vmaskmovpd XMMWORD PTR [rax+rsi*8],xmm0,xmm3
   332a4:	c5 fa 7e c4          	vmovq  xmm0,xmm4
   332a8:	c5 fa 7e 1c c8       	vmovq  xmm3,QWORD PTR [rax+rcx*8]
   332ad:	c4 c1 7b 59 c0       	vmulsd xmm0,xmm0,xmm8
   332b2:	c5 e3 5c d8          	vsubsd xmm3,xmm3,xmm0
   332b6:	c4 c1 7a 7e 44 13 18 	vmovq  xmm0,QWORD PTR [r11+rdx*1+0x18]
   332bd:	c4 e2 79 2f 1c c8    	vmaskmovpd XMMWORD PTR [rax+rcx*8],xmm0,xmm3
   332c3:	c4 c1 7b 11 34 ff    	vmovsd QWORD PTR [r15+rdi*8],xmm6
   332c9:	48 83 c7 01          	add    rdi,0x1
   332cd:	39 7c 24 3c          	cmp    DWORD PTR [rsp+0x3c],edi
   332d1:	0f 8f e9 fc ff ff    	jg     32fc0 <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x3d0>
   332d7:	4d 89 c6             	mov    r14,r8
   332da:	83 44 24 38 01       	add    DWORD PTR [rsp+0x38],0x1
   332df:	8b 44 24 38          	mov    eax,DWORD PTR [rsp+0x38]
   332e3:	39 44 24 14          	cmp    DWORD PTR [rsp+0x14],eax
   332e7:	0f 85 a3 f9 ff ff    	jne    32c90 <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0xa0>
   332ed:	c5 f8 77             	vzeroupper
   332f0:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
   332f4:	5b                   	pop    rbx
   332f5:	41 5c                	pop    r12
   332f7:	41 5d                	pop    r13
   332f9:	41 5e                	pop    r14
   332fb:	41 5f                	pop    r15
   332fd:	5d                   	pop    rbp
   332fe:	c3                   	ret
   332ff:	90                   	nop
   33300:	c4 c1 7b 11 34 ff    	vmovsd QWORD PTR [r15+rdi*8],xmm6
   33306:	48 83 c7 01          	add    rdi,0x1
   3330a:	39 7c 24 3c          	cmp    DWORD PTR [rsp+0x3c],edi
   3330e:	0f 8f ac fc ff ff    	jg     32fc0 <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x3d0>
   33314:	eb c1                	jmp    332d7 <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x6e7>
   33316:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   33320:	c4 81 7b 11 24 6f    	vmovsd QWORD PTR [r15+r13*2],xmm4
   33326:	49 83 c5 04          	add    r13,0x4
   3332a:	49 39 cd             	cmp    r13,rcx
   3332d:	0f 85 cd f9 ff ff    	jne    32d00 <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x110>
   33333:	e9 4f fc ff ff       	jmp    32f87 <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0x397>
   33338:	0f 85 8d f9 ff ff    	jne    32ccb <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0xdb>
   3333e:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
   33343:	c5 fb 10 00          	vmovsd xmm0,QWORD PTR [rax]
   33347:	48 8b 44 24 30       	mov    rax,QWORD PTR [rsp+0x30]
   3334c:	c5 fb 11 00          	vmovsd QWORD PTR [rax],xmm0
   33350:	e9 76 f9 ff ff       	jmp    32ccb <void gsExperiment::optimizedMinimal4MaskedScatter<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MaskedScatterData&)+0xdb>
   33355:	c3                   	ret
   33356:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   33360:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   3336a:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   33374:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   3337e:	66 90                	xchg   ax,ax
   33380:	f3 0f 1e fa          	endbr64
   33384:	85 c9                	test   ecx,ecx
   33386:	0f 8e 39 02 00 00    	jle    335c5 <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x245>
   3338c:	41 57                	push   r15
   3338e:	4c 89 c0             	mov    rax,r8
   33391:	49 89 d0             	mov    r8,rdx
   33394:	48 89 f2             	mov    rdx,rsi
   33397:	41 56                	push   r14
   33399:	41 55                	push   r13
   3339b:	41 54                	push   r12
   3339d:	55                   	push   rbp
   3339e:	53                   	push   rbx
   3339f:	48 83 ec 38          	sub    rsp,0x38
   333a3:	4c 8b 56 20          	mov    r10,QWORD PTR [rsi+0x20]
   333a7:	8b 36                	mov    esi,DWORD PTR [rsi]
   333a9:	4c 8b 72 38          	mov    r14,QWORD PTR [rdx+0x38]
   333ad:	48 8b 6a 68          	mov    rbp,QWORD PTR [rdx+0x68]
   333b1:	89 4c 24 2c          	mov    DWORD PTR [rsp+0x2c],ecx
   333b5:	48 8b 4a 28          	mov    rcx,QWORD PTR [rdx+0x28]
   333b9:	4c 8b 62 50          	mov    r12,QWORD PTR [rdx+0x50]
   333bd:	48 63 d6             	movsxd rdx,esi
   333c0:	89 74 24 28          	mov    DWORD PTR [rsp+0x28],esi
   333c4:	49 8b 18             	mov    rbx,QWORD PTR [r8]
   333c7:	4c 8b 28             	mov    r13,QWORD PTR [rax]
   333ca:	48 8d 34 d5 00 00 00 00 	lea    rsi,[rdx*8+0x0]
   333d2:	c7 44 24 20 00 00 00 00 	mov    DWORD PTR [rsp+0x20],0x0
   333da:	4c 29 d1             	sub    rcx,r10
   333dd:	48 89 74 24 10       	mov    QWORD PTR [rsp+0x10],rsi
   333e2:	48 c1 f9 02          	sar    rcx,0x2
   333e6:	48 89 5c 24 18       	mov    QWORD PTR [rsp+0x18],rbx
   333eb:	48 8b 1f             	mov    rbx,QWORD PTR [rdi]
   333ee:	89 4c 24 24          	mov    DWORD PTR [rsp+0x24],ecx
   333f2:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
   333f7:	4c 89 34 24          	mov    QWORD PTR [rsp],r14
   333fb:	4d 89 ee             	mov    r14,r13
   333fe:	4d 89 e5             	mov    r13,r12
   33401:	49 89 ec             	mov    r12,rbp
   33404:	48 89 dd             	mov    rbp,rbx
   33407:	4c 89 d3             	mov    rbx,r10
   3340a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   33410:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
   33415:	48 83 fa 08          	cmp    rdx,0x8
   33419:	0f 8e 8d 01 00 00    	jle    335ac <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x22c>
   3341f:	48 8b 74 24 18       	mov    rsi,QWORD PTR [rsp+0x18]
   33424:	4c 89 f7             	mov    rdi,r14
   33427:	e8 74 27 fd ff       	call   5ba0 <memmove@plt>
   3342c:	48 8b 44 24 08       	mov    rax,QWORD PTR [rsp+0x8]
   33431:	4c 8d 3d 48 25 04 00 	lea    r15,[rip+0x42548]        # 75980 <gsExperiment::overlappingMasks>
   33438:	48 63 40 18          	movsxd rax,DWORD PTR [rax+0x18]
   3343c:	85 c0                	test   eax,eax
   3343e:	0f 8e f9 00 00 00    	jle    3353d <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x1bd>
   33444:	4c 8b 1c 24          	mov    r11,QWORD PTR [rsp]
   33448:	4c 8d 04 85 00 00 00 00 	lea    r8,[rax*4+0x0]
   33450:	31 f6                	xor    esi,esi
   33452:	0f 1f 00             	nop    DWORD PTR [rax]
   33455:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   33460:	49 63 14 33          	movsxd rdx,DWORD PTR [r11+rsi*1]
   33464:	41 8b 4c 33 04       	mov    ecx,DWORD PTR [r11+rsi*1+0x4]
   33469:	c4 c1 7b 10 14 76    	vmovsd xmm2,QWORD PTR [r14+rsi*2]
   3346f:	39 d1                	cmp    ecx,edx
   33471:	0f 8e 19 01 00 00    	jle    33590 <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x210>
   33477:	48 89 d0             	mov    rax,rdx
   3347a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   33480:	48 63 3c 83          	movsxd rdi,DWORD PTR [rbx+rax*4]
   33484:	c5 fb 10 4c fd 00    	vmovsd xmm1,QWORD PTR [rbp+rdi*8+0x0]
   3348a:	48 63 7c 83 04       	movsxd rdi,DWORD PTR [rbx+rax*4+0x4]
   3348f:	c5 f1 16 4c fd 00    	vmovhpd xmm1,xmm1,QWORD PTR [rbp+rdi*8+0x0]
   33495:	48 63 7c 83 08       	movsxd rdi,DWORD PTR [rbx+rax*4+0x8]
   3349a:	c5 fb 10 44 fd 00    	vmovsd xmm0,QWORD PTR [rbp+rdi*8+0x0]
   334a0:	48 63 7c 83 0c       	movsxd rdi,DWORD PTR [rbx+rax*4+0xc]
   334a5:	c5 f9 16 44 fd 00    	vmovhpd xmm0,xmm0,QWORD PTR [rbp+rdi*8+0x0]
   334ab:	c4 c1 71 59 0c c4    	vmulpd xmm1,xmm1,XMMWORD PTR [r12+rax*8]
   334b1:	c4 c1 79 59 44 c4 10 	vmulpd xmm0,xmm0,XMMWORD PTR [r12+rax*8+0x10]
   334b8:	67 8d 78 04          	lea    edi,[eax+0x4]
   334bc:	29 cf                	sub    edi,ecx
   334be:	41 0f 48 7f 20       	cmovs  edi,DWORD PTR [r15+0x20]
   334c3:	c4 c1 71 54 0c ff    	vandpd xmm1,xmm1,XMMWORD PTR [r15+rdi*8]
   334c9:	c4 c1 79 54 44 ff 10 	vandpd xmm0,xmm0,XMMWORD PTR [r15+rdi*8+0x10]
   334d0:	c5 eb 5c d1          	vsubsd xmm2,xmm2,xmm1
   334d4:	c5 f1 15 c9          	vunpckhpd xmm1,xmm1,xmm1
   334d8:	48 83 c0 04          	add    rax,0x4
   334dc:	c5 eb 5c d1          	vsubsd xmm2,xmm2,xmm1
   334e0:	c5 eb 5c d0          	vsubsd xmm2,xmm2,xmm0
   334e4:	c5 f9 15 c0          	vunpckhpd xmm0,xmm0,xmm0
   334e8:	c5 eb 5c d0          	vsubsd xmm2,xmm2,xmm0
   334ec:	39 c1                	cmp    ecx,eax
   334ee:	7f 90                	jg     33480 <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x100>
   334f0:	c4 c1 6b 5e 54 75 00 	vdivsd xmm2,xmm2,QWORD PTR [r13+rsi*2+0x0]
   334f7:	66 0f 1f 84 00 00 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   33500:	c4 c1 6b 59 0c d4    	vmulsd xmm1,xmm2,QWORD PTR [r12+rdx*8]
   33506:	48 63 04 93          	movsxd rax,DWORD PTR [rbx+rdx*4]
   3350a:	48 83 c2 01          	add    rdx,0x1
   3350e:	c4 c1 7b 10 04 c6    	vmovsd xmm0,QWORD PTR [r14+rax*8]
   33514:	c5 fb 5c c1          	vsubsd xmm0,xmm0,xmm1
   33518:	c4 c1 7b 11 04 c6    	vmovsd QWORD PTR [r14+rax*8],xmm0
   3351e:	39 d1                	cmp    ecx,edx
   33520:	7f de                	jg     33500 <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x180>
   33522:	c5 fb 11 54 75 00    	vmovsd QWORD PTR [rbp+rsi*2+0x0],xmm2
   33528:	48 83 c6 04          	add    rsi,0x4
   3352c:	49 39 f0             	cmp    r8,rsi
   3352f:	0f 85 2b ff ff ff    	jne    33460 <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xe0>
   33535:	48 8b 44 24 08       	mov    rax,QWORD PTR [rsp+0x8]
   3353a:	8b 40 18             	mov    eax,DWORD PTR [rax+0x18]
   3353d:	48 83 ec 08          	sub    rsp,0x8
   33541:	4d 89 e9             	mov    r9,r13
   33544:	4d 89 e0             	mov    r8,r12
   33547:	48 89 d9             	mov    rcx,rbx
   3354a:	8b 74 24 2c          	mov    esi,DWORD PTR [rsp+0x2c]
   3354e:	48 89 ef             	mov    rdi,rbp
   33551:	56                   	push   rsi
   33552:	8b 74 24 38          	mov    esi,DWORD PTR [rsp+0x38]
   33556:	56                   	push   rsi
   33557:	4c 89 f6             	mov    rsi,r14
   3355a:	50                   	push   rax
   3355b:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
   33560:	e8 5b 8a ff ff       	call   2bfc0 <gsExperiment::optimizedTerminalRowsIsolated(double*, double*, int const*, int const*, double const*, double const*, int, int, int)>
   33565:	83 44 24 40 01       	add    DWORD PTR [rsp+0x40],0x1
   3356a:	8b 44 24 40          	mov    eax,DWORD PTR [rsp+0x40]
   3356e:	48 83 c4 20          	add    rsp,0x20
   33572:	39 44 24 2c          	cmp    DWORD PTR [rsp+0x2c],eax
   33576:	0f 85 94 fe ff ff    	jne    33410 <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x90>
   3357c:	48 83 c4 38          	add    rsp,0x38
   33580:	5b                   	pop    rbx
   33581:	5d                   	pop    rbp
   33582:	41 5c                	pop    r12
   33584:	41 5d                	pop    r13
   33586:	41 5e                	pop    r14
   33588:	41 5f                	pop    r15
   3358a:	c3                   	ret
   3358b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   33590:	c4 c1 6b 5e 54 75 00 	vdivsd xmm2,xmm2,QWORD PTR [r13+rsi*2+0x0]
   33597:	c5 fb 11 54 75 00    	vmovsd QWORD PTR [rbp+rsi*2+0x0],xmm2
   3359d:	48 83 c6 04          	add    rsi,0x4
   335a1:	49 39 f0             	cmp    r8,rsi
   335a4:	0f 85 b6 fe ff ff    	jne    33460 <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xe0>
   335aa:	eb 89                	jmp    33535 <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x1b5>
   335ac:	0f 85 7a fe ff ff    	jne    3342c <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xac>
   335b2:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
   335b7:	c5 fb 10 00          	vmovsd xmm0,QWORD PTR [rax]
   335bb:	c4 c1 7b 11 06       	vmovsd QWORD PTR [r14],xmm0
   335c0:	e9 67 fe ff ff       	jmp    3342c <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xac>
   335c5:	c3                   	ret
   335c6:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   335d0:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   335da:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   335e4:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   335ee:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   335f8:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]

; void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&) [0x33600, 0x33b00)
   33600:	f3 0f 1e fa          	endbr64
   33604:	85 c9                	test   ecx,ecx
   33606:	0f 8e 38 02 00 00    	jle    33844 <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x244>
   3360c:	41 57                	push   r15
   3360e:	4c 89 c0             	mov    rax,r8
   33611:	49 89 d0             	mov    r8,rdx
   33614:	48 89 f2             	mov    rdx,rsi
   33617:	41 56                	push   r14
   33619:	41 55                	push   r13
   3361b:	41 54                	push   r12
   3361d:	45 31 e4             	xor    r12d,r12d
   33620:	55                   	push   rbp
   33621:	53                   	push   rbx
   33622:	48 83 ec 48          	sub    rsp,0x48
   33626:	4c 8b 5e 20          	mov    r11,QWORD PTR [rsi+0x20]
   3362a:	8b 36                	mov    esi,DWORD PTR [rsi]
   3362c:	48 8b 6a 68          	mov    rbp,QWORD PTR [rdx+0x68]
   33630:	4c 8b 6a 50          	mov    r13,QWORD PTR [rdx+0x50]
   33634:	89 4c 24 3c          	mov    DWORD PTR [rsp+0x3c],ecx
   33638:	48 8b 4a 28          	mov    rcx,QWORD PTR [rdx+0x28]
   3363c:	4c 8b 52 38          	mov    r10,QWORD PTR [rdx+0x38]
   33640:	48 63 d6             	movsxd rdx,esi
   33643:	89 74 24 38          	mov    DWORD PTR [rsp+0x38],esi
   33647:	49 8b 18             	mov    rbx,QWORD PTR [r8]
   3364a:	48 8d 34 d5 00 00 00 00 	lea    rsi,[rdx*8+0x0]
   33652:	4c 8b 30             	mov    r14,QWORD PTR [rax]
   33655:	48 89 44 24 18       	mov    QWORD PTR [rsp+0x18],rax
   3365a:	4c 29 d9             	sub    rcx,r11
   3365d:	48 89 74 24 20       	mov    QWORD PTR [rsp+0x20],rsi
   33662:	48 c1 f9 02          	sar    rcx,0x2
   33666:	48 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],rbx
   3366b:	48 8b 1f             	mov    rbx,QWORD PTR [rdi]
   3366e:	89 4c 24 34          	mov    DWORD PTR [rsp+0x34],ecx
   33672:	c7 44 24 30 00 00 00 00 	mov    DWORD PTR [rsp+0x30],0x0
   3367a:	4c 89 54 24 10       	mov    QWORD PTR [rsp+0x10],r10
   3367f:	4c 89 6c 24 08       	mov    QWORD PTR [rsp+0x8],r13
   33684:	49 89 ed             	mov    r13,rbp
   33687:	48 89 dd             	mov    rbp,rbx
   3368a:	4c 89 db             	mov    rbx,r11
   3368d:	0f 1f 00             	nop    DWORD PTR [rax]
   33690:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
   33695:	48 83 fa 08          	cmp    rdx,0x8
   33699:	0f 8e 8c 01 00 00    	jle    3382b <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x22b>
   3369f:	48 8b 74 24 28       	mov    rsi,QWORD PTR [rsp+0x28]
   336a4:	4c 89 f7             	mov    rdi,r14
   336a7:	e8 f4 24 fd ff       	call   5ba0 <memmove@plt>
   336ac:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
   336b1:	4c 8d 3d c8 22 04 00 	lea    r15,[rip+0x422c8]        # 75980 <gsExperiment::overlappingMasks>
   336b8:	48 63 40 18          	movsxd rax,DWORD PTR [rax+0x18]
   336bc:	85 c0                	test   eax,eax
   336be:	0f 8e fa 00 00 00    	jle    337be <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x1be>
   336c4:	4c 8b 4c 24 08       	mov    r9,QWORD PTR [rsp+0x8]
   336c9:	4c 8b 54 24 10       	mov    r10,QWORD PTR [rsp+0x10]
   336ce:	4c 8d 04 85 00 00 00 00 	lea    r8,[rax*4+0x0]
   336d6:	31 f6                	xor    esi,esi
   336d8:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   336e0:	49 63 14 32          	movsxd rdx,DWORD PTR [r10+rsi*1]
   336e4:	41 8b 4c 32 04       	mov    ecx,DWORD PTR [r10+rsi*1+0x4]
   336e9:	c4 c1 7b 10 14 76    	vmovsd xmm2,QWORD PTR [r14+rsi*2]
   336ef:	39 d1                	cmp    ecx,edx
   336f1:	0f 8e 19 01 00 00    	jle    33810 <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x210>
   336f7:	48 89 d0             	mov    rax,rdx
   336fa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   33700:	48 63 3c 83          	movsxd rdi,DWORD PTR [rbx+rax*4]
   33704:	c5 fb 10 4c fd 00    	vmovsd xmm1,QWORD PTR [rbp+rdi*8+0x0]
   3370a:	48 63 7c 83 04       	movsxd rdi,DWORD PTR [rbx+rax*4+0x4]
   3370f:	c5 f1 16 4c fd 00    	vmovhpd xmm1,xmm1,QWORD PTR [rbp+rdi*8+0x0]
   33715:	48 63 7c 83 08       	movsxd rdi,DWORD PTR [rbx+rax*4+0x8]
   3371a:	c5 fb 10 44 fd 00    	vmovsd xmm0,QWORD PTR [rbp+rdi*8+0x0]
   33720:	48 63 7c 83 0c       	movsxd rdi,DWORD PTR [rbx+rax*4+0xc]
   33725:	c5 f9 16 44 fd 00    	vmovhpd xmm0,xmm0,QWORD PTR [rbp+rdi*8+0x0]
   3372b:	c4 c1 71 59 4c c5 00 	vmulpd xmm1,xmm1,XMMWORD PTR [r13+rax*8+0x0]
   33732:	c4 c1 79 59 44 c5 10 	vmulpd xmm0,xmm0,XMMWORD PTR [r13+rax*8+0x10]
   33739:	67 8d 78 04          	lea    edi,[eax+0x4]
   3373d:	29 cf                	sub    edi,ecx
   3373f:	41 0f 48 fc          	cmovs  edi,r12d
   33743:	c4 c1 71 54 0c ff    	vandpd xmm1,xmm1,XMMWORD PTR [r15+rdi*8]
   33749:	c4 c1 79 54 44 ff 10 	vandpd xmm0,xmm0,XMMWORD PTR [r15+rdi*8+0x10]
   33750:	c5 eb 5c d1          	vsubsd xmm2,xmm2,xmm1
   33754:	c5 f1 15 c9          	vunpckhpd xmm1,xmm1,xmm1
   33758:	48 83 c0 04          	add    rax,0x4
   3375c:	c5 eb 5c d1          	vsubsd xmm2,xmm2,xmm1
   33760:	c5 eb 5c d0          	vsubsd xmm2,xmm2,xmm0
   33764:	c5 f9 15 c0          	vunpckhpd xmm0,xmm0,xmm0
   33768:	c5 eb 5c d0          	vsubsd xmm2,xmm2,xmm0
   3376c:	39 c1                	cmp    ecx,eax
   3376e:	7f 90                	jg     33700 <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x100>
   33770:	c4 c1 6b 5e 14 71    	vdivsd xmm2,xmm2,QWORD PTR [r9+rsi*2]
   33776:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   33780:	c4 c1 6b 59 4c d5 00 	vmulsd xmm1,xmm2,QWORD PTR [r13+rdx*8+0x0]
   33787:	48 63 04 93          	movsxd rax,DWORD PTR [rbx+rdx*4]
   3378b:	48 83 c2 01          	add    rdx,0x1
   3378f:	c4 c1 7b 10 04 c6    	vmovsd xmm0,QWORD PTR [r14+rax*8]
   33795:	c5 fb 5c c1          	vsubsd xmm0,xmm0,xmm1
   33799:	c4 c1 7b 11 04 c6    	vmovsd QWORD PTR [r14+rax*8],xmm0
   3379f:	39 d1                	cmp    ecx,edx
   337a1:	7f dd                	jg     33780 <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x180>
   337a3:	c5 fb 11 54 75 00    	vmovsd QWORD PTR [rbp+rsi*2+0x0],xmm2
   337a9:	48 83 c6 04          	add    rsi,0x4
   337ad:	49 39 f0             	cmp    r8,rsi
   337b0:	0f 85 2a ff ff ff    	jne    336e0 <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xe0>
   337b6:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
   337bb:	8b 40 18             	mov    eax,DWORD PTR [rax+0x18]
   337be:	48 83 ec 08          	sub    rsp,0x8
   337c2:	4d 89 e8             	mov    r8,r13
   337c5:	48 89 d9             	mov    rcx,rbx
   337c8:	48 89 ef             	mov    rdi,rbp
   337cb:	8b 74 24 3c          	mov    esi,DWORD PTR [rsp+0x3c]
   337cf:	56                   	push   rsi
   337d0:	8b 74 24 48          	mov    esi,DWORD PTR [rsp+0x48]
   337d4:	56                   	push   rsi
   337d5:	4c 89 f6             	mov    rsi,r14
   337d8:	50                   	push   rax
   337d9:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   337de:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
   337e3:	e8 d8 87 ff ff       	call   2bfc0 <gsExperiment::optimizedTerminalRowsIsolated(double*, double*, int const*, int const*, double const*, double const*, int, int, int)>
   337e8:	83 44 24 50 01       	add    DWORD PTR [rsp+0x50],0x1
   337ed:	8b 44 24 50          	mov    eax,DWORD PTR [rsp+0x50]
   337f1:	48 83 c4 20          	add    rsp,0x20
   337f5:	39 44 24 3c          	cmp    DWORD PTR [rsp+0x3c],eax
   337f9:	0f 85 91 fe ff ff    	jne    33690 <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x90>
   337ff:	48 83 c4 48          	add    rsp,0x48
   33803:	5b                   	pop    rbx
   33804:	5d                   	pop    rbp
   33805:	41 5c                	pop    r12
   33807:	41 5d                	pop    r13
   33809:	41 5e                	pop    r14
   3380b:	41 5f                	pop    r15
   3380d:	c3                   	ret
   3380e:	66 90                	xchg   ax,ax
   33810:	c4 c1 6b 5e 14 71    	vdivsd xmm2,xmm2,QWORD PTR [r9+rsi*2]
   33816:	c5 fb 11 54 75 00    	vmovsd QWORD PTR [rbp+rsi*2+0x0],xmm2
   3381c:	48 83 c6 04          	add    rsi,0x4
   33820:	49 39 f0             	cmp    r8,rsi
   33823:	0f 85 b7 fe ff ff    	jne    336e0 <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xe0>
   33829:	eb 8b                	jmp    337b6 <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x1b6>
   3382b:	0f 85 7b fe ff ff    	jne    336ac <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xac>
   33831:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   33836:	c5 fb 10 00          	vmovsd xmm0,QWORD PTR [rax]
   3383a:	c4 c1 7b 11 06       	vmovsd QWORD PTR [r14],xmm0
   3383f:	e9 68 fe ff ff       	jmp    336ac <void gsExperiment::optimizedMinimal4SingleIndexGprIsolatedTerminal<false>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0xac>
   33844:	c3                   	ret
   33845:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   3384f:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   33859:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   33863:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   3386d:	66 2e 0f 1f 84 00 00 00 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   33877:	66 0f 1f 84 00 00 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   33880:	f3 0f 1e fa          	endbr64
   33884:	85 c9                	test   ecx,ecx
   33886:	0f 8e da 03 00 00    	jle    33c66 <void gsExperiment::optimizedMinimal4SingleIndexGpr<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x3e6>
   3388c:	55                   	push   rbp
   3388d:	48 89 f0             	mov    rax,rsi
   33890:	45 31 db             	xor    r11d,r11d
   33893:	48 89 e5             	mov    rbp,rsp
   33896:	41 57                	push   r15
   33898:	4d 89 c7             	mov    r15,r8
   3389b:	41 56                	push   r14
   3389d:	45 31 f6             	xor    r14d,r14d
   338a0:	41 55                	push   r13
   338a2:	41 54                	push   r12
   338a4:	53                   	push   rbx
   338a5:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
   338a9:	48 83 ec 60          	sub    rsp,0x60
   338ad:	4c 8b 66 20          	mov    r12,QWORD PTR [rsi+0x20]
   338b1:	4c 8b 40 50          	mov    r8,QWORD PTR [rax+0x50]
   338b5:	8b 36                	mov    esi,DWORD PTR [rsi]
   338b7:	4c 8b 50 38          	mov    r10,QWORD PTR [rax+0x38]
   338bb:	89 4c 24 14          	mov    DWORD PTR [rsp+0x14],ecx
   338bf:	4c 8b 68 68          	mov    r13,QWORD PTR [rax+0x68]
   338c3:	48 8b 48 28          	mov    rcx,QWORD PTR [rax+0x28]
   338c7:	4c 89 44 24 28       	mov    QWORD PTR [rsp+0x28],r8
   338cc:	48 8b 02             	mov    rax,QWORD PTR [rdx]
   338cf:	48 8b 1f             	mov    rbx,QWORD PTR [rdi]
   338d2:	89 74 24 3c          	mov    DWORD PTR [rsp+0x3c],esi
   338d6:	4c 29 e1             	sub    rcx,r12
   338d9:	4c 89 7c 24 30       	mov    QWORD PTR [rsp+0x30],r15
   338de:	4d 8b 0f             	mov    r9,QWORD PTR [r15]
   338e1:	48 89 44 24 18       	mov    QWORD PTR [rsp+0x18],rax
   338e6:	48 63 c6             	movsxd rax,esi
   338e9:	48 c1 f9 02          	sar    rcx,0x2
   338ed:	c5 f9 6f 1d 6b 21 04 00 	vmovdqa xmm3,XMMWORD PTR [rip+0x4216b]        # 75a60 <gsExperiment::activeMasks+0xa0>
   338f5:	48 c1 e0 03          	shl    rax,0x3
   338f9:	48 89 4c 24 08       	mov    QWORD PTR [rsp+0x8],rcx
   338fe:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   33903:	66 90                	xchg   ax,ax
   33905:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   33910:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
   33915:	48 83 fa 08          	cmp    rdx,0x8
   33919:	0f 8e 2e 03 00 00    	jle    33c4d <void gsExperiment::optimizedMinimal4SingleIndexGpr<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x3cd>
   3391f:	4c 89 54 24 50       	mov    QWORD PTR [rsp+0x50],r10
   33924:	48 8b 74 24 18       	mov    rsi,QWORD PTR [rsp+0x18]
   33929:	4c 89 cf             	mov    rdi,r9
   3392c:	44 89 5c 24 58       	mov    DWORD PTR [rsp+0x58],r11d
   33931:	c5 f8 77             	vzeroupper
   33934:	e8 67 22 fd ff       	call   5ba0 <memmove@plt>
   33939:	c5 f9 6f 1d 1f 21 04 00 	vmovdqa xmm3,XMMWORD PTR [rip+0x4211f]        # 75a60 <gsExperiment::activeMasks+0xa0>
   33941:	44 8b 5c 24 58       	mov    r11d,DWORD PTR [rsp+0x58]
   33946:	4c 8b 54 24 50       	mov    r10,QWORD PTR [rsp+0x50]
   3394b:	49 89 c1             	mov    r9,rax
   3394e:	48 8b 44 24 30       	mov    rax,QWORD PTR [rsp+0x30]
   33953:	4c 8d 3d 26 20 04 00 	lea    r15,[rip+0x42026]        # 75980 <gsExperiment::overlappingMasks>
   3395a:	48 63 40 18          	movsxd rax,DWORD PTR [rax+0x18]
   3395e:	85 c0                	test   eax,eax
   33960:	0f 8e 1a 01 00 00    	jle    33a80 <void gsExperiment::optimizedMinimal4SingleIndexGpr<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x200>
   33966:	44 89 df             	mov    edi,r11d
   33969:	4c 8b 5c 24 28       	mov    r11,QWORD PTR [rsp+0x28]
   3396e:	4c 8d 04 85 00 00 00 00 	lea    r8,[rax*4+0x0]
   33976:	31 f6                	xor    esi,esi
   33978:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   33980:	49 63 14 32          	movsxd rdx,DWORD PTR [r10+rsi*1]
   33984:	41 8b 4c 32 04       	mov    ecx,DWORD PTR [r10+rsi*1+0x4]
   33989:	c4 c1 7b 10 14 71    	vmovsd xmm2,QWORD PTR [r9+rsi*2]
   3398f:	39 ca                	cmp    edx,ecx
   33991:	0f 8d 99 02 00 00    	jge    33c30 <void gsExperiment::optimizedMinimal4SingleIndexGpr<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x3b0>
   33997:	89 7c 24 58          	mov    DWORD PTR [rsp+0x58],edi
   3399b:	48 89 d0             	mov    rax,rdx
   3399e:	66 90                	xchg   ax,ax
   339a0:	49 63 3c 84          	movsxd rdi,DWORD PTR [r12+rax*4]
   339a4:	c5 fb 10 0c fb       	vmovsd xmm1,QWORD PTR [rbx+rdi*8]
   339a9:	49 63 7c 84 04       	movsxd rdi,DWORD PTR [r12+rax*4+0x4]
   339ae:	c5 f1 16 0c fb       	vmovhpd xmm1,xmm1,QWORD PTR [rbx+rdi*8]
   339b3:	49 63 7c 84 08       	movsxd rdi,DWORD PTR [r12+rax*4+0x8]
   339b8:	c5 fb 10 04 fb       	vmovsd xmm0,QWORD PTR [rbx+rdi*8]
   339bd:	49 63 7c 84 0c       	movsxd rdi,DWORD PTR [r12+rax*4+0xc]
   339c2:	c5 f9 16 04 fb       	vmovhpd xmm0,xmm0,QWORD PTR [rbx+rdi*8]
   339c7:	c4 c1 71 59 4c c5 00 	vmulpd xmm1,xmm1,XMMWORD PTR [r13+rax*8+0x0]
   339ce:	c4 c1 79 59 44 c5 10 	vmulpd xmm0,xmm0,XMMWORD PTR [r13+rax*8+0x10]
   339d5:	67 8d 78 04          	lea    edi,[eax+0x4]
   339d9:	29 cf                	sub    edi,ecx
   339db:	41 0f 48 fe          	cmovs  edi,r14d
   339df:	c4 c1 71 54 0c ff    	vandpd xmm1,xmm1,XMMWORD PTR [r15+rdi*8]
   339e5:	c4 c1 79 54 44 ff 10 	vandpd xmm0,xmm0,XMMWORD PTR [r15+rdi*8+0x10]
   339ec:	c5 eb 5c d1          	vsubsd xmm2,xmm2,xmm1
   339f0:	c5 f1 15 c9          	vunpckhpd xmm1,xmm1,xmm1
   339f4:	48 83 c0 04          	add    rax,0x4
   339f8:	c5 eb 5c d1          	vsubsd xmm2,xmm2,xmm1
   339fc:	c5 eb 5c d0          	vsubsd xmm2,xmm2,xmm0
   33a00:	c5 f9 15 c0          	vunpckhpd xmm0,xmm0,xmm0
   33a04:	c5 eb 5c d0          	vsubsd xmm2,xmm2,xmm0
   33a08:	39 c1                	cmp    ecx,eax
   33a0a:	7f 94                	jg     339a0 <void gsExperiment::optimizedMinimal4SingleIndexGpr<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x120>
   33a0c:	8b 7c 24 58          	mov    edi,DWORD PTR [rsp+0x58]
   33a10:	c4 c1 6b 5e 14 73    	vdivsd xmm2,xmm2,QWORD PTR [r11+rsi*2]
   33a16:	66 0f 1f 84 00 00 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   33a1f:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   33a2a:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   33a35:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   33a40:	c4 c1 6b 59 4c d5 00 	vmulsd xmm1,xmm2,QWORD PTR [r13+rdx*8+0x0]
   33a47:	49 63 04 94          	movsxd rax,DWORD PTR [r12+rdx*4]
   33a4b:	48 83 c2 01          	add    rdx,0x1
   33a4f:	c4 c1 7b 10 04 c1    	vmovsd xmm0,QWORD PTR [r9+rax*8]
   33a55:	c5 fb 5c c1          	vsubsd xmm0,xmm0,xmm1
   33a59:	c4 c1 7b 11 04 c1    	vmovsd QWORD PTR [r9+rax*8],xmm0
   33a5f:	39 d1                	cmp    ecx,edx
   33a61:	7f dd                	jg     33a40 <void gsExperiment::optimizedMinimal4SingleIndexGpr<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x1c0>
   33a63:	c5 fb 11 14 73       	vmovsd QWORD PTR [rbx+rsi*2],xmm2
   33a68:	48 83 c6 04          	add    rsi,0x4
   33a6c:	4c 39 c6             	cmp    rsi,r8
   33a6f:	0f 85 0b ff ff ff    	jne    33980 <void gsExperiment::optimizedMinimal4SingleIndexGpr<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x100>
   33a75:	48 8b 44 24 30       	mov    rax,QWORD PTR [rsp+0x30]
   33a7a:	41 89 fb             	mov    r11d,edi
   33a7d:	8b 40 18             	mov    eax,DWORD PTR [rax+0x18]
   33a80:	4c 63 c0             	movsxd r8,eax
   33a83:	39 44 24 3c          	cmp    DWORD PTR [rsp+0x3c],eax
   33a87:	0f 8e 70 01 00 00    	jle    33bfd <void gsExperiment::optimizedMinimal4SingleIndexGpr<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x37d>
   33a8d:	48 8b 7c 24 28       	mov    rdi,QWORD PTR [rsp+0x28]
   33a92:	48 8b 44 24 08       	mov    rax,QWORD PTR [rsp+0x8]
   33a97:	44 89 5c 24 38       	mov    DWORD PTR [rsp+0x38],r11d
   33a9c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   33aa0:	43 8b 14 82          	mov    edx,DWORD PTR [r10+r8*4]
   33aa4:	43 8b 74 82 04       	mov    esi,DWORD PTR [r10+r8*4+0x4]
   33aa9:	c4 81 7b 10 24 c1    	vmovsd xmm4,QWORD PTR [r9+r8*8]
   33aaf:	39 d6                	cmp    esi,edx
   33ab1:	0f 8e 69 01 00 00    	jle    33c20 <void gsExperiment::optimizedMinimal4SingleIndexGpr<true>(Foam::Field<double>&, smootherTest::gamg::GAMGMatrix const&, Foam::Field<double> const&, int, gsExperiment::MinimalOptData&)+0x3a0>
   33ab7:	4c 89 4c 24 58       	mov    QWORD PTR [rsp+0x58],r9
   33abc:	48 63 ca             	movsxd rcx,edx
   33abf:	48 89 7c 24 50       	mov    QWORD PTR [rsp+0x50],rdi
   33ac4:	4d 8d 3c 8c          	lea    r15,[r12+rcx*4]
   33ac8:	4d 8d 5c cd 00       	lea    r11,[r13+rcx*8+0x0]
   33acd:	4c 89 6c 24 48       	mov    QWORD PTR [rsp+0x48],r13
   33ad2:	4c 89 54 24 40       	mov    QWORD PTR [rsp+0x40],r10
   33ad7:	66 0f 1f 84 00 00 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   33ae0:	89 c7                	mov    edi,eax
   33ae2:	29 d7                	sub    edi,edx
   33ae4:	c5 f9 6e c7          	vmovd  xmm0,edi
   33ae8:	c4 e2 79 58 c0       	vpbroadcastd xmm0,xmm0
   33aed:	c5 f9 66 c3          	vpcmpgtd xmm0,xmm0,xmm3
   33af1:	c4 c2 79 8c 0f       	vpmaskmovd xmm1,xmm0,XMMWORD PTR [r15]
   33af6:	c4 c1 79 7e cd       	vmovd  r13d,xmm1
   33afb:	c4 c3 79 16 ca 01    	vpextrd r10d,xmm1,0x1
