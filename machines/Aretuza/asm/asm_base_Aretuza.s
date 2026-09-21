
matmul_base:     file format elf64-x86-64


Disassembly of section .init:

0000000000001000 <_init>:
    1000:	f3 0f 1e fa          	endbr64
    1004:	48 83 ec 08          	sub    rsp,0x8
    1008:	48 8b 05 d9 3f 00 00 	mov    rax,QWORD PTR [rip+0x3fd9]        # 4fe8 <__gmon_start__@Base>
    100f:	48 85 c0             	test   rax,rax
    1012:	74 02                	je     1016 <_init+0x16>
    1014:	ff d0                	call   rax
    1016:	48 83 c4 08          	add    rsp,0x8
    101a:	c3                   	ret

Disassembly of section .plt:

0000000000001020 <.plt>:
    1020:	ff 35 1a 3f 00 00    	push   QWORD PTR [rip+0x3f1a]        # 4f40 <_GLOBAL_OFFSET_TABLE_+0x8>
    1026:	ff 25 1c 3f 00 00    	jmp    QWORD PTR [rip+0x3f1c]        # 4f48 <_GLOBAL_OFFSET_TABLE_+0x10>
    102c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    1030:	f3 0f 1e fa          	endbr64
    1034:	68 00 00 00 00       	push   0x0
    1039:	e9 e2 ff ff ff       	jmp    1020 <_init+0x20>
    103e:	66 90                	xchg   ax,ax
    1040:	f3 0f 1e fa          	endbr64
    1044:	68 01 00 00 00       	push   0x1
    1049:	e9 d2 ff ff ff       	jmp    1020 <_init+0x20>
    104e:	66 90                	xchg   ax,ax
    1050:	f3 0f 1e fa          	endbr64
    1054:	68 02 00 00 00       	push   0x2
    1059:	e9 c2 ff ff ff       	jmp    1020 <_init+0x20>
    105e:	66 90                	xchg   ax,ax
    1060:	f3 0f 1e fa          	endbr64
    1064:	68 03 00 00 00       	push   0x3
    1069:	e9 b2 ff ff ff       	jmp    1020 <_init+0x20>
    106e:	66 90                	xchg   ax,ax
    1070:	f3 0f 1e fa          	endbr64
    1074:	68 04 00 00 00       	push   0x4
    1079:	e9 a2 ff ff ff       	jmp    1020 <_init+0x20>
    107e:	66 90                	xchg   ax,ax
    1080:	f3 0f 1e fa          	endbr64
    1084:	68 05 00 00 00       	push   0x5
    1089:	e9 92 ff ff ff       	jmp    1020 <_init+0x20>
    108e:	66 90                	xchg   ax,ax
    1090:	f3 0f 1e fa          	endbr64
    1094:	68 06 00 00 00       	push   0x6
    1099:	e9 82 ff ff ff       	jmp    1020 <_init+0x20>
    109e:	66 90                	xchg   ax,ax
    10a0:	f3 0f 1e fa          	endbr64
    10a4:	68 07 00 00 00       	push   0x7
    10a9:	e9 72 ff ff ff       	jmp    1020 <_init+0x20>
    10ae:	66 90                	xchg   ax,ax
    10b0:	f3 0f 1e fa          	endbr64
    10b4:	68 08 00 00 00       	push   0x8
    10b9:	e9 62 ff ff ff       	jmp    1020 <_init+0x20>
    10be:	66 90                	xchg   ax,ax
    10c0:	f3 0f 1e fa          	endbr64
    10c4:	68 09 00 00 00       	push   0x9
    10c9:	e9 52 ff ff ff       	jmp    1020 <_init+0x20>
    10ce:	66 90                	xchg   ax,ax
    10d0:	f3 0f 1e fa          	endbr64
    10d4:	68 0a 00 00 00       	push   0xa
    10d9:	e9 42 ff ff ff       	jmp    1020 <_init+0x20>
    10de:	66 90                	xchg   ax,ax
    10e0:	f3 0f 1e fa          	endbr64
    10e4:	68 0b 00 00 00       	push   0xb
    10e9:	e9 32 ff ff ff       	jmp    1020 <_init+0x20>
    10ee:	66 90                	xchg   ax,ax
    10f0:	f3 0f 1e fa          	endbr64
    10f4:	68 0c 00 00 00       	push   0xc
    10f9:	e9 22 ff ff ff       	jmp    1020 <_init+0x20>
    10fe:	66 90                	xchg   ax,ax
    1100:	f3 0f 1e fa          	endbr64
    1104:	68 0d 00 00 00       	push   0xd
    1109:	e9 12 ff ff ff       	jmp    1020 <_init+0x20>
    110e:	66 90                	xchg   ax,ax
    1110:	f3 0f 1e fa          	endbr64
    1114:	68 0e 00 00 00       	push   0xe
    1119:	e9 02 ff ff ff       	jmp    1020 <_init+0x20>
    111e:	66 90                	xchg   ax,ax
    1120:	f3 0f 1e fa          	endbr64
    1124:	68 0f 00 00 00       	push   0xf
    1129:	e9 f2 fe ff ff       	jmp    1020 <_init+0x20>
    112e:	66 90                	xchg   ax,ax
    1130:	f3 0f 1e fa          	endbr64
    1134:	68 10 00 00 00       	push   0x10
    1139:	e9 e2 fe ff ff       	jmp    1020 <_init+0x20>
    113e:	66 90                	xchg   ax,ax

Disassembly of section .plt.got:

0000000000001140 <__cxa_finalize@plt>:
    1140:	f3 0f 1e fa          	endbr64
    1144:	ff 25 ae 3e 00 00    	jmp    QWORD PTR [rip+0x3eae]        # 4ff8 <__cxa_finalize@GLIBC_2.2.5>
    114a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

Disassembly of section .plt.sec:

0000000000001150 <free@plt>:
    1150:	f3 0f 1e fa          	endbr64
    1154:	ff 25 f6 3d 00 00    	jmp    QWORD PTR [rip+0x3df6]        # 4f50 <free@GLIBC_2.2.5>
    115a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001160 <__errno_location@plt>:
    1160:	f3 0f 1e fa          	endbr64
    1164:	ff 25 ee 3d 00 00    	jmp    QWORD PTR [rip+0x3dee]        # 4f58 <__errno_location@GLIBC_2.2.5>
    116a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001170 <fread@plt>:
    1170:	f3 0f 1e fa          	endbr64
    1174:	ff 25 e6 3d 00 00    	jmp    QWORD PTR [rip+0x3de6]        # 4f60 <fread@GLIBC_2.2.5>
    117a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001180 <clock_gettime@plt>:
    1180:	f3 0f 1e fa          	endbr64
    1184:	ff 25 de 3d 00 00    	jmp    QWORD PTR [rip+0x3dde]        # 4f68 <clock_gettime@GLIBC_2.17>
    118a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001190 <fclose@plt>:
    1190:	f3 0f 1e fa          	endbr64
    1194:	ff 25 d6 3d 00 00    	jmp    QWORD PTR [rip+0x3dd6]        # 4f70 <fclose@GLIBC_2.2.5>
    119a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000011a0 <__stack_chk_fail@plt>:
    11a0:	f3 0f 1e fa          	endbr64
    11a4:	ff 25 ce 3d 00 00    	jmp    QWORD PTR [rip+0x3dce]        # 4f78 <__stack_chk_fail@GLIBC_2.4>
    11aa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000011b0 <printf@plt>:
    11b0:	f3 0f 1e fa          	endbr64
    11b4:	ff 25 c6 3d 00 00    	jmp    QWORD PTR [rip+0x3dc6]        # 4f80 <printf@GLIBC_2.2.5>
    11ba:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000011c0 <snprintf@plt>:
    11c0:	f3 0f 1e fa          	endbr64
    11c4:	ff 25 be 3d 00 00    	jmp    QWORD PTR [rip+0x3dbe]        # 4f88 <snprintf@GLIBC_2.2.5>
    11ca:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000011d0 <strtof@plt>:
    11d0:	f3 0f 1e fa          	endbr64
    11d4:	ff 25 b6 3d 00 00    	jmp    QWORD PTR [rip+0x3db6]        # 4f90 <strtof@GLIBC_2.2.5>
    11da:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000011e0 <memset@plt>:
    11e0:	f3 0f 1e fa          	endbr64
    11e4:	ff 25 ae 3d 00 00    	jmp    QWORD PTR [rip+0x3dae]        # 4f98 <memset@GLIBC_2.2.5>
    11ea:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000011f0 <fgetc@plt>:
    11f0:	f3 0f 1e fa          	endbr64
    11f4:	ff 25 a6 3d 00 00    	jmp    QWORD PTR [rip+0x3da6]        # 4fa0 <fgetc@GLIBC_2.2.5>
    11fa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001200 <fgets@plt>:
    1200:	f3 0f 1e fa          	endbr64
    1204:	ff 25 9e 3d 00 00    	jmp    QWORD PTR [rip+0x3d9e]        # 4fa8 <fgets@GLIBC_2.2.5>
    120a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001210 <strtoull@plt>:
    1210:	f3 0f 1e fa          	endbr64
    1214:	ff 25 96 3d 00 00    	jmp    QWORD PTR [rip+0x3d96]        # 4fb0 <strtoull@GLIBC_2.2.5>
    121a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001220 <fprintf@plt>:
    1220:	f3 0f 1e fa          	endbr64
    1224:	ff 25 8e 3d 00 00    	jmp    QWORD PTR [rip+0x3d8e]        # 4fb8 <fprintf@GLIBC_2.2.5>
    122a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001230 <malloc@plt>:
    1230:	f3 0f 1e fa          	endbr64
    1234:	ff 25 86 3d 00 00    	jmp    QWORD PTR [rip+0x3d86]        # 4fc0 <malloc@GLIBC_2.2.5>
    123a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001240 <fopen@plt>:
    1240:	f3 0f 1e fa          	endbr64
    1244:	ff 25 7e 3d 00 00    	jmp    QWORD PTR [rip+0x3d7e]        # 4fc8 <fopen@GLIBC_2.2.5>
    124a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001250 <fwrite@plt>:
    1250:	f3 0f 1e fa          	endbr64
    1254:	ff 25 76 3d 00 00    	jmp    QWORD PTR [rip+0x3d76]        # 4fd0 <fwrite@GLIBC_2.2.5>
    125a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

Disassembly of section .text:

0000000000001260 <_start>:
    1260:	f3 0f 1e fa          	endbr64
    1264:	31 ed                	xor    ebp,ebp
    1266:	49 89 d1             	mov    r9,rdx
    1269:	5e                   	pop    rsi
    126a:	48 89 e2             	mov    rdx,rsp
    126d:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
    1271:	50                   	push   rax
    1272:	54                   	push   rsp
    1273:	45 31 c0             	xor    r8d,r8d
    1276:	31 c9                	xor    ecx,ecx
    1278:	48 8d 3d ab 02 00 00 	lea    rdi,[rip+0x2ab]        # 152a <main>
    127f:	ff 15 53 3d 00 00    	call   QWORD PTR [rip+0x3d53]        # 4fd8 <__libc_start_main@GLIBC_2.34>
    1285:	f4                   	hlt
    1286:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    128d:	00 00 00 

0000000000001290 <deregister_tm_clones>:
    1290:	48 8d 3d 79 3d 00 00 	lea    rdi,[rip+0x3d79]        # 5010 <__TMC_END__>
    1297:	48 8d 05 72 3d 00 00 	lea    rax,[rip+0x3d72]        # 5010 <__TMC_END__>
    129e:	48 39 f8             	cmp    rax,rdi
    12a1:	74 15                	je     12b8 <deregister_tm_clones+0x28>
    12a3:	48 8b 05 36 3d 00 00 	mov    rax,QWORD PTR [rip+0x3d36]        # 4fe0 <_ITM_deregisterTMCloneTable@Base>
    12aa:	48 85 c0             	test   rax,rax
    12ad:	74 09                	je     12b8 <deregister_tm_clones+0x28>
    12af:	ff e0                	jmp    rax
    12b1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    12b8:	c3                   	ret
    12b9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

00000000000012c0 <register_tm_clones>:
    12c0:	48 8d 3d 49 3d 00 00 	lea    rdi,[rip+0x3d49]        # 5010 <__TMC_END__>
    12c7:	48 8d 35 42 3d 00 00 	lea    rsi,[rip+0x3d42]        # 5010 <__TMC_END__>
    12ce:	48 29 fe             	sub    rsi,rdi
    12d1:	48 89 f0             	mov    rax,rsi
    12d4:	48 c1 ee 3f          	shr    rsi,0x3f
    12d8:	48 c1 f8 03          	sar    rax,0x3
    12dc:	48 01 c6             	add    rsi,rax
    12df:	48 d1 fe             	sar    rsi,1
    12e2:	74 14                	je     12f8 <register_tm_clones+0x38>
    12e4:	48 8b 05 05 3d 00 00 	mov    rax,QWORD PTR [rip+0x3d05]        # 4ff0 <_ITM_registerTMCloneTable@Base>
    12eb:	48 85 c0             	test   rax,rax
    12ee:	74 08                	je     12f8 <register_tm_clones+0x38>
    12f0:	ff e0                	jmp    rax
    12f2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
    12f8:	c3                   	ret
    12f9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001300 <__do_global_dtors_aux>:
    1300:	f3 0f 1e fa          	endbr64
    1304:	80 3d 1d 3d 00 00 00 	cmp    BYTE PTR [rip+0x3d1d],0x0        # 5028 <completed.0>
    130b:	75 2b                	jne    1338 <__do_global_dtors_aux+0x38>
    130d:	55                   	push   rbp
    130e:	48 83 3d e2 3c 00 00 	cmp    QWORD PTR [rip+0x3ce2],0x0        # 4ff8 <__cxa_finalize@GLIBC_2.2.5>
    1315:	00 
    1316:	48 89 e5             	mov    rbp,rsp
    1319:	74 0c                	je     1327 <__do_global_dtors_aux+0x27>
    131b:	48 8b 3d e6 3c 00 00 	mov    rdi,QWORD PTR [rip+0x3ce6]        # 5008 <__dso_handle>
    1322:	e8 19 fe ff ff       	call   1140 <__cxa_finalize@plt>
    1327:	e8 64 ff ff ff       	call   1290 <deregister_tm_clones>
    132c:	c6 05 f5 3c 00 00 01 	mov    BYTE PTR [rip+0x3cf5],0x1        # 5028 <completed.0>
    1333:	5d                   	pop    rbp
    1334:	c3                   	ret
    1335:	0f 1f 00             	nop    DWORD PTR [rax]
    1338:	c3                   	ret
    1339:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001340 <frame_dummy>:
    1340:	f3 0f 1e fa          	endbr64
    1344:	e9 77 ff ff ff       	jmp    12c0 <register_tm_clones>

0000000000001349 <obter_tempo_segundos>:
    1349:	f3 0f 1e fa          	endbr64
    134d:	55                   	push   rbp
    134e:	48 89 e5             	mov    rbp,rsp
    1351:	48 83 ec 20          	sub    rsp,0x20
    1355:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    135c:	00 00 
    135e:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    1362:	31 c0                	xor    eax,eax
    1364:	48 8d 45 e0          	lea    rax,[rbp-0x20]
    1368:	48 89 c6             	mov    rsi,rax
    136b:	bf 01 00 00 00       	mov    edi,0x1
    1370:	e8 0b fe ff ff       	call   1180 <clock_gettime@plt>
    1375:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
    1379:	66 0f ef c9          	pxor   xmm1,xmm1
    137d:	f2 48 0f 2a c8       	cvtsi2sd xmm1,rax
    1382:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
    1386:	66 0f ef d2          	pxor   xmm2,xmm2
    138a:	f2 48 0f 2a d0       	cvtsi2sd xmm2,rax
    138f:	f2 0f 10 05 01 1e 00 	movsd  xmm0,QWORD PTR [rip+0x1e01]        # 3198 <_IO_stdin_used+0x198>
    1396:	00 
    1397:	f2 0f 59 c2          	mulsd  xmm0,xmm2
    139b:	f2 0f 58 c1          	addsd  xmm0,xmm1
    139f:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    13a3:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    13aa:	00 00 
    13ac:	74 05                	je     13b3 <obter_tempo_segundos+0x6a>
    13ae:	e8 ed fd ff ff       	call   11a0 <__stack_chk_fail@plt>
    13b3:	c9                   	leave
    13b4:	c3                   	ret

