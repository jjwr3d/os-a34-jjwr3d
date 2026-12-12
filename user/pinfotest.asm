
user/_pinfotest:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <find_proc>:

struct pinfo buf[64];

int
find_proc(struct pinfo *buf, int n, int pid)
{
   0:	1141                	addi	sp,sp,-16
   2:	e422                	sd	s0,8(sp)
   4:	0800                	addi	s0,sp,16
  for (int i = 0; i < n; i++) {
   6:	02b05063          	blez	a1,26 <find_proc+0x26>
   a:	87aa                	mv	a5,a0
   c:	4501                	li	a0,0
    if (buf[i].pid == pid) {
   e:	4398                	lw	a4,0(a5)
  10:	00c70863          	beq	a4,a2,20 <find_proc+0x20>
  for (int i = 0; i < n; i++) {
  14:	2505                	addiw	a0,a0,1
  16:	02878793          	addi	a5,a5,40
  1a:	fea59ae3          	bne	a1,a0,e <find_proc+0xe>
      return i;
    }
  }
  return -1;
  1e:	557d                	li	a0,-1
}
  20:	6422                	ld	s0,8(sp)
  22:	0141                	addi	sp,sp,16
  24:	8082                	ret
  return -1;
  26:	557d                	li	a0,-1
  28:	bfe5                	j	20 <find_proc+0x20>

000000000000002a <main>:

int
main(int argc, char *argv[])
{
  2a:	81010113          	addi	sp,sp,-2032
  2e:	7e113423          	sd	ra,2024(sp)
  32:	7e813023          	sd	s0,2016(sp)
  36:	7c913c23          	sd	s1,2008(sp)
  3a:	7d213823          	sd	s2,2000(sp)
  3e:	7d313423          	sd	s3,1992(sp)
  42:	7d413023          	sd	s4,1984(sp)
  46:	7f010413          	addi	s0,sp,2032
  4a:	da010113          	addi	sp,sp,-608
  int mypid = getpid();
  4e:	063000ef          	jal	8b0 <getpid>
  52:	84aa                	mv	s1,a0

  printf("pinfotest: starting...\n");
  54:	00001517          	auipc	a0,0x1
  58:	dec50513          	addi	a0,a0,-532 # e40 <malloc+0xfc>
  5c:	435000ef          	jal	c90 <printf>

  int n1 = getpinfo(buf, 64);
  60:	04000593          	li	a1,64
  64:	00002517          	auipc	a0,0x2
  68:	fac50513          	addi	a0,a0,-84 # 2010 <buf>
  6c:	06d000ef          	jal	8d8 <getpinfo>
  if (n1 < 0) {
  70:	0c054363          	bltz	a0,136 <main+0x10c>
  74:	85aa                	mv	a1,a0
    printf("FAIL: getpinfo returned -1\n");
    exit(1);
  }

  int idx1 = find_proc(buf, n1, mypid);
  76:	8626                	mv	a2,s1
  78:	00002517          	auipc	a0,0x2
  7c:	f9850513          	addi	a0,a0,-104 # 2010 <buf>
  80:	f81ff0ef          	jal	0 <find_proc>
  if (idx1 < 0) {
  84:	0c054263          	bltz	a0,148 <main+0x11e>
    printf("FAIL: current process not found in pinfo\n");
    exit(1);
  }

  int start_ticks = buf[idx1].runticks;
  88:	02800793          	li	a5,40
  8c:	02f50533          	mul	a0,a0,a5
  90:	00002797          	auipc	a5,0x2
  94:	f8078793          	addi	a5,a5,-128 # 2010 <buf>
  98:	97aa                	add	a5,a5,a0
  9a:	00c7a903          	lw	s2,12(a5)
  int start_nsched = buf[idx1].nsched;
  9e:	0107a983          	lw	s3,16(a5)
  printf("Initial -> pid: %d, runticks: %d, nsched: %d, ctime: %d\n",
  a2:	4bd8                	lw	a4,20(a5)
  a4:	86ce                	mv	a3,s3
  a6:	864a                	mv	a2,s2
  a8:	85a6                	mv	a1,s1
  aa:	00001517          	auipc	a0,0x1
  ae:	dfe50513          	addi	a0,a0,-514 # ea8 <malloc+0x164>
  b2:	3df000ef          	jal	c90 <printf>
         mypid, start_ticks, start_nsched, buf[idx1].ctime);

  // Spin on the CPU to accumulate timer ticks and scheduler switches
  volatile int x = 0;
  b6:	fc042623          	sw	zero,-52(s0)
  for (int i = 0; i < 50000000; i++) {
  ba:	4781                	li	a5,0
  bc:	02faf6b7          	lui	a3,0x2faf
  c0:	08068693          	addi	a3,a3,128 # 2faf080 <base+0x2f9c230>
    x += i;
  c4:	fcc42703          	lw	a4,-52(s0)
  c8:	9f3d                	addw	a4,a4,a5
  ca:	fce42623          	sw	a4,-52(s0)
  for (int i = 0; i < 50000000; i++) {
  ce:	2785                	addiw	a5,a5,1
  d0:	fed79ae3          	bne	a5,a3,c4 <main+0x9a>
  }

  int n2 = getpinfo(buf, 64);
  d4:	04000593          	li	a1,64
  d8:	00002517          	auipc	a0,0x2
  dc:	f3850513          	addi	a0,a0,-200 # 2010 <buf>
  e0:	7f8000ef          	jal	8d8 <getpinfo>
  e4:	85aa                	mv	a1,a0
  int idx2 = find_proc(buf, n2, mypid);
  e6:	8626                	mv	a2,s1
  e8:	00002517          	auipc	a0,0x2
  ec:	f2850513          	addi	a0,a0,-216 # 2010 <buf>
  f0:	f11ff0ef          	jal	0 <find_proc>
  int end_ticks = buf[idx2].runticks;
  f4:	02800793          	li	a5,40
  f8:	02f50733          	mul	a4,a0,a5
  fc:	00002797          	auipc	a5,0x2
 100:	f1478793          	addi	a5,a5,-236 # 2010 <buf>
 104:	97ba                	add	a5,a5,a4
 106:	47c4                	lw	s1,12(a5)
  int end_nsched = buf[idx2].nsched;
 108:	0107aa03          	lw	s4,16(a5)

  printf("After spin -> runticks: %d, nsched: %d\n", end_ticks, end_nsched);
 10c:	8652                	mv	a2,s4
 10e:	85a6                	mv	a1,s1
 110:	00001517          	auipc	a0,0x1
 114:	dd850513          	addi	a0,a0,-552 # ee8 <malloc+0x1a4>
 118:	379000ef          	jal	c90 <printf>

  if (end_ticks <= start_ticks) {
 11c:	02995f63          	bge	s2,s1,15a <main+0x130>
    printf("FAIL: runticks did not increase during CPU spin\n");
    exit(1);
  }
  if (end_nsched <= start_nsched) {
 120:	0549c663          	blt	s3,s4,16c <main+0x142>
    printf("FAIL: nsched did not increase\n");
 124:	00001517          	auipc	a0,0x1
 128:	e2450513          	addi	a0,a0,-476 # f48 <malloc+0x204>
 12c:	365000ef          	jal	c90 <printf>
    exit(1);
 130:	4505                	li	a0,1
 132:	6fe000ef          	jal	830 <exit>
    printf("FAIL: getpinfo returned -1\n");
 136:	00001517          	auipc	a0,0x1
 13a:	d2250513          	addi	a0,a0,-734 # e58 <malloc+0x114>
 13e:	353000ef          	jal	c90 <printf>
    exit(1);
 142:	4505                	li	a0,1
 144:	6ec000ef          	jal	830 <exit>
    printf("FAIL: current process not found in pinfo\n");
 148:	00001517          	auipc	a0,0x1
 14c:	d3050513          	addi	a0,a0,-720 # e78 <malloc+0x134>
 150:	341000ef          	jal	c90 <printf>
    exit(1);
 154:	4505                	li	a0,1
 156:	6da000ef          	jal	830 <exit>
    printf("FAIL: runticks did not increase during CPU spin\n");
 15a:	00001517          	auipc	a0,0x1
 15e:	db650513          	addi	a0,a0,-586 # f10 <malloc+0x1cc>
 162:	32f000ef          	jal	c90 <printf>
    exit(1);
 166:	4505                	li	a0,1
 168:	6c8000ef          	jal	830 <exit>
  }

  // Test that a child starts with fresh counters and does not inherit parent's
  int pid = fork();
 16c:	6bc000ef          	jal	828 <fork>
  if (pid < 0) {
 170:	08054763          	bltz	a0,1fe <main+0x1d4>
    printf("FAIL: fork failed\n");
    exit(1);
  }

  if (pid == 0) {
 174:	e14d                	bnez	a0,216 <main+0x1ec>
    struct pinfo cbuf[64];
    int cn = getpinfo(cbuf, 64);
 176:	77fd                	lui	a5,0xfffff
 178:	5c878793          	addi	a5,a5,1480 # fffffffffffff5c8 <base+0xfffffffffffec778>
 17c:	97a2                	add	a5,a5,s0
 17e:	79fd                	lui	s3,0xfffff
 180:	5b898713          	addi	a4,s3,1464 # fffffffffffff5b8 <base+0xfffffffffffec768>
 184:	9722                	add	a4,a4,s0
 186:	e31c                	sd	a5,0(a4)
 188:	04000593          	li	a1,64
 18c:	6308                	ld	a0,0(a4)
 18e:	74a000ef          	jal	8d8 <getpinfo>
 192:	892a                	mv	s2,a0
    int cidx = find_proc(cbuf, cn, getpid());
 194:	71c000ef          	jal	8b0 <getpid>
 198:	862a                	mv	a2,a0
 19a:	85ca                	mv	a1,s2
 19c:	5b898793          	addi	a5,s3,1464
 1a0:	97a2                	add	a5,a5,s0
 1a2:	6388                	ld	a0,0(a5)
 1a4:	e5dff0ef          	jal	0 <find_proc>
 1a8:	892a                	mv	s2,a0
    printf("Child -> pid: %d, runticks: %d, nsched: %d, level: %d\n",
 1aa:	706000ef          	jal	8b0 <getpid>
 1ae:	85aa                	mv	a1,a0
 1b0:	77fd                	lui	a5,0xfffff
 1b2:	02800713          	li	a4,40
 1b6:	02e90933          	mul	s2,s2,a4
 1ba:	fd078793          	addi	a5,a5,-48 # ffffffffffffefd0 <base+0xfffffffffffec180>
 1be:	97a2                	add	a5,a5,s0
 1c0:	5b898713          	addi	a4,s3,1464
 1c4:	9722                	add	a4,a4,s0
 1c6:	e31c                	sd	a5,0(a4)
 1c8:	631c                	ld	a5,0(a4)
 1ca:	993e                	add	s2,s2,a5
 1cc:	60092703          	lw	a4,1536(s2)
 1d0:	60892683          	lw	a3,1544(s2)
 1d4:	60492603          	lw	a2,1540(s2)
 1d8:	00001517          	auipc	a0,0x1
 1dc:	da850513          	addi	a0,a0,-600 # f80 <malloc+0x23c>
 1e0:	2b1000ef          	jal	c90 <printf>
           getpid(), cbuf[cidx].runticks, cbuf[cidx].nsched, cbuf[cidx].level);

    if (cbuf[cidx].runticks >= end_ticks) {
 1e4:	60492783          	lw	a5,1540(s2)
 1e8:	0297c463          	blt	a5,s1,210 <main+0x1e6>
      printf("FAIL: child inherited parent runticks\n");
 1ec:	00001517          	auipc	a0,0x1
 1f0:	dcc50513          	addi	a0,a0,-564 # fb8 <malloc+0x274>
 1f4:	29d000ef          	jal	c90 <printf>
      exit(1);
 1f8:	4505                	li	a0,1
 1fa:	636000ef          	jal	830 <exit>
    printf("FAIL: fork failed\n");
 1fe:	00001517          	auipc	a0,0x1
 202:	d6a50513          	addi	a0,a0,-662 # f68 <malloc+0x224>
 206:	28b000ef          	jal	c90 <printf>
    exit(1);
 20a:	4505                	li	a0,1
 20c:	624000ef          	jal	830 <exit>
    }
    exit(0);
 210:	4501                	li	a0,0
 212:	61e000ef          	jal	830 <exit>
  }

  wait(0);
 216:	4501                	li	a0,0
 218:	620000ef          	jal	838 <wait>
  printf("pinfotest: ALL CHECKS PASSED\n");
 21c:	00001517          	auipc	a0,0x1
 220:	dc450513          	addi	a0,a0,-572 # fe0 <malloc+0x29c>
 224:	26d000ef          	jal	c90 <printf>
  exit(0);
 228:	4501                	li	a0,0
 22a:	606000ef          	jal	830 <exit>

000000000000022e <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
 22e:	1141                	addi	sp,sp,-16
 230:	e422                	sd	s0,8(sp)
 232:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
 234:	00005797          	auipc	a5,0x5
 238:	8607a223          	sw	zero,-1948(a5) # 4a98 <threads+0x2088>
 23c:	00007797          	auipc	a5,0x7
 240:	8e07a223          	sw	zero,-1820(a5) # 6b20 <threads+0x4110>
 244:	00009797          	auipc	a5,0x9
 248:	9607a223          	sw	zero,-1692(a5) # 8ba8 <threads+0x6198>
 24c:	0000b797          	auipc	a5,0xb
 250:	9e07a223          	sw	zero,-1564(a5) # ac30 <threads+0x8220>
 254:	0000d797          	auipc	a5,0xd
 258:	a607a223          	sw	zero,-1436(a5) # ccb8 <threads+0xa2a8>
 25c:	0000f797          	auipc	a5,0xf
 260:	ae07a223          	sw	zero,-1308(a5) # ed40 <threads+0xc330>
 264:	00011797          	auipc	a5,0x11
 268:	b607a223          	sw	zero,-1180(a5) # 10dc8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
 26c:	4785                	li	a5,1
 26e:	00002717          	auipc	a4,0x2
 272:	7af72123          	sw	a5,1954(a4) # 2a10 <threads>
  current_tid = 0;
 276:	00002797          	auipc	a5,0x2
 27a:	d807a523          	sw	zero,-630(a5) # 2000 <current_tid>
}
 27e:	6422                	ld	s0,8(sp)
 280:	0141                	addi	sp,sp,16
 282:	8082                	ret

0000000000000284 <thread_self>:

int
thread_self(void)
{
 284:	1141                	addi	sp,sp,-16
 286:	e422                	sd	s0,8(sp)
 288:	0800                	addi	s0,sp,16
  return current_tid;
}
 28a:	00002517          	auipc	a0,0x2
 28e:	d7652503          	lw	a0,-650(a0) # 2000 <current_tid>
 292:	6422                	ld	s0,8(sp)
 294:	0141                	addi	sp,sp,16
 296:	8082                	ret

0000000000000298 <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
 298:	7139                	addi	sp,sp,-64
 29a:	fc06                	sd	ra,56(sp)
 29c:	f822                	sd	s0,48(sp)
 29e:	f426                	sd	s1,40(sp)
 2a0:	f04a                	sd	s2,32(sp)
 2a2:	ec4e                	sd	s3,24(sp)
 2a4:	e852                	sd	s4,16(sp)
 2a6:	e456                	sd	s5,8(sp)
 2a8:	e05a                	sd	s6,0(sp)
 2aa:	0080                	addi	s0,sp,64
 2ac:	8aaa                	mv	s5,a0
 2ae:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
 2b0:	00004797          	auipc	a5,0x4
 2b4:	7e878793          	addi	a5,a5,2024 # 4a98 <threads+0x2088>
 2b8:	4485                	li	s1,1
 2ba:	6689                	lui	a3,0x2
 2bc:	08868693          	addi	a3,a3,136 # 2088 <buf+0x78>
 2c0:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
 2c2:	4398                	lw	a4,0(a5)
 2c4:	c719                	beqz	a4,2d2 <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
 2c6:	2485                	addiw	s1,s1,1
 2c8:	97b6                	add	a5,a5,a3
 2ca:	fec49ce3          	bne	s1,a2,2c2 <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 2ce:	54fd                	li	s1,-1
 2d0:	a0b9                	j	31e <thread_create+0x86>
  if (tid < 0) {
 2d2:	0604c163          	bltz	s1,334 <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 2d6:	6989                	lui	s3,0x2
 2d8:	08898993          	addi	s3,s3,136 # 2088 <buf+0x78>
 2dc:	03348933          	mul	s2,s1,s3
 2e0:	00890513          	addi	a0,s2,8
 2e4:	00002a17          	auipc	s4,0x2
 2e8:	72ca0a13          	addi	s4,s4,1836 # 2a10 <threads>
 2ec:	07000613          	li	a2,112
 2f0:	4581                	li	a1,0
 2f2:	9552                	add	a0,a0,s4
 2f4:	32a000ef          	jal	61e <memset>
  t->fn = fn;
 2f8:	012a07b3          	add	a5,s4,s2
 2fc:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 300:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 304:	994e                	add	s2,s2,s3
 306:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 308:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 30c:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 310:	00000717          	auipc	a4,0x0
 314:	12070713          	addi	a4,a4,288 # 430 <thread_entry>
 318:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 31a:	4709                	li	a4,2
 31c:	c398                	sw	a4,0(a5)

  return tid;
}
 31e:	8526                	mv	a0,s1
 320:	70e2                	ld	ra,56(sp)
 322:	7442                	ld	s0,48(sp)
 324:	74a2                	ld	s1,40(sp)
 326:	7902                	ld	s2,32(sp)
 328:	69e2                	ld	s3,24(sp)
 32a:	6a42                	ld	s4,16(sp)
 32c:	6aa2                	ld	s5,8(sp)
 32e:	6b02                	ld	s6,0(sp)
 330:	6121                	addi	sp,sp,64
 332:	8082                	ret
    return -1;
 334:	54fd                	li	s1,-1
 336:	b7e5                	j	31e <thread_create+0x86>

0000000000000338 <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 338:	00002817          	auipc	a6,0x2
 33c:	cc882803          	lw	a6,-824(a6) # 2000 <current_tid>
 340:	0018071b          	addiw	a4,a6,1
 344:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 348:	00002897          	auipc	a7,0x2
 34c:	6c888893          	addi	a7,a7,1736 # 2a10 <threads>
 350:	6609                	lui	a2,0x2
 352:	08860613          	addi	a2,a2,136 # 2088 <buf+0x78>
 356:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 358:	41f7569b          	sraiw	a3,a4,0x1f
 35c:	01d6d69b          	srliw	a3,a3,0x1d
 360:	00e687bb          	addw	a5,a3,a4
 364:	8b9d                	andi	a5,a5,7
 366:	9f95                	subw	a5,a5,a3
 368:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 36c:	02c586b3          	mul	a3,a1,a2
 370:	96c6                	add	a3,a3,a7
 372:	4294                	lw	a3,0(a3)
 374:	00a68663          	beq	a3,a0,380 <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 378:	2705                	addiw	a4,a4,1
 37a:	fc671fe3          	bne	a4,t1,358 <thread_yield+0x20>
 37e:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 380:	0605ce63          	bltz	a1,3fc <thread_yield+0xc4>
{
 384:	1141                	addi	sp,sp,-16
 386:	e406                	sd	ra,8(sp)
 388:	e022                	sd	s0,0(sp)
 38a:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 38c:	6709                	lui	a4,0x2
 38e:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 392:	02e80733          	mul	a4,a6,a4
 396:	00002697          	auipc	a3,0x2
 39a:	67a68693          	addi	a3,a3,1658 # 2a10 <threads>
 39e:	9736                	add	a4,a4,a3
 3a0:	4314                	lw	a3,0(a4)
 3a2:	4705                	li	a4,1
 3a4:	02e68f63          	beq	a3,a4,3e2 <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 3a8:	00002517          	auipc	a0,0x2
 3ac:	66850513          	addi	a0,a0,1640 # 2a10 <threads>
 3b0:	6709                	lui	a4,0x2
 3b2:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 3b6:	02e585b3          	mul	a1,a1,a4
 3ba:	00b506b3          	add	a3,a0,a1
 3be:	4605                	li	a2,1
 3c0:	c290                	sw	a2,0(a3)
  current_tid = next;
 3c2:	00002697          	auipc	a3,0x2
 3c6:	c2f6af23          	sw	a5,-962(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 3ca:	05a1                	addi	a1,a1,8
 3cc:	02e80833          	mul	a6,a6,a4
 3d0:	0821                	addi	a6,a6,8
 3d2:	95aa                	add	a1,a1,a0
 3d4:	9542                	add	a0,a0,a6
 3d6:	15c000ef          	jal	532 <thread_switch>
}
 3da:	60a2                	ld	ra,8(sp)
 3dc:	6402                	ld	s0,0(sp)
 3de:	0141                	addi	sp,sp,16
 3e0:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 3e2:	6709                	lui	a4,0x2
 3e4:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 3e8:	02e80733          	mul	a4,a6,a4
 3ec:	00002697          	auipc	a3,0x2
 3f0:	62468693          	addi	a3,a3,1572 # 2a10 <threads>
 3f4:	9736                	add	a4,a4,a3
 3f6:	4689                	li	a3,2
 3f8:	c314                	sw	a3,0(a4)
 3fa:	b77d                	j	3a8 <thread_yield+0x70>
 3fc:	8082                	ret

00000000000003fe <thread_exit>:

void
thread_exit(void)
{
 3fe:	1141                	addi	sp,sp,-16
 400:	e406                	sd	ra,8(sp)
 402:	e022                	sd	s0,0(sp)
 404:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 406:	00002717          	auipc	a4,0x2
 40a:	bfa72703          	lw	a4,-1030(a4) # 2000 <current_tid>
 40e:	6789                	lui	a5,0x2
 410:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 414:	02f70733          	mul	a4,a4,a5
 418:	00002797          	auipc	a5,0x2
 41c:	5f878793          	addi	a5,a5,1528 # 2a10 <threads>
 420:	97ba                	add	a5,a5,a4
 422:	470d                	li	a4,3
 424:	c398                	sw	a4,0(a5)
  thread_yield();
 426:	f13ff0ef          	jal	338 <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 42a:	4501                	li	a0,0
 42c:	404000ef          	jal	830 <exit>

0000000000000430 <thread_entry>:
{
 430:	1141                	addi	sp,sp,-16
 432:	e406                	sd	ra,8(sp)
 434:	e022                	sd	s0,0(sp)
 436:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 438:	00002717          	auipc	a4,0x2
 43c:	bc872703          	lw	a4,-1080(a4) # 2000 <current_tid>
  t->fn(t->arg);
 440:	6789                	lui	a5,0x2
 442:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 446:	02f70733          	mul	a4,a4,a5
 44a:	00002797          	auipc	a5,0x2
 44e:	5c678793          	addi	a5,a5,1478 # 2a10 <threads>
 452:	97ba                	add	a5,a5,a4
 454:	7fb8                	ld	a4,120(a5)
 456:	63c8                	ld	a0,128(a5)
 458:	9702                	jalr	a4
  thread_exit();
 45a:	fa5ff0ef          	jal	3fe <thread_exit>

000000000000045e <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 45e:	479d                	li	a5,7
 460:	08a7e363          	bltu	a5,a0,4e6 <thread_join+0x88>
{
 464:	7179                	addi	sp,sp,-48
 466:	f406                	sd	ra,40(sp)
 468:	f022                	sd	s0,32(sp)
 46a:	e44e                	sd	s3,8(sp)
 46c:	1800                	addi	s0,sp,48
 46e:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 470:	00002797          	auipc	a5,0x2
 474:	b907a783          	lw	a5,-1136(a5) # 2000 <current_tid>
 478:	06a78963          	beq	a5,a0,4ea <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 47c:	6789                	lui	a5,0x2
 47e:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 482:	02f507b3          	mul	a5,a0,a5
 486:	00002717          	auipc	a4,0x2
 48a:	58a70713          	addi	a4,a4,1418 # 2a10 <threads>
 48e:	97ba                	add	a5,a5,a4
 490:	439c                	lw	a5,0(a5)
 492:	cfb1                	beqz	a5,4ee <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 494:	470d                	li	a4,3
 496:	02e78663          	beq	a5,a4,4c2 <thread_join+0x64>
 49a:	ec26                	sd	s1,24(sp)
 49c:	e84a                	sd	s2,16(sp)
 49e:	6789                	lui	a5,0x2
 4a0:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 4a4:	02f507b3          	mul	a5,a0,a5
 4a8:	00002497          	auipc	s1,0x2
 4ac:	56848493          	addi	s1,s1,1384 # 2a10 <threads>
 4b0:	94be                	add	s1,s1,a5
 4b2:	490d                	li	s2,3
    thread_yield();
 4b4:	e85ff0ef          	jal	338 <thread_yield>
  while (threads[tid].state != T_EXITED) {
 4b8:	409c                	lw	a5,0(s1)
 4ba:	ff279de3          	bne	a5,s2,4b4 <thread_join+0x56>
 4be:	64e2                	ld	s1,24(sp)
 4c0:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 4c2:	6789                	lui	a5,0x2
 4c4:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 4c8:	02f989b3          	mul	s3,s3,a5
 4cc:	00002797          	auipc	a5,0x2
 4d0:	54478793          	addi	a5,a5,1348 # 2a10 <threads>
 4d4:	97ce                	add	a5,a5,s3
 4d6:	0007a023          	sw	zero,0(a5)
  return 0;
 4da:	4501                	li	a0,0
}
 4dc:	70a2                	ld	ra,40(sp)
 4de:	7402                	ld	s0,32(sp)
 4e0:	69a2                	ld	s3,8(sp)
 4e2:	6145                	addi	sp,sp,48
 4e4:	8082                	ret
    return -1;
 4e6:	557d                	li	a0,-1
}
 4e8:	8082                	ret
    return -1;
 4ea:	557d                	li	a0,-1
 4ec:	bfc5                	j	4dc <thread_join+0x7e>
    return -1;
 4ee:	557d                	li	a0,-1
 4f0:	b7f5                	j	4dc <thread_join+0x7e>

00000000000004f2 <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 4f2:	1101                	addi	sp,sp,-32
 4f4:	ec06                	sd	ra,24(sp)
 4f6:	e822                	sd	s0,16(sp)
 4f8:	e426                	sd	s1,8(sp)
 4fa:	e04a                	sd	s2,0(sp)
 4fc:	1000                	addi	s0,sp,32
 4fe:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 500:	4905                	li	s2,1
 502:	a019                	j	508 <mutex_lock+0x16>
    thread_yield();
 504:	e35ff0ef          	jal	338 <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 508:	87ca                	mv	a5,s2
 50a:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 50e:	2781                	sext.w	a5,a5
 510:	fbf5                	bnez	a5,504 <mutex_lock+0x12>
  }
}
 512:	60e2                	ld	ra,24(sp)
 514:	6442                	ld	s0,16(sp)
 516:	64a2                	ld	s1,8(sp)
 518:	6902                	ld	s2,0(sp)
 51a:	6105                	addi	sp,sp,32
 51c:	8082                	ret

000000000000051e <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 51e:	1141                	addi	sp,sp,-16
 520:	e422                	sd	s0,8(sp)
 522:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 524:	0310000f          	fence	rw,w
 528:	00052023          	sw	zero,0(a0)
}
 52c:	6422                	ld	s0,8(sp)
 52e:	0141                	addi	sp,sp,16
 530:	8082                	ret

0000000000000532 <thread_switch>:
 532:	00153023          	sd	ra,0(a0)
 536:	00253423          	sd	sp,8(a0)
 53a:	e900                	sd	s0,16(a0)
 53c:	ed04                	sd	s1,24(a0)
 53e:	03253023          	sd	s2,32(a0)
 542:	03353423          	sd	s3,40(a0)
 546:	03453823          	sd	s4,48(a0)
 54a:	03553c23          	sd	s5,56(a0)
 54e:	05653023          	sd	s6,64(a0)
 552:	05753423          	sd	s7,72(a0)
 556:	05853823          	sd	s8,80(a0)
 55a:	05953c23          	sd	s9,88(a0)
 55e:	07a53023          	sd	s10,96(a0)
 562:	07b53423          	sd	s11,104(a0)
 566:	0005b083          	ld	ra,0(a1)
 56a:	0085b103          	ld	sp,8(a1)
 56e:	6980                	ld	s0,16(a1)
 570:	6d84                	ld	s1,24(a1)
 572:	0205b903          	ld	s2,32(a1)
 576:	0285b983          	ld	s3,40(a1)
 57a:	0305ba03          	ld	s4,48(a1)
 57e:	0385ba83          	ld	s5,56(a1)
 582:	0405bb03          	ld	s6,64(a1)
 586:	0485bb83          	ld	s7,72(a1)
 58a:	0505bc03          	ld	s8,80(a1)
 58e:	0585bc83          	ld	s9,88(a1)
 592:	0605bd03          	ld	s10,96(a1)
 596:	0685bd83          	ld	s11,104(a1)
 59a:	8082                	ret

000000000000059c <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 59c:	1141                	addi	sp,sp,-16
 59e:	e406                	sd	ra,8(sp)
 5a0:	e022                	sd	s0,0(sp)
 5a2:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 5a4:	a87ff0ef          	jal	2a <main>
  exit(r);
 5a8:	288000ef          	jal	830 <exit>

00000000000005ac <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 5ac:	1141                	addi	sp,sp,-16
 5ae:	e422                	sd	s0,8(sp)
 5b0:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 5b2:	87aa                	mv	a5,a0
 5b4:	0585                	addi	a1,a1,1
 5b6:	0785                	addi	a5,a5,1
 5b8:	fff5c703          	lbu	a4,-1(a1)
 5bc:	fee78fa3          	sb	a4,-1(a5)
 5c0:	fb75                	bnez	a4,5b4 <strcpy+0x8>
    ;
  return os;
}
 5c2:	6422                	ld	s0,8(sp)
 5c4:	0141                	addi	sp,sp,16
 5c6:	8082                	ret

00000000000005c8 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 5c8:	1141                	addi	sp,sp,-16
 5ca:	e422                	sd	s0,8(sp)
 5cc:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 5ce:	00054783          	lbu	a5,0(a0)
 5d2:	cb91                	beqz	a5,5e6 <strcmp+0x1e>
 5d4:	0005c703          	lbu	a4,0(a1)
 5d8:	00f71763          	bne	a4,a5,5e6 <strcmp+0x1e>
    p++, q++;
 5dc:	0505                	addi	a0,a0,1
 5de:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 5e0:	00054783          	lbu	a5,0(a0)
 5e4:	fbe5                	bnez	a5,5d4 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 5e6:	0005c503          	lbu	a0,0(a1)
}
 5ea:	40a7853b          	subw	a0,a5,a0
 5ee:	6422                	ld	s0,8(sp)
 5f0:	0141                	addi	sp,sp,16
 5f2:	8082                	ret

