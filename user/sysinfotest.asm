
user/_sysinfotest:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <testmem>:
#include "kernel/types.h"
#include "kernel/stat.h"
#include "user/user.h"
#include "kernel/sysinfo.h"

void testmem() {
   0:	7139                	addi	sp,sp,-64
   2:	fc06                	sd	ra,56(sp)
   4:	f822                	sd	s0,48(sp)
   6:	f426                	sd	s1,40(sp)
   8:	0080                	addi	s0,sp,64
  struct sysinfo info;
  printf("Testing memory counting...\n");
   a:	00001517          	auipc	a0,0x1
   e:	e6650513          	addi	a0,a0,-410 # e70 <malloc+0x100>
  12:	4ab000ef          	jal	cbc <printf>
  
  if (sysinfo(&info) < 0) {
  16:	fc840513          	addi	a0,s0,-56
  1a:	0fb000ef          	jal	914 <sysinfo>
  1e:	02054f63          	bltz	a0,5c <testmem+0x5c>
    printf("FAIL: sysinfo failed\n");
    exit(1);
  }
  uint64 free1 = info.freemem;
  22:	fc843483          	ld	s1,-56(s0)

  // Allocate a page of memory to see if freemem drops
  char *p = sbrk(4096);
  26:	6505                	lui	a0,0x1
  28:	001000ef          	jal	828 <sbrk>
  if (p == (char*)-1) {
  2c:	57fd                	li	a5,-1
  2e:	04f50063          	beq	a0,a5,6e <testmem+0x6e>
    printf("FAIL: sbrk failed\n");
    exit(1);
  }

  if (sysinfo(&info) < 0) {
  32:	fc840513          	addi	a0,s0,-56
  36:	0df000ef          	jal	914 <sysinfo>
  3a:	04054363          	bltz	a0,80 <testmem+0x80>
    printf("FAIL: sysinfo failed\n");
    exit(1);
  }
  uint64 free2 = info.freemem;
  3e:	fc843603          	ld	a2,-56(s0)

  if (free1 <= free2) {
  42:	04967863          	bgeu	a2,s1,92 <testmem+0x92>
    printf("FAIL: free memory did not decrease (before: %lu, after: %lu)\n", free1, free2);
    exit(1);
  }
  printf("Memory test: OK\n");
  46:	00001517          	auipc	a0,0x1
  4a:	eba50513          	addi	a0,a0,-326 # f00 <malloc+0x190>
  4e:	46f000ef          	jal	cbc <printf>
}
  52:	70e2                	ld	ra,56(sp)
  54:	7442                	ld	s0,48(sp)
  56:	74a2                	ld	s1,40(sp)
  58:	6121                	addi	sp,sp,64
  5a:	8082                	ret
    printf("FAIL: sysinfo failed\n");
  5c:	00001517          	auipc	a0,0x1
  60:	e3450513          	addi	a0,a0,-460 # e90 <malloc+0x120>
  64:	459000ef          	jal	cbc <printf>
    exit(1);
  68:	4505                	li	a0,1
  6a:	7f2000ef          	jal	85c <exit>
    printf("FAIL: sbrk failed\n");
  6e:	00001517          	auipc	a0,0x1
  72:	e3a50513          	addi	a0,a0,-454 # ea8 <malloc+0x138>
  76:	447000ef          	jal	cbc <printf>
    exit(1);
  7a:	4505                	li	a0,1
  7c:	7e0000ef          	jal	85c <exit>
    printf("FAIL: sysinfo failed\n");
  80:	00001517          	auipc	a0,0x1
  84:	e1050513          	addi	a0,a0,-496 # e90 <malloc+0x120>
  88:	435000ef          	jal	cbc <printf>
    exit(1);
  8c:	4505                	li	a0,1
  8e:	7ce000ef          	jal	85c <exit>
    printf("FAIL: free memory did not decrease (before: %lu, after: %lu)\n", free1, free2);
  92:	85a6                	mv	a1,s1
  94:	00001517          	auipc	a0,0x1
  98:	e2c50513          	addi	a0,a0,-468 # ec0 <malloc+0x150>
  9c:	421000ef          	jal	cbc <printf>
    exit(1);
  a0:	4505                	li	a0,1
  a2:	7ba000ef          	jal	85c <exit>

00000000000000a6 <testproc>:

void testproc() {
  a6:	7139                	addi	sp,sp,-64
  a8:	fc06                	sd	ra,56(sp)
  aa:	f822                	sd	s0,48(sp)
  ac:	f426                	sd	s1,40(sp)
  ae:	0080                	addi	s0,sp,64
  struct sysinfo info;
  printf("Testing process counting...\n");
  b0:	00001517          	auipc	a0,0x1
  b4:	e6850513          	addi	a0,a0,-408 # f18 <malloc+0x1a8>
  b8:	405000ef          	jal	cbc <printf>

  if (sysinfo(&info) < 0) {
  bc:	fc840513          	addi	a0,s0,-56
  c0:	055000ef          	jal	914 <sysinfo>
  c4:	04054363          	bltz	a0,10a <testproc+0x64>
    printf("FAIL: sysinfo failed\n");
    exit(1);
  }
  uint64 nproc1 = info.nproc;
  c8:	fd043483          	ld	s1,-48(s0)

  int pid = fork();
  cc:	788000ef          	jal	854 <fork>
  if (pid < 0) {
  d0:	04054663          	bltz	a0,11c <testproc+0x76>
    printf("FAIL: fork failed\n");
    exit(1);
  }

  if (pid == 0) {
  d4:	cd29                	beqz	a0,12e <testproc+0x88>
    // Child process hooks into the system state
    pause(2);
    exit(0);
  } else {
    if (sysinfo(&info) < 0) {
  d6:	fc840513          	addi	a0,s0,-56
  da:	03b000ef          	jal	914 <sysinfo>
  de:	04054e63          	bltz	a0,13a <testproc+0x94>
      printf("FAIL: sysinfo failed\n");
      exit(1);
    }
    uint64 nproc2 = info.nproc;
  e2:	fd043603          	ld	a2,-48(s0)

    if (nproc2 != nproc1 + 1) {
  e6:	00148793          	addi	a5,s1,1
  ea:	06c79163          	bne	a5,a2,14c <testproc+0xa6>
      printf("FAIL: process count did not increase by 1 (before: %lu, after: %lu)\n", nproc1, nproc2);
      wait(0);
      exit(1);
    }
    wait(0);
  ee:	4501                	li	a0,0
  f0:	774000ef          	jal	864 <wait>
  }
  printf("Process test: OK\n");
  f4:	00001517          	auipc	a0,0x1
  f8:	ea450513          	addi	a0,a0,-348 # f98 <malloc+0x228>
  fc:	3c1000ef          	jal	cbc <printf>
}
 100:	70e2                	ld	ra,56(sp)
 102:	7442                	ld	s0,48(sp)
 104:	74a2                	ld	s1,40(sp)
 106:	6121                	addi	sp,sp,64
 108:	8082                	ret
    printf("FAIL: sysinfo failed\n");
 10a:	00001517          	auipc	a0,0x1
 10e:	d8650513          	addi	a0,a0,-634 # e90 <malloc+0x120>
 112:	3ab000ef          	jal	cbc <printf>
    exit(1);
 116:	4505                	li	a0,1
 118:	744000ef          	jal	85c <exit>
    printf("FAIL: fork failed\n");
 11c:	00001517          	auipc	a0,0x1
 120:	e1c50513          	addi	a0,a0,-484 # f38 <malloc+0x1c8>
 124:	399000ef          	jal	cbc <printf>
    exit(1);
 128:	4505                	li	a0,1
 12a:	732000ef          	jal	85c <exit>
    pause(2);
 12e:	4509                	li	a0,2
 130:	7bc000ef          	jal	8ec <pause>
    exit(0);
 134:	4501                	li	a0,0
 136:	726000ef          	jal	85c <exit>
      printf("FAIL: sysinfo failed\n");
 13a:	00001517          	auipc	a0,0x1
 13e:	d5650513          	addi	a0,a0,-682 # e90 <malloc+0x120>
 142:	37b000ef          	jal	cbc <printf>
      exit(1);
 146:	4505                	li	a0,1
 148:	714000ef          	jal	85c <exit>
      printf("FAIL: process count did not increase by 1 (before: %lu, after: %lu)\n", nproc1, nproc2);
 14c:	85a6                	mv	a1,s1
 14e:	00001517          	auipc	a0,0x1
 152:	e0250513          	addi	a0,a0,-510 # f50 <malloc+0x1e0>
 156:	367000ef          	jal	cbc <printf>
      wait(0);
 15a:	4501                	li	a0,0
 15c:	708000ef          	jal	864 <wait>
      exit(1);
 160:	4505                	li	a0,1
 162:	6fa000ef          	jal	85c <exit>

0000000000000166 <testfile>:

void testfile() {
 166:	715d                	addi	sp,sp,-80
 168:	e486                	sd	ra,72(sp)
 16a:	e0a2                	sd	s0,64(sp)
 16c:	fc26                	sd	s1,56(sp)
 16e:	f84a                	sd	s2,48(sp)
 170:	f44e                	sd	s3,40(sp)
 172:	0880                	addi	s0,sp,80
  struct sysinfo info;
  printf("Testing file descriptor counting...\n");
 174:	00001517          	auipc	a0,0x1
 178:	e3c50513          	addi	a0,a0,-452 # fb0 <malloc+0x240>
 17c:	341000ef          	jal	cbc <printf>

  if (sysinfo(&info) < 0) {
 180:	fb840513          	addi	a0,s0,-72
 184:	790000ef          	jal	914 <sysinfo>
 188:	04054a63          	bltz	a0,1dc <testfile+0x76>
    printf("FAIL: sysinfo failed\n");
    exit(1);
  }
  uint64 nfile1 = info.nopenfile;
 18c:	fc843903          	ld	s2,-56(s0)

  int fd = open("README", 0);
 190:	4581                	li	a1,0
 192:	00001517          	auipc	a0,0x1
 196:	e4650513          	addi	a0,a0,-442 # fd8 <malloc+0x268>
 19a:	702000ef          	jal	89c <open>
 19e:	84aa                	mv	s1,a0
  if (fd < 0) {
 1a0:	04054763          	bltz	a0,1ee <testfile+0x88>
    printf("FAIL: open failed\n");
    exit(1);
  }

  if (sysinfo(&info) < 0) {
 1a4:	fb840513          	addi	a0,s0,-72
 1a8:	76c000ef          	jal	914 <sysinfo>
 1ac:	04054a63          	bltz	a0,200 <testfile+0x9a>
    printf("FAIL: sysinfo failed\n");
    exit(1);
  }
  uint64 nfile2 = info.nopenfile;
 1b0:	fc843983          	ld	s3,-56(s0)

  close(fd);
 1b4:	8526                	mv	a0,s1
 1b6:	6ce000ef          	jal	884 <close>

  if (nfile2 != nfile1 + 1) {
 1ba:	00190793          	addi	a5,s2,1
 1be:	05379a63          	bne	a5,s3,212 <testfile+0xac>
    printf("FAIL: open files count incorrect (before: %lu, after: %lu)\n", nfile1, nfile2);
    exit(1);
  }
  printf("File test: OK\n");
 1c2:	00001517          	auipc	a0,0x1
 1c6:	e7650513          	addi	a0,a0,-394 # 1038 <malloc+0x2c8>
 1ca:	2f3000ef          	jal	cbc <printf>
}
 1ce:	60a6                	ld	ra,72(sp)
 1d0:	6406                	ld	s0,64(sp)
 1d2:	74e2                	ld	s1,56(sp)
 1d4:	7942                	ld	s2,48(sp)
 1d6:	79a2                	ld	s3,40(sp)
 1d8:	6161                	addi	sp,sp,80
 1da:	8082                	ret
    printf("FAIL: sysinfo failed\n");
 1dc:	00001517          	auipc	a0,0x1
 1e0:	cb450513          	addi	a0,a0,-844 # e90 <malloc+0x120>
 1e4:	2d9000ef          	jal	cbc <printf>
    exit(1);
 1e8:	4505                	li	a0,1
 1ea:	672000ef          	jal	85c <exit>
    printf("FAIL: open failed\n");
 1ee:	00001517          	auipc	a0,0x1
 1f2:	df250513          	addi	a0,a0,-526 # fe0 <malloc+0x270>
 1f6:	2c7000ef          	jal	cbc <printf>
    exit(1);
 1fa:	4505                	li	a0,1
 1fc:	660000ef          	jal	85c <exit>
    printf("FAIL: sysinfo failed\n");
 200:	00001517          	auipc	a0,0x1
 204:	c9050513          	addi	a0,a0,-880 # e90 <malloc+0x120>
 208:	2b5000ef          	jal	cbc <printf>
    exit(1);
 20c:	4505                	li	a0,1
 20e:	64e000ef          	jal	85c <exit>
    printf("FAIL: open files count incorrect (before: %lu, after: %lu)\n", nfile1, nfile2);
 212:	864e                	mv	a2,s3
 214:	85ca                	mv	a1,s2
 216:	00001517          	auipc	a0,0x1
 21a:	de250513          	addi	a0,a0,-542 # ff8 <malloc+0x288>
 21e:	29f000ef          	jal	cbc <printf>
    exit(1);
 222:	4505                	li	a0,1
 224:	638000ef          	jal	85c <exit>

0000000000000228 <main>:

int main(int argc, char *argv[]) {
 228:	1141                	addi	sp,sp,-16
 22a:	e406                	sd	ra,8(sp)
 22c:	e022                	sd	s0,0(sp)
 22e:	0800                	addi	s0,sp,16
  printf("sysinfotest: start\n");
 230:	00001517          	auipc	a0,0x1
 234:	e1850513          	addi	a0,a0,-488 # 1048 <malloc+0x2d8>
 238:	285000ef          	jal	cbc <printf>
  testmem();
 23c:	dc5ff0ef          	jal	0 <testmem>
  testproc();
 240:	e67ff0ef          	jal	a6 <testproc>
  testfile();
 244:	f23ff0ef          	jal	166 <testfile>
  printf("sysinfotest: OK\n");
 248:	00001517          	auipc	a0,0x1
 24c:	e1850513          	addi	a0,a0,-488 # 1060 <malloc+0x2f0>
 250:	26d000ef          	jal	cbc <printf>
  exit(0);
 254:	4501                	li	a0,0
 256:	606000ef          	jal	85c <exit>

000000000000025a <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
 25a:	1141                	addi	sp,sp,-16
 25c:	e422                	sd	s0,8(sp)
 25e:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
 260:	00004797          	auipc	a5,0x4
 264:	e207ac23          	sw	zero,-456(a5) # 4098 <threads+0x2088>
 268:	00006797          	auipc	a5,0x6
 26c:	ea07ac23          	sw	zero,-328(a5) # 6120 <threads+0x4110>
 270:	00008797          	auipc	a5,0x8
 274:	f207ac23          	sw	zero,-200(a5) # 81a8 <threads+0x6198>
 278:	0000a797          	auipc	a5,0xa
 27c:	fa07ac23          	sw	zero,-72(a5) # a230 <threads+0x8220>
 280:	0000c797          	auipc	a5,0xc
 284:	0207ac23          	sw	zero,56(a5) # c2b8 <threads+0xa2a8>
 288:	0000e797          	auipc	a5,0xe
 28c:	0a07ac23          	sw	zero,184(a5) # e340 <threads+0xc330>
 290:	00010797          	auipc	a5,0x10
 294:	1207ac23          	sw	zero,312(a5) # 103c8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
 298:	4785                	li	a5,1
 29a:	00002717          	auipc	a4,0x2
 29e:	d6f72b23          	sw	a5,-650(a4) # 2010 <threads>
  current_tid = 0;
 2a2:	00002797          	auipc	a5,0x2
 2a6:	d407af23          	sw	zero,-674(a5) # 2000 <current_tid>
}
 2aa:	6422                	ld	s0,8(sp)
 2ac:	0141                	addi	sp,sp,16
 2ae:	8082                	ret

00000000000002b0 <thread_self>:

int
thread_self(void)
{
 2b0:	1141                	addi	sp,sp,-16
 2b2:	e422                	sd	s0,8(sp)
 2b4:	0800                	addi	s0,sp,16
  return current_tid;
}
 2b6:	00002517          	auipc	a0,0x2
 2ba:	d4a52503          	lw	a0,-694(a0) # 2000 <current_tid>
 2be:	6422                	ld	s0,8(sp)
 2c0:	0141                	addi	sp,sp,16
 2c2:	8082                	ret

00000000000002c4 <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
 2c4:	7139                	addi	sp,sp,-64
 2c6:	fc06                	sd	ra,56(sp)
 2c8:	f822                	sd	s0,48(sp)
 2ca:	f426                	sd	s1,40(sp)
 2cc:	f04a                	sd	s2,32(sp)
 2ce:	ec4e                	sd	s3,24(sp)
 2d0:	e852                	sd	s4,16(sp)
 2d2:	e456                	sd	s5,8(sp)
 2d4:	e05a                	sd	s6,0(sp)
 2d6:	0080                	addi	s0,sp,64
 2d8:	8aaa                	mv	s5,a0
 2da:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
 2dc:	00004797          	auipc	a5,0x4
 2e0:	dbc78793          	addi	a5,a5,-580 # 4098 <threads+0x2088>
 2e4:	4485                	li	s1,1
 2e6:	6689                	lui	a3,0x2
 2e8:	08868693          	addi	a3,a3,136 # 2088 <threads+0x78>
 2ec:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
 2ee:	4398                	lw	a4,0(a5)
 2f0:	c719                	beqz	a4,2fe <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
 2f2:	2485                	addiw	s1,s1,1
 2f4:	97b6                	add	a5,a5,a3
 2f6:	fec49ce3          	bne	s1,a2,2ee <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 2fa:	54fd                	li	s1,-1
 2fc:	a0b9                	j	34a <thread_create+0x86>
  if (tid < 0) {
 2fe:	0604c163          	bltz	s1,360 <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 302:	6989                	lui	s3,0x2
 304:	08898993          	addi	s3,s3,136 # 2088 <threads+0x78>
 308:	03348933          	mul	s2,s1,s3
 30c:	00890513          	addi	a0,s2,8
 310:	00002a17          	auipc	s4,0x2
 314:	d00a0a13          	addi	s4,s4,-768 # 2010 <threads>
 318:	07000613          	li	a2,112
 31c:	4581                	li	a1,0
 31e:	9552                	add	a0,a0,s4
 320:	32a000ef          	jal	64a <memset>
  t->fn = fn;
 324:	012a07b3          	add	a5,s4,s2
 328:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 32c:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 330:	994e                	add	s2,s2,s3
 332:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 334:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 338:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 33c:	00000717          	auipc	a4,0x0
 340:	12070713          	addi	a4,a4,288 # 45c <thread_entry>
 344:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 346:	4709                	li	a4,2
 348:	c398                	sw	a4,0(a5)

  return tid;
}
 34a:	8526                	mv	a0,s1
 34c:	70e2                	ld	ra,56(sp)
 34e:	7442                	ld	s0,48(sp)
 350:	74a2                	ld	s1,40(sp)
 352:	7902                	ld	s2,32(sp)
 354:	69e2                	ld	s3,24(sp)
 356:	6a42                	ld	s4,16(sp)
 358:	6aa2                	ld	s5,8(sp)
 35a:	6b02                	ld	s6,0(sp)
 35c:	6121                	addi	sp,sp,64
 35e:	8082                	ret
    return -1;
 360:	54fd                	li	s1,-1
 362:	b7e5                	j	34a <thread_create+0x86>

