
matmul_base:     file format elf64-x86-64


Disassembly of section .init:

0000000000001000 <_init>:
    1000:	f3 0f 1e fa          	endbr64
    1004:	48 83 ec 08          	sub    rsp,0x8
    1008:	48 8b 05 d9 3f 00 00 	mov    rax,QWORD PTR [rip+0x3fd9]        # 4fe8 <__gmon_start__>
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
    12a3:	48 8b 05 36 3d 00 00 	mov    rax,QWORD PTR [rip+0x3d36]        # 4fe0 <_ITM_deregisterTMCloneTable>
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
    12e4:	48 8b 05 05 3d 00 00 	mov    rax,QWORD PTR [rip+0x3d05]        # 4ff0 <_ITM_registerTMCloneTable>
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
    158b:	e9 25 06 00 00       	jmp    1bb5 <main+0x68b>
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
    15d7:	48 8d 15 60 1a 00 00 	lea    rdx,[rip+0x1a60]        # 303e <_IO_stdin_used+0x3e>
    15de:	48 8b 85 38 ff ff ff 	mov    rax,QWORD PTR [rbp-0xc8]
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
    162b:	e9 85 05 00 00       	jmp    1bb5 <main+0x68b>
    1630:	48 8d 15 07 1a 00 00 	lea    rdx,[rip+0x1a07]        # 303e <_IO_stdin_used+0x3e>
    1637:	48 8b 85 40 ff ff ff 	mov    rax,QWORD PTR [rbp-0xc0]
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
    1693:	e9 1d 05 00 00       	jmp    1bb5 <main+0x68b>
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
    1706:	e9 aa 04 00 00       	jmp    1bb5 <main+0x68b>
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
    1779:	e9 37 04 00 00       	jmp    1bb5 <main+0x68b>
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
    17dc:	4c 8b 45 80          	mov    r8,QWORD PTR [rbp-0x80]
    17e0:	48 8b bd 78 ff ff ff 	mov    rdi,QWORD PTR [rbp-0x88]
    17e7:	48 8b 8d 70 ff ff ff 	mov    rcx,QWORD PTR [rbp-0x90]
    17ee:	48 8b 95 68 ff ff ff 	mov    rdx,QWORD PTR [rbp-0x98]
    17f5:	48 8d 35 94 18 00 00 	lea    rsi,[rip+0x1894]        # 3090 <_IO_stdin_used+0x90>
    17fc:	4d 89 c1             	mov    r9,r8
    17ff:	49 89 f8             	mov    r8,rdi
    1802:	48 89 c7             	mov    rdi,rax
    1805:	b8 00 00 00 00       	mov    eax,0x0
    180a:	e8 11 fa ff ff       	call   1220 <fprintf@plt>
    180f:	b8 01 00 00 00       	mov    eax,0x1
    1814:	e9 9c 03 00 00       	jmp    1bb5 <main+0x68b>
    1819:	48 8b 95 70 ff ff ff 	mov    rdx,QWORD PTR [rbp-0x90]
    1820:	48 8b 85 68 ff ff ff 	mov    rax,QWORD PTR [rbp-0x98]
    1827:	48 89 d6             	mov    rsi,rdx
    182a:	48 89 c7             	mov    rdi,rax
    182d:	e8 99 03 00 00       	call   1bcb <matrix_create>
    1832:	48 89 45 88          	mov    QWORD PTR [rbp-0x78],rax
    1836:	48 8b 55 80          	mov    rdx,QWORD PTR [rbp-0x80]
    183a:	48 8b 85 78 ff ff ff 	mov    rax,QWORD PTR [rbp-0x88]
    1841:	48 89 d6             	mov    rsi,rdx
    1844:	48 89 c7             	mov    rdi,rax
    1847:	e8 7f 03 00 00       	call   1bcb <matrix_create>
    184c:	48 89 45 90          	mov    QWORD PTR [rbp-0x70],rax
    1850:	48 8b 55 80          	mov    rdx,QWORD PTR [rbp-0x80]
    1854:	48 8b 85 68 ff ff ff 	mov    rax,QWORD PTR [rbp-0x98]
    185b:	48 89 d6             	mov    rsi,rdx
    185e:	48 89 c7             	mov    rdi,rax
    1861:	e8 65 03 00 00       	call   1bcb <matrix_create>
    1866:	48 89 45 98          	mov    QWORD PTR [rbp-0x68],rax
    186a:	48 83 7d 88 00       	cmp    QWORD PTR [rbp-0x78],0x0
    186f:	74 0e                	je     187f <main+0x355>
    1871:	48 83 7d 90 00       	cmp    QWORD PTR [rbp-0x70],0x0
    1876:	74 07                	je     187f <main+0x355>
    1878:	48 83 7d 98 00       	cmp    QWORD PTR [rbp-0x68],0x0
    187d:	75 4e                	jne    18cd <main+0x3a3>
    187f:	48 8b 05 9a 37 00 00 	mov    rax,QWORD PTR [rip+0x379a]        # 5020 <stderr@GLIBC_2.2.5>
    1886:	48 8d 3d 53 18 00 00 	lea    rdi,[rip+0x1853]        # 30e0 <_IO_stdin_used+0xe0>
    188d:	48 89 c1             	mov    rcx,rax
    1890:	ba 37 00 00 00       	mov    edx,0x37
    1895:	be 01 00 00 00       	mov    esi,0x1
    189a:	e8 b1 f9 ff ff       	call   1250 <fwrite@plt>
    189f:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
    18a3:	48 89 c7             	mov    rdi,rax
    18a6:	e8 ad 03 00 00       	call   1c58 <matrix_free>
    18ab:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    18af:	48 89 c7             	mov    rdi,rax
    18b2:	e8 a1 03 00 00       	call   1c58 <matrix_free>
    18b7:	48 8b 45 98          	mov    rax,QWORD PTR [rbp-0x68]
    18bb:	48 89 c7             	mov    rdi,rax
    18be:	e8 95 03 00 00       	call   1c58 <matrix_free>
    18c3:	b8 01 00 00 00       	mov    eax,0x1
    18c8:	e9 e8 02 00 00       	jmp    1bb5 <main+0x68b>
    18cd:	48 8b 55 88          	mov    rdx,QWORD PTR [rbp-0x78]
    18d1:	48 8b 85 38 ff ff ff 	mov    rax,QWORD PTR [rbp-0xc8]
    18d8:	48 89 d6             	mov    rsi,rdx
    18db:	48 89 c7             	mov    rdi,rax
    18de:	e8 18 12 00 00       	call   2afb <matrix_read_bin>
    18e3:	85 c0                	test   eax,eax
    18e5:	74 53                	je     193a <main+0x410>
    18e7:	48 8b 05 32 37 00 00 	mov    rax,QWORD PTR [rip+0x3732]        # 5020 <stderr@GLIBC_2.2.5>
    18ee:	48 8b 95 38 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xc8]
    18f5:	48 8d 0d 1c 18 00 00 	lea    rcx,[rip+0x181c]        # 3118 <_IO_stdin_used+0x118>
    18fc:	48 89 ce             	mov    rsi,rcx
    18ff:	48 89 c7             	mov    rdi,rax
    1902:	b8 00 00 00 00       	mov    eax,0x0
    1907:	e8 14 f9 ff ff       	call   1220 <fprintf@plt>
    190c:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
    1910:	48 89 c7             	mov    rdi,rax
    1913:	e8 40 03 00 00       	call   1c58 <matrix_free>
    1918:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    191c:	48 89 c7             	mov    rdi,rax
    191f:	e8 34 03 00 00       	call   1c58 <matrix_free>
    1924:	48 8b 45 98          	mov    rax,QWORD PTR [rbp-0x68]
    1928:	48 89 c7             	mov    rdi,rax
    192b:	e8 28 03 00 00       	call   1c58 <matrix_free>
    1930:	b8 01 00 00 00       	mov    eax,0x1
    1935:	e9 7b 02 00 00       	jmp    1bb5 <main+0x68b>
    193a:	48 8b 55 90          	mov    rdx,QWORD PTR [rbp-0x70]
    193e:	48 8b 85 40 ff ff ff 	mov    rax,QWORD PTR [rbp-0xc0]
    1945:	48 89 d6             	mov    rsi,rdx
    1948:	48 89 c7             	mov    rdi,rax
    194b:	e8 ab 11 00 00       	call   2afb <matrix_read_bin>
    1950:	85 c0                	test   eax,eax
    1952:	74 53                	je     19a7 <main+0x47d>
    1954:	48 8b 05 c5 36 00 00 	mov    rax,QWORD PTR [rip+0x36c5]        # 5020 <stderr@GLIBC_2.2.5>
    195b:	48 8b 95 40 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xc0]
    1962:	48 8d 0d af 17 00 00 	lea    rcx,[rip+0x17af]        # 3118 <_IO_stdin_used+0x118>
    1969:	48 89 ce             	mov    rsi,rcx
    196c:	48 89 c7             	mov    rdi,rax
    196f:	b8 00 00 00 00       	mov    eax,0x0
    1974:	e8 a7 f8 ff ff       	call   1220 <fprintf@plt>
    1979:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
    197d:	48 89 c7             	mov    rdi,rax
    1980:	e8 d3 02 00 00       	call   1c58 <matrix_free>
    1985:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    1989:	48 89 c7             	mov    rdi,rax
    198c:	e8 c7 02 00 00       	call   1c58 <matrix_free>
    1991:	48 8b 45 98          	mov    rax,QWORD PTR [rbp-0x68]
    1995:	48 89 c7             	mov    rdi,rax
    1998:	e8 bb 02 00 00       	call   1c58 <matrix_free>
    199d:	b8 01 00 00 00       	mov    eax,0x1
    19a2:	e9 0e 02 00 00       	jmp    1bb5 <main+0x68b>
    19a7:	e8 9d f9 ff ff       	call   1349 <obter_tempo_segundos>
    19ac:	66 48 0f 7e c0       	movq   rax,xmm0
    19b1:	48 89 45 a0          	mov    QWORD PTR [rbp-0x60],rax
    19b5:	48 8b 55 98          	mov    rdx,QWORD PTR [rbp-0x68]
    19b9:	48 8b 4d 90          	mov    rcx,QWORD PTR [rbp-0x70]
    19bd:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
    19c1:	48 89 ce             	mov    rsi,rcx
    19c4:	48 89 c7             	mov    rdi,rax
    19c7:	e8 e9 f9 ff ff       	call   13b5 <matrix_multiply>
    19cc:	e8 78 f9 ff ff       	call   1349 <obter_tempo_segundos>
    19d1:	66 48 0f 7e c0       	movq   rax,xmm0
    19d6:	48 89 45 a8          	mov    QWORD PTR [rbp-0x58],rax
    19da:	f2 0f 10 45 a8       	movsd  xmm0,QWORD PTR [rbp-0x58]
    19df:	f2 0f 5c 45 a0       	subsd  xmm0,QWORD PTR [rbp-0x60]
    19e4:	f2 0f 11 45 b0       	movsd  QWORD PTR [rbp-0x50],xmm0
    19e9:	48 8b 55 98          	mov    rdx,QWORD PTR [rbp-0x68]
    19ed:	48 8b 85 48 ff ff ff 	mov    rax,QWORD PTR [rbp-0xb8]
    19f4:	48 89 d6             	mov    rsi,rdx
    19f7:	48 89 c7             	mov    rdi,rax
    19fa:	e8 4b 0f 00 00       	call   294a <matrix_write_bin>
    19ff:	85 c0                	test   eax,eax
    1a01:	74 53                	je     1a56 <main+0x52c>
    1a03:	48 8b 05 16 36 00 00 	mov    rax,QWORD PTR [rip+0x3616]        # 5020 <stderr@GLIBC_2.2.5>
    1a0a:	48 8b 95 48 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xb8]
    1a11:	48 8d 0d 20 17 00 00 	lea    rcx,[rip+0x1720]        # 3138 <_IO_stdin_used+0x138>
    1a18:	48 89 ce             	mov    rsi,rcx
    1a1b:	48 89 c7             	mov    rdi,rax
    1a1e:	b8 00 00 00 00       	mov    eax,0x0
    1a23:	e8 f8 f7 ff ff       	call   1220 <fprintf@plt>
    1a28:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
    1a2c:	48 89 c7             	mov    rdi,rax
    1a2f:	e8 24 02 00 00       	call   1c58 <matrix_free>
    1a34:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    1a38:	48 89 c7             	mov    rdi,rax
    1a3b:	e8 18 02 00 00       	call   1c58 <matrix_free>
    1a40:	48 8b 45 98          	mov    rax,QWORD PTR [rbp-0x68]
    1a44:	48 89 c7             	mov    rdi,rax
    1a47:	e8 0c 02 00 00       	call   1c58 <matrix_free>
    1a4c:	b8 01 00 00 00       	mov    eax,0x1
    1a51:	e9 5f 01 00 00       	jmp    1bb5 <main+0x68b>
    1a56:	e8 ee f8 ff ff       	call   1349 <obter_tempo_segundos>
    1a5b:	66 48 0f 7e c0       	movq   rax,xmm0
    1a60:	48 89 45 b8          	mov    QWORD PTR [rbp-0x48],rax
    1a64:	f2 0f 10 45 b8       	movsd  xmm0,QWORD PTR [rbp-0x48]
    1a69:	f2 0f 5c 85 50 ff ff 	subsd  xmm0,QWORD PTR [rbp-0xb0]
    1a70:	ff 
    1a71:	f2 0f 11 45 c0       	movsd  QWORD PTR [rbp-0x40],xmm0
    1a76:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
    1a7a:	48 8b 00             	mov    rax,QWORD PTR [rax]
    1a7d:	48 85 c0             	test   rax,rax
    1a80:	78 0b                	js     1a8d <main+0x563>
    1a82:	66 0f ef c0          	pxor   xmm0,xmm0
    1a86:	f2 48 0f 2a c0       	cvtsi2sd xmm0,rax
    1a8b:	eb 19                	jmp    1aa6 <main+0x57c>
    1a8d:	48 89 c2             	mov    rdx,rax
    1a90:	48 d1 ea             	shr    rdx,1
    1a93:	83 e0 01             	and    eax,0x1
    1a96:	48 09 c2             	or     rdx,rax
    1a99:	66 0f ef c0          	pxor   xmm0,xmm0
    1a9d:	f2 48 0f 2a c2       	cvtsi2sd xmm0,rdx
    1aa2:	f2 0f 58 c0          	addsd  xmm0,xmm0
    1aa6:	66 0f 28 c8          	movapd xmm1,xmm0
    1aaa:	f2 0f 58 c8          	addsd  xmm1,xmm0
    1aae:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
    1ab2:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
    1ab6:	48 85 c0             	test   rax,rax
    1ab9:	78 0b                	js     1ac6 <main+0x59c>
    1abb:	66 0f ef c0          	pxor   xmm0,xmm0
    1abf:	f2 48 0f 2a c0       	cvtsi2sd xmm0,rax
    1ac4:	eb 19                	jmp    1adf <main+0x5b5>
    1ac6:	48 89 c2             	mov    rdx,rax
    1ac9:	48 d1 ea             	shr    rdx,1
    1acc:	83 e0 01             	and    eax,0x1
    1acf:	48 09 c2             	or     rdx,rax
    1ad2:	66 0f ef c0          	pxor   xmm0,xmm0
    1ad6:	f2 48 0f 2a c2       	cvtsi2sd xmm0,rdx
    1adb:	f2 0f 58 c0          	addsd  xmm0,xmm0
    1adf:	f2 0f 59 c8          	mulsd  xmm1,xmm0
    1ae3:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    1ae7:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
    1aeb:	48 85 c0             	test   rax,rax
    1aee:	78 0b                	js     1afb <main+0x5d1>
    1af0:	66 0f ef c0          	pxor   xmm0,xmm0
    1af4:	f2 48 0f 2a c0       	cvtsi2sd xmm0,rax
    1af9:	eb 19                	jmp    1b14 <main+0x5ea>
    1afb:	48 89 c2             	mov    rdx,rax
    1afe:	48 d1 ea             	shr    rdx,1
    1b01:	83 e0 01             	and    eax,0x1
    1b04:	48 09 c2             	or     rdx,rax
    1b07:	66 0f ef c0          	pxor   xmm0,xmm0
    1b0b:	f2 48 0f 2a c2       	cvtsi2sd xmm0,rdx
    1b10:	f2 0f 58 c0          	addsd  xmm0,xmm0
    1b14:	f2 0f 59 c1          	mulsd  xmm0,xmm1
    1b18:	f2 0f 11 45 c8       	movsd  QWORD PTR [rbp-0x38],xmm0
    1b1d:	66 0f ef c0          	pxor   xmm0,xmm0
    1b21:	f2 0f 11 85 30 ff ff 	movsd  QWORD PTR [rbp-0xd0],xmm0
    1b28:	ff 
    1b29:	f2 0f 10 45 b0       	movsd  xmm0,QWORD PTR [rbp-0x50]
    1b2e:	66 0f ef c9          	pxor   xmm1,xmm1
    1b32:	66 0f 2f c1          	comisd xmm0,xmm1
    1b36:	76 22                	jbe    1b5a <main+0x630>
    1b38:	f2 0f 10 4d b0       	movsd  xmm1,QWORD PTR [rbp-0x50]
    1b3d:	f2 0f 10 05 5b 16 00 	movsd  xmm0,QWORD PTR [rip+0x165b]        # 31a0 <_IO_stdin_used+0x1a0>
    1b44:	00 
    1b45:	f2 0f 59 c8          	mulsd  xmm1,xmm0
    1b49:	f2 0f 10 45 c8       	movsd  xmm0,QWORD PTR [rbp-0x38]
    1b4e:	f2 0f 5e c1          	divsd  xmm0,xmm1
    1b52:	f2 0f 11 85 30 ff ff 	movsd  QWORD PTR [rbp-0xd0],xmm0
    1b59:	ff 
    1b5a:	f2 0f 10 8d 30 ff ff 	movsd  xmm1,QWORD PTR [rbp-0xd0]
    1b61:	ff 
    1b62:	f2 0f 10 45 b0       	movsd  xmm0,QWORD PTR [rbp-0x50]
    1b67:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
    1b6b:	48 8d 15 ee 15 00 00 	lea    rdx,[rip+0x15ee]        # 3160 <_IO_stdin_used+0x160>
    1b72:	66 0f 28 d1          	movapd xmm2,xmm1
    1b76:	66 0f 28 c8          	movapd xmm1,xmm0
    1b7a:	66 48 0f 6e c0       	movq   xmm0,rax
    1b7f:	48 89 d7             	mov    rdi,rdx
    1b82:	b8 03 00 00 00       	mov    eax,0x3
    1b87:	e8 24 f6 ff ff       	call   11b0 <printf@plt>
    1b8c:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
    1b90:	48 89 c7             	mov    rdi,rax
    1b93:	e8 c0 00 00 00       	call   1c58 <matrix_free>
    1b98:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    1b9c:	48 89 c7             	mov    rdi,rax
    1b9f:	e8 b4 00 00 00       	call   1c58 <matrix_free>
    1ba4:	48 8b 45 98          	mov    rax,QWORD PTR [rbp-0x68]
    1ba8:	48 89 c7             	mov    rdi,rax
    1bab:	e8 a8 00 00 00       	call   1c58 <matrix_free>
    1bb0:	b8 00 00 00 00       	mov    eax,0x0
    1bb5:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    1bb9:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    1bc0:	00 00 
    1bc2:	74 05                	je     1bc9 <main+0x69f>
    1bc4:	e8 d7 f5 ff ff       	call   11a0 <__stack_chk_fail@plt>
    1bc9:	c9                   	leave
    1bca:	c3                   	ret