00000000000013b5 <matrix_multiply>:
    13b5:	f3 0f 1e fa          	endbr64
    13b9:	55                   	push   rbp
    13ba:	48 89 e5             	mov    rbp,rsp
    13bd:	48 83 ec 50          	sub    rsp,0x50
    13c1:	48 89 7d c8          	mov    QWORD PTR [rbp-0x38],rdi
    13c5:	48 89 75 c0          	mov    QWORD PTR [rbp-0x40],rsi
    13c9:	48 89 55 b8          	mov    QWORD PTR [rbp-0x48],rdx
    13cd:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
    13d1:	48 8b 10             	mov    rdx,QWORD PTR [rax]
    13d4:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
    13d8:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
    13dc:	48 0f af c2          	imul   rax,rdx
    13e0:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    13e4:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    13e8:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
    13ef:	00 
    13f0:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
    13f4:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    13f8:	be 00 00 00 00       	mov    esi,0x0
    13fd:	48 89 c7             	mov    rdi,rax
    1400:	e8 db fd ff ff       	call   11e0 <memset@plt>
    1405:	48 c7 45 e0 00 00 00 	mov    QWORD PTR [rbp-0x20],0x0
    140c:	00 
    140d:	e9 03 01 00 00       	jmp    1515 <matrix_multiply+0x160>
    1412:	48 c7 45 e8 00 00 00 	mov    QWORD PTR [rbp-0x18],0x0
    1419:	00 
    141a:	e9 df 00 00 00       	jmp    14fe <matrix_multiply+0x149>
    141f:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
    1423:	48 8b 50 10          	mov    rdx,QWORD PTR [rax+0x10]
    1427:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
    142b:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
    142f:	48 0f af 45 e0       	imul   rax,QWORD PTR [rbp-0x20]
    1434:	48 89 c1             	mov    rcx,rax
    1437:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
    143b:	48 01 c8             	add    rax,rcx
    143e:	48 c1 e0 02          	shl    rax,0x2
    1442:	48 01 d0             	add    rax,rdx
    1445:	f3 0f 10 00          	movss  xmm0,DWORD PTR [rax]
    1449:	f3 0f 11 45 dc       	movss  DWORD PTR [rbp-0x24],xmm0
    144e:	48 c7 45 f0 00 00 00 	mov    QWORD PTR [rbp-0x10],0x0
    1455:	00 
    1456:	e9 8c 00 00 00       	jmp    14e7 <matrix_multiply+0x132>
    145b:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
    145f:	48 8b 50 10          	mov    rdx,QWORD PTR [rax+0x10]
    1463:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
    1467:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
    146b:	48 0f af 45 e0       	imul   rax,QWORD PTR [rbp-0x20]
    1470:	48 89 c1             	mov    rcx,rax
    1473:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1477:	48 01 c8             	add    rax,rcx
    147a:	48 c1 e0 02          	shl    rax,0x2
    147e:	48 01 d0             	add    rax,rdx
    1481:	f3 0f 10 08          	movss  xmm1,DWORD PTR [rax]
    1485:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1489:	48 8b 50 10          	mov    rdx,QWORD PTR [rax+0x10]
    148d:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1491:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
    1495:	48 0f af 45 e8       	imul   rax,QWORD PTR [rbp-0x18]
    149a:	48 89 c1             	mov    rcx,rax
    149d:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    14a1:	48 01 c8             	add    rax,rcx
    14a4:	48 c1 e0 02          	shl    rax,0x2
    14a8:	48 01 d0             	add    rax,rdx
    14ab:	f3 0f 10 00          	movss  xmm0,DWORD PTR [rax]
    14af:	f3 0f 59 45 dc       	mulss  xmm0,DWORD PTR [rbp-0x24]
    14b4:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
    14b8:	48 8b 50 10          	mov    rdx,QWORD PTR [rax+0x10]
    14bc:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
    14c0:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
    14c4:	48 0f af 45 e0       	imul   rax,QWORD PTR [rbp-0x20]
    14c9:	48 89 c1             	mov    rcx,rax
    14cc:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    14d0:	48 01 c8             	add    rax,rcx
    14d3:	48 c1 e0 02          	shl    rax,0x2
    14d7:	48 01 d0             	add    rax,rdx
    14da:	f3 0f 58 c1          	addss  xmm0,xmm1
    14de:	f3 0f 11 00          	movss  DWORD PTR [rax],xmm0
    14e2:	48 83 45 f0 01       	add    QWORD PTR [rbp-0x10],0x1
    14e7:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    14eb:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
    14ef:	48 39 45 f0          	cmp    QWORD PTR [rbp-0x10],rax
    14f3:	0f 82 62 ff ff ff    	jb     145b <matrix_multiply+0xa6>
    14f9:	48 83 45 e8 01       	add    QWORD PTR [rbp-0x18],0x1
    14fe:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
    1502:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
    1506:	48 39 45 e8          	cmp    QWORD PTR [rbp-0x18],rax
    150a:	0f 82 0f ff ff ff    	jb     141f <matrix_multiply+0x6a>
    1510:	48 83 45 e0 01       	add    QWORD PTR [rbp-0x20],0x1
    1515:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
    1519:	48 8b 00             	mov    rax,QWORD PTR [rax]
    151c:	48 39 45 e0          	cmp    QWORD PTR [rbp-0x20],rax
    1520:	0f 82 ec fe ff ff    	jb     1412 <matrix_multiply+0x5d>
    1526:	90                   	nop
    1527:	90                   	nop
    1528:	c9                   	leave
    1529:	c3                   	ret