00000000000005f4 <strlen>:

uint
strlen(const char *s)
{
 5f4:	1141                	addi	sp,sp,-16
 5f6:	e422                	sd	s0,8(sp)
 5f8:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 5fa:	00054783          	lbu	a5,0(a0)
 5fe:	cf91                	beqz	a5,61a <strlen+0x26>
 600:	0505                	addi	a0,a0,1
 602:	87aa                	mv	a5,a0
 604:	86be                	mv	a3,a5
 606:	0785                	addi	a5,a5,1
 608:	fff7c703          	lbu	a4,-1(a5)
 60c:	ff65                	bnez	a4,604 <strlen+0x10>
 60e:	40a6853b          	subw	a0,a3,a0
 612:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 614:	6422                	ld	s0,8(sp)
 616:	0141                	addi	sp,sp,16
 618:	8082                	ret
  for (n = 0; s[n]; n++)
 61a:	4501                	li	a0,0
 61c:	bfe5                	j	614 <strlen+0x20>

000000000000061e <memset>:

void *
memset(void *dst, int c, uint n)
{
 61e:	1141                	addi	sp,sp,-16
 620:	e422                	sd	s0,8(sp)
 622:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 624:	ca19                	beqz	a2,63a <memset+0x1c>
 626:	87aa                	mv	a5,a0
 628:	1602                	slli	a2,a2,0x20
 62a:	9201                	srli	a2,a2,0x20
 62c:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 630:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 634:	0785                	addi	a5,a5,1
 636:	fee79de3          	bne	a5,a4,630 <memset+0x12>
  }
  return dst;
}
 63a:	6422                	ld	s0,8(sp)
 63c:	0141                	addi	sp,sp,16
 63e:	8082                	ret

