
user/_forphan:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:

char buf[BUFSZ];

int
main(int argc, char **argv)
{
   0:	7139                	addi	sp,sp,-64
   2:	fc06                	sd	ra,56(sp)
   4:	f822                	sd	s0,48(sp)
   6:	f426                	sd	s1,40(sp)
   8:	0080                	addi	s0,sp,64
  int fd = 0;
  char *s = argv[0];
   a:	6184                	ld	s1,0(a1)
  struct stat st;
  char *ff = "file0";

  if ((fd = open(ff, O_CREATE | O_WRONLY)) < 0) {
   c:	20100593          	li	a1,513
  10:	00001517          	auipc	a0,0x1
  14:	cd050513          	addi	a0,a0,-816 # ce0 <malloc+0x106>
  18:	6ee000ef          	jal	706 <open>
  1c:	04054463          	bltz	a0,64 <main+0x64>
    printf("%s: open failed\n", s);
    exit(1);
  }
  if (fstat(fd, &st) < 0) {
  20:	fc840593          	addi	a1,s0,-56
  24:	6fa000ef          	jal	71e <fstat>
  28:	04054863          	bltz	a0,78 <main+0x78>
    fprintf(2, "%s: cannot stat %s\n", s, "ff");
    exit(1);
  }
  if (unlink(ff) < 0) {
  2c:	00001517          	auipc	a0,0x1
  30:	cb450513          	addi	a0,a0,-844 # ce0 <malloc+0x106>
  34:	6e2000ef          	jal	716 <unlink>
  38:	04054f63          	bltz	a0,96 <main+0x96>
    printf("%s: unlink failed\n", s);
    exit(1);
  }
  if (open(ff, O_RDONLY) != -1) {
  3c:	4581                	li	a1,0
  3e:	00001517          	auipc	a0,0x1
  42:	ca250513          	addi	a0,a0,-862 # ce0 <malloc+0x106>
  46:	6c0000ef          	jal	706 <open>
  4a:	57fd                	li	a5,-1
  4c:	04f50f63          	beq	a0,a5,aa <main+0xaa>
    printf("%s: open successed\n", s);
  50:	85a6                	mv	a1,s1
  52:	00001517          	auipc	a0,0x1
  56:	cee50513          	addi	a0,a0,-786 # d40 <malloc+0x166>
  5a:	2cd000ef          	jal	b26 <printf>
    exit(1);
  5e:	4505                	li	a0,1
  60:	666000ef          	jal	6c6 <exit>
    printf("%s: open failed\n", s);
  64:	85a6                	mv	a1,s1
  66:	00001517          	auipc	a0,0x1
  6a:	c8a50513          	addi	a0,a0,-886 # cf0 <malloc+0x116>
  6e:	2b9000ef          	jal	b26 <printf>
    exit(1);
  72:	4505                	li	a0,1
  74:	652000ef          	jal	6c6 <exit>
    fprintf(2, "%s: cannot stat %s\n", s, "ff");
  78:	00001697          	auipc	a3,0x1
  7c:	c9068693          	addi	a3,a3,-880 # d08 <malloc+0x12e>
  80:	8626                	mv	a2,s1
  82:	00001597          	auipc	a1,0x1
  86:	c8e58593          	addi	a1,a1,-882 # d10 <malloc+0x136>
  8a:	4509                	li	a0,2
  8c:	271000ef          	jal	afc <fprintf>
    exit(1);
  90:	4505                	li	a0,1
  92:	634000ef          	jal	6c6 <exit>
    printf("%s: unlink failed\n", s);
  96:	85a6                	mv	a1,s1
  98:	00001517          	auipc	a0,0x1
  9c:	c9050513          	addi	a0,a0,-880 # d28 <malloc+0x14e>
  a0:	287000ef          	jal	b26 <printf>
    exit(1);
  a4:	4505                	li	a0,1
  a6:	620000ef          	jal	6c6 <exit>
  }
  printf("wait for kill and reclaim %d\n", st.ino);
  aa:	fcc42583          	lw	a1,-52(s0)
  ae:	00001517          	auipc	a0,0x1
  b2:	caa50513          	addi	a0,a0,-854 # d58 <malloc+0x17e>
  b6:	271000ef          	jal	b26 <printf>
  // sit around until killed
  for (;;)
    pause(1000);
  ba:	3e800513          	li	a0,1000
  be:	698000ef          	jal	756 <pause>
  for (;;)
  c2:	bfe5                	j	ba <main+0xba>

00000000000000c4 <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
  c4:	1141                	addi	sp,sp,-16
  c6:	e422                	sd	s0,8(sp)
  c8:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
  ca:	00004797          	auipc	a5,0x4
  ce:	1c07a323          	sw	zero,454(a5) # 4290 <threads+0x2088>
  d2:	00006797          	auipc	a5,0x6
  d6:	2407a323          	sw	zero,582(a5) # 6318 <threads+0x4110>
  da:	00008797          	auipc	a5,0x8
  de:	2c07a323          	sw	zero,710(a5) # 83a0 <threads+0x6198>
  e2:	0000a797          	auipc	a5,0xa
  e6:	3407a323          	sw	zero,838(a5) # a428 <threads+0x8220>
  ea:	0000c797          	auipc	a5,0xc
  ee:	3c07a323          	sw	zero,966(a5) # c4b0 <threads+0xa2a8>
  f2:	0000e797          	auipc	a5,0xe
  f6:	4407a323          	sw	zero,1094(a5) # e538 <threads+0xc330>
  fa:	00010797          	auipc	a5,0x10
  fe:	4c07a323          	sw	zero,1222(a5) # 105c0 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
 102:	4785                	li	a5,1
 104:	00002717          	auipc	a4,0x2
 108:	10f72223          	sw	a5,260(a4) # 2208 <threads>
  current_tid = 0;
 10c:	00002797          	auipc	a5,0x2
 110:	ee07aa23          	sw	zero,-268(a5) # 2000 <current_tid>
}
 114:	6422                	ld	s0,8(sp)
 116:	0141                	addi	sp,sp,16
 118:	8082                	ret

000000000000011a <thread_self>:

int
thread_self(void)
{
 11a:	1141                	addi	sp,sp,-16
 11c:	e422                	sd	s0,8(sp)
 11e:	0800                	addi	s0,sp,16
  return current_tid;
}
 120:	00002517          	auipc	a0,0x2
 124:	ee052503          	lw	a0,-288(a0) # 2000 <current_tid>
 128:	6422                	ld	s0,8(sp)
 12a:	0141                	addi	sp,sp,16
 12c:	8082                	ret

000000000000012e <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
 12e:	7139                	addi	sp,sp,-64
 130:	fc06                	sd	ra,56(sp)
 132:	f822                	sd	s0,48(sp)
 134:	f426                	sd	s1,40(sp)
 136:	f04a                	sd	s2,32(sp)
 138:	ec4e                	sd	s3,24(sp)
 13a:	e852                	sd	s4,16(sp)
 13c:	e456                	sd	s5,8(sp)
 13e:	e05a                	sd	s6,0(sp)
 140:	0080                	addi	s0,sp,64
 142:	8aaa                	mv	s5,a0
 144:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
 146:	00004797          	auipc	a5,0x4
 14a:	14a78793          	addi	a5,a5,330 # 4290 <threads+0x2088>
 14e:	4485                	li	s1,1
 150:	6689                	lui	a3,0x2
 152:	08868693          	addi	a3,a3,136 # 2088 <buf+0x78>
 156:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
 158:	4398                	lw	a4,0(a5)
 15a:	c719                	beqz	a4,168 <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
 15c:	2485                	addiw	s1,s1,1
 15e:	97b6                	add	a5,a5,a3
 160:	fec49ce3          	bne	s1,a2,158 <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 164:	54fd                	li	s1,-1
 166:	a0b9                	j	1b4 <thread_create+0x86>
  if (tid < 0) {
 168:	0604c163          	bltz	s1,1ca <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 16c:	6989                	lui	s3,0x2
 16e:	08898993          	addi	s3,s3,136 # 2088 <buf+0x78>
 172:	03348933          	mul	s2,s1,s3
 176:	00890513          	addi	a0,s2,8
 17a:	00002a17          	auipc	s4,0x2
 17e:	08ea0a13          	addi	s4,s4,142 # 2208 <threads>
 182:	07000613          	li	a2,112
 186:	4581                	li	a1,0
 188:	9552                	add	a0,a0,s4
 18a:	32a000ef          	jal	4b4 <memset>
  t->fn = fn;
 18e:	012a07b3          	add	a5,s4,s2
 192:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 196:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 19a:	994e                	add	s2,s2,s3
 19c:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 19e:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 1a2:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 1a6:	00000717          	auipc	a4,0x0
 1aa:	12070713          	addi	a4,a4,288 # 2c6 <thread_entry>
 1ae:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 1b0:	4709                	li	a4,2
 1b2:	c398                	sw	a4,0(a5)

  return tid;
}
 1b4:	8526                	mv	a0,s1
 1b6:	70e2                	ld	ra,56(sp)
 1b8:	7442                	ld	s0,48(sp)
 1ba:	74a2                	ld	s1,40(sp)
 1bc:	7902                	ld	s2,32(sp)
 1be:	69e2                	ld	s3,24(sp)
 1c0:	6a42                	ld	s4,16(sp)
 1c2:	6aa2                	ld	s5,8(sp)
 1c4:	6b02                	ld	s6,0(sp)
 1c6:	6121                	addi	sp,sp,64
 1c8:	8082                	ret
    return -1;
 1ca:	54fd                	li	s1,-1
 1cc:	b7e5                	j	1b4 <thread_create+0x86>

