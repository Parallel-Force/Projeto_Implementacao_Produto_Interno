
matmul_fast:     file format elf64-x86-64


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
    12a0:	48 81 ec e0 00 00 00 	sub    rsp,0xe0
    12a7:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    12ae:	00 00 
    12b0:	48 89 45 c8          	mov    QWORD PTR [rbp-0x38],rax
    12b4:	31 c0                	xor    eax,eax
    12b6:	83 ff 04             	cmp    edi,0x4
    12b9:	74 4c                	je     1307 <main+0x87>
    12bb:	48 8b 0e             	mov    rcx,QWORD PTR [rsi]
    12be:	48 8b 3d 5b 3d 00 00 	mov    rdi,QWORD PTR [rip+0x3d5b]        # 5020 <stderr@GLIBC_2.2.5>
    12c5:	48 8d 15 3c 1d 00 00 	lea    rdx,[rip+0x1d3c]        # 3008 <_IO_stdin_used+0x8>
    12cc:	be 02 00 00 00       	mov    esi,0x2
    12d1:	e8 9a ff ff ff       	call   1270 <__fprintf_chk@plt>
    12d6:	41 bc 01 00 00 00    	mov    r12d,0x1
    12dc:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
    12e0:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    12e7:	00 00 
    12e9:	0f 85 3d 0a 00 00    	jne    1d2c <main+0xaac>
    12ef:	48 8d 65 d0          	lea    rsp,[rbp-0x30]
    12f3:	44 89 e0             	mov    eax,r12d
    12f6:	5b                   	pop    rbx
    12f7:	41 58                	pop    r8
    12f9:	41 5c                	pop    r12
    12fb:	41 5d                	pop    r13
    12fd:	41 5e                	pop    r14
    12ff:	41 5f                	pop    r15
    1301:	5d                   	pop    rbp
    1302:	49 8d 60 f8          	lea    rsp,[r8-0x8]
    1306:	c3                   	ret
    1307:	48 8b 46 18          	mov    rax,QWORD PTR [rsi+0x18]
    130b:	48 8d 5d 90          	lea    rbx,[rbp-0x70]
    130f:	4c 8b 76 08          	mov    r14,QWORD PTR [rsi+0x8]
    1313:	bf 01 00 00 00       	mov    edi,0x1
    1318:	4c 8b 7e 10          	mov    r15,QWORD PTR [rsi+0x10]
    131c:	48 89 de             	mov    rsi,rbx
    131f:	4c 8d 2d 6c 1e 00 00 	lea    r13,[rip+0x1e6c]        # 3192 <_IO_stdin_used+0x192>
    1326:	48 89 85 70 ff ff ff 	mov    QWORD PTR [rbp-0x90],rax
    132d:	e8 6e fe ff ff       	call   11a0 <clock_gettime@plt>
    1332:	48 8b 55 90          	mov    rdx,QWORD PTR [rbp-0x70]
    1336:	4c 89 ee             	mov    rsi,r13
    1339:	48 8b 4d 98          	mov    rcx,QWORD PTR [rbp-0x68]
    133d:	4c 89 f7             	mov    rdi,r14
    1340:	48 89 95 68 ff ff ff 	mov    QWORD PTR [rbp-0x98],rdx
    1347:	48 89 8d 60 ff ff ff 	mov    QWORD PTR [rbp-0xa0],rcx
    134e:	e8 fd fe ff ff       	call   1250 <fopen@plt>
    1353:	49 89 c4             	mov    r12,rax
    1356:	48 85 c0             	test   rax,rax
    1359:	0f 84 ab 09 00 00    	je     1d0a <main+0xa8a>
    135f:	4c 89 ee             	mov    rsi,r13
    1362:	4c 89 ff             	mov    rdi,r15
    1365:	e8 e6 fe ff ff       	call   1250 <fopen@plt>
    136a:	49 89 c5             	mov    r13,rax
    136d:	48 85 c0             	test   rax,rax
    1370:	0f 84 bb 09 00 00    	je     1d31 <main+0xab1>
    1376:	4c 89 e1             	mov    rcx,r12
    1379:	48 8d 7d a0          	lea    rdi,[rbp-0x60]
    137d:	ba 02 00 00 00       	mov    edx,0x2
    1382:	be 08 00 00 00       	mov    esi,0x8
    1387:	e8 04 fe ff ff       	call   1190 <fread@plt>
    138c:	4c 89 f1             	mov    rcx,r14
    138f:	48 83 f8 02          	cmp    rax,0x2
    1393:	75 6d                	jne    1402 <main+0x182>
    1395:	48 8d 7d b0          	lea    rdi,[rbp-0x50]
    1399:	4c 89 e9             	mov    rcx,r13
    139c:	ba 02 00 00 00       	mov    edx,0x2
    13a1:	be 08 00 00 00       	mov    esi,0x8
    13a6:	e8 e5 fd ff ff       	call   1190 <fread@plt>
    13ab:	48 83 f8 02          	cmp    rax,0x2
    13af:	75 4e                	jne    13ff <main+0x17f>
    13b1:	4c 89 e7             	mov    rdi,r12
    13b4:	e8 f7 fd ff ff       	call   11b0 <fclose@plt>
    13b9:	4c 89 ef             	mov    rdi,r13
    13bc:	e8 ef fd ff ff       	call   11b0 <fclose@plt>
    13c1:	4c 8b 65 a8          	mov    r12,QWORD PTR [rbp-0x58]
    13c5:	4c 8b 4d b0          	mov    r9,QWORD PTR [rbp-0x50]
    13c9:	4c 8b 6d a0          	mov    r13,QWORD PTR [rbp-0x60]
    13cd:	48 8b 75 b8          	mov    rsi,QWORD PTR [rbp-0x48]
    13d1:	4d 39 cc             	cmp    r12,r9
    13d4:	74 5b                	je     1431 <main+0x1b1>
    13d6:	50                   	push   rax
    13d7:	48 8b 3d 42 3c 00 00 	mov    rdi,QWORD PTR [rip+0x3c42]        # 5020 <stderr@GLIBC_2.2.5>
    13de:	56                   	push   rsi
    13df:	4c 89 e9             	mov    rcx,r13
    13e2:	48 8d 15 a7 1c 00 00 	lea    rdx,[rip+0x1ca7]        # 3090 <_IO_stdin_used+0x90>
    13e9:	4d 89 e0             	mov    r8,r12
    13ec:	be 02 00 00 00       	mov    esi,0x2
    13f1:	31 c0                	xor    eax,eax
    13f3:	e8 78 fe ff ff       	call   1270 <__fprintf_chk@plt>
    13f8:	5a                   	pop    rdx
    13f9:	59                   	pop    rcx
    13fa:	e9 d7 fe ff ff       	jmp    12d6 <main+0x56>
    13ff:	4c 89 f9             	mov    rcx,r15
    1402:	48 8b 3d 17 3c 00 00 	mov    rdi,QWORD PTR [rip+0x3c17]        # 5020 <stderr@GLIBC_2.2.5>
    1409:	48 8d 15 60 1c 00 00 	lea    rdx,[rip+0x1c60]        # 3070 <_IO_stdin_used+0x70>
    1410:	be 02 00 00 00       	mov    esi,0x2
    1415:	31 c0                	xor    eax,eax
    1417:	e8 54 fe ff ff       	call   1270 <__fprintf_chk@plt>
    141c:	4c 89 e7             	mov    rdi,r12
    141f:	e8 8c fd ff ff       	call   11b0 <fclose@plt>
    1424:	4c 89 ef             	mov    rdi,r13
    1427:	e8 84 fd ff ff       	call   11b0 <fclose@plt>
    142c:	e9 a5 fe ff ff       	jmp    12d6 <main+0x56>
    1431:	48 89 75 88          	mov    QWORD PTR [rbp-0x78],rsi
    1435:	4c 89 ef             	mov    rdi,r13
    1438:	4c 89 e6             	mov    rsi,r12
    143b:	e8 30 0a 00 00       	call   1e70 <matrix_create>
    1440:	4c 89 e7             	mov    rdi,r12
    1443:	48 8b 75 88          	mov    rsi,QWORD PTR [rbp-0x78]
    1447:	48 89 85 58 ff ff ff 	mov    QWORD PTR [rbp-0xa8],rax
    144e:	e8 1d 0a 00 00       	call   1e70 <matrix_create>
    1453:	48 8b 75 88          	mov    rsi,QWORD PTR [rbp-0x78]
    1457:	4c 89 ef             	mov    rdi,r13
    145a:	49 89 c4             	mov    r12,rax
    145d:	48 89 85 30 ff ff ff 	mov    QWORD PTR [rbp-0xd0],rax
    1464:	e8 07 0a 00 00       	call   1e70 <matrix_create>
    1469:	48 83 bd 58 ff ff ff 	cmp    QWORD PTR [rbp-0xa8],0x0
    1470:	00 
    1471:	48 89 45 88          	mov    QWORD PTR [rbp-0x78],rax
    1475:	40 0f 94 c7          	sete   dil
    1479:	4d 85 e4             	test   r12,r12
    147c:	41 0f 94 c0          	sete   r8b
    1480:	44 08 c7             	or     dil,r8b
    1483:	0f 85 a4 03 00 00    	jne    182d <main+0x5ad>
    1489:	48 85 c0             	test   rax,rax
    148c:	0f 84 9b 03 00 00    	je     182d <main+0x5ad>
    1492:	48 8b b5 58 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xa8]
    1499:	4c 89 f7             	mov    rdi,r14
    149c:	e8 6f 14 00 00       	call   2910 <matrix_read_bin>
    14a1:	4c 8b 5d 88          	mov    r11,QWORD PTR [rbp-0x78]
    14a5:	4c 89 f1             	mov    rcx,r14
    14a8:	48 8d 15 69 1c 00 00 	lea    rdx,[rip+0x1c69]        # 3118 <_IO_stdin_used+0x118>
    14af:	85 c0                	test   eax,eax
    14b1:	0f 85 7b 06 00 00    	jne    1b32 <main+0x8b2>
    14b7:	48 8b b5 30 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xd0]
    14be:	4c 89 ff             	mov    rdi,r15
    14c1:	4c 89 5d 88          	mov    QWORD PTR [rbp-0x78],r11
    14c5:	e8 46 14 00 00       	call   2910 <matrix_read_bin>
    14ca:	4c 8b 55 88          	mov    r10,QWORD PTR [rbp-0x78]
    14ce:	4c 89 f9             	mov    rcx,r15
    14d1:	48 8d 15 40 1c 00 00 	lea    rdx,[rip+0x1c40]        # 3118 <_IO_stdin_used+0x118>
    14d8:	85 c0                	test   eax,eax
    14da:	0f 85 52 06 00 00    	jne    1b32 <main+0x8b2>
    14e0:	48 89 de             	mov    rsi,rbx
    14e3:	bf 01 00 00 00       	mov    edi,0x1
    14e8:	4c 89 55 88          	mov    QWORD PTR [rbp-0x78],r10
    14ec:	e8 af fc ff ff       	call   11a0 <clock_gettime@plt>
    14f1:	31 f6                	xor    esi,esi
    14f3:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
    14f7:	4c 8b 7d 98          	mov    r15,QWORD PTR [rbp-0x68]
    14fb:	4c 8b 75 90          	mov    r14,QWORD PTR [rbp-0x70]
    14ff:	48 8b 10             	mov    rdx,QWORD PTR [rax]
    1502:	48 0f af 50 08       	imul   rdx,QWORD PTR [rax+0x8]
    1507:	4c 89 bd 10 ff ff ff 	mov    QWORD PTR [rbp-0xf0],r15
    150e:	48 8b 78 10          	mov    rdi,QWORD PTR [rax+0x10]
    1512:	48 c1 e2 02          	shl    rdx,0x2
    1516:	e8 d5 fc ff ff       	call   11f0 <memset@plt>
    151b:	48 8b 95 58 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xa8]
    1522:	45 31 d2             	xor    r10d,r10d
    1525:	4c 89 b5 08 ff ff ff 	mov    QWORD PTR [rbp-0xf8],r14
    152c:	4c 8b 6d 88          	mov    r13,QWORD PTR [rbp-0x78]
    1530:	48 89 9d 00 ff ff ff 	mov    QWORD PTR [rbp-0x100],rbx
    1537:	48 8b 0a             	mov    rcx,QWORD PTR [rdx]
    153a:	4c 89 ad 18 ff ff ff 	mov    QWORD PTR [rbp-0xe8],r13
    1541:	48 89 8d 20 ff ff ff 	mov    QWORD PTR [rbp-0xe0],rcx
    1548:	48 8b 9d 20 ff ff ff 	mov    rbx,QWORD PTR [rbp-0xe0]
    154f:	49 39 da             	cmp    r10,rbx
    1552:	0f 84 f2 05 00 00    	je     1b4a <main+0x8ca>
    1558:	48 8b 9d 58 ff ff ff 	mov    rbx,QWORD PTR [rbp-0xa8]
    155f:	4c 8b 7b 08          	mov    r15,QWORD PTR [rbx+0x8]
    1563:	4d 85 ff             	test   r15,r15
    1566:	0f 84 b9 02 00 00    	je     1825 <main+0x5a5>
    156c:	48 8b bd 30 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xd0]
    1573:	4c 8b ad 58 ff ff ff 	mov    r13,QWORD PTR [rbp-0xa8]
    157a:	4d 89 d1             	mov    r9,r10
    157d:	4d 0f af cf          	imul   r9,r15
    1581:	4c 8b 47 08          	mov    r8,QWORD PTR [rdi+0x8]
    1585:	4d 8b 65 10          	mov    r12,QWORD PTR [r13+0x10]
    1589:	4d 85 c0             	test   r8,r8
    158c:	0f 84 93 02 00 00    	je     1825 <main+0x5a5>
    1592:	48 8b 8d 18 ff ff ff 	mov    rcx,QWORD PTR [rbp-0xe8]
    1599:	4e 8d 1c 85 00 00 00 	lea    r11,[r8*4+0x0]
    15a0:	00 
    15a1:	4b 8d 14 8c          	lea    rdx,[r12+r9*4]
    15a5:	4d 01 f9             	add    r9,r15
    15a8:	4c 89 5d 80          	mov    QWORD PTR [rbp-0x80],r11
    15ac:	4b 8d 04 8c          	lea    rax,[r12+r9*4]
    15b0:	4c 89 c6             	mov    rsi,r8
    15b3:	4d 89 c1             	mov    r9,r8
    15b6:	48 8b 7f 10          	mov    rdi,QWORD PTR [rdi+0x10]
    15ba:	41 83 e1 07          	and    r9d,0x7
    15be:	48 c1 ee 03          	shr    rsi,0x3
    15c2:	4d 89 c7             	mov    r15,r8
    15c5:	4d 89 c4             	mov    r12,r8
    15c8:	48 c1 e6 05          	shl    rsi,0x5
    15cc:	49 83 e7 f8          	and    r15,0xfffffffffffffff8
    15d0:	4c 89 8d 48 ff ff ff 	mov    QWORD PTR [rbp-0xb8],r9
    15d7:	48 8b 59 08          	mov    rbx,QWORD PTR [rcx+0x8]
    15db:	41 83 e4 07          	and    r12d,0x7
    15df:	49 ff c9             	dec    r9
    15e2:	48 89 85 78 ff ff ff 	mov    QWORD PTR [rbp-0x88],rax
    15e9:	4c 8b 59 10          	mov    r11,QWORD PTR [rcx+0x10]
    15ed:	48 89 75 88          	mov    QWORD PTR [rbp-0x78],rsi
    15f1:	4d 8d 70 ff          	lea    r14,[r8-0x1]
    15f5:	4c 89 bd 38 ff ff ff 	mov    QWORD PTR [rbp-0xc8],r15
    15fc:	31 c9                	xor    ecx,ecx
    15fe:	31 f6                	xor    esi,esi
    1600:	4c 89 a5 50 ff ff ff 	mov    QWORD PTR [rbp-0xb0],r12
    1607:	4c 89 8d 40 ff ff ff 	mov    QWORD PTR [rbp-0xc0],r9
    160e:	4c 89 95 28 ff ff ff 	mov    QWORD PTR [rbp-0xd8],r10
    1615:	49 0f af da          	imul   rbx,r10
    1619:	4e 8d 2c 03          	lea    r13,[rbx+r8*1]
    161d:	49 8d 04 9b          	lea    rax,[r11+rbx*4]
    1621:	4f 8d 2c ab          	lea    r13,[r11+r13*4]
    1625:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    162c:	00 00 00 00 
    1630:	c5 fa 10 22          	vmovss xmm4,DWORD PTR [rdx]
    1634:	49 83 fe 02          	cmp    r14,0x2
    1638:	76 15                	jbe    164f <main+0x3cf>
    163a:	4c 8d 54 0f 04       	lea    r10,[rdi+rcx*1+0x4]
    163f:	49 89 c7             	mov    r15,rax
    1642:	4d 29 d7             	sub    r15,r10
    1645:	49 83 ff 18          	cmp    r15,0x18
    1649:	0f 87 1e 02 00 00    	ja     186d <main+0x5ed>
    164f:	4d 89 ef             	mov    r15,r13
    1652:	4c 8d 14 0f          	lea    r10,[rdi+rcx*1]
    1656:	49 89 c1             	mov    r9,rax
    1659:	49 29 c7             	sub    r15,rax
    165c:	49 83 ef 04          	sub    r15,0x4
    1660:	49 c1 ef 02          	shr    r15,0x2
    1664:	49 ff c7             	inc    r15
    1667:	41 83 e7 07          	and    r15d,0x7
    166b:	0f 84 e1 00 00 00    	je     1752 <main+0x4d2>
    1671:	49 83 ff 01          	cmp    r15,0x1
    1675:	0f 84 b5 00 00 00    	je     1730 <main+0x4b0>
    167b:	49 83 ff 02          	cmp    r15,0x2
    167f:	0f 84 92 00 00 00    	je     1717 <main+0x497>
    1685:	49 83 ff 03          	cmp    r15,0x3
    1689:	74 73                	je     16fe <main+0x47e>
    168b:	49 83 ff 04          	cmp    r15,0x4
    168f:	74 54                	je     16e5 <main+0x465>
    1691:	49 83 ff 05          	cmp    r15,0x5
    1695:	74 35                	je     16cc <main+0x44c>
    1697:	49 83 ff 06          	cmp    r15,0x6
    169b:	74 16                	je     16b3 <main+0x433>
    169d:	c4 41 7a 10 2a       	vmovss xmm13,DWORD PTR [r10]
    16a2:	4c 8d 48 04          	lea    r9,[rax+0x4]
    16a6:	49 83 c2 04          	add    r10,0x4
    16aa:	c4 62 59 a9 28       	vfmadd213ss xmm13,xmm4,DWORD PTR [rax]
    16af:	c5 7a 11 28          	vmovss DWORD PTR [rax],xmm13
    16b3:	c4 41 7a 10 32       	vmovss xmm14,DWORD PTR [r10]
    16b8:	49 83 c1 04          	add    r9,0x4
    16bc:	49 83 c2 04          	add    r10,0x4
    16c0:	c4 42 59 a9 71 fc    	vfmadd213ss xmm14,xmm4,DWORD PTR [r9-0x4]
    16c6:	c4 41 7a 11 71 fc    	vmovss DWORD PTR [r9-0x4],xmm14
    16cc:	c4 41 7a 10 3a       	vmovss xmm15,DWORD PTR [r10]
    16d1:	49 83 c1 04          	add    r9,0x4
    16d5:	49 83 c2 04          	add    r10,0x4
    16d9:	c4 42 59 a9 79 fc    	vfmadd213ss xmm15,xmm4,DWORD PTR [r9-0x4]
    16df:	c4 41 7a 11 79 fc    	vmovss DWORD PTR [r9-0x4],xmm15
    16e5:	c4 c1 7a 10 02       	vmovss xmm0,DWORD PTR [r10]
    16ea:	49 83 c1 04          	add    r9,0x4
    16ee:	49 83 c2 04          	add    r10,0x4
    16f2:	c4 c2 59 a9 41 fc    	vfmadd213ss xmm0,xmm4,DWORD PTR [r9-0x4]
    16f8:	c4 c1 7a 11 41 fc    	vmovss DWORD PTR [r9-0x4],xmm0
    16fe:	c4 c1 7a 10 12       	vmovss xmm2,DWORD PTR [r10]
    1703:	49 83 c1 04          	add    r9,0x4
    1707:	49 83 c2 04          	add    r10,0x4
    170b:	c4 c2 59 a9 51 fc    	vfmadd213ss xmm2,xmm4,DWORD PTR [r9-0x4]
    1711:	c4 c1 7a 11 51 fc    	vmovss DWORD PTR [r9-0x4],xmm2
    1717:	c4 c1 7a 10 1a       	vmovss xmm3,DWORD PTR [r10]
    171c:	49 83 c1 04          	add    r9,0x4
    1720:	49 83 c2 04          	add    r10,0x4
    1724:	c4 c2 59 a9 59 fc    	vfmadd213ss xmm3,xmm4,DWORD PTR [r9-0x4]
    172a:	c4 c1 7a 11 59 fc    	vmovss DWORD PTR [r9-0x4],xmm3
    1730:	c4 c1 7a 10 32       	vmovss xmm6,DWORD PTR [r10]
    1735:	49 83 c1 04          	add    r9,0x4
    1739:	49 83 c2 04          	add    r10,0x4
    173d:	c4 c2 59 a9 71 fc    	vfmadd213ss xmm6,xmm4,DWORD PTR [r9-0x4]
    1743:	c4 c1 7a 11 71 fc    	vmovss DWORD PTR [r9-0x4],xmm6
    1749:	4d 39 e9             	cmp    r9,r13
    174c:	0f 84 ae 00 00 00    	je     1800 <main+0x580>
    1752:	c4 c1 7a 10 3a       	vmovss xmm7,DWORD PTR [r10]
    1757:	49 83 c1 20          	add    r9,0x20
    175b:	49 83 c2 20          	add    r10,0x20
    175f:	c4 c2 59 a9 79 e0    	vfmadd213ss xmm7,xmm4,DWORD PTR [r9-0x20]
    1765:	c4 c1 7a 11 79 e0    	vmovss DWORD PTR [r9-0x20],xmm7
    176b:	c4 c1 7a 10 6a e4    	vmovss xmm5,DWORD PTR [r10-0x1c]
    1771:	c4 c2 59 a9 69 e4    	vfmadd213ss xmm5,xmm4,DWORD PTR [r9-0x1c]
    1777:	c4 c1 7a 11 69 e4    	vmovss DWORD PTR [r9-0x1c],xmm5
    177d:	c4 41 7a 10 42 e8    	vmovss xmm8,DWORD PTR [r10-0x18]
    1783:	c4 42 59 a9 41 e8    	vfmadd213ss xmm8,xmm4,DWORD PTR [r9-0x18]
    1789:	c4 41 7a 11 41 e8    	vmovss DWORD PTR [r9-0x18],xmm8
    178f:	c4 c1 7a 10 4a ec    	vmovss xmm1,DWORD PTR [r10-0x14]
    1795:	c4 c2 59 a9 49 ec    	vfmadd213ss xmm1,xmm4,DWORD PTR [r9-0x14]
    179b:	c4 c1 7a 11 49 ec    	vmovss DWORD PTR [r9-0x14],xmm1
    17a1:	c4 41 7a 10 4a f0    	vmovss xmm9,DWORD PTR [r10-0x10]
    17a7:	c4 42 59 a9 49 f0    	vfmadd213ss xmm9,xmm4,DWORD PTR [r9-0x10]
    17ad:	c4 41 7a 11 49 f0    	vmovss DWORD PTR [r9-0x10],xmm9
    17b3:	c4 41 7a 10 52 f4    	vmovss xmm10,DWORD PTR [r10-0xc]
    17b9:	c4 42 59 a9 51 f4    	vfmadd213ss xmm10,xmm4,DWORD PTR [r9-0xc]
    17bf:	c4 41 7a 11 51 f4    	vmovss DWORD PTR [r9-0xc],xmm10
    17c5:	c4 41 7a 10 5a f8    	vmovss xmm11,DWORD PTR [r10-0x8]
    17cb:	c4 42 59 a9 59 f8    	vfmadd213ss xmm11,xmm4,DWORD PTR [r9-0x8]
    17d1:	c4 41 7a 11 59 f8    	vmovss DWORD PTR [r9-0x8],xmm11
    17d7:	c4 41 7a 10 62 fc    	vmovss xmm12,DWORD PTR [r10-0x4]
    17dd:	c4 42 59 a9 61 fc    	vfmadd213ss xmm12,xmm4,DWORD PTR [r9-0x4]
    17e3:	c4 41 7a 11 61 fc    	vmovss DWORD PTR [r9-0x4],xmm12
    17e9:	4d 39 e9             	cmp    r9,r13
    17ec:	0f 85 60 ff ff ff    	jne    1752 <main+0x4d2>
    17f2:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    17f9:	00 00 00 00 
    17fd:	0f 1f 00             	nop    DWORD PTR [rax]
    1800:	4c 8b 65 80          	mov    r12,QWORD PTR [rbp-0x80]
    1804:	48 83 c2 04          	add    rdx,0x4
    1808:	4c 01 c6             	add    rsi,r8
    180b:	4c 8b 95 78 ff ff ff 	mov    r10,QWORD PTR [rbp-0x88]
    1812:	4c 01 e1             	add    rcx,r12
    1815:	4c 39 d2             	cmp    rdx,r10
    1818:	0f 85 12 fe ff ff    	jne    1630 <main+0x3b0>
    181e:	4c 8b 95 28 ff ff ff 	mov    r10,QWORD PTR [rbp-0xd8]
    1825:	49 ff c2             	inc    r10
    1828:	e9 1b fd ff ff       	jmp    1548 <main+0x2c8>
    182d:	48 8b 3d ec 37 00 00 	mov    rdi,QWORD PTR [rip+0x37ec]        # 5020 <stderr@GLIBC_2.2.5>
    1834:	48 8d 15 a5 18 00 00 	lea    rdx,[rip+0x18a5]        # 30e0 <_IO_stdin_used+0xe0>
    183b:	be 02 00 00 00       	mov    esi,0x2
    1840:	31 c0                	xor    eax,eax
    1842:	e8 29 fa ff ff       	call   1270 <__fprintf_chk@plt>
    1847:	48 8b bd 58 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xa8]
    184e:	e8 9d 06 00 00       	call   1ef0 <matrix_free>
    1853:	48 8b bd 30 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xd0]
    185a:	e8 91 06 00 00       	call   1ef0 <matrix_free>
    185f:	48 8b 7d 88          	mov    rdi,QWORD PTR [rbp-0x78]
    1863:	e8 88 06 00 00       	call   1ef0 <matrix_free>
    1868:	e9 69 fa ff ff       	jmp    12d6 <main+0x56>
    186d:	49 83 fe 06          	cmp    r14,0x6
    1871:	0f 86 a2 02 00 00    	jbe    1b19 <main+0x899>
    1877:	4c 8b 55 88          	mov    r10,QWORD PTR [rbp-0x78]
    187b:	45 31 c9             	xor    r9d,r9d
    187e:	4c 8d 24 0f          	lea    r12,[rdi+rcx*1]
    1882:	c4 e2 7d 18 cc       	vbroadcastss ymm1,xmm4
    1887:	4d 8d 7a e0          	lea    r15,[r10-0x20]
    188b:	49 c1 ef 05          	shr    r15,0x5
    188f:	49 ff c7             	inc    r15
    1892:	41 83 e7 07          	and    r15d,0x7
    1896:	0f 84 d2 00 00 00    	je     196e <main+0x6ee>
    189c:	49 83 ff 01          	cmp    r15,0x1
    18a0:	0f 84 a5 00 00 00    	je     194b <main+0x6cb>
    18a6:	49 83 ff 02          	cmp    r15,0x2
    18aa:	0f 84 85 00 00 00    	je     1935 <main+0x6b5>
    18b0:	49 83 ff 03          	cmp    r15,0x3
    18b4:	74 69                	je     191f <main+0x69f>
    18b6:	49 83 ff 04          	cmp    r15,0x4
    18ba:	74 4d                	je     1909 <main+0x689>
    18bc:	49 83 ff 05          	cmp    r15,0x5
    18c0:	74 31                	je     18f3 <main+0x673>
    18c2:	49 83 ff 06          	cmp    r15,0x6
    18c6:	74 15                	je     18dd <main+0x65d>
    18c8:	c4 41 7c 10 04 24    	vmovups ymm8,YMMWORD PTR [r12]
    18ce:	41 b9 20 00 00 00    	mov    r9d,0x20
    18d4:	c4 62 75 a8 00       	vfmadd213ps ymm8,ymm1,YMMWORD PTR [rax]
    18d9:	c5 7c 11 00          	vmovups YMMWORD PTR [rax],ymm8
    18dd:	c4 01 7c 10 0c 0c    	vmovups ymm9,YMMWORD PTR [r12+r9*1]
    18e3:	c4 22 75 a8 0c 08    	vfmadd213ps ymm9,ymm1,YMMWORD PTR [rax+r9*1]
    18e9:	c4 21 7c 11 0c 08    	vmovups YMMWORD PTR [rax+r9*1],ymm9
    18ef:	49 83 c1 20          	add    r9,0x20
    18f3:	c4 01 7c 10 14 0c    	vmovups ymm10,YMMWORD PTR [r12+r9*1]
    18f9:	c4 22 75 a8 14 08    	vfmadd213ps ymm10,ymm1,YMMWORD PTR [rax+r9*1]
    18ff:	c4 21 7c 11 14 08    	vmovups YMMWORD PTR [rax+r9*1],ymm10
    1905:	49 83 c1 20          	add    r9,0x20
    1909:	c4 01 7c 10 1c 0c    	vmovups ymm11,YMMWORD PTR [r12+r9*1]
    190f:	c4 22 75 a8 1c 08    	vfmadd213ps ymm11,ymm1,YMMWORD PTR [rax+r9*1]
    1915:	c4 21 7c 11 1c 08    	vmovups YMMWORD PTR [rax+r9*1],ymm11
    191b:	49 83 c1 20          	add    r9,0x20
    191f:	c4 01 7c 10 24 0c    	vmovups ymm12,YMMWORD PTR [r12+r9*1]
    1925:	c4 22 75 a8 24 08    	vfmadd213ps ymm12,ymm1,YMMWORD PTR [rax+r9*1]
    192b:	c4 21 7c 11 24 08    	vmovups YMMWORD PTR [rax+r9*1],ymm12
    1931:	49 83 c1 20          	add    r9,0x20
    1935:	c4 01 7c 10 2c 0c    	vmovups ymm13,YMMWORD PTR [r12+r9*1]
    193b:	c4 22 75 a8 2c 08    	vfmadd213ps ymm13,ymm1,YMMWORD PTR [rax+r9*1]
    1941:	c4 21 7c 11 2c 08    	vmovups YMMWORD PTR [rax+r9*1],ymm13
    1947:	49 83 c1 20          	add    r9,0x20
    194b:	c4 01 7c 10 34 0c    	vmovups ymm14,YMMWORD PTR [r12+r9*1]
    1951:	c4 22 75 a8 34 08    	vfmadd213ps ymm14,ymm1,YMMWORD PTR [rax+r9*1]
    1957:	4c 8b 55 88          	mov    r10,QWORD PTR [rbp-0x78]
    195b:	c4 21 7c 11 34 08    	vmovups YMMWORD PTR [rax+r9*1],ymm14
    1961:	49 83 c1 20          	add    r9,0x20
    1965:	4d 39 d1             	cmp    r9,r10
    1968:	0f 84 dd 00 00 00    	je     1a4b <main+0x7cb>
    196e:	c4 01 7c 10 3c 0c    	vmovups ymm15,YMMWORD PTR [r12+r9*1]
    1974:	4c 8b 7d 88          	mov    r15,QWORD PTR [rbp-0x78]
    1978:	c4 22 75 a8 3c 08    	vfmadd213ps ymm15,ymm1,YMMWORD PTR [rax+r9*1]
    197e:	c4 21 7c 11 3c 08    	vmovups YMMWORD PTR [rax+r9*1],ymm15
    1984:	c4 81 7c 10 44 0c 20 	vmovups ymm0,YMMWORD PTR [r12+r9*1+0x20]
    198b:	c4 a2 75 a8 44 08 20 	vfmadd213ps ymm0,ymm1,YMMWORD PTR [rax+r9*1+0x20]
    1992:	c4 a1 7c 11 44 08 20 	vmovups YMMWORD PTR [rax+r9*1+0x20],ymm0
    1999:	c4 81 7c 10 54 0c 40 	vmovups ymm2,YMMWORD PTR [r12+r9*1+0x40]
    19a0:	c4 a2 75 a8 54 08 40 	vfmadd213ps ymm2,ymm1,YMMWORD PTR [rax+r9*1+0x40]
    19a7:	c4 a1 7c 11 54 08 40 	vmovups YMMWORD PTR [rax+r9*1+0x40],ymm2
    19ae:	c4 81 7c 10 5c 0c 60 	vmovups ymm3,YMMWORD PTR [r12+r9*1+0x60]
    19b5:	c4 a2 75 a8 5c 08 60 	vfmadd213ps ymm3,ymm1,YMMWORD PTR [rax+r9*1+0x60]
    19bc:	c4 a1 7c 11 5c 08 60 	vmovups YMMWORD PTR [rax+r9*1+0x60],ymm3
    19c3:	c4 81 7c 10 b4 0c 80 	vmovups ymm6,YMMWORD PTR [r12+r9*1+0x80]
    19ca:	00 00 00 
    19cd:	c4 a2 75 a8 b4 08 80 	vfmadd213ps ymm6,ymm1,YMMWORD PTR [rax+r9*1+0x80]
    19d4:	00 00 00 
    19d7:	c4 a1 7c 11 b4 08 80 	vmovups YMMWORD PTR [rax+r9*1+0x80],ymm6
    19de:	00 00 00 
    19e1:	c4 81 7c 10 bc 0c a0 	vmovups ymm7,YMMWORD PTR [r12+r9*1+0xa0]
    19e8:	00 00 00 
    19eb:	c4 a2 75 a8 bc 08 a0 	vfmadd213ps ymm7,ymm1,YMMWORD PTR [rax+r9*1+0xa0]
    19f2:	00 00 00 
    19f5:	c4 a1 7c 11 bc 08 a0 	vmovups YMMWORD PTR [rax+r9*1+0xa0],ymm7
    19fc:	00 00 00 
    19ff:	c4 81 7c 10 ac 0c c0 	vmovups ymm5,YMMWORD PTR [r12+r9*1+0xc0]
    1a06:	00 00 00 
    1a09:	c4 a2 75 a8 ac 08 c0 	vfmadd213ps ymm5,ymm1,YMMWORD PTR [rax+r9*1+0xc0]
    1a10:	00 00 00 
    1a13:	c4 a1 7c 11 ac 08 c0 	vmovups YMMWORD PTR [rax+r9*1+0xc0],ymm5
    1a1a:	00 00 00 
    1a1d:	c4 01 7c 10 84 0c e0 	vmovups ymm8,YMMWORD PTR [r12+r9*1+0xe0]
    1a24:	00 00 00 
    1a27:	c4 22 75 a8 84 08 e0 	vfmadd213ps ymm8,ymm1,YMMWORD PTR [rax+r9*1+0xe0]
    1a2e:	00 00 00 
    1a31:	c4 21 7c 11 84 08 e0 	vmovups YMMWORD PTR [rax+r9*1+0xe0],ymm8
    1a38:	00 00 00 
    1a3b:	49 81 c1 00 01 00 00 	add    r9,0x100
    1a42:	4d 39 f9             	cmp    r9,r15
    1a45:	0f 85 23 ff ff ff    	jne    196e <main+0x6ee>
    1a4b:	48 83 bd 50 ff ff ff 	cmp    QWORD PTR [rbp-0xb0],0x0
    1a52:	00 
    1a53:	0f 84 a7 fd ff ff    	je     1800 <main+0x580>
    1a59:	48 83 bd 40 ff ff ff 	cmp    QWORD PTR [rbp-0xc0],0x2
    1a60:	02 
    1a61:	4c 8b a5 48 ff ff ff 	mov    r12,QWORD PTR [rbp-0xb8]
    1a68:	4c 8b 8d 38 ff ff ff 	mov    r9,QWORD PTR [rbp-0xc8]
    1a6f:	76 35                	jbe    1aa6 <main+0x826>
    1a71:	4e 8d 14 0b          	lea    r10,[rbx+r9*1]
    1a75:	4d 8d 3c 31          	lea    r15,[r9+rsi*1]
    1a79:	c5 d8 c6 cc 00       	vshufps xmm1,xmm4,xmm4,0x0
    1a7e:	4f 8d 14 93          	lea    r10,[r11+r10*4]
    1a82:	c4 41 78 10 0a       	vmovups xmm9,XMMWORD PTR [r10]
    1a87:	c4 a2 31 98 0c bf    	vfmadd132ps xmm1,xmm9,XMMWORD PTR [rdi+r15*4]
    1a8d:	c4 c1 78 11 0a       	vmovups XMMWORD PTR [r10],xmm1
    1a92:	4d 89 e2             	mov    r10,r12
    1a95:	49 83 e2 fc          	and    r10,0xfffffffffffffffc
    1a99:	4d 01 d1             	add    r9,r10
    1a9c:	41 80 e4 03          	and    r12b,0x3
    1aa0:	0f 84 5a fd ff ff    	je     1800 <main+0x580>
    1aa6:	4e 8d 24 0b          	lea    r12,[rbx+r9*1]
    1aaa:	4d 8d 14 31          	lea    r10,[r9+rsi*1]
    1aae:	4f 8d 3c a3          	lea    r15,[r11+r12*4]
    1ab2:	c4 21 7a 10 14 97    	vmovss xmm10,DWORD PTR [rdi+r10*4]
    1ab8:	c4 42 59 a9 17       	vfmadd213ss xmm10,xmm4,DWORD PTR [r15]
    1abd:	c4 41 7a 11 17       	vmovss DWORD PTR [r15],xmm10
    1ac2:	4d 8d 79 01          	lea    r15,[r9+0x1]
    1ac6:	4d 39 c7             	cmp    r15,r8
    1ac9:	0f 83 31 fd ff ff    	jae    1800 <main+0x580>
    1acf:	4d 8d 24 1f          	lea    r12,[r15+rbx*1]
    1ad3:	49 01 f7             	add    r15,rsi
    1ad6:	49 83 c1 02          	add    r9,0x2
    1ada:	c4 21 7a 10 1c bf    	vmovss xmm11,DWORD PTR [rdi+r15*4]
    1ae0:	4f 8d 14 a3          	lea    r10,[r11+r12*4]
    1ae4:	c4 42 59 a9 1a       	vfmadd213ss xmm11,xmm4,DWORD PTR [r10]
    1ae9:	c4 41 7a 11 1a       	vmovss DWORD PTR [r10],xmm11
    1aee:	4d 39 c1             	cmp    r9,r8
    1af1:	0f 83 09 fd ff ff    	jae    1800 <main+0x580>
    1af7:	4e 8d 3c 0b          	lea    r15,[rbx+r9*1]
    1afb:	49 01 f1             	add    r9,rsi
    1afe:	4f 8d 24 bb          	lea    r12,[r11+r15*4]
    1b02:	c4 41 7a 10 24 24    	vmovss xmm12,DWORD PTR [r12]
    1b08:	c4 a2 19 99 24 8f    	vfmadd132ss xmm4,xmm12,DWORD PTR [rdi+r9*4]
    1b0e:	c4 c1 7a 11 24 24    	vmovss DWORD PTR [r12],xmm4
    1b14:	e9 e7 fc ff ff       	jmp    1800 <main+0x580>
    1b19:	4d 89 c4             	mov    r12,r8
    1b1c:	45 31 c9             	xor    r9d,r9d
    1b1f:	e9 4d ff ff ff       	jmp    1a71 <main+0x7f1>
    1b24:	48 8b 8d 70 ff ff ff 	mov    rcx,QWORD PTR [rbp-0x90]
    1b2b:	48 8d 15 06 16 00 00 	lea    rdx,[rip+0x1606]        # 3138 <_IO_stdin_used+0x138>
    1b32:	48 8b 3d e7 34 00 00 	mov    rdi,QWORD PTR [rip+0x34e7]        # 5020 <stderr@GLIBC_2.2.5>
    1b39:	be 02 00 00 00       	mov    esi,0x2
    1b3e:	31 c0                	xor    eax,eax
    1b40:	e8 2b f7 ff ff       	call   1270 <__fprintf_chk@plt>
    1b45:	e9 fd fc ff ff       	jmp    1847 <main+0x5c7>
    1b4a:	48 8b b5 18 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xe8]
    1b51:	48 8b 9d 00 ff ff ff 	mov    rbx,QWORD PTR [rbp-0x100]
    1b58:	bf 01 00 00 00       	mov    edi,0x1
    1b5d:	4c 8b b5 08 ff ff ff 	mov    r14,QWORD PTR [rbp-0xf8]
    1b64:	48 89 75 88          	mov    QWORD PTR [rbp-0x78],rsi
    1b68:	48 89 de             	mov    rsi,rbx
    1b6b:	c5 f8 77             	vzeroupper
    1b6e:	e8 2d f6 ff ff       	call   11a0 <clock_gettime@plt>
    1b73:	48 8b 75 88          	mov    rsi,QWORD PTR [rbp-0x78]
    1b77:	48 8b bd 70 ff ff ff 	mov    rdi,QWORD PTR [rbp-0x90]
    1b7e:	4c 8b 7d 90          	mov    r15,QWORD PTR [rbp-0x70]
    1b82:	4c 8b 6d 98          	mov    r13,QWORD PTR [rbp-0x68]
    1b86:	e8 35 0c 00 00       	call   27c0 <matrix_write_bin>
    1b8b:	4c 8b 4d 88          	mov    r9,QWORD PTR [rbp-0x78]
    1b8f:	85 c0                	test   eax,eax
    1b91:	41 89 c4             	mov    r12d,eax
    1b94:	75 8e                	jne    1b24 <main+0x8a4>
    1b96:	c5 fb 10 1d 12 16 00 	vmovsd xmm3,QWORD PTR [rip+0x1612]        # 31b0 <_IO_stdin_used+0x1b0>
    1b9d:	00 
    1b9e:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
    1ba2:	bf 01 00 00 00       	mov    edi,0x1
    1ba7:	48 89 de             	mov    rsi,rbx
    1baa:	c4 c1 fb 2a cd       	vcvtsi2sd xmm1,xmm0,r13
    1baf:	c4 c1 fb 2a e7       	vcvtsi2sd xmm4,xmm0,r15
    1bb4:	c4 c1 fb 2a d6       	vcvtsi2sd xmm2,xmm0,r14
    1bb9:	c4 e1 fb 2a ad 10 ff 	vcvtsi2sd xmm5,xmm0,QWORD PTR [rbp-0xf0]
    1bc0:	ff ff 
    1bc2:	4c 89 4d 80          	mov    QWORD PTR [rbp-0x80],r9
    1bc6:	c4 e2 d9 9d eb       	vfnmadd132sd xmm5,xmm4,xmm3
    1bcb:	c4 e2 f1 bb d3       	vfmsub231sd xmm2,xmm1,xmm3
    1bd0:	c5 d3 58 f2          	vaddsd xmm6,xmm5,xmm2
    1bd4:	c5 fb 11 75 88       	vmovsd QWORD PTR [rbp-0x78],xmm6
    1bd9:	e8 c2 f5 ff ff       	call   11a0 <clock_gettime@plt>
    1bde:	c5 7b 10 0d ca 15 00 	vmovsd xmm9,QWORD PTR [rip+0x15ca]        # 31b0 <_IO_stdin_used+0x1b0>
    1be5:	00 
    1be6:	c5 c0 57 ff          	vxorps xmm7,xmm7,xmm7
    1bea:	c5 fb 10 4d 88       	vmovsd xmm1,QWORD PTR [rbp-0x78]
    1bef:	c4 e1 c3 2a 6d 90    	vcvtsi2sd xmm5,xmm7,QWORD PTR [rbp-0x70]
    1bf5:	c4 e1 c3 2a 65 98    	vcvtsi2sd xmm4,xmm7,QWORD PTR [rbp-0x68]
    1bfb:	c4 61 c3 2a 85 68 ff 	vcvtsi2sd xmm8,xmm7,QWORD PTR [rbp-0x98]
    1c02:	ff ff 
    1c04:	48 8b bd 58 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xa8]
    1c0b:	4c 8b 95 30 ff ff ff 	mov    r10,QWORD PTR [rbp-0xd0]
    1c12:	c4 61 c3 2a 95 60 ff 	vcvtsi2sd xmm10,xmm7,QWORD PTR [rbp-0xa0]
    1c19:	ff ff 
    1c1b:	c4 41 19 57 e4       	vxorpd xmm12,xmm12,xmm12
    1c20:	48 8b 55 80          	mov    rdx,QWORD PTR [rbp-0x80]
    1c24:	4c 8b 07             	mov    r8,QWORD PTR [rdi]
    1c27:	4c 8b 5f 08          	mov    r11,QWORD PTR [rdi+0x8]
    1c2b:	49 8b 42 08          	mov    rax,QWORD PTR [r10+0x8]
    1c2f:	c4 c2 b9 9b e1       	vfmsub132sd xmm4,xmm8,xmm9
    1c34:	c4 42 d1 9d d1       	vfnmadd132sd xmm10,xmm5,xmm9
    1c39:	c4 c1 79 2f cc       	vcomisd xmm1,xmm12
    1c3e:	c4 41 5b 58 da       	vaddsd xmm11,xmm4,xmm10
    1c43:	0f 86 a4 00 00 00    	jbe    1ced <main+0xa6d>
    1c49:	c4 41 c3 2a f0       	vcvtsi2sd xmm14,xmm7,r8
    1c4e:	4d 85 c0             	test   r8,r8
    1c51:	79 17                	jns    1c6a <main+0x9ea>
    1c53:	4c 89 c1             	mov    rcx,r8
    1c56:	41 83 e0 01          	and    r8d,0x1
    1c5a:	48 d1 e9             	shr    rcx,1
    1c5d:	49 09 c8             	or     r8,rcx
    1c60:	c4 41 c3 2a e8       	vcvtsi2sd xmm13,xmm7,r8
    1c65:	c4 41 13 58 f5       	vaddsd xmm14,xmm13,xmm13
    1c6a:	c4 c1 c3 2a c3       	vcvtsi2sd xmm0,xmm7,r11
    1c6f:	4d 85 db             	test   r11,r11
    1c72:	79 17                	jns    1c8b <main+0xa0b>
    1c74:	4c 89 de             	mov    rsi,r11
    1c77:	41 83 e3 01          	and    r11d,0x1
    1c7b:	48 d1 ee             	shr    rsi,1
    1c7e:	49 09 f3             	or     r11,rsi
    1c81:	c4 41 c3 2a fb       	vcvtsi2sd xmm15,xmm7,r11
    1c86:	c4 c1 03 58 c7       	vaddsd xmm0,xmm15,xmm15
    1c8b:	c5 8b 59 d0          	vmulsd xmm2,xmm14,xmm0
    1c8f:	48 85 c0             	test   rax,rax
    1c92:	78 5f                	js     1cf3 <main+0xa73>
    1c94:	c4 e1 c3 2a f0       	vcvtsi2sd xmm6,xmm7,rax
    1c99:	c5 cb 59 3d 17 15 00 	vmulsd xmm7,xmm6,QWORD PTR [rip+0x1517]        # 31b8 <_IO_stdin_used+0x1b8>
    1ca0:	00 
    1ca1:	c5 eb 59 ef          	vmulsd xmm5,xmm2,xmm7
    1ca5:	c5 d3 5e d1          	vdivsd xmm2,xmm5,xmm1
    1ca9:	c5 23 11 d8          	vmovsd xmm0,xmm11,xmm11
    1cad:	48 8d 35 ac 14 00 00 	lea    rsi,[rip+0x14ac]        # 3160 <_IO_stdin_used+0x160>
    1cb4:	bf 02 00 00 00       	mov    edi,0x2
    1cb9:	b8 03 00 00 00       	mov    eax,0x3
    1cbe:	48 89 55 88          	mov    QWORD PTR [rbp-0x78],rdx
    1cc2:	e8 79 f5 ff ff       	call   1240 <__printf_chk@plt>
    1cc7:	48 8b bd 58 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xa8]
    1cce:	e8 1d 02 00 00       	call   1ef0 <matrix_free>
    1cd3:	48 8b bd 30 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xd0]
    1cda:	e8 11 02 00 00       	call   1ef0 <matrix_free>
    1cdf:	48 8b 7d 88          	mov    rdi,QWORD PTR [rbp-0x78]
    1ce3:	e8 08 02 00 00       	call   1ef0 <matrix_free>
    1ce8:	e9 ef f5 ff ff       	jmp    12dc <main+0x5c>
    1ced:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
    1cf1:	eb b6                	jmp    1ca9 <main+0xa29>
    1cf3:	49 89 c6             	mov    r14,rax
    1cf6:	83 e0 01             	and    eax,0x1
    1cf9:	49 d1 ee             	shr    r14,1
    1cfc:	4c 09 f0             	or     rax,r14
    1cff:	c4 e1 c3 2a d8       	vcvtsi2sd xmm3,xmm7,rax
    1d04:	c5 e3 58 f3          	vaddsd xmm6,xmm3,xmm3
    1d08:	eb 8f                	jmp    1c99 <main+0xa19>
    1d0a:	48 8b 3d 0f 33 00 00 	mov    rdi,QWORD PTR [rip+0x330f]        # 5020 <stderr@GLIBC_2.2.5>
    1d11:	4c 89 f1             	mov    rcx,r14
    1d14:	48 8d 15 2d 13 00 00 	lea    rdx,[rip+0x132d]        # 3048 <_IO_stdin_used+0x48>
    1d1b:	be 02 00 00 00       	mov    esi,0x2
    1d20:	31 c0                	xor    eax,eax
    1d22:	e8 49 f5 ff ff       	call   1270 <__fprintf_chk@plt>
    1d27:	e9 aa f5 ff ff       	jmp    12d6 <main+0x56>
    1d2c:	e8 9f f4 ff ff       	call   11d0 <__stack_chk_fail@plt>
    1d31:	48 8b 3d e8 32 00 00 	mov    rdi,QWORD PTR [rip+0x32e8]        # 5020 <stderr@GLIBC_2.2.5>
    1d38:	4c 89 f9             	mov    rcx,r15
    1d3b:	48 8d 15 06 13 00 00 	lea    rdx,[rip+0x1306]        # 3048 <_IO_stdin_used+0x48>
    1d42:	be 02 00 00 00       	mov    esi,0x2
    1d47:	31 c0                	xor    eax,eax
    1d49:	e8 22 f5 ff ff       	call   1270 <__fprintf_chk@plt>
    1d4e:	4c 89 e7             	mov    rdi,r12
    1d51:	e8 5a f4 ff ff       	call   11b0 <fclose@plt>
    1d56:	e9 7b f5 ff ff       	jmp    12d6 <main+0x56>
    1d5b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]

