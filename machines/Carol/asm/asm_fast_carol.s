
matmul_fast:     file format elf64-x86-64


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
    1020:	ff 35 12 3f 00 00    	push   QWORD PTR [rip+0x3f12]        # 4f38 <_GLOBAL_OFFSET_TABLE_+0x8>
    1026:	ff 25 14 3f 00 00    	jmp    QWORD PTR [rip+0x3f14]        # 4f40 <_GLOBAL_OFFSET_TABLE_+0x10>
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
    1140:	f3 0f 1e fa          	endbr64
    1144:	68 11 00 00 00       	push   0x11
    1149:	e9 d2 fe ff ff       	jmp    1020 <_init+0x20>
    114e:	66 90                	xchg   ax,ax

Disassembly of section .plt.got:

0000000000001150 <__cxa_finalize@plt>:
    1150:	f3 0f 1e fa          	endbr64
    1154:	ff 25 9e 3e 00 00    	jmp    QWORD PTR [rip+0x3e9e]        # 4ff8 <__cxa_finalize@GLIBC_2.2.5>
    115a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

Disassembly of section .plt.sec:

0000000000001160 <__snprintf_chk@plt>:
    1160:	f3 0f 1e fa          	endbr64
    1164:	ff 25 de 3d 00 00    	jmp    QWORD PTR [rip+0x3dde]        # 4f48 <__snprintf_chk@GLIBC_2.3.4>
    116a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001170 <free@plt>:
    1170:	f3 0f 1e fa          	endbr64
    1174:	ff 25 d6 3d 00 00    	jmp    QWORD PTR [rip+0x3dd6]        # 4f50 <free@GLIBC_2.2.5>
    117a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001180 <__errno_location@plt>:
    1180:	f3 0f 1e fa          	endbr64
    1184:	ff 25 ce 3d 00 00    	jmp    QWORD PTR [rip+0x3dce]        # 4f58 <__errno_location@GLIBC_2.2.5>
    118a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001190 <fread@plt>:
    1190:	f3 0f 1e fa          	endbr64
    1194:	ff 25 c6 3d 00 00    	jmp    QWORD PTR [rip+0x3dc6]        # 4f60 <fread@GLIBC_2.2.5>
    119a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000011a0 <clock_gettime@plt>:
    11a0:	f3 0f 1e fa          	endbr64
    11a4:	ff 25 be 3d 00 00    	jmp    QWORD PTR [rip+0x3dbe]        # 4f68 <clock_gettime@GLIBC_2.17>
    11aa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000011b0 <fclose@plt>:
    11b0:	f3 0f 1e fa          	endbr64
    11b4:	ff 25 b6 3d 00 00    	jmp    QWORD PTR [rip+0x3db6]        # 4f70 <fclose@GLIBC_2.2.5>
    11ba:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000011c0 <strlen@plt>:
    11c0:	f3 0f 1e fa          	endbr64
    11c4:	ff 25 ae 3d 00 00    	jmp    QWORD PTR [rip+0x3dae]        # 4f78 <strlen@GLIBC_2.2.5>
    11ca:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000011d0 <__stack_chk_fail@plt>:
    11d0:	f3 0f 1e fa          	endbr64
    11d4:	ff 25 a6 3d 00 00    	jmp    QWORD PTR [rip+0x3da6]        # 4f80 <__stack_chk_fail@GLIBC_2.4>
    11da:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000011e0 <strtof@plt>:
    11e0:	f3 0f 1e fa          	endbr64
    11e4:	ff 25 9e 3d 00 00    	jmp    QWORD PTR [rip+0x3d9e]        # 4f88 <strtof@GLIBC_2.2.5>
    11ea:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000011f0 <memset@plt>:
    11f0:	f3 0f 1e fa          	endbr64
    11f4:	ff 25 96 3d 00 00    	jmp    QWORD PTR [rip+0x3d96]        # 4f90 <memset@GLIBC_2.2.5>
    11fa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001200 <fgetc@plt>:
    1200:	f3 0f 1e fa          	endbr64
    1204:	ff 25 8e 3d 00 00    	jmp    QWORD PTR [rip+0x3d8e]        # 4f98 <fgetc@GLIBC_2.2.5>
    120a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001210 <fgets@plt>:
    1210:	f3 0f 1e fa          	endbr64
    1214:	ff 25 86 3d 00 00    	jmp    QWORD PTR [rip+0x3d86]        # 4fa0 <fgets@GLIBC_2.2.5>
    121a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001220 <strtoull@plt>:
    1220:	f3 0f 1e fa          	endbr64
    1224:	ff 25 7e 3d 00 00    	jmp    QWORD PTR [rip+0x3d7e]        # 4fa8 <strtoull@GLIBC_2.2.5>
    122a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001230 <malloc@plt>:
    1230:	f3 0f 1e fa          	endbr64
    1234:	ff 25 76 3d 00 00    	jmp    QWORD PTR [rip+0x3d76]        # 4fb0 <malloc@GLIBC_2.2.5>
    123a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001240 <__printf_chk@plt>:
    1240:	f3 0f 1e fa          	endbr64
    1244:	ff 25 6e 3d 00 00    	jmp    QWORD PTR [rip+0x3d6e]        # 4fb8 <__printf_chk@GLIBC_2.3.4>
    124a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001250 <fopen@plt>:
    1250:	f3 0f 1e fa          	endbr64
    1254:	ff 25 66 3d 00 00    	jmp    QWORD PTR [rip+0x3d66]        # 4fc0 <fopen@GLIBC_2.2.5>
    125a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001260 <fwrite@plt>:
    1260:	f3 0f 1e fa          	endbr64
    1264:	ff 25 5e 3d 00 00    	jmp    QWORD PTR [rip+0x3d5e]        # 4fc8 <fwrite@GLIBC_2.2.5>
    126a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001270 <__fprintf_chk@plt>:
    1270:	f3 0f 1e fa          	endbr64
    1274:	ff 25 56 3d 00 00    	jmp    QWORD PTR [rip+0x3d56]        # 4fd0 <__fprintf_chk@GLIBC_2.3.4>
    127a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

Disassembly of section .text:

0000000000001280 <main>:
    1280:	f3 0f 1e fa          	endbr64
    1284:	4c 8d 54 24 08       	lea    r10,[rsp+0x8]
    1289:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
    128d:	41 ff 72 f8          	push   QWORD PTR [r10-0x8]
    1291:	55                   	push   rbp
    1292:	48 89 e5             	mov    rbp,rsp
    1295:	41 57                	push   r15
    1297:	41 56                	push   r14
    1299:	41 55                	push   r13
    129b:	41 54                	push   r12
    129d:	41 52                	push   r10
    129f:	53                   	push   rbx
    12a0:	48 81 ec c0 00 00 00 	sub    rsp,0xc0
    12a7:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    12ae:	00 00 
    12b0:	48 89 45 c8          	mov    QWORD PTR [rbp-0x38],rax
    12b4:	31 c0                	xor    eax,eax
    12b6:	83 ff 04             	cmp    edi,0x4
    12b9:	74 4b                	je     1306 <main+0x86>
    12bb:	48 8b 0e             	mov    rcx,QWORD PTR [rsi]
    12be:	48 8b 3d 5b 3d 00 00 	mov    rdi,QWORD PTR [rip+0x3d5b]        # 5020 <stderr@GLIBC_2.2.5>
    12c5:	48 8d 15 3c 1d 00 00 	lea    rdx,[rip+0x1d3c]        # 3008 <_IO_stdin_used+0x8>
    12cc:	be 02 00 00 00       	mov    esi,0x2
    12d1:	e8 9a ff ff ff       	call   1270 <__fprintf_chk@plt>
    12d6:	41 bc 01 00 00 00    	mov    r12d,0x1
    12dc:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
    12e0:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    12e7:	00 00 
    12e9:	0f 85 d1 09 00 00    	jne    1cc0 <main+0xa40>
    12ef:	48 8d 65 d0          	lea    rsp,[rbp-0x30]
    12f3:	44 89 e0             	mov    eax,r12d
    12f6:	5b                   	pop    rbx
    12f7:	59                   	pop    rcx
    12f8:	41 5c                	pop    r12
    12fa:	41 5d                	pop    r13
    12fc:	41 5e                	pop    r14
    12fe:	41 5f                	pop    r15
    1300:	5d                   	pop    rbp
    1301:	48 8d 61 f8          	lea    rsp,[rcx-0x8]
    1305:	c3                   	ret
    1306:	48 8b 46 18          	mov    rax,QWORD PTR [rsi+0x18]
    130a:	48 8b 5e 08          	mov    rbx,QWORD PTR [rsi+0x8]
    130e:	bf 01 00 00 00       	mov    edi,0x1
    1313:	4c 8b 7e 10          	mov    r15,QWORD PTR [rsi+0x10]
    1317:	48 8d 75 90          	lea    rsi,[rbp-0x70]
    131b:	48 89 b5 70 ff ff ff 	mov    QWORD PTR [rbp-0x90],rsi
    1322:	48 89 85 68 ff ff ff 	mov    QWORD PTR [rbp-0x98],rax
    1329:	e8 72 fe ff ff       	call   11a0 <clock_gettime@plt>
    132e:	48 8b 55 90          	mov    rdx,QWORD PTR [rbp-0x70]
    1332:	48 8b 4d 98          	mov    rcx,QWORD PTR [rbp-0x68]
    1336:	48 89 df             	mov    rdi,rbx
    1339:	48 8d 35 52 1e 00 00 	lea    rsi,[rip+0x1e52]        # 3192 <_IO_stdin_used+0x192>
    1340:	48 89 95 60 ff ff ff 	mov    QWORD PTR [rbp-0xa0],rdx
    1347:	48 89 8d 58 ff ff ff 	mov    QWORD PTR [rbp-0xa8],rcx
    134e:	e8 fd fe ff ff       	call   1250 <fopen@plt>
    1353:	48 85 c0             	test   rax,rax
    1356:	49 89 c4             	mov    r12,rax
    1359:	0f 84 3f 09 00 00    	je     1c9e <main+0xa1e>
    135f:	48 8d 35 2c 1e 00 00 	lea    rsi,[rip+0x1e2c]        # 3192 <_IO_stdin_used+0x192>
    1366:	4c 89 ff             	mov    rdi,r15
    1369:	e8 e2 fe ff ff       	call   1250 <fopen@plt>
    136e:	48 85 c0             	test   rax,rax
    1371:	49 89 c5             	mov    r13,rax
    1374:	0f 84 4b 09 00 00    	je     1cc5 <main+0xa45>
    137a:	4c 89 e1             	mov    rcx,r12
    137d:	48 8d 7d a0          	lea    rdi,[rbp-0x60]
    1381:	ba 02 00 00 00       	mov    edx,0x2
    1386:	be 08 00 00 00       	mov    esi,0x8
    138b:	e8 00 fe ff ff       	call   1190 <fread@plt>
    1390:	48 89 d9             	mov    rcx,rbx
    1393:	48 83 f8 02          	cmp    rax,0x2
    1397:	75 6d                	jne    1406 <main+0x186>
    1399:	48 8d 7d b0          	lea    rdi,[rbp-0x50]
    139d:	4c 89 e9             	mov    rcx,r13
    13a0:	ba 02 00 00 00       	mov    edx,0x2
    13a5:	be 08 00 00 00       	mov    esi,0x8
    13aa:	e8 e1 fd ff ff       	call   1190 <fread@plt>
    13af:	48 83 f8 02          	cmp    rax,0x2
    13b3:	75 4e                	jne    1403 <main+0x183>
    13b5:	4c 89 e7             	mov    rdi,r12
    13b8:	e8 f3 fd ff ff       	call   11b0 <fclose@plt>
    13bd:	4c 89 ef             	mov    rdi,r13
    13c0:	e8 eb fd ff ff       	call   11b0 <fclose@plt>
    13c5:	4c 8b 65 a8          	mov    r12,QWORD PTR [rbp-0x58]
    13c9:	4c 8b 4d b0          	mov    r9,QWORD PTR [rbp-0x50]
    13cd:	4c 8b 6d a0          	mov    r13,QWORD PTR [rbp-0x60]
    13d1:	48 8b 7d b8          	mov    rdi,QWORD PTR [rbp-0x48]
    13d5:	4d 39 cc             	cmp    r12,r9
    13d8:	74 5b                	je     1435 <main+0x1b5>
    13da:	50                   	push   rax
    13db:	4c 89 e9             	mov    rcx,r13
    13de:	48 8d 15 ab 1c 00 00 	lea    rdx,[rip+0x1cab]        # 3090 <_IO_stdin_used+0x90>
    13e5:	4d 89 e0             	mov    r8,r12
    13e8:	57                   	push   rdi
    13e9:	48 8b 3d 30 3c 00 00 	mov    rdi,QWORD PTR [rip+0x3c30]        # 5020 <stderr@GLIBC_2.2.5>
    13f0:	be 02 00 00 00       	mov    esi,0x2
    13f5:	31 c0                	xor    eax,eax
    13f7:	e8 74 fe ff ff       	call   1270 <__fprintf_chk@plt>
    13fc:	5a                   	pop    rdx
    13fd:	59                   	pop    rcx
    13fe:	e9 d3 fe ff ff       	jmp    12d6 <main+0x56>
    1403:	4c 89 f9             	mov    rcx,r15
    1406:	48 8b 3d 13 3c 00 00 	mov    rdi,QWORD PTR [rip+0x3c13]        # 5020 <stderr@GLIBC_2.2.5>
    140d:	48 8d 15 5c 1c 00 00 	lea    rdx,[rip+0x1c5c]        # 3070 <_IO_stdin_used+0x70>
    1414:	be 02 00 00 00       	mov    esi,0x2
    1419:	31 c0                	xor    eax,eax
    141b:	e8 50 fe ff ff       	call   1270 <__fprintf_chk@plt>
    1420:	4c 89 e7             	mov    rdi,r12
    1423:	e8 88 fd ff ff       	call   11b0 <fclose@plt>
    1428:	4c 89 ef             	mov    rdi,r13
    142b:	e8 80 fd ff ff       	call   11b0 <fclose@plt>
    1430:	e9 a1 fe ff ff       	jmp    12d6 <main+0x56>
    1435:	4c 89 e6             	mov    rsi,r12
    1438:	48 89 7d 88          	mov    QWORD PTR [rbp-0x78],rdi
    143c:	4c 89 ef             	mov    rdi,r13
    143f:	e8 bc 09 00 00       	call   1e00 <matrix_create>
    1444:	48 8b 75 88          	mov    rsi,QWORD PTR [rbp-0x78]
    1448:	4c 89 e7             	mov    rdi,r12
    144b:	49 89 c6             	mov    r14,rax
    144e:	48 89 85 48 ff ff ff 	mov    QWORD PTR [rbp-0xb8],rax
    1455:	e8 a6 09 00 00       	call   1e00 <matrix_create>
    145a:	48 8b 75 88          	mov    rsi,QWORD PTR [rbp-0x78]
    145e:	4c 89 ef             	mov    rdi,r13
    1461:	49 89 c4             	mov    r12,rax
    1464:	48 89 85 28 ff ff ff 	mov    QWORD PTR [rbp-0xd8],rax
    146b:	e8 90 09 00 00       	call   1e00 <matrix_create>
    1470:	4d 85 f6             	test   r14,r14
    1473:	41 0f 94 c1          	sete   r9b
    1477:	4d 85 e4             	test   r12,r12
    147a:	48 89 85 50 ff ff ff 	mov    QWORD PTR [rbp-0xb0],rax
    1481:	41 0f 94 c3          	sete   r11b
    1485:	45 08 d9             	or     r9b,r11b
    1488:	0f 85 f8 03 00 00    	jne    1886 <main+0x606>
    148e:	48 85 c0             	test   rax,rax
    1491:	0f 84 ef 03 00 00    	je     1886 <main+0x606>
    1497:	48 8b b5 48 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xb8]
    149e:	48 89 df             	mov    rdi,rbx
    14a1:	e8 9a 13 00 00       	call   2840 <matrix_read_bin>
    14a6:	85 c0                	test   eax,eax
    14a8:	0f 85 8f 07 00 00    	jne    1c3d <main+0x9bd>
    14ae:	48 8b b5 28 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xd8]
    14b5:	4c 89 ff             	mov    rdi,r15
    14b8:	e8 83 13 00 00       	call   2840 <matrix_read_bin>
    14bd:	85 c0                	test   eax,eax
    14bf:	0f 85 9a 07 00 00    	jne    1c5f <main+0x9df>
    14c5:	48 8b b5 70 ff ff ff 	mov    rsi,QWORD PTR [rbp-0x90]
    14cc:	bf 01 00 00 00       	mov    edi,0x1
    14d1:	e8 ca fc ff ff       	call   11a0 <clock_gettime@plt>
    14d6:	4c 8b 55 90          	mov    r10,QWORD PTR [rbp-0x70]
    14da:	48 8b 5d 98          	mov    rbx,QWORD PTR [rbp-0x68]
    14de:	31 f6                	xor    esi,esi
    14e0:	4c 8b bd 50 ff ff ff 	mov    r15,QWORD PTR [rbp-0xb0]
    14e7:	4c 89 95 18 ff ff ff 	mov    QWORD PTR [rbp-0xe8],r10
    14ee:	49 8b 17             	mov    rdx,QWORD PTR [r15]
    14f1:	49 0f af 57 08       	imul   rdx,QWORD PTR [r15+0x8]
    14f6:	48 89 9d 10 ff ff ff 	mov    QWORD PTR [rbp-0xf0],rbx
    14fd:	49 8b 7f 10          	mov    rdi,QWORD PTR [r15+0x10]
    1501:	48 c1 e2 02          	shl    rdx,0x2
    1505:	e8 e6 fc ff ff       	call   11f0 <memset@plt>
    150a:	48 8b 85 48 ff ff ff 	mov    rax,QWORD PTR [rbp-0xb8]
    1511:	48 8b 95 28 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xd8]
    1518:	45 31 d2             	xor    r10d,r10d
    151b:	48 8b 30             	mov    rsi,QWORD PTR [rax]
    151e:	49 89 c5             	mov    r13,rax
    1521:	48 89 b5 20 ff ff ff 	mov    QWORD PTR [rbp-0xe0],rsi
    1528:	4c 3b 95 20 ff ff ff 	cmp    r10,QWORD PTR [rbp-0xe0]
    152f:	0f 84 6f 05 00 00    	je     1aa4 <main+0x824>
    1535:	4d 8b 75 08          	mov    r14,QWORD PTR [r13+0x8]
    1539:	4d 85 f6             	test   r14,r14
    153c:	0f 84 4f 05 00 00    	je     1a91 <main+0x811>
    1542:	48 8b 4a 08          	mov    rcx,QWORD PTR [rdx+0x8]
    1546:	48 85 c9             	test   rcx,rcx
    1549:	0f 84 42 05 00 00    	je     1a91 <main+0x811>
    154f:	4c 89 d0             	mov    rax,r10
    1552:	4d 8b 65 10          	mov    r12,QWORD PTR [r13+0x10]
    1556:	4c 8b 8d 50 ff ff ff 	mov    r9,QWORD PTR [rbp-0xb0]
    155d:	4c 89 95 40 ff ff ff 	mov    QWORD PTR [rbp-0xc0],r10
    1564:	49 0f af c6          	imul   rax,r14
    1568:	4c 89 ad 38 ff ff ff 	mov    QWORD PTR [rbp-0xc8],r13
    156f:	4c 8d 79 ff          	lea    r15,[rcx-0x1]
    1573:	49 8b 59 10          	mov    rbx,QWORD PTR [r9+0x10]
    1577:	48 89 95 30 ff ff ff 	mov    QWORD PTR [rbp-0xd0],rdx
    157e:	48 8d 3c 8d 00 00 00 	lea    rdi,[rcx*4+0x0]
    1585:	00 
    1586:	48 89 7d 80          	mov    QWORD PTR [rbp-0x80],rdi
    158a:	31 ff                	xor    edi,edi
    158c:	49 8d 34 84          	lea    rsi,[r12+rax*4]
    1590:	4c 01 f0             	add    rax,r14
    1593:	4d 8d 04 84          	lea    r8,[r12+rax*4]
    1597:	4d 8b 61 08          	mov    r12,QWORD PTR [r9+0x8]
    159b:	4c 8b 4a 10          	mov    r9,QWORD PTR [rdx+0x10]
    159f:	4c 89 45 88          	mov    QWORD PTR [rbp-0x78],r8
    15a3:	45 31 c0             	xor    r8d,r8d
    15a6:	4d 0f af e2          	imul   r12,r10
    15aa:	4d 8d 1c 0c          	lea    r11,[r12+rcx*1]
    15ae:	4a 8d 04 a3          	lea    rax,[rbx+r12*4]
    15b2:	4e 8d 34 9b          	lea    r14,[rbx+r11*4]
    15b6:	49 89 cb             	mov    r11,rcx
    15b9:	4c 89 b5 78 ff ff ff 	mov    QWORD PTR [rbp-0x88],r14
    15c0:	49 c1 eb 03          	shr    r11,0x3
    15c4:	49 c1 e3 05          	shl    r11,0x5
    15c8:	49 83 ff 02          	cmp    r15,0x2
    15cc:	c5 fa 10 0e          	vmovss xmm1,DWORD PTR [rsi]
    15d0:	0f 86 f3 02 00 00    	jbe    18c9 <main+0x649>
    15d6:	4d 8d 6c 39 04       	lea    r13,[r9+rdi*1+0x4]
    15db:	48 89 c2             	mov    rdx,rax
    15de:	4c 29 ea             	sub    rdx,r13
    15e1:	48 83 fa 18          	cmp    rdx,0x18
    15e5:	0f 86 de 02 00 00    	jbe    18c9 <main+0x649>
    15eb:	49 83 ff 06          	cmp    r15,0x6
    15ef:	0f 86 a5 04 00 00    	jbe    1a9a <main+0x81a>
    15f5:	4d 8d 6b e0          	lea    r13,[r11-0x20]
    15f9:	c4 62 7d 18 c9       	vbroadcastss ymm9,xmm1
    15fe:	4d 8d 34 39          	lea    r14,[r9+rdi*1]
    1602:	45 31 d2             	xor    r10d,r10d
    1605:	49 c1 ed 05          	shr    r13,0x5
    1609:	49 83 c5 01          	add    r13,0x1
    160d:	41 83 e5 07          	and    r13d,0x7
    1611:	0f 84 cd 00 00 00    	je     16e4 <main+0x464>
    1617:	49 83 fd 01          	cmp    r13,0x1
    161b:	0f 84 a4 00 00 00    	je     16c5 <main+0x445>
    1621:	49 83 fd 02          	cmp    r13,0x2
    1625:	0f 84 84 00 00 00    	je     16af <main+0x42f>
    162b:	49 83 fd 03          	cmp    r13,0x3
    162f:	74 68                	je     1699 <main+0x419>
    1631:	49 83 fd 04          	cmp    r13,0x4
    1635:	74 4c                	je     1683 <main+0x403>
    1637:	49 83 fd 05          	cmp    r13,0x5
    163b:	74 30                	je     166d <main+0x3ed>
    163d:	49 83 fd 06          	cmp    r13,0x6
    1641:	74 14                	je     1657 <main+0x3d7>
    1643:	c4 41 7c 10 16       	vmovups ymm10,YMMWORD PTR [r14]
    1648:	c4 62 35 a8 10       	vfmadd213ps ymm10,ymm9,YMMWORD PTR [rax]
    164d:	41 ba 20 00 00 00    	mov    r10d,0x20
    1653:	c5 7c 11 10          	vmovups YMMWORD PTR [rax],ymm10
    1657:	c4 01 7c 10 1c 16    	vmovups ymm11,YMMWORD PTR [r14+r10*1]
    165d:	c4 22 35 a8 1c 10    	vfmadd213ps ymm11,ymm9,YMMWORD PTR [rax+r10*1]
    1663:	c4 21 7c 11 1c 10    	vmovups YMMWORD PTR [rax+r10*1],ymm11
    1669:	49 83 c2 20          	add    r10,0x20
    166d:	c4 01 7c 10 24 16    	vmovups ymm12,YMMWORD PTR [r14+r10*1]
    1673:	c4 22 35 a8 24 10    	vfmadd213ps ymm12,ymm9,YMMWORD PTR [rax+r10*1]
    1679:	c4 21 7c 11 24 10    	vmovups YMMWORD PTR [rax+r10*1],ymm12
    167f:	49 83 c2 20          	add    r10,0x20
    1683:	c4 01 7c 10 2c 16    	vmovups ymm13,YMMWORD PTR [r14+r10*1]
    1689:	c4 22 35 a8 2c 10    	vfmadd213ps ymm13,ymm9,YMMWORD PTR [rax+r10*1]
    168f:	c4 21 7c 11 2c 10    	vmovups YMMWORD PTR [rax+r10*1],ymm13
    1695:	49 83 c2 20          	add    r10,0x20
    1699:	c4 01 7c 10 34 16    	vmovups ymm14,YMMWORD PTR [r14+r10*1]
    169f:	c4 22 35 a8 34 10    	vfmadd213ps ymm14,ymm9,YMMWORD PTR [rax+r10*1]
    16a5:	c4 21 7c 11 34 10    	vmovups YMMWORD PTR [rax+r10*1],ymm14
    16ab:	49 83 c2 20          	add    r10,0x20
    16af:	c4 01 7c 10 3c 16    	vmovups ymm15,YMMWORD PTR [r14+r10*1]
    16b5:	c4 22 35 a8 3c 10    	vfmadd213ps ymm15,ymm9,YMMWORD PTR [rax+r10*1]
    16bb:	c4 21 7c 11 3c 10    	vmovups YMMWORD PTR [rax+r10*1],ymm15
    16c1:	49 83 c2 20          	add    r10,0x20
    16c5:	c4 81 7c 10 04 16    	vmovups ymm0,YMMWORD PTR [r14+r10*1]
    16cb:	c4 a2 35 a8 04 10    	vfmadd213ps ymm0,ymm9,YMMWORD PTR [rax+r10*1]
    16d1:	c4 a1 7c 11 04 10    	vmovups YMMWORD PTR [rax+r10*1],ymm0
    16d7:	49 83 c2 20          	add    r10,0x20
    16db:	4d 39 d3             	cmp    r11,r10
    16de:	0f 84 d9 00 00 00    	je     17bd <main+0x53d>
    16e4:	c4 81 7c 10 14 16    	vmovups ymm2,YMMWORD PTR [r14+r10*1]
    16ea:	c4 a2 35 a8 14 10    	vfmadd213ps ymm2,ymm9,YMMWORD PTR [rax+r10*1]
    16f0:	c4 a1 7c 11 14 10    	vmovups YMMWORD PTR [rax+r10*1],ymm2
    16f6:	c4 81 7c 10 5c 16 20 	vmovups ymm3,YMMWORD PTR [r14+r10*1+0x20]
    16fd:	c4 a2 35 a8 5c 10 20 	vfmadd213ps ymm3,ymm9,YMMWORD PTR [rax+r10*1+0x20]
    1704:	c4 a1 7c 11 5c 10 20 	vmovups YMMWORD PTR [rax+r10*1+0x20],ymm3
    170b:	c4 81 7c 10 6c 16 40 	vmovups ymm5,YMMWORD PTR [r14+r10*1+0x40]
    1712:	c4 a2 35 a8 6c 10 40 	vfmadd213ps ymm5,ymm9,YMMWORD PTR [rax+r10*1+0x40]
    1719:	c4 a1 7c 11 6c 10 40 	vmovups YMMWORD PTR [rax+r10*1+0x40],ymm5
    1720:	c4 81 7c 10 64 16 60 	vmovups ymm4,YMMWORD PTR [r14+r10*1+0x60]
    1727:	c4 a2 35 a8 64 10 60 	vfmadd213ps ymm4,ymm9,YMMWORD PTR [rax+r10*1+0x60]
    172e:	c4 a1 7c 11 64 10 60 	vmovups YMMWORD PTR [rax+r10*1+0x60],ymm4
    1735:	c4 81 7c 10 b4 16 80 	vmovups ymm6,YMMWORD PTR [r14+r10*1+0x80]
    173c:	00 00 00 
    173f:	c4 a2 35 a8 b4 10 80 	vfmadd213ps ymm6,ymm9,YMMWORD PTR [rax+r10*1+0x80]
    1746:	00 00 00 
    1749:	c4 a1 7c 11 b4 10 80 	vmovups YMMWORD PTR [rax+r10*1+0x80],ymm6
    1750:	00 00 00 
    1753:	c4 81 7c 10 bc 16 a0 	vmovups ymm7,YMMWORD PTR [r14+r10*1+0xa0]
    175a:	00 00 00 
    175d:	c4 a2 35 a8 bc 10 a0 	vfmadd213ps ymm7,ymm9,YMMWORD PTR [rax+r10*1+0xa0]
    1764:	00 00 00 
    1767:	c4 a1 7c 11 bc 10 a0 	vmovups YMMWORD PTR [rax+r10*1+0xa0],ymm7
    176e:	00 00 00 
    1771:	c4 01 7c 10 84 16 c0 	vmovups ymm8,YMMWORD PTR [r14+r10*1+0xc0]
    1778:	00 00 00 
    177b:	c4 22 35 a8 84 10 c0 	vfmadd213ps ymm8,ymm9,YMMWORD PTR [rax+r10*1+0xc0]
    1782:	00 00 00 
    1785:	c4 21 7c 11 84 10 c0 	vmovups YMMWORD PTR [rax+r10*1+0xc0],ymm8
    178c:	00 00 00 
    178f:	c4 01 7c 10 94 16 e0 	vmovups ymm10,YMMWORD PTR [r14+r10*1+0xe0]
    1796:	00 00 00 
    1799:	c4 22 35 a8 94 10 e0 	vfmadd213ps ymm10,ymm9,YMMWORD PTR [rax+r10*1+0xe0]
    17a0:	00 00 00 
    17a3:	c4 21 7c 11 94 10 e0 	vmovups YMMWORD PTR [rax+r10*1+0xe0],ymm10
    17aa:	00 00 00 
    17ad:	49 81 c2 00 01 00 00 	add    r10,0x100
    17b4:	4d 39 d3             	cmp    r11,r10
    17b7:	0f 85 27 ff ff ff    	jne    16e4 <main+0x464>
    17bd:	f6 c1 07             	test   cl,0x7
    17c0:	0f 84 a2 00 00 00    	je     1868 <main+0x5e8>
    17c6:	49 89 ca             	mov    r10,rcx
    17c9:	48 89 ca             	mov    rdx,rcx
    17cc:	41 83 e2 07          	and    r10d,0x7
    17d0:	48 83 e2 f8          	and    rdx,0xfffffffffffffff8
    17d4:	4d 8d 72 ff          	lea    r14,[r10-0x1]
    17d8:	49 83 fe 02          	cmp    r14,0x2
    17dc:	76 2c                	jbe    180a <main+0x58a>
    17de:	4d 8d 2c 14          	lea    r13,[r12+rdx*1]
    17e2:	4d 8d 34 10          	lea    r14,[r8+rdx*1]
    17e6:	c4 62 79 18 c9       	vbroadcastss xmm9,xmm1
    17eb:	41 f6 c2 03          	test   r10b,0x3
    17ef:	c4 21 78 10 1c ab    	vmovups xmm11,XMMWORD PTR [rbx+r13*4]
    17f5:	c4 02 21 98 0c b1    	vfmadd132ps xmm9,xmm11,XMMWORD PTR [r9+r14*4]
    17fb:	c4 21 78 11 0c ab    	vmovups XMMWORD PTR [rbx+r13*4],xmm9
    1801:	74 65                	je     1868 <main+0x5e8>
    1803:	49 83 e2 fc          	and    r10,0xfffffffffffffffc
    1807:	4c 01 d2             	add    rdx,r10
    180a:	4d 8d 14 14          	lea    r10,[r12+rdx*1]
    180e:	4d 8d 2c 10          	lea    r13,[r8+rdx*1]
    1812:	c4 01 7a 10 24 a9    	vmovss xmm12,DWORD PTR [r9+r13*4]
    1818:	c4 22 71 a9 24 93    	vfmadd213ss xmm12,xmm1,DWORD PTR [rbx+r10*4]
    181e:	4c 8d 72 01          	lea    r14,[rdx+0x1]
    1822:	49 39 ce             	cmp    r14,rcx
    1825:	c4 21 7a 11 24 93    	vmovss DWORD PTR [rbx+r10*4],xmm12
    182b:	73 3b                	jae    1868 <main+0x5e8>
    182d:	4f 8d 14 34          	lea    r10,[r12+r14*1]
    1831:	4d 01 c6             	add    r14,r8
    1834:	48 83 c2 02          	add    rdx,0x2
    1838:	c4 01 7a 10 2c b1    	vmovss xmm13,DWORD PTR [r9+r14*4]
    183e:	c4 22 71 a9 2c 93    	vfmadd213ss xmm13,xmm1,DWORD PTR [rbx+r10*4]
    1844:	48 39 ca             	cmp    rdx,rcx
    1847:	c4 21 7a 11 2c 93    	vmovss DWORD PTR [rbx+r10*4],xmm13
    184d:	73 19                	jae    1868 <main+0x5e8>
    184f:	4d 8d 2c 14          	lea    r13,[r12+rdx*1]
    1853:	4c 01 c2             	add    rdx,r8
    1856:	c4 21 7a 10 34 ab    	vmovss xmm14,DWORD PTR [rbx+r13*4]
    185c:	c4 c2 09 99 0c 91    	vfmadd132ss xmm1,xmm14,DWORD PTR [r9+rdx*4]
    1862:	c4 a1 7a 11 0c ab    	vmovss DWORD PTR [rbx+r13*4],xmm1
    1868:	48 83 c6 04          	add    rsi,0x4
    186c:	48 3b 75 88          	cmp    rsi,QWORD PTR [rbp-0x78]
    1870:	0f 84 06 02 00 00    	je     1a7c <main+0x7fc>
    1876:	c5 fa 10 0e          	vmovss xmm1,DWORD PTR [rsi]
    187a:	49 01 c8             	add    r8,rcx
    187d:	48 03 7d 80          	add    rdi,QWORD PTR [rbp-0x80]
    1881:	e9 50 fd ff ff       	jmp    15d6 <main+0x356>
    1886:	48 8b 3d 93 37 00 00 	mov    rdi,QWORD PTR [rip+0x3793]        # 5020 <stderr@GLIBC_2.2.5>
    188d:	48 8d 15 4c 18 00 00 	lea    rdx,[rip+0x184c]        # 30e0 <_IO_stdin_used+0xe0>
    1894:	be 02 00 00 00       	mov    esi,0x2
    1899:	31 c0                	xor    eax,eax
    189b:	e8 d0 f9 ff ff       	call   1270 <__fprintf_chk@plt>
    18a0:	48 8b bd 48 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xb8]
    18a7:	e8 b4 05 00 00       	call   1e60 <matrix_free>
    18ac:	48 8b bd 28 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xd8]
    18b3:	e8 a8 05 00 00       	call   1e60 <matrix_free>
    18b8:	48 8b bd 50 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xb0]
    18bf:	e8 9c 05 00 00       	call   1e60 <matrix_free>
    18c4:	e9 0d fa ff ff       	jmp    12d6 <main+0x56>
    18c9:	4c 8b 95 78 ff ff ff 	mov    r10,QWORD PTR [rbp-0x88]
    18d0:	4d 8d 34 39          	lea    r14,[r9+rdi*1]
    18d4:	48 89 c2             	mov    rdx,rax
    18d7:	49 29 c2             	sub    r10,rax
    18da:	49 83 ea 04          	sub    r10,0x4
    18de:	49 c1 ea 02          	shr    r10,0x2
    18e2:	49 83 c2 01          	add    r10,0x1
    18e6:	41 83 e2 07          	and    r10d,0x7
    18ea:	0f 84 d9 00 00 00    	je     19c9 <main+0x749>
    18f0:	49 83 fa 01          	cmp    r10,0x1
    18f4:	0f 84 ab 00 00 00    	je     19a5 <main+0x725>
    18fa:	49 83 fa 02          	cmp    r10,0x2
    18fe:	0f 84 8a 00 00 00    	je     198e <main+0x70e>
    1904:	49 83 fa 03          	cmp    r10,0x3
    1908:	74 6d                	je     1977 <main+0x6f7>
    190a:	49 83 fa 04          	cmp    r10,0x4
    190e:	74 50                	je     1960 <main+0x6e0>
    1910:	49 83 fa 05          	cmp    r10,0x5
    1914:	74 33                	je     1949 <main+0x6c9>
    1916:	49 83 fa 06          	cmp    r10,0x6
    191a:	74 16                	je     1932 <main+0x6b2>
    191c:	c4 41 7a 10 3e       	vmovss xmm15,DWORD PTR [r14]
    1921:	c4 62 71 a9 38       	vfmadd213ss xmm15,xmm1,DWORD PTR [rax]
    1926:	48 8d 50 04          	lea    rdx,[rax+0x4]
    192a:	49 83 c6 04          	add    r14,0x4
    192e:	c5 7a 11 38          	vmovss DWORD PTR [rax],xmm15
    1932:	c4 c1 7a 10 06       	vmovss xmm0,DWORD PTR [r14]
    1937:	c4 e2 71 a9 02       	vfmadd213ss xmm0,xmm1,DWORD PTR [rdx]
    193c:	49 83 c6 04          	add    r14,0x4
    1940:	48 83 c2 04          	add    rdx,0x4
    1944:	c5 fa 11 42 fc       	vmovss DWORD PTR [rdx-0x4],xmm0
    1949:	c4 c1 7a 10 16       	vmovss xmm2,DWORD PTR [r14]
    194e:	c4 e2 71 a9 12       	vfmadd213ss xmm2,xmm1,DWORD PTR [rdx]
    1953:	49 83 c6 04          	add    r14,0x4
    1957:	48 83 c2 04          	add    rdx,0x4
    195b:	c5 fa 11 52 fc       	vmovss DWORD PTR [rdx-0x4],xmm2
    1960:	c4 c1 7a 10 1e       	vmovss xmm3,DWORD PTR [r14]
    1965:	c4 e2 71 a9 1a       	vfmadd213ss xmm3,xmm1,DWORD PTR [rdx]
    196a:	49 83 c6 04          	add    r14,0x4
    196e:	48 83 c2 04          	add    rdx,0x4
    1972:	c5 fa 11 5a fc       	vmovss DWORD PTR [rdx-0x4],xmm3
    1977:	c4 c1 7a 10 2e       	vmovss xmm5,DWORD PTR [r14]
    197c:	c4 e2 71 a9 2a       	vfmadd213ss xmm5,xmm1,DWORD PTR [rdx]
    1981:	49 83 c6 04          	add    r14,0x4
    1985:	48 83 c2 04          	add    rdx,0x4
    1989:	c5 fa 11 6a fc       	vmovss DWORD PTR [rdx-0x4],xmm5
    198e:	c4 c1 7a 10 26       	vmovss xmm4,DWORD PTR [r14]
    1993:	c4 e2 71 a9 22       	vfmadd213ss xmm4,xmm1,DWORD PTR [rdx]
    1998:	49 83 c6 04          	add    r14,0x4
    199c:	48 83 c2 04          	add    rdx,0x4
    19a0:	c5 fa 11 62 fc       	vmovss DWORD PTR [rdx-0x4],xmm4
    19a5:	c4 c1 7a 10 36       	vmovss xmm6,DWORD PTR [r14]
    19aa:	c4 e2 71 a9 32       	vfmadd213ss xmm6,xmm1,DWORD PTR [rdx]
    19af:	49 83 c6 04          	add    r14,0x4
    19b3:	48 83 c2 04          	add    rdx,0x4
    19b7:	c5 fa 11 72 fc       	vmovss DWORD PTR [rdx-0x4],xmm6
    19bc:	48 3b 95 78 ff ff ff 	cmp    rdx,QWORD PTR [rbp-0x88]
    19c3:	0f 84 9e 00 00 00    	je     1a67 <main+0x7e7>
    19c9:	4c 8b ad 78 ff ff ff 	mov    r13,QWORD PTR [rbp-0x88]
    19d0:	c4 c1 7a 10 3e       	vmovss xmm7,DWORD PTR [r14]
    19d5:	c4 e2 71 a9 3a       	vfmadd213ss xmm7,xmm1,DWORD PTR [rdx]
    19da:	48 83 c2 20          	add    rdx,0x20
    19de:	49 83 c6 20          	add    r14,0x20
    19e2:	c5 fa 11 7a e0       	vmovss DWORD PTR [rdx-0x20],xmm7
    19e7:	c4 41 7a 10 46 e4    	vmovss xmm8,DWORD PTR [r14-0x1c]
    19ed:	c4 62 71 a9 42 e4    	vfmadd213ss xmm8,xmm1,DWORD PTR [rdx-0x1c]
    19f3:	c5 7a 11 42 e4       	vmovss DWORD PTR [rdx-0x1c],xmm8
    19f8:	c4 41 7a 10 56 e8    	vmovss xmm10,DWORD PTR [r14-0x18]
    19fe:	c4 62 71 a9 52 e8    	vfmadd213ss xmm10,xmm1,DWORD PTR [rdx-0x18]
    1a04:	c5 7a 11 52 e8       	vmovss DWORD PTR [rdx-0x18],xmm10
    1a09:	c4 41 7a 10 4e ec    	vmovss xmm9,DWORD PTR [r14-0x14]
    1a0f:	c4 62 71 a9 4a ec    	vfmadd213ss xmm9,xmm1,DWORD PTR [rdx-0x14]
    1a15:	c5 7a 11 4a ec       	vmovss DWORD PTR [rdx-0x14],xmm9
    1a1a:	c4 41 7a 10 5e f0    	vmovss xmm11,DWORD PTR [r14-0x10]
    1a20:	c4 62 71 a9 5a f0    	vfmadd213ss xmm11,xmm1,DWORD PTR [rdx-0x10]
    1a26:	c5 7a 11 5a f0       	vmovss DWORD PTR [rdx-0x10],xmm11
    1a2b:	c4 41 7a 10 66 f4    	vmovss xmm12,DWORD PTR [r14-0xc]
    1a31:	c4 62 71 a9 62 f4    	vfmadd213ss xmm12,xmm1,DWORD PTR [rdx-0xc]
    1a37:	c5 7a 11 62 f4       	vmovss DWORD PTR [rdx-0xc],xmm12
    1a3c:	c4 41 7a 10 6e f8    	vmovss xmm13,DWORD PTR [r14-0x8]
    1a42:	c4 62 71 a9 6a f8    	vfmadd213ss xmm13,xmm1,DWORD PTR [rdx-0x8]
    1a48:	c5 7a 11 6a f8       	vmovss DWORD PTR [rdx-0x8],xmm13
    1a4d:	c4 41 7a 10 76 fc    	vmovss xmm14,DWORD PTR [r14-0x4]
    1a53:	c4 62 71 a9 72 fc    	vfmadd213ss xmm14,xmm1,DWORD PTR [rdx-0x4]
    1a59:	c5 7a 11 72 fc       	vmovss DWORD PTR [rdx-0x4],xmm14
    1a5e:	4c 39 ea             	cmp    rdx,r13
    1a61:	0f 85 69 ff ff ff    	jne    19d0 <main+0x750>
    1a67:	48 83 c6 04          	add    rsi,0x4
    1a6b:	49 01 c8             	add    r8,rcx
    1a6e:	48 03 7d 80          	add    rdi,QWORD PTR [rbp-0x80]
    1a72:	48 3b 75 88          	cmp    rsi,QWORD PTR [rbp-0x78]
    1a76:	0f 85 4c fb ff ff    	jne    15c8 <main+0x348>
    1a7c:	4c 8b 95 40 ff ff ff 	mov    r10,QWORD PTR [rbp-0xc0]
    1a83:	4c 8b ad 38 ff ff ff 	mov    r13,QWORD PTR [rbp-0xc8]
    1a8a:	48 8b 95 30 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xd0]
    1a91:	49 83 c2 01          	add    r10,0x1
    1a95:	e9 8e fa ff ff       	jmp    1528 <main+0x2a8>
    1a9a:	49 89 ca             	mov    r10,rcx
    1a9d:	31 d2                	xor    edx,edx
    1a9f:	e9 3a fd ff ff       	jmp    17de <main+0x55e>
    1aa4:	48 8b b5 70 ff ff ff 	mov    rsi,QWORD PTR [rbp-0x90]
    1aab:	bf 01 00 00 00       	mov    edi,0x1
    1ab0:	c5 f8 77             	vzeroupper
    1ab3:	e8 e8 f6 ff ff       	call   11a0 <clock_gettime@plt>
    1ab8:	48 8b b5 50 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xb0]
    1abf:	48 8b bd 68 ff ff ff 	mov    rdi,QWORD PTR [rbp-0x98]
    1ac6:	4c 8b 75 90          	mov    r14,QWORD PTR [rbp-0x70]
    1aca:	4c 8b 6d 98          	mov    r13,QWORD PTR [rbp-0x68]
    1ace:	e8 2d 0c 00 00       	call   2700 <matrix_write_bin>
    1ad3:	85 c0                	test   eax,eax
    1ad5:	41 89 c4             	mov    r12d,eax
    1ad8:	0f 85 8d 01 00 00    	jne    1c6b <main+0x9eb>
    1ade:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
    1ae2:	c5 fb 10 1d c6 16 00 	vmovsd xmm3,QWORD PTR [rip+0x16c6]        # 31b0 <_IO_stdin_used+0x1b0>
    1ae9:	00 
    1aea:	bf 01 00 00 00       	mov    edi,0x1
    1aef:	c4 e1 fb 2a ad 10 ff 	vcvtsi2sd xmm5,xmm0,QWORD PTR [rbp-0xf0]
    1af6:	ff ff 
    1af8:	c4 c1 fb 2a cd       	vcvtsi2sd xmm1,xmm0,r13
    1afd:	c4 c1 fb 2a d6       	vcvtsi2sd xmm2,xmm0,r14
    1b02:	c4 e1 fb 2a a5 18 ff 	vcvtsi2sd xmm4,xmm0,QWORD PTR [rbp-0xe8]
    1b09:	ff ff 
    1b0b:	48 8b b5 70 ff ff ff 	mov    rsi,QWORD PTR [rbp-0x90]
    1b12:	c4 e2 e9 99 cb       	vfmadd132sd xmm1,xmm2,xmm3
    1b17:	c4 e2 d9 99 eb       	vfmadd132sd xmm5,xmm4,xmm3
    1b1c:	c5 f3 5c f5          	vsubsd xmm6,xmm1,xmm5
    1b20:	c5 fb 11 75 88       	vmovsd QWORD PTR [rbp-0x78],xmm6
    1b25:	e8 76 f6 ff ff       	call   11a0 <clock_gettime@plt>
    1b2a:	c5 c0 57 ff          	vxorps xmm7,xmm7,xmm7
    1b2e:	c5 fb 10 4d 88       	vmovsd xmm1,QWORD PTR [rbp-0x78]
    1b33:	c5 7b 10 15 75 16 00 	vmovsd xmm10,QWORD PTR [rip+0x1675]        # 31b0 <_IO_stdin_used+0x1b0>
    1b3a:	00 
    1b3b:	c4 61 c3 2a 45 98    	vcvtsi2sd xmm8,xmm7,QWORD PTR [rbp-0x68]
    1b41:	c4 61 c3 2a 4d 90    	vcvtsi2sd xmm9,xmm7,QWORD PTR [rbp-0x70]
    1b47:	c4 61 c3 2a 9d 58 ff 	vcvtsi2sd xmm11,xmm7,QWORD PTR [rbp-0xa8]
    1b4e:	ff ff 
    1b50:	c4 61 c3 2a a5 60 ff 	vcvtsi2sd xmm12,xmm7,QWORD PTR [rbp-0xa0]
    1b57:	ff ff 
    1b59:	c4 42 b9 b9 ca       	vfmadd231sd xmm9,xmm8,xmm10
    1b5e:	c4 42 99 99 da       	vfmadd132sd xmm11,xmm12,xmm10
    1b63:	c4 41 09 57 f6       	vxorpd xmm14,xmm14,xmm14
    1b68:	c4 c1 79 2f ce       	vcomisd xmm1,xmm14
    1b6d:	c4 41 33 5c eb       	vsubsd xmm13,xmm9,xmm11
    1b72:	0f 86 03 01 00 00    	jbe    1c7b <main+0x9fb>
    1b78:	48 8b 95 48 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xb8]
    1b7f:	48 8b 3a             	mov    rdi,QWORD PTR [rdx]
    1b82:	48 85 ff             	test   rdi,rdi
    1b85:	c4 e1 c3 2a c7       	vcvtsi2sd xmm0,xmm7,rdi
    1b8a:	79 16                	jns    1ba2 <main+0x922>
    1b8c:	48 89 f9             	mov    rcx,rdi
    1b8f:	83 e7 01             	and    edi,0x1
    1b92:	48 d1 e9             	shr    rcx,1
    1b95:	48 09 cf             	or     rdi,rcx
    1b98:	c4 61 c3 2a ff       	vcvtsi2sd xmm15,xmm7,rdi
    1b9d:	c4 c1 03 58 c7       	vaddsd xmm0,xmm15,xmm15
    1ba2:	4c 8b 85 48 ff ff ff 	mov    r8,QWORD PTR [rbp-0xb8]
    1ba9:	4d 8b 48 08          	mov    r9,QWORD PTR [r8+0x8]
    1bad:	4d 85 c9             	test   r9,r9
    1bb0:	c4 c1 c3 2a d9       	vcvtsi2sd xmm3,xmm7,r9
    1bb5:	79 16                	jns    1bcd <main+0x94d>
    1bb7:	4d 89 cb             	mov    r11,r9
    1bba:	41 83 e1 01          	and    r9d,0x1
    1bbe:	49 d1 eb             	shr    r11,1
    1bc1:	4d 09 d9             	or     r9,r11
    1bc4:	c4 c1 c3 2a d1       	vcvtsi2sd xmm2,xmm7,r9
    1bc9:	c5 eb 58 da          	vaddsd xmm3,xmm2,xmm2
    1bcd:	4c 8b 95 28 ff ff ff 	mov    r10,QWORD PTR [rbp-0xd8]
    1bd4:	c5 fb 59 eb          	vmulsd xmm5,xmm0,xmm3
    1bd8:	49 8b 5a 08          	mov    rbx,QWORD PTR [r10+0x8]
    1bdc:	48 85 db             	test   rbx,rbx
    1bdf:	0f 88 9f 00 00 00    	js     1c84 <main+0xa04>
    1be5:	c4 e1 c3 2a f3       	vcvtsi2sd xmm6,xmm7,rbx
    1bea:	c5 cb 59 3d c6 15 00 	vmulsd xmm7,xmm6,QWORD PTR [rip+0x15c6]        # 31b8 <_IO_stdin_used+0x1b8>
    1bf1:	00 
    1bf2:	c5 53 59 c7          	vmulsd xmm8,xmm5,xmm7
    1bf6:	c5 bb 5e d1          	vdivsd xmm2,xmm8,xmm1
    1bfa:	c5 79 29 e8          	vmovapd xmm0,xmm13
    1bfe:	bf 02 00 00 00       	mov    edi,0x2
    1c03:	b8 03 00 00 00       	mov    eax,0x3
    1c08:	48 8d 35 51 15 00 00 	lea    rsi,[rip+0x1551]        # 3160 <_IO_stdin_used+0x160>
    1c0f:	e8 2c f6 ff ff       	call   1240 <__printf_chk@plt>
    1c14:	48 8b bd 48 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xb8]
    1c1b:	e8 40 02 00 00       	call   1e60 <matrix_free>
    1c20:	48 8b bd 28 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xd8]
    1c27:	e8 34 02 00 00       	call   1e60 <matrix_free>
    1c2c:	48 8b bd 50 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xb0]
    1c33:	e8 28 02 00 00       	call   1e60 <matrix_free>
    1c38:	e9 9f f6 ff ff       	jmp    12dc <main+0x5c>
    1c3d:	48 89 d9             	mov    rcx,rbx
    1c40:	48 8d 15 d1 14 00 00 	lea    rdx,[rip+0x14d1]        # 3118 <_IO_stdin_used+0x118>
    1c47:	48 8b 3d d2 33 00 00 	mov    rdi,QWORD PTR [rip+0x33d2]        # 5020 <stderr@GLIBC_2.2.5>
    1c4e:	be 02 00 00 00       	mov    esi,0x2
    1c53:	31 c0                	xor    eax,eax
    1c55:	e8 16 f6 ff ff       	call   1270 <__fprintf_chk@plt>
    1c5a:	e9 41 fc ff ff       	jmp    18a0 <main+0x620>
    1c5f:	4c 89 f9             	mov    rcx,r15
    1c62:	48 8d 15 af 14 00 00 	lea    rdx,[rip+0x14af]        # 3118 <_IO_stdin_used+0x118>
    1c69:	eb dc                	jmp    1c47 <main+0x9c7>
    1c6b:	48 8b 8d 68 ff ff ff 	mov    rcx,QWORD PTR [rbp-0x98]
    1c72:	48 8d 15 bf 14 00 00 	lea    rdx,[rip+0x14bf]        # 3138 <_IO_stdin_used+0x138>
    1c79:	eb cc                	jmp    1c47 <main+0x9c7>
    1c7b:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
    1c7f:	e9 76 ff ff ff       	jmp    1bfa <main+0x97a>
    1c84:	49 89 df             	mov    r15,rbx
    1c87:	83 e3 01             	and    ebx,0x1
    1c8a:	49 d1 ef             	shr    r15,1
    1c8d:	4c 09 fb             	or     rbx,r15
    1c90:	c4 e1 c3 2a e3       	vcvtsi2sd xmm4,xmm7,rbx
    1c95:	c5 db 58 f4          	vaddsd xmm6,xmm4,xmm4
    1c99:	e9 4c ff ff ff       	jmp    1bea <main+0x96a>
    1c9e:	48 8b 3d 7b 33 00 00 	mov    rdi,QWORD PTR [rip+0x337b]        # 5020 <stderr@GLIBC_2.2.5>
    1ca5:	48 89 d9             	mov    rcx,rbx
    1ca8:	be 02 00 00 00       	mov    esi,0x2
    1cad:	31 c0                	xor    eax,eax
    1caf:	48 8d 15 92 13 00 00 	lea    rdx,[rip+0x1392]        # 3048 <_IO_stdin_used+0x48>
    1cb6:	e8 b5 f5 ff ff       	call   1270 <__fprintf_chk@plt>
    1cbb:	e9 16 f6 ff ff       	jmp    12d6 <main+0x56>
    1cc0:	e8 0b f5 ff ff       	call   11d0 <__stack_chk_fail@plt>
    1cc5:	48 8b 3d 54 33 00 00 	mov    rdi,QWORD PTR [rip+0x3354]        # 5020 <stderr@GLIBC_2.2.5>
    1ccc:	4c 89 f9             	mov    rcx,r15
    1ccf:	be 02 00 00 00       	mov    esi,0x2
    1cd4:	31 c0                	xor    eax,eax
    1cd6:	48 8d 15 6b 13 00 00 	lea    rdx,[rip+0x136b]        # 3048 <_IO_stdin_used+0x48>
    1cdd:	e8 8e f5 ff ff       	call   1270 <__fprintf_chk@plt>
    1ce2:	4c 89 e7             	mov    rdi,r12
    1ce5:	e8 c6 f4 ff ff       	call   11b0 <fclose@plt>
    1cea:	e9 e7 f5 ff ff       	jmp    12d6 <main+0x56>
    1cef:	90                   	nop