00000000000001ce <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 1ce:	00002817          	auipc	a6,0x2
 1d2:	e3282803          	lw	a6,-462(a6) # 2000 <current_tid>
 1d6:	0018071b          	addiw	a4,a6,1
 1da:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 1de:	00002897          	auipc	a7,0x2
 1e2:	02a88893          	addi	a7,a7,42 # 2208 <threads>
 1e6:	6609                	lui	a2,0x2
 1e8:	08860613          	addi	a2,a2,136 # 2088 <buf+0x78>
 1ec:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 1ee:	41f7569b          	sraiw	a3,a4,0x1f
 1f2:	01d6d69b          	srliw	a3,a3,0x1d
 1f6:	00e687bb          	addw	a5,a3,a4
 1fa:	8b9d                	andi	a5,a5,7
 1fc:	9f95                	subw	a5,a5,a3
 1fe:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 202:	02c586b3          	mul	a3,a1,a2
 206:	96c6                	add	a3,a3,a7
 208:	4294                	lw	a3,0(a3)
 20a:	00a68663          	beq	a3,a0,216 <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 20e:	2705                	addiw	a4,a4,1
 210:	fc671fe3          	bne	a4,t1,1ee <thread_yield+0x20>
 214:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 216:	0605ce63          	bltz	a1,292 <thread_yield+0xc4>
{
 21a:	1141                	addi	sp,sp,-16
 21c:	e406                	sd	ra,8(sp)
 21e:	e022                	sd	s0,0(sp)
 220:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 222:	6709                	lui	a4,0x2
 224:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 228:	02e80733          	mul	a4,a6,a4
 22c:	00002697          	auipc	a3,0x2
 230:	fdc68693          	addi	a3,a3,-36 # 2208 <threads>
 234:	9736                	add	a4,a4,a3
 236:	4314                	lw	a3,0(a4)
 238:	4705                	li	a4,1
 23a:	02e68f63          	beq	a3,a4,278 <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 23e:	00002517          	auipc	a0,0x2
 242:	fca50513          	addi	a0,a0,-54 # 2208 <threads>
 246:	6709                	lui	a4,0x2
 248:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 24c:	02e585b3          	mul	a1,a1,a4
 250:	00b506b3          	add	a3,a0,a1
 254:	4605                	li	a2,1
 256:	c290                	sw	a2,0(a3)
  current_tid = next;
 258:	00002697          	auipc	a3,0x2
 25c:	daf6a423          	sw	a5,-600(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 260:	05a1                	addi	a1,a1,8
 262:	02e80833          	mul	a6,a6,a4
 266:	0821                	addi	a6,a6,8
 268:	95aa                	add	a1,a1,a0
 26a:	9542                	add	a0,a0,a6
 26c:	15c000ef          	jal	3c8 <thread_switch>
}
 270:	60a2                	ld	ra,8(sp)
 272:	6402                	ld	s0,0(sp)
 274:	0141                	addi	sp,sp,16
 276:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 278:	6709                	lui	a4,0x2
 27a:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 27e:	02e80733          	mul	a4,a6,a4
 282:	00002697          	auipc	a3,0x2
 286:	f8668693          	addi	a3,a3,-122 # 2208 <threads>
 28a:	9736                	add	a4,a4,a3
 28c:	4689                	li	a3,2
 28e:	c314                	sw	a3,0(a4)
 290:	b77d                	j	23e <thread_yield+0x70>
 292:	8082                	ret

0000000000000294 <thread_exit>:

void
thread_exit(void)
{
 294:	1141                	addi	sp,sp,-16
 296:	e406                	sd	ra,8(sp)
 298:	e022                	sd	s0,0(sp)
 29a:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 29c:	00002717          	auipc	a4,0x2
 2a0:	d6472703          	lw	a4,-668(a4) # 2000 <current_tid>
 2a4:	6789                	lui	a5,0x2
 2a6:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 2aa:	02f70733          	mul	a4,a4,a5
 2ae:	00002797          	auipc	a5,0x2
 2b2:	f5a78793          	addi	a5,a5,-166 # 2208 <threads>
 2b6:	97ba                	add	a5,a5,a4
 2b8:	470d                	li	a4,3
 2ba:	c398                	sw	a4,0(a5)
  thread_yield();
 2bc:	f13ff0ef          	jal	1ce <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 2c0:	4501                	li	a0,0
 2c2:	404000ef          	jal	6c6 <exit>

00000000000002c6 <thread_entry>:
{
 2c6:	1141                	addi	sp,sp,-16
 2c8:	e406                	sd	ra,8(sp)
 2ca:	e022                	sd	s0,0(sp)
 2cc:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 2ce:	00002717          	auipc	a4,0x2
 2d2:	d3272703          	lw	a4,-718(a4) # 2000 <current_tid>
  t->fn(t->arg);
 2d6:	6789                	lui	a5,0x2
 2d8:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 2dc:	02f70733          	mul	a4,a4,a5
 2e0:	00002797          	auipc	a5,0x2
 2e4:	f2878793          	addi	a5,a5,-216 # 2208 <threads>
 2e8:	97ba                	add	a5,a5,a4
 2ea:	7fb8                	ld	a4,120(a5)
 2ec:	63c8                	ld	a0,128(a5)
 2ee:	9702                	jalr	a4
  thread_exit();
 2f0:	fa5ff0ef          	jal	294 <thread_exit>

00000000000002f4 <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 2f4:	479d                	li	a5,7
 2f6:	08a7e363          	bltu	a5,a0,37c <thread_join+0x88>
{
 2fa:	7179                	addi	sp,sp,-48
 2fc:	f406                	sd	ra,40(sp)
 2fe:	f022                	sd	s0,32(sp)
 300:	e44e                	sd	s3,8(sp)
 302:	1800                	addi	s0,sp,48
 304:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 306:	00002797          	auipc	a5,0x2
 30a:	cfa7a783          	lw	a5,-774(a5) # 2000 <current_tid>
 30e:	06a78963          	beq	a5,a0,380 <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 312:	6789                	lui	a5,0x2
 314:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 318:	02f507b3          	mul	a5,a0,a5
 31c:	00002717          	auipc	a4,0x2
 320:	eec70713          	addi	a4,a4,-276 # 2208 <threads>
 324:	97ba                	add	a5,a5,a4
 326:	439c                	lw	a5,0(a5)
 328:	cfb1                	beqz	a5,384 <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 32a:	470d                	li	a4,3
 32c:	02e78663          	beq	a5,a4,358 <thread_join+0x64>
 330:	ec26                	sd	s1,24(sp)
 332:	e84a                	sd	s2,16(sp)
 334:	6789                	lui	a5,0x2
 336:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 33a:	02f507b3          	mul	a5,a0,a5
 33e:	00002497          	auipc	s1,0x2
 342:	eca48493          	addi	s1,s1,-310 # 2208 <threads>
 346:	94be                	add	s1,s1,a5
 348:	490d                	li	s2,3
    thread_yield();
 34a:	e85ff0ef          	jal	1ce <thread_yield>
  while (threads[tid].state != T_EXITED) {
 34e:	409c                	lw	a5,0(s1)
 350:	ff279de3          	bne	a5,s2,34a <thread_join+0x56>
 354:	64e2                	ld	s1,24(sp)
 356:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 358:	6789                	lui	a5,0x2
 35a:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 35e:	02f989b3          	mul	s3,s3,a5
 362:	00002797          	auipc	a5,0x2
 366:	ea678793          	addi	a5,a5,-346 # 2208 <threads>
 36a:	97ce                	add	a5,a5,s3
 36c:	0007a023          	sw	zero,0(a5)
  return 0;
 370:	4501                	li	a0,0
}
 372:	70a2                	ld	ra,40(sp)
 374:	7402                	ld	s0,32(sp)
 376:	69a2                	ld	s3,8(sp)
 378:	6145                	addi	sp,sp,48
 37a:	8082                	ret
    return -1;
 37c:	557d                	li	a0,-1
}
 37e:	8082                	ret
    return -1;
 380:	557d                	li	a0,-1
 382:	bfc5                	j	372 <thread_join+0x7e>
    return -1;
 384:	557d                	li	a0,-1
 386:	b7f5                	j	372 <thread_join+0x7e>

0000000000000388 <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 388:	1101                	addi	sp,sp,-32
 38a:	ec06                	sd	ra,24(sp)
 38c:	e822                	sd	s0,16(sp)
 38e:	e426                	sd	s1,8(sp)
 390:	e04a                	sd	s2,0(sp)
 392:	1000                	addi	s0,sp,32
 394:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 396:	4905                	li	s2,1
 398:	a019                	j	39e <mutex_lock+0x16>
    thread_yield();
 39a:	e35ff0ef          	jal	1ce <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 39e:	87ca                	mv	a5,s2
 3a0:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 3a4:	2781                	sext.w	a5,a5
 3a6:	fbf5                	bnez	a5,39a <mutex_lock+0x12>
  }
}
 3a8:	60e2                	ld	ra,24(sp)
 3aa:	6442                	ld	s0,16(sp)
 3ac:	64a2                	ld	s1,8(sp)
 3ae:	6902                	ld	s2,0(sp)
 3b0:	6105                	addi	sp,sp,32
 3b2:	8082                	ret

00000000000003b4 <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 3b4:	1141                	addi	sp,sp,-16
 3b6:	e422                	sd	s0,8(sp)
 3b8:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 3ba:	0310000f          	fence	rw,w
 3be:	00052023          	sw	zero,0(a0)
}
 3c2:	6422                	ld	s0,8(sp)
 3c4:	0141                	addi	sp,sp,16
 3c6:	8082                	ret