000000000000152a <main>:
    152a:	f3 0f 1e fa          	endbr64
    152e:	55                   	push   rbp
    152f:	48 89 e5             	mov    rbp,rsp
    1532:	48 81 ec e0 00 00 00 	sub    rsp,0xe0
    1539:	89 bd 2c ff ff ff    	mov    DWORD PTR [rbp-0xd4],edi
    153f:	48 89 b5 20 ff ff ff 	mov    QWORD PTR [rbp-0xe0],rsi
    1546:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    154d:	00 00 
    154f:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    1553:	31 c0                	xor    eax,eax
    1555:	83 bd 2c ff ff ff 04 	cmp    DWORD PTR [rbp-0xd4],0x4
    155c:	74 32                	je     1590 <main+0x66>
    155e:	48 8b 85 20 ff ff ff 	mov    rax,QWORD PTR [rbp-0xe0]
    1565:	48 8b 10             	mov    rdx,QWORD PTR [rax]
    1568:	48 8b 05 b1 3a 00 00 	mov    rax,QWORD PTR [rip+0x3ab1]        # 5020 <stderr@GLIBC_2.2.5>
    156f:	48 8d 0d 92 1a 00 00 	lea    rcx,[rip+0x1a92]        # 3008 <_IO_stdin_used+0x8>
    1576:	48 89 ce             	mov    rsi,rcx
    1579:	48 89 c7             	mov    rdi,rax
    157c:	b8 00 00 00 00       	mov    eax,0x0
    1581:	e8 9a fc ff ff       	call   1220 <fprintf@plt>
    1586:	b8 01 00 00 00       	mov    eax,0x1
    158b:	e9 28 06 00 00       	jmp    1bb8 <main+0x68e>
    1590:	48 8b 85 20 ff ff ff 	mov    rax,QWORD PTR [rbp-0xe0]
    1597:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
    159b:	48 89 85 38 ff ff ff 	mov    QWORD PTR [rbp-0xc8],rax
    15a2:	48 8b 85 20 ff ff ff 	mov    rax,QWORD PTR [rbp-0xe0]
    15a9:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    15ad:	48 89 85 40 ff ff ff 	mov    QWORD PTR [rbp-0xc0],rax
    15b4:	48 8b 85 20 ff ff ff 	mov    rax,QWORD PTR [rbp-0xe0]
    15bb:	48 8b 40 18          	mov    rax,QWORD PTR [rax+0x18]
    15bf:	48 89 85 48 ff ff ff 	mov    QWORD PTR [rbp-0xb8],rax
    15c6:	e8 7e fd ff ff       	call   1349 <obter_tempo_segundos>
    15cb:	66 48 0f 7e c0       	movq   rax,xmm0
    15d0:	48 89 85 50 ff ff ff 	mov    QWORD PTR [rbp-0xb0],rax
    15d7:	48 8b 85 38 ff ff ff 	mov    rax,QWORD PTR [rbp-0xc8]
    15de:	48 8d 15 59 1a 00 00 	lea    rdx,[rip+0x1a59]        # 303e <_IO_stdin_used+0x3e>
    15e5:	48 89 d6             	mov    rsi,rdx
    15e8:	48 89 c7             	mov    rdi,rax
    15eb:	e8 50 fc ff ff       	call   1240 <fopen@plt>
    15f0:	48 89 85 58 ff ff ff 	mov    QWORD PTR [rbp-0xa8],rax
    15f7:	48 83 bd 58 ff ff ff 	cmp    QWORD PTR [rbp-0xa8],0x0
    15fe:	00 
    15ff:	75 2f                	jne    1630 <main+0x106>
    1601:	48 8b 05 18 3a 00 00 	mov    rax,QWORD PTR [rip+0x3a18]        # 5020 <stderr@GLIBC_2.2.5>
    1608:	48 8b 95 38 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xc8]
    160f:	48 8d 0d 32 1a 00 00 	lea    rcx,[rip+0x1a32]        # 3048 <_IO_stdin_used+0x48>
    1616:	48 89 ce             	mov    rsi,rcx
    1619:	48 89 c7             	mov    rdi,rax
    161c:	b8 00 00 00 00       	mov    eax,0x0
    1621:	e8 fa fb ff ff       	call   1220 <fprintf@plt>
    1626:	b8 01 00 00 00       	mov    eax,0x1
    162b:	e9 88 05 00 00       	jmp    1bb8 <main+0x68e>
    1630:	48 8b 85 40 ff ff ff 	mov    rax,QWORD PTR [rbp-0xc0]
    1637:	48 8d 15 00 1a 00 00 	lea    rdx,[rip+0x1a00]        # 303e <_IO_stdin_used+0x3e>
    163e:	48 89 d6             	mov    rsi,rdx
    1641:	48 89 c7             	mov    rdi,rax
    1644:	e8 f7 fb ff ff       	call   1240 <fopen@plt>
    1649:	48 89 85 60 ff ff ff 	mov    QWORD PTR [rbp-0xa0],rax
    1650:	48 83 bd 60 ff ff ff 	cmp    QWORD PTR [rbp-0xa0],0x0
    1657:	00 
    1658:	75 3e                	jne    1698 <main+0x16e>
    165a:	48 8b 05 bf 39 00 00 	mov    rax,QWORD PTR [rip+0x39bf]        # 5020 <stderr@GLIBC_2.2.5>
    1661:	48 8b 95 40 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xc0]
    1668:	48 8d 0d d9 19 00 00 	lea    rcx,[rip+0x19d9]        # 3048 <_IO_stdin_used+0x48>
    166f:	48 89 ce             	mov    rsi,rcx
    1672:	48 89 c7             	mov    rdi,rax
    1675:	b8 00 00 00 00       	mov    eax,0x0
    167a:	e8 a1 fb ff ff       	call   1220 <fprintf@plt>
    167f:	48 8b 85 58 ff ff ff 	mov    rax,QWORD PTR [rbp-0xa8]
    1686:	48 89 c7             	mov    rdi,rax
    1689:	e8 02 fb ff ff       	call   1190 <fclose@plt>
    168e:	b8 01 00 00 00       	mov    eax,0x1
    1693:	e9 20 05 00 00       	jmp    1bb8 <main+0x68e>
    1698:	48 8b 95 58 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xa8]
    169f:	48 8d 45 d0          	lea    rax,[rbp-0x30]
    16a3:	48 89 d1             	mov    rcx,rdx
    16a6:	ba 02 00 00 00       	mov    edx,0x2
    16ab:	be 08 00 00 00       	mov    esi,0x8
    16b0:	48 89 c7             	mov    rdi,rax
    16b3:	e8 b8 fa ff ff       	call   1170 <fread@plt>
    16b8:	48 83 f8 02          	cmp    rax,0x2
    16bc:	74 4d                	je     170b <main+0x1e1>
    16be:	48 8b 05 5b 39 00 00 	mov    rax,QWORD PTR [rip+0x395b]        # 5020 <stderr@GLIBC_2.2.5>
    16c5:	48 8b 95 38 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xc8]
    16cc:	48 8d 0d 9d 19 00 00 	lea    rcx,[rip+0x199d]        # 3070 <_IO_stdin_used+0x70>
    16d3:	48 89 ce             	mov    rsi,rcx
    16d6:	48 89 c7             	mov    rdi,rax
    16d9:	b8 00 00 00 00       	mov    eax,0x0
    16de:	e8 3d fb ff ff       	call   1220 <fprintf@plt>
    16e3:	48 8b 85 58 ff ff ff 	mov    rax,QWORD PTR [rbp-0xa8]
    16ea:	48 89 c7             	mov    rdi,rax
    16ed:	e8 9e fa ff ff       	call   1190 <fclose@plt>
    16f2:	48 8b 85 60 ff ff ff 	mov    rax,QWORD PTR [rbp-0xa0]
    16f9:	48 89 c7             	mov    rdi,rax
    16fc:	e8 8f fa ff ff       	call   1190 <fclose@plt>
    1701:	b8 01 00 00 00       	mov    eax,0x1
    1706:	e9 ad 04 00 00       	jmp    1bb8 <main+0x68e>
    170b:	48 8b 95 60 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xa0]
    1712:	48 8d 45 e0          	lea    rax,[rbp-0x20]
    1716:	48 89 d1             	mov    rcx,rdx
    1719:	ba 02 00 00 00       	mov    edx,0x2
    171e:	be 08 00 00 00       	mov    esi,0x8
    1723:	48 89 c7             	mov    rdi,rax
    1726:	e8 45 fa ff ff       	call   1170 <fread@plt>
    172b:	48 83 f8 02          	cmp    rax,0x2
    172f:	74 4d                	je     177e <main+0x254>
    1731:	48 8b 05 e8 38 00 00 	mov    rax,QWORD PTR [rip+0x38e8]        # 5020 <stderr@GLIBC_2.2.5>
    1738:	48 8b 95 40 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xc0]
    173f:	48 8d 0d 2a 19 00 00 	lea    rcx,[rip+0x192a]        # 3070 <_IO_stdin_used+0x70>
    1746:	48 89 ce             	mov    rsi,rcx
    1749:	48 89 c7             	mov    rdi,rax
    174c:	b8 00 00 00 00       	mov    eax,0x0
    1751:	e8 ca fa ff ff       	call   1220 <fprintf@plt>
    1756:	48 8b 85 58 ff ff ff 	mov    rax,QWORD PTR [rbp-0xa8]
    175d:	48 89 c7             	mov    rdi,rax
    1760:	e8 2b fa ff ff       	call   1190 <fclose@plt>
    1765:	48 8b 85 60 ff ff ff 	mov    rax,QWORD PTR [rbp-0xa0]
    176c:	48 89 c7             	mov    rdi,rax
    176f:	e8 1c fa ff ff       	call   1190 <fclose@plt>
    1774:	b8 01 00 00 00       	mov    eax,0x1
    1779:	e9 3a 04 00 00       	jmp    1bb8 <main+0x68e>
    177e:	48 8b 85 58 ff ff ff 	mov    rax,QWORD PTR [rbp-0xa8]
    1785:	48 89 c7             	mov    rdi,rax
    1788:	e8 03 fa ff ff       	call   1190 <fclose@plt>
    178d:	48 8b 85 60 ff ff ff 	mov    rax,QWORD PTR [rbp-0xa0]
    1794:	48 89 c7             	mov    rdi,rax
    1797:	e8 f4 f9 ff ff       	call   1190 <fclose@plt>
    179c:	48 8b 45 d0          	mov    rax,QWORD PTR [rbp-0x30]
    17a0:	48 89 85 68 ff ff ff 	mov    QWORD PTR [rbp-0x98],rax
    17a7:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    17ab:	48 89 85 70 ff ff ff 	mov    QWORD PTR [rbp-0x90],rax
    17b2:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
    17b6:	48 89 85 78 ff ff ff 	mov    QWORD PTR [rbp-0x88],rax
    17bd:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
    17c1:	48 89 45 80          	mov    QWORD PTR [rbp-0x80],rax
    17c5:	48 8b 85 70 ff ff ff 	mov    rax,QWORD PTR [rbp-0x90]
    17cc:	48 3b 85 78 ff ff ff 	cmp    rax,QWORD PTR [rbp-0x88]
    17d3:	74 44                	je     1819 <main+0x2ef>
    17d5:	48 8b 05 44 38 00 00 	mov    rax,QWORD PTR [rip+0x3844]        # 5020 <stderr@GLIBC_2.2.5>
    17dc:	48 8b 7d 80          	mov    rdi,QWORD PTR [rbp-0x80]
    17e0:	48 8b b5 78 ff ff ff 	mov    rsi,QWORD PTR [rbp-0x88]
    17e7:	48 8b 8d 70 ff ff ff 	mov    rcx,QWORD PTR [rbp-0x90]
    17ee:	48 8b 95 68 ff ff ff 	mov    rdx,QWORD PTR [rbp-0x98]
    17f5:	49 89 f9             	mov    r9,rdi
    17f8:	49 89 f0             	mov    r8,rsi
    17fb:	48 8d 35 8e 18 00 00 	lea    rsi,[rip+0x188e]        # 3090 <_IO_stdin_used+0x90>
    1802:	48 89 c7             	mov    rdi,rax
    1805:	b8 00 00 00 00       	mov    eax,0x0
    180a:	e8 11 fa ff ff       	call   1220 <fprintf@plt>
    180f:	b8 01 00 00 00       	mov    eax,0x1
    1814:	e9 9f 03 00 00       	jmp    1bb8 <main+0x68e>
    1819:	48 8b 95 70 ff ff ff 	mov    rdx,QWORD PTR [rbp-0x90]
    1820:	48 8b 85 68 ff ff ff 	mov    rax,QWORD PTR [rbp-0x98]
    1827:	48 89 d6             	mov    rsi,rdx
    182a:	48 89 c7             	mov    rdi,rax
    182d:	e8 9c 03 00 00       	call   1bce <matrix_create>
    1832:	48 89 45 88          	mov    QWORD PTR [rbp-0x78],rax
    1836:	48 8b 55 80          	mov    rdx,QWORD PTR [rbp-0x80]
    183a:	48 8b 85 78 ff ff ff 	mov    rax,QWORD PTR [rbp-0x88]
    1841:	48 89 d6             	mov    rsi,rdx
    1844:	48 89 c7             	mov    rdi,rax
    1847:	e8 82 03 00 00       	call   1bce <matrix_create>
    184c:	48 89 45 90          	mov    QWORD PTR [rbp-0x70],rax
    1850:	48 8b 55 80          	mov    rdx,QWORD PTR [rbp-0x80]
    1854:	48 8b 85 68 ff ff ff 	mov    rax,QWORD PTR [rbp-0x98]
    185b:	48 89 d6             	mov    rsi,rdx
    185e:	48 89 c7             	mov    rdi,rax
    1861:	e8 68 03 00 00       	call   1bce <matrix_create>
    1866:	48 89 45 98          	mov    QWORD PTR [rbp-0x68],rax
    186a:	48 83 7d 88 00       	cmp    QWORD PTR [rbp-0x78],0x0
    186f:	74 0e                	je     187f <main+0x355>
    1871:	48 83 7d 90 00       	cmp    QWORD PTR [rbp-0x70],0x0
    1876:	74 07                	je     187f <main+0x355>
    1878:	48 83 7d 98 00       	cmp    QWORD PTR [rbp-0x68],0x0
    187d:	75 51                	jne    18d0 <main+0x3a6>
    187f:	48 8b 05 9a 37 00 00 	mov    rax,QWORD PTR [rip+0x379a]        # 5020 <stderr@GLIBC_2.2.5>
    1886:	48 89 c1             	mov    rcx,rax
    1889:	ba 37 00 00 00       	mov    edx,0x37
    188e:	be 01 00 00 00       	mov    esi,0x1
    1893:	48 8d 05 46 18 00 00 	lea    rax,[rip+0x1846]        # 30e0 <_IO_stdin_used+0xe0>
    189a:	48 89 c7             	mov    rdi,rax
    189d:	e8 ae f9 ff ff       	call   1250 <fwrite@plt>
    18a2:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
    18a6:	48 89 c7             	mov    rdi,rax
    18a9:	e8 ad 03 00 00       	call   1c5b <matrix_free>
    18ae:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    18b2:	48 89 c7             	mov    rdi,rax
    18b5:	e8 a1 03 00 00       	call   1c5b <matrix_free>
    18ba:	48 8b 45 98          	mov    rax,QWORD PTR [rbp-0x68]
    18be:	48 89 c7             	mov    rdi,rax
    18c1:	e8 95 03 00 00       	call   1c5b <matrix_free>
    18c6:	b8 01 00 00 00       	mov    eax,0x1
    18cb:	e9 e8 02 00 00       	jmp    1bb8 <main+0x68e>
    18d0:	48 8b 55 88          	mov    rdx,QWORD PTR [rbp-0x78]
    18d4:	48 8b 85 38 ff ff ff 	mov    rax,QWORD PTR [rbp-0xc8]
    18db:	48 89 d6             	mov    rsi,rdx
    18de:	48 89 c7             	mov    rdi,rax
    18e1:	e8 0f 12 00 00       	call   2af5 <matrix_read_bin>
    18e6:	85 c0                	test   eax,eax
    18e8:	74 53                	je     193d <main+0x413>
    18ea:	48 8b 05 2f 37 00 00 	mov    rax,QWORD PTR [rip+0x372f]        # 5020 <stderr@GLIBC_2.2.5>
    18f1:	48 8b 95 38 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xc8]
    18f8:	48 8d 0d 19 18 00 00 	lea    rcx,[rip+0x1819]        # 3118 <_IO_stdin_used+0x118>
    18ff:	48 89 ce             	mov    rsi,rcx
    1902:	48 89 c7             	mov    rdi,rax
    1905:	b8 00 00 00 00       	mov    eax,0x0
    190a:	e8 11 f9 ff ff       	call   1220 <fprintf@plt>
    190f:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
    1913:	48 89 c7             	mov    rdi,rax
    1916:	e8 40 03 00 00       	call   1c5b <matrix_free>
    191b:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    191f:	48 89 c7             	mov    rdi,rax
    1922:	e8 34 03 00 00       	call   1c5b <matrix_free>
    1927:	48 8b 45 98          	mov    rax,QWORD PTR [rbp-0x68]
    192b:	48 89 c7             	mov    rdi,rax
    192e:	e8 28 03 00 00       	call   1c5b <matrix_free>
    1933:	b8 01 00 00 00       	mov    eax,0x1
    1938:	e9 7b 02 00 00       	jmp    1bb8 <main+0x68e>
    193d:	48 8b 55 90          	mov    rdx,QWORD PTR [rbp-0x70]
    1941:	48 8b 85 40 ff ff ff 	mov    rax,QWORD PTR [rbp-0xc0]
    1948:	48 89 d6             	mov    rsi,rdx
    194b:	48 89 c7             	mov    rdi,rax
    194e:	e8 a2 11 00 00       	call   2af5 <matrix_read_bin>
    1953:	85 c0                	test   eax,eax
    1955:	74 53                	je     19aa <main+0x480>
    1957:	48 8b 05 c2 36 00 00 	mov    rax,QWORD PTR [rip+0x36c2]        # 5020 <stderr@GLIBC_2.2.5>
    195e:	48 8b 95 40 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xc0]
    1965:	48 8d 0d ac 17 00 00 	lea    rcx,[rip+0x17ac]        # 3118 <_IO_stdin_used+0x118>
    196c:	48 89 ce             	mov    rsi,rcx
    196f:	48 89 c7             	mov    rdi,rax
    1972:	b8 00 00 00 00       	mov    eax,0x0
    1977:	e8 a4 f8 ff ff       	call   1220 <fprintf@plt>
    197c:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
    1980:	48 89 c7             	mov    rdi,rax
    1983:	e8 d3 02 00 00       	call   1c5b <matrix_free>
    1988:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    198c:	48 89 c7             	mov    rdi,rax
    198f:	e8 c7 02 00 00       	call   1c5b <matrix_free>
    1994:	48 8b 45 98          	mov    rax,QWORD PTR [rbp-0x68]
    1998:	48 89 c7             	mov    rdi,rax
    199b:	e8 bb 02 00 00       	call   1c5b <matrix_free>
    19a0:	b8 01 00 00 00       	mov    eax,0x1
    19a5:	e9 0e 02 00 00       	jmp    1bb8 <main+0x68e>
    19aa:	e8 9a f9 ff ff       	call   1349 <obter_tempo_segundos>
    19af:	66 48 0f 7e c0       	movq   rax,xmm0
    19b4:	48 89 45 a0          	mov    QWORD PTR [rbp-0x60],rax
    19b8:	48 8b 55 98          	mov    rdx,QWORD PTR [rbp-0x68]
    19bc:	48 8b 4d 90          	mov    rcx,QWORD PTR [rbp-0x70]
    19c0:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
    19c4:	48 89 ce             	mov    rsi,rcx
    19c7:	48 89 c7             	mov    rdi,rax
    19ca:	e8 e6 f9 ff ff       	call   13b5 <matrix_multiply>
    19cf:	e8 75 f9 ff ff       	call   1349 <obter_tempo_segundos>
    19d4:	66 48 0f 7e c0       	movq   rax,xmm0
    19d9:	48 89 45 a8          	mov    QWORD PTR [rbp-0x58],rax
    19dd:	f2 0f 10 45 a8       	movsd  xmm0,QWORD PTR [rbp-0x58]
    19e2:	f2 0f 5c 45 a0       	subsd  xmm0,QWORD PTR [rbp-0x60]
    19e7:	f2 0f 11 45 b0       	movsd  QWORD PTR [rbp-0x50],xmm0
    19ec:	48 8b 55 98          	mov    rdx,QWORD PTR [rbp-0x68]
    19f0:	48 8b 85 48 ff ff ff 	mov    rax,QWORD PTR [rbp-0xb8]
    19f7:	48 89 d6             	mov    rsi,rdx
    19fa:	48 89 c7             	mov    rdi,rax
    19fd:	e8 42 0f 00 00       	call   2944 <matrix_write_bin>
    1a02:	85 c0                	test   eax,eax
    1a04:	74 53                	je     1a59 <main+0x52f>
    1a06:	48 8b 05 13 36 00 00 	mov    rax,QWORD PTR [rip+0x3613]        # 5020 <stderr@GLIBC_2.2.5>
    1a0d:	48 8b 95 48 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xb8]
    1a14:	48 8d 0d 1d 17 00 00 	lea    rcx,[rip+0x171d]        # 3138 <_IO_stdin_used+0x138>
    1a1b:	48 89 ce             	mov    rsi,rcx
    1a1e:	48 89 c7             	mov    rdi,rax
    1a21:	b8 00 00 00 00       	mov    eax,0x0
    1a26:	e8 f5 f7 ff ff       	call   1220 <fprintf@plt>
    1a2b:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
    1a2f:	48 89 c7             	mov    rdi,rax
    1a32:	e8 24 02 00 00       	call   1c5b <matrix_free>
    1a37:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    1a3b:	48 89 c7             	mov    rdi,rax
    1a3e:	e8 18 02 00 00       	call   1c5b <matrix_free>
    1a43:	48 8b 45 98          	mov    rax,QWORD PTR [rbp-0x68]
    1a47:	48 89 c7             	mov    rdi,rax
    1a4a:	e8 0c 02 00 00       	call   1c5b <matrix_free>
    1a4f:	b8 01 00 00 00       	mov    eax,0x1
    1a54:	e9 5f 01 00 00       	jmp    1bb8 <main+0x68e>
    1a59:	e8 eb f8 ff ff       	call   1349 <obter_tempo_segundos>
    1a5e:	66 48 0f 7e c0       	movq   rax,xmm0
    1a63:	48 89 45 b8          	mov    QWORD PTR [rbp-0x48],rax
    1a67:	f2 0f 10 45 b8       	movsd  xmm0,QWORD PTR [rbp-0x48]
    1a6c:	f2 0f 5c 85 50 ff ff 	subsd  xmm0,QWORD PTR [rbp-0xb0]
    1a73:	ff 
    1a74:	f2 0f 11 45 c0       	movsd  QWORD PTR [rbp-0x40],xmm0
    1a79:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
    1a7d:	48 8b 00             	mov    rax,QWORD PTR [rax]
    1a80:	48 85 c0             	test   rax,rax
    1a83:	78 0b                	js     1a90 <main+0x566>
    1a85:	66 0f ef c0          	pxor   xmm0,xmm0
    1a89:	f2 48 0f 2a c0       	cvtsi2sd xmm0,rax
    1a8e:	eb 19                	jmp    1aa9 <main+0x57f>
    1a90:	48 89 c2             	mov    rdx,rax
    1a93:	48 d1 ea             	shr    rdx,1
    1a96:	83 e0 01             	and    eax,0x1
    1a99:	48 09 c2             	or     rdx,rax
    1a9c:	66 0f ef c0          	pxor   xmm0,xmm0
    1aa0:	f2 48 0f 2a c2       	cvtsi2sd xmm0,rdx
    1aa5:	f2 0f 58 c0          	addsd  xmm0,xmm0
    1aa9:	66 0f 28 c8          	movapd xmm1,xmm0
    1aad:	f2 0f 58 c8          	addsd  xmm1,xmm0
    1ab1:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
    1ab5:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
    1ab9:	48 85 c0             	test   rax,rax
    1abc:	78 0b                	js     1ac9 <main+0x59f>
    1abe:	66 0f ef c0          	pxor   xmm0,xmm0
    1ac2:	f2 48 0f 2a c0       	cvtsi2sd xmm0,rax
    1ac7:	eb 19                	jmp    1ae2 <main+0x5b8>
    1ac9:	48 89 c2             	mov    rdx,rax
    1acc:	48 d1 ea             	shr    rdx,1
    1acf:	83 e0 01             	and    eax,0x1
    1ad2:	48 09 c2             	or     rdx,rax
    1ad5:	66 0f ef c0          	pxor   xmm0,xmm0
    1ad9:	f2 48 0f 2a c2       	cvtsi2sd xmm0,rdx
    1ade:	f2 0f 58 c0          	addsd  xmm0,xmm0
    1ae2:	f2 0f 59 c8          	mulsd  xmm1,xmm0
    1ae6:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    1aea:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
    1aee:	48 85 c0             	test   rax,rax
    1af1:	78 0b                	js     1afe <main+0x5d4>
    1af3:	66 0f ef c0          	pxor   xmm0,xmm0
    1af7:	f2 48 0f 2a c0       	cvtsi2sd xmm0,rax
    1afc:	eb 19                	jmp    1b17 <main+0x5ed>
    1afe:	48 89 c2             	mov    rdx,rax
    1b01:	48 d1 ea             	shr    rdx,1
    1b04:	83 e0 01             	and    eax,0x1
    1b07:	48 09 c2             	or     rdx,rax
    1b0a:	66 0f ef c0          	pxor   xmm0,xmm0
    1b0e:	f2 48 0f 2a c2       	cvtsi2sd xmm0,rdx
    1b13:	f2 0f 58 c0          	addsd  xmm0,xmm0
    1b17:	f2 0f 59 c1          	mulsd  xmm0,xmm1
    1b1b:	f2 0f 11 45 c8       	movsd  QWORD PTR [rbp-0x38],xmm0
    1b20:	66 0f ef c0          	pxor   xmm0,xmm0
    1b24:	f2 0f 11 85 30 ff ff 	movsd  QWORD PTR [rbp-0xd0],xmm0
    1b2b:	ff 
    1b2c:	f2 0f 10 45 b0       	movsd  xmm0,QWORD PTR [rbp-0x50]
    1b31:	66 0f ef c9          	pxor   xmm1,xmm1
    1b35:	66 0f 2f c1          	comisd xmm0,xmm1
    1b39:	76 22                	jbe    1b5d <main+0x633>
    1b3b:	f2 0f 10 4d b0       	movsd  xmm1,QWORD PTR [rbp-0x50]
    1b40:	f2 0f 10 05 58 16 00 	movsd  xmm0,QWORD PTR [rip+0x1658]        # 31a0 <_IO_stdin_used+0x1a0>
    1b47:	00 
    1b48:	f2 0f 59 c8          	mulsd  xmm1,xmm0
    1b4c:	f2 0f 10 45 c8       	movsd  xmm0,QWORD PTR [rbp-0x38]
    1b51:	f2 0f 5e c1          	divsd  xmm0,xmm1
    1b55:	f2 0f 11 85 30 ff ff 	movsd  QWORD PTR [rbp-0xd0],xmm0
    1b5c:	ff 
    1b5d:	f2 0f 10 8d 30 ff ff 	movsd  xmm1,QWORD PTR [rbp-0xd0]
    1b64:	ff 
    1b65:	f2 0f 10 45 b0       	movsd  xmm0,QWORD PTR [rbp-0x50]
    1b6a:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1b6e:	66 0f 28 d1          	movapd xmm2,xmm1
    1b72:	66 0f 28 c8          	movapd xmm1,xmm0
    1b76:	66 48 0f 6e c0       	movq   xmm0,rax
    1b7b:	48 8d 05 de 15 00 00 	lea    rax,[rip+0x15de]        # 3160 <_IO_stdin_used+0x160>
    1b82:	48 89 c7             	mov    rdi,rax
    1b85:	b8 03 00 00 00       	mov    eax,0x3
    1b8a:	e8 21 f6 ff ff       	call   11b0 <printf@plt>
    1b8f:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
    1b93:	48 89 c7             	mov    rdi,rax
    1b96:	e8 c0 00 00 00       	call   1c5b <matrix_free>
    1b9b:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    1b9f:	48 89 c7             	mov    rdi,rax
    1ba2:	e8 b4 00 00 00       	call   1c5b <matrix_free>
    1ba7:	48 8b 45 98          	mov    rax,QWORD PTR [rbp-0x68]
    1bab:	48 89 c7             	mov    rdi,rax
    1bae:	e8 a8 00 00 00       	call   1c5b <matrix_free>
    1bb3:	b8 00 00 00 00       	mov    eax,0x0
    1bb8:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    1bbc:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    1bc3:	00 00 
    1bc5:	74 05                	je     1bcc <main+0x6a2>
    1bc7:	e8 d4 f5 ff ff       	call   11a0 <__stack_chk_fail@plt>
    1bcc:	c9                   	leave
    1bcd:	c3                   	ret