0000000000001d60 <set_fast_math>:
    1d60:	f3 0f 1e fa          	endbr64
    1d64:	55                   	push   rbp
    1d65:	48 89 e5             	mov    rbp,rsp
    1d68:	0f ae 5d fc          	stmxcsr DWORD PTR [rbp-0x4]
    1d6c:	81 4d fc 40 80 00 00 	or     DWORD PTR [rbp-0x4],0x8040
    1d73:	0f ae 55 fc          	ldmxcsr DWORD PTR [rbp-0x4]
    1d77:	5d                   	pop    rbp
    1d78:	c3                   	ret
    1d79:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001d80 <_start>:
    1d80:	f3 0f 1e fa          	endbr64
    1d84:	31 ed                	xor    ebp,ebp
    1d86:	49 89 d1             	mov    r9,rdx
    1d89:	5e                   	pop    rsi
    1d8a:	48 89 e2             	mov    rdx,rsp
    1d8d:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
    1d91:	50                   	push   rax
    1d92:	54                   	push   rsp
    1d93:	45 31 c0             	xor    r8d,r8d
    1d96:	31 c9                	xor    ecx,ecx
    1d98:	48 8d 3d e1 f4 ff ff 	lea    rdi,[rip+0xfffffffffffff4e1]        # 1280 <main>
    1d9f:	ff 15 33 32 00 00    	call   QWORD PTR [rip+0x3233]        # 4fd8 <__libc_start_main@GLIBC_2.34>
    1da5:	f4                   	hlt
    1da6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    1dad:	00 00 00 