0000000000001bcb <matrix_create>:
    1bcb:	f3 0f 1e fa          	endbr64
    1bcf:	55                   	push   rbp
    1bd0:	48 89 e5             	mov    rbp,rsp
    1bd3:	48 83 ec 20          	sub    rsp,0x20
    1bd7:	48 89 7d e8          	mov    QWORD PTR [rbp-0x18],rdi
    1bdb:	48 89 75 e0          	mov    QWORD PTR [rbp-0x20],rsi
    1bdf:	bf 18 00 00 00       	mov    edi,0x18
    1be4:	e8 47 f6 ff ff       	call   1230 <malloc@plt>
    1be9:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    1bed:	48 83 7d f8 00       	cmp    QWORD PTR [rbp-0x8],0x0
    1bf2:	75 07                	jne    1bfb <matrix_create+0x30>
    1bf4:	b8 00 00 00 00       	mov    eax,0x0
    1bf9:	eb 5b                	jmp    1c56 <matrix_create+0x8b>
    1bfb:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    1bff:	48 8b 55 e8          	mov    rdx,QWORD PTR [rbp-0x18]
    1c03:	48 89 10             	mov    QWORD PTR [rax],rdx
    1c06:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    1c0a:	48 8b 55 e0          	mov    rdx,QWORD PTR [rbp-0x20]
    1c0e:	48 89 50 08          	mov    QWORD PTR [rax+0x8],rdx
    1c12:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
    1c16:	48 0f af 45 e0       	imul   rax,QWORD PTR [rbp-0x20]
    1c1b:	48 c1 e0 02          	shl    rax,0x2
    1c1f:	48 89 c7             	mov    rdi,rax
    1c22:	e8 09 f6 ff ff       	call   1230 <malloc@plt>
    1c27:	48 89 c2             	mov    rdx,rax
    1c2a:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    1c2e:	48 89 50 10          	mov    QWORD PTR [rax+0x10],rdx
    1c32:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    1c36:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    1c3a:	48 85 c0             	test   rax,rax
    1c3d:	75 13                	jne    1c52 <matrix_create+0x87>
    1c3f:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    1c43:	48 89 c7             	mov    rdi,rax
    1c46:	e8 05 f5 ff ff       	call   1150 <free@plt>
    1c4b:	b8 00 00 00 00       	mov    eax,0x0
    1c50:	eb 04                	jmp    1c56 <matrix_create+0x8b>
    1c52:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    1c56:	c9                   	leave
    1c57:	c3                   	ret

0000000000001c58 <matrix_free>:
    1c58:	f3 0f 1e fa          	endbr64
    1c5c:	55                   	push   rbp
    1c5d:	48 89 e5             	mov    rbp,rsp
    1c60:	48 83 ec 10          	sub    rsp,0x10
    1c64:	48 89 7d f8          	mov    QWORD PTR [rbp-0x8],rdi
    1c68:	48 83 7d f8 00       	cmp    QWORD PTR [rbp-0x8],0x0
    1c6d:	74 1e                	je     1c8d <matrix_free+0x35>
    1c6f:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    1c73:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    1c77:	48 89 c7             	mov    rdi,rax
    1c7a:	e8 d1 f4 ff ff       	call   1150 <free@plt>
    1c7f:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
    1c83:	48 89 c7             	mov    rdi,rax
    1c86:	e8 c5 f4 ff ff       	call   1150 <free@plt>
    1c8b:	eb 01                	jmp    1c8e <matrix_free+0x36>
    1c8d:	90                   	nop
    1c8e:	c9                   	leave
    1c8f:	c3                   	ret

0000000000001c90 <calculate_element_count>:
    1c90:	f3 0f 1e fa          	endbr64
    1c94:	55                   	push   rbp
    1c95:	48 89 e5             	mov    rbp,rsp
    1c98:	48 89 7d e8          	mov    QWORD PTR [rbp-0x18],rdi
    1c9c:	48 89 75 e0          	mov    QWORD PTR [rbp-0x20],rsi
    1ca0:	48 89 55 d8          	mov    QWORD PTR [rbp-0x28],rdx
    1ca4:	48 83 7d e8 00       	cmp    QWORD PTR [rbp-0x18],0x0
    1ca9:	74 0e                	je     1cb9 <calculate_element_count+0x29>
    1cab:	48 83 7d e0 00       	cmp    QWORD PTR [rbp-0x20],0x0
    1cb0:	74 07                	je     1cb9 <calculate_element_count+0x29>
    1cb2:	48 83 7d d8 00       	cmp    QWORD PTR [rbp-0x28],0x0
    1cb7:	75 07                	jne    1cc0 <calculate_element_count+0x30>
    1cb9:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1cbe:	eb 57                	jmp    1d17 <calculate_element_count+0x87>
    1cc0:	b9 00 00 00 00       	mov    ecx,0x0
    1cc5:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
    1cc9:	48 f7 65 e0          	mul    QWORD PTR [rbp-0x20]
    1ccd:	71 05                	jno    1cd4 <calculate_element_count+0x44>
    1ccf:	b9 01 00 00 00       	mov    ecx,0x1
    1cd4:	48 89 c8             	mov    rax,rcx
    1cd7:	48 85 c0             	test   rax,rax
    1cda:	74 07                	je     1ce3 <calculate_element_count+0x53>
    1cdc:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1ce1:	eb 34                	jmp    1d17 <calculate_element_count+0x87>
    1ce3:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
    1ce7:	48 0f af 45 e0       	imul   rax,QWORD PTR [rbp-0x20]
    1cec:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    1cf0:	48 b8 ff ff ff ff ff 	movabs rax,0x3fffffffffffffff
    1cf7:	ff ff 3f 
    1cfa:	48 3b 45 f8          	cmp    rax,QWORD PTR [rbp-0x8]
    1cfe:	73 07                	jae    1d07 <calculate_element_count+0x77>
    1d00:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1d05:	eb 10                	jmp    1d17 <calculate_element_count+0x87>
    1d07:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    1d0b:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    1d0f:	48 89 10             	mov    QWORD PTR [rax],rdx
    1d12:	b8 00 00 00 00       	mov    eax,0x0
    1d17:	5d                   	pop    rbp
    1d18:	c3                   	ret