0000000000001bce <matrix_create>:
    1bce:	f3 0f 1e fa          	endbr64
    1bd2:	55                   	push   rbp
    1bd3:	48 89 e5             	mov    rbp,rsp
    1bd6:	48 83 ec 20          	sub    rsp,0x20
    1bda:	48 89 7d e8          	mov    QWORD PTR [rbp-0x18],rdi
    1bde:	48 89 75 e0          	mov    QWORD PTR [rbp-0x20],rsi
    1be2:	bf 18 00 00 00       	mov    edi,0x18
    1be7:	e8 44 f6 ff ff       	call   1230 <malloc@plt>
    1bec:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    1bf0:	48 83 7d f8 00       	cmp    QWORD PTR [rbp-0x8],0x0
    1bf5:	75 07                	jne    1bfe <matrix_create+0x30>
    1bf7:	b8 00 00 00 00       	mov    eax,0x0
    1bfc:	eb 5b                	jmp    1c59 <matrix_create+0x8b>
    1bfe:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    1c02:	48 8b 55 e8          	mov    rdx,QWORD PTR [rbp-0x18]
    1c06:	48 89 10             	mov    QWORD PTR [rax],rdx
    1c09:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    1c0d:	48 8b 55 e0          	mov    rdx,QWORD PTR [rbp-0x20]
    1c11:	48 89 50 08          	mov    QWORD PTR [rax+0x8],rdx
    1c15:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
    1c19:	48 0f af 45 e0       	imul   rax,QWORD PTR [rbp-0x20]
    1c1e:	48 c1 e0 02          	shl    rax,0x2
    1c22:	48 89 c7             	mov    rdi,rax
    1c25:	e8 06 f6 ff ff       	call   1230 <malloc@plt>
    1c2a:	48 89 c2             	mov    rdx,rax
    1c2d:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    1c31:	48 89 50 10          	mov    QWORD PTR [rax+0x10],rdx
    1c35:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    1c39:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    1c3d:	48 85 c0             	test   rax,rax
    1c40:	75 13                	jne    1c55 <matrix_create+0x87>
    1c42:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    1c46:	48 89 c7             	mov    rdi,rax
    1c49:	e8 02 f5 ff ff       	call   1150 <free@plt>
    1c4e:	b8 00 00 00 00       	mov    eax,0x0
    1c53:	eb 04                	jmp    1c59 <matrix_create+0x8b>
    1c55:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    1c59:	c9                   	leave
    1c5a:	c3                   	ret

0000000000001c5b <matrix_free>:
    1c5b:	f3 0f 1e fa          	endbr64
    1c5f:	55                   	push   rbp
    1c60:	48 89 e5             	mov    rbp,rsp
    1c63:	48 83 ec 10          	sub    rsp,0x10
    1c67:	48 89 7d f8          	mov    QWORD PTR [rbp-0x8],rdi
    1c6b:	48 83 7d f8 00       	cmp    QWORD PTR [rbp-0x8],0x0
    1c70:	74 1e                	je     1c90 <matrix_free+0x35>
    1c72:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    1c76:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    1c7a:	48 89 c7             	mov    rdi,rax
    1c7d:	e8 ce f4 ff ff       	call   1150 <free@plt>
    1c82:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    1c86:	48 89 c7             	mov    rdi,rax
    1c89:	e8 c2 f4 ff ff       	call   1150 <free@plt>
    1c8e:	eb 01                	jmp    1c91 <matrix_free+0x36>
    1c90:	90                   	nop
    1c91:	c9                   	leave
    1c92:	c3                   	ret

0000000000001c93 <calculate_element_count>:
    1c93:	f3 0f 1e fa          	endbr64
    1c97:	55                   	push   rbp
    1c98:	48 89 e5             	mov    rbp,rsp
    1c9b:	48 89 7d e8          	mov    QWORD PTR [rbp-0x18],rdi
    1c9f:	48 89 75 e0          	mov    QWORD PTR [rbp-0x20],rsi
    1ca3:	48 89 55 d8          	mov    QWORD PTR [rbp-0x28],rdx
    1ca7:	48 83 7d e8 00       	cmp    QWORD PTR [rbp-0x18],0x0
    1cac:	74 0e                	je     1cbc <calculate_element_count+0x29>
    1cae:	48 83 7d e0 00       	cmp    QWORD PTR [rbp-0x20],0x0
    1cb3:	74 07                	je     1cbc <calculate_element_count+0x29>
    1cb5:	48 83 7d d8 00       	cmp    QWORD PTR [rbp-0x28],0x0
    1cba:	75 07                	jne    1cc3 <calculate_element_count+0x30>
    1cbc:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1cc1:	eb 57                	jmp    1d1a <calculate_element_count+0x87>
    1cc3:	b9 00 00 00 00       	mov    ecx,0x0
    1cc8:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
    1ccc:	48 f7 65 e0          	mul    QWORD PTR [rbp-0x20]
    1cd0:	71 05                	jno    1cd7 <calculate_element_count+0x44>
    1cd2:	b9 01 00 00 00       	mov    ecx,0x1
    1cd7:	48 89 c8             	mov    rax,rcx
    1cda:	48 85 c0             	test   rax,rax
    1cdd:	74 07                	je     1ce6 <calculate_element_count+0x53>
    1cdf:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1ce4:	eb 34                	jmp    1d1a <calculate_element_count+0x87>
    1ce6:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
    1cea:	48 0f af 45 e0       	imul   rax,QWORD PTR [rbp-0x20]
    1cef:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    1cf3:	48 b8 ff ff ff ff ff 	movabs rax,0x3fffffffffffffff
    1cfa:	ff ff 3f 
    1cfd:	48 3b 45 f8          	cmp    rax,QWORD PTR [rbp-0x8]
    1d01:	73 07                	jae    1d0a <calculate_element_count+0x77>
    1d03:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1d08:	eb 10                	jmp    1d1a <calculate_element_count+0x87>
    1d0a:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    1d0e:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    1d12:	48 89 10             	mov    QWORD PTR [rax],rdx
    1d15:	b8 00 00 00 00       	mov    eax,0x0
    1d1a:	5d                   	pop    rbp
    1d1b:	c3                   	ret

0000000000001d1c <parse_uint64>:
    1d1c:	f3 0f 1e fa          	endbr64
    1d20:	55                   	push   rbp
    1d21:	48 89 e5             	mov    rbp,rsp
    1d24:	48 83 ec 40          	sub    rsp,0x40
    1d28:	48 89 7d d8          	mov    QWORD PTR [rbp-0x28],rdi
    1d2c:	48 89 75 d0          	mov    QWORD PTR [rbp-0x30],rsi
    1d30:	48 89 55 c8          	mov    QWORD PTR [rbp-0x38],rdx
    1d34:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    1d3b:	00 00 
    1d3d:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    1d41:	31 c0                	xor    eax,eax
    1d43:	48 83 7d d8 00       	cmp    QWORD PTR [rbp-0x28],0x0
    1d48:	74 07                	je     1d51 <parse_uint64+0x35>
    1d4a:	48 83 7d d0 00       	cmp    QWORD PTR [rbp-0x30],0x0
    1d4f:	75 07                	jne    1d58 <parse_uint64+0x3c>
    1d51:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1d56:	eb 78                	jmp    1dd0 <parse_uint64+0xb4>
    1d58:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    1d5c:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    1d5f:	3c 2d                	cmp    al,0x2d
    1d61:	75 07                	jne    1d6a <parse_uint64+0x4e>
    1d63:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1d68:	eb 66                	jmp    1dd0 <parse_uint64+0xb4>
    1d6a:	e8 f1 f3 ff ff       	call   1160 <__errno_location@plt>
    1d6f:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
    1d75:	48 8d 4d e8          	lea    rcx,[rbp-0x18]
    1d79:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    1d7d:	ba 0a 00 00 00       	mov    edx,0xa
    1d82:	48 89 ce             	mov    rsi,rcx
    1d85:	48 89 c7             	mov    rdi,rax
    1d88:	e8 83 f4 ff ff       	call   1210 <strtoull@plt>
    1d8d:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
    1d91:	e8 ca f3 ff ff       	call   1160 <__errno_location@plt>
    1d96:	8b 00                	mov    eax,DWORD PTR [rax]
    1d98:	83 f8 22             	cmp    eax,0x22
    1d9b:	74 0a                	je     1da7 <parse_uint64+0x8b>
    1d9d:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
    1da1:	48 39 45 d8          	cmp    QWORD PTR [rbp-0x28],rax
    1da5:	75 07                	jne    1dae <parse_uint64+0x92>
    1da7:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1dac:	eb 22                	jmp    1dd0 <parse_uint64+0xb4>
    1dae:	48 8b 45 d0          	mov    rax,QWORD PTR [rbp-0x30]
    1db2:	48 8b 55 f0          	mov    rdx,QWORD PTR [rbp-0x10]
    1db6:	48 89 10             	mov    QWORD PTR [rax],rdx
    1db9:	48 83 7d c8 00       	cmp    QWORD PTR [rbp-0x38],0x0
    1dbe:	74 0b                	je     1dcb <parse_uint64+0xaf>
    1dc0:	48 8b 55 e8          	mov    rdx,QWORD PTR [rbp-0x18]
    1dc4:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
    1dc8:	48 89 10             	mov    QWORD PTR [rax],rdx
    1dcb:	b8 00 00 00 00       	mov    eax,0x0
    1dd0:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    1dd4:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    1ddb:	00 00 
    1ddd:	74 05                	je     1de4 <parse_uint64+0xc8>
    1ddf:	e8 bc f3 ff ff       	call   11a0 <__stack_chk_fail@plt>
    1de4:	c9                   	leave
    1de5:	c3                   	ret

0000000000001de6 <parse_dimensions>:
    1de6:	f3 0f 1e fa          	endbr64
    1dea:	55                   	push   rbp
    1deb:	48 89 e5             	mov    rbp,rsp
    1dee:	48 83 ec 30          	sub    rsp,0x30
    1df2:	48 89 7d e8          	mov    QWORD PTR [rbp-0x18],rdi
    1df6:	48 89 75 e0          	mov    QWORD PTR [rbp-0x20],rsi
    1dfa:	48 89 55 d8          	mov    QWORD PTR [rbp-0x28],rdx
    1dfe:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    1e05:	00 00 
    1e07:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    1e0b:	31 c0                	xor    eax,eax
    1e0d:	48 83 7d e8 00       	cmp    QWORD PTR [rbp-0x18],0x0
    1e12:	74 0e                	je     1e22 <parse_dimensions+0x3c>
    1e14:	48 83 7d e0 00       	cmp    QWORD PTR [rbp-0x20],0x0
    1e19:	74 07                	je     1e22 <parse_dimensions+0x3c>
    1e1b:	48 83 7d d8 00       	cmp    QWORD PTR [rbp-0x28],0x0
    1e20:	75 0a                	jne    1e2c <parse_dimensions+0x46>
    1e22:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1e27:	e9 d6 00 00 00       	jmp    1f02 <parse_dimensions+0x11c>
    1e2c:	48 8d 55 f0          	lea    rdx,[rbp-0x10]
    1e30:	48 8b 4d e0          	mov    rcx,QWORD PTR [rbp-0x20]
    1e34:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
    1e38:	48 89 ce             	mov    rsi,rcx
    1e3b:	48 89 c7             	mov    rdi,rax
    1e3e:	e8 d9 fe ff ff       	call   1d1c <parse_uint64>
    1e43:	85 c0                	test   eax,eax
    1e45:	74 0a                	je     1e51 <parse_dimensions+0x6b>
    1e47:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1e4c:	e9 b1 00 00 00       	jmp    1f02 <parse_dimensions+0x11c>
    1e51:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1e55:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    1e58:	3c 2c                	cmp    al,0x2c
    1e5a:	74 0a                	je     1e66 <parse_dimensions+0x80>
    1e5c:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1e61:	e9 9c 00 00 00       	jmp    1f02 <parse_dimensions+0x11c>
    1e66:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1e6a:	48 83 c0 01          	add    rax,0x1
    1e6e:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
    1e72:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1e76:	48 8d 55 f0          	lea    rdx,[rbp-0x10]
    1e7a:	48 8b 4d d8          	mov    rcx,QWORD PTR [rbp-0x28]
    1e7e:	48 89 ce             	mov    rsi,rcx
    1e81:	48 89 c7             	mov    rdi,rax
    1e84:	e8 93 fe ff ff       	call   1d1c <parse_uint64>
    1e89:	85 c0                	test   eax,eax
    1e8b:	74 46                	je     1ed3 <parse_dimensions+0xed>
    1e8d:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1e92:	eb 6e                	jmp    1f02 <parse_dimensions+0x11c>
    1e94:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1e98:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    1e9b:	3c 0a                	cmp    al,0xa
    1e9d:	74 28                	je     1ec7 <parse_dimensions+0xe1>
    1e9f:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1ea3:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    1ea6:	3c 0d                	cmp    al,0xd
    1ea8:	74 1d                	je     1ec7 <parse_dimensions+0xe1>
    1eaa:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1eae:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    1eb1:	3c 20                	cmp    al,0x20
    1eb3:	74 12                	je     1ec7 <parse_dimensions+0xe1>
    1eb5:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1eb9:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    1ebc:	3c 09                	cmp    al,0x9
    1ebe:	74 07                	je     1ec7 <parse_dimensions+0xe1>
    1ec0:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1ec5:	eb 3b                	jmp    1f02 <parse_dimensions+0x11c>
    1ec7:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1ecb:	48 83 c0 01          	add    rax,0x1
    1ecf:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
    1ed3:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1ed7:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    1eda:	84 c0                	test   al,al
    1edc:	75 b6                	jne    1e94 <parse_dimensions+0xae>
    1ede:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
    1ee2:	48 8b 00             	mov    rax,QWORD PTR [rax]
    1ee5:	48 85 c0             	test   rax,rax
    1ee8:	74 0c                	je     1ef6 <parse_dimensions+0x110>
    1eea:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    1eee:	48 8b 00             	mov    rax,QWORD PTR [rax]
    1ef1:	48 85 c0             	test   rax,rax
    1ef4:	75 07                	jne    1efd <parse_dimensions+0x117>
    1ef6:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1efb:	eb 05                	jmp    1f02 <parse_dimensions+0x11c>
    1efd:	b8 00 00 00 00       	mov    eax,0x0
    1f02:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    1f06:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    1f0d:	00 00 
    1f0f:	74 05                	je     1f16 <parse_dimensions+0x130>
    1f11:	e8 8a f2 ff ff       	call   11a0 <__stack_chk_fail@plt>
    1f16:	c9                   	leave
    1f17:	c3                   	ret