0000000000001cf0 <set_fast_math>:
    1cf0:	f3 0f 1e fa          	endbr64
    1cf4:	55                   	push   rbp
    1cf5:	48 89 e5             	mov    rbp,rsp
    1cf8:	0f ae 5d fc          	stmxcsr DWORD PTR [rbp-0x4]
    1cfc:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
    1cff:	0d 40 80 00 00       	or     eax,0x8040
    1d04:	89 45 f8             	mov    DWORD PTR [rbp-0x8],eax
    1d07:	0f ae 55 f8          	ldmxcsr DWORD PTR [rbp-0x8]
    1d0b:	5d                   	pop    rbp
    1d0c:	c3                   	ret
    1d0d:	0f 1f 00             	nop    DWORD PTR [rax]

0000000000001d10 <_start>:
    1d10:	f3 0f 1e fa          	endbr64
    1d14:	31 ed                	xor    ebp,ebp
    1d16:	49 89 d1             	mov    r9,rdx
    1d19:	5e                   	pop    rsi
    1d1a:	48 89 e2             	mov    rdx,rsp
    1d1d:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
    1d21:	50                   	push   rax
    1d22:	54                   	push   rsp
    1d23:	45 31 c0             	xor    r8d,r8d
    1d26:	31 c9                	xor    ecx,ecx
    1d28:	48 8d 3d 51 f5 ff ff 	lea    rdi,[rip+0xfffffffffffff551]        # 1280 <main>
    1d2f:	ff 15 a3 32 00 00    	call   QWORD PTR [rip+0x32a3]        # 4fd8 <__libc_start_main@GLIBC_2.34>
    1d35:	f4                   	hlt
    1d36:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    1d3d:	00 00 00 