00000000000003c8 <thread_switch>:
 3c8:	00153023          	sd	ra,0(a0)
 3cc:	00253423          	sd	sp,8(a0)
 3d0:	e900                	sd	s0,16(a0)
 3d2:	ed04                	sd	s1,24(a0)
 3d4:	03253023          	sd	s2,32(a0)
 3d8:	03353423          	sd	s3,40(a0)
 3dc:	03453823          	sd	s4,48(a0)
 3e0:	03553c23          	sd	s5,56(a0)
 3e4:	05653023          	sd	s6,64(a0)
 3e8:	05753423          	sd	s7,72(a0)
 3ec:	05853823          	sd	s8,80(a0)
 3f0:	05953c23          	sd	s9,88(a0)
 3f4:	07a53023          	sd	s10,96(a0)
 3f8:	07b53423          	sd	s11,104(a0)
 3fc:	0005b083          	ld	ra,0(a1)
 400:	0085b103          	ld	sp,8(a1)
 404:	6980                	ld	s0,16(a1)
 406:	6d84                	ld	s1,24(a1)
 408:	0205b903          	ld	s2,32(a1)
 40c:	0285b983          	ld	s3,40(a1)
 410:	0305ba03          	ld	s4,48(a1)
 414:	0385ba83          	ld	s5,56(a1)
 418:	0405bb03          	ld	s6,64(a1)
 41c:	0485bb83          	ld	s7,72(a1)
 420:	0505bc03          	ld	s8,80(a1)
 424:	0585bc83          	ld	s9,88(a1)
 428:	0605bd03          	ld	s10,96(a1)
 42c:	0685bd83          	ld	s11,104(a1)
 430:	8082                	ret

0000000000000432 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 432:	1141                	addi	sp,sp,-16
 434:	e406                	sd	ra,8(sp)
 436:	e022                	sd	s0,0(sp)
 438:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 43a:	bc7ff0ef          	jal	0 <main>
  exit(r);
 43e:	288000ef          	jal	6c6 <exit>

0000000000000442 <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 442:	1141                	addi	sp,sp,-16
 444:	e422                	sd	s0,8(sp)
 446:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 448:	87aa                	mv	a5,a0
 44a:	0585                	addi	a1,a1,1
 44c:	0785                	addi	a5,a5,1
 44e:	fff5c703          	lbu	a4,-1(a1)
 452:	fee78fa3          	sb	a4,-1(a5)
 456:	fb75                	bnez	a4,44a <strcpy+0x8>
    ;
  return os;
}
 458:	6422                	ld	s0,8(sp)
 45a:	0141                	addi	sp,sp,16
 45c:	8082                	ret

000000000000045e <strcmp>:

int
strcmp(const char *p, const char *q)
{
 45e:	1141                	addi	sp,sp,-16
 460:	e422                	sd	s0,8(sp)
 462:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 464:	00054783          	lbu	a5,0(a0)
 468:	cb91                	beqz	a5,47c <strcmp+0x1e>
 46a:	0005c703          	lbu	a4,0(a1)
 46e:	00f71763          	bne	a4,a5,47c <strcmp+0x1e>
    p++, q++;
 472:	0505                	addi	a0,a0,1
 474:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 476:	00054783          	lbu	a5,0(a0)
 47a:	fbe5                	bnez	a5,46a <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 47c:	0005c503          	lbu	a0,0(a1)
}
 480:	40a7853b          	subw	a0,a5,a0
 484:	6422                	ld	s0,8(sp)
 486:	0141                	addi	sp,sp,16
 488:	8082                	ret

000000000000048a <strlen>:

uint
strlen(const char *s)
{
 48a:	1141                	addi	sp,sp,-16
 48c:	e422                	sd	s0,8(sp)
 48e:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 490:	00054783          	lbu	a5,0(a0)
 494:	cf91                	beqz	a5,4b0 <strlen+0x26>
 496:	0505                	addi	a0,a0,1
 498:	87aa                	mv	a5,a0
 49a:	86be                	mv	a3,a5
 49c:	0785                	addi	a5,a5,1
 49e:	fff7c703          	lbu	a4,-1(a5)
 4a2:	ff65                	bnez	a4,49a <strlen+0x10>
 4a4:	40a6853b          	subw	a0,a3,a0
 4a8:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 4aa:	6422                	ld	s0,8(sp)
 4ac:	0141                	addi	sp,sp,16
 4ae:	8082                	ret
  for (n = 0; s[n]; n++)
 4b0:	4501                	li	a0,0
 4b2:	bfe5                	j	4aa <strlen+0x20>

00000000000004b4 <memset>:

void *
memset(void *dst, int c, uint n)
{
 4b4:	1141                	addi	sp,sp,-16
 4b6:	e422                	sd	s0,8(sp)
 4b8:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 4ba:	ca19                	beqz	a2,4d0 <memset+0x1c>
 4bc:	87aa                	mv	a5,a0
 4be:	1602                	slli	a2,a2,0x20
 4c0:	9201                	srli	a2,a2,0x20
 4c2:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 4c6:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 4ca:	0785                	addi	a5,a5,1
 4cc:	fee79de3          	bne	a5,a4,4c6 <memset+0x12>
  }
  return dst;
}
 4d0:	6422                	ld	s0,8(sp)
 4d2:	0141                	addi	sp,sp,16
 4d4:	8082                	ret

00000000000004d6 <strchr>:

char *
strchr(const char *s, char c)
{
 4d6:	1141                	addi	sp,sp,-16
 4d8:	e422                	sd	s0,8(sp)
 4da:	0800                	addi	s0,sp,16
  for (; *s; s++)
 4dc:	00054783          	lbu	a5,0(a0)
 4e0:	cb99                	beqz	a5,4f6 <strchr+0x20>
    if (*s == c)
 4e2:	00f58763          	beq	a1,a5,4f0 <strchr+0x1a>
  for (; *s; s++)
 4e6:	0505                	addi	a0,a0,1
 4e8:	00054783          	lbu	a5,0(a0)
 4ec:	fbfd                	bnez	a5,4e2 <strchr+0xc>
      return (char *)s;
  return 0;
 4ee:	4501                	li	a0,0
}
 4f0:	6422                	ld	s0,8(sp)
 4f2:	0141                	addi	sp,sp,16
 4f4:	8082                	ret
  return 0;
 4f6:	4501                	li	a0,0
 4f8:	bfe5                	j	4f0 <strchr+0x1a>

00000000000004fa <gets>:

char *
gets(char *buf, int max)
{
 4fa:	711d                	addi	sp,sp,-96
 4fc:	ec86                	sd	ra,88(sp)
 4fe:	e8a2                	sd	s0,80(sp)
 500:	e4a6                	sd	s1,72(sp)
 502:	e0ca                	sd	s2,64(sp)
 504:	fc4e                	sd	s3,56(sp)
 506:	f852                	sd	s4,48(sp)
 508:	f456                	sd	s5,40(sp)
 50a:	f05a                	sd	s6,32(sp)
 50c:	ec5e                	sd	s7,24(sp)
 50e:	1080                	addi	s0,sp,96
 510:	8baa                	mv	s7,a0
 512:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 514:	892a                	mv	s2,a0
 516:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 518:	4aa9                	li	s5,10
 51a:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 51c:	89a6                	mv	s3,s1
 51e:	2485                	addiw	s1,s1,1
 520:	0344d663          	bge	s1,s4,54c <gets+0x52>
    cc = read(0, &c, 1);
 524:	4605                	li	a2,1
 526:	faf40593          	addi	a1,s0,-81
 52a:	4501                	li	a0,0
 52c:	1b2000ef          	jal	6de <read>
    if (cc < 1)
 530:	00a05e63          	blez	a0,54c <gets+0x52>
    buf[i++] = c;
 534:	faf44783          	lbu	a5,-81(s0)
 538:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 53c:	01578763          	beq	a5,s5,54a <gets+0x50>
 540:	0905                	addi	s2,s2,1
 542:	fd679de3          	bne	a5,s6,51c <gets+0x22>
    buf[i++] = c;
 546:	89a6                	mv	s3,s1
 548:	a011                	j	54c <gets+0x52>
 54a:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 54c:	99de                	add	s3,s3,s7
 54e:	00098023          	sb	zero,0(s3)
  return buf;
}
 552:	855e                	mv	a0,s7
 554:	60e6                	ld	ra,88(sp)
 556:	6446                	ld	s0,80(sp)
 558:	64a6                	ld	s1,72(sp)
 55a:	6906                	ld	s2,64(sp)
 55c:	79e2                	ld	s3,56(sp)
 55e:	7a42                	ld	s4,48(sp)
 560:	7aa2                	ld	s5,40(sp)
 562:	7b02                	ld	s6,32(sp)
 564:	6be2                	ld	s7,24(sp)
 566:	6125                	addi	sp,sp,96
 568:	8082                	ret

000000000000056a <stat>:

int
stat(const char *n, struct stat *st)
{
 56a:	1101                	addi	sp,sp,-32
 56c:	ec06                	sd	ra,24(sp)
 56e:	e822                	sd	s0,16(sp)
 570:	e04a                	sd	s2,0(sp)
 572:	1000                	addi	s0,sp,32
 574:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 576:	4581                	li	a1,0
 578:	18e000ef          	jal	706 <open>
  if (fd < 0)
 57c:	02054263          	bltz	a0,5a0 <stat+0x36>
 580:	e426                	sd	s1,8(sp)
 582:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 584:	85ca                	mv	a1,s2
 586:	198000ef          	jal	71e <fstat>
 58a:	892a                	mv	s2,a0
  close(fd);
 58c:	8526                	mv	a0,s1
 58e:	160000ef          	jal	6ee <close>
  return r;
 592:	64a2                	ld	s1,8(sp)
}
 594:	854a                	mv	a0,s2
 596:	60e2                	ld	ra,24(sp)
 598:	6442                	ld	s0,16(sp)
 59a:	6902                	ld	s2,0(sp)
 59c:	6105                	addi	sp,sp,32
 59e:	8082                	ret
    return -1;
 5a0:	597d                	li	s2,-1
 5a2:	bfcd                	j	594 <stat+0x2a>

00000000000005a4 <atoi>:

int
atoi(const char *s)
{
 5a4:	1141                	addi	sp,sp,-16
 5a6:	e422                	sd	s0,8(sp)
 5a8:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 5aa:	00054683          	lbu	a3,0(a0)
 5ae:	fd06879b          	addiw	a5,a3,-48
 5b2:	0ff7f793          	zext.b	a5,a5
 5b6:	4625                	li	a2,9
 5b8:	02f66863          	bltu	a2,a5,5e8 <atoi+0x44>
 5bc:	872a                	mv	a4,a0
  n = 0;
 5be:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 5c0:	0705                	addi	a4,a4,1
 5c2:	0025179b          	slliw	a5,a0,0x2
 5c6:	9fa9                	addw	a5,a5,a0
 5c8:	0017979b          	slliw	a5,a5,0x1
 5cc:	9fb5                	addw	a5,a5,a3
 5ce:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 5d2:	00074683          	lbu	a3,0(a4)
 5d6:	fd06879b          	addiw	a5,a3,-48
 5da:	0ff7f793          	zext.b	a5,a5
 5de:	fef671e3          	bgeu	a2,a5,5c0 <atoi+0x1c>
  return n;
}
 5e2:	6422                	ld	s0,8(sp)
 5e4:	0141                	addi	sp,sp,16
 5e6:	8082                	ret
  n = 0;
 5e8:	4501                	li	a0,0
 5ea:	bfe5                	j	5e2 <atoi+0x3e>

00000000000005ec <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 5ec:	1141                	addi	sp,sp,-16
 5ee:	e422                	sd	s0,8(sp)
 5f0:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 5f2:	02b57463          	bgeu	a0,a1,61a <memmove+0x2e>
    while (n-- > 0)
 5f6:	00c05f63          	blez	a2,614 <memmove+0x28>
 5fa:	1602                	slli	a2,a2,0x20
 5fc:	9201                	srli	a2,a2,0x20
 5fe:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 602:	872a                	mv	a4,a0
      *dst++ = *src++;
 604:	0585                	addi	a1,a1,1
 606:	0705                	addi	a4,a4,1
 608:	fff5c683          	lbu	a3,-1(a1)
 60c:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 610:	fef71ae3          	bne	a4,a5,604 <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 614:	6422                	ld	s0,8(sp)
 616:	0141                	addi	sp,sp,16
 618:	8082                	ret
    dst += n;
 61a:	00c50733          	add	a4,a0,a2
    src += n;
 61e:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 620:	fec05ae3          	blez	a2,614 <memmove+0x28>
 624:	fff6079b          	addiw	a5,a2,-1
 628:	1782                	slli	a5,a5,0x20
 62a:	9381                	srli	a5,a5,0x20
 62c:	fff7c793          	not	a5,a5
 630:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 632:	15fd                	addi	a1,a1,-1
 634:	177d                	addi	a4,a4,-1
 636:	0005c683          	lbu	a3,0(a1)
 63a:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 63e:	fee79ae3          	bne	a5,a4,632 <memmove+0x46>
 642:	bfc9                	j	614 <memmove+0x28>