0000000000001f18 <parse_float>:
    1f18:	f3 0f 1e fa          	endbr64
    1f1c:	55                   	push   rbp
    1f1d:	48 89 e5             	mov    rbp,rsp
    1f20:	48 83 ec 40          	sub    rsp,0x40
    1f24:	48 89 7d d8          	mov    QWORD PTR [rbp-0x28],rdi
    1f28:	48 89 75 d0          	mov    QWORD PTR [rbp-0x30],rsi
    1f2c:	48 89 55 c8          	mov    QWORD PTR [rbp-0x38],rdx
    1f30:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    1f37:	00 00 
    1f39:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    1f3d:	31 c0                	xor    eax,eax
    1f3f:	48 83 7d d8 00       	cmp    QWORD PTR [rbp-0x28],0x0
    1f44:	74 07                	je     1f4d <parse_float+0x35>
    1f46:	48 83 7d d0 00       	cmp    QWORD PTR [rbp-0x30],0x0
    1f4b:	75 0a                	jne    1f57 <parse_float+0x3f>
    1f4d:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1f52:	e9 8a 00 00 00       	jmp    1fe1 <parse_float+0xc9>
    1f57:	e8 04 f2 ff ff       	call   1160 <__errno_location@plt>
    1f5c:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
    1f62:	48 8d 55 f0          	lea    rdx,[rbp-0x10]
    1f66:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    1f6a:	48 89 d6             	mov    rsi,rdx
    1f6d:	48 89 c7             	mov    rdi,rax
    1f70:	e8 5b f2 ff ff       	call   11d0 <strtof@plt>
    1f75:	66 0f 7e c0          	movd   eax,xmm0
    1f79:	89 45 ec             	mov    DWORD PTR [rbp-0x14],eax
    1f7c:	e8 df f1 ff ff       	call   1160 <__errno_location@plt>
    1f81:	8b 00                	mov    eax,DWORD PTR [rax]
    1f83:	83 f8 22             	cmp    eax,0x22
    1f86:	74 0a                	je     1f92 <parse_float+0x7a>
    1f88:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1f8c:	48 39 45 d8          	cmp    QWORD PTR [rbp-0x28],rax
    1f90:	75 07                	jne    1f99 <parse_float+0x81>
    1f92:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1f97:	eb 48                	jmp    1fe1 <parse_float+0xc9>
    1f99:	f3 0f 10 45 ec       	movss  xmm0,DWORD PTR [rbp-0x14]
    1f9e:	f3 0f 10 0d 2a 12 00 	movss  xmm1,DWORD PTR [rip+0x122a]        # 31d0 <_IO_stdin_used+0x1d0>
    1fa5:	00 
    1fa6:	0f 54 c8             	andps  xmm1,xmm0
    1fa9:	f3 0f 10 05 2f 12 00 	movss  xmm0,DWORD PTR [rip+0x122f]        # 31e0 <_IO_stdin_used+0x1e0>
    1fb0:	00 
    1fb1:	0f 2e c1             	ucomiss xmm0,xmm1
    1fb4:	73 07                	jae    1fbd <parse_float+0xa5>
    1fb6:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1fbb:	eb 24                	jmp    1fe1 <parse_float+0xc9>
    1fbd:	48 8b 45 d0          	mov    rax,QWORD PTR [rbp-0x30]
    1fc1:	f3 0f 10 45 ec       	movss  xmm0,DWORD PTR [rbp-0x14]
    1fc6:	f3 0f 11 00          	movss  DWORD PTR [rax],xmm0
    1fca:	48 83 7d c8 00       	cmp    QWORD PTR [rbp-0x38],0x0
    1fcf:	74 0b                	je     1fdc <parse_float+0xc4>
    1fd1:	48 8b 55 f0          	mov    rdx,QWORD PTR [rbp-0x10]
    1fd5:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
    1fd9:	48 89 10             	mov    QWORD PTR [rax],rdx
    1fdc:	b8 00 00 00 00       	mov    eax,0x0
    1fe1:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    1fe5:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    1fec:	00 00 
    1fee:	74 05                	je     1ff5 <parse_float+0xdd>
    1ff0:	e8 ab f1 ff ff       	call   11a0 <__stack_chk_fail@plt>
    1ff5:	c9                   	leave
    1ff6:	c3                   	ret

0000000000001ff7 <matrix_read_csv>:
    1ff7:	f3 0f 1e fa          	endbr64
    1ffb:	55                   	push   rbp
    1ffc:	48 89 e5             	mov    rbp,rsp
    1fff:	48 81 ec 00 10 00 00 	sub    rsp,0x1000
    2006:	48 83 0c 24 00       	or     QWORD PTR [rsp],0x0
    200b:	48 83 c4 80          	add    rsp,0xffffffffffffff80
    200f:	48 89 bd 88 ef ff ff 	mov    QWORD PTR [rbp-0x1078],rdi
    2016:	48 89 b5 80 ef ff ff 	mov    QWORD PTR [rbp-0x1080],rsi
    201d:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    2024:	00 00 
    2026:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    202a:	31 c0                	xor    eax,eax
    202c:	48 83 bd 88 ef ff ff 	cmp    QWORD PTR [rbp-0x1078],0x0
    2033:	00 
    2034:	74 0a                	je     2040 <matrix_read_csv+0x49>
    2036:	48 83 bd 80 ef ff ff 	cmp    QWORD PTR [rbp-0x1080],0x0
    203d:	00 
    203e:	75 0a                	jne    204a <matrix_read_csv+0x53>
    2040:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2045:	e9 50 04 00 00       	jmp    249a <matrix_read_csv+0x4a3>
    204a:	48 8b 85 88 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1078]
    2051:	48 8d 15 58 11 00 00 	lea    rdx,[rip+0x1158]        # 31b0 <_IO_stdin_used+0x1b0>
    2058:	48 89 d6             	mov    rsi,rdx
    205b:	48 89 c7             	mov    rdi,rax
    205e:	e8 dd f1 ff ff       	call   1240 <fopen@plt>
    2063:	48 89 85 e8 ef ff ff 	mov    QWORD PTR [rbp-0x1018],rax
    206a:	48 83 bd e8 ef ff ff 	cmp    QWORD PTR [rbp-0x1018],0x0
    2071:	00 
    2072:	75 0a                	jne    207e <matrix_read_csv+0x87>
    2074:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2079:	e9 1c 04 00 00       	jmp    249a <matrix_read_csv+0x4a3>
    207e:	48 8b 95 e8 ef ff ff 	mov    rdx,QWORD PTR [rbp-0x1018]
    2085:	48 8d 85 f0 ef ff ff 	lea    rax,[rbp-0x1010]
    208c:	be 00 10 00 00       	mov    esi,0x1000
    2091:	48 89 c7             	mov    rdi,rax
    2094:	e8 67 f1 ff ff       	call   1200 <fgets@plt>
    2099:	48 85 c0             	test   rax,rax
    209c:	75 19                	jne    20b7 <matrix_read_csv+0xc0>
    209e:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    20a5:	48 89 c7             	mov    rdi,rax
    20a8:	e8 e3 f0 ff ff       	call   1190 <fclose@plt>
    20ad:	b8 ff ff ff ff       	mov    eax,0xffffffff
    20b2:	e9 e3 03 00 00       	jmp    249a <matrix_read_csv+0x4a3>
    20b7:	48 8d 95 a8 ef ff ff 	lea    rdx,[rbp-0x1058]
    20be:	48 8d 8d a0 ef ff ff 	lea    rcx,[rbp-0x1060]
    20c5:	48 8d 85 f0 ef ff ff 	lea    rax,[rbp-0x1010]
    20cc:	48 89 ce             	mov    rsi,rcx
    20cf:	48 89 c7             	mov    rdi,rax
    20d2:	e8 0f fd ff ff       	call   1de6 <parse_dimensions>
    20d7:	85 c0                	test   eax,eax
    20d9:	74 19                	je     20f4 <matrix_read_csv+0xfd>
    20db:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    20e2:	48 89 c7             	mov    rdi,rax
    20e5:	e8 a6 f0 ff ff       	call   1190 <fclose@plt>
    20ea:	b8 ff ff ff ff       	mov    eax,0xffffffff
    20ef:	e9 a6 03 00 00       	jmp    249a <matrix_read_csv+0x4a3>
    20f4:	48 8b 8d a8 ef ff ff 	mov    rcx,QWORD PTR [rbp-0x1058]
    20fb:	48 8b 85 a0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1060]
    2102:	48 8d 95 b0 ef ff ff 	lea    rdx,[rbp-0x1050]
    2109:	48 89 ce             	mov    rsi,rcx
    210c:	48 89 c7             	mov    rdi,rax
    210f:	e8 7f fb ff ff       	call   1c93 <calculate_element_count>
    2114:	85 c0                	test   eax,eax
    2116:	74 19                	je     2131 <matrix_read_csv+0x13a>
    2118:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    211f:	48 89 c7             	mov    rdi,rax
    2122:	e8 69 f0 ff ff       	call   1190 <fclose@plt>
    2127:	b8 ff ff ff ff       	mov    eax,0xffffffff
    212c:	e9 69 03 00 00       	jmp    249a <matrix_read_csv+0x4a3>
    2131:	48 8b 85 80 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1080]
    2138:	48 8b 10             	mov    rdx,QWORD PTR [rax]
    213b:	48 8b 85 a0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1060]
    2142:	48 39 c2             	cmp    rdx,rax
    2145:	75 27                	jne    216e <matrix_read_csv+0x177>
    2147:	48 8b 85 80 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1080]
    214e:	48 8b 50 08          	mov    rdx,QWORD PTR [rax+0x8]
    2152:	48 8b 85 a8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1058]
    2159:	48 39 c2             	cmp    rdx,rax
    215c:	75 10                	jne    216e <matrix_read_csv+0x177>
    215e:	48 8b 85 80 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1080]
    2165:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    2169:	48 85 c0             	test   rax,rax
    216c:	75 19                	jne    2187 <matrix_read_csv+0x190>
    216e:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    2175:	48 89 c7             	mov    rdi,rax
    2178:	e8 13 f0 ff ff       	call   1190 <fclose@plt>
    217d:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2182:	e9 13 03 00 00       	jmp    249a <matrix_read_csv+0x4a3>
    2187:	48 c7 85 c0 ef ff ff 	mov    QWORD PTR [rbp-0x1040],0x0
    218e:	00 00 00 00 
    2192:	e9 41 02 00 00       	jmp    23d8 <matrix_read_csv+0x3e1>
    2197:	48 8b 95 e8 ef ff ff 	mov    rdx,QWORD PTR [rbp-0x1018]
    219e:	48 8d 85 f0 ef ff ff 	lea    rax,[rbp-0x1010]
    21a5:	be 00 10 00 00       	mov    esi,0x1000
    21aa:	48 89 c7             	mov    rdi,rax
    21ad:	e8 4e f0 ff ff       	call   1200 <fgets@plt>
    21b2:	48 85 c0             	test   rax,rax
    21b5:	75 19                	jne    21d0 <matrix_read_csv+0x1d9>
    21b7:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    21be:	48 89 c7             	mov    rdi,rax
    21c1:	e8 ca ef ff ff       	call   1190 <fclose@plt>
    21c6:	b8 ff ff ff ff       	mov    eax,0xffffffff
    21cb:	e9 ca 02 00 00       	jmp    249a <matrix_read_csv+0x4a3>
    21d0:	48 c7 85 c8 ef ff ff 	mov    QWORD PTR [rbp-0x1038],0x0
    21d7:	00 00 00 00 
    21db:	eb 08                	jmp    21e5 <matrix_read_csv+0x1ee>
    21dd:	48 83 85 c8 ef ff ff 	add    QWORD PTR [rbp-0x1038],0x1
    21e4:	01 
    21e5:	48 8d 95 f0 ef ff ff 	lea    rdx,[rbp-0x1010]
    21ec:	48 8b 85 c8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1038]
    21f3:	48 01 d0             	add    rax,rdx
    21f6:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    21f9:	84 c0                	test   al,al
    21fb:	75 e0                	jne    21dd <matrix_read_csv+0x1e6>
    21fd:	48 81 bd c8 ef ff ff 	cmp    QWORD PTR [rbp-0x1038],0xfff
    2204:	ff 0f 00 00 
    2208:	75 58                	jne    2262 <matrix_read_csv+0x26b>
    220a:	48 8b 85 c8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1038]
    2211:	48 83 e8 01          	sub    rax,0x1
    2215:	0f b6 84 05 f0 ef ff 	movzx  eax,BYTE PTR [rbp+rax*1-0x1010]
    221c:	ff 
    221d:	3c 0a                	cmp    al,0xa
    221f:	74 41                	je     2262 <matrix_read_csv+0x26b>
    2221:	90                   	nop
    2222:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    2229:	48 89 c7             	mov    rdi,rax
    222c:	e8 bf ef ff ff       	call   11f0 <fgetc@plt>
    2231:	89 85 9c ef ff ff    	mov    DWORD PTR [rbp-0x1064],eax
    2237:	83 bd 9c ef ff ff 0a 	cmp    DWORD PTR [rbp-0x1064],0xa
    223e:	74 09                	je     2249 <matrix_read_csv+0x252>
    2240:	83 bd 9c ef ff ff ff 	cmp    DWORD PTR [rbp-0x1064],0xffffffff
    2247:	75 d9                	jne    2222 <matrix_read_csv+0x22b>
    2249:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    2250:	48 89 c7             	mov    rdi,rax
    2253:	e8 38 ef ff ff       	call   1190 <fclose@plt>
    2258:	b8 ff ff ff ff       	mov    eax,0xffffffff
    225d:	e9 38 02 00 00       	jmp    249a <matrix_read_csv+0x4a3>
    2262:	48 8d 85 f0 ef ff ff 	lea    rax,[rbp-0x1010]
    2269:	48 89 85 d0 ef ff ff 	mov    QWORD PTR [rbp-0x1030],rax
    2270:	48 c7 85 d8 ef ff ff 	mov    QWORD PTR [rbp-0x1028],0x0
    2277:	00 00 00 00 
    227b:	e9 d3 00 00 00       	jmp    2353 <matrix_read_csv+0x35c>
    2280:	48 8d 95 b8 ef ff ff 	lea    rdx,[rbp-0x1048]
    2287:	48 8d 8d 98 ef ff ff 	lea    rcx,[rbp-0x1068]
    228e:	48 8b 85 d0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1030]
    2295:	48 89 ce             	mov    rsi,rcx
    2298:	48 89 c7             	mov    rdi,rax
    229b:	e8 78 fc ff ff       	call   1f18 <parse_float>
    22a0:	85 c0                	test   eax,eax
    22a2:	74 19                	je     22bd <matrix_read_csv+0x2c6>
    22a4:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    22ab:	48 89 c7             	mov    rdi,rax
    22ae:	e8 dd ee ff ff       	call   1190 <fclose@plt>
    22b3:	b8 ff ff ff ff       	mov    eax,0xffffffff
    22b8:	e9 dd 01 00 00       	jmp    249a <matrix_read_csv+0x4a3>
    22bd:	48 8b 85 80 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1080]
    22c4:	48 8b 50 10          	mov    rdx,QWORD PTR [rax+0x10]
    22c8:	48 8b 85 a8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1058]
    22cf:	48 0f af 85 c0 ef ff 	imul   rax,QWORD PTR [rbp-0x1040]
    22d6:	ff 
    22d7:	48 89 c1             	mov    rcx,rax
    22da:	48 8b 85 d8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1028]
    22e1:	48 01 c8             	add    rax,rcx
    22e4:	48 c1 e0 02          	shl    rax,0x2
    22e8:	48 01 d0             	add    rax,rdx
    22eb:	f3 0f 10 85 98 ef ff 	movss  xmm0,DWORD PTR [rbp-0x1068]
    22f2:	ff 
    22f3:	f3 0f 11 00          	movss  DWORD PTR [rax],xmm0
    22f7:	48 8b 85 b8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1048]
    22fe:	48 89 85 d0 ef ff ff 	mov    QWORD PTR [rbp-0x1030],rax
    2305:	48 8b 85 d8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1028]
    230c:	48 8d 50 01          	lea    rdx,[rax+0x1]
    2310:	48 8b 85 a8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1058]
    2317:	48 39 c2             	cmp    rdx,rax
    231a:	73 2f                	jae    234b <matrix_read_csv+0x354>
    231c:	48 8b 85 d0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1030]
    2323:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    2326:	3c 2c                	cmp    al,0x2c
    2328:	74 19                	je     2343 <matrix_read_csv+0x34c>
    232a:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    2331:	48 89 c7             	mov    rdi,rax
    2334:	e8 57 ee ff ff       	call   1190 <fclose@plt>
    2339:	b8 ff ff ff ff       	mov    eax,0xffffffff
    233e:	e9 57 01 00 00       	jmp    249a <matrix_read_csv+0x4a3>
    2343:	48 83 85 d0 ef ff ff 	add    QWORD PTR [rbp-0x1030],0x1
    234a:	01 
    234b:	48 83 85 d8 ef ff ff 	add    QWORD PTR [rbp-0x1028],0x1
    2352:	01 
    2353:	48 8b 85 a8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1058]
    235a:	48 39 85 d8 ef ff ff 	cmp    QWORD PTR [rbp-0x1028],rax
    2361:	0f 82 19 ff ff ff    	jb     2280 <matrix_read_csv+0x289>
    2367:	eb 59                	jmp    23c2 <matrix_read_csv+0x3cb>
    2369:	48 8b 85 d0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1030]
    2370:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    2373:	3c 20                	cmp    al,0x20
    2375:	74 43                	je     23ba <matrix_read_csv+0x3c3>
    2377:	48 8b 85 d0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1030]
    237e:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    2381:	3c 09                	cmp    al,0x9
    2383:	74 35                	je     23ba <matrix_read_csv+0x3c3>
    2385:	48 8b 85 d0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1030]
    238c:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    238f:	3c 0d                	cmp    al,0xd
    2391:	74 27                	je     23ba <matrix_read_csv+0x3c3>
    2393:	48 8b 85 d0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1030]
    239a:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    239d:	3c 0a                	cmp    al,0xa
    239f:	74 19                	je     23ba <matrix_read_csv+0x3c3>
    23a1:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    23a8:	48 89 c7             	mov    rdi,rax
    23ab:	e8 e0 ed ff ff       	call   1190 <fclose@plt>
    23b0:	b8 ff ff ff ff       	mov    eax,0xffffffff
    23b5:	e9 e0 00 00 00       	jmp    249a <matrix_read_csv+0x4a3>
    23ba:	48 83 85 d0 ef ff ff 	add    QWORD PTR [rbp-0x1030],0x1
    23c1:	01 
    23c2:	48 8b 85 d0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1030]
    23c9:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    23cc:	84 c0                	test   al,al
    23ce:	75 99                	jne    2369 <matrix_read_csv+0x372>
    23d0:	48 83 85 c0 ef ff ff 	add    QWORD PTR [rbp-0x1040],0x1
    23d7:	01 
    23d8:	48 8b 85 a0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1060]
    23df:	48 39 85 c0 ef ff ff 	cmp    QWORD PTR [rbp-0x1040],rax
    23e6:	0f 82 ab fd ff ff    	jb     2197 <matrix_read_csv+0x1a0>
    23ec:	eb 74                	jmp    2462 <matrix_read_csv+0x46b>
    23ee:	48 8d 85 f0 ef ff ff 	lea    rax,[rbp-0x1010]
    23f5:	48 89 85 e0 ef ff ff 	mov    QWORD PTR [rbp-0x1020],rax
    23fc:	eb 56                	jmp    2454 <matrix_read_csv+0x45d>
    23fe:	48 8b 85 e0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1020]
    2405:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    2408:	3c 20                	cmp    al,0x20
    240a:	74 40                	je     244c <matrix_read_csv+0x455>
    240c:	48 8b 85 e0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1020]
    2413:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    2416:	3c 09                	cmp    al,0x9
    2418:	74 32                	je     244c <matrix_read_csv+0x455>
    241a:	48 8b 85 e0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1020]
    2421:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    2424:	3c 0d                	cmp    al,0xd
    2426:	74 24                	je     244c <matrix_read_csv+0x455>
    2428:	48 8b 85 e0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1020]
    242f:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    2432:	3c 0a                	cmp    al,0xa
    2434:	74 16                	je     244c <matrix_read_csv+0x455>
    2436:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    243d:	48 89 c7             	mov    rdi,rax
    2440:	e8 4b ed ff ff       	call   1190 <fclose@plt>
    2445:	b8 ff ff ff ff       	mov    eax,0xffffffff
    244a:	eb 4e                	jmp    249a <matrix_read_csv+0x4a3>
    244c:	48 83 85 e0 ef ff ff 	add    QWORD PTR [rbp-0x1020],0x1
    2453:	01 
    2454:	48 8b 85 e0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1020]
    245b:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    245e:	84 c0                	test   al,al
    2460:	75 9c                	jne    23fe <matrix_read_csv+0x407>
    2462:	48 8b 95 e8 ef ff ff 	mov    rdx,QWORD PTR [rbp-0x1018]
    2469:	48 8d 85 f0 ef ff ff 	lea    rax,[rbp-0x1010]
    2470:	be 00 10 00 00       	mov    esi,0x1000
    2475:	48 89 c7             	mov    rdi,rax
    2478:	e8 83 ed ff ff       	call   1200 <fgets@plt>
    247d:	48 85 c0             	test   rax,rax
    2480:	0f 85 68 ff ff ff    	jne    23ee <matrix_read_csv+0x3f7>
    2486:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    248d:	48 89 c7             	mov    rdi,rax
    2490:	e8 fb ec ff ff       	call   1190 <fclose@plt>
    2495:	b8 00 00 00 00       	mov    eax,0x0
    249a:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    249e:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    24a5:	00 00 
    24a7:	74 05                	je     24ae <matrix_read_csv+0x4b7>
    24a9:	e8 f2 ec ff ff       	call   11a0 <__stack_chk_fail@plt>
    24ae:	c9                   	leave
    24af:	c3                   	ret