0000000000001d40 <deregister_tm_clones>:
    1d40:	48 8d 3d c9 32 00 00 	lea    rdi,[rip+0x32c9]        # 5010 <__TMC_END__>
    1d47:	48 8d 05 c2 32 00 00 	lea    rax,[rip+0x32c2]        # 5010 <__TMC_END__>
    1d4e:	48 39 f8             	cmp    rax,rdi
    1d51:	74 15                	je     1d68 <deregister_tm_clones+0x28>
    1d53:	48 8b 05 86 32 00 00 	mov    rax,QWORD PTR [rip+0x3286]        # 4fe0 <_ITM_deregisterTMCloneTable>
    1d5a:	48 85 c0             	test   rax,rax
    1d5d:	74 09                	je     1d68 <deregister_tm_clones+0x28>
    1d5f:	ff e0                	jmp    rax
    1d61:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    1d68:	c3                   	ret
    1d69:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001d70 <register_tm_clones>:
    1d70:	48 8d 3d 99 32 00 00 	lea    rdi,[rip+0x3299]        # 5010 <__TMC_END__>
    1d77:	48 8d 35 92 32 00 00 	lea    rsi,[rip+0x3292]        # 5010 <__TMC_END__>
    1d7e:	48 29 fe             	sub    rsi,rdi
    1d81:	48 89 f0             	mov    rax,rsi
    1d84:	48 c1 ee 3f          	shr    rsi,0x3f
    1d88:	48 c1 f8 03          	sar    rax,0x3
    1d8c:	48 01 c6             	add    rsi,rax
    1d8f:	48 d1 fe             	sar    rsi,1
    1d92:	74 14                	je     1da8 <register_tm_clones+0x38>
    1d94:	48 8b 05 55 32 00 00 	mov    rax,QWORD PTR [rip+0x3255]        # 4ff0 <_ITM_registerTMCloneTable>
    1d9b:	48 85 c0             	test   rax,rax
    1d9e:	74 08                	je     1da8 <register_tm_clones+0x38>
    1da0:	ff e0                	jmp    rax
    1da2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
    1da8:	c3                   	ret
    1da9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001db0 <__do_global_dtors_aux>:
    1db0:	f3 0f 1e fa          	endbr64
    1db4:	80 3d 6d 32 00 00 00 	cmp    BYTE PTR [rip+0x326d],0x0        # 5028 <completed.0>
    1dbb:	75 2b                	jne    1de8 <__do_global_dtors_aux+0x38>
    1dbd:	55                   	push   rbp
    1dbe:	48 83 3d 32 32 00 00 	cmp    QWORD PTR [rip+0x3232],0x0        # 4ff8 <__cxa_finalize@GLIBC_2.2.5>
    1dc5:	00 
    1dc6:	48 89 e5             	mov    rbp,rsp
    1dc9:	74 0c                	je     1dd7 <__do_global_dtors_aux+0x27>
    1dcb:	48 8b 3d 36 32 00 00 	mov    rdi,QWORD PTR [rip+0x3236]        # 5008 <__dso_handle>
    1dd2:	e8 79 f3 ff ff       	call   1150 <__cxa_finalize@plt>
    1dd7:	e8 64 ff ff ff       	call   1d40 <deregister_tm_clones>
    1ddc:	c6 05 45 32 00 00 01 	mov    BYTE PTR [rip+0x3245],0x1        # 5028 <completed.0>
    1de3:	5d                   	pop    rbp
    1de4:	c3                   	ret
    1de5:	0f 1f 00             	nop    DWORD PTR [rax]
    1de8:	c3                   	ret
    1de9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001df0 <frame_dummy>:
    1df0:	f3 0f 1e fa          	endbr64
    1df4:	e9 77 ff ff ff       	jmp    1d70 <register_tm_clones>
    1df9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001e00 <matrix_create>:
    1e00:	f3 0f 1e fa          	endbr64
    1e04:	41 54                	push   r12
    1e06:	49 89 f4             	mov    r12,rsi
    1e09:	55                   	push   rbp
    1e0a:	48 89 fd             	mov    rbp,rdi
    1e0d:	bf 18 00 00 00       	mov    edi,0x18
    1e12:	53                   	push   rbx
    1e13:	e8 18 f4 ff ff       	call   1230 <malloc@plt>
    1e18:	48 85 c0             	test   rax,rax
    1e1b:	74 3c                	je     1e59 <matrix_create+0x59>
    1e1d:	c4 e1 f9 6e cd       	vmovq  xmm1,rbp
    1e22:	49 0f af ec          	imul   rbp,r12
    1e26:	48 89 c3             	mov    rbx,rax
    1e29:	c4 c3 f1 22 c4 01    	vpinsrq xmm0,xmm1,r12,0x1
    1e2f:	c5 fa 7f 00          	vmovdqu XMMWORD PTR [rax],xmm0
    1e33:	48 8d 3c ad 00 00 00 	lea    rdi,[rbp*4+0x0]
    1e3a:	00 
    1e3b:	e8 f0 f3 ff ff       	call   1230 <malloc@plt>
    1e40:	48 85 c0             	test   rax,rax
    1e43:	74 0c                	je     1e51 <matrix_create+0x51>
    1e45:	48 89 43 10          	mov    QWORD PTR [rbx+0x10],rax
    1e49:	48 89 d8             	mov    rax,rbx
    1e4c:	5b                   	pop    rbx
    1e4d:	5d                   	pop    rbp
    1e4e:	41 5c                	pop    r12
    1e50:	c3                   	ret
    1e51:	48 89 df             	mov    rdi,rbx
    1e54:	e8 17 f3 ff ff       	call   1170 <free@plt>
    1e59:	31 db                	xor    ebx,ebx
    1e5b:	eb ec                	jmp    1e49 <matrix_create+0x49>
    1e5d:	0f 1f 00             	nop    DWORD PTR [rax]