0000000000001db0 <deregister_tm_clones>:
    1db0:	48 8d 3d 59 32 00 00 	lea    rdi,[rip+0x3259]        # 5010 <__TMC_END__>
    1db7:	48 8d 05 52 32 00 00 	lea    rax,[rip+0x3252]        # 5010 <__TMC_END__>
    1dbe:	48 39 f8             	cmp    rax,rdi
    1dc1:	74 15                	je     1dd8 <deregister_tm_clones+0x28>
    1dc3:	48 8b 05 16 32 00 00 	mov    rax,QWORD PTR [rip+0x3216]        # 4fe0 <_ITM_deregisterTMCloneTable@Base>
    1dca:	48 85 c0             	test   rax,rax
    1dcd:	74 09                	je     1dd8 <deregister_tm_clones+0x28>
    1dcf:	ff e0                	jmp    rax
    1dd1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    1dd8:	c3                   	ret
    1dd9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001de0 <register_tm_clones>:
    1de0:	48 8d 3d 29 32 00 00 	lea    rdi,[rip+0x3229]        # 5010 <__TMC_END__>
    1de7:	48 8d 35 22 32 00 00 	lea    rsi,[rip+0x3222]        # 5010 <__TMC_END__>
    1dee:	48 29 fe             	sub    rsi,rdi
    1df1:	48 89 f0             	mov    rax,rsi
    1df4:	48 c1 ee 3f          	shr    rsi,0x3f
    1df8:	48 c1 f8 03          	sar    rax,0x3
    1dfc:	48 01 c6             	add    rsi,rax
    1dff:	48 d1 fe             	sar    rsi,1
    1e02:	74 14                	je     1e18 <register_tm_clones+0x38>
    1e04:	48 8b 05 e5 31 00 00 	mov    rax,QWORD PTR [rip+0x31e5]        # 4ff0 <_ITM_registerTMCloneTable@Base>
    1e0b:	48 85 c0             	test   rax,rax
    1e0e:	74 08                	je     1e18 <register_tm_clones+0x38>
    1e10:	ff e0                	jmp    rax
    1e12:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
    1e18:	c3                   	ret
    1e19:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001e20 <__do_global_dtors_aux>:
    1e20:	f3 0f 1e fa          	endbr64
    1e24:	80 3d fd 31 00 00 00 	cmp    BYTE PTR [rip+0x31fd],0x0        # 5028 <completed.0>
    1e2b:	75 2b                	jne    1e58 <__do_global_dtors_aux+0x38>
    1e2d:	55                   	push   rbp
    1e2e:	48 83 3d c2 31 00 00 	cmp    QWORD PTR [rip+0x31c2],0x0        # 4ff8 <__cxa_finalize@GLIBC_2.2.5>
    1e35:	00 
    1e36:	48 89 e5             	mov    rbp,rsp
    1e39:	74 0c                	je     1e47 <__do_global_dtors_aux+0x27>
    1e3b:	48 8b 3d c6 31 00 00 	mov    rdi,QWORD PTR [rip+0x31c6]        # 5008 <__dso_handle>
    1e42:	e8 09 f3 ff ff       	call   1150 <__cxa_finalize@plt>
    1e47:	e8 64 ff ff ff       	call   1db0 <deregister_tm_clones>
    1e4c:	c6 05 d5 31 00 00 01 	mov    BYTE PTR [rip+0x31d5],0x1        # 5028 <completed.0>
    1e53:	5d                   	pop    rbp
    1e54:	c3                   	ret
    1e55:	0f 1f 00             	nop    DWORD PTR [rax]
    1e58:	c3                   	ret
    1e59:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001e60 <frame_dummy>:
    1e60:	f3 0f 1e fa          	endbr64
    1e64:	e9 77 ff ff ff       	jmp    1de0 <register_tm_clones>
    1e69:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001e70 <matrix_create>:
    1e70:	f3 0f 1e fa          	endbr64
    1e74:	41 55                	push   r13
    1e76:	c4 e1 f9 6e c7       	vmovq  xmm0,rdi
    1e7b:	41 54                	push   r12
    1e7d:	55                   	push   rbp
    1e7e:	53                   	push   rbx
    1e7f:	c4 e3 f9 22 ce 01    	vpinsrq xmm1,xmm0,rsi,0x1
    1e85:	48 89 fb             	mov    rbx,rdi
    1e88:	bf 18 00 00 00       	mov    edi,0x18
    1e8d:	48 83 ec 18          	sub    rsp,0x18
    1e91:	49 89 f4             	mov    r12,rsi
    1e94:	c5 f9 7f 0c 24       	vmovdqa XMMWORD PTR [rsp],xmm1
    1e99:	e8 92 f3 ff ff       	call   1230 <malloc@plt>
    1e9e:	48 85 c0             	test   rax,rax
    1ea1:	74 3f                	je     1ee2 <matrix_create+0x72>
    1ea3:	c5 f9 6f 14 24       	vmovdqa xmm2,XMMWORD PTR [rsp]
    1ea8:	49 0f af dc          	imul   rbx,r12
    1eac:	48 89 c5             	mov    rbp,rax
    1eaf:	49 89 c5             	mov    r13,rax
    1eb2:	48 8d 3c 9d 00 00 00 	lea    rdi,[rbx*4+0x0]
    1eb9:	00 
    1eba:	c5 fa 7f 10          	vmovdqu XMMWORD PTR [rax],xmm2
    1ebe:	e8 6d f3 ff ff       	call   1230 <malloc@plt>
    1ec3:	48 89 45 10          	mov    QWORD PTR [rbp+0x10],rax
    1ec7:	48 85 c0             	test   rax,rax
    1eca:	74 0e                	je     1eda <matrix_create+0x6a>
    1ecc:	48 83 c4 18          	add    rsp,0x18
    1ed0:	4c 89 e8             	mov    rax,r13
    1ed3:	5b                   	pop    rbx
    1ed4:	5d                   	pop    rbp
    1ed5:	41 5c                	pop    r12
    1ed7:	41 5d                	pop    r13
    1ed9:	c3                   	ret
    1eda:	48 89 ef             	mov    rdi,rbp
    1edd:	e8 8e f2 ff ff       	call   1170 <free@plt>
    1ee2:	45 31 ed             	xor    r13d,r13d
    1ee5:	eb e5                	jmp    1ecc <matrix_create+0x5c>
    1ee7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
    1eee:	00 00 