00000000000024b0 <matrix_write_csv>:
    24b0:	f3 0f 1e fa          	endbr64
    24b4:	55                   	push   rbp
    24b5:	48 89 e5             	mov    rbp,rsp
    24b8:	4c 8d 9c 24 00 00 ff 	lea    r11,[rsp-0x10000]
    24bf:	ff 
    24c0:	48 81 ec 00 10 00 00 	sub    rsp,0x1000
    24c7:	48 83 0c 24 00       	or     QWORD PTR [rsp],0x0
    24cc:	4c 39 dc             	cmp    rsp,r11
    24cf:	75 ef                	jne    24c0 <matrix_write_csv+0x10>
    24d1:	48 83 ec 50          	sub    rsp,0x50
    24d5:	48 89 bd b8 ff fe ff 	mov    QWORD PTR [rbp-0x10048],rdi
    24dc:	48 89 b5 b0 ff fe ff 	mov    QWORD PTR [rbp-0x10050],rsi
    24e3:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    24ea:	00 00 
    24ec:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    24f0:	31 c0                	xor    eax,eax
    24f2:	48 83 bd b8 ff fe ff 	cmp    QWORD PTR [rbp-0x10048],0x0
    24f9:	00 
    24fa:	74 1a                	je     2516 <matrix_write_csv+0x66>
    24fc:	48 83 bd b0 ff fe ff 	cmp    QWORD PTR [rbp-0x10050],0x0
    2503:	00 
    2504:	74 10                	je     2516 <matrix_write_csv+0x66>
    2506:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    250d:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    2511:	48 85 c0             	test   rax,rax
    2514:	75 0a                	jne    2520 <matrix_write_csv+0x70>
    2516:	b8 ff ff ff ff       	mov    eax,0xffffffff
    251b:	e9 0e 04 00 00       	jmp    292e <matrix_write_csv+0x47e>
    2520:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    2527:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
    252b:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    2532:	48 8b 00             	mov    rax,QWORD PTR [rax]
    2535:	48 8d 95 c8 ff fe ff 	lea    rdx,[rbp-0x10038]
    253c:	48 89 ce             	mov    rsi,rcx
    253f:	48 89 c7             	mov    rdi,rax
    2542:	e8 4c f7 ff ff       	call   1c93 <calculate_element_count>
    2547:	85 c0                	test   eax,eax
    2549:	74 0a                	je     2555 <matrix_write_csv+0xa5>
    254b:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2550:	e9 d9 03 00 00       	jmp    292e <matrix_write_csv+0x47e>
    2555:	48 8b 85 b8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10048]
    255c:	48 8d 15 50 0c 00 00 	lea    rdx,[rip+0xc50]        # 31b3 <_IO_stdin_used+0x1b3>
    2563:	48 89 d6             	mov    rsi,rdx
    2566:	48 89 c7             	mov    rdi,rax
    2569:	e8 d2 ec ff ff       	call   1240 <fopen@plt>
    256e:	48 89 85 e8 ff fe ff 	mov    QWORD PTR [rbp-0x10018],rax
    2575:	48 83 bd e8 ff fe ff 	cmp    QWORD PTR [rbp-0x10018],0x0
    257c:	00 
    257d:	75 0a                	jne    2589 <matrix_write_csv+0xd9>
    257f:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2584:	e9 a5 03 00 00       	jmp    292e <matrix_write_csv+0x47e>
    2589:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    2590:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
    2594:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    259b:	48 8b 10             	mov    rdx,QWORD PTR [rax]
    259e:	48 8d 85 f0 ff fe ff 	lea    rax,[rbp-0x10010]
    25a5:	49 89 c8             	mov    r8,rcx
    25a8:	48 89 d1             	mov    rcx,rdx
    25ab:	48 8d 15 04 0c 00 00 	lea    rdx,[rip+0xc04]        # 31b6 <_IO_stdin_used+0x1b6>
    25b2:	be 00 00 01 00       	mov    esi,0x10000
    25b7:	48 89 c7             	mov    rdi,rax
    25ba:	b8 00 00 00 00       	mov    eax,0x0
    25bf:	e8 fc eb ff ff       	call   11c0 <snprintf@plt>
    25c4:	89 85 c4 ff fe ff    	mov    DWORD PTR [rbp-0x1003c],eax
    25ca:	83 bd c4 ff fe ff 00 	cmp    DWORD PTR [rbp-0x1003c],0x0
    25d1:	78 0d                	js     25e0 <matrix_write_csv+0x130>
    25d3:	8b 85 c4 ff fe ff    	mov    eax,DWORD PTR [rbp-0x1003c]
    25d9:	3d ff ff 00 00       	cmp    eax,0xffff
    25de:	76 19                	jbe    25f9 <matrix_write_csv+0x149>
    25e0:	48 8b 85 e8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10018]
    25e7:	48 89 c7             	mov    rdi,rax
    25ea:	e8 a1 eb ff ff       	call   1190 <fclose@plt>
    25ef:	b8 ff ff ff ff       	mov    eax,0xffffffff
    25f4:	e9 35 03 00 00       	jmp    292e <matrix_write_csv+0x47e>
    25f9:	8b 85 c4 ff fe ff    	mov    eax,DWORD PTR [rbp-0x1003c]
    25ff:	48 63 d0             	movsxd rdx,eax
    2602:	48 8b 8d e8 ff fe ff 	mov    rcx,QWORD PTR [rbp-0x10018]
    2609:	48 8d 85 f0 ff fe ff 	lea    rax,[rbp-0x10010]
    2610:	be 01 00 00 00       	mov    esi,0x1
    2615:	48 89 c7             	mov    rdi,rax
    2618:	e8 33 ec ff ff       	call   1250 <fwrite@plt>
    261d:	48 89 c2             	mov    rdx,rax
    2620:	8b 85 c4 ff fe ff    	mov    eax,DWORD PTR [rbp-0x1003c]
    2626:	48 98                	cdqe
    2628:	48 39 c2             	cmp    rdx,rax
    262b:	74 19                	je     2646 <matrix_write_csv+0x196>
    262d:	48 8b 85 e8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10018]
    2634:	48 89 c7             	mov    rdi,rax
    2637:	e8 54 eb ff ff       	call   1190 <fclose@plt>
    263c:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2641:	e9 e8 02 00 00       	jmp    292e <matrix_write_csv+0x47e>
    2646:	48 c7 85 d0 ff fe ff 	mov    QWORD PTR [rbp-0x10030],0x0
    264d:	00 00 00 00 
    2651:	48 c7 85 d8 ff fe ff 	mov    QWORD PTR [rbp-0x10028],0x0
    2658:	00 00 00 00 
    265c:	e9 4f 02 00 00       	jmp    28b0 <matrix_write_csv+0x400>
    2661:	48 8b 85 d8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10028]
    2668:	48 8d 48 01          	lea    rcx,[rax+0x1]
    266c:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    2673:	48 8b 70 08          	mov    rsi,QWORD PTR [rax+0x8]
    2677:	48 89 c8             	mov    rax,rcx
    267a:	ba 00 00 00 00       	mov    edx,0x0
    267f:	48 f7 f6             	div    rsi
    2682:	48 89 d1             	mov    rcx,rdx
    2685:	48 89 c8             	mov    rax,rcx
    2688:	48 85 c0             	test   rax,rax
    268b:	75 10                	jne    269d <matrix_write_csv+0x1ed>
    268d:	48 8d 05 2d 0b 00 00 	lea    rax,[rip+0xb2d]        # 31c1 <_IO_stdin_used+0x1c1>
    2694:	48 89 85 e0 ff fe ff 	mov    QWORD PTR [rbp-0x10020],rax
    269b:	eb 0e                	jmp    26ab <matrix_write_csv+0x1fb>
    269d:	48 8d 05 1f 0b 00 00 	lea    rax,[rip+0xb1f]        # 31c3 <_IO_stdin_used+0x1c3>
    26a4:	48 89 85 e0 ff fe ff 	mov    QWORD PTR [rbp-0x10020],rax
    26ab:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    26b2:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    26b6:	48 8b 95 d8 ff fe ff 	mov    rdx,QWORD PTR [rbp-0x10028]
    26bd:	48 c1 e2 02          	shl    rdx,0x2
    26c1:	48 01 d0             	add    rax,rdx
    26c4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [rax]
    26c8:	66 0f ef c9          	pxor   xmm1,xmm1
    26cc:	f3 0f 5a c8          	cvtss2sd xmm1,xmm0
    26d0:	66 48 0f 7e ca       	movq   rdx,xmm1
    26d5:	b8 00 00 01 00       	mov    eax,0x10000
    26da:	48 2b 85 d0 ff fe ff 	sub    rax,QWORD PTR [rbp-0x10030]
    26e1:	48 8d b5 f0 ff fe ff 	lea    rsi,[rbp-0x10010]
    26e8:	48 8b 8d d0 ff fe ff 	mov    rcx,QWORD PTR [rbp-0x10030]
    26ef:	48 8d 3c 0e          	lea    rdi,[rsi+rcx*1]
    26f3:	48 8b 8d e0 ff fe ff 	mov    rcx,QWORD PTR [rbp-0x10020]
    26fa:	66 48 0f 6e c2       	movq   xmm0,rdx
    26ff:	48 8d 15 bf 0a 00 00 	lea    rdx,[rip+0xabf]        # 31c5 <_IO_stdin_used+0x1c5>
    2706:	48 89 c6             	mov    rsi,rax
    2709:	b8 01 00 00 00       	mov    eax,0x1
    270e:	e8 ad ea ff ff       	call   11c0 <snprintf@plt>
    2713:	89 85 c0 ff fe ff    	mov    DWORD PTR [rbp-0x10040],eax
    2719:	83 bd c0 ff fe ff 00 	cmp    DWORD PTR [rbp-0x10040],0x0
    2720:	79 19                	jns    273b <matrix_write_csv+0x28b>
    2722:	48 8b 85 e8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10018]
    2729:	48 89 c7             	mov    rdi,rax
    272c:	e8 5f ea ff ff       	call   1190 <fclose@plt>
    2731:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2736:	e9 f3 01 00 00       	jmp    292e <matrix_write_csv+0x47e>
    273b:	8b 85 c0 ff fe ff    	mov    eax,DWORD PTR [rbp-0x10040]
    2741:	48 63 d0             	movsxd rdx,eax
    2744:	b8 00 00 01 00       	mov    eax,0x10000
    2749:	48 2b 85 d0 ff fe ff 	sub    rax,QWORD PTR [rbp-0x10030]
    2750:	48 39 c2             	cmp    rdx,rax
    2753:	0f 82 e4 00 00 00    	jb     283d <matrix_write_csv+0x38d>
    2759:	48 83 bd d0 ff fe ff 	cmp    QWORD PTR [rbp-0x10030],0x0
    2760:	00 
    2761:	74 44                	je     27a7 <matrix_write_csv+0x2f7>
    2763:	48 8b 8d e8 ff fe ff 	mov    rcx,QWORD PTR [rbp-0x10018]
    276a:	48 8b 95 d0 ff fe ff 	mov    rdx,QWORD PTR [rbp-0x10030]
    2771:	48 8d 85 f0 ff fe ff 	lea    rax,[rbp-0x10010]
    2778:	be 01 00 00 00       	mov    esi,0x1
    277d:	48 89 c7             	mov    rdi,rax
    2780:	e8 cb ea ff ff       	call   1250 <fwrite@plt>
    2785:	48 39 85 d0 ff fe ff 	cmp    QWORD PTR [rbp-0x10030],rax
    278c:	74 19                	je     27a7 <matrix_write_csv+0x2f7>
    278e:	48 8b 85 e8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10018]
    2795:	48 89 c7             	mov    rdi,rax
    2798:	e8 f3 e9 ff ff       	call   1190 <fclose@plt>
    279d:	b8 ff ff ff ff       	mov    eax,0xffffffff
    27a2:	e9 87 01 00 00       	jmp    292e <matrix_write_csv+0x47e>
    27a7:	48 c7 85 d0 ff fe ff 	mov    QWORD PTR [rbp-0x10030],0x0
    27ae:	00 00 00 00 
    27b2:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    27b9:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    27bd:	48 8b 95 d8 ff fe ff 	mov    rdx,QWORD PTR [rbp-0x10028]
    27c4:	48 c1 e2 02          	shl    rdx,0x2
    27c8:	48 01 d0             	add    rax,rdx
    27cb:	f3 0f 10 00          	movss  xmm0,DWORD PTR [rax]
    27cf:	66 0f ef d2          	pxor   xmm2,xmm2
    27d3:	f3 0f 5a d0          	cvtss2sd xmm2,xmm0
    27d7:	66 48 0f 7e d2       	movq   rdx,xmm2
    27dc:	48 8b 8d e0 ff fe ff 	mov    rcx,QWORD PTR [rbp-0x10020]
    27e3:	48 8d 85 f0 ff fe ff 	lea    rax,[rbp-0x10010]
    27ea:	66 48 0f 6e c2       	movq   xmm0,rdx
    27ef:	48 8d 15 cf 09 00 00 	lea    rdx,[rip+0x9cf]        # 31c5 <_IO_stdin_used+0x1c5>
    27f6:	be 00 00 01 00       	mov    esi,0x10000
    27fb:	48 89 c7             	mov    rdi,rax
    27fe:	b8 01 00 00 00       	mov    eax,0x1
    2803:	e8 b8 e9 ff ff       	call   11c0 <snprintf@plt>
    2808:	89 85 c0 ff fe ff    	mov    DWORD PTR [rbp-0x10040],eax
    280e:	83 bd c0 ff fe ff 00 	cmp    DWORD PTR [rbp-0x10040],0x0
    2815:	78 0d                	js     2824 <matrix_write_csv+0x374>
    2817:	8b 85 c0 ff fe ff    	mov    eax,DWORD PTR [rbp-0x10040]
    281d:	3d ff ff 00 00       	cmp    eax,0xffff
    2822:	76 19                	jbe    283d <matrix_write_csv+0x38d>
    2824:	48 8b 85 e8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10018]
    282b:	48 89 c7             	mov    rdi,rax
    282e:	e8 5d e9 ff ff       	call   1190 <fclose@plt>
    2833:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2838:	e9 f1 00 00 00       	jmp    292e <matrix_write_csv+0x47e>
    283d:	8b 85 c0 ff fe ff    	mov    eax,DWORD PTR [rbp-0x10040]
    2843:	48 98                	cdqe
    2845:	48 01 85 d0 ff fe ff 	add    QWORD PTR [rbp-0x10030],rax
    284c:	48 81 bd d0 ff fe ff 	cmp    QWORD PTR [rbp-0x10030],0x7fff
    2853:	ff 7f 00 00 
    2857:	76 4f                	jbe    28a8 <matrix_write_csv+0x3f8>
    2859:	48 8b 8d e8 ff fe ff 	mov    rcx,QWORD PTR [rbp-0x10018]
    2860:	48 8b 95 d0 ff fe ff 	mov    rdx,QWORD PTR [rbp-0x10030]
    2867:	48 8d 85 f0 ff fe ff 	lea    rax,[rbp-0x10010]
    286e:	be 01 00 00 00       	mov    esi,0x1
    2873:	48 89 c7             	mov    rdi,rax
    2876:	e8 d5 e9 ff ff       	call   1250 <fwrite@plt>
    287b:	48 39 85 d0 ff fe ff 	cmp    QWORD PTR [rbp-0x10030],rax
    2882:	74 19                	je     289d <matrix_write_csv+0x3ed>
    2884:	48 8b 85 e8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10018]
    288b:	48 89 c7             	mov    rdi,rax
    288e:	e8 fd e8 ff ff       	call   1190 <fclose@plt>
    2893:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2898:	e9 91 00 00 00       	jmp    292e <matrix_write_csv+0x47e>
    289d:	48 c7 85 d0 ff fe ff 	mov    QWORD PTR [rbp-0x10030],0x0
    28a4:	00 00 00 00 
    28a8:	48 83 85 d8 ff fe ff 	add    QWORD PTR [rbp-0x10028],0x1
    28af:	01 
    28b0:	48 8b 85 c8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10038]
    28b7:	48 39 85 d8 ff fe ff 	cmp    QWORD PTR [rbp-0x10028],rax
    28be:	0f 82 9d fd ff ff    	jb     2661 <matrix_write_csv+0x1b1>
    28c4:	48 83 bd d0 ff fe ff 	cmp    QWORD PTR [rbp-0x10030],0x0
    28cb:	00 
    28cc:	74 41                	je     290f <matrix_write_csv+0x45f>
    28ce:	48 8b 8d e8 ff fe ff 	mov    rcx,QWORD PTR [rbp-0x10018]
    28d5:	48 8b 95 d0 ff fe ff 	mov    rdx,QWORD PTR [rbp-0x10030]
    28dc:	48 8d 85 f0 ff fe ff 	lea    rax,[rbp-0x10010]
    28e3:	be 01 00 00 00       	mov    esi,0x1
    28e8:	48 89 c7             	mov    rdi,rax
    28eb:	e8 60 e9 ff ff       	call   1250 <fwrite@plt>
    28f0:	48 39 85 d0 ff fe ff 	cmp    QWORD PTR [rbp-0x10030],rax
    28f7:	74 16                	je     290f <matrix_write_csv+0x45f>
    28f9:	48 8b 85 e8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10018]
    2900:	48 89 c7             	mov    rdi,rax
    2903:	e8 88 e8 ff ff       	call   1190 <fclose@plt>
    2908:	b8 ff ff ff ff       	mov    eax,0xffffffff
    290d:	eb 1f                	jmp    292e <matrix_write_csv+0x47e>
    290f:	48 8b 85 e8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10018]
    2916:	48 89 c7             	mov    rdi,rax
    2919:	e8 72 e8 ff ff       	call   1190 <fclose@plt>
    291e:	85 c0                	test   eax,eax
    2920:	74 07                	je     2929 <matrix_write_csv+0x479>
    2922:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2927:	eb 05                	jmp    292e <matrix_write_csv+0x47e>
    2929:	b8 00 00 00 00       	mov    eax,0x0
    292e:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    2932:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    2939:	00 00 
    293b:	74 05                	je     2942 <matrix_write_csv+0x492>
    293d:	e8 5e e8 ff ff       	call   11a0 <__stack_chk_fail@plt>
    2942:	c9                   	leave
    2943:	c3                   	ret