0000000000000644 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 644:	1141                	addi	sp,sp,-16
 646:	e422                	sd	s0,8(sp)
 648:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 64a:	ca05                	beqz	a2,67a <memcmp+0x36>
 64c:	fff6069b          	addiw	a3,a2,-1
 650:	1682                	slli	a3,a3,0x20
 652:	9281                	srli	a3,a3,0x20
 654:	0685                	addi	a3,a3,1
 656:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 658:	00054783          	lbu	a5,0(a0)
 65c:	0005c703          	lbu	a4,0(a1)
 660:	00e79863          	bne	a5,a4,670 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 664:	0505                	addi	a0,a0,1
    p2++;
 666:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 668:	fed518e3          	bne	a0,a3,658 <memcmp+0x14>
  }
  return 0;
 66c:	4501                	li	a0,0
 66e:	a019                	j	674 <memcmp+0x30>
      return *p1 - *p2;
 670:	40e7853b          	subw	a0,a5,a4
}
 674:	6422                	ld	s0,8(sp)
 676:	0141                	addi	sp,sp,16
 678:	8082                	ret
  return 0;
 67a:	4501                	li	a0,0
 67c:	bfe5                	j	674 <memcmp+0x30>

000000000000067e <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 67e:	1141                	addi	sp,sp,-16
 680:	e406                	sd	ra,8(sp)
 682:	e022                	sd	s0,0(sp)
 684:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 686:	f67ff0ef          	jal	5ec <memmove>
}
 68a:	60a2                	ld	ra,8(sp)
 68c:	6402                	ld	s0,0(sp)
 68e:	0141                	addi	sp,sp,16
 690:	8082                	ret

0000000000000692 <sbrk>:

char *
sbrk(int n)
{
 692:	1141                	addi	sp,sp,-16
 694:	e406                	sd	ra,8(sp)
 696:	e022                	sd	s0,0(sp)
 698:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 69a:	4585                	li	a1,1
 69c:	0b2000ef          	jal	74e <sys_sbrk>
}
 6a0:	60a2                	ld	ra,8(sp)
 6a2:	6402                	ld	s0,0(sp)
 6a4:	0141                	addi	sp,sp,16
 6a6:	8082                	ret

00000000000006a8 <sbrklazy>:

char *
sbrklazy(int n)
{
 6a8:	1141                	addi	sp,sp,-16
 6aa:	e406                	sd	ra,8(sp)
 6ac:	e022                	sd	s0,0(sp)
 6ae:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 6b0:	4589                	li	a1,2
 6b2:	09c000ef          	jal	74e <sys_sbrk>
}
 6b6:	60a2                	ld	ra,8(sp)
 6b8:	6402                	ld	s0,0(sp)
 6ba:	0141                	addi	sp,sp,16
 6bc:	8082                	ret

00000000000006be <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 6be:	4885                	li	a7,1
 ecall
 6c0:	00000073          	ecall
 ret
 6c4:	8082                	ret

00000000000006c6 <exit>:
.global exit
exit:
 li a7, SYS_exit
 6c6:	4889                	li	a7,2
 ecall
 6c8:	00000073          	ecall
 ret
 6cc:	8082                	ret

00000000000006ce <wait>:
.global wait
wait:
 li a7, SYS_wait
 6ce:	488d                	li	a7,3
 ecall
 6d0:	00000073          	ecall
 ret
 6d4:	8082                	ret

00000000000006d6 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 6d6:	4891                	li	a7,4
 ecall
 6d8:	00000073          	ecall
 ret
 6dc:	8082                	ret

00000000000006de <read>:
.global read
read:
 li a7, SYS_read
 6de:	4895                	li	a7,5
 ecall
 6e0:	00000073          	ecall
 ret
 6e4:	8082                	ret

00000000000006e6 <write>:
.global write
write:
 li a7, SYS_write
 6e6:	48c1                	li	a7,16
 ecall
 6e8:	00000073          	ecall
 ret
 6ec:	8082                	ret

00000000000006ee <close>:
.global close
close:
 li a7, SYS_close
 6ee:	48d5                	li	a7,21
 ecall
 6f0:	00000073          	ecall
 ret
 6f4:	8082                	ret

00000000000006f6 <kill>:
.global kill
kill:
 li a7, SYS_kill
 6f6:	4899                	li	a7,6
 ecall
 6f8:	00000073          	ecall
 ret
 6fc:	8082                	ret

00000000000006fe <exec>:
.global exec
exec:
 li a7, SYS_exec
 6fe:	489d                	li	a7,7
 ecall
 700:	00000073          	ecall
 ret
 704:	8082                	ret

0000000000000706 <open>:
.global open
open:
 li a7, SYS_open
 706:	48bd                	li	a7,15
 ecall
 708:	00000073          	ecall
 ret
 70c:	8082                	ret

000000000000070e <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 70e:	48c5                	li	a7,17
 ecall
 710:	00000073          	ecall
 ret
 714:	8082                	ret

0000000000000716 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 716:	48c9                	li	a7,18
 ecall
 718:	00000073          	ecall
 ret
 71c:	8082                	ret

000000000000071e <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 71e:	48a1                	li	a7,8
 ecall
 720:	00000073          	ecall
 ret
 724:	8082                	ret

0000000000000726 <link>:
.global link
link:
 li a7, SYS_link
 726:	48cd                	li	a7,19
 ecall
 728:	00000073          	ecall
 ret
 72c:	8082                	ret

000000000000072e <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 72e:	48d1                	li	a7,20
 ecall
 730:	00000073          	ecall
 ret
 734:	8082                	ret

0000000000000736 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 736:	48a5                	li	a7,9
 ecall
 738:	00000073          	ecall
 ret
 73c:	8082                	ret

000000000000073e <dup>:
.global dup
dup:
 li a7, SYS_dup
 73e:	48a9                	li	a7,10
 ecall
 740:	00000073          	ecall
 ret
 744:	8082                	ret

0000000000000746 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 746:	48ad                	li	a7,11
 ecall
 748:	00000073          	ecall
 ret
 74c:	8082                	ret

000000000000074e <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 74e:	48b1                	li	a7,12
 ecall
 750:	00000073          	ecall
 ret
 754:	8082                	ret

0000000000000756 <pause>:
.global pause
pause:
 li a7, SYS_pause
 756:	48b5                	li	a7,13
 ecall
 758:	00000073          	ecall
 ret
 75c:	8082                	ret

000000000000075e <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 75e:	48b9                	li	a7,14
 ecall
 760:	00000073          	ecall
 ret
 764:	8082                	ret

0000000000000766 <sync>:
.global sync
sync:
 li a7, SYS_sync
 766:	48d9                	li	a7,22
 ecall
 768:	00000073          	ecall
 ret
 76c:	8082                	ret

000000000000076e <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 76e:	48e5                	li	a7,25
 ecall
 770:	00000073          	ecall
 ret
 774:	8082                	ret

0000000000000776 <trace>:
.global trace
trace:
 li a7, SYS_trace
 776:	48f1                	li	a7,28
 ecall
 778:	00000073          	ecall
 ret
 77c:	8082                	ret

000000000000077e <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 77e:	48e9                	li	a7,26
 ecall
 780:	00000073          	ecall
 ret
 784:	8082                	ret

0000000000000786 <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 786:	48ed                	li	a7,27
 ecall
 788:	00000073          	ecall
 ret
 78c:	8082                	ret

000000000000078e <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 78e:	48dd                	li	a7,23
 ecall
 790:	00000073          	ecall
 ret
 794:	8082                	ret

0000000000000796 <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 796:	48e1                	li	a7,24
 ecall
 798:	00000073          	ecall
 ret
 79c:	8082                	ret

000000000000079e <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 79e:	1101                	addi	sp,sp,-32
 7a0:	ec06                	sd	ra,24(sp)
 7a2:	e822                	sd	s0,16(sp)
 7a4:	1000                	addi	s0,sp,32
 7a6:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 7aa:	4605                	li	a2,1
 7ac:	fef40593          	addi	a1,s0,-17
 7b0:	f37ff0ef          	jal	6e6 <write>
}
 7b4:	60e2                	ld	ra,24(sp)
 7b6:	6442                	ld	s0,16(sp)
 7b8:	6105                	addi	sp,sp,32
 7ba:	8082                	ret