0000000000001ef0 <matrix_free>:
    1ef0:	f3 0f 1e fa          	endbr64
    1ef4:	48 85 ff             	test   rdi,rdi
    1ef7:	74 17                	je     1f10 <matrix_free+0x20>
    1ef9:	53                   	push   rbx
    1efa:	48 89 fb             	mov    rbx,rdi
    1efd:	48 8b 7f 10          	mov    rdi,QWORD PTR [rdi+0x10]
    1f01:	e8 6a f2 ff ff       	call   1170 <free@plt>
    1f06:	48 89 df             	mov    rdi,rbx
    1f09:	5b                   	pop    rbx
    1f0a:	e9 61 f2 ff ff       	jmp    1170 <free@plt>
    1f0f:	90                   	nop
    1f10:	c3                   	ret
    1f11:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    1f18:	00 00 00 
    1f1b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]

0000000000001f20 <matrix_read_csv>:
    1f20:	f3 0f 1e fa          	endbr64
    1f24:	41 57                	push   r15
    1f26:	41 56                	push   r14
    1f28:	41 55                	push   r13
    1f2a:	41 54                	push   r12
    1f2c:	55                   	push   rbp
    1f2d:	53                   	push   rbx
    1f2e:	48 81 ec 00 10 00 00 	sub    rsp,0x1000
    1f35:	48 83 0c 24 00       	or     QWORD PTR [rsp],0x0
    1f3a:	48 83 ec 68          	sub    rsp,0x68
    1f3e:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    1f45:	00 00 
    1f47:	48 89 84 24 58 10 00 	mov    QWORD PTR [rsp+0x1058],rax
    1f4e:	00 
    1f4f:	31 c0                	xor    eax,eax
    1f51:	48 85 ff             	test   rdi,rdi
    1f54:	0f 84 f3 00 00 00    	je     204d <matrix_read_csv+0x12d>
    1f5a:	48 89 f5             	mov    rbp,rsi
    1f5d:	48 85 f6             	test   rsi,rsi
    1f60:	0f 84 e7 00 00 00    	je     204d <matrix_read_csv+0x12d>
    1f66:	48 8d 35 25 12 00 00 	lea    rsi,[rip+0x1225]        # 3192 <_IO_stdin_used+0x192>
    1f6d:	e8 de f2 ff ff       	call   1250 <fopen@plt>
    1f72:	49 89 c4             	mov    r12,rax
    1f75:	48 85 c0             	test   rax,rax
    1f78:	0f 84 cf 00 00 00    	je     204d <matrix_read_csv+0x12d>
    1f7e:	48 8d 7c 24 50       	lea    rdi,[rsp+0x50]
    1f83:	48 89 c2             	mov    rdx,rax
    1f86:	be 00 10 00 00       	mov    esi,0x1000
    1f8b:	48 89 7c 24 10       	mov    QWORD PTR [rsp+0x10],rdi
    1f90:	e8 7b f2 ff ff       	call   1210 <fgets@plt>
    1f95:	48 85 c0             	test   rax,rax
    1f98:	0f 84 a7 00 00 00    	je     2045 <matrix_read_csv+0x125>
    1f9e:	80 7c 24 50 2d       	cmp    BYTE PTR [rsp+0x50],0x2d
    1fa3:	0f 84 9c 00 00 00    	je     2045 <matrix_read_csv+0x125>
    1fa9:	e8 d2 f1 ff ff       	call   1180 <__errno_location@plt>
    1fae:	4c 8b 7c 24 10       	mov    r15,QWORD PTR [rsp+0x10]
    1fb3:	4c 8d 74 24 48       	lea    r14,[rsp+0x48]
    1fb8:	ba 0a 00 00 00       	mov    edx,0xa
    1fbd:	48 89 c3             	mov    rbx,rax
    1fc0:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
    1fc6:	4c 89 f6             	mov    rsi,r14
    1fc9:	4c 89 34 24          	mov    QWORD PTR [rsp],r14
    1fcd:	4c 89 ff             	mov    rdi,r15
    1fd0:	e8 4b f2 ff ff       	call   1220 <strtoull@plt>
    1fd5:	83 3b 22             	cmp    DWORD PTR [rbx],0x22
    1fd8:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
    1fdd:	74 66                	je     2045 <matrix_read_csv+0x125>
    1fdf:	48 8b 44 24 48       	mov    rax,QWORD PTR [rsp+0x48]
    1fe4:	4c 39 f8             	cmp    rax,r15
    1fe7:	74 5c                	je     2045 <matrix_read_csv+0x125>
    1fe9:	80 38 2c             	cmp    BYTE PTR [rax],0x2c
    1fec:	75 57                	jne    2045 <matrix_read_csv+0x125>
    1fee:	80 78 01 2d          	cmp    BYTE PTR [rax+0x1],0x2d
    1ff2:	4c 8d 68 01          	lea    r13,[rax+0x1]
    1ff6:	74 4d                	je     2045 <matrix_read_csv+0x125>
    1ff8:	4c 89 f6             	mov    rsi,r14
    1ffb:	c7 03 00 00 00 00    	mov    DWORD PTR [rbx],0x0
    2001:	ba 0a 00 00 00       	mov    edx,0xa
    2006:	4c 89 ef             	mov    rdi,r13
    2009:	e8 12 f2 ff ff       	call   1220 <strtoull@plt>
    200e:	83 3b 22             	cmp    DWORD PTR [rbx],0x22
    2011:	48 89 c6             	mov    rsi,rax
    2014:	74 2f                	je     2045 <matrix_read_csv+0x125>
    2016:	48 8b 4c 24 48       	mov    rcx,QWORD PTR [rsp+0x48]
    201b:	4c 39 e9             	cmp    rcx,r13
    201e:	74 25                	je     2045 <matrix_read_csv+0x125>
    2020:	0f b6 11             	movzx  edx,BYTE PTR [rcx]
    2023:	4c 8b 4c 24 08       	mov    r9,QWORD PTR [rsp+0x8]
    2028:	84 d2                	test   dl,dl
    202a:	74 65                	je     2091 <matrix_read_csv+0x171>
    202c:	49 ba ff d9 ff ff fe 	movabs r10,0xfffffffeffffd9ff
    2033:	ff ff ff 
    2036:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    203d:	00 00 00 
    2040:	80 fa 20             	cmp    dl,0x20
    2043:	76 3b                	jbe    2080 <matrix_read_csv+0x160>
    2045:	4c 89 e7             	mov    rdi,r12
    2048:	e8 63 f1 ff ff       	call   11b0 <fclose@plt>
    204d:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2052:	48 8b 94 24 58 10 00 	mov    rdx,QWORD PTR [rsp+0x1058]
    2059:	00 
    205a:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    2061:	00 00 
    2063:	0f 85 40 04 00 00    	jne    24a9 <matrix_read_csv+0x589>
    2069:	48 81 c4 68 10 00 00 	add    rsp,0x1068
    2070:	5b                   	pop    rbx
    2071:	5d                   	pop    rbp
    2072:	41 5c                	pop    r12
    2074:	41 5d                	pop    r13
    2076:	41 5e                	pop    r14
    2078:	41 5f                	pop    r15
    207a:	c3                   	ret
    207b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
    2080:	49 0f a3 d2          	bt     r10,rdx
    2084:	72 bf                	jb     2045 <matrix_read_csv+0x125>
    2086:	0f b6 51 01          	movzx  edx,BYTE PTR [rcx+0x1]
    208a:	48 ff c1             	inc    rcx
    208d:	84 d2                	test   dl,dl
    208f:	75 af                	jne    2040 <matrix_read_csv+0x120>
    2091:	48 85 f6             	test   rsi,rsi
    2094:	74 af                	je     2045 <matrix_read_csv+0x125>
    2096:	4d 85 c9             	test   r9,r9
    2099:	74 aa                	je     2045 <matrix_read_csv+0x125>
    209b:	4c 89 c8             	mov    rax,r9
    209e:	48 f7 e6             	mul    rsi
    20a1:	70 a2                	jo     2045 <matrix_read_csv+0x125>
    20a3:	48 c1 e8 3e          	shr    rax,0x3e
    20a7:	75 9c                	jne    2045 <matrix_read_csv+0x125>
    20a9:	4c 39 4d 00          	cmp    QWORD PTR [rbp+0x0],r9
    20ad:	75 96                	jne    2045 <matrix_read_csv+0x125>
    20af:	48 39 75 08          	cmp    QWORD PTR [rbp+0x8],rsi
    20b3:	75 90                	jne    2045 <matrix_read_csv+0x125>
    20b5:	48 83 7d 10 00       	cmp    QWORD PTR [rbp+0x10],0x0
    20ba:	74 89                	je     2045 <matrix_read_csv+0x125>
    20bc:	4c 8d 5c 24 51       	lea    r11,[rsp+0x51]
    20c1:	48 c7 44 24 20 00 00 	mov    QWORD PTR [rsp+0x20],0x0
    20c8:	00 00 
    20ca:	48 c7 44 24 30 00 00 	mov    QWORD PTR [rsp+0x30],0x0
    20d1:	00 00 
    20d3:	4c 89 64 24 18       	mov    QWORD PTR [rsp+0x18],r12
    20d8:	4c 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],r11
    20dd:	4c 89 4c 24 38       	mov    QWORD PTR [rsp+0x38],r9
    20e2:	48 89 74 24 08       	mov    QWORD PTR [rsp+0x8],rsi
    20e7:	be 00 10 00 00       	mov    esi,0x1000
    20ec:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
    20f1:	48 8b 7c 24 10       	mov    rdi,QWORD PTR [rsp+0x10]
    20f6:	e8 15 f1 ff ff       	call   1210 <fgets@plt>
    20fb:	48 85 c0             	test   rax,rax
    20fe:	0f 84 a2 02 00 00    	je     23a6 <matrix_read_csv+0x486>
    2104:	80 7c 24 50 00       	cmp    BYTE PTR [rsp+0x50],0x0
    2109:	74 16                	je     2121 <matrix_read_csv+0x201>
    210b:	48 8b 7c 24 28       	mov    rdi,QWORD PTR [rsp+0x28]
    2110:	e8 ab f0 ff ff       	call   11c0 <strlen@plt>
    2115:	48 3d fe 0f 00 00    	cmp    rax,0xffe
    211b:	0f 84 3f 03 00 00    	je     2460 <matrix_read_csv+0x540>
    2121:	48 8b 7c 24 08       	mov    rdi,QWORD PTR [rsp+0x8]
    2126:	4c 8b 64 24 20       	mov    r12,QWORD PTR [rsp+0x20]
    212b:	4c 8b 74 24 10       	mov    r14,QWORD PTR [rsp+0x10]
    2130:	4c 8d 7f ff          	lea    r15,[rdi-0x1]
    2134:	4e 8d 2c a5 00 00 00 	lea    r13,[r12*4+0x0]
    213b:	00 
    213c:	45 31 e4             	xor    r12d,r12d
    213f:	41 83 e7 03          	and    r15d,0x3
    2143:	0f 84 07 01 00 00    	je     2250 <matrix_read_csv+0x330>
    2149:	48 8b 34 24          	mov    rsi,QWORD PTR [rsp]
    214d:	c7 03 00 00 00 00    	mov    DWORD PTR [rbx],0x0
    2153:	4c 89 f7             	mov    rdi,r14
    2156:	e8 85 f0 ff ff       	call   11e0 <strtof@plt>
    215b:	83 3b 22             	cmp    DWORD PTR [rbx],0x22
    215e:	0f 84 2c 03 00 00    	je     2490 <matrix_read_csv+0x570>
    2164:	4c 8b 44 24 48       	mov    r8,QWORD PTR [rsp+0x48]
    2169:	4d 39 c6             	cmp    r14,r8
    216c:	0f 84 1e 03 00 00    	je     2490 <matrix_read_csv+0x570>
    2172:	4c 8b 75 10          	mov    r14,QWORD PTR [rbp+0x10]
    2176:	48 8b 74 24 08       	mov    rsi,QWORD PTR [rsp+0x8]
    217b:	41 bc 01 00 00 00    	mov    r12d,0x1
    2181:	c4 81 7a 11 04 2e    	vmovss DWORD PTR [r14+r13*1],xmm0
    2187:	49 39 f4             	cmp    r12,rsi
    218a:	0f 83 f0 01 00 00    	jae    2380 <matrix_read_csv+0x460>
    2190:	41 80 38 2c          	cmp    BYTE PTR [r8],0x2c
    2194:	0f 85 f6 02 00 00    	jne    2490 <matrix_read_csv+0x570>
    219a:	4d 8d 70 01          	lea    r14,[r8+0x1]
    219e:	49 83 c5 04          	add    r13,0x4
    21a2:	49 83 ff 01          	cmp    r15,0x1
    21a6:	0f 84 a4 00 00 00    	je     2250 <matrix_read_csv+0x330>
    21ac:	49 83 ff 02          	cmp    r15,0x2
    21b0:	74 4a                	je     21fc <matrix_read_csv+0x2dc>
    21b2:	48 8b 34 24          	mov    rsi,QWORD PTR [rsp]
    21b6:	c7 03 00 00 00 00    	mov    DWORD PTR [rbx],0x0
    21bc:	4c 89 f7             	mov    rdi,r14
    21bf:	e8 1c f0 ff ff       	call   11e0 <strtof@plt>
    21c4:	83 3b 22             	cmp    DWORD PTR [rbx],0x22
    21c7:	0f 84 c3 02 00 00    	je     2490 <matrix_read_csv+0x570>
    21cd:	48 8b 4c 24 48       	mov    rcx,QWORD PTR [rsp+0x48]
    21d2:	49 39 ce             	cmp    r14,rcx
    21d5:	0f 84 b5 02 00 00    	je     2490 <matrix_read_csv+0x570>
    21db:	4c 8b 4d 10          	mov    r9,QWORD PTR [rbp+0x10]
    21df:	41 bc 02 00 00 00    	mov    r12d,0x2
    21e5:	c4 81 7a 11 04 29    	vmovss DWORD PTR [r9+r13*1],xmm0
    21eb:	80 39 2c             	cmp    BYTE PTR [rcx],0x2c
    21ee:	0f 85 9c 02 00 00    	jne    2490 <matrix_read_csv+0x570>
    21f4:	4c 8d 71 01          	lea    r14,[rcx+0x1]
    21f8:	49 83 c5 04          	add    r13,0x4
    21fc:	48 8b 34 24          	mov    rsi,QWORD PTR [rsp]
    2200:	c7 03 00 00 00 00    	mov    DWORD PTR [rbx],0x0
    2206:	4c 89 f7             	mov    rdi,r14
    2209:	e8 d2 ef ff ff       	call   11e0 <strtof@plt>
    220e:	83 3b 22             	cmp    DWORD PTR [rbx],0x22
    2211:	0f 84 79 02 00 00    	je     2490 <matrix_read_csv+0x570>
    2217:	4c 8b 54 24 48       	mov    r10,QWORD PTR [rsp+0x48]
    221c:	4d 39 d6             	cmp    r14,r10
    221f:	0f 84 6b 02 00 00    	je     2490 <matrix_read_csv+0x570>
    2225:	48 8b 55 10          	mov    rdx,QWORD PTR [rbp+0x10]
    2229:	49 ff c4             	inc    r12
    222c:	c4 a1 7a 11 04 2a    	vmovss DWORD PTR [rdx+r13*1],xmm0
    2232:	41 80 3a 2c          	cmp    BYTE PTR [r10],0x2c
    2236:	0f 85 54 02 00 00    	jne    2490 <matrix_read_csv+0x570>
    223c:	4d 8d 7a 01          	lea    r15,[r10+0x1]
    2240:	49 83 c5 04          	add    r13,0x4
    2244:	eb 0d                	jmp    2253 <matrix_read_csv+0x333>
    2246:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    224d:	00 00 00 
    2250:	4d 89 f7             	mov    r15,r14
    2253:	48 8b 34 24          	mov    rsi,QWORD PTR [rsp]
    2257:	c7 03 00 00 00 00    	mov    DWORD PTR [rbx],0x0
    225d:	4c 89 ff             	mov    rdi,r15
    2260:	e8 7b ef ff ff       	call   11e0 <strtof@plt>
    2265:	83 3b 22             	cmp    DWORD PTR [rbx],0x22
    2268:	0f 84 22 02 00 00    	je     2490 <matrix_read_csv+0x570>
    226e:	4c 8b 44 24 48       	mov    r8,QWORD PTR [rsp+0x48]
    2273:	4d 39 c7             	cmp    r15,r8
    2276:	0f 84 14 02 00 00    	je     2490 <matrix_read_csv+0x570>
    227c:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
    2280:	4c 8b 5c 24 08       	mov    r11,QWORD PTR [rsp+0x8]
    2285:	49 ff c4             	inc    r12
    2288:	c4 a1 7a 11 04 28    	vmovss DWORD PTR [rax+r13*1],xmm0
    228e:	4d 39 dc             	cmp    r12,r11
    2291:	0f 83 e9 00 00 00    	jae    2380 <matrix_read_csv+0x460>
    2297:	41 80 38 2c          	cmp    BYTE PTR [r8],0x2c
    229b:	0f 85 ef 01 00 00    	jne    2490 <matrix_read_csv+0x570>
    22a1:	48 8b 34 24          	mov    rsi,QWORD PTR [rsp]
    22a5:	4d 8d 78 01          	lea    r15,[r8+0x1]
    22a9:	c7 03 00 00 00 00    	mov    DWORD PTR [rbx],0x0
    22af:	4d 8d 75 04          	lea    r14,[r13+0x4]
    22b3:	4c 89 ff             	mov    rdi,r15
    22b6:	e8 25 ef ff ff       	call   11e0 <strtof@plt>
    22bb:	83 3b 22             	cmp    DWORD PTR [rbx],0x22
    22be:	0f 84 cc 01 00 00    	je     2490 <matrix_read_csv+0x570>
    22c4:	4c 8b 54 24 48       	mov    r10,QWORD PTR [rsp+0x48]
    22c9:	4d 39 d7             	cmp    r15,r10
    22cc:	0f 84 be 01 00 00    	je     2490 <matrix_read_csv+0x570>
    22d2:	48 8b 55 10          	mov    rdx,QWORD PTR [rbp+0x10]
    22d6:	c4 a1 7a 11 04 32    	vmovss DWORD PTR [rdx+r14*1],xmm0
    22dc:	41 80 3a 2c          	cmp    BYTE PTR [r10],0x2c
    22e0:	0f 85 aa 01 00 00    	jne    2490 <matrix_read_csv+0x570>
    22e6:	48 8b 34 24          	mov    rsi,QWORD PTR [rsp]
    22ea:	4d 8d 7a 01          	lea    r15,[r10+0x1]
    22ee:	c7 03 00 00 00 00    	mov    DWORD PTR [rbx],0x0
    22f4:	49 83 c5 08          	add    r13,0x8
    22f8:	4c 89 ff             	mov    rdi,r15
    22fb:	e8 e0 ee ff ff       	call   11e0 <strtof@plt>
    2300:	83 3b 22             	cmp    DWORD PTR [rbx],0x22
    2303:	0f 84 87 01 00 00    	je     2490 <matrix_read_csv+0x570>
    2309:	48 8b 44 24 48       	mov    rax,QWORD PTR [rsp+0x48]
    230e:	49 39 c7             	cmp    r15,rax
    2311:	0f 84 79 01 00 00    	je     2490 <matrix_read_csv+0x570>
    2317:	4c 8b 5d 10          	mov    r11,QWORD PTR [rbp+0x10]
    231b:	c4 81 7a 11 04 2b    	vmovss DWORD PTR [r11+r13*1],xmm0
    2321:	80 38 2c             	cmp    BYTE PTR [rax],0x2c
    2324:	0f 85 66 01 00 00    	jne    2490 <matrix_read_csv+0x570>
    232a:	48 8b 34 24          	mov    rsi,QWORD PTR [rsp]
    232e:	4c 8d 68 01          	lea    r13,[rax+0x1]
    2332:	c7 03 00 00 00 00    	mov    DWORD PTR [rbx],0x0
    2338:	4c 89 ef             	mov    rdi,r13
    233b:	e8 a0 ee ff ff       	call   11e0 <strtof@plt>
    2340:	83 3b 22             	cmp    DWORD PTR [rbx],0x22
    2343:	0f 84 47 01 00 00    	je     2490 <matrix_read_csv+0x570>
    2349:	48 8b 7c 24 48       	mov    rdi,QWORD PTR [rsp+0x48]
    234e:	49 39 fd             	cmp    r13,rdi
    2351:	0f 84 39 01 00 00    	je     2490 <matrix_read_csv+0x570>
    2357:	4c 8b 45 10          	mov    r8,QWORD PTR [rbp+0x10]
    235b:	49 83 c4 03          	add    r12,0x3
    235f:	c4 81 7a 11 44 30 08 	vmovss DWORD PTR [r8+r14*1+0x8],xmm0
    2366:	80 3f 2c             	cmp    BYTE PTR [rdi],0x2c
    2369:	0f 85 21 01 00 00    	jne    2490 <matrix_read_csv+0x570>
    236f:	4c 8d 7f 01          	lea    r15,[rdi+0x1]
    2373:	4d 8d 6e 0c          	lea    r13,[r14+0xc]
    2377:	e9 d7 fe ff ff       	jmp    2253 <matrix_read_csv+0x333>
    237c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    2380:	41 0f b6 38          	movzx  edi,BYTE PTR [r8]
    2384:	40 84 ff             	test   dil,dil
    2387:	74 4a                	je     23d3 <matrix_read_csv+0x4b3>
    2389:	49 bd ff d9 ff ff fe 	movabs r13,0xfffffffeffffd9ff
    2390:	ff ff ff 
    2393:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    239a:	00 00 00 00 
    239e:	66 90                	xchg   ax,ax
    23a0:	40 80 ff 20          	cmp    dil,0x20
    23a4:	76 1a                	jbe    23c0 <matrix_read_csv+0x4a0>
    23a6:	48 8b 7c 24 18       	mov    rdi,QWORD PTR [rsp+0x18]
    23ab:	e8 00 ee ff ff       	call   11b0 <fclose@plt>
    23b0:	e9 98 fc ff ff       	jmp    204d <matrix_read_csv+0x12d>
    23b5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    23bc:	00 00 00 00 
    23c0:	49 0f a3 fd          	bt     r13,rdi
    23c4:	72 e0                	jb     23a6 <matrix_read_csv+0x486>
    23c6:	41 0f b6 78 01       	movzx  edi,BYTE PTR [r8+0x1]
    23cb:	49 ff c0             	inc    r8
    23ce:	40 84 ff             	test   dil,dil
    23d1:	75 cd                	jne    23a0 <matrix_read_csv+0x480>
    23d3:	48 ff 44 24 30       	inc    QWORD PTR [rsp+0x30]
    23d8:	48 8b 4c 24 38       	mov    rcx,QWORD PTR [rsp+0x38]
    23dd:	4c 8b 44 24 30       	mov    r8,QWORD PTR [rsp+0x30]
    23e2:	48 8b 74 24 08       	mov    rsi,QWORD PTR [rsp+0x8]
    23e7:	48 01 74 24 20       	add    QWORD PTR [rsp+0x20],rsi
    23ec:	49 39 c8             	cmp    r8,rcx
    23ef:	0f 82 f2 fc ff ff    	jb     20e7 <matrix_read_csv+0x1c7>
    23f5:	4c 8b 64 24 18       	mov    r12,QWORD PTR [rsp+0x18]
    23fa:	48 8b 6c 24 10       	mov    rbp,QWORD PTR [rsp+0x10]
    23ff:	48 bb ff d9 ff ff fe 	movabs rbx,0xfffffffeffffd9ff
    2406:	ff ff ff 
    2409:	4c 89 e2             	mov    rdx,r12
    240c:	be 00 10 00 00       	mov    esi,0x1000
    2411:	48 89 ef             	mov    rdi,rbp
    2414:	e8 f7 ed ff ff       	call   1210 <fgets@plt>
    2419:	48 85 c0             	test   rax,rax
    241c:	74 7c                	je     249a <matrix_read_csv+0x57a>
    241e:	44 0f b6 4c 24 50    	movzx  r9d,BYTE PTR [rsp+0x50]
    2424:	49 89 ee             	mov    r14,rbp
    2427:	45 84 c9             	test   r9b,r9b
    242a:	75 1b                	jne    2447 <matrix_read_csv+0x527>
    242c:	eb db                	jmp    2409 <matrix_read_csv+0x4e9>
    242e:	66 90                	xchg   ax,ax
    2430:	4c 0f a3 cb          	bt     rbx,r9
    2434:	0f 82 0b fc ff ff    	jb     2045 <matrix_read_csv+0x125>
    243a:	45 0f b6 4e 01       	movzx  r9d,BYTE PTR [r14+0x1]
    243f:	49 ff c6             	inc    r14
    2442:	45 84 c9             	test   r9b,r9b
    2445:	74 c2                	je     2409 <matrix_read_csv+0x4e9>
    2447:	41 80 f9 20          	cmp    r9b,0x20
    244b:	0f 87 f4 fb ff ff    	ja     2045 <matrix_read_csv+0x125>
    2451:	eb dd                	jmp    2430 <matrix_read_csv+0x510>
    2453:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    245a:	00 00 00 00 
    245e:	66 90                	xchg   ax,ax
    2460:	80 bc 24 4e 10 00 00 	cmp    BYTE PTR [rsp+0x104e],0xa
    2467:	0a 
    2468:	0f 84 b3 fc ff ff    	je     2121 <matrix_read_csv+0x201>
    246e:	4c 8b 64 24 18       	mov    r12,QWORD PTR [rsp+0x18]
    2473:	eb 09                	jmp    247e <matrix_read_csv+0x55e>
    2475:	83 f8 ff             	cmp    eax,0xffffffff
    2478:	0f 84 c7 fb ff ff    	je     2045 <matrix_read_csv+0x125>
    247e:	4c 89 e7             	mov    rdi,r12
    2481:	e8 7a ed ff ff       	call   1200 <fgetc@plt>
    2486:	83 f8 0a             	cmp    eax,0xa
    2489:	75 ea                	jne    2475 <matrix_read_csv+0x555>
    248b:	e9 b5 fb ff ff       	jmp    2045 <matrix_read_csv+0x125>
    2490:	4c 8b 64 24 18       	mov    r12,QWORD PTR [rsp+0x18]
    2495:	e9 ab fb ff ff       	jmp    2045 <matrix_read_csv+0x125>
    249a:	4c 89 e7             	mov    rdi,r12
    249d:	e8 0e ed ff ff       	call   11b0 <fclose@plt>
    24a2:	31 c0                	xor    eax,eax
    24a4:	e9 a9 fb ff ff       	jmp    2052 <matrix_read_csv+0x132>
    24a9:	e8 22 ed ff ff       	call   11d0 <__stack_chk_fail@plt>
    24ae:	66 90                	xchg   ax,ax