0000000000001d19 <parse_uint64>:
    1d19:	f3 0f 1e fa          	endbr64
    1d1d:	55                   	push   rbp
    1d1e:	48 89 e5             	mov    rbp,rsp
    1d21:	48 83 ec 40          	sub    rsp,0x40
    1d25:	48 89 7d d8          	mov    QWORD PTR [rbp-0x28],rdi
    1d29:	48 89 75 d0          	mov    QWORD PTR [rbp-0x30],rsi
    1d2d:	48 89 55 c8          	mov    QWORD PTR [rbp-0x38],rdx
    1d31:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    1d38:	00 00 
    1d3a:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    1d3e:	31 c0                	xor    eax,eax
    1d40:	48 83 7d d8 00       	cmp    QWORD PTR [rbp-0x28],0x0
    1d45:	74 07                	je     1d4e <parse_uint64+0x35>
    1d47:	48 83 7d d0 00       	cmp    QWORD PTR [rbp-0x30],0x0
    1d4c:	75 07                	jne    1d55 <parse_uint64+0x3c>
    1d4e:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1d53:	eb 78                	jmp    1dcd <parse_uint64+0xb4>
    1d55:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    1d59:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    1d5c:	3c 2d                	cmp    al,0x2d
    1d5e:	75 07                	jne    1d67 <parse_uint64+0x4e>
    1d60:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1d65:	eb 66                	jmp    1dcd <parse_uint64+0xb4>
    1d67:	e8 f4 f3 ff ff       	call   1160 <__errno_location@plt>
    1d6c:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
    1d72:	48 8d 4d e8          	lea    rcx,[rbp-0x18]
    1d76:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    1d7a:	ba 0a 00 00 00       	mov    edx,0xa
    1d7f:	48 89 ce             	mov    rsi,rcx
    1d82:	48 89 c7             	mov    rdi,rax
    1d85:	e8 86 f4 ff ff       	call   1210 <strtoull@plt>
    1d8a:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
    1d8e:	e8 cd f3 ff ff       	call   1160 <__errno_location@plt>
    1d93:	8b 00                	mov    eax,DWORD PTR [rax]
    1d95:	83 f8 22             	cmp    eax,0x22
    1d98:	74 0a                	je     1da4 <parse_uint64+0x8b>
    1d9a:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
    1d9e:	48 39 45 d8          	cmp    QWORD PTR [rbp-0x28],rax
    1da2:	75 07                	jne    1dab <parse_uint64+0x92>
    1da4:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1da9:	eb 22                	jmp    1dcd <parse_uint64+0xb4>
    1dab:	48 8b 45 d0          	mov    rax,QWORD PTR [rbp-0x30]
    1daf:	48 8b 55 f0          	mov    rdx,QWORD PTR [rbp-0x10]
    1db3:	48 89 10             	mov    QWORD PTR [rax],rdx
    1db6:	48 83 7d c8 00       	cmp    QWORD PTR [rbp-0x38],0x0
    1dbb:	74 0b                	je     1dc8 <parse_uint64+0xaf>
    1dbd:	48 8b 55 e8          	mov    rdx,QWORD PTR [rbp-0x18]
    1dc1:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
    1dc5:	48 89 10             	mov    QWORD PTR [rax],rdx
    1dc8:	b8 00 00 00 00       	mov    eax,0x0
    1dcd:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    1dd1:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    1dd8:	00 00 
    1dda:	74 05                	je     1de1 <parse_uint64+0xc8>
    1ddc:	e8 bf f3 ff ff       	call   11a0 <__stack_chk_fail@plt>
    1de1:	c9                   	leave
    1de2:	c3                   	ret

0000000000001de3 <parse_dimensions>:
    1de3:	f3 0f 1e fa          	endbr64
    1de7:	55                   	push   rbp
    1de8:	48 89 e5             	mov    rbp,rsp
    1deb:	48 83 ec 30          	sub    rsp,0x30
    1def:	48 89 7d e8          	mov    QWORD PTR [rbp-0x18],rdi
    1df3:	48 89 75 e0          	mov    QWORD PTR [rbp-0x20],rsi
    1df7:	48 89 55 d8          	mov    QWORD PTR [rbp-0x28],rdx
    1dfb:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    1e02:	00 00 
    1e04:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    1e08:	31 c0                	xor    eax,eax
    1e0a:	48 83 7d e8 00       	cmp    QWORD PTR [rbp-0x18],0x0
    1e0f:	74 0e                	je     1e1f <parse_dimensions+0x3c>
    1e11:	48 83 7d e0 00       	cmp    QWORD PTR [rbp-0x20],0x0
    1e16:	74 07                	je     1e1f <parse_dimensions+0x3c>
    1e18:	48 83 7d d8 00       	cmp    QWORD PTR [rbp-0x28],0x0
    1e1d:	75 0a                	jne    1e29 <parse_dimensions+0x46>
    1e1f:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1e24:	e9 d6 00 00 00       	jmp    1eff <parse_dimensions+0x11c>
    1e29:	48 8d 55 f0          	lea    rdx,[rbp-0x10]
    1e2d:	48 8b 4d e0          	mov    rcx,QWORD PTR [rbp-0x20]
    1e31:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
    1e35:	48 89 ce             	mov    rsi,rcx
    1e38:	48 89 c7             	mov    rdi,rax
    1e3b:	e8 d9 fe ff ff       	call   1d19 <parse_uint64>
    1e40:	85 c0                	test   eax,eax
    1e42:	74 0a                	je     1e4e <parse_dimensions+0x6b>
    1e44:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1e49:	e9 b1 00 00 00       	jmp    1eff <parse_dimensions+0x11c>
    1e4e:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1e52:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    1e55:	3c 2c                	cmp    al,0x2c
    1e57:	74 0a                	je     1e63 <parse_dimensions+0x80>
    1e59:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1e5e:	e9 9c 00 00 00       	jmp    1eff <parse_dimensions+0x11c>
    1e63:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1e67:	48 83 c0 01          	add    rax,0x1
    1e6b:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
    1e6f:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1e73:	48 8d 55 f0          	lea    rdx,[rbp-0x10]
    1e77:	48 8b 4d d8          	mov    rcx,QWORD PTR [rbp-0x28]
    1e7b:	48 89 ce             	mov    rsi,rcx
    1e7e:	48 89 c7             	mov    rdi,rax
    1e81:	e8 93 fe ff ff       	call   1d19 <parse_uint64>
    1e86:	85 c0                	test   eax,eax
    1e88:	74 46                	je     1ed0 <parse_dimensions+0xed>
    1e8a:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1e8f:	eb 6e                	jmp    1eff <parse_dimensions+0x11c>
    1e91:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1e95:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    1e98:	3c 0a                	cmp    al,0xa
    1e9a:	74 28                	je     1ec4 <parse_dimensions+0xe1>
    1e9c:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1ea0:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    1ea3:	3c 0d                	cmp    al,0xd
    1ea5:	74 1d                	je     1ec4 <parse_dimensions+0xe1>
    1ea7:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1eab:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    1eae:	3c 20                	cmp    al,0x20
    1eb0:	74 12                	je     1ec4 <parse_dimensions+0xe1>
    1eb2:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1eb6:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    1eb9:	3c 09                	cmp    al,0x9
    1ebb:	74 07                	je     1ec4 <parse_dimensions+0xe1>
    1ebd:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1ec2:	eb 3b                	jmp    1eff <parse_dimensions+0x11c>
    1ec4:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1ec8:	48 83 c0 01          	add    rax,0x1
    1ecc:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
    1ed0:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1ed4:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    1ed7:	84 c0                	test   al,al
    1ed9:	75 b6                	jne    1e91 <parse_dimensions+0xae>
    1edb:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
    1edf:	48 8b 00             	mov    rax,QWORD PTR [rax]
    1ee2:	48 85 c0             	test   rax,rax
    1ee5:	74 0c                	je     1ef3 <parse_dimensions+0x110>
    1ee7:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    1eeb:	48 8b 00             	mov    rax,QWORD PTR [rax]
    1eee:	48 85 c0             	test   rax,rax
    1ef1:	75 07                	jne    1efa <parse_dimensions+0x117>
    1ef3:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1ef8:	eb 05                	jmp    1eff <parse_dimensions+0x11c>
    1efa:	b8 00 00 00 00       	mov    eax,0x0
    1eff:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    1f03:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    1f0a:	00 00 
    1f0c:	74 05                	je     1f13 <parse_dimensions+0x130>
    1f0e:	e8 8d f2 ff ff       	call   11a0 <__stack_chk_fail@plt>
    1f13:	c9                   	leave
    1f14:	c3                   	ret

0000000000001f15 <parse_float>:
    1f15:	f3 0f 1e fa          	endbr64
    1f19:	55                   	push   rbp
    1f1a:	48 89 e5             	mov    rbp,rsp
    1f1d:	48 83 ec 40          	sub    rsp,0x40
    1f21:	48 89 7d d8          	mov    QWORD PTR [rbp-0x28],rdi
    1f25:	48 89 75 d0          	mov    QWORD PTR [rbp-0x30],rsi
    1f29:	48 89 55 c8          	mov    QWORD PTR [rbp-0x38],rdx
    1f2d:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    1f34:	00 00 
    1f36:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    1f3a:	31 c0                	xor    eax,eax
    1f3c:	48 83 7d d8 00       	cmp    QWORD PTR [rbp-0x28],0x0
    1f41:	74 07                	je     1f4a <parse_float+0x35>
    1f43:	48 83 7d d0 00       	cmp    QWORD PTR [rbp-0x30],0x0
    1f48:	75 0a                	jne    1f54 <parse_float+0x3f>
    1f4a:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1f4f:	e9 8a 00 00 00       	jmp    1fde <parse_float+0xc9>
    1f54:	e8 07 f2 ff ff       	call   1160 <__errno_location@plt>
    1f59:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
    1f5f:	48 8d 55 f0          	lea    rdx,[rbp-0x10]
    1f63:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    1f67:	48 89 d6             	mov    rsi,rdx
    1f6a:	48 89 c7             	mov    rdi,rax
    1f6d:	e8 5e f2 ff ff       	call   11d0 <strtof@plt>
    1f72:	66 0f 7e c0          	movd   eax,xmm0
    1f76:	89 45 ec             	mov    DWORD PTR [rbp-0x14],eax
    1f79:	e8 e2 f1 ff ff       	call   1160 <__errno_location@plt>
    1f7e:	8b 00                	mov    eax,DWORD PTR [rax]
    1f80:	83 f8 22             	cmp    eax,0x22
    1f83:	74 0a                	je     1f8f <parse_float+0x7a>
    1f85:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
    1f89:	48 39 45 d8          	cmp    QWORD PTR [rbp-0x28],rax
    1f8d:	75 07                	jne    1f96 <parse_float+0x81>
    1f8f:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1f94:	eb 48                	jmp    1fde <parse_float+0xc9>
    1f96:	f3 0f 10 45 ec       	movss  xmm0,DWORD PTR [rbp-0x14]
    1f9b:	f3 0f 10 0d 2d 12 00 	movss  xmm1,DWORD PTR [rip+0x122d]        # 31d0 <_IO_stdin_used+0x1d0>
    1fa2:	00 
    1fa3:	0f 54 c8             	andps  xmm1,xmm0
    1fa6:	f3 0f 10 05 32 12 00 	movss  xmm0,DWORD PTR [rip+0x1232]        # 31e0 <_IO_stdin_used+0x1e0>
    1fad:	00 
    1fae:	0f 2e c1             	ucomiss xmm0,xmm1
    1fb1:	73 07                	jae    1fba <parse_float+0xa5>
    1fb3:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1fb8:	eb 24                	jmp    1fde <parse_float+0xc9>
    1fba:	48 8b 45 d0          	mov    rax,QWORD PTR [rbp-0x30]
    1fbe:	f3 0f 10 45 ec       	movss  xmm0,DWORD PTR [rbp-0x14]
    1fc3:	f3 0f 11 00          	movss  DWORD PTR [rax],xmm0
    1fc7:	48 83 7d c8 00       	cmp    QWORD PTR [rbp-0x38],0x0
    1fcc:	74 0b                	je     1fd9 <parse_float+0xc4>
    1fce:	48 8b 55 f0          	mov    rdx,QWORD PTR [rbp-0x10]
    1fd2:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
    1fd6:	48 89 10             	mov    QWORD PTR [rax],rdx
    1fd9:	b8 00 00 00 00       	mov    eax,0x0
    1fde:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    1fe2:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    1fe9:	00 00 
    1feb:	74 05                	je     1ff2 <parse_float+0xdd>
    1fed:	e8 ae f1 ff ff       	call   11a0 <__stack_chk_fail@plt>
    1ff2:	c9                   	leave
    1ff3:	c3                   	ret