0000000000000364 <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 364:	00002817          	auipc	a6,0x2
 368:	c9c82803          	lw	a6,-868(a6) # 2000 <current_tid>
 36c:	0018071b          	addiw	a4,a6,1
 370:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 374:	00002897          	auipc	a7,0x2
 378:	c9c88893          	addi	a7,a7,-868 # 2010 <threads>
 37c:	6609                	lui	a2,0x2
 37e:	08860613          	addi	a2,a2,136 # 2088 <threads+0x78>
 382:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 384:	41f7569b          	sraiw	a3,a4,0x1f
 388:	01d6d69b          	srliw	a3,a3,0x1d
 38c:	00e687bb          	addw	a5,a3,a4
 390:	8b9d                	andi	a5,a5,7
 392:	9f95                	subw	a5,a5,a3
 394:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 398:	02c586b3          	mul	a3,a1,a2
 39c:	96c6                	add	a3,a3,a7
 39e:	4294                	lw	a3,0(a3)
 3a0:	00a68663          	beq	a3,a0,3ac <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 3a4:	2705                	addiw	a4,a4,1
 3a6:	fc671fe3          	bne	a4,t1,384 <thread_yield+0x20>
 3aa:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 3ac:	0605ce63          	bltz	a1,428 <thread_yield+0xc4>
{
 3b0:	1141                	addi	sp,sp,-16
 3b2:	e406                	sd	ra,8(sp)
 3b4:	e022                	sd	s0,0(sp)
 3b6:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 3b8:	6709                	lui	a4,0x2
 3ba:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 3be:	02e80733          	mul	a4,a6,a4
 3c2:	00002697          	auipc	a3,0x2
 3c6:	c4e68693          	addi	a3,a3,-946 # 2010 <threads>
 3ca:	9736                	add	a4,a4,a3
 3cc:	4314                	lw	a3,0(a4)
 3ce:	4705                	li	a4,1
 3d0:	02e68f63          	beq	a3,a4,40e <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 3d4:	00002517          	auipc	a0,0x2
 3d8:	c3c50513          	addi	a0,a0,-964 # 2010 <threads>
 3dc:	6709                	lui	a4,0x2
 3de:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 3e2:	02e585b3          	mul	a1,a1,a4
 3e6:	00b506b3          	add	a3,a0,a1
 3ea:	4605                	li	a2,1
 3ec:	c290                	sw	a2,0(a3)
  current_tid = next;
 3ee:	00002697          	auipc	a3,0x2
 3f2:	c0f6a923          	sw	a5,-1006(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 3f6:	05a1                	addi	a1,a1,8
 3f8:	02e80833          	mul	a6,a6,a4
 3fc:	0821                	addi	a6,a6,8
 3fe:	95aa                	add	a1,a1,a0
 400:	9542                	add	a0,a0,a6
 402:	15c000ef          	jal	55e <thread_switch>
}
 406:	60a2                	ld	ra,8(sp)
 408:	6402                	ld	s0,0(sp)
 40a:	0141                	addi	sp,sp,16
 40c:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 40e:	6709                	lui	a4,0x2
 410:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 414:	02e80733          	mul	a4,a6,a4
 418:	00002697          	auipc	a3,0x2
 41c:	bf868693          	addi	a3,a3,-1032 # 2010 <threads>
 420:	9736                	add	a4,a4,a3
 422:	4689                	li	a3,2
 424:	c314                	sw	a3,0(a4)
 426:	b77d                	j	3d4 <thread_yield+0x70>
 428:	8082                	ret

000000000000042a <thread_exit>:

void
thread_exit(void)
{
 42a:	1141                	addi	sp,sp,-16
 42c:	e406                	sd	ra,8(sp)
 42e:	e022                	sd	s0,0(sp)
 430:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 432:	00002717          	auipc	a4,0x2
 436:	bce72703          	lw	a4,-1074(a4) # 2000 <current_tid>
 43a:	6789                	lui	a5,0x2
 43c:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 440:	02f70733          	mul	a4,a4,a5
 444:	00002797          	auipc	a5,0x2
 448:	bcc78793          	addi	a5,a5,-1076 # 2010 <threads>
 44c:	97ba                	add	a5,a5,a4
 44e:	470d                	li	a4,3
 450:	c398                	sw	a4,0(a5)
  thread_yield();
 452:	f13ff0ef          	jal	364 <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 456:	4501                	li	a0,0
 458:	404000ef          	jal	85c <exit>

000000000000045c <thread_entry>:
{
 45c:	1141                	addi	sp,sp,-16
 45e:	e406                	sd	ra,8(sp)
 460:	e022                	sd	s0,0(sp)
 462:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 464:	00002717          	auipc	a4,0x2
 468:	b9c72703          	lw	a4,-1124(a4) # 2000 <current_tid>
  t->fn(t->arg);
 46c:	6789                	lui	a5,0x2
 46e:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 472:	02f70733          	mul	a4,a4,a5
 476:	00002797          	auipc	a5,0x2
 47a:	b9a78793          	addi	a5,a5,-1126 # 2010 <threads>
 47e:	97ba                	add	a5,a5,a4
 480:	7fb8                	ld	a4,120(a5)
 482:	63c8                	ld	a0,128(a5)
 484:	9702                	jalr	a4
  thread_exit();
 486:	fa5ff0ef          	jal	42a <thread_exit>

000000000000048a <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 48a:	479d                	li	a5,7
 48c:	08a7e363          	bltu	a5,a0,512 <thread_join+0x88>
{
 490:	7179                	addi	sp,sp,-48
 492:	f406                	sd	ra,40(sp)
 494:	f022                	sd	s0,32(sp)
 496:	e44e                	sd	s3,8(sp)
 498:	1800                	addi	s0,sp,48
 49a:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 49c:	00002797          	auipc	a5,0x2
 4a0:	b647a783          	lw	a5,-1180(a5) # 2000 <current_tid>
 4a4:	06a78963          	beq	a5,a0,516 <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 4a8:	6789                	lui	a5,0x2
 4aa:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 4ae:	02f507b3          	mul	a5,a0,a5
 4b2:	00002717          	auipc	a4,0x2
 4b6:	b5e70713          	addi	a4,a4,-1186 # 2010 <threads>
 4ba:	97ba                	add	a5,a5,a4
 4bc:	439c                	lw	a5,0(a5)
 4be:	cfb1                	beqz	a5,51a <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 4c0:	470d                	li	a4,3
 4c2:	02e78663          	beq	a5,a4,4ee <thread_join+0x64>
 4c6:	ec26                	sd	s1,24(sp)
 4c8:	e84a                	sd	s2,16(sp)
 4ca:	6789                	lui	a5,0x2
 4cc:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 4d0:	02f507b3          	mul	a5,a0,a5
 4d4:	00002497          	auipc	s1,0x2
 4d8:	b3c48493          	addi	s1,s1,-1220 # 2010 <threads>
 4dc:	94be                	add	s1,s1,a5
 4de:	490d                	li	s2,3
    thread_yield();
 4e0:	e85ff0ef          	jal	364 <thread_yield>
  while (threads[tid].state != T_EXITED) {
 4e4:	409c                	lw	a5,0(s1)
 4e6:	ff279de3          	bne	a5,s2,4e0 <thread_join+0x56>
 4ea:	64e2                	ld	s1,24(sp)
 4ec:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 4ee:	6789                	lui	a5,0x2
 4f0:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 4f4:	02f989b3          	mul	s3,s3,a5
 4f8:	00002797          	auipc	a5,0x2
 4fc:	b1878793          	addi	a5,a5,-1256 # 2010 <threads>
 500:	97ce                	add	a5,a5,s3
 502:	0007a023          	sw	zero,0(a5)
  return 0;
 506:	4501                	li	a0,0
}
 508:	70a2                	ld	ra,40(sp)
 50a:	7402                	ld	s0,32(sp)
 50c:	69a2                	ld	s3,8(sp)
 50e:	6145                	addi	sp,sp,48
 510:	8082                	ret
    return -1;
 512:	557d                	li	a0,-1
}
 514:	8082                	ret
    return -1;
 516:	557d                	li	a0,-1
 518:	bfc5                	j	508 <thread_join+0x7e>
    return -1;
 51a:	557d                	li	a0,-1
 51c:	b7f5                	j	508 <thread_join+0x7e>

000000000000051e <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 51e:	1101                	addi	sp,sp,-32
 520:	ec06                	sd	ra,24(sp)
 522:	e822                	sd	s0,16(sp)
 524:	e426                	sd	s1,8(sp)
 526:	e04a                	sd	s2,0(sp)
 528:	1000                	addi	s0,sp,32
 52a:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 52c:	4905                	li	s2,1
 52e:	a019                	j	534 <mutex_lock+0x16>
    thread_yield();
 530:	e35ff0ef          	jal	364 <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 534:	87ca                	mv	a5,s2
 536:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 53a:	2781                	sext.w	a5,a5
 53c:	fbf5                	bnez	a5,530 <mutex_lock+0x12>
  }
}
 53e:	60e2                	ld	ra,24(sp)
 540:	6442                	ld	s0,16(sp)
 542:	64a2                	ld	s1,8(sp)
 544:	6902                	ld	s2,0(sp)
 546:	6105                	addi	sp,sp,32
 548:	8082                	ret

000000000000054a <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 54a:	1141                	addi	sp,sp,-16
 54c:	e422                	sd	s0,8(sp)
 54e:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 550:	0310000f          	fence	rw,w
 554:	00052023          	sw	zero,0(a0)
}
 558:	6422                	ld	s0,8(sp)
 55a:	0141                	addi	sp,sp,16
 55c:	8082                	ret