0000000000001e60 <matrix_free>:
    1e60:	f3 0f 1e fa          	endbr64
    1e64:	48 85 ff             	test   rdi,rdi
    1e67:	74 17                	je     1e80 <matrix_free+0x20>
    1e69:	53                   	push   rbx
    1e6a:	48 89 fb             	mov    rbx,rdi
    1e6d:	48 8b 7f 10          	mov    rdi,QWORD PTR [rdi+0x10]
    1e71:	e8 fa f2 ff ff       	call   1170 <free@plt>
    1e76:	48 89 df             	mov    rdi,rbx
    1e79:	5b                   	pop    rbx
    1e7a:	e9 f1 f2 ff ff       	jmp    1170 <free@plt>
    1e7f:	90                   	nop
    1e80:	c3                   	ret
    1e81:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    1e88:	00 00 00 
    1e8b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]

0000000000001e90 <matrix_read_csv>:
    1e90:	f3 0f 1e fa          	endbr64
    1e94:	41 57                	push   r15
    1e96:	41 56                	push   r14
    1e98:	41 55                	push   r13
    1e9a:	41 54                	push   r12
    1e9c:	55                   	push   rbp
    1e9d:	53                   	push   rbx
    1e9e:	48 81 ec 00 10 00 00 	sub    rsp,0x1000
    1ea5:	48 83 0c 24 00       	or     QWORD PTR [rsp],0x0
    1eaa:	48 83 ec 68          	sub    rsp,0x68
    1eae:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    1eb5:	00 00 
    1eb7:	48 89 84 24 58 10 00 	mov    QWORD PTR [rsp+0x1058],rax
    1ebe:	00 
    1ebf:	31 c0                	xor    eax,eax
    1ec1:	48 85 ff             	test   rdi,rdi
    1ec4:	0f 84 e9 00 00 00    	je     1fb3 <matrix_read_csv+0x123>
    1eca:	48 85 f6             	test   rsi,rsi
    1ecd:	49 89 f6             	mov    r14,rsi
    1ed0:	0f 84 dd 00 00 00    	je     1fb3 <matrix_read_csv+0x123>
    1ed6:	48 8d 35 b5 12 00 00 	lea    rsi,[rip+0x12b5]        # 3192 <_IO_stdin_used+0x192>
    1edd:	e8 6e f3 ff ff       	call   1250 <fopen@plt>
    1ee2:	48 85 c0             	test   rax,rax
    1ee5:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
    1eea:	48 89 c2             	mov    rdx,rax
    1eed:	0f 84 c0 00 00 00    	je     1fb3 <matrix_read_csv+0x123>
    1ef3:	48 8d 7c 24 50       	lea    rdi,[rsp+0x50]
    1ef8:	be 00 10 00 00       	mov    esi,0x1000
    1efd:	48 89 7c 24 10       	mov    QWORD PTR [rsp+0x10],rdi
    1f02:	e8 09 f3 ff ff       	call   1210 <fgets@plt>
    1f07:	48 85 c0             	test   rax,rax
    1f0a:	0f 84 99 00 00 00    	je     1fa9 <matrix_read_csv+0x119>
    1f10:	80 7c 24 50 2d       	cmp    BYTE PTR [rsp+0x50],0x2d
    1f15:	0f 84 8e 00 00 00    	je     1fa9 <matrix_read_csv+0x119>
    1f1b:	e8 60 f2 ff ff       	call   1180 <__errno_location@plt>
    1f20:	4c 8b 7c 24 10       	mov    r15,QWORD PTR [rsp+0x10]
    1f25:	ba 0a 00 00 00       	mov    edx,0xa
    1f2a:	48 8d 74 24 48       	lea    rsi,[rsp+0x48]
    1f2f:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
    1f35:	48 89 c3             	mov    rbx,rax
    1f38:	4c 89 ff             	mov    rdi,r15
    1f3b:	e8 e0 f2 ff ff       	call   1220 <strtoull@plt>
    1f40:	83 3b 22             	cmp    DWORD PTR [rbx],0x22
    1f43:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
    1f48:	74 5f                	je     1fa9 <matrix_read_csv+0x119>
    1f4a:	48 8b 44 24 48       	mov    rax,QWORD PTR [rsp+0x48]
    1f4f:	4c 39 f8             	cmp    rax,r15
    1f52:	74 55                	je     1fa9 <matrix_read_csv+0x119>
    1f54:	80 38 2c             	cmp    BYTE PTR [rax],0x2c
    1f57:	75 50                	jne    1fa9 <matrix_read_csv+0x119>
    1f59:	80 78 01 2d          	cmp    BYTE PTR [rax+0x1],0x2d
    1f5d:	74 4a                	je     1fa9 <matrix_read_csv+0x119>
    1f5f:	c7 03 00 00 00 00    	mov    DWORD PTR [rbx],0x0
    1f65:	48 8d 68 01          	lea    rbp,[rax+0x1]
    1f69:	ba 0a 00 00 00       	mov    edx,0xa
    1f6e:	48 8d 74 24 48       	lea    rsi,[rsp+0x48]
    1f73:	48 89 ef             	mov    rdi,rbp
    1f76:	e8 a5 f2 ff ff       	call   1220 <strtoull@plt>
    1f7b:	83 3b 22             	cmp    DWORD PTR [rbx],0x22
    1f7e:	49 89 c5             	mov    r13,rax
    1f81:	74 26                	je     1fa9 <matrix_read_csv+0x119>
    1f83:	48 8b 54 24 48       	mov    rdx,QWORD PTR [rsp+0x48]
    1f88:	48 39 ea             	cmp    rdx,rbp
    1f8b:	74 1c                	je     1fa9 <matrix_read_csv+0x119>
    1f8d:	0f b6 32             	movzx  esi,BYTE PTR [rdx]
    1f90:	40 84 f6             	test   sil,sil
    1f93:	74 66                	je     1ffb <matrix_read_csv+0x16b>
    1f95:	48 c7 c1 ec ff 7f ff 	mov    rcx,0xffffffffff7fffec
    1f9c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    1fa0:	83 ee 09             	sub    esi,0x9
    1fa3:	40 80 fe 17          	cmp    sil,0x17
    1fa7:	76 3f                	jbe    1fe8 <matrix_read_csv+0x158>
    1fa9:	48 8b 7c 24 20       	mov    rdi,QWORD PTR [rsp+0x20]
    1fae:	e8 fd f1 ff ff       	call   11b0 <fclose@plt>
    1fb3:	b8 ff ff ff ff       	mov    eax,0xffffffff
    1fb8:	48 8b 94 24 58 10 00 	mov    rdx,QWORD PTR [rsp+0x1058]
    1fbf:	00 
    1fc0:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    1fc7:	00 00 
    1fc9:	0f 85 1f 04 00 00    	jne    23ee <matrix_read_csv+0x55e>
    1fcf:	48 81 c4 68 10 00 00 	add    rsp,0x1068
    1fd6:	5b                   	pop    rbx
    1fd7:	5d                   	pop    rbp
    1fd8:	41 5c                	pop    r12
    1fda:	41 5d                	pop    r13
    1fdc:	41 5e                	pop    r14
    1fde:	41 5f                	pop    r15
    1fe0:	c3                   	ret
    1fe1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    1fe8:	48 0f a3 f1          	bt     rcx,rsi
    1fec:	72 bb                	jb     1fa9 <matrix_read_csv+0x119>
    1fee:	0f b6 72 01          	movzx  esi,BYTE PTR [rdx+0x1]
    1ff2:	48 83 c2 01          	add    rdx,0x1
    1ff6:	40 84 f6             	test   sil,sil
    1ff9:	75 a5                	jne    1fa0 <matrix_read_csv+0x110>
    1ffb:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
    2000:	48 85 c0             	test   rax,rax
    2003:	74 a4                	je     1fa9 <matrix_read_csv+0x119>
    2005:	4d 85 ed             	test   r13,r13
    2008:	74 9f                	je     1fa9 <matrix_read_csv+0x119>
    200a:	49 f7 e5             	mul    r13
    200d:	70 9a                	jo     1fa9 <matrix_read_csv+0x119>
    200f:	48 c1 e8 3e          	shr    rax,0x3e
    2013:	75 94                	jne    1fa9 <matrix_read_csv+0x119>
    2015:	4c 8b 44 24 28       	mov    r8,QWORD PTR [rsp+0x28]
    201a:	4d 39 06             	cmp    QWORD PTR [r14],r8
    201d:	75 8a                	jne    1fa9 <matrix_read_csv+0x119>
    201f:	4d 39 6e 08          	cmp    QWORD PTR [r14+0x8],r13
    2023:	75 84                	jne    1fa9 <matrix_read_csv+0x119>
    2025:	49 83 7e 10 00       	cmp    QWORD PTR [r14+0x10],0x0
    202a:	0f 84 79 ff ff ff    	je     1fa9 <matrix_read_csv+0x119>
    2030:	48 c7 44 24 18 00 00 	mov    QWORD PTR [rsp+0x18],0x0
    2037:	00 00 
    2039:	4c 8d 4c 24 51       	lea    r9,[rsp+0x51]
    203e:	48 c7 44 24 38 00 00 	mov    QWORD PTR [rsp+0x38],0x0
    2045:	00 00 
    2047:	4c 89 4c 24 30       	mov    QWORD PTR [rsp+0x30],r9
    204c:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
    2051:	48 8b 7c 24 10       	mov    rdi,QWORD PTR [rsp+0x10]
    2056:	be 00 10 00 00       	mov    esi,0x1000
    205b:	e8 b0 f1 ff ff       	call   1210 <fgets@plt>
    2060:	48 85 c0             	test   rax,rax
    2063:	0f 84 40 ff ff ff    	je     1fa9 <matrix_read_csv+0x119>
    2069:	80 7c 24 50 00       	cmp    BYTE PTR [rsp+0x50],0x0
    206e:	74 16                	je     2086 <matrix_read_csv+0x1f6>
    2070:	48 8b 7c 24 30       	mov    rdi,QWORD PTR [rsp+0x30]
    2075:	e8 46 f1 ff ff       	call   11c0 <strlen@plt>
    207a:	48 3d fe 0f 00 00    	cmp    rax,0xffe
    2080:	0f 84 2a 03 00 00    	je     23b0 <matrix_read_csv+0x520>
    2086:	4c 8b 54 24 18       	mov    r10,QWORD PTR [rsp+0x18]
    208b:	4d 8d 5d ff          	lea    r11,[r13-0x1]
    208f:	45 31 c9             	xor    r9d,r9d
    2092:	4c 8b 64 24 10       	mov    r12,QWORD PTR [rsp+0x10]
    2097:	41 83 e3 03          	and    r11d,0x3
    209b:	4c 89 5c 24 08       	mov    QWORD PTR [rsp+0x8],r11
    20a0:	4e 8d 3c 95 00 00 00 	lea    r15,[r10*4+0x0]
    20a7:	00 
    20a8:	0f 84 fb 01 00 00    	je     22a9 <matrix_read_csv+0x419>
    20ae:	c7 03 00 00 00 00    	mov    DWORD PTR [rbx],0x0
    20b4:	48 8d 74 24 48       	lea    rsi,[rsp+0x48]
    20b9:	4c 89 e7             	mov    rdi,r12
    20bc:	e8 1f f1 ff ff       	call   11e0 <strtof@plt>
    20c1:	83 3b 22             	cmp    DWORD PTR [rbx],0x22
    20c4:	0f 84 df fe ff ff    	je     1fa9 <matrix_read_csv+0x119>
    20ca:	48 8b 6c 24 48       	mov    rbp,QWORD PTR [rsp+0x48]
    20cf:	4c 39 e5             	cmp    rbp,r12
    20d2:	0f 84 d1 fe ff ff    	je     1fa9 <matrix_read_csv+0x119>
    20d8:	4d 8b 66 10          	mov    r12,QWORD PTR [r14+0x10]
    20dc:	48 8b 7c 24 18       	mov    rdi,QWORD PTR [rsp+0x18]
    20e1:	41 b9 01 00 00 00    	mov    r9d,0x1
    20e7:	4d 39 e9             	cmp    r9,r13
    20ea:	c4 c1 7a 11 04 bc    	vmovss DWORD PTR [r12+rdi*4],xmm0
    20f0:	0f b6 55 00          	movzx  edx,BYTE PTR [rbp+0x0]
    20f4:	0f 83 03 02 00 00    	jae    22fd <matrix_read_csv+0x46d>
    20fa:	80 fa 2c             	cmp    dl,0x2c
    20fd:	0f 85 a6 fe ff ff    	jne    1fa9 <matrix_read_csv+0x119>
    2103:	48 8b 74 24 08       	mov    rsi,QWORD PTR [rsp+0x8]
    2108:	49 83 c7 04          	add    r15,0x4
    210c:	4c 8d 65 01          	lea    r12,[rbp+0x1]
    2110:	48 83 fe 01          	cmp    rsi,0x1
    2114:	0f 84 8f 01 00 00    	je     22a9 <matrix_read_csv+0x419>
    211a:	48 83 fe 02          	cmp    rsi,0x2
    211e:	74 4b                	je     216b <matrix_read_csv+0x2db>
    2120:	c7 03 00 00 00 00    	mov    DWORD PTR [rbx],0x0
    2126:	48 8d 74 24 48       	lea    rsi,[rsp+0x48]
    212b:	4c 89 e7             	mov    rdi,r12
    212e:	e8 ad f0 ff ff       	call   11e0 <strtof@plt>
    2133:	83 3b 22             	cmp    DWORD PTR [rbx],0x22
    2136:	0f 84 6d fe ff ff    	je     1fa9 <matrix_read_csv+0x119>
    213c:	48 8b 44 24 48       	mov    rax,QWORD PTR [rsp+0x48]
    2141:	4c 39 e0             	cmp    rax,r12
    2144:	0f 84 5f fe ff ff    	je     1fa9 <matrix_read_csv+0x119>
    214a:	49 8b 4e 10          	mov    rcx,QWORD PTR [r14+0x10]
    214e:	41 b9 02 00 00 00    	mov    r9d,0x2
    2154:	c4 a1 7a 11 04 39    	vmovss DWORD PTR [rcx+r15*1],xmm0
    215a:	80 38 2c             	cmp    BYTE PTR [rax],0x2c
    215d:	0f 85 46 fe ff ff    	jne    1fa9 <matrix_read_csv+0x119>
    2163:	49 83 c7 04          	add    r15,0x4
    2167:	4c 8d 60 01          	lea    r12,[rax+0x1]
    216b:	c7 03 00 00 00 00    	mov    DWORD PTR [rbx],0x0
    2171:	48 8d 74 24 48       	lea    rsi,[rsp+0x48]
    2176:	4c 89 e7             	mov    rdi,r12
    2179:	4c 89 4c 24 08       	mov    QWORD PTR [rsp+0x8],r9
    217e:	e8 5d f0 ff ff       	call   11e0 <strtof@plt>
    2183:	83 3b 22             	cmp    DWORD PTR [rbx],0x22
    2186:	0f 84 1d fe ff ff    	je     1fa9 <matrix_read_csv+0x119>
    218c:	4c 8b 44 24 48       	mov    r8,QWORD PTR [rsp+0x48]
    2191:	4d 39 e0             	cmp    r8,r12
    2194:	0f 84 0f fe ff ff    	je     1fa9 <matrix_read_csv+0x119>
    219a:	4d 8b 4e 10          	mov    r9,QWORD PTR [r14+0x10]
    219e:	c4 81 7a 11 04 39    	vmovss DWORD PTR [r9+r15*1],xmm0
    21a4:	4c 8b 4c 24 08       	mov    r9,QWORD PTR [rsp+0x8]
    21a9:	49 83 c1 01          	add    r9,0x1
    21ad:	41 80 38 2c          	cmp    BYTE PTR [r8],0x2c
    21b1:	0f 85 f2 fd ff ff    	jne    1fa9 <matrix_read_csv+0x119>
    21b7:	49 83 c7 04          	add    r15,0x4
    21bb:	4d 8d 60 01          	lea    r12,[r8+0x1]
    21bf:	e9 e5 00 00 00       	jmp    22a9 <matrix_read_csv+0x419>
    21c4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    21c8:	80 fa 2c             	cmp    dl,0x2c
    21cb:	0f 85 d8 fd ff ff    	jne    1fa9 <matrix_read_csv+0x119>
    21d1:	c7 03 00 00 00 00    	mov    DWORD PTR [rbx],0x0
    21d7:	4c 8d 65 01          	lea    r12,[rbp+0x1]
    21db:	48 8d 74 24 48       	lea    rsi,[rsp+0x48]
    21e0:	4c 89 e7             	mov    rdi,r12
    21e3:	e8 f8 ef ff ff       	call   11e0 <strtof@plt>
    21e8:	83 3b 22             	cmp    DWORD PTR [rbx],0x22
    21eb:	0f 84 b8 fd ff ff    	je     1fa9 <matrix_read_csv+0x119>
    21f1:	48 8b 7c 24 48       	mov    rdi,QWORD PTR [rsp+0x48]
    21f6:	4c 39 e7             	cmp    rdi,r12
    21f9:	0f 84 aa fd ff ff    	je     1fa9 <matrix_read_csv+0x119>
    21ff:	49 8b 56 10          	mov    rdx,QWORD PTR [r14+0x10]
    2203:	c4 a1 7a 11 44 3a 04 	vmovss DWORD PTR [rdx+r15*1+0x4],xmm0
    220a:	80 3f 2c             	cmp    BYTE PTR [rdi],0x2c
    220d:	0f 85 96 fd ff ff    	jne    1fa9 <matrix_read_csv+0x119>
    2213:	c7 03 00 00 00 00    	mov    DWORD PTR [rbx],0x0
    2219:	48 8d 6f 01          	lea    rbp,[rdi+0x1]
    221d:	48 8d 74 24 48       	lea    rsi,[rsp+0x48]
    2222:	48 89 ef             	mov    rdi,rbp
    2225:	e8 b6 ef ff ff       	call   11e0 <strtof@plt>
    222a:	83 3b 22             	cmp    DWORD PTR [rbx],0x22
    222d:	0f 84 76 fd ff ff    	je     1fa9 <matrix_read_csv+0x119>
    2233:	48 8b 74 24 48       	mov    rsi,QWORD PTR [rsp+0x48]
    2238:	48 39 ee             	cmp    rsi,rbp
    223b:	0f 84 68 fd ff ff    	je     1fa9 <matrix_read_csv+0x119>
    2241:	49 8b 46 10          	mov    rax,QWORD PTR [r14+0x10]
    2245:	c4 a1 7a 11 44 38 08 	vmovss DWORD PTR [rax+r15*1+0x8],xmm0
    224c:	80 3e 2c             	cmp    BYTE PTR [rsi],0x2c
    224f:	0f 85 54 fd ff ff    	jne    1fa9 <matrix_read_csv+0x119>
    2255:	c7 03 00 00 00 00    	mov    DWORD PTR [rbx],0x0
    225b:	4c 8d 66 01          	lea    r12,[rsi+0x1]
    225f:	48 8d 74 24 48       	lea    rsi,[rsp+0x48]
    2264:	4c 89 e7             	mov    rdi,r12
    2267:	e8 74 ef ff ff       	call   11e0 <strtof@plt>
    226c:	83 3b 22             	cmp    DWORD PTR [rbx],0x22
    226f:	0f 84 34 fd ff ff    	je     1fa9 <matrix_read_csv+0x119>
    2275:	4c 8b 44 24 48       	mov    r8,QWORD PTR [rsp+0x48]
    227a:	4d 39 e0             	cmp    r8,r12
    227d:	0f 84 26 fd ff ff    	je     1fa9 <matrix_read_csv+0x119>
    2283:	49 8b 4e 10          	mov    rcx,QWORD PTR [r14+0x10]
    2287:	4c 8b 4c 24 08       	mov    r9,QWORD PTR [rsp+0x8]
    228c:	c4 a1 7a 11 44 39 0c 	vmovss DWORD PTR [rcx+r15*1+0xc],xmm0
    2293:	49 83 c1 03          	add    r9,0x3
    2297:	41 80 38 2c          	cmp    BYTE PTR [r8],0x2c
    229b:	0f 85 08 fd ff ff    	jne    1fa9 <matrix_read_csv+0x119>
    22a1:	49 83 c7 10          	add    r15,0x10
    22a5:	4d 8d 60 01          	lea    r12,[r8+0x1]
    22a9:	c7 03 00 00 00 00    	mov    DWORD PTR [rbx],0x0
    22af:	48 8d 74 24 48       	lea    rsi,[rsp+0x48]
    22b4:	4c 89 e7             	mov    rdi,r12
    22b7:	4c 89 4c 24 08       	mov    QWORD PTR [rsp+0x8],r9
    22bc:	e8 1f ef ff ff       	call   11e0 <strtof@plt>
    22c1:	83 3b 22             	cmp    DWORD PTR [rbx],0x22
    22c4:	0f 84 df fc ff ff    	je     1fa9 <matrix_read_csv+0x119>
    22ca:	48 8b 6c 24 48       	mov    rbp,QWORD PTR [rsp+0x48]
    22cf:	4c 39 e5             	cmp    rbp,r12
    22d2:	0f 84 d1 fc ff ff    	je     1fa9 <matrix_read_csv+0x119>
    22d8:	4c 8b 5c 24 08       	mov    r11,QWORD PTR [rsp+0x8]
    22dd:	4d 8b 56 10          	mov    r10,QWORD PTR [r14+0x10]
    22e1:	4d 8d 63 01          	lea    r12,[r11+0x1]
    22e5:	c4 81 7a 11 04 3a    	vmovss DWORD PTR [r10+r15*1],xmm0
    22eb:	0f b6 55 00          	movzx  edx,BYTE PTR [rbp+0x0]
    22ef:	4d 39 ec             	cmp    r12,r13
    22f2:	4c 89 64 24 08       	mov    QWORD PTR [rsp+0x8],r12
    22f7:	0f 82 cb fe ff ff    	jb     21c8 <matrix_read_csv+0x338>
    22fd:	84 d2                	test   dl,dl
    22ff:	74 31                	je     2332 <matrix_read_csv+0x4a2>
    2301:	49 c7 c7 ec ff 7f ff 	mov    r15,0xffffffffff7fffec
    2308:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
    230f:	00 
    2310:	83 ea 09             	sub    edx,0x9
    2313:	80 fa 17             	cmp    dl,0x17
    2316:	0f 87 8d fc ff ff    	ja     1fa9 <matrix_read_csv+0x119>
    231c:	49 0f a3 d7          	bt     r15,rdx
    2320:	0f 82 83 fc ff ff    	jb     1fa9 <matrix_read_csv+0x119>
    2326:	0f b6 55 01          	movzx  edx,BYTE PTR [rbp+0x1]
    232a:	48 83 c5 01          	add    rbp,0x1
    232e:	84 d2                	test   dl,dl
    2330:	75 de                	jne    2310 <matrix_read_csv+0x480>
    2332:	48 83 44 24 38 01    	add    QWORD PTR [rsp+0x38],0x1
    2338:	48 8b 6c 24 38       	mov    rbp,QWORD PTR [rsp+0x38]
    233d:	4c 01 6c 24 18       	add    QWORD PTR [rsp+0x18],r13
    2342:	48 3b 6c 24 28       	cmp    rbp,QWORD PTR [rsp+0x28]
    2347:	0f 82 ff fc ff ff    	jb     204c <matrix_read_csv+0x1bc>
    234d:	48 c7 c3 ec ff 7f ff 	mov    rbx,0xffffffffff7fffec
    2354:	4c 8b 74 24 10       	mov    r14,QWORD PTR [rsp+0x10]
    2359:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
    235e:	be 00 10 00 00       	mov    esi,0x1000
    2363:	4c 89 f7             	mov    rdi,r14
    2366:	e8 a5 ee ff ff       	call   1210 <fgets@plt>
    236b:	48 85 c0             	test   rax,rax
    236e:	74 6d                	je     23dd <matrix_read_csv+0x54d>
    2370:	44 0f b6 6c 24 50    	movzx  r13d,BYTE PTR [rsp+0x50]
    2376:	4d 89 f7             	mov    r15,r14
    2379:	45 84 ed             	test   r13b,r13b
    237c:	75 1a                	jne    2398 <matrix_read_csv+0x508>
    237e:	eb d4                	jmp    2354 <matrix_read_csv+0x4c4>
    2380:	4c 0f a3 eb          	bt     rbx,r13
    2384:	0f 82 1f fc ff ff    	jb     1fa9 <matrix_read_csv+0x119>
    238a:	45 0f b6 6f 01       	movzx  r13d,BYTE PTR [r15+0x1]
    238f:	49 83 c7 01          	add    r15,0x1
    2393:	45 84 ed             	test   r13b,r13b
    2396:	74 bc                	je     2354 <matrix_read_csv+0x4c4>
    2398:	41 83 ed 09          	sub    r13d,0x9
    239c:	41 80 fd 17          	cmp    r13b,0x17
    23a0:	0f 87 03 fc ff ff    	ja     1fa9 <matrix_read_csv+0x119>
    23a6:	eb d8                	jmp    2380 <matrix_read_csv+0x4f0>
    23a8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
    23af:	00 
    23b0:	80 bc 24 4e 10 00 00 	cmp    BYTE PTR [rsp+0x104e],0xa
    23b7:	0a 
    23b8:	0f 84 c8 fc ff ff    	je     2086 <matrix_read_csv+0x1f6>
    23be:	eb 09                	jmp    23c9 <matrix_read_csv+0x539>
    23c0:	83 f8 ff             	cmp    eax,0xffffffff
    23c3:	0f 84 e0 fb ff ff    	je     1fa9 <matrix_read_csv+0x119>
    23c9:	48 8b 7c 24 20       	mov    rdi,QWORD PTR [rsp+0x20]
    23ce:	e8 2d ee ff ff       	call   1200 <fgetc@plt>
    23d3:	83 f8 0a             	cmp    eax,0xa
    23d6:	75 e8                	jne    23c0 <matrix_read_csv+0x530>
    23d8:	e9 cc fb ff ff       	jmp    1fa9 <matrix_read_csv+0x119>
    23dd:	48 8b 7c 24 20       	mov    rdi,QWORD PTR [rsp+0x20]
    23e2:	e8 c9 ed ff ff       	call   11b0 <fclose@plt>
    23e7:	31 c0                	xor    eax,eax
    23e9:	e9 ca fb ff ff       	jmp    1fb8 <matrix_read_csv+0x128>
    23ee:	e8 dd ed ff ff       	call   11d0 <__stack_chk_fail@plt>
    23f3:	66 90                	xchg   ax,ax
    23f5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    23fc:	00 00 00 00 

