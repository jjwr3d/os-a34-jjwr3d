
user/_logstress:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:
main(int argc, char **argv)
{
  int fd, n;
  enum { N = 250, SZ = 2000 };

  for (int i = 1; i < argc; i++) {
   0:	4785                	li	a5,1
   2:	0ea7df63          	bge	a5,a0,100 <main+0x100>
{
   6:	7139                	addi	sp,sp,-64
   8:	fc06                	sd	ra,56(sp)
   a:	f822                	sd	s0,48(sp)
   c:	f426                	sd	s1,40(sp)
   e:	f04a                	sd	s2,32(sp)
  10:	ec4e                	sd	s3,24(sp)
  12:	0080                	addi	s0,sp,64
  14:	892a                	mv	s2,a0
  16:	89ae                	mv	s3,a1
  for (int i = 1; i < argc; i++) {
  18:	4485                	li	s1,1
  1a:	a011                	j	1e <main+0x1e>
  1c:	84be                	mv	s1,a5
    int pid1 = fork();
  1e:	6e0000ef          	jal	6fe <fork>
    if (pid1 < 0) {
  22:	00054963          	bltz	a0,34 <main+0x34>
      printf("%s: fork failed\n", argv[0]);
      exit(1);
    }
    if (pid1 == 0) {
  26:	c11d                	beqz	a0,4c <main+0x4c>
  for (int i = 1; i < argc; i++) {
  28:	0014879b          	addiw	a5,s1,1
  2c:	fef918e3          	bne	s2,a5,1c <main+0x1c>
      }
      exit(0);
    }
  }
  int xstatus;
  for (int i = 1; i < argc; i++) {
  30:	4905                	li	s2,1
  32:	a04d                	j	d4 <main+0xd4>
  34:	e852                	sd	s4,16(sp)
      printf("%s: fork failed\n", argv[0]);
  36:	0009b583          	ld	a1,0(s3)
  3a:	00001517          	auipc	a0,0x1
  3e:	ce650513          	addi	a0,a0,-794 # d20 <malloc+0x106>
  42:	325000ef          	jal	b66 <printf>
      exit(1);
  46:	4505                	li	a0,1
  48:	6be000ef          	jal	706 <exit>
  4c:	e852                	sd	s4,16(sp)
      fd = open(argv[i], O_CREATE | O_RDWR);
  4e:	00349a13          	slli	s4,s1,0x3
  52:	9a4e                	add	s4,s4,s3
  54:	20200593          	li	a1,514
  58:	000a3503          	ld	a0,0(s4)
  5c:	6ea000ef          	jal	746 <open>
  60:	892a                	mv	s2,a0
      if (fd < 0) {
  62:	04054163          	bltz	a0,a4 <main+0xa4>
      memset(buf, '0' + i, SZ);
  66:	7d000613          	li	a2,2000
  6a:	0304859b          	addiw	a1,s1,48
  6e:	00002517          	auipc	a0,0x2
  72:	fa250513          	addi	a0,a0,-94 # 2010 <buf>
  76:	47e000ef          	jal	4f4 <memset>
  7a:	0fa00493          	li	s1,250
        if ((n = write(fd, buf, SZ)) != SZ) {
  7e:	00002997          	auipc	s3,0x2
  82:	f9298993          	addi	s3,s3,-110 # 2010 <buf>
  86:	7d000613          	li	a2,2000
  8a:	85ce                	mv	a1,s3
  8c:	854a                	mv	a0,s2
  8e:	698000ef          	jal	726 <write>
  92:	7d000793          	li	a5,2000
  96:	02f51463          	bne	a0,a5,be <main+0xbe>
      for (i = 0; i < N; i++) {
  9a:	34fd                	addiw	s1,s1,-1
  9c:	f4ed                	bnez	s1,86 <main+0x86>
      exit(0);
  9e:	4501                	li	a0,0
  a0:	666000ef          	jal	706 <exit>
        printf("%s: create %s failed\n", argv[0], argv[i]);
  a4:	000a3603          	ld	a2,0(s4)
  a8:	0009b583          	ld	a1,0(s3)
  ac:	00001517          	auipc	a0,0x1
  b0:	c8c50513          	addi	a0,a0,-884 # d38 <malloc+0x11e>
  b4:	2b3000ef          	jal	b66 <printf>
        exit(1);
  b8:	4505                	li	a0,1
  ba:	64c000ef          	jal	706 <exit>
          printf("write failed %d\n", n);
  be:	85aa                	mv	a1,a0
  c0:	00001517          	auipc	a0,0x1
  c4:	c9050513          	addi	a0,a0,-880 # d50 <malloc+0x136>
  c8:	29f000ef          	jal	b66 <printf>
          exit(1);
  cc:	4505                	li	a0,1
  ce:	638000ef          	jal	706 <exit>
  d2:	893e                	mv	s2,a5
    wait(&xstatus);
  d4:	fcc40513          	addi	a0,s0,-52
  d8:	636000ef          	jal	70e <wait>
    if (xstatus != 0)
  dc:	fcc42503          	lw	a0,-52(s0)
  e0:	ed09                	bnez	a0,fa <main+0xfa>
  for (int i = 1; i < argc; i++) {
  e2:	0019079b          	addiw	a5,s2,1
  e6:	ff2496e3          	bne	s1,s2,d2 <main+0xd2>
      exit(xstatus);
  }
  return 0;
}
  ea:	4501                	li	a0,0
  ec:	70e2                	ld	ra,56(sp)
  ee:	7442                	ld	s0,48(sp)
  f0:	74a2                	ld	s1,40(sp)
  f2:	7902                	ld	s2,32(sp)
  f4:	69e2                	ld	s3,24(sp)
  f6:	6121                	addi	sp,sp,64
  f8:	8082                	ret
  fa:	e852                	sd	s4,16(sp)
      exit(xstatus);
  fc:	60a000ef          	jal	706 <exit>
}
 100:	4501                	li	a0,0
 102:	8082                	ret

0000000000000104 <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
 104:	1141                	addi	sp,sp,-16
 106:	e422                	sd	s0,8(sp)
 108:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
 10a:	00004797          	auipc	a5,0x4
 10e:	1807a323          	sw	zero,390(a5) # 4290 <threads+0x2088>
 112:	00006797          	auipc	a5,0x6
 116:	2007a323          	sw	zero,518(a5) # 6318 <threads+0x4110>
 11a:	00008797          	auipc	a5,0x8
 11e:	2807a323          	sw	zero,646(a5) # 83a0 <threads+0x6198>
 122:	0000a797          	auipc	a5,0xa
 126:	3007a323          	sw	zero,774(a5) # a428 <threads+0x8220>
 12a:	0000c797          	auipc	a5,0xc
 12e:	3807a323          	sw	zero,902(a5) # c4b0 <threads+0xa2a8>
 132:	0000e797          	auipc	a5,0xe
 136:	4007a323          	sw	zero,1030(a5) # e538 <threads+0xc330>
 13a:	00010797          	auipc	a5,0x10
 13e:	4807a323          	sw	zero,1158(a5) # 105c0 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
 142:	4785                	li	a5,1
 144:	00002717          	auipc	a4,0x2
 148:	0cf72223          	sw	a5,196(a4) # 2208 <threads>
  current_tid = 0;
 14c:	00002797          	auipc	a5,0x2
 150:	ea07aa23          	sw	zero,-332(a5) # 2000 <current_tid>
}
 154:	6422                	ld	s0,8(sp)
 156:	0141                	addi	sp,sp,16
 158:	8082                	ret

000000000000015a <thread_self>:

int
thread_self(void)
{
 15a:	1141                	addi	sp,sp,-16
 15c:	e422                	sd	s0,8(sp)
 15e:	0800                	addi	s0,sp,16
  return current_tid;
}
 160:	00002517          	auipc	a0,0x2
 164:	ea052503          	lw	a0,-352(a0) # 2000 <current_tid>
 168:	6422                	ld	s0,8(sp)
 16a:	0141                	addi	sp,sp,16
 16c:	8082                	ret

000000000000016e <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
 16e:	7139                	addi	sp,sp,-64
 170:	fc06                	sd	ra,56(sp)
 172:	f822                	sd	s0,48(sp)
 174:	f426                	sd	s1,40(sp)
 176:	f04a                	sd	s2,32(sp)
 178:	ec4e                	sd	s3,24(sp)
 17a:	e852                	sd	s4,16(sp)
 17c:	e456                	sd	s5,8(sp)
 17e:	e05a                	sd	s6,0(sp)
 180:	0080                	addi	s0,sp,64
 182:	8aaa                	mv	s5,a0
 184:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
 186:	00004797          	auipc	a5,0x4
 18a:	10a78793          	addi	a5,a5,266 # 4290 <threads+0x2088>
 18e:	4485                	li	s1,1
 190:	6689                	lui	a3,0x2
 192:	08868693          	addi	a3,a3,136 # 2088 <buf+0x78>
 196:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
 198:	4398                	lw	a4,0(a5)
 19a:	c719                	beqz	a4,1a8 <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
 19c:	2485                	addiw	s1,s1,1
 19e:	97b6                	add	a5,a5,a3
 1a0:	fec49ce3          	bne	s1,a2,198 <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 1a4:	54fd                	li	s1,-1
 1a6:	a0b9                	j	1f4 <thread_create+0x86>
  if (tid < 0) {
 1a8:	0604c163          	bltz	s1,20a <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 1ac:	6989                	lui	s3,0x2
 1ae:	08898993          	addi	s3,s3,136 # 2088 <buf+0x78>
 1b2:	03348933          	mul	s2,s1,s3
 1b6:	00890513          	addi	a0,s2,8
 1ba:	00002a17          	auipc	s4,0x2
 1be:	04ea0a13          	addi	s4,s4,78 # 2208 <threads>
 1c2:	07000613          	li	a2,112
 1c6:	4581                	li	a1,0
 1c8:	9552                	add	a0,a0,s4
 1ca:	32a000ef          	jal	4f4 <memset>
  t->fn = fn;
 1ce:	012a07b3          	add	a5,s4,s2
 1d2:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 1d6:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 1da:	994e                	add	s2,s2,s3
 1dc:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 1de:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 1e2:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 1e6:	00000717          	auipc	a4,0x0
 1ea:	12070713          	addi	a4,a4,288 # 306 <thread_entry>
 1ee:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 1f0:	4709                	li	a4,2
 1f2:	c398                	sw	a4,0(a5)

  return tid;
}
 1f4:	8526                	mv	a0,s1
 1f6:	70e2                	ld	ra,56(sp)
 1f8:	7442                	ld	s0,48(sp)
 1fa:	74a2                	ld	s1,40(sp)
 1fc:	7902                	ld	s2,32(sp)
 1fe:	69e2                	ld	s3,24(sp)
 200:	6a42                	ld	s4,16(sp)
 202:	6aa2                	ld	s5,8(sp)
 204:	6b02                	ld	s6,0(sp)
 206:	6121                	addi	sp,sp,64
 208:	8082                	ret
    return -1;
 20a:	54fd                	li	s1,-1
 20c:	b7e5                	j	1f4 <thread_create+0x86>

000000000000020e <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 20e:	00002817          	auipc	a6,0x2
 212:	df282803          	lw	a6,-526(a6) # 2000 <current_tid>
 216:	0018071b          	addiw	a4,a6,1
 21a:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 21e:	00002897          	auipc	a7,0x2
 222:	fea88893          	addi	a7,a7,-22 # 2208 <threads>
 226:	6609                	lui	a2,0x2
 228:	08860613          	addi	a2,a2,136 # 2088 <buf+0x78>
 22c:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 22e:	41f7569b          	sraiw	a3,a4,0x1f
 232:	01d6d69b          	srliw	a3,a3,0x1d
 236:	00e687bb          	addw	a5,a3,a4
 23a:	8b9d                	andi	a5,a5,7
 23c:	9f95                	subw	a5,a5,a3
 23e:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 242:	02c586b3          	mul	a3,a1,a2
 246:	96c6                	add	a3,a3,a7
 248:	4294                	lw	a3,0(a3)
 24a:	00a68663          	beq	a3,a0,256 <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 24e:	2705                	addiw	a4,a4,1
 250:	fc671fe3          	bne	a4,t1,22e <thread_yield+0x20>
 254:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 256:	0605ce63          	bltz	a1,2d2 <thread_yield+0xc4>
{
 25a:	1141                	addi	sp,sp,-16
 25c:	e406                	sd	ra,8(sp)
 25e:	e022                	sd	s0,0(sp)
 260:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 262:	6709                	lui	a4,0x2
 264:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 268:	02e80733          	mul	a4,a6,a4
 26c:	00002697          	auipc	a3,0x2
 270:	f9c68693          	addi	a3,a3,-100 # 2208 <threads>
 274:	9736                	add	a4,a4,a3
 276:	4314                	lw	a3,0(a4)
 278:	4705                	li	a4,1
 27a:	02e68f63          	beq	a3,a4,2b8 <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 27e:	00002517          	auipc	a0,0x2
 282:	f8a50513          	addi	a0,a0,-118 # 2208 <threads>
 286:	6709                	lui	a4,0x2
 288:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 28c:	02e585b3          	mul	a1,a1,a4
 290:	00b506b3          	add	a3,a0,a1
 294:	4605                	li	a2,1
 296:	c290                	sw	a2,0(a3)
  current_tid = next;
 298:	00002697          	auipc	a3,0x2
 29c:	d6f6a423          	sw	a5,-664(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 2a0:	05a1                	addi	a1,a1,8
 2a2:	02e80833          	mul	a6,a6,a4
 2a6:	0821                	addi	a6,a6,8
 2a8:	95aa                	add	a1,a1,a0
 2aa:	9542                	add	a0,a0,a6
 2ac:	15c000ef          	jal	408 <thread_switch>
}
 2b0:	60a2                	ld	ra,8(sp)
 2b2:	6402                	ld	s0,0(sp)
 2b4:	0141                	addi	sp,sp,16
 2b6:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 2b8:	6709                	lui	a4,0x2
 2ba:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 2be:	02e80733          	mul	a4,a6,a4
 2c2:	00002697          	auipc	a3,0x2
 2c6:	f4668693          	addi	a3,a3,-186 # 2208 <threads>
 2ca:	9736                	add	a4,a4,a3
 2cc:	4689                	li	a3,2
 2ce:	c314                	sw	a3,0(a4)
 2d0:	b77d                	j	27e <thread_yield+0x70>
 2d2:	8082                	ret

00000000000002d4 <thread_exit>:

void
thread_exit(void)
{
 2d4:	1141                	addi	sp,sp,-16
 2d6:	e406                	sd	ra,8(sp)
 2d8:	e022                	sd	s0,0(sp)
 2da:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 2dc:	00002717          	auipc	a4,0x2
 2e0:	d2472703          	lw	a4,-732(a4) # 2000 <current_tid>
 2e4:	6789                	lui	a5,0x2
 2e6:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 2ea:	02f70733          	mul	a4,a4,a5
 2ee:	00002797          	auipc	a5,0x2
 2f2:	f1a78793          	addi	a5,a5,-230 # 2208 <threads>
 2f6:	97ba                	add	a5,a5,a4
 2f8:	470d                	li	a4,3
 2fa:	c398                	sw	a4,0(a5)
  thread_yield();
 2fc:	f13ff0ef          	jal	20e <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 300:	4501                	li	a0,0
 302:	404000ef          	jal	706 <exit>

0000000000000306 <thread_entry>:
{
 306:	1141                	addi	sp,sp,-16
 308:	e406                	sd	ra,8(sp)
 30a:	e022                	sd	s0,0(sp)
 30c:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 30e:	00002717          	auipc	a4,0x2
 312:	cf272703          	lw	a4,-782(a4) # 2000 <current_tid>
  t->fn(t->arg);
 316:	6789                	lui	a5,0x2
 318:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 31c:	02f70733          	mul	a4,a4,a5
 320:	00002797          	auipc	a5,0x2
 324:	ee878793          	addi	a5,a5,-280 # 2208 <threads>
 328:	97ba                	add	a5,a5,a4
 32a:	7fb8                	ld	a4,120(a5)
 32c:	63c8                	ld	a0,128(a5)
 32e:	9702                	jalr	a4
  thread_exit();
 330:	fa5ff0ef          	jal	2d4 <thread_exit>

0000000000000334 <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 334:	479d                	li	a5,7
 336:	08a7e363          	bltu	a5,a0,3bc <thread_join+0x88>
{
 33a:	7179                	addi	sp,sp,-48
 33c:	f406                	sd	ra,40(sp)
 33e:	f022                	sd	s0,32(sp)
 340:	e44e                	sd	s3,8(sp)
 342:	1800                	addi	s0,sp,48
 344:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 346:	00002797          	auipc	a5,0x2
 34a:	cba7a783          	lw	a5,-838(a5) # 2000 <current_tid>
 34e:	06a78963          	beq	a5,a0,3c0 <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 352:	6789                	lui	a5,0x2
 354:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 358:	02f507b3          	mul	a5,a0,a5
 35c:	00002717          	auipc	a4,0x2
 360:	eac70713          	addi	a4,a4,-340 # 2208 <threads>
 364:	97ba                	add	a5,a5,a4
 366:	439c                	lw	a5,0(a5)
 368:	cfb1                	beqz	a5,3c4 <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 36a:	470d                	li	a4,3
 36c:	02e78663          	beq	a5,a4,398 <thread_join+0x64>
 370:	ec26                	sd	s1,24(sp)
 372:	e84a                	sd	s2,16(sp)
 374:	6789                	lui	a5,0x2
 376:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 37a:	02f507b3          	mul	a5,a0,a5
 37e:	00002497          	auipc	s1,0x2
 382:	e8a48493          	addi	s1,s1,-374 # 2208 <threads>
 386:	94be                	add	s1,s1,a5
 388:	490d                	li	s2,3
    thread_yield();
 38a:	e85ff0ef          	jal	20e <thread_yield>
  while (threads[tid].state != T_EXITED) {
 38e:	409c                	lw	a5,0(s1)
 390:	ff279de3          	bne	a5,s2,38a <thread_join+0x56>
 394:	64e2                	ld	s1,24(sp)
 396:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 398:	6789                	lui	a5,0x2
 39a:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 39e:	02f989b3          	mul	s3,s3,a5
 3a2:	00002797          	auipc	a5,0x2
 3a6:	e6678793          	addi	a5,a5,-410 # 2208 <threads>
 3aa:	97ce                	add	a5,a5,s3
 3ac:	0007a023          	sw	zero,0(a5)
  return 0;
 3b0:	4501                	li	a0,0
}
 3b2:	70a2                	ld	ra,40(sp)
 3b4:	7402                	ld	s0,32(sp)
 3b6:	69a2                	ld	s3,8(sp)
 3b8:	6145                	addi	sp,sp,48
 3ba:	8082                	ret
    return -1;
 3bc:	557d                	li	a0,-1
}
 3be:	8082                	ret
    return -1;
 3c0:	557d                	li	a0,-1
 3c2:	bfc5                	j	3b2 <thread_join+0x7e>
    return -1;
 3c4:	557d                	li	a0,-1
 3c6:	b7f5                	j	3b2 <thread_join+0x7e>

00000000000003c8 <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 3c8:	1101                	addi	sp,sp,-32
 3ca:	ec06                	sd	ra,24(sp)
 3cc:	e822                	sd	s0,16(sp)
 3ce:	e426                	sd	s1,8(sp)
 3d0:	e04a                	sd	s2,0(sp)
 3d2:	1000                	addi	s0,sp,32
 3d4:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 3d6:	4905                	li	s2,1
 3d8:	a019                	j	3de <mutex_lock+0x16>
    thread_yield();
 3da:	e35ff0ef          	jal	20e <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 3de:	87ca                	mv	a5,s2
 3e0:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 3e4:	2781                	sext.w	a5,a5
 3e6:	fbf5                	bnez	a5,3da <mutex_lock+0x12>
  }
}
 3e8:	60e2                	ld	ra,24(sp)
 3ea:	6442                	ld	s0,16(sp)
 3ec:	64a2                	ld	s1,8(sp)
 3ee:	6902                	ld	s2,0(sp)
 3f0:	6105                	addi	sp,sp,32
 3f2:	8082                	ret

00000000000003f4 <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 3f4:	1141                	addi	sp,sp,-16
 3f6:	e422                	sd	s0,8(sp)
 3f8:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 3fa:	0310000f          	fence	rw,w
 3fe:	00052023          	sw	zero,0(a0)
}
 402:	6422                	ld	s0,8(sp)
 404:	0141                	addi	sp,sp,16
 406:	8082                	ret

0000000000000408 <thread_switch>:
 408:	00153023          	sd	ra,0(a0)
 40c:	00253423          	sd	sp,8(a0)
 410:	e900                	sd	s0,16(a0)
 412:	ed04                	sd	s1,24(a0)
 414:	03253023          	sd	s2,32(a0)
 418:	03353423          	sd	s3,40(a0)
 41c:	03453823          	sd	s4,48(a0)
 420:	03553c23          	sd	s5,56(a0)
 424:	05653023          	sd	s6,64(a0)
 428:	05753423          	sd	s7,72(a0)
 42c:	05853823          	sd	s8,80(a0)
 430:	05953c23          	sd	s9,88(a0)
 434:	07a53023          	sd	s10,96(a0)
 438:	07b53423          	sd	s11,104(a0)
 43c:	0005b083          	ld	ra,0(a1)
 440:	0085b103          	ld	sp,8(a1)
 444:	6980                	ld	s0,16(a1)
 446:	6d84                	ld	s1,24(a1)
 448:	0205b903          	ld	s2,32(a1)
 44c:	0285b983          	ld	s3,40(a1)
 450:	0305ba03          	ld	s4,48(a1)
 454:	0385ba83          	ld	s5,56(a1)
 458:	0405bb03          	ld	s6,64(a1)
 45c:	0485bb83          	ld	s7,72(a1)
 460:	0505bc03          	ld	s8,80(a1)
 464:	0585bc83          	ld	s9,88(a1)
 468:	0605bd03          	ld	s10,96(a1)
 46c:	0685bd83          	ld	s11,104(a1)
 470:	8082                	ret

0000000000000472 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 472:	1141                	addi	sp,sp,-16
 474:	e406                	sd	ra,8(sp)
 476:	e022                	sd	s0,0(sp)
 478:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 47a:	b87ff0ef          	jal	0 <main>
  exit(r);
 47e:	288000ef          	jal	706 <exit>

0000000000000482 <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 482:	1141                	addi	sp,sp,-16
 484:	e422                	sd	s0,8(sp)
 486:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 488:	87aa                	mv	a5,a0
 48a:	0585                	addi	a1,a1,1
 48c:	0785                	addi	a5,a5,1
 48e:	fff5c703          	lbu	a4,-1(a1)
 492:	fee78fa3          	sb	a4,-1(a5)
 496:	fb75                	bnez	a4,48a <strcpy+0x8>
    ;
  return os;
}
 498:	6422                	ld	s0,8(sp)
 49a:	0141                	addi	sp,sp,16
 49c:	8082                	ret

000000000000049e <strcmp>:

int
strcmp(const char *p, const char *q)
{
 49e:	1141                	addi	sp,sp,-16
 4a0:	e422                	sd	s0,8(sp)
 4a2:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 4a4:	00054783          	lbu	a5,0(a0)
 4a8:	cb91                	beqz	a5,4bc <strcmp+0x1e>
 4aa:	0005c703          	lbu	a4,0(a1)
 4ae:	00f71763          	bne	a4,a5,4bc <strcmp+0x1e>
    p++, q++;
 4b2:	0505                	addi	a0,a0,1
 4b4:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 4b6:	00054783          	lbu	a5,0(a0)
 4ba:	fbe5                	bnez	a5,4aa <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 4bc:	0005c503          	lbu	a0,0(a1)
}
 4c0:	40a7853b          	subw	a0,a5,a0
 4c4:	6422                	ld	s0,8(sp)
 4c6:	0141                	addi	sp,sp,16
 4c8:	8082                	ret

00000000000004ca <strlen>:

uint
strlen(const char *s)
{
 4ca:	1141                	addi	sp,sp,-16
 4cc:	e422                	sd	s0,8(sp)
 4ce:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 4d0:	00054783          	lbu	a5,0(a0)
 4d4:	cf91                	beqz	a5,4f0 <strlen+0x26>
 4d6:	0505                	addi	a0,a0,1
 4d8:	87aa                	mv	a5,a0
 4da:	86be                	mv	a3,a5
 4dc:	0785                	addi	a5,a5,1
 4de:	fff7c703          	lbu	a4,-1(a5)
 4e2:	ff65                	bnez	a4,4da <strlen+0x10>
 4e4:	40a6853b          	subw	a0,a3,a0
 4e8:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 4ea:	6422                	ld	s0,8(sp)
 4ec:	0141                	addi	sp,sp,16
 4ee:	8082                	ret
  for (n = 0; s[n]; n++)
 4f0:	4501                	li	a0,0
 4f2:	bfe5                	j	4ea <strlen+0x20>

00000000000004f4 <memset>:

void *
memset(void *dst, int c, uint n)
{
 4f4:	1141                	addi	sp,sp,-16
 4f6:	e422                	sd	s0,8(sp)
 4f8:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 4fa:	ca19                	beqz	a2,510 <memset+0x1c>
 4fc:	87aa                	mv	a5,a0
 4fe:	1602                	slli	a2,a2,0x20
 500:	9201                	srli	a2,a2,0x20
 502:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 506:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 50a:	0785                	addi	a5,a5,1
 50c:	fee79de3          	bne	a5,a4,506 <memset+0x12>
  }
  return dst;
}
 510:	6422                	ld	s0,8(sp)
 512:	0141                	addi	sp,sp,16
 514:	8082                	ret

0000000000000516 <strchr>:

char *
strchr(const char *s, char c)
{
 516:	1141                	addi	sp,sp,-16
 518:	e422                	sd	s0,8(sp)
 51a:	0800                	addi	s0,sp,16
  for (; *s; s++)
 51c:	00054783          	lbu	a5,0(a0)
 520:	cb99                	beqz	a5,536 <strchr+0x20>
    if (*s == c)
 522:	00f58763          	beq	a1,a5,530 <strchr+0x1a>
  for (; *s; s++)
 526:	0505                	addi	a0,a0,1
 528:	00054783          	lbu	a5,0(a0)
 52c:	fbfd                	bnez	a5,522 <strchr+0xc>
      return (char *)s;
  return 0;
 52e:	4501                	li	a0,0
}
 530:	6422                	ld	s0,8(sp)
 532:	0141                	addi	sp,sp,16
 534:	8082                	ret
  return 0;
 536:	4501                	li	a0,0
 538:	bfe5                	j	530 <strchr+0x1a>

000000000000053a <gets>:

char *
gets(char *buf, int max)
{
 53a:	711d                	addi	sp,sp,-96
 53c:	ec86                	sd	ra,88(sp)
 53e:	e8a2                	sd	s0,80(sp)
 540:	e4a6                	sd	s1,72(sp)
 542:	e0ca                	sd	s2,64(sp)
 544:	fc4e                	sd	s3,56(sp)
 546:	f852                	sd	s4,48(sp)
 548:	f456                	sd	s5,40(sp)
 54a:	f05a                	sd	s6,32(sp)
 54c:	ec5e                	sd	s7,24(sp)
 54e:	1080                	addi	s0,sp,96
 550:	8baa                	mv	s7,a0
 552:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 554:	892a                	mv	s2,a0
 556:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 558:	4aa9                	li	s5,10
 55a:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 55c:	89a6                	mv	s3,s1
 55e:	2485                	addiw	s1,s1,1
 560:	0344d663          	bge	s1,s4,58c <gets+0x52>
    cc = read(0, &c, 1);
 564:	4605                	li	a2,1
 566:	faf40593          	addi	a1,s0,-81
 56a:	4501                	li	a0,0
 56c:	1b2000ef          	jal	71e <read>
    if (cc < 1)
 570:	00a05e63          	blez	a0,58c <gets+0x52>
    buf[i++] = c;
 574:	faf44783          	lbu	a5,-81(s0)
 578:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 57c:	01578763          	beq	a5,s5,58a <gets+0x50>
 580:	0905                	addi	s2,s2,1
 582:	fd679de3          	bne	a5,s6,55c <gets+0x22>
    buf[i++] = c;
 586:	89a6                	mv	s3,s1
 588:	a011                	j	58c <gets+0x52>
 58a:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 58c:	99de                	add	s3,s3,s7
 58e:	00098023          	sb	zero,0(s3)
  return buf;
}
 592:	855e                	mv	a0,s7
 594:	60e6                	ld	ra,88(sp)
 596:	6446                	ld	s0,80(sp)
 598:	64a6                	ld	s1,72(sp)
 59a:	6906                	ld	s2,64(sp)
 59c:	79e2                	ld	s3,56(sp)
 59e:	7a42                	ld	s4,48(sp)
 5a0:	7aa2                	ld	s5,40(sp)
 5a2:	7b02                	ld	s6,32(sp)
 5a4:	6be2                	ld	s7,24(sp)
 5a6:	6125                	addi	sp,sp,96
 5a8:	8082                	ret

00000000000005aa <stat>:

int
stat(const char *n, struct stat *st)
{
 5aa:	1101                	addi	sp,sp,-32
 5ac:	ec06                	sd	ra,24(sp)
 5ae:	e822                	sd	s0,16(sp)
 5b0:	e04a                	sd	s2,0(sp)
 5b2:	1000                	addi	s0,sp,32
 5b4:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 5b6:	4581                	li	a1,0
 5b8:	18e000ef          	jal	746 <open>
  if (fd < 0)
 5bc:	02054263          	bltz	a0,5e0 <stat+0x36>
 5c0:	e426                	sd	s1,8(sp)
 5c2:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 5c4:	85ca                	mv	a1,s2
 5c6:	198000ef          	jal	75e <fstat>
 5ca:	892a                	mv	s2,a0
  close(fd);
 5cc:	8526                	mv	a0,s1
 5ce:	160000ef          	jal	72e <close>
  return r;
 5d2:	64a2                	ld	s1,8(sp)
}
 5d4:	854a                	mv	a0,s2
 5d6:	60e2                	ld	ra,24(sp)
 5d8:	6442                	ld	s0,16(sp)
 5da:	6902                	ld	s2,0(sp)
 5dc:	6105                	addi	sp,sp,32
 5de:	8082                	ret
    return -1;
 5e0:	597d                	li	s2,-1
 5e2:	bfcd                	j	5d4 <stat+0x2a>

00000000000005e4 <atoi>:

int
atoi(const char *s)
{
 5e4:	1141                	addi	sp,sp,-16
 5e6:	e422                	sd	s0,8(sp)
 5e8:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 5ea:	00054683          	lbu	a3,0(a0)
 5ee:	fd06879b          	addiw	a5,a3,-48
 5f2:	0ff7f793          	zext.b	a5,a5
 5f6:	4625                	li	a2,9
 5f8:	02f66863          	bltu	a2,a5,628 <atoi+0x44>
 5fc:	872a                	mv	a4,a0
  n = 0;
 5fe:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 600:	0705                	addi	a4,a4,1
 602:	0025179b          	slliw	a5,a0,0x2
 606:	9fa9                	addw	a5,a5,a0
 608:	0017979b          	slliw	a5,a5,0x1
 60c:	9fb5                	addw	a5,a5,a3
 60e:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 612:	00074683          	lbu	a3,0(a4)
 616:	fd06879b          	addiw	a5,a3,-48
 61a:	0ff7f793          	zext.b	a5,a5
 61e:	fef671e3          	bgeu	a2,a5,600 <atoi+0x1c>
  return n;
}
 622:	6422                	ld	s0,8(sp)
 624:	0141                	addi	sp,sp,16
 626:	8082                	ret
  n = 0;
 628:	4501                	li	a0,0
 62a:	bfe5                	j	622 <atoi+0x3e>

000000000000062c <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 62c:	1141                	addi	sp,sp,-16
 62e:	e422                	sd	s0,8(sp)
 630:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 632:	02b57463          	bgeu	a0,a1,65a <memmove+0x2e>
    while (n-- > 0)
 636:	00c05f63          	blez	a2,654 <memmove+0x28>
 63a:	1602                	slli	a2,a2,0x20
 63c:	9201                	srli	a2,a2,0x20
 63e:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 642:	872a                	mv	a4,a0
      *dst++ = *src++;
 644:	0585                	addi	a1,a1,1
 646:	0705                	addi	a4,a4,1
 648:	fff5c683          	lbu	a3,-1(a1)
 64c:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 650:	fef71ae3          	bne	a4,a5,644 <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 654:	6422                	ld	s0,8(sp)
 656:	0141                	addi	sp,sp,16
 658:	8082                	ret
    dst += n;
 65a:	00c50733          	add	a4,a0,a2
    src += n;
 65e:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 660:	fec05ae3          	blez	a2,654 <memmove+0x28>
 664:	fff6079b          	addiw	a5,a2,-1
 668:	1782                	slli	a5,a5,0x20
 66a:	9381                	srli	a5,a5,0x20
 66c:	fff7c793          	not	a5,a5
 670:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 672:	15fd                	addi	a1,a1,-1
 674:	177d                	addi	a4,a4,-1
 676:	0005c683          	lbu	a3,0(a1)
 67a:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 67e:	fee79ae3          	bne	a5,a4,672 <memmove+0x46>
 682:	bfc9                	j	654 <memmove+0x28>

0000000000000684 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 684:	1141                	addi	sp,sp,-16
 686:	e422                	sd	s0,8(sp)
 688:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 68a:	ca05                	beqz	a2,6ba <memcmp+0x36>
 68c:	fff6069b          	addiw	a3,a2,-1
 690:	1682                	slli	a3,a3,0x20
 692:	9281                	srli	a3,a3,0x20
 694:	0685                	addi	a3,a3,1
 696:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 698:	00054783          	lbu	a5,0(a0)
 69c:	0005c703          	lbu	a4,0(a1)
 6a0:	00e79863          	bne	a5,a4,6b0 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 6a4:	0505                	addi	a0,a0,1
    p2++;
 6a6:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 6a8:	fed518e3          	bne	a0,a3,698 <memcmp+0x14>
  }
  return 0;
 6ac:	4501                	li	a0,0
 6ae:	a019                	j	6b4 <memcmp+0x30>
      return *p1 - *p2;
 6b0:	40e7853b          	subw	a0,a5,a4
}
 6b4:	6422                	ld	s0,8(sp)
 6b6:	0141                	addi	sp,sp,16
 6b8:	8082                	ret
  return 0;
 6ba:	4501                	li	a0,0
 6bc:	bfe5                	j	6b4 <memcmp+0x30>

00000000000006be <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 6be:	1141                	addi	sp,sp,-16
 6c0:	e406                	sd	ra,8(sp)
 6c2:	e022                	sd	s0,0(sp)
 6c4:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 6c6:	f67ff0ef          	jal	62c <memmove>
}
 6ca:	60a2                	ld	ra,8(sp)
 6cc:	6402                	ld	s0,0(sp)
 6ce:	0141                	addi	sp,sp,16
 6d0:	8082                	ret