000000000000055e <thread_switch>:
 55e:	00153023          	sd	ra,0(a0)
 562:	00253423          	sd	sp,8(a0)
 566:	e900                	sd	s0,16(a0)
 568:	ed04                	sd	s1,24(a0)
 56a:	03253023          	sd	s2,32(a0)
 56e:	03353423          	sd	s3,40(a0)
 572:	03453823          	sd	s4,48(a0)
 576:	03553c23          	sd	s5,56(a0)
 57a:	05653023          	sd	s6,64(a0)
 57e:	05753423          	sd	s7,72(a0)
 582:	05853823          	sd	s8,80(a0)
 586:	05953c23          	sd	s9,88(a0)
 58a:	07a53023          	sd	s10,96(a0)
 58e:	07b53423          	sd	s11,104(a0)
 592:	0005b083          	ld	ra,0(a1)
 596:	0085b103          	ld	sp,8(a1)
 59a:	6980                	ld	s0,16(a1)
 59c:	6d84                	ld	s1,24(a1)
 59e:	0205b903          	ld	s2,32(a1)
 5a2:	0285b983          	ld	s3,40(a1)
 5a6:	0305ba03          	ld	s4,48(a1)
 5aa:	0385ba83          	ld	s5,56(a1)
 5ae:	0405bb03          	ld	s6,64(a1)
 5b2:	0485bb83          	ld	s7,72(a1)
 5b6:	0505bc03          	ld	s8,80(a1)
 5ba:	0585bc83          	ld	s9,88(a1)
 5be:	0605bd03          	ld	s10,96(a1)
 5c2:	0685bd83          	ld	s11,104(a1)
 5c6:	8082                	ret

00000000000005c8 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 5c8:	1141                	addi	sp,sp,-16
 5ca:	e406                	sd	ra,8(sp)
 5cc:	e022                	sd	s0,0(sp)
 5ce:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 5d0:	c59ff0ef          	jal	228 <main>
  exit(r);
 5d4:	288000ef          	jal	85c <exit>

00000000000005d8 <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 5d8:	1141                	addi	sp,sp,-16
 5da:	e422                	sd	s0,8(sp)
 5dc:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 5de:	87aa                	mv	a5,a0
 5e0:	0585                	addi	a1,a1,1
 5e2:	0785                	addi	a5,a5,1
 5e4:	fff5c703          	lbu	a4,-1(a1)
 5e8:	fee78fa3          	sb	a4,-1(a5)
 5ec:	fb75                	bnez	a4,5e0 <strcpy+0x8>
    ;
  return os;
}
 5ee:	6422                	ld	s0,8(sp)
 5f0:	0141                	addi	sp,sp,16
 5f2:	8082                	ret

00000000000005f4 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 5f4:	1141                	addi	sp,sp,-16
 5f6:	e422                	sd	s0,8(sp)
 5f8:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 5fa:	00054783          	lbu	a5,0(a0)
 5fe:	cb91                	beqz	a5,612 <strcmp+0x1e>
 600:	0005c703          	lbu	a4,0(a1)
 604:	00f71763          	bne	a4,a5,612 <strcmp+0x1e>
    p++, q++;
 608:	0505                	addi	a0,a0,1
 60a:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 60c:	00054783          	lbu	a5,0(a0)
 610:	fbe5                	bnez	a5,600 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 612:	0005c503          	lbu	a0,0(a1)
}
 616:	40a7853b          	subw	a0,a5,a0
 61a:	6422                	ld	s0,8(sp)
 61c:	0141                	addi	sp,sp,16
 61e:	8082                	ret

0000000000000620 <strlen>:

uint
strlen(const char *s)
{
 620:	1141                	addi	sp,sp,-16
 622:	e422                	sd	s0,8(sp)
 624:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 626:	00054783          	lbu	a5,0(a0)
 62a:	cf91                	beqz	a5,646 <strlen+0x26>
 62c:	0505                	addi	a0,a0,1
 62e:	87aa                	mv	a5,a0
 630:	86be                	mv	a3,a5
 632:	0785                	addi	a5,a5,1
 634:	fff7c703          	lbu	a4,-1(a5)
 638:	ff65                	bnez	a4,630 <strlen+0x10>
 63a:	40a6853b          	subw	a0,a3,a0
 63e:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 640:	6422                	ld	s0,8(sp)
 642:	0141                	addi	sp,sp,16
 644:	8082                	ret
  for (n = 0; s[n]; n++)
 646:	4501                	li	a0,0
 648:	bfe5                	j	640 <strlen+0x20>

000000000000064a <memset>:

void *
memset(void *dst, int c, uint n)
{
 64a:	1141                	addi	sp,sp,-16
 64c:	e422                	sd	s0,8(sp)
 64e:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 650:	ca19                	beqz	a2,666 <memset+0x1c>
 652:	87aa                	mv	a5,a0
 654:	1602                	slli	a2,a2,0x20
 656:	9201                	srli	a2,a2,0x20
 658:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 65c:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 660:	0785                	addi	a5,a5,1
 662:	fee79de3          	bne	a5,a4,65c <memset+0x12>
  }
  return dst;
}
 666:	6422                	ld	s0,8(sp)
 668:	0141                	addi	sp,sp,16
 66a:	8082                	ret

000000000000066c <strchr>:

char *
strchr(const char *s, char c)
{
 66c:	1141                	addi	sp,sp,-16
 66e:	e422                	sd	s0,8(sp)
 670:	0800                	addi	s0,sp,16
  for (; *s; s++)
 672:	00054783          	lbu	a5,0(a0)
 676:	cb99                	beqz	a5,68c <strchr+0x20>
    if (*s == c)
 678:	00f58763          	beq	a1,a5,686 <strchr+0x1a>
  for (; *s; s++)
 67c:	0505                	addi	a0,a0,1
 67e:	00054783          	lbu	a5,0(a0)
 682:	fbfd                	bnez	a5,678 <strchr+0xc>
      return (char *)s;
  return 0;
 684:	4501                	li	a0,0
}
 686:	6422                	ld	s0,8(sp)
 688:	0141                	addi	sp,sp,16
 68a:	8082                	ret
  return 0;
 68c:	4501                	li	a0,0
 68e:	bfe5                	j	686 <strchr+0x1a>

0000000000000690 <gets>:

char *
gets(char *buf, int max)
{
 690:	711d                	addi	sp,sp,-96
 692:	ec86                	sd	ra,88(sp)
 694:	e8a2                	sd	s0,80(sp)
 696:	e4a6                	sd	s1,72(sp)
 698:	e0ca                	sd	s2,64(sp)
 69a:	fc4e                	sd	s3,56(sp)
 69c:	f852                	sd	s4,48(sp)
 69e:	f456                	sd	s5,40(sp)
 6a0:	f05a                	sd	s6,32(sp)
 6a2:	ec5e                	sd	s7,24(sp)
 6a4:	1080                	addi	s0,sp,96
 6a6:	8baa                	mv	s7,a0
 6a8:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 6aa:	892a                	mv	s2,a0
 6ac:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 6ae:	4aa9                	li	s5,10
 6b0:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 6b2:	89a6                	mv	s3,s1
 6b4:	2485                	addiw	s1,s1,1
 6b6:	0344d663          	bge	s1,s4,6e2 <gets+0x52>
    cc = read(0, &c, 1);
 6ba:	4605                	li	a2,1
 6bc:	faf40593          	addi	a1,s0,-81
 6c0:	4501                	li	a0,0
 6c2:	1b2000ef          	jal	874 <read>
    if (cc < 1)
 6c6:	00a05e63          	blez	a0,6e2 <gets+0x52>
    buf[i++] = c;
 6ca:	faf44783          	lbu	a5,-81(s0)
 6ce:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 6d2:	01578763          	beq	a5,s5,6e0 <gets+0x50>
 6d6:	0905                	addi	s2,s2,1
 6d8:	fd679de3          	bne	a5,s6,6b2 <gets+0x22>
    buf[i++] = c;
 6dc:	89a6                	mv	s3,s1
 6de:	a011                	j	6e2 <gets+0x52>
 6e0:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 6e2:	99de                	add	s3,s3,s7
 6e4:	00098023          	sb	zero,0(s3)
  return buf;
}
 6e8:	855e                	mv	a0,s7
 6ea:	60e6                	ld	ra,88(sp)
 6ec:	6446                	ld	s0,80(sp)
 6ee:	64a6                	ld	s1,72(sp)
 6f0:	6906                	ld	s2,64(sp)
 6f2:	79e2                	ld	s3,56(sp)
 6f4:	7a42                	ld	s4,48(sp)
 6f6:	7aa2                	ld	s5,40(sp)
 6f8:	7b02                	ld	s6,32(sp)
 6fa:	6be2                	ld	s7,24(sp)
 6fc:	6125                	addi	sp,sp,96
 6fe:	8082                	ret