0000000000001ff4 <matrix_read_csv>:
    1ff4:	f3 0f 1e fa          	endbr64
    1ff8:	55                   	push   rbp
    1ff9:	48 89 e5             	mov    rbp,rsp
    1ffc:	48 81 ec 00 10 00 00 	sub    rsp,0x1000
    2003:	48 83 0c 24 00       	or     QWORD PTR [rsp],0x0
    2008:	48 83 c4 80          	add    rsp,0xffffffffffffff80
    200c:	48 89 bd 88 ef ff ff 	mov    QWORD PTR [rbp-0x1078],rdi
    2013:	48 89 b5 80 ef ff ff 	mov    QWORD PTR [rbp-0x1080],rsi
    201a:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    2021:	00 00 
    2023:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    2027:	31 c0                	xor    eax,eax
    2029:	48 83 bd 88 ef ff ff 	cmp    QWORD PTR [rbp-0x1078],0x0
    2030:	00 
    2031:	74 0a                	je     203d <matrix_read_csv+0x49>
    2033:	48 83 bd 80 ef ff ff 	cmp    QWORD PTR [rbp-0x1080],0x0
    203a:	00 
    203b:	75 0a                	jne    2047 <matrix_read_csv+0x53>
    203d:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2042:	e9 50 04 00 00       	jmp    2497 <matrix_read_csv+0x4a3>
    2047:	48 8d 15 62 11 00 00 	lea    rdx,[rip+0x1162]        # 31b0 <_IO_stdin_used+0x1b0>
    204e:	48 8b 85 88 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1078]
    2055:	48 89 d6             	mov    rsi,rdx
    2058:	48 89 c7             	mov    rdi,rax
    205b:	e8 e0 f1 ff ff       	call   1240 <fopen@plt>
    2060:	48 89 85 e8 ef ff ff 	mov    QWORD PTR [rbp-0x1018],rax
    2067:	48 83 bd e8 ef ff ff 	cmp    QWORD PTR [rbp-0x1018],0x0
    206e:	00 
    206f:	75 0a                	jne    207b <matrix_read_csv+0x87>
    2071:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2076:	e9 1c 04 00 00       	jmp    2497 <matrix_read_csv+0x4a3>
    207b:	48 8b 95 e8 ef ff ff 	mov    rdx,QWORD PTR [rbp-0x1018]
    2082:	48 8d 85 f0 ef ff ff 	lea    rax,[rbp-0x1010]
    2089:	be 00 10 00 00       	mov    esi,0x1000
    208e:	48 89 c7             	mov    rdi,rax
    2091:	e8 6a f1 ff ff       	call   1200 <fgets@plt>
    2096:	48 85 c0             	test   rax,rax
    2099:	75 19                	jne    20b4 <matrix_read_csv+0xc0>
    209b:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    20a2:	48 89 c7             	mov    rdi,rax
    20a5:	e8 e6 f0 ff ff       	call   1190 <fclose@plt>
    20aa:	b8 ff ff ff ff       	mov    eax,0xffffffff
    20af:	e9 e3 03 00 00       	jmp    2497 <matrix_read_csv+0x4a3>
    20b4:	48 8d 95 a8 ef ff ff 	lea    rdx,[rbp-0x1058]
    20bb:	48 8d 8d a0 ef ff ff 	lea    rcx,[rbp-0x1060]
    20c2:	48 8d 85 f0 ef ff ff 	lea    rax,[rbp-0x1010]
    20c9:	48 89 ce             	mov    rsi,rcx
    20cc:	48 89 c7             	mov    rdi,rax
    20cf:	e8 0f fd ff ff       	call   1de3 <parse_dimensions>
    20d4:	85 c0                	test   eax,eax
    20d6:	74 19                	je     20f1 <matrix_read_csv+0xfd>
    20d8:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    20df:	48 89 c7             	mov    rdi,rax
    20e2:	e8 a9 f0 ff ff       	call   1190 <fclose@plt>
    20e7:	b8 ff ff ff ff       	mov    eax,0xffffffff
    20ec:	e9 a6 03 00 00       	jmp    2497 <matrix_read_csv+0x4a3>
    20f1:	48 8b 8d a8 ef ff ff 	mov    rcx,QWORD PTR [rbp-0x1058]
    20f8:	48 8b 85 a0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1060]
    20ff:	48 8d 95 b0 ef ff ff 	lea    rdx,[rbp-0x1050]
    2106:	48 89 ce             	mov    rsi,rcx
    2109:	48 89 c7             	mov    rdi,rax
    210c:	e8 7f fb ff ff       	call   1c90 <calculate_element_count>
    2111:	85 c0                	test   eax,eax
    2113:	74 19                	je     212e <matrix_read_csv+0x13a>
    2115:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    211c:	48 89 c7             	mov    rdi,rax
    211f:	e8 6c f0 ff ff       	call   1190 <fclose@plt>
    2124:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2129:	e9 69 03 00 00       	jmp    2497 <matrix_read_csv+0x4a3>
    212e:	48 8b 85 80 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1080]
    2135:	48 8b 10             	mov    rdx,QWORD PTR [rax]
    2138:	48 8b 85 a0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1060]
    213f:	48 39 c2             	cmp    rdx,rax
    2142:	75 27                	jne    216b <matrix_read_csv+0x177>
    2144:	48 8b 85 80 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1080]
    214b:	48 8b 50 08          	mov    rdx,QWORD PTR [rax+0x8]
    214f:	48 8b 85 a8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1058]
    2156:	48 39 c2             	cmp    rdx,rax
    2159:	75 10                	jne    216b <matrix_read_csv+0x177>
    215b:	48 8b 85 80 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1080]
    2162:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    2166:	48 85 c0             	test   rax,rax
    2169:	75 19                	jne    2184 <matrix_read_csv+0x190>
    216b:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    2172:	48 89 c7             	mov    rdi,rax
    2175:	e8 16 f0 ff ff       	call   1190 <fclose@plt>
    217a:	b8 ff ff ff ff       	mov    eax,0xffffffff
    217f:	e9 13 03 00 00       	jmp    2497 <matrix_read_csv+0x4a3>
    2184:	48 c7 85 c0 ef ff ff 	mov    QWORD PTR [rbp-0x1040],0x0
    218b:	00 00 00 00 
    218f:	e9 41 02 00 00       	jmp    23d5 <matrix_read_csv+0x3e1>
    2194:	48 8b 95 e8 ef ff ff 	mov    rdx,QWORD PTR [rbp-0x1018]
    219b:	48 8d 85 f0 ef ff ff 	lea    rax,[rbp-0x1010]
    21a2:	be 00 10 00 00       	mov    esi,0x1000
    21a7:	48 89 c7             	mov    rdi,rax
    21aa:	e8 51 f0 ff ff       	call   1200 <fgets@plt>
    21af:	48 85 c0             	test   rax,rax
    21b2:	75 19                	jne    21cd <matrix_read_csv+0x1d9>
    21b4:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    21bb:	48 89 c7             	mov    rdi,rax
    21be:	e8 cd ef ff ff       	call   1190 <fclose@plt>
    21c3:	b8 ff ff ff ff       	mov    eax,0xffffffff
    21c8:	e9 ca 02 00 00       	jmp    2497 <matrix_read_csv+0x4a3>
    21cd:	48 c7 85 c8 ef ff ff 	mov    QWORD PTR [rbp-0x1038],0x0
    21d4:	00 00 00 00 
    21d8:	eb 08                	jmp    21e2 <matrix_read_csv+0x1ee>
    21da:	48 83 85 c8 ef ff ff 	add    QWORD PTR [rbp-0x1038],0x1
    21e1:	01 
    21e2:	48 8d 95 f0 ef ff ff 	lea    rdx,[rbp-0x1010]
    21e9:	48 8b 85 c8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1038]
    21f0:	48 01 d0             	add    rax,rdx
    21f3:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    21f6:	84 c0                	test   al,al
    21f8:	75 e0                	jne    21da <matrix_read_csv+0x1e6>
    21fa:	48 81 bd c8 ef ff ff 	cmp    QWORD PTR [rbp-0x1038],0xfff
    2201:	ff 0f 00 00 
    2205:	75 58                	jne    225f <matrix_read_csv+0x26b>
    2207:	48 8b 85 c8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1038]
    220e:	48 83 e8 01          	sub    rax,0x1
    2212:	0f b6 84 05 f0 ef ff 	movzx  eax,BYTE PTR [rbp+rax*1-0x1010]
    2219:	ff 
    221a:	3c 0a                	cmp    al,0xa
    221c:	74 41                	je     225f <matrix_read_csv+0x26b>
    221e:	90                   	nop
    221f:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    2226:	48 89 c7             	mov    rdi,rax
    2229:	e8 c2 ef ff ff       	call   11f0 <fgetc@plt>
    222e:	89 85 9c ef ff ff    	mov    DWORD PTR [rbp-0x1064],eax
    2234:	83 bd 9c ef ff ff 0a 	cmp    DWORD PTR [rbp-0x1064],0xa
    223b:	74 09                	je     2246 <matrix_read_csv+0x252>
    223d:	83 bd 9c ef ff ff ff 	cmp    DWORD PTR [rbp-0x1064],0xffffffff
    2244:	75 d9                	jne    221f <matrix_read_csv+0x22b>
    2246:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    224d:	48 89 c7             	mov    rdi,rax
    2250:	e8 3b ef ff ff       	call   1190 <fclose@plt>
    2255:	b8 ff ff ff ff       	mov    eax,0xffffffff
    225a:	e9 38 02 00 00       	jmp    2497 <matrix_read_csv+0x4a3>
    225f:	48 8d 85 f0 ef ff ff 	lea    rax,[rbp-0x1010]
    2266:	48 89 85 d0 ef ff ff 	mov    QWORD PTR [rbp-0x1030],rax
    226d:	48 c7 85 d8 ef ff ff 	mov    QWORD PTR [rbp-0x1028],0x0
    2274:	00 00 00 00 
    2278:	e9 d3 00 00 00       	jmp    2350 <matrix_read_csv+0x35c>
    227d:	48 8d 95 b8 ef ff ff 	lea    rdx,[rbp-0x1048]
    2284:	48 8d 8d 98 ef ff ff 	lea    rcx,[rbp-0x1068]
    228b:	48 8b 85 d0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1030]
    2292:	48 89 ce             	mov    rsi,rcx
    2295:	48 89 c7             	mov    rdi,rax
    2298:	e8 78 fc ff ff       	call   1f15 <parse_float>
    229d:	85 c0                	test   eax,eax
    229f:	74 19                	je     22ba <matrix_read_csv+0x2c6>
    22a1:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    22a8:	48 89 c7             	mov    rdi,rax
    22ab:	e8 e0 ee ff ff       	call   1190 <fclose@plt>
    22b0:	b8 ff ff ff ff       	mov    eax,0xffffffff
    22b5:	e9 dd 01 00 00       	jmp    2497 <matrix_read_csv+0x4a3>
    22ba:	48 8b 85 80 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1080]
    22c1:	48 8b 50 10          	mov    rdx,QWORD PTR [rax+0x10]
    22c5:	48 8b 85 a8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1058]
    22cc:	48 0f af 85 c0 ef ff 	imul   rax,QWORD PTR [rbp-0x1040]
    22d3:	ff 
    22d4:	48 89 c1             	mov    rcx,rax
    22d7:	48 8b 85 d8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1028]
    22de:	48 01 c8             	add    rax,rcx
    22e1:	48 c1 e0 02          	shl    rax,0x2
    22e5:	48 01 d0             	add    rax,rdx
    22e8:	f3 0f 10 85 98 ef ff 	movss  xmm0,DWORD PTR [rbp-0x1068]
    22ef:	ff 
    22f0:	f3 0f 11 00          	movss  DWORD PTR [rax],xmm0
    22f4:	48 8b 85 b8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1048]
    22fb:	48 89 85 d0 ef ff ff 	mov    QWORD PTR [rbp-0x1030],rax
    2302:	48 8b 85 d8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1028]
    2309:	48 8d 50 01          	lea    rdx,[rax+0x1]
    230d:	48 8b 85 a8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1058]
    2314:	48 39 c2             	cmp    rdx,rax
    2317:	73 2f                	jae    2348 <matrix_read_csv+0x354>
    2319:	48 8b 85 d0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1030]
    2320:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    2323:	3c 2c                	cmp    al,0x2c
    2325:	74 19                	je     2340 <matrix_read_csv+0x34c>
    2327:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    232e:	48 89 c7             	mov    rdi,rax
    2331:	e8 5a ee ff ff       	call   1190 <fclose@plt>
    2336:	b8 ff ff ff ff       	mov    eax,0xffffffff
    233b:	e9 57 01 00 00       	jmp    2497 <matrix_read_csv+0x4a3>
    2340:	48 83 85 d0 ef ff ff 	add    QWORD PTR [rbp-0x1030],0x1
    2347:	01 
    2348:	48 83 85 d8 ef ff ff 	add    QWORD PTR [rbp-0x1028],0x1
    234f:	01 
    2350:	48 8b 85 a8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1058]
    2357:	48 39 85 d8 ef ff ff 	cmp    QWORD PTR [rbp-0x1028],rax
    235e:	0f 82 19 ff ff ff    	jb     227d <matrix_read_csv+0x289>
    2364:	eb 59                	jmp    23bf <matrix_read_csv+0x3cb>
    2366:	48 8b 85 d0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1030]
    236d:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    2370:	3c 20                	cmp    al,0x20
    2372:	74 43                	je     23b7 <matrix_read_csv+0x3c3>
    2374:	48 8b 85 d0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1030]
    237b:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    237e:	3c 09                	cmp    al,0x9
    2380:	74 35                	je     23b7 <matrix_read_csv+0x3c3>
    2382:	48 8b 85 d0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1030]
    2389:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    238c:	3c 0d                	cmp    al,0xd
    238e:	74 27                	je     23b7 <matrix_read_csv+0x3c3>
    2390:	48 8b 85 d0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1030]
    2397:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    239a:	3c 0a                	cmp    al,0xa
    239c:	74 19                	je     23b7 <matrix_read_csv+0x3c3>
    239e:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    23a5:	48 89 c7             	mov    rdi,rax
    23a8:	e8 e3 ed ff ff       	call   1190 <fclose@plt>
    23ad:	b8 ff ff ff ff       	mov    eax,0xffffffff
    23b2:	e9 e0 00 00 00       	jmp    2497 <matrix_read_csv+0x4a3>
    23b7:	48 83 85 d0 ef ff ff 	add    QWORD PTR [rbp-0x1030],0x1
    23be:	01 
    23bf:	48 8b 85 d0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1030]
    23c6:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    23c9:	84 c0                	test   al,al
    23cb:	75 99                	jne    2366 <matrix_read_csv+0x372>
    23cd:	48 83 85 c0 ef ff ff 	add    QWORD PTR [rbp-0x1040],0x1
    23d4:	01 
    23d5:	48 8b 85 a0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1060]
    23dc:	48 39 85 c0 ef ff ff 	cmp    QWORD PTR [rbp-0x1040],rax
    23e3:	0f 82 ab fd ff ff    	jb     2194 <matrix_read_csv+0x1a0>
    23e9:	eb 74                	jmp    245f <matrix_read_csv+0x46b>
    23eb:	48 8d 85 f0 ef ff ff 	lea    rax,[rbp-0x1010]
    23f2:	48 89 85 e0 ef ff ff 	mov    QWORD PTR [rbp-0x1020],rax
    23f9:	eb 56                	jmp    2451 <matrix_read_csv+0x45d>
    23fb:	48 8b 85 e0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1020]
    2402:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    2405:	3c 20                	cmp    al,0x20
    2407:	74 40                	je     2449 <matrix_read_csv+0x455>
    2409:	48 8b 85 e0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1020]
    2410:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    2413:	3c 09                	cmp    al,0x9
    2415:	74 32                	je     2449 <matrix_read_csv+0x455>
    2417:	48 8b 85 e0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1020]
    241e:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    2421:	3c 0d                	cmp    al,0xd
    2423:	74 24                	je     2449 <matrix_read_csv+0x455>
    2425:	48 8b 85 e0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1020]
    242c:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    242f:	3c 0a                	cmp    al,0xa
    2431:	74 16                	je     2449 <matrix_read_csv+0x455>
    2433:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    243a:	48 89 c7             	mov    rdi,rax
    243d:	e8 4e ed ff ff       	call   1190 <fclose@plt>
    2442:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2447:	eb 4e                	jmp    2497 <matrix_read_csv+0x4a3>
    2449:	48 83 85 e0 ef ff ff 	add    QWORD PTR [rbp-0x1020],0x1
    2450:	01 
    2451:	48 8b 85 e0 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1020]
    2458:	0f b6 00             	movzx  eax,BYTE PTR [rax]
    245b:	84 c0                	test   al,al
    245d:	75 9c                	jne    23fb <matrix_read_csv+0x407>
    245f:	48 8b 95 e8 ef ff ff 	mov    rdx,QWORD PTR [rbp-0x1018]
    2466:	48 8d 85 f0 ef ff ff 	lea    rax,[rbp-0x1010]
    246d:	be 00 10 00 00       	mov    esi,0x1000
    2472:	48 89 c7             	mov    rdi,rax
    2475:	e8 86 ed ff ff       	call   1200 <fgets@plt>
    247a:	48 85 c0             	test   rax,rax
    247d:	0f 85 68 ff ff ff    	jne    23eb <matrix_read_csv+0x3f7>
    2483:	48 8b 85 e8 ef ff ff 	mov    rax,QWORD PTR [rbp-0x1018]
    248a:	48 89 c7             	mov    rdi,rax
    248d:	e8 fe ec ff ff       	call   1190 <fclose@plt>
    2492:	b8 00 00 00 00       	mov    eax,0x0
    2497:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    249b:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    24a2:	00 00 
    24a4:	74 05                	je     24ab <matrix_read_csv+0x4b7>
    24a6:	e8 f5 ec ff ff       	call   11a0 <__stack_chk_fail@plt>
    24ab:	c9                   	leave
    24ac:	c3                   	ret