0000000000002400 <matrix_write_csv>:
    2400:	f3 0f 1e fa          	endbr64
    2404:	41 57                	push   r15
    2406:	41 56                	push   r14
    2408:	41 55                	push   r13
    240a:	41 54                	push   r12
    240c:	55                   	push   rbp
    240d:	53                   	push   rbx
    240e:	4c 8d 9c 24 00 00 ff 	lea    r11,[rsp-0x10000]
    2415:	ff 
    2416:	48 81 ec 00 10 00 00 	sub    rsp,0x1000
    241d:	48 83 0c 24 00       	or     QWORD PTR [rsp],0x0
    2422:	4c 39 dc             	cmp    rsp,r11
    2425:	75 ef                	jne    2416 <matrix_write_csv+0x16>
    2427:	48 83 ec 28          	sub    rsp,0x28
    242b:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    2432:	00 00 
    2434:	48 89 84 24 18 00 01 	mov    QWORD PTR [rsp+0x10018],rax
    243b:	00 
    243c:	31 c0                	xor    eax,eax
    243e:	48 85 ff             	test   rdi,rdi
    2441:	0f 84 18 02 00 00    	je     265f <matrix_write_csv+0x25f>
    2447:	48 85 f6             	test   rsi,rsi
    244a:	48 89 f5             	mov    rbp,rsi
    244d:	0f 84 0c 02 00 00    	je     265f <matrix_write_csv+0x25f>
    2453:	48 83 7e 10 00       	cmp    QWORD PTR [rsi+0x10],0x0
    2458:	0f 84 01 02 00 00    	je     265f <matrix_write_csv+0x25f>
    245e:	4c 8b 2e             	mov    r13,QWORD PTR [rsi]
    2461:	48 8b 56 08          	mov    rdx,QWORD PTR [rsi+0x8]
    2465:	4d 85 ed             	test   r13,r13
    2468:	0f 84 f1 01 00 00    	je     265f <matrix_write_csv+0x25f>
    246e:	48 85 d2             	test   rdx,rdx
    2471:	0f 84 e8 01 00 00    	je     265f <matrix_write_csv+0x25f>
    2477:	48 89 d0             	mov    rax,rdx
    247a:	49 f7 e5             	mul    r13
    247d:	48 89 04 24          	mov    QWORD PTR [rsp],rax
    2481:	0f 80 d8 01 00 00    	jo     265f <matrix_write_csv+0x25f>
    2487:	49 89 c7             	mov    r15,rax
    248a:	48 c1 e8 3e          	shr    rax,0x3e
    248e:	0f 85 cb 01 00 00    	jne    265f <matrix_write_csv+0x25f>
    2494:	48 8d 35 fc 0c 00 00 	lea    rsi,[rip+0xcfc]        # 3197 <_IO_stdin_used+0x197>
    249b:	e8 b0 ed ff ff       	call   1250 <fopen@plt>
    24a0:	48 85 c0             	test   rax,rax
    24a3:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
    24a8:	49 89 c6             	mov    r14,rax
    24ab:	0f 84 ae 01 00 00    	je     265f <matrix_write_csv+0x25f>
    24b1:	4c 8d 64 24 10       	lea    r12,[rsp+0x10]
    24b6:	48 83 ec 08          	sub    rsp,0x8
    24ba:	ff 75 08             	push   QWORD PTR [rbp+0x8]
    24bd:	4c 8b 4d 00          	mov    r9,QWORD PTR [rbp+0x0]
    24c1:	b9 00 00 01 00       	mov    ecx,0x10000
    24c6:	ba 02 00 00 00       	mov    edx,0x2
    24cb:	4c 89 e7             	mov    rdi,r12
    24ce:	31 c0                	xor    eax,eax
    24d0:	4c 8d 05 c3 0c 00 00 	lea    r8,[rip+0xcc3]        # 319a <_IO_stdin_used+0x19a>
    24d7:	be 00 00 01 00       	mov    esi,0x10000
    24dc:	e8 7f ec ff ff       	call   1160 <__snprintf_chk@plt>
    24e1:	4c 89 f1             	mov    rcx,r14
    24e4:	be 01 00 00 00       	mov    esi,0x1
    24e9:	4c 89 e7             	mov    rdi,r12
    24ec:	48 63 d8             	movsxd rbx,eax
    24ef:	48 89 da             	mov    rdx,rbx
    24f2:	e8 69 ed ff ff       	call   1260 <fwrite@plt>
    24f7:	5a                   	pop    rdx
    24f8:	59                   	pop    rcx
    24f9:	48 39 c3             	cmp    rbx,rax
    24fc:	0f 85 53 01 00 00    	jne    2655 <matrix_write_csv+0x255>
    2502:	45 31 ed             	xor    r13d,r13d
    2505:	31 db                	xor    ebx,ebx
    2507:	4d 85 ff             	test   r15,r15
    250a:	0f 84 35 01 00 00    	je     2645 <matrix_write_csv+0x245>
    2510:	41 83 e7 01          	and    r15d,0x1
    2514:	4c 8d 35 88 0c 00 00 	lea    r14,[rip+0xc88]        # 31a3 <_IO_stdin_used+0x1a3>
    251b:	0f 85 6f 01 00 00    	jne    2690 <matrix_write_csv+0x290>
    2521:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    2528:	4d 8d 7d 01          	lea    r15,[r13+0x1]
    252c:	31 d2                	xor    edx,edx
    252e:	48 8b 7d 10          	mov    rdi,QWORD PTR [rbp+0x10]
    2532:	be 00 00 01 00       	mov    esi,0x10000
    2537:	4c 89 f8             	mov    rax,r15
    253a:	4c 8d 0d 54 0c 00 00 	lea    r9,[rip+0xc54]        # 3195 <_IO_stdin_used+0x195>
    2541:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
    2545:	48 f7 75 08          	div    QWORD PTR [rbp+0x8]
    2549:	c4 a1 72 5a 04 af    	vcvtss2sd xmm0,xmm1,DWORD PTR [rdi+r13*4]
    254f:	4c 8d 05 4f 0c 00 00 	lea    r8,[rip+0xc4f]        # 31a5 <_IO_stdin_used+0x1a5>
    2556:	49 8d 3c 1c          	lea    rdi,[r12+rbx*1]
    255a:	b8 01 00 00 00       	mov    eax,0x1
    255f:	48 85 d2             	test   rdx,rdx
    2562:	ba 02 00 00 00       	mov    edx,0x2
    2567:	4d 0f 44 ce          	cmove  r9,r14
    256b:	48 29 de             	sub    rsi,rbx
    256e:	48 89 f1             	mov    rcx,rsi
    2571:	e8 ea eb ff ff       	call   1160 <__snprintf_chk@plt>
    2576:	48 98                	cdqe
    2578:	48 01 c3             	add    rbx,rax
    257b:	48 81 fb ff 7f 00 00 	cmp    rbx,0x7fff
    2582:	76 20                	jbe    25a4 <matrix_write_csv+0x1a4>
    2584:	48 8b 4c 24 08       	mov    rcx,QWORD PTR [rsp+0x8]
    2589:	48 89 da             	mov    rdx,rbx
    258c:	be 01 00 00 00       	mov    esi,0x1
    2591:	4c 89 e7             	mov    rdi,r12
    2594:	e8 c7 ec ff ff       	call   1260 <fwrite@plt>
    2599:	48 39 d8             	cmp    rax,rbx
    259c:	0f 85 b3 00 00 00    	jne    2655 <matrix_write_csv+0x255>
    25a2:	31 db                	xor    ebx,ebx
    25a4:	4d 8d 6f 01          	lea    r13,[r15+0x1]
    25a8:	31 d2                	xor    edx,edx
    25aa:	4c 8b 45 10          	mov    r8,QWORD PTR [rbp+0x10]
    25ae:	be 00 00 01 00       	mov    esi,0x10000
    25b3:	4c 89 e8             	mov    rax,r13
    25b6:	4c 8d 0d d8 0b 00 00 	lea    r9,[rip+0xbd8]        # 3195 <_IO_stdin_used+0x195>
    25bd:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
    25c1:	48 f7 75 08          	div    QWORD PTR [rbp+0x8]
    25c5:	c4 81 6a 5a 04 b8    	vcvtss2sd xmm0,xmm2,DWORD PTR [r8+r15*4]
    25cb:	49 8d 3c 1c          	lea    rdi,[r12+rbx*1]
    25cf:	4c 8d 05 cf 0b 00 00 	lea    r8,[rip+0xbcf]        # 31a5 <_IO_stdin_used+0x1a5>
    25d6:	b8 01 00 00 00       	mov    eax,0x1
    25db:	48 85 d2             	test   rdx,rdx
    25de:	ba 02 00 00 00       	mov    edx,0x2
    25e3:	4d 0f 44 ce          	cmove  r9,r14
    25e7:	48 29 de             	sub    rsi,rbx
    25ea:	48 89 f1             	mov    rcx,rsi
    25ed:	e8 6e eb ff ff       	call   1160 <__snprintf_chk@plt>
    25f2:	48 98                	cdqe
    25f4:	48 01 c3             	add    rbx,rax
    25f7:	48 81 fb ff 7f 00 00 	cmp    rbx,0x7fff
    25fe:	76 1c                	jbe    261c <matrix_write_csv+0x21c>
    2600:	48 8b 4c 24 08       	mov    rcx,QWORD PTR [rsp+0x8]
    2605:	48 89 da             	mov    rdx,rbx
    2608:	be 01 00 00 00       	mov    esi,0x1
    260d:	4c 89 e7             	mov    rdi,r12
    2610:	e8 4b ec ff ff       	call   1260 <fwrite@plt>
    2615:	48 39 d8             	cmp    rax,rbx
    2618:	75 3b                	jne    2655 <matrix_write_csv+0x255>
    261a:	31 db                	xor    ebx,ebx
    261c:	4c 3b 2c 24          	cmp    r13,QWORD PTR [rsp]
    2620:	0f 85 02 ff ff ff    	jne    2528 <matrix_write_csv+0x128>
    2626:	48 85 db             	test   rbx,rbx
    2629:	74 1a                	je     2645 <matrix_write_csv+0x245>
    262b:	48 8b 4c 24 08       	mov    rcx,QWORD PTR [rsp+0x8]
    2630:	48 89 da             	mov    rdx,rbx
    2633:	be 01 00 00 00       	mov    esi,0x1
    2638:	4c 89 e7             	mov    rdi,r12
    263b:	e8 20 ec ff ff       	call   1260 <fwrite@plt>
    2640:	48 39 d8             	cmp    rax,rbx
    2643:	75 10                	jne    2655 <matrix_write_csv+0x255>
    2645:	48 8b 7c 24 08       	mov    rdi,QWORD PTR [rsp+0x8]
    264a:	e8 61 eb ff ff       	call   11b0 <fclose@plt>
    264f:	f7 d8                	neg    eax
    2651:	19 c0                	sbb    eax,eax
    2653:	eb 0f                	jmp    2664 <matrix_write_csv+0x264>
    2655:	48 8b 7c 24 08       	mov    rdi,QWORD PTR [rsp+0x8]
    265a:	e8 51 eb ff ff       	call   11b0 <fclose@plt>
    265f:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2664:	48 8b 94 24 18 00 01 	mov    rdx,QWORD PTR [rsp+0x10018]
    266b:	00 
    266c:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    2673:	00 00 
    2675:	75 7a                	jne    26f1 <matrix_write_csv+0x2f1>
    2677:	48 81 c4 28 00 01 00 	add    rsp,0x10028
    267e:	5b                   	pop    rbx
    267f:	5d                   	pop    rbp
    2680:	41 5c                	pop    r12
    2682:	41 5d                	pop    r13
    2684:	41 5e                	pop    r14
    2686:	41 5f                	pop    r15
    2688:	c3                   	ret
    2689:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    2690:	41 bd 01 00 00 00    	mov    r13d,0x1
    2696:	31 d2                	xor    edx,edx
    2698:	48 8b 4d 10          	mov    rcx,QWORD PTR [rbp+0x10]
    269c:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
    26a0:	4c 89 e8             	mov    rax,r13
    26a3:	4c 8d 0d eb 0a 00 00 	lea    r9,[rip+0xaeb]        # 3195 <_IO_stdin_used+0x195>
    26aa:	be 00 00 01 00       	mov    esi,0x10000
    26af:	4c 89 e7             	mov    rdi,r12
    26b2:	48 f7 75 08          	div    QWORD PTR [rbp+0x8]
    26b6:	c5 e2 5a 01          	vcvtss2sd xmm0,xmm3,DWORD PTR [rcx]
    26ba:	4c 8d 05 e4 0a 00 00 	lea    r8,[rip+0xae4]        # 31a5 <_IO_stdin_used+0x1a5>
    26c1:	b9 00 00 01 00       	mov    ecx,0x10000
    26c6:	b8 01 00 00 00       	mov    eax,0x1
    26cb:	48 85 d2             	test   rdx,rdx
    26ce:	ba 02 00 00 00       	mov    edx,0x2
    26d3:	4d 0f 44 ce          	cmove  r9,r14
    26d7:	e8 84 ea ff ff       	call   1160 <__snprintf_chk@plt>
    26dc:	48 63 d8             	movsxd rbx,eax
    26df:	48 81 fb ff 7f 00 00 	cmp    rbx,0x7fff
    26e6:	0f 87 14 ff ff ff    	ja     2600 <matrix_write_csv+0x200>
    26ec:	e9 2b ff ff ff       	jmp    261c <matrix_write_csv+0x21c>
    26f1:	e8 da ea ff ff       	call   11d0 <__stack_chk_fail@plt>
    26f6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    26fd:	00 00 00 