00000000000006d2 <sbrk>:

char *
sbrk(int n)
{
 6d2:	1141                	addi	sp,sp,-16
 6d4:	e406                	sd	ra,8(sp)
 6d6:	e022                	sd	s0,0(sp)
 6d8:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 6da:	4585                	li	a1,1
 6dc:	0b2000ef          	jal	78e <sys_sbrk>
}
 6e0:	60a2                	ld	ra,8(sp)
 6e2:	6402                	ld	s0,0(sp)
 6e4:	0141                	addi	sp,sp,16
 6e6:	8082                	ret

00000000000006e8 <sbrklazy>:

char *
sbrklazy(int n)
{
 6e8:	1141                	addi	sp,sp,-16
 6ea:	e406                	sd	ra,8(sp)
 6ec:	e022                	sd	s0,0(sp)
 6ee:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 6f0:	4589                	li	a1,2
 6f2:	09c000ef          	jal	78e <sys_sbrk>
}
 6f6:	60a2                	ld	ra,8(sp)
 6f8:	6402                	ld	s0,0(sp)
 6fa:	0141                	addi	sp,sp,16
 6fc:	8082                	ret

00000000000006fe <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 6fe:	4885                	li	a7,1
 ecall
 700:	00000073          	ecall
 ret
 704:	8082                	ret