00000000000024b0 <matrix_write_csv>:
    24b0:	f3 0f 1e fa          	endbr64
    24b4:	41 57                	push   r15
    24b6:	41 56                	push   r14
    24b8:	41 55                	push   r13
    24ba:	41 54                	push   r12
    24bc:	55                   	push   rbp
    24bd:	53                   	push   rbx
    24be:	4c 8d 9c 24 00 00 ff 	lea    r11,[rsp-0x10000]
    24c5:	ff 
    24c6:	48 81 ec 00 10 00 00 	sub    rsp,0x1000
    24cd:	48 83 0c 24 00       	or     QWORD PTR [rsp],0x0
    24d2:	4c 39 dc             	cmp    rsp,r11
    24d5:	75 ef                	jne    24c6 <matrix_write_csv+0x16>
    24d7:	48 83 ec 28          	sub    rsp,0x28
    24db:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    24e2:	00 00 
    24e4:	48 89 84 24 18 00 01 	mov    QWORD PTR [rsp+0x10018],rax
    24eb:	00 
    24ec:	31 c0                	xor    eax,eax
    24ee:	48 85 ff             	test   rdi,rdi
    24f1:	0f 84 b1 02 00 00    	je     27a8 <matrix_write_csv+0x2f8>
    24f7:	49 89 f6             	mov    r14,rsi
    24fa:	48 85 f6             	test   rsi,rsi
    24fd:	0f 84 a5 02 00 00    	je     27a8 <matrix_write_csv+0x2f8>
    2503:	48 83 7e 10 00       	cmp    QWORD PTR [rsi+0x10],0x0
    2508:	0f 84 9a 02 00 00    	je     27a8 <matrix_write_csv+0x2f8>
    250e:	48 8b 0e             	mov    rcx,QWORD PTR [rsi]
    2511:	48 8b 56 08          	mov    rdx,QWORD PTR [rsi+0x8]
    2515:	48 85 c9             	test   rcx,rcx
    2518:	0f 84 8a 02 00 00    	je     27a8 <matrix_write_csv+0x2f8>
    251e:	48 85 d2             	test   rdx,rdx
    2521:	0f 84 81 02 00 00    	je     27a8 <matrix_write_csv+0x2f8>
    2527:	48 89 d0             	mov    rax,rdx
    252a:	48 f7 e1             	mul    rcx
    252d:	48 89 04 24          	mov    QWORD PTR [rsp],rax
    2531:	0f 80 71 02 00 00    	jo     27a8 <matrix_write_csv+0x2f8>
    2537:	49 89 c4             	mov    r12,rax
    253a:	48 c1 e8 3e          	shr    rax,0x3e
    253e:	0f 85 64 02 00 00    	jne    27a8 <matrix_write_csv+0x2f8>
    2544:	48 8d 35 4c 0c 00 00 	lea    rsi,[rip+0xc4c]        # 3197 <_IO_stdin_used+0x197>
    254b:	e8 00 ed ff ff       	call   1250 <fopen@plt>
    2550:	49 89 c7             	mov    r15,rax
    2553:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
    2558:	48 85 c0             	test   rax,rax
    255b:	0f 84 47 02 00 00    	je     27a8 <matrix_write_csv+0x2f8>
    2561:	48 8d 6c 24 10       	lea    rbp,[rsp+0x10]
    2566:	48 83 ec 08          	sub    rsp,0x8
    256a:	41 ff 76 08          	push   QWORD PTR [r14+0x8]
    256e:	4c 8d 05 25 0c 00 00 	lea    r8,[rip+0xc25]        # 319a <_IO_stdin_used+0x19a>
    2575:	4d 8b 0e             	mov    r9,QWORD PTR [r14]
    2578:	b9 00 00 01 00       	mov    ecx,0x10000
    257d:	ba 02 00 00 00       	mov    edx,0x2
    2582:	be 00 00 01 00       	mov    esi,0x10000
    2587:	48 89 ef             	mov    rdi,rbp
    258a:	31 c0                	xor    eax,eax
    258c:	e8 cf eb ff ff       	call   1160 <__snprintf_chk@plt>
    2591:	4c 89 f9             	mov    rcx,r15
    2594:	be 01 00 00 00       	mov    esi,0x1
    2599:	48 89 ef             	mov    rdi,rbp
    259c:	48 63 d8             	movsxd rbx,eax
    259f:	48 89 da             	mov    rdx,rbx
    25a2:	e8 b9 ec ff ff       	call   1260 <fwrite@plt>
    25a7:	5a                   	pop    rdx
    25a8:	59                   	pop    rcx
    25a9:	48 39 c3             	cmp    rbx,rax
    25ac:	0f 85 ec 01 00 00    	jne    279e <matrix_write_csv+0x2ee>
    25b2:	31 db                	xor    ebx,ebx
    25b4:	45 31 ff             	xor    r15d,r15d
    25b7:	4c 89 e6             	mov    rsi,r12
    25ba:	4d 85 e4             	test   r12,r12
    25bd:	0f 84 41 01 00 00    	je     2704 <matrix_write_csv+0x254>
    25c3:	4c 8d 25 cb 0b 00 00 	lea    r12,[rip+0xbcb]        # 3195 <_IO_stdin_used+0x195>
    25ca:	4c 8d 2d d2 0b 00 00 	lea    r13,[rip+0xbd2]        # 31a3 <_IO_stdin_used+0x1a3>
    25d1:	40 f6 c6 01          	test   sil,0x1
    25d5:	0f 85 65 01 00 00    	jne    2740 <matrix_write_csv+0x290>
    25db:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
    25e0:	48 ff c3             	inc    rbx
    25e3:	31 d2                	xor    edx,edx
    25e5:	4d 8b 56 10          	mov    r10,QWORD PTR [r14+0x10]
    25e9:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
    25ed:	48 89 d8             	mov    rax,rbx
    25f0:	4d 89 e9             	mov    r9,r13
    25f3:	be 00 00 01 00       	mov    esi,0x10000
    25f8:	4a 8d 7c 3d 00       	lea    rdi,[rbp+r15*1+0x0]
    25fd:	49 f7 76 08          	div    QWORD PTR [r14+0x8]
    2601:	4c 8d 05 9d 0b 00 00 	lea    r8,[rip+0xb9d]        # 31a5 <_IO_stdin_used+0x1a5>
    2608:	b8 01 00 00 00       	mov    eax,0x1
    260d:	c4 c1 72 5a 44 9a fc 	vcvtss2sd xmm0,xmm1,DWORD PTR [r10+rbx*4-0x4]
    2614:	48 85 d2             	test   rdx,rdx
    2617:	ba 02 00 00 00       	mov    edx,0x2
    261c:	4d 0f 45 cc          	cmovne r9,r12
    2620:	4c 29 fe             	sub    rsi,r15
    2623:	48 89 f1             	mov    rcx,rsi
    2626:	e8 35 eb ff ff       	call   1160 <__snprintf_chk@plt>
    262b:	48 98                	cdqe
    262d:	49 01 c7             	add    r15,rax
    2630:	49 81 ff ff 7f 00 00 	cmp    r15,0x7fff
    2637:	76 21                	jbe    265a <matrix_write_csv+0x1aa>
    2639:	48 8b 4c 24 08       	mov    rcx,QWORD PTR [rsp+0x8]
    263e:	4c 89 fa             	mov    rdx,r15
    2641:	be 01 00 00 00       	mov    esi,0x1
    2646:	48 89 ef             	mov    rdi,rbp
    2649:	e8 12 ec ff ff       	call   1260 <fwrite@plt>
    264e:	4c 39 f8             	cmp    rax,r15
    2651:	0f 85 47 01 00 00    	jne    279e <matrix_write_csv+0x2ee>
    2657:	45 31 ff             	xor    r15d,r15d
    265a:	48 ff c3             	inc    rbx
    265d:	31 d2                	xor    edx,edx
    265f:	4d 8b 5e 10          	mov    r11,QWORD PTR [r14+0x10]
    2663:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
    2667:	48 89 d8             	mov    rax,rbx
    266a:	4d 89 e9             	mov    r9,r13
    266d:	be 00 00 01 00       	mov    esi,0x10000
    2672:	4a 8d 7c 3d 00       	lea    rdi,[rbp+r15*1+0x0]
    2677:	49 f7 76 08          	div    QWORD PTR [r14+0x8]
    267b:	4c 8d 05 23 0b 00 00 	lea    r8,[rip+0xb23]        # 31a5 <_IO_stdin_used+0x1a5>
    2682:	b8 01 00 00 00       	mov    eax,0x1
    2687:	c4 c1 6a 5a 44 9b fc 	vcvtss2sd xmm0,xmm2,DWORD PTR [r11+rbx*4-0x4]
    268e:	48 85 d2             	test   rdx,rdx
    2691:	ba 02 00 00 00       	mov    edx,0x2
    2696:	4d 0f 45 cc          	cmovne r9,r12
    269a:	4c 29 fe             	sub    rsi,r15
    269d:	48 89 f1             	mov    rcx,rsi
    26a0:	e8 bb ea ff ff       	call   1160 <__snprintf_chk@plt>
    26a5:	48 98                	cdqe
    26a7:	49 01 c7             	add    r15,rax
    26aa:	49 81 ff ff 7f 00 00 	cmp    r15,0x7fff
    26b1:	76 21                	jbe    26d4 <matrix_write_csv+0x224>
    26b3:	48 8b 4c 24 08       	mov    rcx,QWORD PTR [rsp+0x8]
    26b8:	4c 89 fa             	mov    rdx,r15
    26bb:	be 01 00 00 00       	mov    esi,0x1
    26c0:	48 89 ef             	mov    rdi,rbp
    26c3:	e8 98 eb ff ff       	call   1260 <fwrite@plt>
    26c8:	4c 39 f8             	cmp    rax,r15
    26cb:	0f 85 cd 00 00 00    	jne    279e <matrix_write_csv+0x2ee>
    26d1:	45 31 ff             	xor    r15d,r15d
    26d4:	4c 8b 04 24          	mov    r8,QWORD PTR [rsp]
    26d8:	4c 39 c3             	cmp    rbx,r8
    26db:	0f 85 ff fe ff ff    	jne    25e0 <matrix_write_csv+0x130>
    26e1:	4d 85 ff             	test   r15,r15
    26e4:	74 1e                	je     2704 <matrix_write_csv+0x254>
    26e6:	48 8b 4c 24 08       	mov    rcx,QWORD PTR [rsp+0x8]
    26eb:	4c 89 fa             	mov    rdx,r15
    26ee:	be 01 00 00 00       	mov    esi,0x1
    26f3:	48 89 ef             	mov    rdi,rbp
    26f6:	e8 65 eb ff ff       	call   1260 <fwrite@plt>
    26fb:	4c 39 f8             	cmp    rax,r15
    26fe:	0f 85 9a 00 00 00    	jne    279e <matrix_write_csv+0x2ee>
    2704:	48 8b 7c 24 08       	mov    rdi,QWORD PTR [rsp+0x8]
    2709:	e8 a2 ea ff ff       	call   11b0 <fclose@plt>
    270e:	f7 d8                	neg    eax
    2710:	19 c0                	sbb    eax,eax
    2712:	48 8b 94 24 18 00 01 	mov    rdx,QWORD PTR [rsp+0x10018]
    2719:	00 
    271a:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    2721:	00 00 
    2723:	0f 85 89 00 00 00    	jne    27b2 <matrix_write_csv+0x302>
    2729:	48 81 c4 28 00 01 00 	add    rsp,0x10028
    2730:	5b                   	pop    rbx
    2731:	5d                   	pop    rbp
    2732:	41 5c                	pop    r12
    2734:	41 5d                	pop    r13
    2736:	41 5e                	pop    r14
    2738:	41 5f                	pop    r15
    273a:	c3                   	ret
    273b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
    2740:	bb 01 00 00 00       	mov    ebx,0x1
    2745:	31 d2                	xor    edx,edx
    2747:	49 8b 7e 10          	mov    rdi,QWORD PTR [r14+0x10]
    274b:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
    274f:	48 89 d8             	mov    rax,rbx
    2752:	4d 89 e9             	mov    r9,r13
    2755:	4c 8d 05 49 0a 00 00 	lea    r8,[rip+0xa49]        # 31a5 <_IO_stdin_used+0x1a5>
    275c:	b9 00 00 01 00       	mov    ecx,0x10000
    2761:	49 f7 76 08          	div    QWORD PTR [r14+0x8]
    2765:	be 00 00 01 00       	mov    esi,0x10000
    276a:	b8 01 00 00 00       	mov    eax,0x1
    276f:	c5 e2 5a 44 9f fc    	vcvtss2sd xmm0,xmm3,DWORD PTR [rdi+rbx*4-0x4]
    2775:	48 89 ef             	mov    rdi,rbp
    2778:	48 85 d2             	test   rdx,rdx
    277b:	ba 02 00 00 00       	mov    edx,0x2
    2780:	4d 0f 45 cc          	cmovne r9,r12
    2784:	e8 d7 e9 ff ff       	call   1160 <__snprintf_chk@plt>
    2789:	4c 63 f8             	movsxd r15,eax
    278c:	49 81 ff ff 7f 00 00 	cmp    r15,0x7fff
    2793:	0f 87 1a ff ff ff    	ja     26b3 <matrix_write_csv+0x203>
    2799:	e9 36 ff ff ff       	jmp    26d4 <matrix_write_csv+0x224>
    279e:	48 8b 7c 24 08       	mov    rdi,QWORD PTR [rsp+0x8]
    27a3:	e8 08 ea ff ff       	call   11b0 <fclose@plt>
    27a8:	b8 ff ff ff ff       	mov    eax,0xffffffff
    27ad:	e9 60 ff ff ff       	jmp    2712 <matrix_write_csv+0x262>
    27b2:	e8 19 ea ff ff       	call   11d0 <__stack_chk_fail@plt>
    27b7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
    27be:	00 00 