0000000000000640 <strchr>:

char *
strchr(const char *s, char c)
{
 640:	1141                	addi	sp,sp,-16
 642:	e422                	sd	s0,8(sp)
 644:	0800                	addi	s0,sp,16
  for (; *s; s++)
 646:	00054783          	lbu	a5,0(a0)
 64a:	cb99                	beqz	a5,660 <strchr+0x20>
    if (*s == c)
 64c:	00f58763          	beq	a1,a5,65a <strchr+0x1a>
  for (; *s; s++)
 650:	0505                	addi	a0,a0,1
 652:	00054783          	lbu	a5,0(a0)
 656:	fbfd                	bnez	a5,64c <strchr+0xc>
      return (char *)s;
  return 0;
 658:	4501                	li	a0,0
}
 65a:	6422                	ld	s0,8(sp)
 65c:	0141                	addi	sp,sp,16
 65e:	8082                	ret
  return 0;
 660:	4501                	li	a0,0
 662:	bfe5                	j	65a <strchr+0x1a>

0000000000000664 <gets>:

char *
gets(char *buf, int max)
{
 664:	711d                	addi	sp,sp,-96
 666:	ec86                	sd	ra,88(sp)
 668:	e8a2                	sd	s0,80(sp)
 66a:	e4a6                	sd	s1,72(sp)
 66c:	e0ca                	sd	s2,64(sp)
 66e:	fc4e                	sd	s3,56(sp)
 670:	f852                	sd	s4,48(sp)
 672:	f456                	sd	s5,40(sp)
 674:	f05a                	sd	s6,32(sp)
 676:	ec5e                	sd	s7,24(sp)
 678:	1080                	addi	s0,sp,96
 67a:	8baa                	mv	s7,a0
 67c:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 67e:	892a                	mv	s2,a0
 680:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 682:	4aa9                	li	s5,10
 684:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 686:	89a6                	mv	s3,s1
 688:	2485                	addiw	s1,s1,1
 68a:	0344d663          	bge	s1,s4,6b6 <gets+0x52>
    cc = read(0, &c, 1);
 68e:	4605                	li	a2,1
 690:	faf40593          	addi	a1,s0,-81
 694:	4501                	li	a0,0
 696:	1b2000ef          	jal	848 <read>
    if (cc < 1)
 69a:	00a05e63          	blez	a0,6b6 <gets+0x52>
    buf[i++] = c;
 69e:	faf44783          	lbu	a5,-81(s0)
 6a2:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 6a6:	01578763          	beq	a5,s5,6b4 <gets+0x50>
 6aa:	0905                	addi	s2,s2,1
 6ac:	fd679de3          	bne	a5,s6,686 <gets+0x22>
    buf[i++] = c;
 6b0:	89a6                	mv	s3,s1
 6b2:	a011                	j	6b6 <gets+0x52>
 6b4:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 6b6:	99de                	add	s3,s3,s7
 6b8:	00098023          	sb	zero,0(s3)
  return buf;
}
 6bc:	855e                	mv	a0,s7
 6be:	60e6                	ld	ra,88(sp)
 6c0:	6446                	ld	s0,80(sp)
 6c2:	64a6                	ld	s1,72(sp)
 6c4:	6906                	ld	s2,64(sp)
 6c6:	79e2                	ld	s3,56(sp)
 6c8:	7a42                	ld	s4,48(sp)
 6ca:	7aa2                	ld	s5,40(sp)
 6cc:	7b02                	ld	s6,32(sp)
 6ce:	6be2                	ld	s7,24(sp)
 6d0:	6125                	addi	sp,sp,96
 6d2:	8082                	ret