0000000000000706 <exit>:
.global exit
exit:
 li a7, SYS_exit
 706:	4889                	li	a7,2
 ecall
 708:	00000073          	ecall
 ret
 70c:	8082                	ret

000000000000070e <wait>:
.global wait
wait:
 li a7, SYS_wait
 70e:	488d                	li	a7,3
 ecall
 710:	00000073          	ecall
 ret
 714:	8082                	ret

0000000000000716 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 716:	4891                	li	a7,4
 ecall
 718:	00000073          	ecall
 ret
 71c:	8082                	ret

000000000000071e <read>:
.global read
read:
 li a7, SYS_read
 71e:	4895                	li	a7,5
 ecall
 720:	00000073          	ecall
 ret
 724:	8082                	ret

0000000000000726 <write>:
.global write
write:
 li a7, SYS_write
 726:	48c1                	li	a7,16
 ecall
 728:	00000073          	ecall
 ret
 72c:	8082                	ret

000000000000072e <close>:
.global close
close:
 li a7, SYS_close
 72e:	48d5                	li	a7,21
 ecall
 730:	00000073          	ecall
 ret
 734:	8082                	ret

0000000000000736 <kill>:
.global kill
kill:
 li a7, SYS_kill
 736:	4899                	li	a7,6
 ecall
 738:	00000073          	ecall
 ret
 73c:	8082                	ret