00000000000027c0 <matrix_write_bin>:
    27c0:	f3 0f 1e fa          	endbr64
    27c4:	41 56                	push   r14
    27c6:	41 55                	push   r13
    27c8:	41 54                	push   r12
    27ca:	55                   	push   rbp
    27cb:	53                   	push   rbx
    27cc:	48 83 ec 20          	sub    rsp,0x20
    27d0:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    27d7:	00 00 
    27d9:	48 89 44 24 18       	mov    QWORD PTR [rsp+0x18],rax
    27de:	31 c0                	xor    eax,eax
    27e0:	48 85 ff             	test   rdi,rdi
    27e3:	0f 84 d6 00 00 00    	je     28bf <matrix_write_bin+0xff>
    27e9:	49 89 f5             	mov    r13,rsi
    27ec:	48 85 f6             	test   rsi,rsi
    27ef:	0f 84 ca 00 00 00    	je     28bf <matrix_write_bin+0xff>
    27f5:	48 83 7e 10 00       	cmp    QWORD PTR [rsi+0x10],0x0
    27fa:	0f 84 bf 00 00 00    	je     28bf <matrix_write_bin+0xff>
    2800:	4c 8b 26             	mov    r12,QWORD PTR [rsi]
    2803:	48 8b 56 08          	mov    rdx,QWORD PTR [rsi+0x8]
    2807:	4d 85 e4             	test   r12,r12
    280a:	0f 84 af 00 00 00    	je     28bf <matrix_write_bin+0xff>
    2810:	48 85 d2             	test   rdx,rdx
    2813:	0f 84 a6 00 00 00    	je     28bf <matrix_write_bin+0xff>
    2819:	48 89 d0             	mov    rax,rdx
    281c:	49 f7 e4             	mul    r12
    281f:	40 0f 90 c5          	seto   bpl
    2823:	49 89 c4             	mov    r12,rax
    2826:	40 0f b6 ed          	movzx  ebp,bpl
    282a:	0f 80 8f 00 00 00    	jo     28bf <matrix_write_bin+0xff>
    2830:	48 c1 e8 3e          	shr    rax,0x3e
    2834:	0f 85 85 00 00 00    	jne    28bf <matrix_write_bin+0xff>
    283a:	48 8d 35 56 09 00 00 	lea    rsi,[rip+0x956]        # 3197 <_IO_stdin_used+0x197>
    2841:	e8 0a ea ff ff       	call   1250 <fopen@plt>
    2846:	49 89 c6             	mov    r14,rax
    2849:	48 85 c0             	test   rax,rax
    284c:	74 71                	je     28bf <matrix_write_bin+0xff>
    284e:	c4 c1 7a 6f 45 00    	vmovdqu xmm0,XMMWORD PTR [r13+0x0]
    2854:	48 89 e7             	mov    rdi,rsp
    2857:	48 89 c1             	mov    rcx,rax
    285a:	ba 02 00 00 00       	mov    edx,0x2
    285f:	be 08 00 00 00       	mov    esi,0x8
    2864:	c5 f9 7f 04 24       	vmovdqa XMMWORD PTR [rsp],xmm0
    2869:	e8 f2 e9 ff ff       	call   1260 <fwrite@plt>
    286e:	48 83 f8 02          	cmp    rax,0x2
    2872:	75 43                	jne    28b7 <matrix_write_bin+0xf7>
    2874:	4d 85 e4             	test   r12,r12
    2877:	75 0f                	jne    2888 <matrix_write_bin+0xc8>
    2879:	eb 75                	jmp    28f0 <matrix_write_bin+0x130>
    287b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
    2880:	48 01 dd             	add    rbp,rbx
    2883:	4c 39 e5             	cmp    rbp,r12
    2886:	73 68                	jae    28f0 <matrix_write_bin+0x130>
    2888:	49 8b 75 10          	mov    rsi,QWORD PTR [r13+0x10]
    288c:	4c 89 e3             	mov    rbx,r12
    288f:	b9 00 40 00 00       	mov    ecx,0x4000
    2894:	48 29 eb             	sub    rbx,rbp
    2897:	48 39 cb             	cmp    rbx,rcx
    289a:	48 0f 47 d9          	cmova  rbx,rcx
    289e:	4c 89 f1             	mov    rcx,r14
    28a1:	48 8d 3c ae          	lea    rdi,[rsi+rbp*4]
    28a5:	48 89 da             	mov    rdx,rbx
    28a8:	be 04 00 00 00       	mov    esi,0x4
    28ad:	e8 ae e9 ff ff       	call   1260 <fwrite@plt>
    28b2:	48 39 c3             	cmp    rbx,rax
    28b5:	74 c9                	je     2880 <matrix_write_bin+0xc0>
    28b7:	4c 89 f7             	mov    rdi,r14
    28ba:	e8 f1 e8 ff ff       	call   11b0 <fclose@plt>
    28bf:	b8 ff ff ff ff       	mov    eax,0xffffffff
    28c4:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
    28c9:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    28d0:	00 00 
    28d2:	75 2a                	jne    28fe <matrix_write_bin+0x13e>
    28d4:	48 83 c4 20          	add    rsp,0x20
    28d8:	5b                   	pop    rbx
    28d9:	5d                   	pop    rbp
    28da:	41 5c                	pop    r12
    28dc:	41 5d                	pop    r13
    28de:	41 5e                	pop    r14
    28e0:	c3                   	ret
    28e1:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    28e8:	00 00 00 00 
    28ec:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    28f0:	4c 89 f7             	mov    rdi,r14
    28f3:	e8 b8 e8 ff ff       	call   11b0 <fclose@plt>
    28f8:	f7 d8                	neg    eax
    28fa:	19 c0                	sbb    eax,eax
    28fc:	eb c6                	jmp    28c4 <matrix_write_bin+0x104>
    28fe:	e8 cd e8 ff ff       	call   11d0 <__stack_chk_fail@plt>
    2903:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    290a:	00 00 00 00 
    290e:	66 90                	xchg   ax,ax