0000000000002700 <matrix_write_bin>:
    2700:	f3 0f 1e fa          	endbr64
    2704:	41 56                	push   r14
    2706:	41 55                	push   r13
    2708:	41 54                	push   r12
    270a:	55                   	push   rbp
    270b:	53                   	push   rbx
    270c:	48 83 ec 20          	sub    rsp,0x20
    2710:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    2717:	00 00 
    2719:	48 89 44 24 18       	mov    QWORD PTR [rsp+0x18],rax
    271e:	31 c0                	xor    eax,eax
    2720:	48 85 ff             	test   rdi,rdi
    2723:	0f 84 d6 00 00 00    	je     27ff <matrix_write_bin+0xff>
    2729:	48 85 f6             	test   rsi,rsi
    272c:	49 89 f6             	mov    r14,rsi
    272f:	0f 84 ca 00 00 00    	je     27ff <matrix_write_bin+0xff>
    2735:	48 83 7e 10 00       	cmp    QWORD PTR [rsi+0x10],0x0
    273a:	0f 84 bf 00 00 00    	je     27ff <matrix_write_bin+0xff>
    2740:	4c 8b 26             	mov    r12,QWORD PTR [rsi]
    2743:	48 8b 56 08          	mov    rdx,QWORD PTR [rsi+0x8]
    2747:	4d 85 e4             	test   r12,r12
    274a:	0f 84 af 00 00 00    	je     27ff <matrix_write_bin+0xff>
    2750:	48 85 d2             	test   rdx,rdx
    2753:	0f 84 a6 00 00 00    	je     27ff <matrix_write_bin+0xff>
    2759:	48 89 d0             	mov    rax,rdx
    275c:	49 f7 e4             	mul    r12
    275f:	40 0f 90 c5          	seto   bpl
    2763:	49 89 c4             	mov    r12,rax
    2766:	40 0f b6 ed          	movzx  ebp,bpl
    276a:	0f 80 8f 00 00 00    	jo     27ff <matrix_write_bin+0xff>
    2770:	48 c1 e8 3e          	shr    rax,0x3e
    2774:	0f 85 85 00 00 00    	jne    27ff <matrix_write_bin+0xff>
    277a:	48 8d 35 16 0a 00 00 	lea    rsi,[rip+0xa16]        # 3197 <_IO_stdin_used+0x197>
    2781:	e8 ca ea ff ff       	call   1250 <fopen@plt>
    2786:	48 85 c0             	test   rax,rax
    2789:	49 89 c5             	mov    r13,rax
    278c:	74 71                	je     27ff <matrix_write_bin+0xff>
    278e:	c4 c1 7a 6f 06       	vmovdqu xmm0,XMMWORD PTR [r14]
    2793:	48 89 e7             	mov    rdi,rsp
    2796:	48 89 c1             	mov    rcx,rax
    2799:	ba 02 00 00 00       	mov    edx,0x2
    279e:	be 08 00 00 00       	mov    esi,0x8
    27a3:	c5 f9 7f 04 24       	vmovdqa XMMWORD PTR [rsp],xmm0
    27a8:	e8 b3 ea ff ff       	call   1260 <fwrite@plt>
    27ad:	48 83 f8 02          	cmp    rax,0x2
    27b1:	75 44                	jne    27f7 <matrix_write_bin+0xf7>
    27b3:	4d 85 e4             	test   r12,r12
    27b6:	75 10                	jne    27c8 <matrix_write_bin+0xc8>
    27b8:	eb 6e                	jmp    2828 <matrix_write_bin+0x128>
    27ba:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
    27c0:	48 01 dd             	add    rbp,rbx
    27c3:	4c 39 e5             	cmp    rbp,r12
    27c6:	73 60                	jae    2828 <matrix_write_bin+0x128>
    27c8:	4c 89 e3             	mov    rbx,r12
    27cb:	b9 00 40 00 00       	mov    ecx,0x4000
    27d0:	49 8b 76 10          	mov    rsi,QWORD PTR [r14+0x10]
    27d4:	48 29 eb             	sub    rbx,rbp
    27d7:	48 39 cb             	cmp    rbx,rcx
    27da:	48 8d 3c ae          	lea    rdi,[rsi+rbp*4]
    27de:	be 04 00 00 00       	mov    esi,0x4
    27e3:	48 0f 47 d9          	cmova  rbx,rcx
    27e7:	4c 89 e9             	mov    rcx,r13
    27ea:	48 89 da             	mov    rdx,rbx
    27ed:	e8 6e ea ff ff       	call   1260 <fwrite@plt>
    27f2:	48 39 c3             	cmp    rbx,rax
    27f5:	74 c9                	je     27c0 <matrix_write_bin+0xc0>
    27f7:	4c 89 ef             	mov    rdi,r13
    27fa:	e8 b1 e9 ff ff       	call   11b0 <fclose@plt>
    27ff:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2804:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    2808:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
    280d:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    2814:	00 00 
    2816:	75 1e                	jne    2836 <matrix_write_bin+0x136>
    2818:	48 83 c4 20          	add    rsp,0x20
    281c:	5b                   	pop    rbx
    281d:	5d                   	pop    rbp
    281e:	41 5c                	pop    r12
    2820:	41 5d                	pop    r13
    2822:	41 5e                	pop    r14
    2824:	c3                   	ret
    2825:	0f 1f 00             	nop    DWORD PTR [rax]
    2828:	4c 89 ef             	mov    rdi,r13
    282b:	e8 80 e9 ff ff       	call   11b0 <fclose@plt>
    2830:	f7 d8                	neg    eax
    2832:	19 c0                	sbb    eax,eax
    2834:	eb d2                	jmp    2808 <matrix_write_bin+0x108>
    2836:	e8 95 e9 ff ff       	call   11d0 <__stack_chk_fail@plt>
    283b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]