00000000000024ad <matrix_write_csv>:
    24ad:	f3 0f 1e fa          	endbr64
    24b1:	55                   	push   rbp
    24b2:	48 89 e5             	mov    rbp,rsp
    24b5:	4c 8d 9c 24 00 00 ff 	lea    r11,[rsp-0x10000]
    24bc:	ff 
    24bd:	48 81 ec 00 10 00 00 	sub    rsp,0x1000
    24c4:	48 83 0c 24 00       	or     QWORD PTR [rsp],0x0
    24c9:	4c 39 dc             	cmp    rsp,r11
    24cc:	75 ef                	jne    24bd <matrix_write_csv+0x10>
    24ce:	48 83 ec 50          	sub    rsp,0x50
    24d2:	48 89 bd b8 ff fe ff 	mov    QWORD PTR [rbp-0x10048],rdi
    24d9:	48 89 b5 b0 ff fe ff 	mov    QWORD PTR [rbp-0x10050],rsi
    24e0:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    24e7:	00 00 
    24e9:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    24ed:	31 c0                	xor    eax,eax
    24ef:	48 83 bd b8 ff fe ff 	cmp    QWORD PTR [rbp-0x10048],0x0
    24f6:	00 
    24f7:	74 1a                	je     2513 <matrix_write_csv+0x66>
    24f9:	48 83 bd b0 ff fe ff 	cmp    QWORD PTR [rbp-0x10050],0x0
    2500:	00 
    2501:	74 10                	je     2513 <matrix_write_csv+0x66>
    2503:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    250a:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    250e:	48 85 c0             	test   rax,rax
    2511:	75 0a                	jne    251d <matrix_write_csv+0x70>
    2513:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2518:	e9 17 04 00 00       	jmp    2934 <matrix_write_csv+0x487>
    251d:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    2524:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
    2528:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    252f:	48 8b 00             	mov    rax,QWORD PTR [rax]
    2532:	48 8d 95 c8 ff fe ff 	lea    rdx,[rbp-0x10038]
    2539:	48 89 ce             	mov    rsi,rcx
    253c:	48 89 c7             	mov    rdi,rax
    253f:	e8 4c f7 ff ff       	call   1c90 <calculate_element_count>
    2544:	85 c0                	test   eax,eax
    2546:	74 0a                	je     2552 <matrix_write_csv+0xa5>
    2548:	b8 ff ff ff ff       	mov    eax,0xffffffff
    254d:	e9 e2 03 00 00       	jmp    2934 <matrix_write_csv+0x487>
    2552:	48 8d 15 5a 0c 00 00 	lea    rdx,[rip+0xc5a]        # 31b3 <_IO_stdin_used+0x1b3>
    2559:	48 8b 85 b8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10048]
    2560:	48 89 d6             	mov    rsi,rdx
    2563:	48 89 c7             	mov    rdi,rax
    2566:	e8 d5 ec ff ff       	call   1240 <fopen@plt>
    256b:	48 89 85 e8 ff fe ff 	mov    QWORD PTR [rbp-0x10018],rax
    2572:	48 83 bd e8 ff fe ff 	cmp    QWORD PTR [rbp-0x10018],0x0
    2579:	00 
    257a:	75 0a                	jne    2586 <matrix_write_csv+0xd9>
    257c:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2581:	e9 ae 03 00 00       	jmp    2934 <matrix_write_csv+0x487>
    2586:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    258d:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
    2591:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    2598:	48 8b 10             	mov    rdx,QWORD PTR [rax]
    259b:	48 8d 35 14 0c 00 00 	lea    rsi,[rip+0xc14]        # 31b6 <_IO_stdin_used+0x1b6>
    25a2:	48 8d 85 f0 ff fe ff 	lea    rax,[rbp-0x10010]
    25a9:	49 89 c8             	mov    r8,rcx
    25ac:	48 89 d1             	mov    rcx,rdx
    25af:	48 89 f2             	mov    rdx,rsi
    25b2:	be 00 00 01 00       	mov    esi,0x10000
    25b7:	48 89 c7             	mov    rdi,rax
    25ba:	b8 00 00 00 00       	mov    eax,0x0
    25bf:	e8 fc eb ff ff       	call   11c0 <snprintf@plt>
    25c4:	89 85 c4 ff fe ff    	mov    DWORD PTR [rbp-0x1003c],eax
    25ca:	83 bd c4 ff fe ff 00 	cmp    DWORD PTR [rbp-0x1003c],0x0
    25d1:	78 0d                	js     25e0 <matrix_write_csv+0x133>
    25d3:	8b 85 c4 ff fe ff    	mov    eax,DWORD PTR [rbp-0x1003c]
    25d9:	3d ff ff 00 00       	cmp    eax,0xffff
    25de:	76 19                	jbe    25f9 <matrix_write_csv+0x14c>
    25e0:	48 8b 85 e8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10018]
    25e7:	48 89 c7             	mov    rdi,rax
    25ea:	e8 a1 eb ff ff       	call   1190 <fclose@plt>
    25ef:	b8 ff ff ff ff       	mov    eax,0xffffffff
    25f4:	e9 3b 03 00 00       	jmp    2934 <matrix_write_csv+0x487>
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
    262b:	74 19                	je     2646 <matrix_write_csv+0x199>
    262d:	48 8b 85 e8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10018]
    2634:	48 89 c7             	mov    rdi,rax
    2637:	e8 54 eb ff ff       	call   1190 <fclose@plt>
    263c:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2641:	e9 ee 02 00 00       	jmp    2934 <matrix_write_csv+0x487>
    2646:	48 c7 85 d0 ff fe ff 	mov    QWORD PTR [rbp-0x10030],0x0
    264d:	00 00 00 00 
    2651:	48 c7 85 d8 ff fe ff 	mov    QWORD PTR [rbp-0x10028],0x0
    2658:	00 00 00 00 
    265c:	e9 55 02 00 00       	jmp    28b6 <matrix_write_csv+0x409>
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
    268b:	75 10                	jne    269d <matrix_write_csv+0x1f0>
    268d:	48 8d 05 2d 0b 00 00 	lea    rax,[rip+0xb2d]        # 31c1 <_IO_stdin_used+0x1c1>
    2694:	48 89 85 e0 ff fe ff 	mov    QWORD PTR [rbp-0x10020],rax
    269b:	eb 0e                	jmp    26ab <matrix_write_csv+0x1fe>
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
    26fa:	48 8d 35 c4 0a 00 00 	lea    rsi,[rip+0xac4]        # 31c5 <_IO_stdin_used+0x1c5>
    2701:	66 48 0f 6e c2       	movq   xmm0,rdx
    2706:	48 89 f2             	mov    rdx,rsi
    2709:	48 89 c6             	mov    rsi,rax
    270c:	b8 01 00 00 00       	mov    eax,0x1
    2711:	e8 aa ea ff ff       	call   11c0 <snprintf@plt>
    2716:	89 85 c0 ff fe ff    	mov    DWORD PTR [rbp-0x10040],eax
    271c:	83 bd c0 ff fe ff 00 	cmp    DWORD PTR [rbp-0x10040],0x0
    2723:	79 19                	jns    273e <matrix_write_csv+0x291>
    2725:	48 8b 85 e8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10018]
    272c:	48 89 c7             	mov    rdi,rax
    272f:	e8 5c ea ff ff       	call   1190 <fclose@plt>
    2734:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2739:	e9 f6 01 00 00       	jmp    2934 <matrix_write_csv+0x487>
    273e:	8b 85 c0 ff fe ff    	mov    eax,DWORD PTR [rbp-0x10040]
    2744:	48 63 d0             	movsxd rdx,eax
    2747:	b8 00 00 01 00       	mov    eax,0x10000
    274c:	48 2b 85 d0 ff fe ff 	sub    rax,QWORD PTR [rbp-0x10030]
    2753:	48 39 c2             	cmp    rdx,rax
    2756:	0f 82 e7 00 00 00    	jb     2843 <matrix_write_csv+0x396>
    275c:	48 83 bd d0 ff fe ff 	cmp    QWORD PTR [rbp-0x10030],0x0
    2763:	00 
    2764:	74 44                	je     27aa <matrix_write_csv+0x2fd>
    2766:	48 8b 8d e8 ff fe ff 	mov    rcx,QWORD PTR [rbp-0x10018]
    276d:	48 8b 95 d0 ff fe ff 	mov    rdx,QWORD PTR [rbp-0x10030]
    2774:	48 8d 85 f0 ff fe ff 	lea    rax,[rbp-0x10010]
    277b:	be 01 00 00 00       	mov    esi,0x1
    2780:	48 89 c7             	mov    rdi,rax
    2783:	e8 c8 ea ff ff       	call   1250 <fwrite@plt>
    2788:	48 39 85 d0 ff fe ff 	cmp    QWORD PTR [rbp-0x10030],rax
    278f:	74 19                	je     27aa <matrix_write_csv+0x2fd>
    2791:	48 8b 85 e8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10018]
    2798:	48 89 c7             	mov    rdi,rax
    279b:	e8 f0 e9 ff ff       	call   1190 <fclose@plt>
    27a0:	b8 ff ff ff ff       	mov    eax,0xffffffff
    27a5:	e9 8a 01 00 00       	jmp    2934 <matrix_write_csv+0x487>
    27aa:	48 c7 85 d0 ff fe ff 	mov    QWORD PTR [rbp-0x10030],0x0
    27b1:	00 00 00 00 
    27b5:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    27bc:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    27c0:	48 8b 95 d8 ff fe ff 	mov    rdx,QWORD PTR [rbp-0x10028]
    27c7:	48 c1 e2 02          	shl    rdx,0x2
    27cb:	48 01 d0             	add    rax,rdx
    27ce:	f3 0f 10 00          	movss  xmm0,DWORD PTR [rax]
    27d2:	66 0f ef d2          	pxor   xmm2,xmm2
    27d6:	f3 0f 5a d0          	cvtss2sd xmm2,xmm0
    27da:	66 48 0f 7e d2       	movq   rdx,xmm2
    27df:	48 8b 8d e0 ff fe ff 	mov    rcx,QWORD PTR [rbp-0x10020]
    27e6:	48 8d 35 d8 09 00 00 	lea    rsi,[rip+0x9d8]        # 31c5 <_IO_stdin_used+0x1c5>
    27ed:	48 8d 85 f0 ff fe ff 	lea    rax,[rbp-0x10010]
    27f4:	66 48 0f 6e c2       	movq   xmm0,rdx
    27f9:	48 89 f2             	mov    rdx,rsi
    27fc:	be 00 00 01 00       	mov    esi,0x10000
    2801:	48 89 c7             	mov    rdi,rax
    2804:	b8 01 00 00 00       	mov    eax,0x1
    2809:	e8 b2 e9 ff ff       	call   11c0 <snprintf@plt>
    280e:	89 85 c0 ff fe ff    	mov    DWORD PTR [rbp-0x10040],eax
    2814:	83 bd c0 ff fe ff 00 	cmp    DWORD PTR [rbp-0x10040],0x0
    281b:	78 0d                	js     282a <matrix_write_csv+0x37d>
    281d:	8b 85 c0 ff fe ff    	mov    eax,DWORD PTR [rbp-0x10040]
    2823:	3d ff ff 00 00       	cmp    eax,0xffff
    2828:	76 19                	jbe    2843 <matrix_write_csv+0x396>
    282a:	48 8b 85 e8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10018]
    2831:	48 89 c7             	mov    rdi,rax
    2834:	e8 57 e9 ff ff       	call   1190 <fclose@plt>
    2839:	b8 ff ff ff ff       	mov    eax,0xffffffff
    283e:	e9 f1 00 00 00       	jmp    2934 <matrix_write_csv+0x487>
    2843:	8b 85 c0 ff fe ff    	mov    eax,DWORD PTR [rbp-0x10040]
    2849:	48 98                	cdqe
    284b:	48 01 85 d0 ff fe ff 	add    QWORD PTR [rbp-0x10030],rax
    2852:	48 81 bd d0 ff fe ff 	cmp    QWORD PTR [rbp-0x10030],0x7fff
    2859:	ff 7f 00 00 
    285d:	76 4f                	jbe    28ae <matrix_write_csv+0x401>
    285f:	48 8b 8d e8 ff fe ff 	mov    rcx,QWORD PTR [rbp-0x10018]
    2866:	48 8b 95 d0 ff fe ff 	mov    rdx,QWORD PTR [rbp-0x10030]
    286d:	48 8d 85 f0 ff fe ff 	lea    rax,[rbp-0x10010]
    2874:	be 01 00 00 00       	mov    esi,0x1
    2879:	48 89 c7             	mov    rdi,rax
    287c:	e8 cf e9 ff ff       	call   1250 <fwrite@plt>
    2881:	48 39 85 d0 ff fe ff 	cmp    QWORD PTR [rbp-0x10030],rax
    2888:	74 19                	je     28a3 <matrix_write_csv+0x3f6>
    288a:	48 8b 85 e8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10018]
    2891:	48 89 c7             	mov    rdi,rax
    2894:	e8 f7 e8 ff ff       	call   1190 <fclose@plt>
    2899:	b8 ff ff ff ff       	mov    eax,0xffffffff
    289e:	e9 91 00 00 00       	jmp    2934 <matrix_write_csv+0x487>
    28a3:	48 c7 85 d0 ff fe ff 	mov    QWORD PTR [rbp-0x10030],0x0
    28aa:	00 00 00 00 
    28ae:	48 83 85 d8 ff fe ff 	add    QWORD PTR [rbp-0x10028],0x1
    28b5:	01 
    28b6:	48 8b 85 c8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10038]
    28bd:	48 39 85 d8 ff fe ff 	cmp    QWORD PTR [rbp-0x10028],rax
    28c4:	0f 82 97 fd ff ff    	jb     2661 <matrix_write_csv+0x1b4>
    28ca:	48 83 bd d0 ff fe ff 	cmp    QWORD PTR [rbp-0x10030],0x0
    28d1:	00 
    28d2:	74 41                	je     2915 <matrix_write_csv+0x468>
    28d4:	48 8b 8d e8 ff fe ff 	mov    rcx,QWORD PTR [rbp-0x10018]
    28db:	48 8b 95 d0 ff fe ff 	mov    rdx,QWORD PTR [rbp-0x10030]
    28e2:	48 8d 85 f0 ff fe ff 	lea    rax,[rbp-0x10010]
    28e9:	be 01 00 00 00       	mov    esi,0x1
    28ee:	48 89 c7             	mov    rdi,rax
    28f1:	e8 5a e9 ff ff       	call   1250 <fwrite@plt>
    28f6:	48 39 85 d0 ff fe ff 	cmp    QWORD PTR [rbp-0x10030],rax
    28fd:	74 16                	je     2915 <matrix_write_csv+0x468>
    28ff:	48 8b 85 e8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10018]
    2906:	48 89 c7             	mov    rdi,rax
    2909:	e8 82 e8 ff ff       	call   1190 <fclose@plt>
    290e:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2913:	eb 1f                	jmp    2934 <matrix_write_csv+0x487>
    2915:	48 8b 85 e8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10018]
    291c:	48 89 c7             	mov    rdi,rax
    291f:	e8 6c e8 ff ff       	call   1190 <fclose@plt>
    2924:	85 c0                	test   eax,eax
    2926:	74 07                	je     292f <matrix_write_csv+0x482>
    2928:	b8 ff ff ff ff       	mov    eax,0xffffffff
    292d:	eb 05                	jmp    2934 <matrix_write_csv+0x487>
    292f:	b8 00 00 00 00       	mov    eax,0x0
    2934:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    2938:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    293f:	00 00 
    2941:	74 05                	je     2948 <matrix_write_csv+0x49b>
    2943:	e8 58 e8 ff ff       	call   11a0 <__stack_chk_fail@plt>
    2948:	c9                   	leave
    2949:	c3                   	ret