00000000000007bc <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 7bc:	715d                	addi	sp,sp,-80
 7be:	e486                	sd	ra,72(sp)
 7c0:	e0a2                	sd	s0,64(sp)
 7c2:	f84a                	sd	s2,48(sp)
 7c4:	0880                	addi	s0,sp,80
 7c6:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 7c8:	c299                	beqz	a3,7ce <printint+0x12>
 7ca:	0805c363          	bltz	a1,850 <printint+0x94>
  neg = 0;
 7ce:	4881                	li	a7,0
 7d0:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 7d4:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 7d6:	00000517          	auipc	a0,0x0
 7da:	5aa50513          	addi	a0,a0,1450 # d80 <digits>
 7de:	883e                	mv	a6,a5
 7e0:	2785                	addiw	a5,a5,1
 7e2:	02c5f733          	remu	a4,a1,a2
 7e6:	972a                	add	a4,a4,a0
 7e8:	00074703          	lbu	a4,0(a4)
 7ec:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 7f0:	872e                	mv	a4,a1
 7f2:	02c5d5b3          	divu	a1,a1,a2
 7f6:	0685                	addi	a3,a3,1
 7f8:	fec773e3          	bgeu	a4,a2,7de <printint+0x22>
  if (neg)
 7fc:	00088b63          	beqz	a7,812 <printint+0x56>
    buf[i++] = '-';
 800:	fd078793          	addi	a5,a5,-48
 804:	97a2                	add	a5,a5,s0
 806:	02d00713          	li	a4,45
 80a:	fee78423          	sb	a4,-24(a5)
 80e:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 812:	02f05a63          	blez	a5,846 <printint+0x8a>
 816:	fc26                	sd	s1,56(sp)
 818:	f44e                	sd	s3,40(sp)
 81a:	fb840713          	addi	a4,s0,-72
 81e:	00f704b3          	add	s1,a4,a5
 822:	fff70993          	addi	s3,a4,-1
 826:	99be                	add	s3,s3,a5
 828:	37fd                	addiw	a5,a5,-1
 82a:	1782                	slli	a5,a5,0x20
 82c:	9381                	srli	a5,a5,0x20
 82e:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 832:	fff4c583          	lbu	a1,-1(s1)
 836:	854a                	mv	a0,s2
 838:	f67ff0ef          	jal	79e <putc>
  while (--i >= 0)
 83c:	14fd                	addi	s1,s1,-1
 83e:	ff349ae3          	bne	s1,s3,832 <printint+0x76>
 842:	74e2                	ld	s1,56(sp)
 844:	79a2                	ld	s3,40(sp)
}
 846:	60a6                	ld	ra,72(sp)
 848:	6406                	ld	s0,64(sp)
 84a:	7942                	ld	s2,48(sp)
 84c:	6161                	addi	sp,sp,80
 84e:	8082                	ret
    x = -xx;
 850:	40b005b3          	neg	a1,a1
    neg = 1;
 854:	4885                	li	a7,1
    x = -xx;
 856:	bfad                	j	7d0 <printint+0x14>