000000000000073e <exec>:
.global exec
exec:
 li a7, SYS_exec
 73e:	489d                	li	a7,7
 ecall
 740:	00000073          	ecall
 ret
 744:	8082                	ret

0000000000000746 <open>:
.global open
open:
 li a7, SYS_open
 746:	48bd                	li	a7,15
 ecall
 748:	00000073          	ecall
 ret
 74c:	8082                	ret

000000000000074e <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 74e:	48c5                	li	a7,17
 ecall
 750:	00000073          	ecall
 ret
 754:	8082                	ret

0000000000000756 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 756:	48c9                	li	a7,18
 ecall
 758:	00000073          	ecall
 ret
 75c:	8082                	ret

000000000000075e <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 75e:	48a1                	li	a7,8
 ecall
 760:	00000073          	ecall
 ret
 764:	8082                	ret

0000000000000766 <link>:
.global link
link:
 li a7, SYS_link
 766:	48cd                	li	a7,19
 ecall
 768:	00000073          	ecall
 ret
 76c:	8082                	ret

000000000000076e <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 76e:	48d1                	li	a7,20
 ecall
 770:	00000073          	ecall
 ret
 774:	8082                	ret

0000000000000776 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 776:	48a5                	li	a7,9
 ecall
 778:	00000073          	ecall
 ret
 77c:	8082                	ret