00000000000006d4 <stat>:

int
stat(const char *n, struct stat *st)
{
 6d4:	1101                	addi	sp,sp,-32
 6d6:	ec06                	sd	ra,24(sp)
 6d8:	e822                	sd	s0,16(sp)
 6da:	e04a                	sd	s2,0(sp)
 6dc:	1000                	addi	s0,sp,32
 6de:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 6e0:	4581                	li	a1,0
 6e2:	18e000ef          	jal	870 <open>
  if (fd < 0)
 6e6:	02054263          	bltz	a0,70a <stat+0x36>
 6ea:	e426                	sd	s1,8(sp)
 6ec:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 6ee:	85ca                	mv	a1,s2
 6f0:	198000ef          	jal	888 <fstat>
 6f4:	892a                	mv	s2,a0
  close(fd);
 6f6:	8526                	mv	a0,s1
 6f8:	160000ef          	jal	858 <close>
  return r;
 6fc:	64a2                	ld	s1,8(sp)
}
 6fe:	854a                	mv	a0,s2
 700:	60e2                	ld	ra,24(sp)
 702:	6442                	ld	s0,16(sp)
 704:	6902                	ld	s2,0(sp)
 706:	6105                	addi	sp,sp,32
 708:	8082                	ret
    return -1;
 70a:	597d                	li	s2,-1
 70c:	bfcd                	j	6fe <stat+0x2a>