0000000000002910 <matrix_read_bin>:
    2910:	f3 0f 1e fa          	endbr64
    2914:	41 56                	push   r14
    2916:	41 55                	push   r13
    2918:	41 54                	push   r12
    291a:	55                   	push   rbp
    291b:	53                   	push   rbx
    291c:	48 83 ec 30          	sub    rsp,0x30
    2920:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    2927:	00 00 
    2929:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
    292e:	31 c0                	xor    eax,eax
    2930:	48 85 ff             	test   rdi,rdi
    2933:	0f 84 d7 00 00 00    	je     2a10 <matrix_read_bin+0x100>
    2939:	49 89 f4             	mov    r12,rsi
    293c:	48 85 f6             	test   rsi,rsi
    293f:	0f 84 cb 00 00 00    	je     2a10 <matrix_read_bin+0x100>
    2945:	48 83 7e 10 00       	cmp    QWORD PTR [rsi+0x10],0x0
    294a:	0f 84 c0 00 00 00    	je     2a10 <matrix_read_bin+0x100>
    2950:	48 8d 35 3b 08 00 00 	lea    rsi,[rip+0x83b]        # 3192 <_IO_stdin_used+0x192>
    2957:	e8 f4 e8 ff ff       	call   1250 <fopen@plt>
    295c:	49 89 c5             	mov    r13,rax
    295f:	48 85 c0             	test   rax,rax
    2962:	0f 84 a8 00 00 00    	je     2a10 <matrix_read_bin+0x100>
    2968:	48 8d 7c 24 10       	lea    rdi,[rsp+0x10]
    296d:	48 89 c1             	mov    rcx,rax
    2970:	ba 02 00 00 00       	mov    edx,0x2
    2975:	be 08 00 00 00       	mov    esi,0x8
    297a:	e8 11 e8 ff ff       	call   1190 <fread@plt>
    297f:	48 83 f8 02          	cmp    rax,0x2
    2983:	0f 85 7f 00 00 00    	jne    2a08 <matrix_read_bin+0xf8>
    2989:	48 8b 4c 24 10       	mov    rcx,QWORD PTR [rsp+0x10]
    298e:	48 8b 74 24 18       	mov    rsi,QWORD PTR [rsp+0x18]
    2993:	48 85 c9             	test   rcx,rcx
    2996:	74 70                	je     2a08 <matrix_read_bin+0xf8>
    2998:	48 85 f6             	test   rsi,rsi
    299b:	74 6b                	je     2a08 <matrix_read_bin+0xf8>
    299d:	48 89 c8             	mov    rax,rcx
    29a0:	48 f7 e6             	mul    rsi
    29a3:	40 0f 90 c5          	seto   bpl
    29a7:	49 89 c6             	mov    r14,rax
    29aa:	40 0f b6 ed          	movzx  ebp,bpl
    29ae:	70 58                	jo     2a08 <matrix_read_bin+0xf8>
    29b0:	48 c1 e8 3e          	shr    rax,0x3e
    29b4:	75 52                	jne    2a08 <matrix_read_bin+0xf8>
    29b6:	49 39 0c 24          	cmp    QWORD PTR [r12],rcx
    29ba:	75 4c                	jne    2a08 <matrix_read_bin+0xf8>
    29bc:	49 39 74 24 08       	cmp    QWORD PTR [r12+0x8],rsi
    29c1:	75 45                	jne    2a08 <matrix_read_bin+0xf8>
    29c3:	4d 85 f6             	test   r14,r14
    29c6:	75 10                	jne    29d8 <matrix_read_bin+0xc8>
    29c8:	eb 76                	jmp    2a40 <matrix_read_bin+0x130>
    29ca:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
    29d0:	48 01 dd             	add    rbp,rbx
    29d3:	4c 39 f5             	cmp    rbp,r14
    29d6:	73 68                	jae    2a40 <matrix_read_bin+0x130>
    29d8:	49 8b 7c 24 10       	mov    rdi,QWORD PTR [r12+0x10]
    29dd:	4c 89 f3             	mov    rbx,r14
    29e0:	ba 00 40 00 00       	mov    edx,0x4000
    29e5:	4c 89 e9             	mov    rcx,r13
    29e8:	48 29 eb             	sub    rbx,rbp
    29eb:	be 04 00 00 00       	mov    esi,0x4
    29f0:	48 39 d3             	cmp    rbx,rdx
    29f3:	48 0f 47 da          	cmova  rbx,rdx
    29f7:	48 8d 3c af          	lea    rdi,[rdi+rbp*4]
    29fb:	48 89 da             	mov    rdx,rbx
    29fe:	e8 8d e7 ff ff       	call   1190 <fread@plt>
    2a03:	48 39 c3             	cmp    rbx,rax
    2a06:	74 c8                	je     29d0 <matrix_read_bin+0xc0>
    2a08:	4c 89 ef             	mov    rdi,r13
    2a0b:	e8 a0 e7 ff ff       	call   11b0 <fclose@plt>
    2a10:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2a15:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    2a1c:	00 00 00 00 
    2a20:	48 8b 54 24 28       	mov    rdx,QWORD PTR [rsp+0x28]
    2a25:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    2a2c:	00 00 
    2a2e:	75 38                	jne    2a68 <matrix_read_bin+0x158>
    2a30:	48 83 c4 30          	add    rsp,0x30
    2a34:	5b                   	pop    rbx
    2a35:	5d                   	pop    rbp
    2a36:	41 5c                	pop    r12
    2a38:	41 5d                	pop    r13
    2a3a:	41 5e                	pop    r14
    2a3c:	c3                   	ret
    2a3d:	0f 1f 00             	nop    DWORD PTR [rax]
    2a40:	48 8d 7c 24 0f       	lea    rdi,[rsp+0xf]
    2a45:	4c 89 e9             	mov    rcx,r13
    2a48:	ba 01 00 00 00       	mov    edx,0x1
    2a4d:	be 01 00 00 00       	mov    esi,0x1
    2a52:	e8 39 e7 ff ff       	call   1190 <fread@plt>
    2a57:	48 85 c0             	test   rax,rax
    2a5a:	75 ac                	jne    2a08 <matrix_read_bin+0xf8>
    2a5c:	4c 89 ef             	mov    rdi,r13
    2a5f:	e8 4c e7 ff ff       	call   11b0 <fclose@plt>
    2a64:	31 c0                	xor    eax,eax
    2a66:	eb b8                	jmp    2a20 <matrix_read_bin+0x110>
    2a68:	e8 63 e7 ff ff       	call   11d0 <__stack_chk_fail@plt>
    2a6d:	0f 1f 00             	nop    DWORD PTR [rax]