000000000000077e <dup>:
.global dup
dup:
 li a7, SYS_dup
 77e:	48a9                	li	a7,10
 ecall
 780:	00000073          	ecall
 ret
 784:	8082                	ret

0000000000000786 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 786:	48ad                	li	a7,11
 ecall
 788:	00000073          	ecall
 ret
 78c:	8082                	ret

000000000000078e <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 78e:	48b1                	li	a7,12
 ecall
 790:	00000073          	ecall
 ret
 794:	8082                	ret

0000000000000796 <pause>:
.global pause
pause:
 li a7, SYS_pause
 796:	48b5                	li	a7,13
 ecall
 798:	00000073          	ecall
 ret
 79c:	8082                	ret

000000000000079e <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 79e:	48b9                	li	a7,14
 ecall
 7a0:	00000073          	ecall
 ret
 7a4:	8082                	ret

00000000000007a6 <sync>:
.global sync
sync:
 li a7, SYS_sync
 7a6:	48d9                	li	a7,22
 ecall
 7a8:	00000073          	ecall
 ret
 7ac:	8082                	ret

00000000000007ae <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 7ae:	48e5                	li	a7,25
 ecall
 7b0:	00000073          	ecall
 ret
 7b4:	8082                	ret

00000000000007b6 <trace>:
.global trace
trace:
 li a7, SYS_trace
 7b6:	48f1                	li	a7,28
 ecall
 7b8:	00000073          	ecall
 ret
 7bc:	8082                	ret

00000000000007be <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 7be:	48e9                	li	a7,26
 ecall
 7c0:	00000073          	ecall
 ret
 7c4:	8082                	ret

00000000000007c6 <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 7c6:	48ed                	li	a7,27
 ecall
 7c8:	00000073          	ecall
 ret
 7cc:	8082                	ret

00000000000007ce <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 7ce:	48dd                	li	a7,23
 ecall
 7d0:	00000073          	ecall
 ret
 7d4:	8082                	ret

00000000000007d6 <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 7d6:	48e1                	li	a7,24
 ecall
 7d8:	00000073          	ecall
 ret
 7dc:	8082                	ret