000000000000070e <atoi>:

int
atoi(const char *s)
{
 70e:	1141                	addi	sp,sp,-16
 710:	e422                	sd	s0,8(sp)
 712:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 714:	00054683          	lbu	a3,0(a0)
 718:	fd06879b          	addiw	a5,a3,-48
 71c:	0ff7f793          	zext.b	a5,a5
 720:	4625                	li	a2,9
 722:	02f66863          	bltu	a2,a5,752 <atoi+0x44>
 726:	872a                	mv	a4,a0
  n = 0;
 728:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 72a:	0705                	addi	a4,a4,1
 72c:	0025179b          	slliw	a5,a0,0x2
 730:	9fa9                	addw	a5,a5,a0
 732:	0017979b          	slliw	a5,a5,0x1
 736:	9fb5                	addw	a5,a5,a3
 738:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 73c:	00074683          	lbu	a3,0(a4)
 740:	fd06879b          	addiw	a5,a3,-48
 744:	0ff7f793          	zext.b	a5,a5
 748:	fef671e3          	bgeu	a2,a5,72a <atoi+0x1c>
  return n;
}
 74c:	6422                	ld	s0,8(sp)
 74e:	0141                	addi	sp,sp,16
 750:	8082                	ret
  n = 0;
 752:	4501                	li	a0,0
 754:	bfe5                	j	74c <atoi+0x3e>

0000000000000756 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 756:	1141                	addi	sp,sp,-16
 758:	e422                	sd	s0,8(sp)
 75a:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 75c:	02b57463          	bgeu	a0,a1,784 <memmove+0x2e>
    while (n-- > 0)
 760:	00c05f63          	blez	a2,77e <memmove+0x28>
 764:	1602                	slli	a2,a2,0x20
 766:	9201                	srli	a2,a2,0x20
 768:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 76c:	872a                	mv	a4,a0
      *dst++ = *src++;
 76e:	0585                	addi	a1,a1,1
 770:	0705                	addi	a4,a4,1
 772:	fff5c683          	lbu	a3,-1(a1)
 776:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 77a:	fef71ae3          	bne	a4,a5,76e <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 77e:	6422                	ld	s0,8(sp)
 780:	0141                	addi	sp,sp,16
 782:	8082                	ret
    dst += n;
 784:	00c50733          	add	a4,a0,a2
    src += n;
 788:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 78a:	fec05ae3          	blez	a2,77e <memmove+0x28>
 78e:	fff6079b          	addiw	a5,a2,-1
 792:	1782                	slli	a5,a5,0x20
 794:	9381                	srli	a5,a5,0x20
 796:	fff7c793          	not	a5,a5
 79a:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 79c:	15fd                	addi	a1,a1,-1
 79e:	177d                	addi	a4,a4,-1
 7a0:	0005c683          	lbu	a3,0(a1)
 7a4:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 7a8:	fee79ae3          	bne	a5,a4,79c <memmove+0x46>
 7ac:	bfc9                	j	77e <memmove+0x28>

00000000000007ae <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 7ae:	1141                	addi	sp,sp,-16
 7b0:	e422                	sd	s0,8(sp)
 7b2:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 7b4:	ca05                	beqz	a2,7e4 <memcmp+0x36>
 7b6:	fff6069b          	addiw	a3,a2,-1
 7ba:	1682                	slli	a3,a3,0x20
 7bc:	9281                	srli	a3,a3,0x20
 7be:	0685                	addi	a3,a3,1
 7c0:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 7c2:	00054783          	lbu	a5,0(a0)
 7c6:	0005c703          	lbu	a4,0(a1)
 7ca:	00e79863          	bne	a5,a4,7da <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 7ce:	0505                	addi	a0,a0,1
    p2++;
 7d0:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 7d2:	fed518e3          	bne	a0,a3,7c2 <memcmp+0x14>
  }
  return 0;
 7d6:	4501                	li	a0,0
 7d8:	a019                	j	7de <memcmp+0x30>
      return *p1 - *p2;
 7da:	40e7853b          	subw	a0,a5,a4
}
 7de:	6422                	ld	s0,8(sp)
 7e0:	0141                	addi	sp,sp,16
 7e2:	8082                	ret
  return 0;
 7e4:	4501                	li	a0,0
 7e6:	bfe5                	j	7de <memcmp+0x30>

00000000000007e8 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 7e8:	1141                	addi	sp,sp,-16
 7ea:	e406                	sd	ra,8(sp)
 7ec:	e022                	sd	s0,0(sp)
 7ee:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 7f0:	f67ff0ef          	jal	756 <memmove>
}
 7f4:	60a2                	ld	ra,8(sp)
 7f6:	6402                	ld	s0,0(sp)
 7f8:	0141                	addi	sp,sp,16
 7fa:	8082                	ret

00000000000007fc <sbrk>:

char *
sbrk(int n)
{
 7fc:	1141                	addi	sp,sp,-16
 7fe:	e406                	sd	ra,8(sp)
 800:	e022                	sd	s0,0(sp)
 802:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 804:	4585                	li	a1,1
 806:	0b2000ef          	jal	8b8 <sys_sbrk>
}
 80a:	60a2                	ld	ra,8(sp)
 80c:	6402                	ld	s0,0(sp)
 80e:	0141                	addi	sp,sp,16
 810:	8082                	ret

0000000000000812 <sbrklazy>:

char *
sbrklazy(int n)
{
 812:	1141                	addi	sp,sp,-16
 814:	e406                	sd	ra,8(sp)
 816:	e022                	sd	s0,0(sp)
 818:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 81a:	4589                	li	a1,2
 81c:	09c000ef          	jal	8b8 <sys_sbrk>
}
 820:	60a2                	ld	ra,8(sp)
 822:	6402                	ld	s0,0(sp)
 824:	0141                	addi	sp,sp,16
 826:	8082                	ret

0000000000000828 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 828:	4885                	li	a7,1
 ecall
 82a:	00000073          	ecall
 ret
 82e:	8082                	ret

0000000000000830 <exit>:
.global exit
exit:
 li a7, SYS_exit
 830:	4889                	li	a7,2
 ecall
 832:	00000073          	ecall
 ret
 836:	8082                	ret

0000000000000838 <wait>:
.global wait
wait:
 li a7, SYS_wait
 838:	488d                	li	a7,3
 ecall
 83a:	00000073          	ecall
 ret
 83e:	8082                	ret

0000000000000840 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 840:	4891                	li	a7,4
 ecall
 842:	00000073          	ecall
 ret
 846:	8082                	ret

0000000000000848 <read>:
.global read
read:
 li a7, SYS_read
 848:	4895                	li	a7,5
 ecall
 84a:	00000073          	ecall
 ret
 84e:	8082                	ret

0000000000000850 <write>:
.global write
write:
 li a7, SYS_write
 850:	48c1                	li	a7,16
 ecall
 852:	00000073          	ecall
 ret
 856:	8082                	ret

0000000000000858 <close>:
.global close
close:
 li a7, SYS_close
 858:	48d5                	li	a7,21
 ecall
 85a:	00000073          	ecall
 ret
 85e:	8082                	ret

0000000000000860 <kill>:
.global kill
kill:
 li a7, SYS_kill
 860:	4899                	li	a7,6
 ecall
 862:	00000073          	ecall
 ret
 866:	8082                	ret

0000000000000868 <exec>:
.global exec
exec:
 li a7, SYS_exec
 868:	489d                	li	a7,7
 ecall
 86a:	00000073          	ecall
 ret
 86e:	8082                	ret

0000000000000870 <open>:
.global open
open:
 li a7, SYS_open
 870:	48bd                	li	a7,15
 ecall
 872:	00000073          	ecall
 ret
 876:	8082                	ret

0000000000000878 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 878:	48c5                	li	a7,17
 ecall
 87a:	00000073          	ecall
 ret
 87e:	8082                	ret

0000000000000880 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 880:	48c9                	li	a7,18
 ecall
 882:	00000073          	ecall
 ret
 886:	8082                	ret

0000000000000888 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 888:	48a1                	li	a7,8
 ecall
 88a:	00000073          	ecall
 ret
 88e:	8082                	ret

0000000000000890 <link>:
.global link
link:
 li a7, SYS_link
 890:	48cd                	li	a7,19
 ecall
 892:	00000073          	ecall
 ret
 896:	8082                	ret

0000000000000898 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 898:	48d1                	li	a7,20
 ecall
 89a:	00000073          	ecall
 ret
 89e:	8082                	ret