0000000000000700 <stat>:

int
stat(const char *n, struct stat *st)
{
 700:	1101                	addi	sp,sp,-32
 702:	ec06                	sd	ra,24(sp)
 704:	e822                	sd	s0,16(sp)
 706:	e04a                	sd	s2,0(sp)
 708:	1000                	addi	s0,sp,32
 70a:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 70c:	4581                	li	a1,0
 70e:	18e000ef          	jal	89c <open>
  if (fd < 0)
 712:	02054263          	bltz	a0,736 <stat+0x36>
 716:	e426                	sd	s1,8(sp)
 718:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 71a:	85ca                	mv	a1,s2
 71c:	198000ef          	jal	8b4 <fstat>
 720:	892a                	mv	s2,a0
  close(fd);
 722:	8526                	mv	a0,s1
 724:	160000ef          	jal	884 <close>
  return r;
 728:	64a2                	ld	s1,8(sp)
}
 72a:	854a                	mv	a0,s2
 72c:	60e2                	ld	ra,24(sp)
 72e:	6442                	ld	s0,16(sp)
 730:	6902                	ld	s2,0(sp)
 732:	6105                	addi	sp,sp,32
 734:	8082                	ret
    return -1;
 736:	597d                	li	s2,-1
 738:	bfcd                	j	72a <stat+0x2a>

000000000000073a <atoi>:

int
atoi(const char *s)
{
 73a:	1141                	addi	sp,sp,-16
 73c:	e422                	sd	s0,8(sp)
 73e:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 740:	00054683          	lbu	a3,0(a0)
 744:	fd06879b          	addiw	a5,a3,-48
 748:	0ff7f793          	zext.b	a5,a5
 74c:	4625                	li	a2,9
 74e:	02f66863          	bltu	a2,a5,77e <atoi+0x44>
 752:	872a                	mv	a4,a0
  n = 0;
 754:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 756:	0705                	addi	a4,a4,1
 758:	0025179b          	slliw	a5,a0,0x2
 75c:	9fa9                	addw	a5,a5,a0
 75e:	0017979b          	slliw	a5,a5,0x1
 762:	9fb5                	addw	a5,a5,a3
 764:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 768:	00074683          	lbu	a3,0(a4)
 76c:	fd06879b          	addiw	a5,a3,-48
 770:	0ff7f793          	zext.b	a5,a5
 774:	fef671e3          	bgeu	a2,a5,756 <atoi+0x1c>
  return n;
}
 778:	6422                	ld	s0,8(sp)
 77a:	0141                	addi	sp,sp,16
 77c:	8082                	ret
  n = 0;
 77e:	4501                	li	a0,0
 780:	bfe5                	j	778 <atoi+0x3e>

0000000000000782 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 782:	1141                	addi	sp,sp,-16
 784:	e422                	sd	s0,8(sp)
 786:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 788:	02b57463          	bgeu	a0,a1,7b0 <memmove+0x2e>
    while (n-- > 0)
 78c:	00c05f63          	blez	a2,7aa <memmove+0x28>
 790:	1602                	slli	a2,a2,0x20
 792:	9201                	srli	a2,a2,0x20
 794:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 798:	872a                	mv	a4,a0
      *dst++ = *src++;
 79a:	0585                	addi	a1,a1,1
 79c:	0705                	addi	a4,a4,1
 79e:	fff5c683          	lbu	a3,-1(a1)
 7a2:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 7a6:	fef71ae3          	bne	a4,a5,79a <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 7aa:	6422                	ld	s0,8(sp)
 7ac:	0141                	addi	sp,sp,16
 7ae:	8082                	ret
    dst += n;
 7b0:	00c50733          	add	a4,a0,a2
    src += n;
 7b4:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 7b6:	fec05ae3          	blez	a2,7aa <memmove+0x28>
 7ba:	fff6079b          	addiw	a5,a2,-1
 7be:	1782                	slli	a5,a5,0x20
 7c0:	9381                	srli	a5,a5,0x20
 7c2:	fff7c793          	not	a5,a5
 7c6:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 7c8:	15fd                	addi	a1,a1,-1
 7ca:	177d                	addi	a4,a4,-1
 7cc:	0005c683          	lbu	a3,0(a1)
 7d0:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 7d4:	fee79ae3          	bne	a5,a4,7c8 <memmove+0x46>
 7d8:	bfc9                	j	7aa <memmove+0x28>

00000000000007da <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 7da:	1141                	addi	sp,sp,-16
 7dc:	e422                	sd	s0,8(sp)
 7de:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 7e0:	ca05                	beqz	a2,810 <memcmp+0x36>
 7e2:	fff6069b          	addiw	a3,a2,-1
 7e6:	1682                	slli	a3,a3,0x20
 7e8:	9281                	srli	a3,a3,0x20
 7ea:	0685                	addi	a3,a3,1
 7ec:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 7ee:	00054783          	lbu	a5,0(a0)
 7f2:	0005c703          	lbu	a4,0(a1)
 7f6:	00e79863          	bne	a5,a4,806 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 7fa:	0505                	addi	a0,a0,1
    p2++;
 7fc:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 7fe:	fed518e3          	bne	a0,a3,7ee <memcmp+0x14>
  }
  return 0;
 802:	4501                	li	a0,0
 804:	a019                	j	80a <memcmp+0x30>
      return *p1 - *p2;
 806:	40e7853b          	subw	a0,a5,a4
}
 80a:	6422                	ld	s0,8(sp)
 80c:	0141                	addi	sp,sp,16
 80e:	8082                	ret
  return 0;
 810:	4501                	li	a0,0
 812:	bfe5                	j	80a <memcmp+0x30>

0000000000000814 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 814:	1141                	addi	sp,sp,-16
 816:	e406                	sd	ra,8(sp)
 818:	e022                	sd	s0,0(sp)
 81a:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 81c:	f67ff0ef          	jal	782 <memmove>
}
 820:	60a2                	ld	ra,8(sp)
 822:	6402                	ld	s0,0(sp)
 824:	0141                	addi	sp,sp,16
 826:	8082                	ret

0000000000000828 <sbrk>:

char *
sbrk(int n)
{
 828:	1141                	addi	sp,sp,-16
 82a:	e406                	sd	ra,8(sp)
 82c:	e022                	sd	s0,0(sp)
 82e:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 830:	4585                	li	a1,1
 832:	0b2000ef          	jal	8e4 <sys_sbrk>
}
 836:	60a2                	ld	ra,8(sp)
 838:	6402                	ld	s0,0(sp)
 83a:	0141                	addi	sp,sp,16
 83c:	8082                	ret

000000000000083e <sbrklazy>:

char *
sbrklazy(int n)
{
 83e:	1141                	addi	sp,sp,-16
 840:	e406                	sd	ra,8(sp)
 842:	e022                	sd	s0,0(sp)
 844:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 846:	4589                	li	a1,2
 848:	09c000ef          	jal	8e4 <sys_sbrk>
}
 84c:	60a2                	ld	ra,8(sp)
 84e:	6402                	ld	s0,0(sp)
 850:	0141                	addi	sp,sp,16
 852:	8082                	ret

0000000000000854 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 854:	4885                	li	a7,1
 ecall
 856:	00000073          	ecall
 ret
 85a:	8082                	ret

000000000000085c <exit>:
.global exit
exit:
 li a7, SYS_exit
 85c:	4889                	li	a7,2
 ecall
 85e:	00000073          	ecall
 ret
 862:	8082                	ret

0000000000000864 <wait>:
.global wait
wait:
 li a7, SYS_wait
 864:	488d                	li	a7,3
 ecall
 866:	00000073          	ecall
 ret
 86a:	8082                	ret

000000000000086c <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 86c:	4891                	li	a7,4
 ecall
 86e:	00000073          	ecall
 ret
 872:	8082                	ret

0000000000000874 <read>:
.global read
read:
 li a7, SYS_read
 874:	4895                	li	a7,5
 ecall
 876:	00000073          	ecall
 ret
 87a:	8082                	ret

000000000000087c <write>:
.global write
write:
 li a7, SYS_write
 87c:	48c1                	li	a7,16
 ecall
 87e:	00000073          	ecall
 ret
 882:	8082                	ret

0000000000000884 <close>:
.global close
close:
 li a7, SYS_close
 884:	48d5                	li	a7,21
 ecall
 886:	00000073          	ecall
 ret
 88a:	8082                	ret

000000000000088c <kill>:
.global kill
kill:
 li a7, SYS_kill
 88c:	4899                	li	a7,6
 ecall
 88e:	00000073          	ecall
 ret
 892:	8082                	ret

0000000000000894 <exec>:
.global exec
exec:
 li a7, SYS_exec
 894:	489d                	li	a7,7
 ecall
 896:	00000073          	ecall
 ret
 89a:	8082                	ret

000000000000089c <open>:
.global open
open:
 li a7, SYS_open
 89c:	48bd                	li	a7,15
 ecall
 89e:	00000073          	ecall
 ret
 8a2:	8082                	ret

00000000000008a4 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 8a4:	48c5                	li	a7,17
 ecall
 8a6:	00000073          	ecall
 ret
 8aa:	8082                	ret