00000000000007de <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 7de:	1101                	addi	sp,sp,-32
 7e0:	ec06                	sd	ra,24(sp)
 7e2:	e822                	sd	s0,16(sp)
 7e4:	1000                	addi	s0,sp,32
 7e6:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 7ea:	4605                	li	a2,1
 7ec:	fef40593          	addi	a1,s0,-17
 7f0:	f37ff0ef          	jal	726 <write>
}
 7f4:	60e2                	ld	ra,24(sp)
 7f6:	6442                	ld	s0,16(sp)
 7f8:	6105                	addi	sp,sp,32
 7fa:	8082                	ret

00000000000007fc <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 7fc:	715d                	addi	sp,sp,-80
 7fe:	e486                	sd	ra,72(sp)
 800:	e0a2                	sd	s0,64(sp)
 802:	f84a                	sd	s2,48(sp)
 804:	0880                	addi	s0,sp,80
 806:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 808:	c299                	beqz	a3,80e <printint+0x12>
 80a:	0805c363          	bltz	a1,890 <printint+0x94>
  neg = 0;
 80e:	4881                	li	a7,0
 810:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 814:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 816:	00000517          	auipc	a0,0x0
 81a:	55a50513          	addi	a0,a0,1370 # d70 <digits>
 81e:	883e                	mv	a6,a5
 820:	2785                	addiw	a5,a5,1
 822:	02c5f733          	remu	a4,a1,a2
 826:	972a                	add	a4,a4,a0
 828:	00074703          	lbu	a4,0(a4)
 82c:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 830:	872e                	mv	a4,a1
 832:	02c5d5b3          	divu	a1,a1,a2
 836:	0685                	addi	a3,a3,1
 838:	fec773e3          	bgeu	a4,a2,81e <printint+0x22>
  if (neg)
 83c:	00088b63          	beqz	a7,852 <printint+0x56>
    buf[i++] = '-';
 840:	fd078793          	addi	a5,a5,-48
 844:	97a2                	add	a5,a5,s0
 846:	02d00713          	li	a4,45
 84a:	fee78423          	sb	a4,-24(a5)
 84e:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 852:	02f05a63          	blez	a5,886 <printint+0x8a>
 856:	fc26                	sd	s1,56(sp)
 858:	f44e                	sd	s3,40(sp)
 85a:	fb840713          	addi	a4,s0,-72
 85e:	00f704b3          	add	s1,a4,a5
 862:	fff70993          	addi	s3,a4,-1
 866:	99be                	add	s3,s3,a5
 868:	37fd                	addiw	a5,a5,-1
 86a:	1782                	slli	a5,a5,0x20
 86c:	9381                	srli	a5,a5,0x20
 86e:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 872:	fff4c583          	lbu	a1,-1(s1)
 876:	854a                	mv	a0,s2
 878:	f67ff0ef          	jal	7de <putc>
  while (--i >= 0)
 87c:	14fd                	addi	s1,s1,-1
 87e:	ff349ae3          	bne	s1,s3,872 <printint+0x76>
 882:	74e2                	ld	s1,56(sp)
 884:	79a2                	ld	s3,40(sp)
}
 886:	60a6                	ld	ra,72(sp)
 888:	6406                	ld	s0,64(sp)
 88a:	7942                	ld	s2,48(sp)
 88c:	6161                	addi	sp,sp,80
 88e:	8082                	ret
    x = -xx;
 890:	40b005b3          	neg	a1,a1
    neg = 1;
 894:	4885                	li	a7,1
    x = -xx;
 896:	bfad                	j	810 <printint+0x14>