00000000000008a0 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 8a0:	48a5                	li	a7,9
 ecall
 8a2:	00000073          	ecall
 ret
 8a6:	8082                	ret

00000000000008a8 <dup>:
.global dup
dup:
 li a7, SYS_dup
 8a8:	48a9                	li	a7,10
 ecall
 8aa:	00000073          	ecall
 ret
 8ae:	8082                	ret

00000000000008b0 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 8b0:	48ad                	li	a7,11
 ecall
 8b2:	00000073          	ecall
 ret
 8b6:	8082                	ret

00000000000008b8 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 8b8:	48b1                	li	a7,12
 ecall
 8ba:	00000073          	ecall
 ret
 8be:	8082                	ret

00000000000008c0 <pause>:
.global pause
pause:
 li a7, SYS_pause
 8c0:	48b5                	li	a7,13
 ecall
 8c2:	00000073          	ecall
 ret
 8c6:	8082                	ret

00000000000008c8 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 8c8:	48b9                	li	a7,14
 ecall
 8ca:	00000073          	ecall
 ret
 8ce:	8082                	ret

00000000000008d0 <sync>:
.global sync
sync:
 li a7, SYS_sync
 8d0:	48d9                	li	a7,22
 ecall
 8d2:	00000073          	ecall
 ret
 8d6:	8082                	ret

00000000000008d8 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 8d8:	48e5                	li	a7,25
 ecall
 8da:	00000073          	ecall
 ret
 8de:	8082                	ret

00000000000008e0 <trace>:
.global trace
trace:
 li a7, SYS_trace
 8e0:	48f1                	li	a7,28
 ecall
 8e2:	00000073          	ecall
 ret
 8e6:	8082                	ret

00000000000008e8 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 8e8:	48e9                	li	a7,26
 ecall
 8ea:	00000073          	ecall
 ret
 8ee:	8082                	ret

00000000000008f0 <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 8f0:	48ed                	li	a7,27
 ecall
 8f2:	00000073          	ecall
 ret
 8f6:	8082                	ret

00000000000008f8 <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 8f8:	48dd                	li	a7,23
 ecall
 8fa:	00000073          	ecall
 ret
 8fe:	8082                	ret

0000000000000900 <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 900:	48e1                	li	a7,24
 ecall
 902:	00000073          	ecall
 ret
 906:	8082                	ret

0000000000000908 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 908:	1101                	addi	sp,sp,-32
 90a:	ec06                	sd	ra,24(sp)
 90c:	e822                	sd	s0,16(sp)
 90e:	1000                	addi	s0,sp,32
 910:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 914:	4605                	li	a2,1
 916:	fef40593          	addi	a1,s0,-17
 91a:	f37ff0ef          	jal	850 <write>
}
 91e:	60e2                	ld	ra,24(sp)
 920:	6442                	ld	s0,16(sp)
 922:	6105                	addi	sp,sp,32
 924:	8082                	ret

0000000000000926 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 926:	715d                	addi	sp,sp,-80
 928:	e486                	sd	ra,72(sp)
 92a:	e0a2                	sd	s0,64(sp)
 92c:	f84a                	sd	s2,48(sp)
 92e:	0880                	addi	s0,sp,80
 930:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 932:	c299                	beqz	a3,938 <printint+0x12>
 934:	0805c363          	bltz	a1,9ba <printint+0x94>
  neg = 0;
 938:	4881                	li	a7,0
 93a:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 93e:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 940:	00000517          	auipc	a0,0x0
 944:	6c850513          	addi	a0,a0,1736 # 1008 <digits>
 948:	883e                	mv	a6,a5
 94a:	2785                	addiw	a5,a5,1
 94c:	02c5f733          	remu	a4,a1,a2
 950:	972a                	add	a4,a4,a0
 952:	00074703          	lbu	a4,0(a4)
 956:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 95a:	872e                	mv	a4,a1
 95c:	02c5d5b3          	divu	a1,a1,a2
 960:	0685                	addi	a3,a3,1
 962:	fec773e3          	bgeu	a4,a2,948 <printint+0x22>
  if (neg)
 966:	00088b63          	beqz	a7,97c <printint+0x56>
    buf[i++] = '-';
 96a:	fd078793          	addi	a5,a5,-48
 96e:	97a2                	add	a5,a5,s0
 970:	02d00713          	li	a4,45
 974:	fee78423          	sb	a4,-24(a5)
 978:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 97c:	02f05a63          	blez	a5,9b0 <printint+0x8a>
 980:	fc26                	sd	s1,56(sp)
 982:	f44e                	sd	s3,40(sp)
 984:	fb840713          	addi	a4,s0,-72
 988:	00f704b3          	add	s1,a4,a5
 98c:	fff70993          	addi	s3,a4,-1
 990:	99be                	add	s3,s3,a5
 992:	37fd                	addiw	a5,a5,-1
 994:	1782                	slli	a5,a5,0x20
 996:	9381                	srli	a5,a5,0x20
 998:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 99c:	fff4c583          	lbu	a1,-1(s1)
 9a0:	854a                	mv	a0,s2
 9a2:	f67ff0ef          	jal	908 <putc>
  while (--i >= 0)
 9a6:	14fd                	addi	s1,s1,-1
 9a8:	ff349ae3          	bne	s1,s3,99c <printint+0x76>
 9ac:	74e2                	ld	s1,56(sp)
 9ae:	79a2                	ld	s3,40(sp)
}
 9b0:	60a6                	ld	ra,72(sp)
 9b2:	6406                	ld	s0,64(sp)
 9b4:	7942                	ld	s2,48(sp)
 9b6:	6161                	addi	sp,sp,80
 9b8:	8082                	ret
    x = -xx;
 9ba:	40b005b3          	neg	a1,a1
    neg = 1;
 9be:	4885                	li	a7,1
    x = -xx;
 9c0:	bfad                	j	93a <printint+0x14>