0000000000002840 <matrix_read_bin>:
    2840:	f3 0f 1e fa          	endbr64
    2844:	41 56                	push   r14
    2846:	41 55                	push   r13
    2848:	41 54                	push   r12
    284a:	55                   	push   rbp
    284b:	53                   	push   rbx
    284c:	48 83 ec 30          	sub    rsp,0x30
    2850:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    2857:	00 00 
    2859:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
    285e:	31 c0                	xor    eax,eax
    2860:	48 85 ff             	test   rdi,rdi
    2863:	0f 84 ce 00 00 00    	je     2937 <matrix_read_bin+0xf7>
    2869:	48 85 f6             	test   rsi,rsi
    286c:	49 89 f6             	mov    r14,rsi
    286f:	0f 84 c2 00 00 00    	je     2937 <matrix_read_bin+0xf7>
    2875:	48 83 7e 10 00       	cmp    QWORD PTR [rsi+0x10],0x0
    287a:	0f 84 b7 00 00 00    	je     2937 <matrix_read_bin+0xf7>
    2880:	48 8d 35 0b 09 00 00 	lea    rsi,[rip+0x90b]        # 3192 <_IO_stdin_used+0x192>
    2887:	e8 c4 e9 ff ff       	call   1250 <fopen@plt>
    288c:	48 85 c0             	test   rax,rax
    288f:	49 89 c5             	mov    r13,rax
    2892:	0f 84 9f 00 00 00    	je     2937 <matrix_read_bin+0xf7>
    2898:	48 8d 7c 24 10       	lea    rdi,[rsp+0x10]
    289d:	48 89 c1             	mov    rcx,rax
    28a0:	ba 02 00 00 00       	mov    edx,0x2
    28a5:	be 08 00 00 00       	mov    esi,0x8
    28aa:	e8 e1 e8 ff ff       	call   1190 <fread@plt>
    28af:	48 83 f8 02          	cmp    rax,0x2
    28b3:	75 7a                	jne    292f <matrix_read_bin+0xef>
    28b5:	48 8b 4c 24 10       	mov    rcx,QWORD PTR [rsp+0x10]
    28ba:	48 8b 74 24 18       	mov    rsi,QWORD PTR [rsp+0x18]
    28bf:	48 85 c9             	test   rcx,rcx
    28c2:	74 6b                	je     292f <matrix_read_bin+0xef>
    28c4:	48 85 f6             	test   rsi,rsi
    28c7:	74 66                	je     292f <matrix_read_bin+0xef>
    28c9:	48 89 c8             	mov    rax,rcx
    28cc:	48 f7 e6             	mul    rsi
    28cf:	40 0f 90 c5          	seto   bpl
    28d3:	49 89 c4             	mov    r12,rax
    28d6:	40 0f b6 ed          	movzx  ebp,bpl
    28da:	70 53                	jo     292f <matrix_read_bin+0xef>
    28dc:	48 c1 e8 3e          	shr    rax,0x3e
    28e0:	75 4d                	jne    292f <matrix_read_bin+0xef>
    28e2:	49 39 0e             	cmp    QWORD PTR [r14],rcx
    28e5:	75 48                	jne    292f <matrix_read_bin+0xef>
    28e7:	49 39 76 08          	cmp    QWORD PTR [r14+0x8],rsi
    28eb:	75 42                	jne    292f <matrix_read_bin+0xef>
    28ed:	4d 85 e4             	test   r12,r12
    28f0:	75 0e                	jne    2900 <matrix_read_bin+0xc0>
    28f2:	eb 6c                	jmp    2960 <matrix_read_bin+0x120>
    28f4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    28f8:	48 01 dd             	add    rbp,rbx
    28fb:	4c 39 e5             	cmp    rbp,r12
    28fe:	73 60                	jae    2960 <matrix_read_bin+0x120>
    2900:	4c 89 e3             	mov    rbx,r12
    2903:	ba 00 40 00 00       	mov    edx,0x4000
    2908:	49 8b 7e 10          	mov    rdi,QWORD PTR [r14+0x10]
    290c:	4c 89 e9             	mov    rcx,r13
    290f:	48 29 eb             	sub    rbx,rbp
    2912:	be 04 00 00 00       	mov    esi,0x4
    2917:	48 39 d3             	cmp    rbx,rdx
    291a:	48 8d 3c af          	lea    rdi,[rdi+rbp*4]
    291e:	48 0f 47 da          	cmova  rbx,rdx
    2922:	48 89 da             	mov    rdx,rbx
    2925:	e8 66 e8 ff ff       	call   1190 <fread@plt>
    292a:	48 39 c3             	cmp    rbx,rax
    292d:	74 c9                	je     28f8 <matrix_read_bin+0xb8>
    292f:	4c 89 ef             	mov    rdi,r13
    2932:	e8 79 e8 ff ff       	call   11b0 <fclose@plt>
    2937:	b8 ff ff ff ff       	mov    eax,0xffffffff
    293c:	48 8b 54 24 28       	mov    rdx,QWORD PTR [rsp+0x28]
    2941:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    2948:	00 00 
    294a:	75 3c                	jne    2988 <matrix_read_bin+0x148>
    294c:	48 83 c4 30          	add    rsp,0x30
    2950:	5b                   	pop    rbx
    2951:	5d                   	pop    rbp
    2952:	41 5c                	pop    r12
    2954:	41 5d                	pop    r13
    2956:	41 5e                	pop    r14
    2958:	c3                   	ret
    2959:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    2960:	48 8d 7c 24 0f       	lea    rdi,[rsp+0xf]
    2965:	4c 89 e9             	mov    rcx,r13
    2968:	ba 01 00 00 00       	mov    edx,0x1
    296d:	be 01 00 00 00       	mov    esi,0x1
    2972:	e8 19 e8 ff ff       	call   1190 <fread@plt>
    2977:	48 85 c0             	test   rax,rax
    297a:	75 b3                	jne    292f <matrix_read_bin+0xef>
    297c:	4c 89 ef             	mov    rdi,r13
    297f:	e8 2c e8 ff ff       	call   11b0 <fclose@plt>
    2984:	31 c0                	xor    eax,eax
    2986:	eb b4                	jmp    293c <matrix_read_bin+0xfc>
    2988:	e8 43 e8 ff ff       	call   11d0 <__stack_chk_fail@plt>
    298d:	0f 1f 00             	nop    DWORD PTR [rax]

0000000000002990 <matrix_validate_bin>:
    2990:	f3 0f 1e fa          	endbr64
    2994:	41 56                	push   r14
    2996:	41 55                	push   r13
    2998:	41 54                	push   r12
    299a:	55                   	push   rbp
    299b:	53                   	push   rbx
    299c:	4c 8d 9c 24 00 00 ff 	lea    r11,[rsp-0x10000]
    29a3:	ff 
    29a4:	48 81 ec 00 10 00 00 	sub    rsp,0x1000
    29ab:	48 83 0c 24 00       	or     QWORD PTR [rsp],0x0
    29b0:	4c 39 dc             	cmp    rsp,r11
    29b3:	75 ef                	jne    29a4 <matrix_validate_bin+0x14>
    29b5:	48 83 ec 30          	sub    rsp,0x30
    29b9:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    29c0:	00 00 
    29c2:	48 89 84 24 28 00 01 	mov    QWORD PTR [rsp+0x10028],rax
    29c9:	00 
    29ca:	31 c0                	xor    eax,eax
    29cc:	48 85 ff             	test   rdi,rdi
    29cf:	0f 84 a7 00 00 00    	je     2a7c <matrix_validate_bin+0xec>
    29d5:	48 8d 35 b6 07 00 00 	lea    rsi,[rip+0x7b6]        # 3192 <_IO_stdin_used+0x192>
    29dc:	e8 6f e8 ff ff       	call   1250 <fopen@plt>
    29e1:	48 85 c0             	test   rax,rax
    29e4:	49 89 c4             	mov    r12,rax
    29e7:	0f 84 8f 00 00 00    	je     2a7c <matrix_validate_bin+0xec>
    29ed:	48 8d 7c 24 10       	lea    rdi,[rsp+0x10]
    29f2:	48 89 c1             	mov    rcx,rax
    29f5:	ba 02 00 00 00       	mov    edx,0x2
    29fa:	be 08 00 00 00       	mov    esi,0x8
    29ff:	e8 8c e7 ff ff       	call   1190 <fread@plt>
    2a04:	48 83 f8 02          	cmp    rax,0x2
    2a08:	75 6a                	jne    2a74 <matrix_validate_bin+0xe4>
    2a0a:	4c 8b 74 24 10       	mov    r14,QWORD PTR [rsp+0x10]
    2a0f:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
    2a14:	4d 85 f6             	test   r14,r14
    2a17:	74 5b                	je     2a74 <matrix_validate_bin+0xe4>
    2a19:	48 85 d2             	test   rdx,rdx
    2a1c:	74 56                	je     2a74 <matrix_validate_bin+0xe4>
    2a1e:	4c 89 f0             	mov    rax,r14
    2a21:	48 f7 e2             	mul    rdx
    2a24:	40 0f 90 c5          	seto   bpl
    2a28:	49 89 c5             	mov    r13,rax
    2a2b:	44 0f b6 f5          	movzx  r14d,bpl
    2a2f:	70 43                	jo     2a74 <matrix_validate_bin+0xe4>
    2a31:	48 c1 e8 3e          	shr    rax,0x3e
    2a35:	75 3d                	jne    2a74 <matrix_validate_bin+0xe4>
    2a37:	4d 85 ed             	test   r13,r13
    2a3a:	75 0c                	jne    2a48 <matrix_validate_bin+0xb8>
    2a3c:	eb 6a                	jmp    2aa8 <matrix_validate_bin+0x118>
    2a3e:	66 90                	xchg   ax,ax
    2a40:	49 01 de             	add    r14,rbx
    2a43:	4d 39 ee             	cmp    r14,r13
    2a46:	73 60                	jae    2aa8 <matrix_validate_bin+0x118>
    2a48:	4c 89 eb             	mov    rbx,r13
    2a4b:	b9 00 40 00 00       	mov    ecx,0x4000
    2a50:	be 04 00 00 00       	mov    esi,0x4
    2a55:	4c 29 f3             	sub    rbx,r14
    2a58:	48 8d 7c 24 20       	lea    rdi,[rsp+0x20]
    2a5d:	48 39 cb             	cmp    rbx,rcx
    2a60:	48 0f 47 d9          	cmova  rbx,rcx
    2a64:	4c 89 e1             	mov    rcx,r12
    2a67:	48 89 da             	mov    rdx,rbx
    2a6a:	e8 21 e7 ff ff       	call   1190 <fread@plt>
    2a6f:	48 39 c3             	cmp    rbx,rax
    2a72:	74 cc                	je     2a40 <matrix_validate_bin+0xb0>
    2a74:	4c 89 e7             	mov    rdi,r12
    2a77:	e8 34 e7 ff ff       	call   11b0 <fclose@plt>
    2a7c:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2a81:	48 8b 94 24 28 00 01 	mov    rdx,QWORD PTR [rsp+0x10028]
    2a88:	00 
    2a89:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    2a90:	00 00 
    2a92:	75 3c                	jne    2ad0 <matrix_validate_bin+0x140>
    2a94:	48 81 c4 30 00 01 00 	add    rsp,0x10030
    2a9b:	5b                   	pop    rbx
    2a9c:	5d                   	pop    rbp
    2a9d:	41 5c                	pop    r12
    2a9f:	41 5d                	pop    r13
    2aa1:	41 5e                	pop    r14
    2aa3:	c3                   	ret
    2aa4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    2aa8:	48 8d 7c 24 0f       	lea    rdi,[rsp+0xf]
    2aad:	4c 89 e1             	mov    rcx,r12
    2ab0:	ba 01 00 00 00       	mov    edx,0x1
    2ab5:	be 01 00 00 00       	mov    esi,0x1
    2aba:	e8 d1 e6 ff ff       	call   1190 <fread@plt>
    2abf:	48 85 c0             	test   rax,rax
    2ac2:	75 b0                	jne    2a74 <matrix_validate_bin+0xe4>
    2ac4:	4c 89 e7             	mov    rdi,r12
    2ac7:	e8 e4 e6 ff ff       	call   11b0 <fclose@plt>
    2acc:	31 c0                	xor    eax,eax
    2ace:	eb b1                	jmp    2a81 <matrix_validate_bin+0xf1>
    2ad0:	e8 fb e6 ff ff       	call   11d0 <__stack_chk_fail@plt>

Disassembly of section .fini:

0000000000002ad8 <_fini>:
    2ad8:	f3 0f 1e fa          	endbr64
    2adc:	48 83 ec 08          	sub    rsp,0x8
    2ae0:	48 83 c4 08          	add    rsp,0x8
    2ae4:	c3                   	ret