0000000000000858 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 858:	711d                	addi	sp,sp,-96
 85a:	ec86                	sd	ra,88(sp)
 85c:	e8a2                	sd	s0,80(sp)
 85e:	e0ca                	sd	s2,64(sp)
 860:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 862:	0005c903          	lbu	s2,0(a1)
 866:	28090663          	beqz	s2,af2 <vprintf+0x29a>
 86a:	e4a6                	sd	s1,72(sp)
 86c:	fc4e                	sd	s3,56(sp)
 86e:	f852                	sd	s4,48(sp)
 870:	f456                	sd	s5,40(sp)
 872:	f05a                	sd	s6,32(sp)
 874:	ec5e                	sd	s7,24(sp)
 876:	e862                	sd	s8,16(sp)
 878:	e466                	sd	s9,8(sp)
 87a:	8b2a                	mv	s6,a0
 87c:	8a2e                	mv	s4,a1
 87e:	8bb2                	mv	s7,a2
  state = 0;
 880:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 882:	4481                	li	s1,0
 884:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 886:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 88a:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 88e:	06c00c93          	li	s9,108
 892:	a005                	j	8b2 <vprintf+0x5a>
        putc(fd, c0);
 894:	85ca                	mv	a1,s2
 896:	855a                	mv	a0,s6
 898:	f07ff0ef          	jal	79e <putc>
 89c:	a019                	j	8a2 <vprintf+0x4a>
    } else if (state == '%') {
 89e:	03598263          	beq	s3,s5,8c2 <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 8a2:	2485                	addiw	s1,s1,1
 8a4:	8726                	mv	a4,s1
 8a6:	009a07b3          	add	a5,s4,s1
 8aa:	0007c903          	lbu	s2,0(a5)
 8ae:	22090a63          	beqz	s2,ae2 <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 8b2:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 8b6:	fe0994e3          	bnez	s3,89e <vprintf+0x46>
      if (c0 == '%') {
 8ba:	fd579de3          	bne	a5,s5,894 <vprintf+0x3c>
        state = '%';
 8be:	89be                	mv	s3,a5
 8c0:	b7cd                	j	8a2 <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 8c2:	00ea06b3          	add	a3,s4,a4
 8c6:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 8ca:	8636                	mv	a2,a3
      if (c1)
 8cc:	c681                	beqz	a3,8d4 <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 8ce:	9752                	add	a4,a4,s4
 8d0:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 8d4:	05878363          	beq	a5,s8,91a <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 8d8:	05978d63          	beq	a5,s9,932 <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 8dc:	07500713          	li	a4,117
 8e0:	0ee78763          	beq	a5,a4,9ce <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 8e4:	07800713          	li	a4,120
 8e8:	12e78963          	beq	a5,a4,a1a <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 8ec:	07000713          	li	a4,112
 8f0:	14e78e63          	beq	a5,a4,a4c <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 8f4:	06300713          	li	a4,99
 8f8:	18e78e63          	beq	a5,a4,a94 <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 8fc:	07300713          	li	a4,115
 900:	1ae78463          	beq	a5,a4,aa8 <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 904:	02500713          	li	a4,37
 908:	04e79563          	bne	a5,a4,952 <vprintf+0xfa>
        putc(fd, '%');
 90c:	02500593          	li	a1,37
 910:	855a                	mv	a0,s6
 912:	e8dff0ef          	jal	79e <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 916:	4981                	li	s3,0
 918:	b769                	j	8a2 <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 91a:	008b8913          	addi	s2,s7,8
 91e:	4685                	li	a3,1
 920:	4629                	li	a2,10
 922:	000ba583          	lw	a1,0(s7)
 926:	855a                	mv	a0,s6
 928:	e95ff0ef          	jal	7bc <printint>
 92c:	8bca                	mv	s7,s2
      state = 0;
 92e:	4981                	li	s3,0
 930:	bf8d                	j	8a2 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 932:	06400793          	li	a5,100
 936:	02f68963          	beq	a3,a5,968 <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 93a:	06c00793          	li	a5,108
 93e:	04f68263          	beq	a3,a5,982 <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 942:	07500793          	li	a5,117
 946:	0af68063          	beq	a3,a5,9e6 <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 94a:	07800793          	li	a5,120
 94e:	0ef68263          	beq	a3,a5,a32 <vprintf+0x1da>
        putc(fd, '%');
 952:	02500593          	li	a1,37
 956:	855a                	mv	a0,s6
 958:	e47ff0ef          	jal	79e <putc>
        putc(fd, c0);
 95c:	85ca                	mv	a1,s2
 95e:	855a                	mv	a0,s6
 960:	e3fff0ef          	jal	79e <putc>
      state = 0;
 964:	4981                	li	s3,0
 966:	bf35                	j	8a2 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 968:	008b8913          	addi	s2,s7,8
 96c:	4685                	li	a3,1
 96e:	4629                	li	a2,10
 970:	000bb583          	ld	a1,0(s7)
 974:	855a                	mv	a0,s6
 976:	e47ff0ef          	jal	7bc <printint>
        i += 1;
 97a:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 97c:	8bca                	mv	s7,s2
      state = 0;
 97e:	4981                	li	s3,0
        i += 1;
 980:	b70d                	j	8a2 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 982:	06400793          	li	a5,100
 986:	02f60763          	beq	a2,a5,9b4 <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 98a:	07500793          	li	a5,117
 98e:	06f60963          	beq	a2,a5,a00 <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 992:	07800793          	li	a5,120
 996:	faf61ee3          	bne	a2,a5,952 <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 99a:	008b8913          	addi	s2,s7,8
 99e:	4681                	li	a3,0
 9a0:	4641                	li	a2,16
 9a2:	000bb583          	ld	a1,0(s7)
 9a6:	855a                	mv	a0,s6
 9a8:	e15ff0ef          	jal	7bc <printint>
        i += 2;
 9ac:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 9ae:	8bca                	mv	s7,s2
      state = 0;
 9b0:	4981                	li	s3,0
        i += 2;
 9b2:	bdc5                	j	8a2 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 9b4:	008b8913          	addi	s2,s7,8
 9b8:	4685                	li	a3,1
 9ba:	4629                	li	a2,10
 9bc:	000bb583          	ld	a1,0(s7)
 9c0:	855a                	mv	a0,s6
 9c2:	dfbff0ef          	jal	7bc <printint>
        i += 2;
 9c6:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 9c8:	8bca                	mv	s7,s2
      state = 0;
 9ca:	4981                	li	s3,0
        i += 2;
 9cc:	bdd9                	j	8a2 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 9ce:	008b8913          	addi	s2,s7,8
 9d2:	4681                	li	a3,0
 9d4:	4629                	li	a2,10
 9d6:	000be583          	lwu	a1,0(s7)
 9da:	855a                	mv	a0,s6
 9dc:	de1ff0ef          	jal	7bc <printint>
 9e0:	8bca                	mv	s7,s2
      state = 0;
 9e2:	4981                	li	s3,0
 9e4:	bd7d                	j	8a2 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 9e6:	008b8913          	addi	s2,s7,8
 9ea:	4681                	li	a3,0
 9ec:	4629                	li	a2,10
 9ee:	000bb583          	ld	a1,0(s7)
 9f2:	855a                	mv	a0,s6
 9f4:	dc9ff0ef          	jal	7bc <printint>
        i += 1;
 9f8:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 9fa:	8bca                	mv	s7,s2
      state = 0;
 9fc:	4981                	li	s3,0
        i += 1;
 9fe:	b555                	j	8a2 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 a00:	008b8913          	addi	s2,s7,8
 a04:	4681                	li	a3,0
 a06:	4629                	li	a2,10
 a08:	000bb583          	ld	a1,0(s7)
 a0c:	855a                	mv	a0,s6
 a0e:	dafff0ef          	jal	7bc <printint>
        i += 2;
 a12:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 a14:	8bca                	mv	s7,s2
      state = 0;
 a16:	4981                	li	s3,0
        i += 2;
 a18:	b569                	j	8a2 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 a1a:	008b8913          	addi	s2,s7,8
 a1e:	4681                	li	a3,0
 a20:	4641                	li	a2,16
 a22:	000be583          	lwu	a1,0(s7)
 a26:	855a                	mv	a0,s6
 a28:	d95ff0ef          	jal	7bc <printint>
 a2c:	8bca                	mv	s7,s2
      state = 0;
 a2e:	4981                	li	s3,0
 a30:	bd8d                	j	8a2 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 a32:	008b8913          	addi	s2,s7,8
 a36:	4681                	li	a3,0
 a38:	4641                	li	a2,16
 a3a:	000bb583          	ld	a1,0(s7)
 a3e:	855a                	mv	a0,s6
 a40:	d7dff0ef          	jal	7bc <printint>
        i += 1;
 a44:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 a46:	8bca                	mv	s7,s2
      state = 0;
 a48:	4981                	li	s3,0
        i += 1;
 a4a:	bda1                	j	8a2 <vprintf+0x4a>
 a4c:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 a4e:	008b8d13          	addi	s10,s7,8
 a52:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 a56:	03000593          	li	a1,48
 a5a:	855a                	mv	a0,s6
 a5c:	d43ff0ef          	jal	79e <putc>
  putc(fd, 'x');
 a60:	07800593          	li	a1,120
 a64:	855a                	mv	a0,s6
 a66:	d39ff0ef          	jal	79e <putc>
 a6a:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 a6c:	00000b97          	auipc	s7,0x0
 a70:	314b8b93          	addi	s7,s7,788 # d80 <digits>
 a74:	03c9d793          	srli	a5,s3,0x3c
 a78:	97de                	add	a5,a5,s7
 a7a:	0007c583          	lbu	a1,0(a5)
 a7e:	855a                	mv	a0,s6
 a80:	d1fff0ef          	jal	79e <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 a84:	0992                	slli	s3,s3,0x4
 a86:	397d                	addiw	s2,s2,-1
 a88:	fe0916e3          	bnez	s2,a74 <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 a8c:	8bea                	mv	s7,s10
      state = 0;
 a8e:	4981                	li	s3,0
 a90:	6d02                	ld	s10,0(sp)
 a92:	bd01                	j	8a2 <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 a94:	008b8913          	addi	s2,s7,8
 a98:	000bc583          	lbu	a1,0(s7)
 a9c:	855a                	mv	a0,s6
 a9e:	d01ff0ef          	jal	79e <putc>
 aa2:	8bca                	mv	s7,s2
      state = 0;
 aa4:	4981                	li	s3,0
 aa6:	bbf5                	j	8a2 <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 aa8:	008b8993          	addi	s3,s7,8
 aac:	000bb903          	ld	s2,0(s7)
 ab0:	00090f63          	beqz	s2,ace <vprintf+0x276>
        for (; *s; s++)
 ab4:	00094583          	lbu	a1,0(s2)
 ab8:	c195                	beqz	a1,adc <vprintf+0x284>
          putc(fd, *s);
 aba:	855a                	mv	a0,s6
 abc:	ce3ff0ef          	jal	79e <putc>
        for (; *s; s++)
 ac0:	0905                	addi	s2,s2,1
 ac2:	00094583          	lbu	a1,0(s2)
 ac6:	f9f5                	bnez	a1,aba <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 ac8:	8bce                	mv	s7,s3
      state = 0;
 aca:	4981                	li	s3,0
 acc:	bbd9                	j	8a2 <vprintf+0x4a>
          s = "(null)";
 ace:	00000917          	auipc	s2,0x0
 ad2:	2aa90913          	addi	s2,s2,682 # d78 <malloc+0x19e>
        for (; *s; s++)
 ad6:	02800593          	li	a1,40
 ada:	b7c5                	j	aba <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 adc:	8bce                	mv	s7,s3
      state = 0;
 ade:	4981                	li	s3,0
 ae0:	b3c9                	j	8a2 <vprintf+0x4a>
 ae2:	64a6                	ld	s1,72(sp)
 ae4:	79e2                	ld	s3,56(sp)
 ae6:	7a42                	ld	s4,48(sp)
 ae8:	7aa2                	ld	s5,40(sp)
 aea:	7b02                	ld	s6,32(sp)
 aec:	6be2                	ld	s7,24(sp)
 aee:	6c42                	ld	s8,16(sp)
 af0:	6ca2                	ld	s9,8(sp)
    }
  }
}
 af2:	60e6                	ld	ra,88(sp)
 af4:	6446                	ld	s0,80(sp)
 af6:	6906                	ld	s2,64(sp)
 af8:	6125                	addi	sp,sp,96
 afa:	8082                	ret

0000000000000afc <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 afc:	715d                	addi	sp,sp,-80
 afe:	ec06                	sd	ra,24(sp)
 b00:	e822                	sd	s0,16(sp)
 b02:	1000                	addi	s0,sp,32
 b04:	e010                	sd	a2,0(s0)
 b06:	e414                	sd	a3,8(s0)
 b08:	e818                	sd	a4,16(s0)
 b0a:	ec1c                	sd	a5,24(s0)
 b0c:	03043023          	sd	a6,32(s0)
 b10:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 b14:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 b18:	8622                	mv	a2,s0
 b1a:	d3fff0ef          	jal	858 <vprintf>
}
 b1e:	60e2                	ld	ra,24(sp)
 b20:	6442                	ld	s0,16(sp)
 b22:	6161                	addi	sp,sp,80
 b24:	8082                	ret

0000000000000b26 <printf>:

void
printf(const char *fmt, ...)
{
 b26:	711d                	addi	sp,sp,-96
 b28:	ec06                	sd	ra,24(sp)
 b2a:	e822                	sd	s0,16(sp)
 b2c:	1000                	addi	s0,sp,32
 b2e:	e40c                	sd	a1,8(s0)
 b30:	e810                	sd	a2,16(s0)
 b32:	ec14                	sd	a3,24(s0)
 b34:	f018                	sd	a4,32(s0)
 b36:	f41c                	sd	a5,40(s0)
 b38:	03043823          	sd	a6,48(s0)
 b3c:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 b40:	00840613          	addi	a2,s0,8
 b44:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 b48:	85aa                	mv	a1,a0
 b4a:	4505                	li	a0,1
 b4c:	d0dff0ef          	jal	858 <vprintf>
}
 b50:	60e2                	ld	ra,24(sp)
 b52:	6442                	ld	s0,16(sp)
 b54:	6125                	addi	sp,sp,96
 b56:	8082                	ret

0000000000000b58 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 b58:	1141                	addi	sp,sp,-16
 b5a:	e422                	sd	s0,8(sp)
 b5c:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 b5e:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b62:	00001797          	auipc	a5,0x1
 b66:	4a67b783          	ld	a5,1190(a5) # 2008 <freep>
 b6a:	a02d                	j	b94 <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 b6c:	4618                	lw	a4,8(a2)
 b6e:	9f2d                	addw	a4,a4,a1
 b70:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 b74:	6398                	ld	a4,0(a5)
 b76:	6310                	ld	a2,0(a4)
 b78:	a83d                	j	bb6 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 b7a:	ff852703          	lw	a4,-8(a0)
 b7e:	9f31                	addw	a4,a4,a2
 b80:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 b82:	ff053683          	ld	a3,-16(a0)
 b86:	a091                	j	bca <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b88:	6398                	ld	a4,0(a5)
 b8a:	00e7e463          	bltu	a5,a4,b92 <free+0x3a>
 b8e:	00e6ea63          	bltu	a3,a4,ba2 <free+0x4a>
{
 b92:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b94:	fed7fae3          	bgeu	a5,a3,b88 <free+0x30>
 b98:	6398                	ld	a4,0(a5)
 b9a:	00e6e463          	bltu	a3,a4,ba2 <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b9e:	fee7eae3          	bltu	a5,a4,b92 <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 ba2:	ff852583          	lw	a1,-8(a0)
 ba6:	6390                	ld	a2,0(a5)
 ba8:	02059813          	slli	a6,a1,0x20
 bac:	01c85713          	srli	a4,a6,0x1c
 bb0:	9736                	add	a4,a4,a3
 bb2:	fae60de3          	beq	a2,a4,b6c <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 bb6:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 bba:	4790                	lw	a2,8(a5)
 bbc:	02061593          	slli	a1,a2,0x20
 bc0:	01c5d713          	srli	a4,a1,0x1c
 bc4:	973e                	add	a4,a4,a5
 bc6:	fae68ae3          	beq	a3,a4,b7a <free+0x22>
    p->s.ptr = bp->s.ptr;
 bca:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 bcc:	00001717          	auipc	a4,0x1
 bd0:	42f73e23          	sd	a5,1084(a4) # 2008 <freep>
}
 bd4:	6422                	ld	s0,8(sp)
 bd6:	0141                	addi	sp,sp,16
 bd8:	8082                	ret

0000000000000bda <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 bda:	7139                	addi	sp,sp,-64
 bdc:	fc06                	sd	ra,56(sp)
 bde:	f822                	sd	s0,48(sp)
 be0:	f426                	sd	s1,40(sp)
 be2:	ec4e                	sd	s3,24(sp)
 be4:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 be6:	02051493          	slli	s1,a0,0x20
 bea:	9081                	srli	s1,s1,0x20
 bec:	04bd                	addi	s1,s1,15
 bee:	8091                	srli	s1,s1,0x4
 bf0:	0014899b          	addiw	s3,s1,1
 bf4:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 bf6:	00001517          	auipc	a0,0x1
 bfa:	41253503          	ld	a0,1042(a0) # 2008 <freep>
 bfe:	c915                	beqz	a0,c32 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 c00:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 c02:	4798                	lw	a4,8(a5)
 c04:	08977a63          	bgeu	a4,s1,c98 <malloc+0xbe>
 c08:	f04a                	sd	s2,32(sp)
 c0a:	e852                	sd	s4,16(sp)
 c0c:	e456                	sd	s5,8(sp)
 c0e:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 c10:	8a4e                	mv	s4,s3
 c12:	0009871b          	sext.w	a4,s3
 c16:	6685                	lui	a3,0x1
 c18:	00d77363          	bgeu	a4,a3,c1e <malloc+0x44>
 c1c:	6a05                	lui	s4,0x1
 c1e:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 c22:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 c26:	00001917          	auipc	s2,0x1
 c2a:	3e290913          	addi	s2,s2,994 # 2008 <freep>
  if (p == SBRK_ERROR)
 c2e:	5afd                	li	s5,-1
 c30:	a081                	j	c70 <malloc+0x96>
 c32:	f04a                	sd	s2,32(sp)
 c34:	e852                	sd	s4,16(sp)
 c36:	e456                	sd	s5,8(sp)
 c38:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 c3a:	00012797          	auipc	a5,0x12
 c3e:	a0e78793          	addi	a5,a5,-1522 # 12648 <base>
 c42:	00001717          	auipc	a4,0x1
 c46:	3cf73323          	sd	a5,966(a4) # 2008 <freep>
 c4a:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 c4c:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 c50:	b7c1                	j	c10 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 c52:	6398                	ld	a4,0(a5)
 c54:	e118                	sd	a4,0(a0)
 c56:	a8a9                	j	cb0 <malloc+0xd6>
  hp->s.size = nu;
 c58:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 c5c:	0541                	addi	a0,a0,16
 c5e:	efbff0ef          	jal	b58 <free>
  return freep;
 c62:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 c66:	c12d                	beqz	a0,cc8 <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 c68:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 c6a:	4798                	lw	a4,8(a5)
 c6c:	02977263          	bgeu	a4,s1,c90 <malloc+0xb6>
    if (p == freep)
 c70:	00093703          	ld	a4,0(s2)
 c74:	853e                	mv	a0,a5
 c76:	fef719e3          	bne	a4,a5,c68 <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 c7a:	8552                	mv	a0,s4
 c7c:	a17ff0ef          	jal	692 <sbrk>
  if (p == SBRK_ERROR)
 c80:	fd551ce3          	bne	a0,s5,c58 <malloc+0x7e>
        return 0;
 c84:	4501                	li	a0,0
 c86:	7902                	ld	s2,32(sp)
 c88:	6a42                	ld	s4,16(sp)
 c8a:	6aa2                	ld	s5,8(sp)
 c8c:	6b02                	ld	s6,0(sp)
 c8e:	a03d                	j	cbc <malloc+0xe2>
 c90:	7902                	ld	s2,32(sp)
 c92:	6a42                	ld	s4,16(sp)
 c94:	6aa2                	ld	s5,8(sp)
 c96:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 c98:	fae48de3          	beq	s1,a4,c52 <malloc+0x78>
        p->s.size -= nunits;
 c9c:	4137073b          	subw	a4,a4,s3
 ca0:	c798                	sw	a4,8(a5)
        p += p->s.size;
 ca2:	02071693          	slli	a3,a4,0x20
 ca6:	01c6d713          	srli	a4,a3,0x1c
 caa:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 cac:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 cb0:	00001717          	auipc	a4,0x1
 cb4:	34a73c23          	sd	a0,856(a4) # 2008 <freep>
      return (void *)(p + 1);
 cb8:	01078513          	addi	a0,a5,16
  }
}
 cbc:	70e2                	ld	ra,56(sp)
 cbe:	7442                	ld	s0,48(sp)
 cc0:	74a2                	ld	s1,40(sp)
 cc2:	69e2                	ld	s3,24(sp)
 cc4:	6121                	addi	sp,sp,64
 cc6:	8082                	ret
 cc8:	7902                	ld	s2,32(sp)
 cca:	6a42                	ld	s4,16(sp)
 ccc:	6aa2                	ld	s5,8(sp)
 cce:	6b02                	ld	s6,0(sp)
 cd0:	b7f5                	j	cbc <malloc+0xe2>