00000000000009c2 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 9c2:	711d                	addi	sp,sp,-96
 9c4:	ec86                	sd	ra,88(sp)
 9c6:	e8a2                	sd	s0,80(sp)
 9c8:	e0ca                	sd	s2,64(sp)
 9ca:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 9cc:	0005c903          	lbu	s2,0(a1)
 9d0:	28090663          	beqz	s2,c5c <vprintf+0x29a>
 9d4:	e4a6                	sd	s1,72(sp)
 9d6:	fc4e                	sd	s3,56(sp)
 9d8:	f852                	sd	s4,48(sp)
 9da:	f456                	sd	s5,40(sp)
 9dc:	f05a                	sd	s6,32(sp)
 9de:	ec5e                	sd	s7,24(sp)
 9e0:	e862                	sd	s8,16(sp)
 9e2:	e466                	sd	s9,8(sp)
 9e4:	8b2a                	mv	s6,a0
 9e6:	8a2e                	mv	s4,a1
 9e8:	8bb2                	mv	s7,a2
  state = 0;
 9ea:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 9ec:	4481                	li	s1,0
 9ee:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 9f0:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 9f4:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 9f8:	06c00c93          	li	s9,108
 9fc:	a005                	j	a1c <vprintf+0x5a>
        putc(fd, c0);
 9fe:	85ca                	mv	a1,s2
 a00:	855a                	mv	a0,s6
 a02:	f07ff0ef          	jal	908 <putc>
 a06:	a019                	j	a0c <vprintf+0x4a>
    } else if (state == '%') {
 a08:	03598263          	beq	s3,s5,a2c <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 a0c:	2485                	addiw	s1,s1,1
 a0e:	8726                	mv	a4,s1
 a10:	009a07b3          	add	a5,s4,s1
 a14:	0007c903          	lbu	s2,0(a5)
 a18:	22090a63          	beqz	s2,c4c <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 a1c:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 a20:	fe0994e3          	bnez	s3,a08 <vprintf+0x46>
      if (c0 == '%') {
 a24:	fd579de3          	bne	a5,s5,9fe <vprintf+0x3c>
        state = '%';
 a28:	89be                	mv	s3,a5
 a2a:	b7cd                	j	a0c <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 a2c:	00ea06b3          	add	a3,s4,a4
 a30:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 a34:	8636                	mv	a2,a3
      if (c1)
 a36:	c681                	beqz	a3,a3e <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 a38:	9752                	add	a4,a4,s4
 a3a:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 a3e:	05878363          	beq	a5,s8,a84 <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 a42:	05978d63          	beq	a5,s9,a9c <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 a46:	07500713          	li	a4,117
 a4a:	0ee78763          	beq	a5,a4,b38 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 a4e:	07800713          	li	a4,120
 a52:	12e78963          	beq	a5,a4,b84 <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 a56:	07000713          	li	a4,112
 a5a:	14e78e63          	beq	a5,a4,bb6 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 a5e:	06300713          	li	a4,99
 a62:	18e78e63          	beq	a5,a4,bfe <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 a66:	07300713          	li	a4,115
 a6a:	1ae78463          	beq	a5,a4,c12 <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 a6e:	02500713          	li	a4,37
 a72:	04e79563          	bne	a5,a4,abc <vprintf+0xfa>
        putc(fd, '%');
 a76:	02500593          	li	a1,37
 a7a:	855a                	mv	a0,s6
 a7c:	e8dff0ef          	jal	908 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 a80:	4981                	li	s3,0
 a82:	b769                	j	a0c <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 a84:	008b8913          	addi	s2,s7,8
 a88:	4685                	li	a3,1
 a8a:	4629                	li	a2,10
 a8c:	000ba583          	lw	a1,0(s7)
 a90:	855a                	mv	a0,s6
 a92:	e95ff0ef          	jal	926 <printint>
 a96:	8bca                	mv	s7,s2
      state = 0;
 a98:	4981                	li	s3,0
 a9a:	bf8d                	j	a0c <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 a9c:	06400793          	li	a5,100
 aa0:	02f68963          	beq	a3,a5,ad2 <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 aa4:	06c00793          	li	a5,108
 aa8:	04f68263          	beq	a3,a5,aec <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 aac:	07500793          	li	a5,117
 ab0:	0af68063          	beq	a3,a5,b50 <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 ab4:	07800793          	li	a5,120
 ab8:	0ef68263          	beq	a3,a5,b9c <vprintf+0x1da>
        putc(fd, '%');
 abc:	02500593          	li	a1,37
 ac0:	855a                	mv	a0,s6
 ac2:	e47ff0ef          	jal	908 <putc>
        putc(fd, c0);
 ac6:	85ca                	mv	a1,s2
 ac8:	855a                	mv	a0,s6
 aca:	e3fff0ef          	jal	908 <putc>
      state = 0;
 ace:	4981                	li	s3,0
 ad0:	bf35                	j	a0c <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 ad2:	008b8913          	addi	s2,s7,8
 ad6:	4685                	li	a3,1
 ad8:	4629                	li	a2,10
 ada:	000bb583          	ld	a1,0(s7)
 ade:	855a                	mv	a0,s6
 ae0:	e47ff0ef          	jal	926 <printint>
        i += 1;
 ae4:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 ae6:	8bca                	mv	s7,s2
      state = 0;
 ae8:	4981                	li	s3,0
        i += 1;
 aea:	b70d                	j	a0c <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 aec:	06400793          	li	a5,100
 af0:	02f60763          	beq	a2,a5,b1e <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 af4:	07500793          	li	a5,117
 af8:	06f60963          	beq	a2,a5,b6a <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 afc:	07800793          	li	a5,120
 b00:	faf61ee3          	bne	a2,a5,abc <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 b04:	008b8913          	addi	s2,s7,8
 b08:	4681                	li	a3,0
 b0a:	4641                	li	a2,16
 b0c:	000bb583          	ld	a1,0(s7)
 b10:	855a                	mv	a0,s6
 b12:	e15ff0ef          	jal	926 <printint>
        i += 2;
 b16:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 b18:	8bca                	mv	s7,s2
      state = 0;
 b1a:	4981                	li	s3,0
        i += 2;
 b1c:	bdc5                	j	a0c <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 b1e:	008b8913          	addi	s2,s7,8
 b22:	4685                	li	a3,1
 b24:	4629                	li	a2,10
 b26:	000bb583          	ld	a1,0(s7)
 b2a:	855a                	mv	a0,s6
 b2c:	dfbff0ef          	jal	926 <printint>
        i += 2;
 b30:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 b32:	8bca                	mv	s7,s2
      state = 0;
 b34:	4981                	li	s3,0
        i += 2;
 b36:	bdd9                	j	a0c <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 b38:	008b8913          	addi	s2,s7,8
 b3c:	4681                	li	a3,0
 b3e:	4629                	li	a2,10
 b40:	000be583          	lwu	a1,0(s7)
 b44:	855a                	mv	a0,s6
 b46:	de1ff0ef          	jal	926 <printint>
 b4a:	8bca                	mv	s7,s2
      state = 0;
 b4c:	4981                	li	s3,0
 b4e:	bd7d                	j	a0c <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 b50:	008b8913          	addi	s2,s7,8
 b54:	4681                	li	a3,0
 b56:	4629                	li	a2,10
 b58:	000bb583          	ld	a1,0(s7)
 b5c:	855a                	mv	a0,s6
 b5e:	dc9ff0ef          	jal	926 <printint>
        i += 1;
 b62:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 b64:	8bca                	mv	s7,s2
      state = 0;
 b66:	4981                	li	s3,0
        i += 1;
 b68:	b555                	j	a0c <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 b6a:	008b8913          	addi	s2,s7,8
 b6e:	4681                	li	a3,0
 b70:	4629                	li	a2,10
 b72:	000bb583          	ld	a1,0(s7)
 b76:	855a                	mv	a0,s6
 b78:	dafff0ef          	jal	926 <printint>
        i += 2;
 b7c:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 b7e:	8bca                	mv	s7,s2
      state = 0;
 b80:	4981                	li	s3,0
        i += 2;
 b82:	b569                	j	a0c <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 b84:	008b8913          	addi	s2,s7,8
 b88:	4681                	li	a3,0
 b8a:	4641                	li	a2,16
 b8c:	000be583          	lwu	a1,0(s7)
 b90:	855a                	mv	a0,s6
 b92:	d95ff0ef          	jal	926 <printint>
 b96:	8bca                	mv	s7,s2
      state = 0;
 b98:	4981                	li	s3,0
 b9a:	bd8d                	j	a0c <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 b9c:	008b8913          	addi	s2,s7,8
 ba0:	4681                	li	a3,0
 ba2:	4641                	li	a2,16
 ba4:	000bb583          	ld	a1,0(s7)
 ba8:	855a                	mv	a0,s6
 baa:	d7dff0ef          	jal	926 <printint>
        i += 1;
 bae:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 bb0:	8bca                	mv	s7,s2
      state = 0;
 bb2:	4981                	li	s3,0
        i += 1;
 bb4:	bda1                	j	a0c <vprintf+0x4a>
 bb6:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 bb8:	008b8d13          	addi	s10,s7,8
 bbc:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 bc0:	03000593          	li	a1,48
 bc4:	855a                	mv	a0,s6
 bc6:	d43ff0ef          	jal	908 <putc>
  putc(fd, 'x');
 bca:	07800593          	li	a1,120
 bce:	855a                	mv	a0,s6
 bd0:	d39ff0ef          	jal	908 <putc>
 bd4:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 bd6:	00000b97          	auipc	s7,0x0
 bda:	432b8b93          	addi	s7,s7,1074 # 1008 <digits>
 bde:	03c9d793          	srli	a5,s3,0x3c
 be2:	97de                	add	a5,a5,s7
 be4:	0007c583          	lbu	a1,0(a5)
 be8:	855a                	mv	a0,s6
 bea:	d1fff0ef          	jal	908 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 bee:	0992                	slli	s3,s3,0x4
 bf0:	397d                	addiw	s2,s2,-1
 bf2:	fe0916e3          	bnez	s2,bde <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 bf6:	8bea                	mv	s7,s10
      state = 0;
 bf8:	4981                	li	s3,0
 bfa:	6d02                	ld	s10,0(sp)
 bfc:	bd01                	j	a0c <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 bfe:	008b8913          	addi	s2,s7,8
 c02:	000bc583          	lbu	a1,0(s7)
 c06:	855a                	mv	a0,s6
 c08:	d01ff0ef          	jal	908 <putc>
 c0c:	8bca                	mv	s7,s2
      state = 0;
 c0e:	4981                	li	s3,0
 c10:	bbf5                	j	a0c <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 c12:	008b8993          	addi	s3,s7,8
 c16:	000bb903          	ld	s2,0(s7)
 c1a:	00090f63          	beqz	s2,c38 <vprintf+0x276>
        for (; *s; s++)
 c1e:	00094583          	lbu	a1,0(s2)
 c22:	c195                	beqz	a1,c46 <vprintf+0x284>
          putc(fd, *s);
 c24:	855a                	mv	a0,s6
 c26:	ce3ff0ef          	jal	908 <putc>
        for (; *s; s++)
 c2a:	0905                	addi	s2,s2,1
 c2c:	00094583          	lbu	a1,0(s2)
 c30:	f9f5                	bnez	a1,c24 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 c32:	8bce                	mv	s7,s3
      state = 0;
 c34:	4981                	li	s3,0
 c36:	bbd9                	j	a0c <vprintf+0x4a>
          s = "(null)";
 c38:	00000917          	auipc	s2,0x0
 c3c:	3c890913          	addi	s2,s2,968 # 1000 <malloc+0x2bc>
        for (; *s; s++)
 c40:	02800593          	li	a1,40
 c44:	b7c5                	j	c24 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 c46:	8bce                	mv	s7,s3
      state = 0;
 c48:	4981                	li	s3,0
 c4a:	b3c9                	j	a0c <vprintf+0x4a>
 c4c:	64a6                	ld	s1,72(sp)
 c4e:	79e2                	ld	s3,56(sp)
 c50:	7a42                	ld	s4,48(sp)
 c52:	7aa2                	ld	s5,40(sp)
 c54:	7b02                	ld	s6,32(sp)
 c56:	6be2                	ld	s7,24(sp)
 c58:	6c42                	ld	s8,16(sp)
 c5a:	6ca2                	ld	s9,8(sp)
    }
  }
}
 c5c:	60e6                	ld	ra,88(sp)
 c5e:	6446                	ld	s0,80(sp)
 c60:	6906                	ld	s2,64(sp)
 c62:	6125                	addi	sp,sp,96
 c64:	8082                	ret