0000000000000898 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 898:	711d                	addi	sp,sp,-96
 89a:	ec86                	sd	ra,88(sp)
 89c:	e8a2                	sd	s0,80(sp)
 89e:	e0ca                	sd	s2,64(sp)
 8a0:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 8a2:	0005c903          	lbu	s2,0(a1)
 8a6:	28090663          	beqz	s2,b32 <vprintf+0x29a>
 8aa:	e4a6                	sd	s1,72(sp)
 8ac:	fc4e                	sd	s3,56(sp)
 8ae:	f852                	sd	s4,48(sp)
 8b0:	f456                	sd	s5,40(sp)
 8b2:	f05a                	sd	s6,32(sp)
 8b4:	ec5e                	sd	s7,24(sp)
 8b6:	e862                	sd	s8,16(sp)
 8b8:	e466                	sd	s9,8(sp)
 8ba:	8b2a                	mv	s6,a0
 8bc:	8a2e                	mv	s4,a1
 8be:	8bb2                	mv	s7,a2
  state = 0;
 8c0:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 8c2:	4481                	li	s1,0
 8c4:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 8c6:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 8ca:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 8ce:	06c00c93          	li	s9,108
 8d2:	a005                	j	8f2 <vprintf+0x5a>
        putc(fd, c0);
 8d4:	85ca                	mv	a1,s2
 8d6:	855a                	mv	a0,s6
 8d8:	f07ff0ef          	jal	7de <putc>
 8dc:	a019                	j	8e2 <vprintf+0x4a>
    } else if (state == '%') {
 8de:	03598263          	beq	s3,s5,902 <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 8e2:	2485                	addiw	s1,s1,1
 8e4:	8726                	mv	a4,s1
 8e6:	009a07b3          	add	a5,s4,s1
 8ea:	0007c903          	lbu	s2,0(a5)
 8ee:	22090a63          	beqz	s2,b22 <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 8f2:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 8f6:	fe0994e3          	bnez	s3,8de <vprintf+0x46>
      if (c0 == '%') {
 8fa:	fd579de3          	bne	a5,s5,8d4 <vprintf+0x3c>
        state = '%';
 8fe:	89be                	mv	s3,a5
 900:	b7cd                	j	8e2 <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 902:	00ea06b3          	add	a3,s4,a4
 906:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 90a:	8636                	mv	a2,a3
      if (c1)
 90c:	c681                	beqz	a3,914 <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 90e:	9752                	add	a4,a4,s4
 910:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 914:	05878363          	beq	a5,s8,95a <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 918:	05978d63          	beq	a5,s9,972 <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 91c:	07500713          	li	a4,117
 920:	0ee78763          	beq	a5,a4,a0e <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 924:	07800713          	li	a4,120
 928:	12e78963          	beq	a5,a4,a5a <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 92c:	07000713          	li	a4,112
 930:	14e78e63          	beq	a5,a4,a8c <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 934:	06300713          	li	a4,99
 938:	18e78e63          	beq	a5,a4,ad4 <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 93c:	07300713          	li	a4,115
 940:	1ae78463          	beq	a5,a4,ae8 <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 944:	02500713          	li	a4,37
 948:	04e79563          	bne	a5,a4,992 <vprintf+0xfa>
        putc(fd, '%');
 94c:	02500593          	li	a1,37
 950:	855a                	mv	a0,s6
 952:	e8dff0ef          	jal	7de <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 956:	4981                	li	s3,0
 958:	b769                	j	8e2 <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 95a:	008b8913          	addi	s2,s7,8
 95e:	4685                	li	a3,1
 960:	4629                	li	a2,10
 962:	000ba583          	lw	a1,0(s7)
 966:	855a                	mv	a0,s6
 968:	e95ff0ef          	jal	7fc <printint>
 96c:	8bca                	mv	s7,s2
      state = 0;
 96e:	4981                	li	s3,0
 970:	bf8d                	j	8e2 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 972:	06400793          	li	a5,100
 976:	02f68963          	beq	a3,a5,9a8 <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 97a:	06c00793          	li	a5,108
 97e:	04f68263          	beq	a3,a5,9c2 <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 982:	07500793          	li	a5,117
 986:	0af68063          	beq	a3,a5,a26 <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 98a:	07800793          	li	a5,120
 98e:	0ef68263          	beq	a3,a5,a72 <vprintf+0x1da>
        putc(fd, '%');
 992:	02500593          	li	a1,37
 996:	855a                	mv	a0,s6
 998:	e47ff0ef          	jal	7de <putc>
        putc(fd, c0);
 99c:	85ca                	mv	a1,s2
 99e:	855a                	mv	a0,s6
 9a0:	e3fff0ef          	jal	7de <putc>
      state = 0;
 9a4:	4981                	li	s3,0
 9a6:	bf35                	j	8e2 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 9a8:	008b8913          	addi	s2,s7,8
 9ac:	4685                	li	a3,1
 9ae:	4629                	li	a2,10
 9b0:	000bb583          	ld	a1,0(s7)
 9b4:	855a                	mv	a0,s6
 9b6:	e47ff0ef          	jal	7fc <printint>
        i += 1;
 9ba:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 9bc:	8bca                	mv	s7,s2
      state = 0;
 9be:	4981                	li	s3,0
        i += 1;
 9c0:	b70d                	j	8e2 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 9c2:	06400793          	li	a5,100
 9c6:	02f60763          	beq	a2,a5,9f4 <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 9ca:	07500793          	li	a5,117
 9ce:	06f60963          	beq	a2,a5,a40 <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 9d2:	07800793          	li	a5,120
 9d6:	faf61ee3          	bne	a2,a5,992 <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 9da:	008b8913          	addi	s2,s7,8
 9de:	4681                	li	a3,0
 9e0:	4641                	li	a2,16
 9e2:	000bb583          	ld	a1,0(s7)
 9e6:	855a                	mv	a0,s6
 9e8:	e15ff0ef          	jal	7fc <printint>
        i += 2;
 9ec:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 9ee:	8bca                	mv	s7,s2
      state = 0;
 9f0:	4981                	li	s3,0
        i += 2;
 9f2:	bdc5                	j	8e2 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 9f4:	008b8913          	addi	s2,s7,8
 9f8:	4685                	li	a3,1
 9fa:	4629                	li	a2,10
 9fc:	000bb583          	ld	a1,0(s7)
 a00:	855a                	mv	a0,s6
 a02:	dfbff0ef          	jal	7fc <printint>
        i += 2;
 a06:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 a08:	8bca                	mv	s7,s2
      state = 0;
 a0a:	4981                	li	s3,0
        i += 2;
 a0c:	bdd9                	j	8e2 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 a0e:	008b8913          	addi	s2,s7,8
 a12:	4681                	li	a3,0
 a14:	4629                	li	a2,10
 a16:	000be583          	lwu	a1,0(s7)
 a1a:	855a                	mv	a0,s6
 a1c:	de1ff0ef          	jal	7fc <printint>
 a20:	8bca                	mv	s7,s2
      state = 0;
 a22:	4981                	li	s3,0
 a24:	bd7d                	j	8e2 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 a26:	008b8913          	addi	s2,s7,8
 a2a:	4681                	li	a3,0
 a2c:	4629                	li	a2,10
 a2e:	000bb583          	ld	a1,0(s7)
 a32:	855a                	mv	a0,s6
 a34:	dc9ff0ef          	jal	7fc <printint>
        i += 1;
 a38:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 a3a:	8bca                	mv	s7,s2
      state = 0;
 a3c:	4981                	li	s3,0
        i += 1;
 a3e:	b555                	j	8e2 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 a40:	008b8913          	addi	s2,s7,8
 a44:	4681                	li	a3,0
 a46:	4629                	li	a2,10
 a48:	000bb583          	ld	a1,0(s7)
 a4c:	855a                	mv	a0,s6
 a4e:	dafff0ef          	jal	7fc <printint>
        i += 2;
 a52:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 a54:	8bca                	mv	s7,s2
      state = 0;
 a56:	4981                	li	s3,0
        i += 2;
 a58:	b569                	j	8e2 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 a5a:	008b8913          	addi	s2,s7,8
 a5e:	4681                	li	a3,0
 a60:	4641                	li	a2,16
 a62:	000be583          	lwu	a1,0(s7)
 a66:	855a                	mv	a0,s6
 a68:	d95ff0ef          	jal	7fc <printint>
 a6c:	8bca                	mv	s7,s2
      state = 0;
 a6e:	4981                	li	s3,0
 a70:	bd8d                	j	8e2 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 a72:	008b8913          	addi	s2,s7,8
 a76:	4681                	li	a3,0
 a78:	4641                	li	a2,16
 a7a:	000bb583          	ld	a1,0(s7)
 a7e:	855a                	mv	a0,s6
 a80:	d7dff0ef          	jal	7fc <printint>
        i += 1;
 a84:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 a86:	8bca                	mv	s7,s2
      state = 0;
 a88:	4981                	li	s3,0
        i += 1;
 a8a:	bda1                	j	8e2 <vprintf+0x4a>
 a8c:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 a8e:	008b8d13          	addi	s10,s7,8
 a92:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 a96:	03000593          	li	a1,48
 a9a:	855a                	mv	a0,s6
 a9c:	d43ff0ef          	jal	7de <putc>
  putc(fd, 'x');
 aa0:	07800593          	li	a1,120
 aa4:	855a                	mv	a0,s6
 aa6:	d39ff0ef          	jal	7de <putc>
 aaa:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 aac:	00000b97          	auipc	s7,0x0
 ab0:	2c4b8b93          	addi	s7,s7,708 # d70 <digits>
 ab4:	03c9d793          	srli	a5,s3,0x3c
 ab8:	97de                	add	a5,a5,s7
 aba:	0007c583          	lbu	a1,0(a5)
 abe:	855a                	mv	a0,s6
 ac0:	d1fff0ef          	jal	7de <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 ac4:	0992                	slli	s3,s3,0x4
 ac6:	397d                	addiw	s2,s2,-1
 ac8:	fe0916e3          	bnez	s2,ab4 <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 acc:	8bea                	mv	s7,s10
      state = 0;
 ace:	4981                	li	s3,0
 ad0:	6d02                	ld	s10,0(sp)
 ad2:	bd01                	j	8e2 <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 ad4:	008b8913          	addi	s2,s7,8
 ad8:	000bc583          	lbu	a1,0(s7)
 adc:	855a                	mv	a0,s6
 ade:	d01ff0ef          	jal	7de <putc>
 ae2:	8bca                	mv	s7,s2
      state = 0;
 ae4:	4981                	li	s3,0
 ae6:	bbf5                	j	8e2 <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 ae8:	008b8993          	addi	s3,s7,8
 aec:	000bb903          	ld	s2,0(s7)
 af0:	00090f63          	beqz	s2,b0e <vprintf+0x276>
        for (; *s; s++)
 af4:	00094583          	lbu	a1,0(s2)
 af8:	c195                	beqz	a1,b1c <vprintf+0x284>
          putc(fd, *s);
 afa:	855a                	mv	a0,s6
 afc:	ce3ff0ef          	jal	7de <putc>
        for (; *s; s++)
 b00:	0905                	addi	s2,s2,1
 b02:	00094583          	lbu	a1,0(s2)
 b06:	f9f5                	bnez	a1,afa <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 b08:	8bce                	mv	s7,s3
      state = 0;
 b0a:	4981                	li	s3,0
 b0c:	bbd9                	j	8e2 <vprintf+0x4a>
          s = "(null)";
 b0e:	00000917          	auipc	s2,0x0
 b12:	25a90913          	addi	s2,s2,602 # d68 <malloc+0x14e>
        for (; *s; s++)
 b16:	02800593          	li	a1,40
 b1a:	b7c5                	j	afa <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 b1c:	8bce                	mv	s7,s3
      state = 0;
 b1e:	4981                	li	s3,0
 b20:	b3c9                	j	8e2 <vprintf+0x4a>
 b22:	64a6                	ld	s1,72(sp)
 b24:	79e2                	ld	s3,56(sp)
 b26:	7a42                	ld	s4,48(sp)
 b28:	7aa2                	ld	s5,40(sp)
 b2a:	7b02                	ld	s6,32(sp)
 b2c:	6be2                	ld	s7,24(sp)
 b2e:	6c42                	ld	s8,16(sp)
 b30:	6ca2                	ld	s9,8(sp)
    }
  }
}
 b32:	60e6                	ld	ra,88(sp)
 b34:	6446                	ld	s0,80(sp)
 b36:	6906                	ld	s2,64(sp)
 b38:	6125                	addi	sp,sp,96
 b3a:	8082                	ret

0000000000000b3c <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 b3c:	715d                	addi	sp,sp,-80
 b3e:	ec06                	sd	ra,24(sp)
 b40:	e822                	sd	s0,16(sp)
 b42:	1000                	addi	s0,sp,32
 b44:	e010                	sd	a2,0(s0)
 b46:	e414                	sd	a3,8(s0)
 b48:	e818                	sd	a4,16(s0)
 b4a:	ec1c                	sd	a5,24(s0)
 b4c:	03043023          	sd	a6,32(s0)
 b50:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 b54:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 b58:	8622                	mv	a2,s0
 b5a:	d3fff0ef          	jal	898 <vprintf>
}
 b5e:	60e2                	ld	ra,24(sp)
 b60:	6442                	ld	s0,16(sp)
 b62:	6161                	addi	sp,sp,80
 b64:	8082                	ret

0000000000000b66 <printf>:

void
printf(const char *fmt, ...)
{
 b66:	711d                	addi	sp,sp,-96
 b68:	ec06                	sd	ra,24(sp)
 b6a:	e822                	sd	s0,16(sp)
 b6c:	1000                	addi	s0,sp,32
 b6e:	e40c                	sd	a1,8(s0)
 b70:	e810                	sd	a2,16(s0)
 b72:	ec14                	sd	a3,24(s0)
 b74:	f018                	sd	a4,32(s0)
 b76:	f41c                	sd	a5,40(s0)
 b78:	03043823          	sd	a6,48(s0)
 b7c:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 b80:	00840613          	addi	a2,s0,8
 b84:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 b88:	85aa                	mv	a1,a0
 b8a:	4505                	li	a0,1
 b8c:	d0dff0ef          	jal	898 <vprintf>
}
 b90:	60e2                	ld	ra,24(sp)
 b92:	6442                	ld	s0,16(sp)
 b94:	6125                	addi	sp,sp,96
 b96:	8082                	ret

0000000000000b98 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 b98:	1141                	addi	sp,sp,-16
 b9a:	e422                	sd	s0,8(sp)
 b9c:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 b9e:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 ba2:	00001797          	auipc	a5,0x1
 ba6:	4667b783          	ld	a5,1126(a5) # 2008 <freep>
 baa:	a02d                	j	bd4 <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 bac:	4618                	lw	a4,8(a2)
 bae:	9f2d                	addw	a4,a4,a1
 bb0:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 bb4:	6398                	ld	a4,0(a5)
 bb6:	6310                	ld	a2,0(a4)
 bb8:	a83d                	j	bf6 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 bba:	ff852703          	lw	a4,-8(a0)
 bbe:	9f31                	addw	a4,a4,a2
 bc0:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 bc2:	ff053683          	ld	a3,-16(a0)
 bc6:	a091                	j	c0a <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 bc8:	6398                	ld	a4,0(a5)
 bca:	00e7e463          	bltu	a5,a4,bd2 <free+0x3a>
 bce:	00e6ea63          	bltu	a3,a4,be2 <free+0x4a>
{
 bd2:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 bd4:	fed7fae3          	bgeu	a5,a3,bc8 <free+0x30>
 bd8:	6398                	ld	a4,0(a5)
 bda:	00e6e463          	bltu	a3,a4,be2 <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 bde:	fee7eae3          	bltu	a5,a4,bd2 <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 be2:	ff852583          	lw	a1,-8(a0)
 be6:	6390                	ld	a2,0(a5)
 be8:	02059813          	slli	a6,a1,0x20
 bec:	01c85713          	srli	a4,a6,0x1c
 bf0:	9736                	add	a4,a4,a3
 bf2:	fae60de3          	beq	a2,a4,bac <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 bf6:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 bfa:	4790                	lw	a2,8(a5)
 bfc:	02061593          	slli	a1,a2,0x20
 c00:	01c5d713          	srli	a4,a1,0x1c
 c04:	973e                	add	a4,a4,a5
 c06:	fae68ae3          	beq	a3,a4,bba <free+0x22>
    p->s.ptr = bp->s.ptr;
 c0a:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 c0c:	00001717          	auipc	a4,0x1
 c10:	3ef73e23          	sd	a5,1020(a4) # 2008 <freep>
}
 c14:	6422                	ld	s0,8(sp)
 c16:	0141                	addi	sp,sp,16
 c18:	8082                	ret

0000000000000c1a <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 c1a:	7139                	addi	sp,sp,-64
 c1c:	fc06                	sd	ra,56(sp)
 c1e:	f822                	sd	s0,48(sp)
 c20:	f426                	sd	s1,40(sp)
 c22:	ec4e                	sd	s3,24(sp)
 c24:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 c26:	02051493          	slli	s1,a0,0x20
 c2a:	9081                	srli	s1,s1,0x20
 c2c:	04bd                	addi	s1,s1,15
 c2e:	8091                	srli	s1,s1,0x4
 c30:	0014899b          	addiw	s3,s1,1
 c34:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 c36:	00001517          	auipc	a0,0x1
 c3a:	3d253503          	ld	a0,978(a0) # 2008 <freep>
 c3e:	c915                	beqz	a0,c72 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 c40:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 c42:	4798                	lw	a4,8(a5)
 c44:	08977a63          	bgeu	a4,s1,cd8 <malloc+0xbe>
 c48:	f04a                	sd	s2,32(sp)
 c4a:	e852                	sd	s4,16(sp)
 c4c:	e456                	sd	s5,8(sp)
 c4e:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 c50:	8a4e                	mv	s4,s3
 c52:	0009871b          	sext.w	a4,s3
 c56:	6685                	lui	a3,0x1
 c58:	00d77363          	bgeu	a4,a3,c5e <malloc+0x44>
 c5c:	6a05                	lui	s4,0x1
 c5e:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 c62:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 c66:	00001917          	auipc	s2,0x1
 c6a:	3a290913          	addi	s2,s2,930 # 2008 <freep>
  if (p == SBRK_ERROR)
 c6e:	5afd                	li	s5,-1
 c70:	a081                	j	cb0 <malloc+0x96>
 c72:	f04a                	sd	s2,32(sp)
 c74:	e852                	sd	s4,16(sp)
 c76:	e456                	sd	s5,8(sp)
 c78:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 c7a:	00012797          	auipc	a5,0x12
 c7e:	9ce78793          	addi	a5,a5,-1586 # 12648 <base>
 c82:	00001717          	auipc	a4,0x1
 c86:	38f73323          	sd	a5,902(a4) # 2008 <freep>
 c8a:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 c8c:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 c90:	b7c1                	j	c50 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 c92:	6398                	ld	a4,0(a5)
 c94:	e118                	sd	a4,0(a0)
 c96:	a8a9                	j	cf0 <malloc+0xd6>
  hp->s.size = nu;
 c98:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 c9c:	0541                	addi	a0,a0,16
 c9e:	efbff0ef          	jal	b98 <free>
  return freep;
 ca2:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 ca6:	c12d                	beqz	a0,d08 <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 ca8:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 caa:	4798                	lw	a4,8(a5)
 cac:	02977263          	bgeu	a4,s1,cd0 <malloc+0xb6>
    if (p == freep)
 cb0:	00093703          	ld	a4,0(s2)
 cb4:	853e                	mv	a0,a5
 cb6:	fef719e3          	bne	a4,a5,ca8 <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 cba:	8552                	mv	a0,s4
 cbc:	a17ff0ef          	jal	6d2 <sbrk>
  if (p == SBRK_ERROR)
 cc0:	fd551ce3          	bne	a0,s5,c98 <malloc+0x7e>
        return 0;
 cc4:	4501                	li	a0,0
 cc6:	7902                	ld	s2,32(sp)
 cc8:	6a42                	ld	s4,16(sp)
 cca:	6aa2                	ld	s5,8(sp)
 ccc:	6b02                	ld	s6,0(sp)
 cce:	a03d                	j	cfc <malloc+0xe2>
 cd0:	7902                	ld	s2,32(sp)
 cd2:	6a42                	ld	s4,16(sp)
 cd4:	6aa2                	ld	s5,8(sp)
 cd6:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 cd8:	fae48de3          	beq	s1,a4,c92 <malloc+0x78>
        p->s.size -= nunits;
 cdc:	4137073b          	subw	a4,a4,s3
 ce0:	c798                	sw	a4,8(a5)
        p += p->s.size;
 ce2:	02071693          	slli	a3,a4,0x20
 ce6:	01c6d713          	srli	a4,a3,0x1c
 cea:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 cec:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 cf0:	00001717          	auipc	a4,0x1
 cf4:	30a73c23          	sd	a0,792(a4) # 2008 <freep>
      return (void *)(p + 1);
 cf8:	01078513          	addi	a0,a5,16
  }
}
 cfc:	70e2                	ld	ra,56(sp)
 cfe:	7442                	ld	s0,48(sp)
 d00:	74a2                	ld	s1,40(sp)
 d02:	69e2                	ld	s3,24(sp)
 d04:	6121                	addi	sp,sp,64
 d06:	8082                	ret
 d08:	7902                	ld	s2,32(sp)
 d0a:	6a42                	ld	s4,16(sp)
 d0c:	6aa2                	ld	s5,8(sp)
 d0e:	6b02                	ld	s6,0(sp)
 d10:	b7f5                	j	cfc <malloc+0xe2>