0000000000002a70 <matrix_validate_bin>:
    2a70:	f3 0f 1e fa          	endbr64
    2a74:	41 56                	push   r14
    2a76:	41 55                	push   r13
    2a78:	41 54                	push   r12
    2a7a:	55                   	push   rbp
    2a7b:	53                   	push   rbx
    2a7c:	4c 8d 9c 24 00 00 ff 	lea    r11,[rsp-0x10000]
    2a83:	ff 
    2a84:	48 81 ec 00 10 00 00 	sub    rsp,0x1000
    2a8b:	48 83 0c 24 00       	or     QWORD PTR [rsp],0x0
    2a90:	4c 39 dc             	cmp    rsp,r11
    2a93:	75 ef                	jne    2a84 <matrix_validate_bin+0x14>
    2a95:	48 83 ec 30          	sub    rsp,0x30
    2a99:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    2aa0:	00 00 
    2aa2:	48 89 84 24 28 00 01 	mov    QWORD PTR [rsp+0x10028],rax
    2aa9:	00 
    2aaa:	31 c0                	xor    eax,eax
    2aac:	48 85 ff             	test   rdi,rdi
    2aaf:	0f 84 b5 00 00 00    	je     2b6a <matrix_validate_bin+0xfa>
    2ab5:	48 8d 35 d6 06 00 00 	lea    rsi,[rip+0x6d6]        # 3192 <_IO_stdin_used+0x192>
    2abc:	e8 8f e7 ff ff       	call   1250 <fopen@plt>
    2ac1:	49 89 c4             	mov    r12,rax
    2ac4:	48 85 c0             	test   rax,rax
    2ac7:	0f 84 9d 00 00 00    	je     2b6a <matrix_validate_bin+0xfa>
    2acd:	48 8d 7c 24 10       	lea    rdi,[rsp+0x10]
    2ad2:	48 89 c1             	mov    rcx,rax
    2ad5:	ba 02 00 00 00       	mov    edx,0x2
    2ada:	be 08 00 00 00       	mov    esi,0x8
    2adf:	e8 ac e6 ff ff       	call   1190 <fread@plt>
    2ae4:	48 83 f8 02          	cmp    rax,0x2
    2ae8:	75 78                	jne    2b62 <matrix_validate_bin+0xf2>
    2aea:	4c 8b 74 24 10       	mov    r14,QWORD PTR [rsp+0x10]
    2aef:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
    2af4:	4d 85 f6             	test   r14,r14
    2af7:	74 69                	je     2b62 <matrix_validate_bin+0xf2>
    2af9:	48 85 d2             	test   rdx,rdx
    2afc:	74 64                	je     2b62 <matrix_validate_bin+0xf2>
    2afe:	4c 89 f0             	mov    rax,r14
    2b01:	48 f7 e2             	mul    rdx
    2b04:	40 0f 90 c5          	seto   bpl
    2b08:	49 89 c6             	mov    r14,rax
    2b0b:	40 0f b6 ed          	movzx  ebp,bpl
    2b0f:	70 51                	jo     2b62 <matrix_validate_bin+0xf2>
    2b11:	48 c1 e8 3e          	shr    rax,0x3e
    2b15:	75 4b                	jne    2b62 <matrix_validate_bin+0xf2>
    2b17:	4c 8d 6c 24 20       	lea    r13,[rsp+0x20]
    2b1c:	4d 85 f6             	test   r14,r14
    2b1f:	75 17                	jne    2b38 <matrix_validate_bin+0xc8>
    2b21:	eb 7d                	jmp    2ba0 <matrix_validate_bin+0x130>
    2b23:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    2b2a:	00 00 00 00 
    2b2e:	66 90                	xchg   ax,ax
    2b30:	48 01 dd             	add    rbp,rbx
    2b33:	4c 39 f5             	cmp    rbp,r14
    2b36:	73 68                	jae    2ba0 <matrix_validate_bin+0x130>
    2b38:	4c 89 f3             	mov    rbx,r14
    2b3b:	b9 00 40 00 00       	mov    ecx,0x4000
    2b40:	be 04 00 00 00       	mov    esi,0x4
    2b45:	4c 89 ef             	mov    rdi,r13
    2b48:	48 29 eb             	sub    rbx,rbp
    2b4b:	48 39 cb             	cmp    rbx,rcx
    2b4e:	48 0f 47 d9          	cmova  rbx,rcx
    2b52:	4c 89 e1             	mov    rcx,r12
    2b55:	48 89 da             	mov    rdx,rbx
    2b58:	e8 33 e6 ff ff       	call   1190 <fread@plt>
    2b5d:	48 39 c3             	cmp    rbx,rax
    2b60:	74 ce                	je     2b30 <matrix_validate_bin+0xc0>
    2b62:	4c 89 e7             	mov    rdi,r12
    2b65:	e8 46 e6 ff ff       	call   11b0 <fclose@plt>
    2b6a:	b8 ff ff ff ff       	mov    eax,0xffffffff
    2b6f:	90                   	nop
    2b70:	48 8b 94 24 28 00 01 	mov    rdx,QWORD PTR [rsp+0x10028]
    2b77:	00 
    2b78:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    2b7f:	00 00 
    2b81:	75 45                	jne    2bc8 <matrix_validate_bin+0x158>
    2b83:	48 81 c4 30 00 01 00 	add    rsp,0x10030
    2b8a:	5b                   	pop    rbx
    2b8b:	5d                   	pop    rbp
    2b8c:	41 5c                	pop    r12
    2b8e:	41 5d                	pop    r13
    2b90:	41 5e                	pop    r14
    2b92:	c3                   	ret
    2b93:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    2b9a:	00 00 00 00 
    2b9e:	66 90                	xchg   ax,ax
    2ba0:	48 8d 7c 24 0f       	lea    rdi,[rsp+0xf]
    2ba5:	4c 89 e1             	mov    rcx,r12
    2ba8:	ba 01 00 00 00       	mov    edx,0x1
    2bad:	be 01 00 00 00       	mov    esi,0x1
    2bb2:	e8 d9 e5 ff ff       	call   1190 <fread@plt>
    2bb7:	48 85 c0             	test   rax,rax
    2bba:	75 a6                	jne    2b62 <matrix_validate_bin+0xf2>
    2bbc:	4c 89 e7             	mov    rdi,r12
    2bbf:	e8 ec e5 ff ff       	call   11b0 <fclose@plt>
    2bc4:	31 c0                	xor    eax,eax
    2bc6:	eb a8                	jmp    2b70 <matrix_validate_bin+0x100>
    2bc8:	e8 03 e6 ff ff       	call   11d0 <__stack_chk_fail@plt>

Disassembly of section .fini:

0000000000002bd0 <_fini>:
    2bd0:	f3 0f 1e fa          	endbr64
    2bd4:	48 83 ec 08          	sub    rsp,0x8
    2bd8:	48 83 c4 08          	add    rsp,0x8
    2bdc:	c3                   	ret