0000000000000c66 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 c66:	715d                	addi	sp,sp,-80
 c68:	ec06                	sd	ra,24(sp)
 c6a:	e822                	sd	s0,16(sp)
 c6c:	1000                	addi	s0,sp,32
 c6e:	e010                	sd	a2,0(s0)
 c70:	e414                	sd	a3,8(s0)
 c72:	e818                	sd	a4,16(s0)
 c74:	ec1c                	sd	a5,24(s0)
 c76:	03043023          	sd	a6,32(s0)
 c7a:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 c7e:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 c82:	8622                	mv	a2,s0
 c84:	d3fff0ef          	jal	9c2 <vprintf>
}
 c88:	60e2                	ld	ra,24(sp)
 c8a:	6442                	ld	s0,16(sp)
 c8c:	6161                	addi	sp,sp,80
 c8e:	8082                	ret

0000000000000c90 <printf>:

void
printf(const char *fmt, ...)
{
 c90:	711d                	addi	sp,sp,-96
 c92:	ec06                	sd	ra,24(sp)
 c94:	e822                	sd	s0,16(sp)
 c96:	1000                	addi	s0,sp,32
 c98:	e40c                	sd	a1,8(s0)
 c9a:	e810                	sd	a2,16(s0)
 c9c:	ec14                	sd	a3,24(s0)
 c9e:	f018                	sd	a4,32(s0)
 ca0:	f41c                	sd	a5,40(s0)
 ca2:	03043823          	sd	a6,48(s0)
 ca6:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 caa:	00840613          	addi	a2,s0,8
 cae:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 cb2:	85aa                	mv	a1,a0
 cb4:	4505                	li	a0,1
 cb6:	d0dff0ef          	jal	9c2 <vprintf>
}
 cba:	60e2                	ld	ra,24(sp)
 cbc:	6442                	ld	s0,16(sp)
 cbe:	6125                	addi	sp,sp,96
 cc0:	8082                	ret

0000000000000cc2 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 cc2:	1141                	addi	sp,sp,-16
 cc4:	e422                	sd	s0,8(sp)
 cc6:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 cc8:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 ccc:	00001797          	auipc	a5,0x1
 cd0:	33c7b783          	ld	a5,828(a5) # 2008 <freep>
 cd4:	a02d                	j	cfe <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 cd6:	4618                	lw	a4,8(a2)
 cd8:	9f2d                	addw	a4,a4,a1
 cda:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 cde:	6398                	ld	a4,0(a5)
 ce0:	6310                	ld	a2,0(a4)
 ce2:	a83d                	j	d20 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 ce4:	ff852703          	lw	a4,-8(a0)
 ce8:	9f31                	addw	a4,a4,a2
 cea:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 cec:	ff053683          	ld	a3,-16(a0)
 cf0:	a091                	j	d34 <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 cf2:	6398                	ld	a4,0(a5)
 cf4:	00e7e463          	bltu	a5,a4,cfc <free+0x3a>
 cf8:	00e6ea63          	bltu	a3,a4,d0c <free+0x4a>
{
 cfc:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 cfe:	fed7fae3          	bgeu	a5,a3,cf2 <free+0x30>
 d02:	6398                	ld	a4,0(a5)
 d04:	00e6e463          	bltu	a3,a4,d0c <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 d08:	fee7eae3          	bltu	a5,a4,cfc <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 d0c:	ff852583          	lw	a1,-8(a0)
 d10:	6390                	ld	a2,0(a5)
 d12:	02059813          	slli	a6,a1,0x20
 d16:	01c85713          	srli	a4,a6,0x1c
 d1a:	9736                	add	a4,a4,a3
 d1c:	fae60de3          	beq	a2,a4,cd6 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 d20:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 d24:	4790                	lw	a2,8(a5)
 d26:	02061593          	slli	a1,a2,0x20
 d2a:	01c5d713          	srli	a4,a1,0x1c
 d2e:	973e                	add	a4,a4,a5
 d30:	fae68ae3          	beq	a3,a4,ce4 <free+0x22>
    p->s.ptr = bp->s.ptr;
 d34:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 d36:	00001717          	auipc	a4,0x1
 d3a:	2cf73923          	sd	a5,722(a4) # 2008 <freep>
}
 d3e:	6422                	ld	s0,8(sp)
 d40:	0141                	addi	sp,sp,16
 d42:	8082                	ret

0000000000000d44 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 d44:	7139                	addi	sp,sp,-64
 d46:	fc06                	sd	ra,56(sp)
 d48:	f822                	sd	s0,48(sp)
 d4a:	f426                	sd	s1,40(sp)
 d4c:	ec4e                	sd	s3,24(sp)
 d4e:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 d50:	02051493          	slli	s1,a0,0x20
 d54:	9081                	srli	s1,s1,0x20
 d56:	04bd                	addi	s1,s1,15
 d58:	8091                	srli	s1,s1,0x4
 d5a:	0014899b          	addiw	s3,s1,1
 d5e:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 d60:	00001517          	auipc	a0,0x1
 d64:	2a853503          	ld	a0,680(a0) # 2008 <freep>
 d68:	c915                	beqz	a0,d9c <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 d6a:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 d6c:	4798                	lw	a4,8(a5)
 d6e:	08977a63          	bgeu	a4,s1,e02 <malloc+0xbe>
 d72:	f04a                	sd	s2,32(sp)
 d74:	e852                	sd	s4,16(sp)
 d76:	e456                	sd	s5,8(sp)
 d78:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 d7a:	8a4e                	mv	s4,s3
 d7c:	0009871b          	sext.w	a4,s3
 d80:	6685                	lui	a3,0x1
 d82:	00d77363          	bgeu	a4,a3,d88 <malloc+0x44>
 d86:	6a05                	lui	s4,0x1
 d88:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 d8c:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 d90:	00001917          	auipc	s2,0x1
 d94:	27890913          	addi	s2,s2,632 # 2008 <freep>
  if (p == SBRK_ERROR)
 d98:	5afd                	li	s5,-1
 d9a:	a081                	j	dda <malloc+0x96>
 d9c:	f04a                	sd	s2,32(sp)
 d9e:	e852                	sd	s4,16(sp)
 da0:	e456                	sd	s5,8(sp)
 da2:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 da4:	00012797          	auipc	a5,0x12
 da8:	0ac78793          	addi	a5,a5,172 # 12e50 <base>
 dac:	00001717          	auipc	a4,0x1
 db0:	24f73e23          	sd	a5,604(a4) # 2008 <freep>
 db4:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 db6:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 dba:	b7c1                	j	d7a <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 dbc:	6398                	ld	a4,0(a5)
 dbe:	e118                	sd	a4,0(a0)
 dc0:	a8a9                	j	e1a <malloc+0xd6>
  hp->s.size = nu;
 dc2:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 dc6:	0541                	addi	a0,a0,16
 dc8:	efbff0ef          	jal	cc2 <free>
  return freep;
 dcc:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 dd0:	c12d                	beqz	a0,e32 <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 dd2:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 dd4:	4798                	lw	a4,8(a5)
 dd6:	02977263          	bgeu	a4,s1,dfa <malloc+0xb6>
    if (p == freep)
 dda:	00093703          	ld	a4,0(s2)
 dde:	853e                	mv	a0,a5
 de0:	fef719e3          	bne	a4,a5,dd2 <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 de4:	8552                	mv	a0,s4
 de6:	a17ff0ef          	jal	7fc <sbrk>
  if (p == SBRK_ERROR)
 dea:	fd551ce3          	bne	a0,s5,dc2 <malloc+0x7e>
        return 0;
 dee:	4501                	li	a0,0
 df0:	7902                	ld	s2,32(sp)
 df2:	6a42                	ld	s4,16(sp)
 df4:	6aa2                	ld	s5,8(sp)
 df6:	6b02                	ld	s6,0(sp)
 df8:	a03d                	j	e26 <malloc+0xe2>
 dfa:	7902                	ld	s2,32(sp)
 dfc:	6a42                	ld	s4,16(sp)
 dfe:	6aa2                	ld	s5,8(sp)
 e00:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 e02:	fae48de3          	beq	s1,a4,dbc <malloc+0x78>
        p->s.size -= nunits;
 e06:	4137073b          	subw	a4,a4,s3
 e0a:	c798                	sw	a4,8(a5)
        p += p->s.size;
 e0c:	02071693          	slli	a3,a4,0x20
 e10:	01c6d713          	srli	a4,a3,0x1c
 e14:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 e16:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 e1a:	00001717          	auipc	a4,0x1
 e1e:	1ea73723          	sd	a0,494(a4) # 2008 <freep>
      return (void *)(p + 1);
 e22:	01078513          	addi	a0,a5,16
  }
}
 e26:	70e2                	ld	ra,56(sp)
 e28:	7442                	ld	s0,48(sp)
 e2a:	74a2                	ld	s1,40(sp)
 e2c:	69e2                	ld	s3,24(sp)
 e2e:	6121                	addi	sp,sp,64
 e30:	8082                	ret
 e32:	7902                	ld	s2,32(sp)
 e34:	6a42                	ld	s4,16(sp)
 e36:	6aa2                	ld	s5,8(sp)
 e38:	6b02                	ld	s6,0(sp)
 e3a:	b7f5                	j	e26 <malloc+0xe2>