0000000000002944 <matrix_write_bin>:
    2944:	f3 0f 1e fa          	endbr64
    2948:	55                   	push   rbp
    2949:	48 89 e5             	mov    rbp,rsp
    294c:	48 83 ec 70          	sub    rsp,0x70
    2950:	48 89 7d 98          	mov    QWORD PTR [rbp-0x68],rdi
    2954:	48 89 75 90          	mov    QWORD PTR [rbp-0x70],rsi
    2958:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    295f:	00 00 
    2961:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    2965:	31 c0                	xor    eax,eax
    2967:	48 83 7d 98 00       	cmp    QWORD PTR [rbp-0x68],0x0
    296c:	74 14                	je     2982 <matrix_write_bin+0x3e>
    296e:	48 83 7d 90 00       	cmp    QWORD PTR [rbp-0x70],0x0
    2973:	74 0d                	je     2982 <matrix_write_bin+0x3e>
    2975:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    2979:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    297d:	48 85 c0             	test   rax,rax
    2980:	75 0a                	jne    298c <matrix_write_bin+0x48>
    2982:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2987:	e9 53 01 00 00       	jmp    2adf <matrix_write_bin+0x19b>
    298c:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    2990:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
    2994:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    2998:	48 8b 00             	mov    rax,QWORD PTR [rax]
    299b:	48 8d 55 a8          	lea    rdx,[rbp-0x58]
    299f:	48 89 ce             	mov    rsi,rcx
    29a2:	48 89 c7             	mov    rdi,rax
    29a5:	e8 e9 f2 ff ff       	call   1c93 <calculate_element_count>
    29aa:	85 c0                	test   eax,eax
    29ac:	74 0a                	je     29b8 <matrix_write_bin+0x74>
    29ae:	b8 ff ff ff ff       	mov    eax,0xffffffff
    29b3:	e9 27 01 00 00       	jmp    2adf <matrix_write_bin+0x19b>
    29b8:	48 8b 45 98          	mov    rax,QWORD PTR [rbp-0x68]
    29bc:	48 8d 15 f0 07 00 00 	lea    rdx,[rip+0x7f0]        # 31b3 <_IO_stdin_used+0x1b3>
    29c3:	48 89 d6             	mov    rsi,rdx
    29c6:	48 89 c7             	mov    rdi,rax
    29c9:	e8 72 e8 ff ff       	call   1240 <fopen@plt>
    29ce:	48 89 45 b8          	mov    QWORD PTR [rbp-0x48],rax
    29d2:	48 83 7d b8 00       	cmp    QWORD PTR [rbp-0x48],0x0
    29d7:	75 0a                	jne    29e3 <matrix_write_bin+0x9f>
    29d9:	b8 ff ff ff ff       	mov    eax,0xffffffff
    29de:	e9 fc 00 00 00       	jmp    2adf <matrix_write_bin+0x19b>
    29e3:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    29e7:	48 8b 00             	mov    rax,QWORD PTR [rax]
    29ea:	48 89 45 e0          	mov    QWORD PTR [rbp-0x20],rax
    29ee:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    29f2:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
    29f6:	48 89 45 e8          	mov    QWORD PTR [rbp-0x18],rax
    29fa:	48 8b 55 b8          	mov    rdx,QWORD PTR [rbp-0x48]
    29fe:	48 8d 45 e0          	lea    rax,[rbp-0x20]
    2a02:	48 89 d1             	mov    rcx,rdx
    2a05:	ba 02 00 00 00       	mov    edx,0x2
    2a0a:	be 08 00 00 00       	mov    esi,0x8
    2a0f:	48 89 c7             	mov    rdi,rax
    2a12:	e8 39 e8 ff ff       	call   1250 <fwrite@plt>
    2a17:	48 83 f8 02          	cmp    rax,0x2
    2a1b:	74 16                	je     2a33 <matrix_write_bin+0xef>
    2a1d:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
    2a21:	48 89 c7             	mov    rdi,rax
    2a24:	e8 67 e7 ff ff       	call   1190 <fclose@plt>
    2a29:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2a2e:	e9 ac 00 00 00       	jmp    2adf <matrix_write_bin+0x19b>
    2a33:	48 c7 45 c0 00 40 00 	mov    QWORD PTR [rbp-0x40],0x4000
    2a3a:	00 
    2a3b:	48 c7 45 b0 00 00 00 	mov    QWORD PTR [rbp-0x50],0x0
    2a42:	00 
    2a43:	eb 74                	jmp    2ab9 <matrix_write_bin+0x175>
    2a45:	48 8b 45 a8          	mov    rax,QWORD PTR [rbp-0x58]
    2a49:	48 2b 45 b0          	sub    rax,QWORD PTR [rbp-0x50]
    2a4d:	48 89 45 c8          	mov    QWORD PTR [rbp-0x38],rax
    2a51:	48 8b 55 c0          	mov    rdx,QWORD PTR [rbp-0x40]
    2a55:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
    2a59:	48 39 c2             	cmp    rdx,rax
    2a5c:	48 0f 46 c2          	cmovbe rax,rdx
    2a60:	48 89 45 d0          	mov    QWORD PTR [rbp-0x30],rax
    2a64:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    2a68:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    2a6c:	48 8b 55 b0          	mov    rdx,QWORD PTR [rbp-0x50]
    2a70:	48 c1 e2 02          	shl    rdx,0x2
    2a74:	48 8d 3c 10          	lea    rdi,[rax+rdx*1]
    2a78:	48 8b 55 b8          	mov    rdx,QWORD PTR [rbp-0x48]
    2a7c:	48 8b 45 d0          	mov    rax,QWORD PTR [rbp-0x30]
    2a80:	48 89 d1             	mov    rcx,rdx
    2a83:	48 89 c2             	mov    rdx,rax
    2a86:	be 04 00 00 00       	mov    esi,0x4
    2a8b:	e8 c0 e7 ff ff       	call   1250 <fwrite@plt>
    2a90:	48 89 45 d8          	mov    QWORD PTR [rbp-0x28],rax
    2a94:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    2a98:	48 3b 45 d0          	cmp    rax,QWORD PTR [rbp-0x30]
    2a9c:	74 13                	je     2ab1 <matrix_write_bin+0x16d>
    2a9e:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
    2aa2:	48 89 c7             	mov    rdi,rax
    2aa5:	e8 e6 e6 ff ff       	call   1190 <fclose@plt>
    2aaa:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2aaf:	eb 2e                	jmp    2adf <matrix_write_bin+0x19b>
    2ab1:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    2ab5:	48 01 45 b0          	add    QWORD PTR [rbp-0x50],rax
    2ab9:	48 8b 45 a8          	mov    rax,QWORD PTR [rbp-0x58]
    2abd:	48 39 45 b0          	cmp    QWORD PTR [rbp-0x50],rax
    2ac1:	72 82                	jb     2a45 <matrix_write_bin+0x101>
    2ac3:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
    2ac7:	48 89 c7             	mov    rdi,rax
    2aca:	e8 c1 e6 ff ff       	call   1190 <fclose@plt>
    2acf:	85 c0                	test   eax,eax
    2ad1:	74 07                	je     2ada <matrix_write_bin+0x196>
    2ad3:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2ad8:	eb 05                	jmp    2adf <matrix_write_bin+0x19b>
    2ada:	b8 00 00 00 00       	mov    eax,0x0
    2adf:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    2ae3:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    2aea:	00 00 
    2aec:	74 05                	je     2af3 <matrix_write_bin+0x1af>
    2aee:	e8 ad e6 ff ff       	call   11a0 <__stack_chk_fail@plt>
    2af3:	c9                   	leave
    2af4:	c3                   	ret