00000000000008ac <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 8ac:	48c9                	li	a7,18
 ecall
 8ae:	00000073          	ecall
 ret
 8b2:	8082                	ret

00000000000008b4 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 8b4:	48a1                	li	a7,8
 ecall
 8b6:	00000073          	ecall
 ret
 8ba:	8082                	ret

00000000000008bc <link>:
.global link
link:
 li a7, SYS_link
 8bc:	48cd                	li	a7,19
 ecall
 8be:	00000073          	ecall
 ret
 8c2:	8082                	ret

00000000000008c4 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 8c4:	48d1                	li	a7,20
 ecall
 8c6:	00000073          	ecall
 ret
 8ca:	8082                	ret

00000000000008cc <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 8cc:	48a5                	li	a7,9
 ecall
 8ce:	00000073          	ecall
 ret
 8d2:	8082                	ret

00000000000008d4 <dup>:
.global dup
dup:
 li a7, SYS_dup
 8d4:	48a9                	li	a7,10
 ecall
 8d6:	00000073          	ecall
 ret
 8da:	8082                	ret

00000000000008dc <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 8dc:	48ad                	li	a7,11
 ecall
 8de:	00000073          	ecall
 ret
 8e2:	8082                	ret

00000000000008e4 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 8e4:	48b1                	li	a7,12
 ecall
 8e6:	00000073          	ecall
 ret
 8ea:	8082                	ret

00000000000008ec <pause>:
.global pause
pause:
 li a7, SYS_pause
 8ec:	48b5                	li	a7,13
 ecall
 8ee:	00000073          	ecall
 ret
 8f2:	8082                	ret

00000000000008f4 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 8f4:	48b9                	li	a7,14
 ecall
 8f6:	00000073          	ecall
 ret
 8fa:	8082                	ret

00000000000008fc <sync>:
.global sync
sync:
 li a7, SYS_sync
 8fc:	48d9                	li	a7,22
 ecall
 8fe:	00000073          	ecall
 ret
 902:	8082                	ret

0000000000000904 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 904:	48e5                	li	a7,25
 ecall
 906:	00000073          	ecall
 ret
 90a:	8082                	ret

000000000000090c <trace>:
.global trace
trace:
 li a7, SYS_trace
 90c:	48f1                	li	a7,28
 ecall
 90e:	00000073          	ecall
 ret
 912:	8082                	ret

0000000000000914 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 914:	48e9                	li	a7,26
 ecall
 916:	00000073          	ecall
 ret
 91a:	8082                	ret

000000000000091c <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 91c:	48ed                	li	a7,27
 ecall
 91e:	00000073          	ecall
 ret
 922:	8082                	ret

0000000000000924 <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 924:	48dd                	li	a7,23
 ecall
 926:	00000073          	ecall
 ret
 92a:	8082                	ret

000000000000092c <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 92c:	48e1                	li	a7,24
 ecall
 92e:	00000073          	ecall
 ret
 932:	8082                	ret

0000000000000934 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 934:	1101                	addi	sp,sp,-32
 936:	ec06                	sd	ra,24(sp)
 938:	e822                	sd	s0,16(sp)
 93a:	1000                	addi	s0,sp,32
 93c:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 940:	4605                	li	a2,1
 942:	fef40593          	addi	a1,s0,-17
 946:	f37ff0ef          	jal	87c <write>
}
 94a:	60e2                	ld	ra,24(sp)
 94c:	6442                	ld	s0,16(sp)
 94e:	6105                	addi	sp,sp,32
 950:	8082                	ret

0000000000000952 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 952:	715d                	addi	sp,sp,-80
 954:	e486                	sd	ra,72(sp)
 956:	e0a2                	sd	s0,64(sp)
 958:	f84a                	sd	s2,48(sp)
 95a:	0880                	addi	s0,sp,80
 95c:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 95e:	c299                	beqz	a3,964 <printint+0x12>
 960:	0805c363          	bltz	a1,9e6 <printint+0x94>
  neg = 0;
 964:	4881                	li	a7,0
 966:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 96a:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 96c:	00000517          	auipc	a0,0x0
 970:	71450513          	addi	a0,a0,1812 # 1080 <digits>
 974:	883e                	mv	a6,a5
 976:	2785                	addiw	a5,a5,1
 978:	02c5f733          	remu	a4,a1,a2
 97c:	972a                	add	a4,a4,a0
 97e:	00074703          	lbu	a4,0(a4)
 982:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 986:	872e                	mv	a4,a1
 988:	02c5d5b3          	divu	a1,a1,a2
 98c:	0685                	addi	a3,a3,1
 98e:	fec773e3          	bgeu	a4,a2,974 <printint+0x22>
  if (neg)
 992:	00088b63          	beqz	a7,9a8 <printint+0x56>
    buf[i++] = '-';
 996:	fd078793          	addi	a5,a5,-48
 99a:	97a2                	add	a5,a5,s0
 99c:	02d00713          	li	a4,45
 9a0:	fee78423          	sb	a4,-24(a5)
 9a4:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 9a8:	02f05a63          	blez	a5,9dc <printint+0x8a>
 9ac:	fc26                	sd	s1,56(sp)
 9ae:	f44e                	sd	s3,40(sp)
 9b0:	fb840713          	addi	a4,s0,-72
 9b4:	00f704b3          	add	s1,a4,a5
 9b8:	fff70993          	addi	s3,a4,-1
 9bc:	99be                	add	s3,s3,a5
 9be:	37fd                	addiw	a5,a5,-1
 9c0:	1782                	slli	a5,a5,0x20
 9c2:	9381                	srli	a5,a5,0x20
 9c4:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 9c8:	fff4c583          	lbu	a1,-1(s1)
 9cc:	854a                	mv	a0,s2
 9ce:	f67ff0ef          	jal	934 <putc>
  while (--i >= 0)
 9d2:	14fd                	addi	s1,s1,-1
 9d4:	ff349ae3          	bne	s1,s3,9c8 <printint+0x76>
 9d8:	74e2                	ld	s1,56(sp)
 9da:	79a2                	ld	s3,40(sp)
}
 9dc:	60a6                	ld	ra,72(sp)
 9de:	6406                	ld	s0,64(sp)
 9e0:	7942                	ld	s2,48(sp)
 9e2:	6161                	addi	sp,sp,80
 9e4:	8082                	ret
    x = -xx;
 9e6:	40b005b3          	neg	a1,a1
    neg = 1;
 9ea:	4885                	li	a7,1
    x = -xx;
 9ec:	bfad                	j	966 <printint+0x14>