000000000000294a <matrix_write_bin>:
    294a:	f3 0f 1e fa          	endbr64
    294e:	55                   	push   rbp
    294f:	48 89 e5             	mov    rbp,rsp
    2952:	48 83 ec 70          	sub    rsp,0x70
    2956:	48 89 7d 98          	mov    QWORD PTR [rbp-0x68],rdi
    295a:	48 89 75 90          	mov    QWORD PTR [rbp-0x70],rsi
    295e:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    2965:	00 00 
    2967:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    296b:	31 c0                	xor    eax,eax
    296d:	48 83 7d 98 00       	cmp    QWORD PTR [rbp-0x68],0x0
    2972:	74 14                	je     2988 <matrix_write_bin+0x3e>
    2974:	48 83 7d 90 00       	cmp    QWORD PTR [rbp-0x70],0x0
    2979:	74 0d                	je     2988 <matrix_write_bin+0x3e>
    297b:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    297f:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    2983:	48 85 c0             	test   rax,rax
    2986:	75 0a                	jne    2992 <matrix_write_bin+0x48>
    2988:	b8 ff ff ff ff       	mov    eax,0xffffffff
    298d:	e9 53 01 00 00       	jmp    2ae5 <matrix_write_bin+0x19b>
    2992:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    2996:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
    299a:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    299e:	48 8b 00             	mov    rax,QWORD PTR [rax]
    29a1:	48 8d 55 a8          	lea    rdx,[rbp-0x58]
    29a5:	48 89 ce             	mov    rsi,rcx
    29a8:	48 89 c7             	mov    rdi,rax
    29ab:	e8 e0 f2 ff ff       	call   1c90 <calculate_element_count>
    29b0:	85 c0                	test   eax,eax
    29b2:	74 0a                	je     29be <matrix_write_bin+0x74>
    29b4:	b8 ff ff ff ff       	mov    eax,0xffffffff
    29b9:	e9 27 01 00 00       	jmp    2ae5 <matrix_write_bin+0x19b>
    29be:	48 8d 15 ee 07 00 00 	lea    rdx,[rip+0x7ee]        # 31b3 <_IO_stdin_used+0x1b3>
    29c5:	48 8b 45 98          	mov    rax,QWORD PTR [rbp-0x68]
    29c9:	48 89 d6             	mov    rsi,rdx
    29cc:	48 89 c7             	mov    rdi,rax
    29cf:	e8 6c e8 ff ff       	call   1240 <fopen@plt>
    29d4:	48 89 45 b8          	mov    QWORD PTR [rbp-0x48],rax
    29d8:	48 83 7d b8 00       	cmp    QWORD PTR [rbp-0x48],0x0
    29dd:	75 0a                	jne    29e9 <matrix_write_bin+0x9f>
    29df:	b8 ff ff ff ff       	mov    eax,0xffffffff
    29e4:	e9 fc 00 00 00       	jmp    2ae5 <matrix_write_bin+0x19b>
    29e9:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    29ed:	48 8b 00             	mov    rax,QWORD PTR [rax]
    29f0:	48 89 45 e0          	mov    QWORD PTR [rbp-0x20],rax
    29f4:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    29f8:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
    29fc:	48 89 45 e8          	mov    QWORD PTR [rbp-0x18],rax
    2a00:	48 8b 55 b8          	mov    rdx,QWORD PTR [rbp-0x48]
    2a04:	48 8d 45 e0          	lea    rax,[rbp-0x20]
    2a08:	48 89 d1             	mov    rcx,rdx
    2a0b:	ba 02 00 00 00       	mov    edx,0x2
    2a10:	be 08 00 00 00       	mov    esi,0x8
    2a15:	48 89 c7             	mov    rdi,rax
    2a18:	e8 33 e8 ff ff       	call   1250 <fwrite@plt>
    2a1d:	48 83 f8 02          	cmp    rax,0x2
    2a21:	74 16                	je     2a39 <matrix_write_bin+0xef>
    2a23:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
    2a27:	48 89 c7             	mov    rdi,rax
    2a2a:	e8 61 e7 ff ff       	call   1190 <fclose@plt>
    2a2f:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2a34:	e9 ac 00 00 00       	jmp    2ae5 <matrix_write_bin+0x19b>
    2a39:	48 c7 45 c0 00 40 00 	mov    QWORD PTR [rbp-0x40],0x4000
    2a40:	00 
    2a41:	48 c7 45 b0 00 00 00 	mov    QWORD PTR [rbp-0x50],0x0
    2a48:	00 
    2a49:	eb 74                	jmp    2abf <matrix_write_bin+0x175>
    2a4b:	48 8b 45 a8          	mov    rax,QWORD PTR [rbp-0x58]
    2a4f:	48 2b 45 b0          	sub    rax,QWORD PTR [rbp-0x50]
    2a53:	48 89 45 c8          	mov    QWORD PTR [rbp-0x38],rax
    2a57:	48 8b 55 c0          	mov    rdx,QWORD PTR [rbp-0x40]
    2a5b:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
    2a5f:	48 39 c2             	cmp    rdx,rax
    2a62:	48 0f 46 c2          	cmovbe rax,rdx
    2a66:	48 89 45 d0          	mov    QWORD PTR [rbp-0x30],rax
    2a6a:	48 8b 45 90          	mov    rax,QWORD PTR [rbp-0x70]
    2a6e:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    2a72:	48 8b 55 b0          	mov    rdx,QWORD PTR [rbp-0x50]
    2a76:	48 c1 e2 02          	shl    rdx,0x2
    2a7a:	48 8d 3c 10          	lea    rdi,[rax+rdx*1]
    2a7e:	48 8b 55 b8          	mov    rdx,QWORD PTR [rbp-0x48]
    2a82:	48 8b 45 d0          	mov    rax,QWORD PTR [rbp-0x30]
    2a86:	48 89 d1             	mov    rcx,rdx
    2a89:	48 89 c2             	mov    rdx,rax
    2a8c:	be 04 00 00 00       	mov    esi,0x4
    2a91:	e8 ba e7 ff ff       	call   1250 <fwrite@plt>
    2a96:	48 89 45 d8          	mov    QWORD PTR [rbp-0x28],rax
    2a9a:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    2a9e:	48 3b 45 d0          	cmp    rax,QWORD PTR [rbp-0x30]
    2aa2:	74 13                	je     2ab7 <matrix_write_bin+0x16d>
    2aa4:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
    2aa8:	48 89 c7             	mov    rdi,rax
    2aab:	e8 e0 e6 ff ff       	call   1190 <fclose@plt>
    2ab0:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2ab5:	eb 2e                	jmp    2ae5 <matrix_write_bin+0x19b>
    2ab7:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    2abb:	48 01 45 b0          	add    QWORD PTR [rbp-0x50],rax
    2abf:	48 8b 45 a8          	mov    rax,QWORD PTR [rbp-0x58]
    2ac3:	48 39 45 b0          	cmp    QWORD PTR [rbp-0x50],rax
    2ac7:	72 82                	jb     2a4b <matrix_write_bin+0x101>
    2ac9:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
    2acd:	48 89 c7             	mov    rdi,rax
    2ad0:	e8 bb e6 ff ff       	call   1190 <fclose@plt>
    2ad5:	85 c0                	test   eax,eax
    2ad7:	74 07                	je     2ae0 <matrix_write_bin+0x196>
    2ad9:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2ade:	eb 05                	jmp    2ae5 <matrix_write_bin+0x19b>
    2ae0:	b8 00 00 00 00       	mov    eax,0x0
    2ae5:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    2ae9:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    2af0:	00 00 
    2af2:	74 05                	je     2af9 <matrix_write_bin+0x1af>
    2af4:	e8 a7 e6 ff ff       	call   11a0 <__stack_chk_fail@plt>
    2af9:	c9                   	leave
    2afa:	c3                   	ret