0000000000002af5 <matrix_read_bin>:
    2af5:	f3 0f 1e fa          	endbr64
    2af9:	55                   	push   rbp
    2afa:	48 89 e5             	mov    rbp,rsp
    2afd:	48 83 c4 80          	add    rsp,0xffffffffffffff80
    2b01:	48 89 7d 88          	mov    QWORD PTR [rbp-0x78],rdi
    2b05:	48 89 75 80          	mov    QWORD PTR [rbp-0x80],rsi
    2b09:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    2b10:	00 00 
    2b12:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    2b16:	31 c0                	xor    eax,eax
    2b18:	48 83 7d 88 00       	cmp    QWORD PTR [rbp-0x78],0x0
    2b1d:	74 14                	je     2b33 <matrix_read_bin+0x3e>
    2b1f:	48 83 7d 80 00       	cmp    QWORD PTR [rbp-0x80],0x0
    2b24:	74 0d                	je     2b33 <matrix_read_bin+0x3e>
    2b26:	48 8b 45 80          	mov    rax,QWORD PTR [rbp-0x80]
    2b2a:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    2b2e:	48 85 c0             	test   rax,rax
    2b31:	75 0a                	jne    2b3d <matrix_read_bin+0x48>
    2b33:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2b38:	e9 ac 01 00 00       	jmp    2ce9 <matrix_read_bin+0x1f4>
    2b3d:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
    2b41:	48 8d 15 68 06 00 00 	lea    rdx,[rip+0x668]        # 31b0 <_IO_stdin_used+0x1b0>
    2b48:	48 89 d6             	mov    rsi,rdx
    2b4b:	48 89 c7             	mov    rdi,rax
    2b4e:	e8 ed e6 ff ff       	call   1240 <fopen@plt>
    2b53:	48 89 45 a8          	mov    QWORD PTR [rbp-0x58],rax
    2b57:	48 83 7d a8 00       	cmp    QWORD PTR [rbp-0x58],0x0
    2b5c:	75 0a                	jne    2b68 <matrix_read_bin+0x73>
    2b5e:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2b63:	e9 81 01 00 00       	jmp    2ce9 <matrix_read_bin+0x1f4>
    2b68:	48 8b 55 a8          	mov    rdx,QWORD PTR [rbp-0x58]
    2b6c:	48 8d 45 e0          	lea    rax,[rbp-0x20]
    2b70:	48 89 d1             	mov    rcx,rdx
    2b73:	ba 02 00 00 00       	mov    edx,0x2
    2b78:	be 08 00 00 00       	mov    esi,0x8
    2b7d:	48 89 c7             	mov    rdi,rax
    2b80:	e8 eb e5 ff ff       	call   1170 <fread@plt>
    2b85:	48 83 f8 02          	cmp    rax,0x2
    2b89:	74 16                	je     2ba1 <matrix_read_bin+0xac>
    2b8b:	48 8b 45 a8          	mov    rax,QWORD PTR [rbp-0x58]
    2b8f:	48 89 c7             	mov    rdi,rax
    2b92:	e8 f9 e5 ff ff       	call   1190 <fclose@plt>
    2b97:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2b9c:	e9 48 01 00 00       	jmp    2ce9 <matrix_read_bin+0x1f4>
    2ba1:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
    2ba5:	48 89 45 b0          	mov    QWORD PTR [rbp-0x50],rax
    2ba9:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
    2bad:	48 89 45 b8          	mov    QWORD PTR [rbp-0x48],rax
    2bb1:	48 8d 55 98          	lea    rdx,[rbp-0x68]
    2bb5:	48 8b 4d b8          	mov    rcx,QWORD PTR [rbp-0x48]
    2bb9:	48 8b 45 b0          	mov    rax,QWORD PTR [rbp-0x50]
    2bbd:	48 89 ce             	mov    rsi,rcx
    2bc0:	48 89 c7             	mov    rdi,rax
    2bc3:	e8 cb f0 ff ff       	call   1c93 <calculate_element_count>
    2bc8:	85 c0                	test   eax,eax
    2bca:	74 16                	je     2be2 <matrix_read_bin+0xed>
    2bcc:	48 8b 45 a8          	mov    rax,QWORD PTR [rbp-0x58]
    2bd0:	48 89 c7             	mov    rdi,rax
    2bd3:	e8 b8 e5 ff ff       	call   1190 <fclose@plt>
    2bd8:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2bdd:	e9 07 01 00 00       	jmp    2ce9 <matrix_read_bin+0x1f4>
    2be2:	48 8b 45 80          	mov    rax,QWORD PTR [rbp-0x80]
    2be6:	48 8b 00             	mov    rax,QWORD PTR [rax]
    2be9:	48 39 45 b0          	cmp    QWORD PTR [rbp-0x50],rax
    2bed:	75 0e                	jne    2bfd <matrix_read_bin+0x108>
    2bef:	48 8b 45 80          	mov    rax,QWORD PTR [rbp-0x80]
    2bf3:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
    2bf7:	48 39 45 b8          	cmp    QWORD PTR [rbp-0x48],rax
    2bfb:	74 16                	je     2c13 <matrix_read_bin+0x11e>
    2bfd:	48 8b 45 a8          	mov    rax,QWORD PTR [rbp-0x58]
    2c01:	48 89 c7             	mov    rdi,rax
    2c04:	e8 87 e5 ff ff       	call   1190 <fclose@plt>
    2c09:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2c0e:	e9 d6 00 00 00       	jmp    2ce9 <matrix_read_bin+0x1f4>
    2c13:	48 c7 45 c0 00 40 00 	mov    QWORD PTR [rbp-0x40],0x4000
    2c1a:	00 
    2c1b:	48 c7 45 a0 00 00 00 	mov    QWORD PTR [rbp-0x60],0x0
    2c22:	00 
    2c23:	eb 74                	jmp    2c99 <matrix_read_bin+0x1a4>
    2c25:	48 8b 45 98          	mov    rax,QWORD PTR [rbp-0x68]
    2c29:	48 2b 45 a0          	sub    rax,QWORD PTR [rbp-0x60]
    2c2d:	48 89 45 c8          	mov    QWORD PTR [rbp-0x38],rax
    2c31:	48 8b 55 c0          	mov    rdx,QWORD PTR [rbp-0x40]
    2c35:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
    2c39:	48 39 c2             	cmp    rdx,rax
    2c3c:	48 0f 46 c2          	cmovbe rax,rdx
    2c40:	48 89 45 d0          	mov    QWORD PTR [rbp-0x30],rax
    2c44:	48 8b 45 80          	mov    rax,QWORD PTR [rbp-0x80]
    2c48:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    2c4c:	48 8b 55 a0          	mov    rdx,QWORD PTR [rbp-0x60]
    2c50:	48 c1 e2 02          	shl    rdx,0x2
    2c54:	48 8d 3c 10          	lea    rdi,[rax+rdx*1]
    2c58:	48 8b 55 a8          	mov    rdx,QWORD PTR [rbp-0x58]
    2c5c:	48 8b 45 d0          	mov    rax,QWORD PTR [rbp-0x30]
    2c60:	48 89 d1             	mov    rcx,rdx
    2c63:	48 89 c2             	mov    rdx,rax
    2c66:	be 04 00 00 00       	mov    esi,0x4
    2c6b:	e8 00 e5 ff ff       	call   1170 <fread@plt>
    2c70:	48 89 45 d8          	mov    QWORD PTR [rbp-0x28],rax
    2c74:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    2c78:	48 3b 45 d0          	cmp    rax,QWORD PTR [rbp-0x30]
    2c7c:	74 13                	je     2c91 <matrix_read_bin+0x19c>
    2c7e:	48 8b 45 a8          	mov    rax,QWORD PTR [rbp-0x58]
    2c82:	48 89 c7             	mov    rdi,rax
    2c85:	e8 06 e5 ff ff       	call   1190 <fclose@plt>
    2c8a:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2c8f:	eb 58                	jmp    2ce9 <matrix_read_bin+0x1f4>
    2c91:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    2c95:	48 01 45 a0          	add    QWORD PTR [rbp-0x60],rax
    2c99:	48 8b 45 98          	mov    rax,QWORD PTR [rbp-0x68]
    2c9d:	48 39 45 a0          	cmp    QWORD PTR [rbp-0x60],rax
    2ca1:	72 82                	jb     2c25 <matrix_read_bin+0x130>
    2ca3:	48 8b 55 a8          	mov    rdx,QWORD PTR [rbp-0x58]
    2ca7:	48 8d 45 97          	lea    rax,[rbp-0x69]
    2cab:	48 89 d1             	mov    rcx,rdx
    2cae:	ba 01 00 00 00       	mov    edx,0x1
    2cb3:	be 01 00 00 00       	mov    esi,0x1
    2cb8:	48 89 c7             	mov    rdi,rax
    2cbb:	e8 b0 e4 ff ff       	call   1170 <fread@plt>
    2cc0:	48 85 c0             	test   rax,rax
    2cc3:	74 13                	je     2cd8 <matrix_read_bin+0x1e3>
    2cc5:	48 8b 45 a8          	mov    rax,QWORD PTR [rbp-0x58]
    2cc9:	48 89 c7             	mov    rdi,rax
    2ccc:	e8 bf e4 ff ff       	call   1190 <fclose@plt>
    2cd1:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2cd6:	eb 11                	jmp    2ce9 <matrix_read_bin+0x1f4>
    2cd8:	48 8b 45 a8          	mov    rax,QWORD PTR [rbp-0x58]
    2cdc:	48 89 c7             	mov    rdi,rax
    2cdf:	e8 ac e4 ff ff       	call   1190 <fclose@plt>
    2ce4:	b8 00 00 00 00       	mov    eax,0x0
    2ce9:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    2ced:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    2cf4:	00 00 
    2cf6:	74 05                	je     2cfd <matrix_read_bin+0x208>
    2cf8:	e8 a3 e4 ff ff       	call   11a0 <__stack_chk_fail@plt>
    2cfd:	c9                   	leave
    2cfe:	c3                   	ret

0000000000002cff <matrix_validate_bin>:
    2cff:	f3 0f 1e fa          	endbr64
    2d03:	55                   	push   rbp
    2d04:	48 89 e5             	mov    rbp,rsp
    2d07:	4c 8d 9c 24 00 00 ff 	lea    r11,[rsp-0x10000]
    2d0e:	ff 
    2d0f:	48 81 ec 00 10 00 00 	sub    rsp,0x1000
    2d16:	48 83 0c 24 00       	or     QWORD PTR [rsp],0x0
    2d1b:	4c 39 dc             	cmp    rsp,r11
    2d1e:	75 ef                	jne    2d0f <matrix_validate_bin+0x10>
    2d20:	48 83 c4 80          	add    rsp,0xffffffffffffff80
    2d24:	48 89 bd 88 ff fe ff 	mov    QWORD PTR [rbp-0x10078],rdi
    2d2b:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    2d32:	00 00 
    2d34:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    2d38:	31 c0                	xor    eax,eax
    2d3a:	48 83 bd 88 ff fe ff 	cmp    QWORD PTR [rbp-0x10078],0x0
    2d41:	00 
    2d42:	75 0a                	jne    2d4e <matrix_validate_bin+0x4f>
    2d44:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2d49:	e9 d1 01 00 00       	jmp    2f1f <matrix_validate_bin+0x220>
    2d4e:	48 8b 85 88 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10078]
    2d55:	48 8d 15 54 04 00 00 	lea    rdx,[rip+0x454]        # 31b0 <_IO_stdin_used+0x1b0>
    2d5c:	48 89 d6             	mov    rsi,rdx
    2d5f:	48 89 c7             	mov    rdi,rax
    2d62:	e8 d9 e4 ff ff       	call   1240 <fopen@plt>
    2d67:	48 89 85 b0 ff fe ff 	mov    QWORD PTR [rbp-0x10050],rax
    2d6e:	48 83 bd b0 ff fe ff 	cmp    QWORD PTR [rbp-0x10050],0x0
    2d75:	00 
    2d76:	75 0a                	jne    2d82 <matrix_validate_bin+0x83>
    2d78:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2d7d:	e9 9d 01 00 00       	jmp    2f1f <matrix_validate_bin+0x220>
    2d82:	48 8b 95 b0 ff fe ff 	mov    rdx,QWORD PTR [rbp-0x10050]
    2d89:	48 8d 85 e0 ff fe ff 	lea    rax,[rbp-0x10020]
    2d90:	48 89 d1             	mov    rcx,rdx
    2d93:	ba 02 00 00 00       	mov    edx,0x2
    2d98:	be 08 00 00 00       	mov    esi,0x8
    2d9d:	48 89 c7             	mov    rdi,rax
    2da0:	e8 cb e3 ff ff       	call   1170 <fread@plt>
    2da5:	48 83 f8 02          	cmp    rax,0x2
    2da9:	74 19                	je     2dc4 <matrix_validate_bin+0xc5>
    2dab:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    2db2:	48 89 c7             	mov    rdi,rax
    2db5:	e8 d6 e3 ff ff       	call   1190 <fclose@plt>
    2dba:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2dbf:	e9 5b 01 00 00       	jmp    2f1f <matrix_validate_bin+0x220>
    2dc4:	48 8b 85 e0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10020]
    2dcb:	48 89 85 b8 ff fe ff 	mov    QWORD PTR [rbp-0x10048],rax
    2dd2:	48 8b 85 e8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10018]
    2dd9:	48 89 85 c0 ff fe ff 	mov    QWORD PTR [rbp-0x10040],rax
    2de0:	48 8d 95 a0 ff fe ff 	lea    rdx,[rbp-0x10060]
    2de7:	48 8b 8d c0 ff fe ff 	mov    rcx,QWORD PTR [rbp-0x10040]
    2dee:	48 8b 85 b8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10048]
    2df5:	48 89 ce             	mov    rsi,rcx
    2df8:	48 89 c7             	mov    rdi,rax
    2dfb:	e8 93 ee ff ff       	call   1c93 <calculate_element_count>
    2e00:	85 c0                	test   eax,eax
    2e02:	74 19                	je     2e1d <matrix_validate_bin+0x11e>
    2e04:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    2e0b:	48 89 c7             	mov    rdi,rax
    2e0e:	e8 7d e3 ff ff       	call   1190 <fclose@plt>
    2e13:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2e18:	e9 02 01 00 00       	jmp    2f1f <matrix_validate_bin+0x220>
    2e1d:	48 c7 85 a8 ff fe ff 	mov    QWORD PTR [rbp-0x10058],0x0
    2e24:	00 00 00 00 
    2e28:	e9 8c 00 00 00       	jmp    2eb9 <matrix_validate_bin+0x1ba>
    2e2d:	48 8b 85 a0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10060]
    2e34:	48 2b 85 a8 ff fe ff 	sub    rax,QWORD PTR [rbp-0x10058]
    2e3b:	48 89 85 c8 ff fe ff 	mov    QWORD PTR [rbp-0x10038],rax
    2e42:	48 8b 85 c8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10038]
    2e49:	ba 00 40 00 00       	mov    edx,0x4000
    2e4e:	48 39 d0             	cmp    rax,rdx
    2e51:	48 0f 47 c2          	cmova  rax,rdx
    2e55:	48 89 85 d0 ff fe ff 	mov    QWORD PTR [rbp-0x10030],rax
    2e5c:	48 8b 8d b0 ff fe ff 	mov    rcx,QWORD PTR [rbp-0x10050]
    2e63:	48 8b 95 d0 ff fe ff 	mov    rdx,QWORD PTR [rbp-0x10030]
    2e6a:	48 8d 85 f0 ff fe ff 	lea    rax,[rbp-0x10010]
    2e71:	be 04 00 00 00       	mov    esi,0x4
    2e76:	48 89 c7             	mov    rdi,rax
    2e79:	e8 f2 e2 ff ff       	call   1170 <fread@plt>
    2e7e:	48 89 85 d8 ff fe ff 	mov    QWORD PTR [rbp-0x10028],rax
    2e85:	48 8b 85 d8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10028]
    2e8c:	48 3b 85 d0 ff fe ff 	cmp    rax,QWORD PTR [rbp-0x10030]
    2e93:	74 16                	je     2eab <matrix_validate_bin+0x1ac>
    2e95:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    2e9c:	48 89 c7             	mov    rdi,rax
    2e9f:	e8 ec e2 ff ff       	call   1190 <fclose@plt>
    2ea4:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2ea9:	eb 74                	jmp    2f1f <matrix_validate_bin+0x220>
    2eab:	48 8b 85 d8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10028]
    2eb2:	48 01 85 a8 ff fe ff 	add    QWORD PTR [rbp-0x10058],rax
    2eb9:	48 8b 85 a0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10060]
    2ec0:	48 39 85 a8 ff fe ff 	cmp    QWORD PTR [rbp-0x10058],rax
    2ec7:	0f 82 60 ff ff ff    	jb     2e2d <matrix_validate_bin+0x12e>
    2ecd:	48 8b 95 b0 ff fe ff 	mov    rdx,QWORD PTR [rbp-0x10050]
    2ed4:	48 8d 85 9f ff fe ff 	lea    rax,[rbp-0x10061]
    2edb:	48 89 d1             	mov    rcx,rdx
    2ede:	ba 01 00 00 00       	mov    edx,0x1
    2ee3:	be 01 00 00 00       	mov    esi,0x1
    2ee8:	48 89 c7             	mov    rdi,rax
    2eeb:	e8 80 e2 ff ff       	call   1170 <fread@plt>
    2ef0:	48 85 c0             	test   rax,rax
    2ef3:	74 16                	je     2f0b <matrix_validate_bin+0x20c>
    2ef5:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    2efc:	48 89 c7             	mov    rdi,rax
    2eff:	e8 8c e2 ff ff       	call   1190 <fclose@plt>
    2f04:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2f09:	eb 14                	jmp    2f1f <matrix_validate_bin+0x220>
    2f0b:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    2f12:	48 89 c7             	mov    rdi,rax
    2f15:	e8 76 e2 ff ff       	call   1190 <fclose@plt>
    2f1a:	b8 00 00 00 00       	mov    eax,0x0
    2f1f:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    2f23:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    2f2a:	00 00 
    2f2c:	74 05                	je     2f33 <matrix_validate_bin+0x234>
    2f2e:	e8 6d e2 ff ff       	call   11a0 <__stack_chk_fail@plt>
    2f33:	c9                   	leave
    2f34:	c3                   	ret

Disassembly of section .fini:

0000000000002f38 <_fini>:
    2f38:	f3 0f 1e fa          	endbr64
    2f3c:	48 83 ec 08          	sub    rsp,0x8
    2f40:	48 83 c4 08          	add    rsp,0x8
    2f44:	c3                   	ret