00000000000009ee <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 9ee:	711d                	addi	sp,sp,-96
 9f0:	ec86                	sd	ra,88(sp)
 9f2:	e8a2                	sd	s0,80(sp)
 9f4:	e0ca                	sd	s2,64(sp)
 9f6:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 9f8:	0005c903          	lbu	s2,0(a1)
 9fc:	28090663          	beqz	s2,c88 <vprintf+0x29a>
 a00:	e4a6                	sd	s1,72(sp)
 a02:	fc4e                	sd	s3,56(sp)
 a04:	f852                	sd	s4,48(sp)
 a06:	f456                	sd	s5,40(sp)
 a08:	f05a                	sd	s6,32(sp)
 a0a:	ec5e                	sd	s7,24(sp)
 a0c:	e862                	sd	s8,16(sp)
 a0e:	e466                	sd	s9,8(sp)
 a10:	8b2a                	mv	s6,a0
 a12:	8a2e                	mv	s4,a1
 a14:	8bb2                	mv	s7,a2
  state = 0;
 a16:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 a18:	4481                	li	s1,0
 a1a:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 a1c:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 a20:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 a24:	06c00c93          	li	s9,108
 a28:	a005                	j	a48 <vprintf+0x5a>
        putc(fd, c0);
 a2a:	85ca                	mv	a1,s2
 a2c:	855a                	mv	a0,s6
 a2e:	f07ff0ef          	jal	934 <putc>
 a32:	a019                	j	a38 <vprintf+0x4a>
    } else if (state == '%') {
 a34:	03598263          	beq	s3,s5,a58 <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 a38:	2485                	addiw	s1,s1,1
 a3a:	8726                	mv	a4,s1
 a3c:	009a07b3          	add	a5,s4,s1
 a40:	0007c903          	lbu	s2,0(a5)
 a44:	22090a63          	beqz	s2,c78 <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 a48:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 a4c:	fe0994e3          	bnez	s3,a34 <vprintf+0x46>
      if (c0 == '%') {
 a50:	fd579de3          	bne	a5,s5,a2a <vprintf+0x3c>
        state = '%';
 a54:	89be                	mv	s3,a5
 a56:	b7cd                	j	a38 <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 a58:	00ea06b3          	add	a3,s4,a4
 a5c:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 a60:	8636                	mv	a2,a3
      if (c1)
 a62:	c681                	beqz	a3,a6a <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 a64:	9752                	add	a4,a4,s4
 a66:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 a6a:	05878363          	beq	a5,s8,ab0 <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 a6e:	05978d63          	beq	a5,s9,ac8 <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 a72:	07500713          	li	a4,117
 a76:	0ee78763          	beq	a5,a4,b64 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 a7a:	07800713          	li	a4,120
 a7e:	12e78963          	beq	a5,a4,bb0 <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 a82:	07000713          	li	a4,112
 a86:	14e78e63          	beq	a5,a4,be2 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 a8a:	06300713          	li	a4,99
 a8e:	18e78e63          	beq	a5,a4,c2a <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 a92:	07300713          	li	a4,115
 a96:	1ae78463          	beq	a5,a4,c3e <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 a9a:	02500713          	li	a4,37
 a9e:	04e79563          	bne	a5,a4,ae8 <vprintf+0xfa>
        putc(fd, '%');
 aa2:	02500593          	li	a1,37
 aa6:	855a                	mv	a0,s6
 aa8:	e8dff0ef          	jal	934 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 aac:	4981                	li	s3,0
 aae:	b769                	j	a38 <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 ab0:	008b8913          	addi	s2,s7,8
 ab4:	4685                	li	a3,1
 ab6:	4629                	li	a2,10
 ab8:	000ba583          	lw	a1,0(s7)
 abc:	855a                	mv	a0,s6
 abe:	e95ff0ef          	jal	952 <printint>
 ac2:	8bca                	mv	s7,s2
      state = 0;
 ac4:	4981                	li	s3,0
 ac6:	bf8d                	j	a38 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 ac8:	06400793          	li	a5,100
 acc:	02f68963          	beq	a3,a5,afe <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 ad0:	06c00793          	li	a5,108
 ad4:	04f68263          	beq	a3,a5,b18 <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 ad8:	07500793          	li	a5,117
 adc:	0af68063          	beq	a3,a5,b7c <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 ae0:	07800793          	li	a5,120
 ae4:	0ef68263          	beq	a3,a5,bc8 <vprintf+0x1da>
        putc(fd, '%');
 ae8:	02500593          	li	a1,37
 aec:	855a                	mv	a0,s6
 aee:	e47ff0ef          	jal	934 <putc>
        putc(fd, c0);
 af2:	85ca                	mv	a1,s2
 af4:	855a                	mv	a0,s6
 af6:	e3fff0ef          	jal	934 <putc>
      state = 0;
 afa:	4981                	li	s3,0
 afc:	bf35                	j	a38 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 afe:	008b8913          	addi	s2,s7,8
 b02:	4685                	li	a3,1
 b04:	4629                	li	a2,10
 b06:	000bb583          	ld	a1,0(s7)
 b0a:	855a                	mv	a0,s6
 b0c:	e47ff0ef          	jal	952 <printint>
        i += 1;
 b10:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 b12:	8bca                	mv	s7,s2
      state = 0;
 b14:	4981                	li	s3,0
        i += 1;
 b16:	b70d                	j	a38 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 b18:	06400793          	li	a5,100
 b1c:	02f60763          	beq	a2,a5,b4a <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 b20:	07500793          	li	a5,117
 b24:	06f60963          	beq	a2,a5,b96 <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 b28:	07800793          	li	a5,120
 b2c:	faf61ee3          	bne	a2,a5,ae8 <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 b30:	008b8913          	addi	s2,s7,8
 b34:	4681                	li	a3,0
 b36:	4641                	li	a2,16
 b38:	000bb583          	ld	a1,0(s7)
 b3c:	855a                	mv	a0,s6
 b3e:	e15ff0ef          	jal	952 <printint>
        i += 2;
 b42:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 b44:	8bca                	mv	s7,s2
      state = 0;
 b46:	4981                	li	s3,0
        i += 2;
 b48:	bdc5                	j	a38 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 b4a:	008b8913          	addi	s2,s7,8
 b4e:	4685                	li	a3,1
 b50:	4629                	li	a2,10
 b52:	000bb583          	ld	a1,0(s7)
 b56:	855a                	mv	a0,s6
 b58:	dfbff0ef          	jal	952 <printint>
        i += 2;
 b5c:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 b5e:	8bca                	mv	s7,s2
      state = 0;
 b60:	4981                	li	s3,0
        i += 2;
 b62:	bdd9                	j	a38 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 b64:	008b8913          	addi	s2,s7,8
 b68:	4681                	li	a3,0
 b6a:	4629                	li	a2,10
 b6c:	000be583          	lwu	a1,0(s7)
 b70:	855a                	mv	a0,s6
 b72:	de1ff0ef          	jal	952 <printint>
 b76:	8bca                	mv	s7,s2
      state = 0;
 b78:	4981                	li	s3,0
 b7a:	bd7d                	j	a38 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 b7c:	008b8913          	addi	s2,s7,8
 b80:	4681                	li	a3,0
 b82:	4629                	li	a2,10
 b84:	000bb583          	ld	a1,0(s7)
 b88:	855a                	mv	a0,s6
 b8a:	dc9ff0ef          	jal	952 <printint>
        i += 1;
 b8e:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 b90:	8bca                	mv	s7,s2
      state = 0;
 b92:	4981                	li	s3,0
        i += 1;
 b94:	b555                	j	a38 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 b96:	008b8913          	addi	s2,s7,8
 b9a:	4681                	li	a3,0
 b9c:	4629                	li	a2,10
 b9e:	000bb583          	ld	a1,0(s7)
 ba2:	855a                	mv	a0,s6
 ba4:	dafff0ef          	jal	952 <printint>
        i += 2;
 ba8:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 baa:	8bca                	mv	s7,s2
      state = 0;
 bac:	4981                	li	s3,0
        i += 2;
 bae:	b569                	j	a38 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 bb0:	008b8913          	addi	s2,s7,8
 bb4:	4681                	li	a3,0
 bb6:	4641                	li	a2,16
 bb8:	000be583          	lwu	a1,0(s7)
 bbc:	855a                	mv	a0,s6
 bbe:	d95ff0ef          	jal	952 <printint>
 bc2:	8bca                	mv	s7,s2
      state = 0;
 bc4:	4981                	li	s3,0
 bc6:	bd8d                	j	a38 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 bc8:	008b8913          	addi	s2,s7,8
 bcc:	4681                	li	a3,0
 bce:	4641                	li	a2,16
 bd0:	000bb583          	ld	a1,0(s7)
 bd4:	855a                	mv	a0,s6
 bd6:	d7dff0ef          	jal	952 <printint>
        i += 1;
 bda:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 bdc:	8bca                	mv	s7,s2
      state = 0;
 bde:	4981                	li	s3,0
        i += 1;
 be0:	bda1                	j	a38 <vprintf+0x4a>
 be2:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 be4:	008b8d13          	addi	s10,s7,8
 be8:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 bec:	03000593          	li	a1,48
 bf0:	855a                	mv	a0,s6
 bf2:	d43ff0ef          	jal	934 <putc>
  putc(fd, 'x');
 bf6:	07800593          	li	a1,120
 bfa:	855a                	mv	a0,s6
 bfc:	d39ff0ef          	jal	934 <putc>
 c00:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 c02:	00000b97          	auipc	s7,0x0
 c06:	47eb8b93          	addi	s7,s7,1150 # 1080 <digits>
 c0a:	03c9d793          	srli	a5,s3,0x3c
 c0e:	97de                	add	a5,a5,s7
 c10:	0007c583          	lbu	a1,0(a5)
 c14:	855a                	mv	a0,s6
 c16:	d1fff0ef          	jal	934 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 c1a:	0992                	slli	s3,s3,0x4
 c1c:	397d                	addiw	s2,s2,-1
 c1e:	fe0916e3          	bnez	s2,c0a <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 c22:	8bea                	mv	s7,s10
      state = 0;
 c24:	4981                	li	s3,0
 c26:	6d02                	ld	s10,0(sp)
 c28:	bd01                	j	a38 <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 c2a:	008b8913          	addi	s2,s7,8
 c2e:	000bc583          	lbu	a1,0(s7)
 c32:	855a                	mv	a0,s6
 c34:	d01ff0ef          	jal	934 <putc>
 c38:	8bca                	mv	s7,s2
      state = 0;
 c3a:	4981                	li	s3,0
 c3c:	bbf5                	j	a38 <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 c3e:	008b8993          	addi	s3,s7,8
 c42:	000bb903          	ld	s2,0(s7)
 c46:	00090f63          	beqz	s2,c64 <vprintf+0x276>
        for (; *s; s++)
 c4a:	00094583          	lbu	a1,0(s2)
 c4e:	c195                	beqz	a1,c72 <vprintf+0x284>
          putc(fd, *s);
 c50:	855a                	mv	a0,s6
 c52:	ce3ff0ef          	jal	934 <putc>
        for (; *s; s++)
 c56:	0905                	addi	s2,s2,1
 c58:	00094583          	lbu	a1,0(s2)
 c5c:	f9f5                	bnez	a1,c50 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 c5e:	8bce                	mv	s7,s3
      state = 0;
 c60:	4981                	li	s3,0
 c62:	bbd9                	j	a38 <vprintf+0x4a>
          s = "(null)";
 c64:	00000917          	auipc	s2,0x0
 c68:	41490913          	addi	s2,s2,1044 # 1078 <malloc+0x308>
        for (; *s; s++)
 c6c:	02800593          	li	a1,40
 c70:	b7c5                	j	c50 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 c72:	8bce                	mv	s7,s3
      state = 0;
 c74:	4981                	li	s3,0
 c76:	b3c9                	j	a38 <vprintf+0x4a>
 c78:	64a6                	ld	s1,72(sp)
 c7a:	79e2                	ld	s3,56(sp)
 c7c:	7a42                	ld	s4,48(sp)
 c7e:	7aa2                	ld	s5,40(sp)
 c80:	7b02                	ld	s6,32(sp)
 c82:	6be2                	ld	s7,24(sp)
 c84:	6c42                	ld	s8,16(sp)
 c86:	6ca2                	ld	s9,8(sp)
    }
  }
}
 c88:	60e6                	ld	ra,88(sp)
 c8a:	6446                	ld	s0,80(sp)
 c8c:	6906                	ld	s2,64(sp)
 c8e:	6125                	addi	sp,sp,96
 c90:	8082                	ret