0000000000002afb <matrix_read_bin>:
    2afb:	f3 0f 1e fa          	endbr64
    2aff:	55                   	push   rbp
    2b00:	48 89 e5             	mov    rbp,rsp
    2b03:	48 83 c4 80          	add    rsp,0xffffffffffffff80
    2b07:	48 89 7d 88          	mov    QWORD PTR [rbp-0x78],rdi
    2b0b:	48 89 75 80          	mov    QWORD PTR [rbp-0x80],rsi
    2b0f:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    2b16:	00 00 
    2b18:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    2b1c:	31 c0                	xor    eax,eax
    2b1e:	48 83 7d 88 00       	cmp    QWORD PTR [rbp-0x78],0x0
    2b23:	74 14                	je     2b39 <matrix_read_bin+0x3e>
    2b25:	48 83 7d 80 00       	cmp    QWORD PTR [rbp-0x80],0x0
    2b2a:	74 0d                	je     2b39 <matrix_read_bin+0x3e>
    2b2c:	48 8b 45 80          	mov    rax,QWORD PTR [rbp-0x80]
    2b30:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    2b34:	48 85 c0             	test   rax,rax
    2b37:	75 0a                	jne    2b43 <matrix_read_bin+0x48>
    2b39:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2b3e:	e9 ac 01 00 00       	jmp    2cef <matrix_read_bin+0x1f4>
    2b43:	48 8d 15 66 06 00 00 	lea    rdx,[rip+0x666]        # 31b0 <_IO_stdin_used+0x1b0>
    2b4a:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
    2b4e:	48 89 d6             	mov    rsi,rdx
    2b51:	48 89 c7             	mov    rdi,rax
    2b54:	e8 e7 e6 ff ff       	call   1240 <fopen@plt>
    2b59:	48 89 45 a8          	mov    QWORD PTR [rbp-0x58],rax
    2b5d:	48 83 7d a8 00       	cmp    QWORD PTR [rbp-0x58],0x0
    2b62:	75 0a                	jne    2b6e <matrix_read_bin+0x73>
    2b64:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2b69:	e9 81 01 00 00       	jmp    2cef <matrix_read_bin+0x1f4>
    2b6e:	48 8b 55 a8          	mov    rdx,QWORD PTR [rbp-0x58]
    2b72:	48 8d 45 e0          	lea    rax,[rbp-0x20]
    2b76:	48 89 d1             	mov    rcx,rdx
    2b79:	ba 02 00 00 00       	mov    edx,0x2
    2b7e:	be 08 00 00 00       	mov    esi,0x8
    2b83:	48 89 c7             	mov    rdi,rax
    2b86:	e8 e5 e5 ff ff       	call   1170 <fread@plt>
    2b8b:	48 83 f8 02          	cmp    rax,0x2
    2b8f:	74 16                	je     2ba7 <matrix_read_bin+0xac>
    2b91:	48 8b 45 a8          	mov    rax,QWORD PTR [rbp-0x58]
    2b95:	48 89 c7             	mov    rdi,rax
    2b98:	e8 f3 e5 ff ff       	call   1190 <fclose@plt>
    2b9d:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2ba2:	e9 48 01 00 00       	jmp    2cef <matrix_read_bin+0x1f4>
    2ba7:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
    2bab:	48 89 45 b0          	mov    QWORD PTR [rbp-0x50],rax
    2baf:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
    2bb3:	48 89 45 b8          	mov    QWORD PTR [rbp-0x48],rax
    2bb7:	48 8d 55 98          	lea    rdx,[rbp-0x68]
    2bbb:	48 8b 4d b8          	mov    rcx,QWORD PTR [rbp-0x48]
    2bbf:	48 8b 45 b0          	mov    rax,QWORD PTR [rbp-0x50]
    2bc3:	48 89 ce             	mov    rsi,rcx
    2bc6:	48 89 c7             	mov    rdi,rax
    2bc9:	e8 c2 f0 ff ff       	call   1c90 <calculate_element_count>
    2bce:	85 c0                	test   eax,eax
    2bd0:	74 16                	je     2be8 <matrix_read_bin+0xed>
    2bd2:	48 8b 45 a8          	mov    rax,QWORD PTR [rbp-0x58]
    2bd6:	48 89 c7             	mov    rdi,rax
    2bd9:	e8 b2 e5 ff ff       	call   1190 <fclose@plt>
    2bde:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2be3:	e9 07 01 00 00       	jmp    2cef <matrix_read_bin+0x1f4>
    2be8:	48 8b 45 80          	mov    rax,QWORD PTR [rbp-0x80]
    2bec:	48 8b 00             	mov    rax,QWORD PTR [rax]
    2bef:	48 39 45 b0          	cmp    QWORD PTR [rbp-0x50],rax
    2bf3:	75 0e                	jne    2c03 <matrix_read_bin+0x108>
    2bf5:	48 8b 45 80          	mov    rax,QWORD PTR [rbp-0x80]
    2bf9:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
    2bfd:	48 39 45 b8          	cmp    QWORD PTR [rbp-0x48],rax
    2c01:	74 16                	je     2c19 <matrix_read_bin+0x11e>
    2c03:	48 8b 45 a8          	mov    rax,QWORD PTR [rbp-0x58]
    2c07:	48 89 c7             	mov    rdi,rax
    2c0a:	e8 81 e5 ff ff       	call   1190 <fclose@plt>
    2c0f:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2c14:	e9 d6 00 00 00       	jmp    2cef <matrix_read_bin+0x1f4>
    2c19:	48 c7 45 c0 00 40 00 	mov    QWORD PTR [rbp-0x40],0x4000
    2c20:	00 
    2c21:	48 c7 45 a0 00 00 00 	mov    QWORD PTR [rbp-0x60],0x0
    2c28:	00 
    2c29:	eb 74                	jmp    2c9f <matrix_read_bin+0x1a4>
    2c2b:	48 8b 45 98          	mov    rax,QWORD PTR [rbp-0x68]
    2c2f:	48 2b 45 a0          	sub    rax,QWORD PTR [rbp-0x60]
    2c33:	48 89 45 c8          	mov    QWORD PTR [rbp-0x38],rax
    2c37:	48 8b 55 c0          	mov    rdx,QWORD PTR [rbp-0x40]
    2c3b:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
    2c3f:	48 39 c2             	cmp    rdx,rax
    2c42:	48 0f 46 c2          	cmovbe rax,rdx
    2c46:	48 89 45 d0          	mov    QWORD PTR [rbp-0x30],rax
    2c4a:	48 8b 45 80          	mov    rax,QWORD PTR [rbp-0x80]
    2c4e:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
    2c52:	48 8b 55 a0          	mov    rdx,QWORD PTR [rbp-0x60]
    2c56:	48 c1 e2 02          	shl    rdx,0x2
    2c5a:	48 8d 3c 10          	lea    rdi,[rax+rdx*1]
    2c5e:	48 8b 55 a8          	mov    rdx,QWORD PTR [rbp-0x58]
    2c62:	48 8b 45 d0          	mov    rax,QWORD PTR [rbp-0x30]
    2c66:	48 89 d1             	mov    rcx,rdx
    2c69:	48 89 c2             	mov    rdx,rax
    2c6c:	be 04 00 00 00       	mov    esi,0x4
    2c71:	e8 fa e4 ff ff       	call   1170 <fread@plt>
    2c76:	48 89 45 d8          	mov    QWORD PTR [rbp-0x28],rax
    2c7a:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    2c7e:	48 3b 45 d0          	cmp    rax,QWORD PTR [rbp-0x30]
    2c82:	74 13                	je     2c97 <matrix_read_bin+0x19c>
    2c84:	48 8b 45 a8          	mov    rax,QWORD PTR [rbp-0x58]
    2c88:	48 89 c7             	mov    rdi,rax
    2c8b:	e8 00 e5 ff ff       	call   1190 <fclose@plt>
    2c90:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2c95:	eb 58                	jmp    2cef <matrix_read_bin+0x1f4>
    2c97:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
    2c9b:	48 01 45 a0          	add    QWORD PTR [rbp-0x60],rax
    2c9f:	48 8b 45 98          	mov    rax,QWORD PTR [rbp-0x68]
    2ca3:	48 39 45 a0          	cmp    QWORD PTR [rbp-0x60],rax
    2ca7:	72 82                	jb     2c2b <matrix_read_bin+0x130>
    2ca9:	48 8b 55 a8          	mov    rdx,QWORD PTR [rbp-0x58]
    2cad:	48 8d 45 97          	lea    rax,[rbp-0x69]
    2cb1:	48 89 d1             	mov    rcx,rdx
    2cb4:	ba 01 00 00 00       	mov    edx,0x1
    2cb9:	be 01 00 00 00       	mov    esi,0x1
    2cbe:	48 89 c7             	mov    rdi,rax
    2cc1:	e8 aa e4 ff ff       	call   1170 <fread@plt>
    2cc6:	48 85 c0             	test   rax,rax
    2cc9:	74 13                	je     2cde <matrix_read_bin+0x1e3>
    2ccb:	48 8b 45 a8          	mov    rax,QWORD PTR [rbp-0x58]
    2ccf:	48 89 c7             	mov    rdi,rax
    2cd2:	e8 b9 e4 ff ff       	call   1190 <fclose@plt>
    2cd7:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2cdc:	eb 11                	jmp    2cef <matrix_read_bin+0x1f4>
    2cde:	48 8b 45 a8          	mov    rax,QWORD PTR [rbp-0x58]
    2ce2:	48 89 c7             	mov    rdi,rax
    2ce5:	e8 a6 e4 ff ff       	call   1190 <fclose@plt>
    2cea:	b8 00 00 00 00       	mov    eax,0x0
    2cef:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    2cf3:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    2cfa:	00 00 
    2cfc:	74 05                	je     2d03 <matrix_read_bin+0x208>
    2cfe:	e8 9d e4 ff ff       	call   11a0 <__stack_chk_fail@plt>
    2d03:	c9                   	leave
    2d04:	c3                   	ret