0000000000000c92 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 c92:	715d                	addi	sp,sp,-80
 c94:	ec06                	sd	ra,24(sp)
 c96:	e822                	sd	s0,16(sp)
 c98:	1000                	addi	s0,sp,32
 c9a:	e010                	sd	a2,0(s0)
 c9c:	e414                	sd	a3,8(s0)
 c9e:	e818                	sd	a4,16(s0)
 ca0:	ec1c                	sd	a5,24(s0)
 ca2:	03043023          	sd	a6,32(s0)
 ca6:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 caa:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 cae:	8622                	mv	a2,s0
 cb0:	d3fff0ef          	jal	9ee <vprintf>
}
 cb4:	60e2                	ld	ra,24(sp)
 cb6:	6442                	ld	s0,16(sp)
 cb8:	6161                	addi	sp,sp,80
 cba:	8082                	ret

0000000000000cbc <printf>:

void
printf(const char *fmt, ...)
{
 cbc:	711d                	addi	sp,sp,-96
 cbe:	ec06                	sd	ra,24(sp)
 cc0:	e822                	sd	s0,16(sp)
 cc2:	1000                	addi	s0,sp,32
 cc4:	e40c                	sd	a1,8(s0)
 cc6:	e810                	sd	a2,16(s0)
 cc8:	ec14                	sd	a3,24(s0)
 cca:	f018                	sd	a4,32(s0)
 ccc:	f41c                	sd	a5,40(s0)
 cce:	03043823          	sd	a6,48(s0)
 cd2:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 cd6:	00840613          	addi	a2,s0,8
 cda:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 cde:	85aa                	mv	a1,a0
 ce0:	4505                	li	a0,1
 ce2:	d0dff0ef          	jal	9ee <vprintf>
}
 ce6:	60e2                	ld	ra,24(sp)
 ce8:	6442                	ld	s0,16(sp)
 cea:	6125                	addi	sp,sp,96
 cec:	8082                	ret

0000000000000cee <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 cee:	1141                	addi	sp,sp,-16
 cf0:	e422                	sd	s0,8(sp)
 cf2:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 cf4:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 cf8:	00001797          	auipc	a5,0x1
 cfc:	3107b783          	ld	a5,784(a5) # 2008 <freep>
 d00:	a02d                	j	d2a <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 d02:	4618                	lw	a4,8(a2)
 d04:	9f2d                	addw	a4,a4,a1
 d06:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 d0a:	6398                	ld	a4,0(a5)
 d0c:	6310                	ld	a2,0(a4)
 d0e:	a83d                	j	d4c <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 d10:	ff852703          	lw	a4,-8(a0)
 d14:	9f31                	addw	a4,a4,a2
 d16:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 d18:	ff053683          	ld	a3,-16(a0)
 d1c:	a091                	j	d60 <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 d1e:	6398                	ld	a4,0(a5)
 d20:	00e7e463          	bltu	a5,a4,d28 <free+0x3a>
 d24:	00e6ea63          	bltu	a3,a4,d38 <free+0x4a>
{
 d28:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 d2a:	fed7fae3          	bgeu	a5,a3,d1e <free+0x30>
 d2e:	6398                	ld	a4,0(a5)
 d30:	00e6e463          	bltu	a3,a4,d38 <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 d34:	fee7eae3          	bltu	a5,a4,d28 <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 d38:	ff852583          	lw	a1,-8(a0)
 d3c:	6390                	ld	a2,0(a5)
 d3e:	02059813          	slli	a6,a1,0x20
 d42:	01c85713          	srli	a4,a6,0x1c
 d46:	9736                	add	a4,a4,a3
 d48:	fae60de3          	beq	a2,a4,d02 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 d4c:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 d50:	4790                	lw	a2,8(a5)
 d52:	02061593          	slli	a1,a2,0x20
 d56:	01c5d713          	srli	a4,a1,0x1c
 d5a:	973e                	add	a4,a4,a5
 d5c:	fae68ae3          	beq	a3,a4,d10 <free+0x22>
    p->s.ptr = bp->s.ptr;
 d60:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 d62:	00001717          	auipc	a4,0x1
 d66:	2af73323          	sd	a5,678(a4) # 2008 <freep>
}
 d6a:	6422                	ld	s0,8(sp)
 d6c:	0141                	addi	sp,sp,16
 d6e:	8082                	ret

0000000000000d70 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 d70:	7139                	addi	sp,sp,-64
 d72:	fc06                	sd	ra,56(sp)
 d74:	f822                	sd	s0,48(sp)
 d76:	f426                	sd	s1,40(sp)
 d78:	ec4e                	sd	s3,24(sp)
 d7a:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 d7c:	02051493          	slli	s1,a0,0x20
 d80:	9081                	srli	s1,s1,0x20
 d82:	04bd                	addi	s1,s1,15
 d84:	8091                	srli	s1,s1,0x4
 d86:	0014899b          	addiw	s3,s1,1
 d8a:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 d8c:	00001517          	auipc	a0,0x1
 d90:	27c53503          	ld	a0,636(a0) # 2008 <freep>
 d94:	c915                	beqz	a0,dc8 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 d96:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 d98:	4798                	lw	a4,8(a5)
 d9a:	08977a63          	bgeu	a4,s1,e2e <malloc+0xbe>
 d9e:	f04a                	sd	s2,32(sp)
 da0:	e852                	sd	s4,16(sp)
 da2:	e456                	sd	s5,8(sp)
 da4:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 da6:	8a4e                	mv	s4,s3
 da8:	0009871b          	sext.w	a4,s3
 dac:	6685                	lui	a3,0x1
 dae:	00d77363          	bgeu	a4,a3,db4 <malloc+0x44>
 db2:	6a05                	lui	s4,0x1
 db4:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 db8:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 dbc:	00001917          	auipc	s2,0x1
 dc0:	24c90913          	addi	s2,s2,588 # 2008 <freep>
  if (p == SBRK_ERROR)
 dc4:	5afd                	li	s5,-1
 dc6:	a081                	j	e06 <malloc+0x96>
 dc8:	f04a                	sd	s2,32(sp)
 dca:	e852                	sd	s4,16(sp)
 dcc:	e456                	sd	s5,8(sp)
 dce:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 dd0:	00011797          	auipc	a5,0x11
 dd4:	68078793          	addi	a5,a5,1664 # 12450 <base>
 dd8:	00001717          	auipc	a4,0x1
 ddc:	22f73823          	sd	a5,560(a4) # 2008 <freep>
 de0:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 de2:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 de6:	b7c1                	j	da6 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 de8:	6398                	ld	a4,0(a5)
 dea:	e118                	sd	a4,0(a0)
 dec:	a8a9                	j	e46 <malloc+0xd6>
  hp->s.size = nu;
 dee:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 df2:	0541                	addi	a0,a0,16
 df4:	efbff0ef          	jal	cee <free>
  return freep;
 df8:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 dfc:	c12d                	beqz	a0,e5e <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 dfe:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 e00:	4798                	lw	a4,8(a5)
 e02:	02977263          	bgeu	a4,s1,e26 <malloc+0xb6>
    if (p == freep)
 e06:	00093703          	ld	a4,0(s2)
 e0a:	853e                	mv	a0,a5
 e0c:	fef719e3          	bne	a4,a5,dfe <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 e10:	8552                	mv	a0,s4
 e12:	a17ff0ef          	jal	828 <sbrk>
  if (p == SBRK_ERROR)
 e16:	fd551ce3          	bne	a0,s5,dee <malloc+0x7e>
        return 0;
 e1a:	4501                	li	a0,0
 e1c:	7902                	ld	s2,32(sp)
 e1e:	6a42                	ld	s4,16(sp)
 e20:	6aa2                	ld	s5,8(sp)
 e22:	6b02                	ld	s6,0(sp)
 e24:	a03d                	j	e52 <malloc+0xe2>
 e26:	7902                	ld	s2,32(sp)
 e28:	6a42                	ld	s4,16(sp)
 e2a:	6aa2                	ld	s5,8(sp)
 e2c:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 e2e:	fae48de3          	beq	s1,a4,de8 <malloc+0x78>
        p->s.size -= nunits;
 e32:	4137073b          	subw	a4,a4,s3
 e36:	c798                	sw	a4,8(a5)
        p += p->s.size;
 e38:	02071693          	slli	a3,a4,0x20
 e3c:	01c6d713          	srli	a4,a3,0x1c
 e40:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 e42:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 e46:	00001717          	auipc	a4,0x1
 e4a:	1ca73123          	sd	a0,450(a4) # 2008 <freep>
      return (void *)(p + 1);
 e4e:	01078513          	addi	a0,a5,16
  }
}
 e52:	70e2                	ld	ra,56(sp)
 e54:	7442                	ld	s0,48(sp)
 e56:	74a2                	ld	s1,40(sp)
 e58:	69e2                	ld	s3,24(sp)
 e5a:	6121                	addi	sp,sp,64
 e5c:	8082                	ret
 e5e:	7902                	ld	s2,32(sp)
 e60:	6a42                	ld	s4,16(sp)
 e62:	6aa2                	ld	s5,8(sp)
 e64:	6b02                	ld	s6,0(sp)
 e66:	b7f5                	j	e52 <malloc+0xe2>