0000000000002d05 <matrix_validate_bin>:
    2d05:	f3 0f 1e fa          	endbr64
    2d09:	55                   	push   rbp
    2d0a:	48 89 e5             	mov    rbp,rsp
    2d0d:	4c 8d 9c 24 00 00 ff 	lea    r11,[rsp-0x10000]
    2d14:	ff 
    2d15:	48 81 ec 00 10 00 00 	sub    rsp,0x1000
    2d1c:	48 83 0c 24 00       	or     QWORD PTR [rsp],0x0
    2d21:	4c 39 dc             	cmp    rsp,r11
    2d24:	75 ef                	jne    2d15 <matrix_validate_bin+0x10>
    2d26:	48 83 c4 80          	add    rsp,0xffffffffffffff80
    2d2a:	48 89 bd 88 ff fe ff 	mov    QWORD PTR [rbp-0x10078],rdi
    2d31:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    2d38:	00 00 
    2d3a:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
    2d3e:	31 c0                	xor    eax,eax
    2d40:	48 83 bd 88 ff fe ff 	cmp    QWORD PTR [rbp-0x10078],0x0
    2d47:	00 
    2d48:	75 0a                	jne    2d54 <matrix_validate_bin+0x4f>
    2d4a:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2d4f:	e9 d1 01 00 00       	jmp    2f25 <matrix_validate_bin+0x220>
    2d54:	48 8d 15 55 04 00 00 	lea    rdx,[rip+0x455]        # 31b0 <_IO_stdin_used+0x1b0>
    2d5b:	48 8b 85 88 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10078]
    2d62:	48 89 d6             	mov    rsi,rdx
    2d65:	48 89 c7             	mov    rdi,rax
    2d68:	e8 d3 e4 ff ff       	call   1240 <fopen@plt>
    2d6d:	48 89 85 b0 ff fe ff 	mov    QWORD PTR [rbp-0x10050],rax
    2d74:	48 83 bd b0 ff fe ff 	cmp    QWORD PTR [rbp-0x10050],0x0
    2d7b:	00 
    2d7c:	75 0a                	jne    2d88 <matrix_validate_bin+0x83>
    2d7e:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2d83:	e9 9d 01 00 00       	jmp    2f25 <matrix_validate_bin+0x220>
    2d88:	48 8b 95 b0 ff fe ff 	mov    rdx,QWORD PTR [rbp-0x10050]
    2d8f:	48 8d 85 e0 ff fe ff 	lea    rax,[rbp-0x10020]
    2d96:	48 89 d1             	mov    rcx,rdx
    2d99:	ba 02 00 00 00       	mov    edx,0x2
    2d9e:	be 08 00 00 00       	mov    esi,0x8
    2da3:	48 89 c7             	mov    rdi,rax
    2da6:	e8 c5 e3 ff ff       	call   1170 <fread@plt>
    2dab:	48 83 f8 02          	cmp    rax,0x2
    2daf:	74 19                	je     2dca <matrix_validate_bin+0xc5>
    2db1:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    2db8:	48 89 c7             	mov    rdi,rax
    2dbb:	e8 d0 e3 ff ff       	call   1190 <fclose@plt>
    2dc0:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2dc5:	e9 5b 01 00 00       	jmp    2f25 <matrix_validate_bin+0x220>
    2dca:	48 8b 85 e0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10020]
    2dd1:	48 89 85 b8 ff fe ff 	mov    QWORD PTR [rbp-0x10048],rax
    2dd8:	48 8b 85 e8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10018]
    2ddf:	48 89 85 c0 ff fe ff 	mov    QWORD PTR [rbp-0x10040],rax
    2de6:	48 8d 95 a0 ff fe ff 	lea    rdx,[rbp-0x10060]
    2ded:	48 8b 8d c0 ff fe ff 	mov    rcx,QWORD PTR [rbp-0x10040]
    2df4:	48 8b 85 b8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10048]
    2dfb:	48 89 ce             	mov    rsi,rcx
    2dfe:	48 89 c7             	mov    rdi,rax
    2e01:	e8 8a ee ff ff       	call   1c90 <calculate_element_count>
    2e06:	85 c0                	test   eax,eax
    2e08:	74 19                	je     2e23 <matrix_validate_bin+0x11e>
    2e0a:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    2e11:	48 89 c7             	mov    rdi,rax
    2e14:	e8 77 e3 ff ff       	call   1190 <fclose@plt>
    2e19:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2e1e:	e9 02 01 00 00       	jmp    2f25 <matrix_validate_bin+0x220>
    2e23:	48 c7 85 a8 ff fe ff 	mov    QWORD PTR [rbp-0x10058],0x0
    2e2a:	00 00 00 00 
    2e2e:	e9 8c 00 00 00       	jmp    2ebf <matrix_validate_bin+0x1ba>
    2e33:	48 8b 85 a0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10060]
    2e3a:	48 2b 85 a8 ff fe ff 	sub    rax,QWORD PTR [rbp-0x10058]
    2e41:	48 89 85 c8 ff fe ff 	mov    QWORD PTR [rbp-0x10038],rax
    2e48:	48 8b 85 c8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10038]
    2e4f:	ba 00 40 00 00       	mov    edx,0x4000
    2e54:	48 39 d0             	cmp    rax,rdx
    2e57:	48 0f 47 c2          	cmova  rax,rdx
    2e5b:	48 89 85 d0 ff fe ff 	mov    QWORD PTR [rbp-0x10030],rax
    2e62:	48 8b 8d b0 ff fe ff 	mov    rcx,QWORD PTR [rbp-0x10050]
    2e69:	48 8b 95 d0 ff fe ff 	mov    rdx,QWORD PTR [rbp-0x10030]
    2e70:	48 8d 85 f0 ff fe ff 	lea    rax,[rbp-0x10010]
    2e77:	be 04 00 00 00       	mov    esi,0x4
    2e7c:	48 89 c7             	mov    rdi,rax
    2e7f:	e8 ec e2 ff ff       	call   1170 <fread@plt>
    2e84:	48 89 85 d8 ff fe ff 	mov    QWORD PTR [rbp-0x10028],rax
    2e8b:	48 8b 85 d8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10028]
    2e92:	48 3b 85 d0 ff fe ff 	cmp    rax,QWORD PTR [rbp-0x10030]
    2e99:	74 16                	je     2eb1 <matrix_validate_bin+0x1ac>
    2e9b:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    2ea2:	48 89 c7             	mov    rdi,rax
    2ea5:	e8 e6 e2 ff ff       	call   1190 <fclose@plt>
    2eaa:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2eaf:	eb 74                	jmp    2f25 <matrix_validate_bin+0x220>
    2eb1:	48 8b 85 d8 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10028]
    2eb8:	48 01 85 a8 ff fe ff 	add    QWORD PTR [rbp-0x10058],rax
    2ebf:	48 8b 85 a0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10060]
    2ec6:	48 39 85 a8 ff fe ff 	cmp    QWORD PTR [rbp-0x10058],rax
    2ecd:	0f 82 60 ff ff ff    	jb     2e33 <matrix_validate_bin+0x12e>
    2ed3:	48 8b 95 b0 ff fe ff 	mov    rdx,QWORD PTR [rbp-0x10050]
    2eda:	48 8d 85 9f ff fe ff 	lea    rax,[rbp-0x10061]
    2ee1:	48 89 d1             	mov    rcx,rdx
    2ee4:	ba 01 00 00 00       	mov    edx,0x1
    2ee9:	be 01 00 00 00       	mov    esi,0x1
    2eee:	48 89 c7             	mov    rdi,rax
    2ef1:	e8 7a e2 ff ff       	call   1170 <fread@plt>
    2ef6:	48 85 c0             	test   rax,rax
    2ef9:	74 16                	je     2f11 <matrix_validate_bin+0x20c>
    2efb:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    2f02:	48 89 c7             	mov    rdi,rax
    2f05:	e8 86 e2 ff ff       	call   1190 <fclose@plt>
    2f0a:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2f0f:	eb 14                	jmp    2f25 <matrix_validate_bin+0x220>
    2f11:	48 8b 85 b0 ff fe ff 	mov    rax,QWORD PTR [rbp-0x10050]
    2f18:	48 89 c7             	mov    rdi,rax
    2f1b:	e8 70 e2 ff ff       	call   1190 <fclose@plt>
    2f20:	b8 00 00 00 00       	mov    eax,0x0
    2f25:	48 8b 55 f8          	mov    rdx,QWORD PTR [rbp-0x8]
    2f29:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    2f30:	00 00 
    2f32:	74 05                	je     2f39 <matrix_validate_bin+0x234>
    2f34:	e8 67 e2 ff ff       	call   11a0 <__stack_chk_fail@plt>
    2f39:	c9                   	leave
    2f3a:	c3                   	ret

Disassembly of section .fini:

0000000000002f3c <_fini>:
    2f3c:	f3 0f 1e fa          	endbr64
    2f40:	48 83 ec 08          	sub    rsp,0x8
    2f44:	48 83 c4 08          	add    rsp,0x8
    2f48:	c3                   	ret
