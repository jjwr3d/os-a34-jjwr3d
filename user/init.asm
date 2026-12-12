
user/_init:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:

char *argv[] = {"sh", 0};

int
main(void)
{
   0:	1101                	addi	sp,sp,-32
   2:	ec06                	sd	ra,24(sp)
   4:	e822                	sd	s0,16(sp)
   6:	e426                	sd	s1,8(sp)
   8:	e04a                	sd	s2,0(sp)
   a:	1000                	addi	s0,sp,32
  int pid, wpid;

  if (open("console", O_RDWR) < 0) {
   c:	4589                	li	a1,2
   e:	00001517          	auipc	a0,0x1
  12:	cc250513          	addi	a0,a0,-830 # cd0 <malloc+0xfe>
  16:	6e8000ef          	jal	6fe <open>
  1a:	04054563          	bltz	a0,64 <main+0x64>
    mknod("console", CONSOLE, 0);
    open("console", O_RDWR);
  }
  dup(0); // stdout
  1e:	4501                	li	a0,0
  20:	716000ef          	jal	736 <dup>
  dup(0); // stderr
  24:	4501                	li	a0,0
  26:	710000ef          	jal	736 <dup>

  for (;;) {
    printf("init: starting sh\n");
  2a:	00001917          	auipc	s2,0x1
  2e:	cae90913          	addi	s2,s2,-850 # cd8 <malloc+0x106>
  32:	854a                	mv	a0,s2
  34:	2eb000ef          	jal	b1e <printf>
    pid = fork();
  38:	67e000ef          	jal	6b6 <fork>
  3c:	84aa                	mv	s1,a0
    if (pid < 0) {
  3e:	04054363          	bltz	a0,84 <main+0x84>
      printf("init: fork failed\n");
      exit(1);
    }
    if (pid == 0) {
  42:	c931                	beqz	a0,96 <main+0x96>
    }

    for (;;) {
      // this call to wait() returns if the shell exits,
      // or if a parentless process exits.
      wpid = wait((int *)0);
  44:	4501                	li	a0,0
  46:	680000ef          	jal	6c6 <wait>
      if (wpid == pid) {
  4a:	fea484e3          	beq	s1,a0,32 <main+0x32>
        // the shell exited; restart it.
        break;
      } else if (wpid < 0) {
  4e:	fe055be3          	bgez	a0,44 <main+0x44>
        printf("init: wait returned an error\n");
  52:	00001517          	auipc	a0,0x1
  56:	cd650513          	addi	a0,a0,-810 # d28 <malloc+0x156>
  5a:	2c5000ef          	jal	b1e <printf>
        exit(1);
  5e:	4505                	li	a0,1
  60:	65e000ef          	jal	6be <exit>
    mknod("console", CONSOLE, 0);
  64:	4601                	li	a2,0
  66:	4585                	li	a1,1
  68:	00001517          	auipc	a0,0x1
  6c:	c6850513          	addi	a0,a0,-920 # cd0 <malloc+0xfe>
  70:	696000ef          	jal	706 <mknod>
    open("console", O_RDWR);
  74:	4589                	li	a1,2
  76:	00001517          	auipc	a0,0x1
  7a:	c5a50513          	addi	a0,a0,-934 # cd0 <malloc+0xfe>
  7e:	680000ef          	jal	6fe <open>
  82:	bf71                	j	1e <main+0x1e>
      printf("init: fork failed\n");
  84:	00001517          	auipc	a0,0x1
  88:	c6c50513          	addi	a0,a0,-916 # cf0 <malloc+0x11e>
  8c:	293000ef          	jal	b1e <printf>
      exit(1);
  90:	4505                	li	a0,1
  92:	62c000ef          	jal	6be <exit>
      exec("sh", argv);
  96:	00002597          	auipc	a1,0x2
  9a:	f6a58593          	addi	a1,a1,-150 # 2000 <argv>
  9e:	00001517          	auipc	a0,0x1
  a2:	c6a50513          	addi	a0,a0,-918 # d08 <malloc+0x136>
  a6:	650000ef          	jal	6f6 <exec>
      printf("init: exec sh failed\n");
  aa:	00001517          	auipc	a0,0x1
  ae:	c6650513          	addi	a0,a0,-922 # d10 <malloc+0x13e>
  b2:	26d000ef          	jal	b1e <printf>
      exit(1);
  b6:	4505                	li	a0,1
  b8:	606000ef          	jal	6be <exit>

00000000000000bc <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
  bc:	1141                	addi	sp,sp,-16
  be:	e422                	sd	s0,8(sp)
  c0:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
  c2:	00004797          	auipc	a5,0x4
  c6:	fe07a323          	sw	zero,-26(a5) # 40a8 <threads+0x2088>
  ca:	00006797          	auipc	a5,0x6
  ce:	0607a323          	sw	zero,102(a5) # 6130 <threads+0x4110>
  d2:	00008797          	auipc	a5,0x8
  d6:	0e07a323          	sw	zero,230(a5) # 81b8 <threads+0x6198>
  da:	0000a797          	auipc	a5,0xa
  de:	1607a323          	sw	zero,358(a5) # a240 <threads+0x8220>
  e2:	0000c797          	auipc	a5,0xc
  e6:	1e07a323          	sw	zero,486(a5) # c2c8 <threads+0xa2a8>
  ea:	0000e797          	auipc	a5,0xe
  ee:	2607a323          	sw	zero,614(a5) # e350 <threads+0xc330>
  f2:	00010797          	auipc	a5,0x10
  f6:	2e07a323          	sw	zero,742(a5) # 103d8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
  fa:	4785                	li	a5,1
  fc:	00002717          	auipc	a4,0x2
 100:	f2f72223          	sw	a5,-220(a4) # 2020 <threads>
  current_tid = 0;
 104:	00002797          	auipc	a5,0x2
 108:	f007a623          	sw	zero,-244(a5) # 2010 <current_tid>
}
 10c:	6422                	ld	s0,8(sp)
 10e:	0141                	addi	sp,sp,16
 110:	8082                	ret

0000000000000112 <thread_self>:

int
thread_self(void)
{
 112:	1141                	addi	sp,sp,-16
 114:	e422                	sd	s0,8(sp)
 116:	0800                	addi	s0,sp,16
  return current_tid;
}
 118:	00002517          	auipc	a0,0x2
 11c:	ef852503          	lw	a0,-264(a0) # 2010 <current_tid>
 120:	6422                	ld	s0,8(sp)
 122:	0141                	addi	sp,sp,16
 124:	8082                	ret

0000000000000126 <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
 126:	7139                	addi	sp,sp,-64
 128:	fc06                	sd	ra,56(sp)
 12a:	f822                	sd	s0,48(sp)
 12c:	f426                	sd	s1,40(sp)
 12e:	f04a                	sd	s2,32(sp)
 130:	ec4e                	sd	s3,24(sp)
 132:	e852                	sd	s4,16(sp)
 134:	e456                	sd	s5,8(sp)
 136:	e05a                	sd	s6,0(sp)
 138:	0080                	addi	s0,sp,64
 13a:	8aaa                	mv	s5,a0
 13c:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
 13e:	00004797          	auipc	a5,0x4
 142:	f6a78793          	addi	a5,a5,-150 # 40a8 <threads+0x2088>
 146:	4485                	li	s1,1
 148:	6689                	lui	a3,0x2
 14a:	08868693          	addi	a3,a3,136 # 2088 <threads+0x68>
 14e:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
 150:	4398                	lw	a4,0(a5)
 152:	c719                	beqz	a4,160 <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
 154:	2485                	addiw	s1,s1,1
 156:	97b6                	add	a5,a5,a3
 158:	fec49ce3          	bne	s1,a2,150 <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 15c:	54fd                	li	s1,-1
 15e:	a0b9                	j	1ac <thread_create+0x86>
  if (tid < 0) {
 160:	0604c163          	bltz	s1,1c2 <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 164:	6989                	lui	s3,0x2
 166:	08898993          	addi	s3,s3,136 # 2088 <threads+0x68>
 16a:	03348933          	mul	s2,s1,s3
 16e:	00890513          	addi	a0,s2,8
 172:	00002a17          	auipc	s4,0x2
 176:	eaea0a13          	addi	s4,s4,-338 # 2020 <threads>
 17a:	07000613          	li	a2,112
 17e:	4581                	li	a1,0
 180:	9552                	add	a0,a0,s4
 182:	32a000ef          	jal	4ac <memset>
  t->fn = fn;
 186:	012a07b3          	add	a5,s4,s2
 18a:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 18e:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 192:	994e                	add	s2,s2,s3
 194:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 196:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 19a:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 19e:	00000717          	auipc	a4,0x0
 1a2:	12070713          	addi	a4,a4,288 # 2be <thread_entry>
 1a6:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 1a8:	4709                	li	a4,2
 1aa:	c398                	sw	a4,0(a5)

  return tid;
}
 1ac:	8526                	mv	a0,s1
 1ae:	70e2                	ld	ra,56(sp)
 1b0:	7442                	ld	s0,48(sp)
 1b2:	74a2                	ld	s1,40(sp)
 1b4:	7902                	ld	s2,32(sp)
 1b6:	69e2                	ld	s3,24(sp)
 1b8:	6a42                	ld	s4,16(sp)
 1ba:	6aa2                	ld	s5,8(sp)
 1bc:	6b02                	ld	s6,0(sp)
 1be:	6121                	addi	sp,sp,64
 1c0:	8082                	ret
    return -1;
 1c2:	54fd                	li	s1,-1
 1c4:	b7e5                	j	1ac <thread_create+0x86>

00000000000001c6 <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 1c6:	00002817          	auipc	a6,0x2
 1ca:	e4a82803          	lw	a6,-438(a6) # 2010 <current_tid>
 1ce:	0018071b          	addiw	a4,a6,1
 1d2:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 1d6:	00002897          	auipc	a7,0x2
 1da:	e4a88893          	addi	a7,a7,-438 # 2020 <threads>
 1de:	6609                	lui	a2,0x2
 1e0:	08860613          	addi	a2,a2,136 # 2088 <threads+0x68>
 1e4:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 1e6:	41f7569b          	sraiw	a3,a4,0x1f
 1ea:	01d6d69b          	srliw	a3,a3,0x1d
 1ee:	00e687bb          	addw	a5,a3,a4
 1f2:	8b9d                	andi	a5,a5,7
 1f4:	9f95                	subw	a5,a5,a3
 1f6:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 1fa:	02c586b3          	mul	a3,a1,a2
 1fe:	96c6                	add	a3,a3,a7
 200:	4294                	lw	a3,0(a3)
 202:	00a68663          	beq	a3,a0,20e <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 206:	2705                	addiw	a4,a4,1
 208:	fc671fe3          	bne	a4,t1,1e6 <thread_yield+0x20>
 20c:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 20e:	0605ce63          	bltz	a1,28a <thread_yield+0xc4>
{
 212:	1141                	addi	sp,sp,-16
 214:	e406                	sd	ra,8(sp)
 216:	e022                	sd	s0,0(sp)
 218:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 21a:	6709                	lui	a4,0x2
 21c:	08870713          	addi	a4,a4,136 # 2088 <threads+0x68>
 220:	02e80733          	mul	a4,a6,a4
 224:	00002697          	auipc	a3,0x2
 228:	dfc68693          	addi	a3,a3,-516 # 2020 <threads>
 22c:	9736                	add	a4,a4,a3
 22e:	4314                	lw	a3,0(a4)
 230:	4705                	li	a4,1
 232:	02e68f63          	beq	a3,a4,270 <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 236:	00002517          	auipc	a0,0x2
 23a:	dea50513          	addi	a0,a0,-534 # 2020 <threads>
 23e:	6709                	lui	a4,0x2
 240:	08870713          	addi	a4,a4,136 # 2088 <threads+0x68>
 244:	02e585b3          	mul	a1,a1,a4
 248:	00b506b3          	add	a3,a0,a1
 24c:	4605                	li	a2,1
 24e:	c290                	sw	a2,0(a3)
  current_tid = next;
 250:	00002697          	auipc	a3,0x2
 254:	dcf6a023          	sw	a5,-576(a3) # 2010 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 258:	05a1                	addi	a1,a1,8
 25a:	02e80833          	mul	a6,a6,a4
 25e:	0821                	addi	a6,a6,8
 260:	95aa                	add	a1,a1,a0
 262:	9542                	add	a0,a0,a6
 264:	15c000ef          	jal	3c0 <thread_switch>
}
 268:	60a2                	ld	ra,8(sp)
 26a:	6402                	ld	s0,0(sp)
 26c:	0141                	addi	sp,sp,16
 26e:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 270:	6709                	lui	a4,0x2
 272:	08870713          	addi	a4,a4,136 # 2088 <threads+0x68>
 276:	02e80733          	mul	a4,a6,a4
 27a:	00002697          	auipc	a3,0x2
 27e:	da668693          	addi	a3,a3,-602 # 2020 <threads>
 282:	9736                	add	a4,a4,a3
 284:	4689                	li	a3,2
 286:	c314                	sw	a3,0(a4)
 288:	b77d                	j	236 <thread_yield+0x70>
 28a:	8082                	ret

000000000000028c <thread_exit>:

void
thread_exit(void)
{
 28c:	1141                	addi	sp,sp,-16
 28e:	e406                	sd	ra,8(sp)
 290:	e022                	sd	s0,0(sp)
 292:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 294:	00002717          	auipc	a4,0x2
 298:	d7c72703          	lw	a4,-644(a4) # 2010 <current_tid>
 29c:	6789                	lui	a5,0x2
 29e:	08878793          	addi	a5,a5,136 # 2088 <threads+0x68>
 2a2:	02f70733          	mul	a4,a4,a5
 2a6:	00002797          	auipc	a5,0x2
 2aa:	d7a78793          	addi	a5,a5,-646 # 2020 <threads>
 2ae:	97ba                	add	a5,a5,a4
 2b0:	470d                	li	a4,3
 2b2:	c398                	sw	a4,0(a5)
  thread_yield();
 2b4:	f13ff0ef          	jal	1c6 <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 2b8:	4501                	li	a0,0
 2ba:	404000ef          	jal	6be <exit>

00000000000002be <thread_entry>:
{
 2be:	1141                	addi	sp,sp,-16
 2c0:	e406                	sd	ra,8(sp)
 2c2:	e022                	sd	s0,0(sp)
 2c4:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 2c6:	00002717          	auipc	a4,0x2
 2ca:	d4a72703          	lw	a4,-694(a4) # 2010 <current_tid>
  t->fn(t->arg);
 2ce:	6789                	lui	a5,0x2
 2d0:	08878793          	addi	a5,a5,136 # 2088 <threads+0x68>
 2d4:	02f70733          	mul	a4,a4,a5
 2d8:	00002797          	auipc	a5,0x2
 2dc:	d4878793          	addi	a5,a5,-696 # 2020 <threads>
 2e0:	97ba                	add	a5,a5,a4
 2e2:	7fb8                	ld	a4,120(a5)
 2e4:	63c8                	ld	a0,128(a5)
 2e6:	9702                	jalr	a4
  thread_exit();
 2e8:	fa5ff0ef          	jal	28c <thread_exit>

00000000000002ec <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 2ec:	479d                	li	a5,7
 2ee:	08a7e363          	bltu	a5,a0,374 <thread_join+0x88>
{
 2f2:	7179                	addi	sp,sp,-48
 2f4:	f406                	sd	ra,40(sp)
 2f6:	f022                	sd	s0,32(sp)
 2f8:	e44e                	sd	s3,8(sp)
 2fa:	1800                	addi	s0,sp,48
 2fc:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 2fe:	00002797          	auipc	a5,0x2
 302:	d127a783          	lw	a5,-750(a5) # 2010 <current_tid>
 306:	06a78963          	beq	a5,a0,378 <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 30a:	6789                	lui	a5,0x2
 30c:	08878793          	addi	a5,a5,136 # 2088 <threads+0x68>
 310:	02f507b3          	mul	a5,a0,a5
 314:	00002717          	auipc	a4,0x2
 318:	d0c70713          	addi	a4,a4,-756 # 2020 <threads>
 31c:	97ba                	add	a5,a5,a4
 31e:	439c                	lw	a5,0(a5)
 320:	cfb1                	beqz	a5,37c <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 322:	470d                	li	a4,3
 324:	02e78663          	beq	a5,a4,350 <thread_join+0x64>
 328:	ec26                	sd	s1,24(sp)
 32a:	e84a                	sd	s2,16(sp)
 32c:	6789                	lui	a5,0x2
 32e:	08878793          	addi	a5,a5,136 # 2088 <threads+0x68>
 332:	02f507b3          	mul	a5,a0,a5
 336:	00002497          	auipc	s1,0x2
 33a:	cea48493          	addi	s1,s1,-790 # 2020 <threads>
 33e:	94be                	add	s1,s1,a5
 340:	490d                	li	s2,3
    thread_yield();
 342:	e85ff0ef          	jal	1c6 <thread_yield>
  while (threads[tid].state != T_EXITED) {
 346:	409c                	lw	a5,0(s1)
 348:	ff279de3          	bne	a5,s2,342 <thread_join+0x56>
 34c:	64e2                	ld	s1,24(sp)
 34e:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 350:	6789                	lui	a5,0x2
 352:	08878793          	addi	a5,a5,136 # 2088 <threads+0x68>
 356:	02f989b3          	mul	s3,s3,a5
 35a:	00002797          	auipc	a5,0x2
 35e:	cc678793          	addi	a5,a5,-826 # 2020 <threads>
 362:	97ce                	add	a5,a5,s3
 364:	0007a023          	sw	zero,0(a5)
  return 0;
 368:	4501                	li	a0,0
}
 36a:	70a2                	ld	ra,40(sp)
 36c:	7402                	ld	s0,32(sp)
 36e:	69a2                	ld	s3,8(sp)
 370:	6145                	addi	sp,sp,48
 372:	8082                	ret
    return -1;
 374:	557d                	li	a0,-1
}
 376:	8082                	ret
    return -1;
 378:	557d                	li	a0,-1
 37a:	bfc5                	j	36a <thread_join+0x7e>
    return -1;
 37c:	557d                	li	a0,-1
 37e:	b7f5                	j	36a <thread_join+0x7e>

0000000000000380 <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 380:	1101                	addi	sp,sp,-32
 382:	ec06                	sd	ra,24(sp)
 384:	e822                	sd	s0,16(sp)
 386:	e426                	sd	s1,8(sp)
 388:	e04a                	sd	s2,0(sp)
 38a:	1000                	addi	s0,sp,32
 38c:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 38e:	4905                	li	s2,1
 390:	a019                	j	396 <mutex_lock+0x16>
    thread_yield();
 392:	e35ff0ef          	jal	1c6 <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 396:	87ca                	mv	a5,s2
 398:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 39c:	2781                	sext.w	a5,a5
 39e:	fbf5                	bnez	a5,392 <mutex_lock+0x12>
  }
}
 3a0:	60e2                	ld	ra,24(sp)
 3a2:	6442                	ld	s0,16(sp)
 3a4:	64a2                	ld	s1,8(sp)
 3a6:	6902                	ld	s2,0(sp)
 3a8:	6105                	addi	sp,sp,32
 3aa:	8082                	ret

00000000000003ac <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 3ac:	1141                	addi	sp,sp,-16
 3ae:	e422                	sd	s0,8(sp)
 3b0:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 3b2:	0310000f          	fence	rw,w
 3b6:	00052023          	sw	zero,0(a0)
}
 3ba:	6422                	ld	s0,8(sp)
 3bc:	0141                	addi	sp,sp,16
 3be:	8082                	ret

00000000000003c0 <thread_switch>:
 3c0:	00153023          	sd	ra,0(a0)
 3c4:	00253423          	sd	sp,8(a0)
 3c8:	e900                	sd	s0,16(a0)
 3ca:	ed04                	sd	s1,24(a0)
 3cc:	03253023          	sd	s2,32(a0)
 3d0:	03353423          	sd	s3,40(a0)
 3d4:	03453823          	sd	s4,48(a0)
 3d8:	03553c23          	sd	s5,56(a0)
 3dc:	05653023          	sd	s6,64(a0)
 3e0:	05753423          	sd	s7,72(a0)
 3e4:	05853823          	sd	s8,80(a0)
 3e8:	05953c23          	sd	s9,88(a0)
 3ec:	07a53023          	sd	s10,96(a0)
 3f0:	07b53423          	sd	s11,104(a0)
 3f4:	0005b083          	ld	ra,0(a1)
 3f8:	0085b103          	ld	sp,8(a1)
 3fc:	6980                	ld	s0,16(a1)
 3fe:	6d84                	ld	s1,24(a1)
 400:	0205b903          	ld	s2,32(a1)
 404:	0285b983          	ld	s3,40(a1)
 408:	0305ba03          	ld	s4,48(a1)
 40c:	0385ba83          	ld	s5,56(a1)
 410:	0405bb03          	ld	s6,64(a1)
 414:	0485bb83          	ld	s7,72(a1)
 418:	0505bc03          	ld	s8,80(a1)
 41c:	0585bc83          	ld	s9,88(a1)
 420:	0605bd03          	ld	s10,96(a1)
 424:	0685bd83          	ld	s11,104(a1)
 428:	8082                	ret

000000000000042a <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 42a:	1141                	addi	sp,sp,-16
 42c:	e406                	sd	ra,8(sp)
 42e:	e022                	sd	s0,0(sp)
 430:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 432:	bcfff0ef          	jal	0 <main>
  exit(r);
 436:	288000ef          	jal	6be <exit>

000000000000043a <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 43a:	1141                	addi	sp,sp,-16
 43c:	e422                	sd	s0,8(sp)
 43e:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 440:	87aa                	mv	a5,a0
 442:	0585                	addi	a1,a1,1
 444:	0785                	addi	a5,a5,1
 446:	fff5c703          	lbu	a4,-1(a1)
 44a:	fee78fa3          	sb	a4,-1(a5)
 44e:	fb75                	bnez	a4,442 <strcpy+0x8>
    ;
  return os;
}
 450:	6422                	ld	s0,8(sp)
 452:	0141                	addi	sp,sp,16
 454:	8082                	ret

0000000000000456 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 456:	1141                	addi	sp,sp,-16
 458:	e422                	sd	s0,8(sp)
 45a:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 45c:	00054783          	lbu	a5,0(a0)
 460:	cb91                	beqz	a5,474 <strcmp+0x1e>
 462:	0005c703          	lbu	a4,0(a1)
 466:	00f71763          	bne	a4,a5,474 <strcmp+0x1e>
    p++, q++;
 46a:	0505                	addi	a0,a0,1
 46c:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 46e:	00054783          	lbu	a5,0(a0)
 472:	fbe5                	bnez	a5,462 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 474:	0005c503          	lbu	a0,0(a1)
}
 478:	40a7853b          	subw	a0,a5,a0
 47c:	6422                	ld	s0,8(sp)
 47e:	0141                	addi	sp,sp,16
 480:	8082                	ret

0000000000000482 <strlen>:

uint
strlen(const char *s)
{
 482:	1141                	addi	sp,sp,-16
 484:	e422                	sd	s0,8(sp)
 486:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 488:	00054783          	lbu	a5,0(a0)
 48c:	cf91                	beqz	a5,4a8 <strlen+0x26>
 48e:	0505                	addi	a0,a0,1
 490:	87aa                	mv	a5,a0
 492:	86be                	mv	a3,a5
 494:	0785                	addi	a5,a5,1
 496:	fff7c703          	lbu	a4,-1(a5)
 49a:	ff65                	bnez	a4,492 <strlen+0x10>
 49c:	40a6853b          	subw	a0,a3,a0
 4a0:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 4a2:	6422                	ld	s0,8(sp)
 4a4:	0141                	addi	sp,sp,16
 4a6:	8082                	ret
  for (n = 0; s[n]; n++)
 4a8:	4501                	li	a0,0
 4aa:	bfe5                	j	4a2 <strlen+0x20>

00000000000004ac <memset>:

void *
memset(void *dst, int c, uint n)
{
 4ac:	1141                	addi	sp,sp,-16
 4ae:	e422                	sd	s0,8(sp)
 4b0:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 4b2:	ca19                	beqz	a2,4c8 <memset+0x1c>
 4b4:	87aa                	mv	a5,a0
 4b6:	1602                	slli	a2,a2,0x20
 4b8:	9201                	srli	a2,a2,0x20
 4ba:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 4be:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 4c2:	0785                	addi	a5,a5,1
 4c4:	fee79de3          	bne	a5,a4,4be <memset+0x12>
  }
  return dst;
}
 4c8:	6422                	ld	s0,8(sp)
 4ca:	0141                	addi	sp,sp,16
 4cc:	8082                	ret

00000000000004ce <strchr>:

char *
strchr(const char *s, char c)
{
 4ce:	1141                	addi	sp,sp,-16
 4d0:	e422                	sd	s0,8(sp)
 4d2:	0800                	addi	s0,sp,16
  for (; *s; s++)
 4d4:	00054783          	lbu	a5,0(a0)
 4d8:	cb99                	beqz	a5,4ee <strchr+0x20>
    if (*s == c)
 4da:	00f58763          	beq	a1,a5,4e8 <strchr+0x1a>
  for (; *s; s++)
 4de:	0505                	addi	a0,a0,1
 4e0:	00054783          	lbu	a5,0(a0)
 4e4:	fbfd                	bnez	a5,4da <strchr+0xc>
      return (char *)s;
  return 0;
 4e6:	4501                	li	a0,0
}
 4e8:	6422                	ld	s0,8(sp)
 4ea:	0141                	addi	sp,sp,16
 4ec:	8082                	ret
  return 0;
 4ee:	4501                	li	a0,0
 4f0:	bfe5                	j	4e8 <strchr+0x1a>

00000000000004f2 <gets>:

char *
gets(char *buf, int max)
{
 4f2:	711d                	addi	sp,sp,-96
 4f4:	ec86                	sd	ra,88(sp)
 4f6:	e8a2                	sd	s0,80(sp)
 4f8:	e4a6                	sd	s1,72(sp)
 4fa:	e0ca                	sd	s2,64(sp)
 4fc:	fc4e                	sd	s3,56(sp)
 4fe:	f852                	sd	s4,48(sp)
 500:	f456                	sd	s5,40(sp)
 502:	f05a                	sd	s6,32(sp)
 504:	ec5e                	sd	s7,24(sp)
 506:	1080                	addi	s0,sp,96
 508:	8baa                	mv	s7,a0
 50a:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 50c:	892a                	mv	s2,a0
 50e:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 510:	4aa9                	li	s5,10
 512:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 514:	89a6                	mv	s3,s1
 516:	2485                	addiw	s1,s1,1
 518:	0344d663          	bge	s1,s4,544 <gets+0x52>
    cc = read(0, &c, 1);
 51c:	4605                	li	a2,1
 51e:	faf40593          	addi	a1,s0,-81
 522:	4501                	li	a0,0
 524:	1b2000ef          	jal	6d6 <read>
    if (cc < 1)
 528:	00a05e63          	blez	a0,544 <gets+0x52>
    buf[i++] = c;
 52c:	faf44783          	lbu	a5,-81(s0)
 530:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 534:	01578763          	beq	a5,s5,542 <gets+0x50>
 538:	0905                	addi	s2,s2,1
 53a:	fd679de3          	bne	a5,s6,514 <gets+0x22>
    buf[i++] = c;
 53e:	89a6                	mv	s3,s1
 540:	a011                	j	544 <gets+0x52>
 542:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 544:	99de                	add	s3,s3,s7
 546:	00098023          	sb	zero,0(s3)
  return buf;
}
 54a:	855e                	mv	a0,s7
 54c:	60e6                	ld	ra,88(sp)
 54e:	6446                	ld	s0,80(sp)
 550:	64a6                	ld	s1,72(sp)
 552:	6906                	ld	s2,64(sp)
 554:	79e2                	ld	s3,56(sp)
 556:	7a42                	ld	s4,48(sp)
 558:	7aa2                	ld	s5,40(sp)
 55a:	7b02                	ld	s6,32(sp)
 55c:	6be2                	ld	s7,24(sp)
 55e:	6125                	addi	sp,sp,96
 560:	8082                	ret

0000000000000562 <stat>:

int
stat(const char *n, struct stat *st)
{
 562:	1101                	addi	sp,sp,-32
 564:	ec06                	sd	ra,24(sp)
 566:	e822                	sd	s0,16(sp)
 568:	e04a                	sd	s2,0(sp)
 56a:	1000                	addi	s0,sp,32
 56c:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 56e:	4581                	li	a1,0
 570:	18e000ef          	jal	6fe <open>
  if (fd < 0)
 574:	02054263          	bltz	a0,598 <stat+0x36>
 578:	e426                	sd	s1,8(sp)
 57a:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 57c:	85ca                	mv	a1,s2
 57e:	198000ef          	jal	716 <fstat>
 582:	892a                	mv	s2,a0
  close(fd);
 584:	8526                	mv	a0,s1
 586:	160000ef          	jal	6e6 <close>
  return r;
 58a:	64a2                	ld	s1,8(sp)
}
 58c:	854a                	mv	a0,s2
 58e:	60e2                	ld	ra,24(sp)
 590:	6442                	ld	s0,16(sp)
 592:	6902                	ld	s2,0(sp)
 594:	6105                	addi	sp,sp,32
 596:	8082                	ret
    return -1;
 598:	597d                	li	s2,-1
 59a:	bfcd                	j	58c <stat+0x2a>

000000000000059c <atoi>:

int
atoi(const char *s)
{
 59c:	1141                	addi	sp,sp,-16
 59e:	e422                	sd	s0,8(sp)
 5a0:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 5a2:	00054683          	lbu	a3,0(a0)
 5a6:	fd06879b          	addiw	a5,a3,-48
 5aa:	0ff7f793          	zext.b	a5,a5
 5ae:	4625                	li	a2,9
 5b0:	02f66863          	bltu	a2,a5,5e0 <atoi+0x44>
 5b4:	872a                	mv	a4,a0
  n = 0;
 5b6:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 5b8:	0705                	addi	a4,a4,1
 5ba:	0025179b          	slliw	a5,a0,0x2
 5be:	9fa9                	addw	a5,a5,a0
 5c0:	0017979b          	slliw	a5,a5,0x1
 5c4:	9fb5                	addw	a5,a5,a3
 5c6:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 5ca:	00074683          	lbu	a3,0(a4)
 5ce:	fd06879b          	addiw	a5,a3,-48
 5d2:	0ff7f793          	zext.b	a5,a5
 5d6:	fef671e3          	bgeu	a2,a5,5b8 <atoi+0x1c>
  return n;
}
 5da:	6422                	ld	s0,8(sp)
 5dc:	0141                	addi	sp,sp,16
 5de:	8082                	ret
  n = 0;
 5e0:	4501                	li	a0,0
 5e2:	bfe5                	j	5da <atoi+0x3e>

00000000000005e4 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 5e4:	1141                	addi	sp,sp,-16
 5e6:	e422                	sd	s0,8(sp)
 5e8:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 5ea:	02b57463          	bgeu	a0,a1,612 <memmove+0x2e>
    while (n-- > 0)
 5ee:	00c05f63          	blez	a2,60c <memmove+0x28>
 5f2:	1602                	slli	a2,a2,0x20
 5f4:	9201                	srli	a2,a2,0x20
 5f6:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 5fa:	872a                	mv	a4,a0
      *dst++ = *src++;
 5fc:	0585                	addi	a1,a1,1
 5fe:	0705                	addi	a4,a4,1
 600:	fff5c683          	lbu	a3,-1(a1)
 604:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 608:	fef71ae3          	bne	a4,a5,5fc <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 60c:	6422                	ld	s0,8(sp)
 60e:	0141                	addi	sp,sp,16
 610:	8082                	ret
    dst += n;
 612:	00c50733          	add	a4,a0,a2
    src += n;
 616:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 618:	fec05ae3          	blez	a2,60c <memmove+0x28>
 61c:	fff6079b          	addiw	a5,a2,-1
 620:	1782                	slli	a5,a5,0x20
 622:	9381                	srli	a5,a5,0x20
 624:	fff7c793          	not	a5,a5
 628:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 62a:	15fd                	addi	a1,a1,-1
 62c:	177d                	addi	a4,a4,-1
 62e:	0005c683          	lbu	a3,0(a1)
 632:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 636:	fee79ae3          	bne	a5,a4,62a <memmove+0x46>
 63a:	bfc9                	j	60c <memmove+0x28>

000000000000063c <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 63c:	1141                	addi	sp,sp,-16
 63e:	e422                	sd	s0,8(sp)
 640:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 642:	ca05                	beqz	a2,672 <memcmp+0x36>
 644:	fff6069b          	addiw	a3,a2,-1
 648:	1682                	slli	a3,a3,0x20
 64a:	9281                	srli	a3,a3,0x20
 64c:	0685                	addi	a3,a3,1
 64e:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 650:	00054783          	lbu	a5,0(a0)
 654:	0005c703          	lbu	a4,0(a1)
 658:	00e79863          	bne	a5,a4,668 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 65c:	0505                	addi	a0,a0,1
    p2++;
 65e:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 660:	fed518e3          	bne	a0,a3,650 <memcmp+0x14>
  }
  return 0;
 664:	4501                	li	a0,0
 666:	a019                	j	66c <memcmp+0x30>
      return *p1 - *p2;
 668:	40e7853b          	subw	a0,a5,a4
}
 66c:	6422                	ld	s0,8(sp)
 66e:	0141                	addi	sp,sp,16
 670:	8082                	ret
  return 0;
 672:	4501                	li	a0,0
 674:	bfe5                	j	66c <memcmp+0x30>

0000000000000676 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 676:	1141                	addi	sp,sp,-16
 678:	e406                	sd	ra,8(sp)
 67a:	e022                	sd	s0,0(sp)
 67c:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 67e:	f67ff0ef          	jal	5e4 <memmove>
}
 682:	60a2                	ld	ra,8(sp)
 684:	6402                	ld	s0,0(sp)
 686:	0141                	addi	sp,sp,16
 688:	8082                	ret

000000000000068a <sbrk>:

char *
sbrk(int n)
{
 68a:	1141                	addi	sp,sp,-16
 68c:	e406                	sd	ra,8(sp)
 68e:	e022                	sd	s0,0(sp)
 690:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 692:	4585                	li	a1,1
 694:	0b2000ef          	jal	746 <sys_sbrk>
}
 698:	60a2                	ld	ra,8(sp)
 69a:	6402                	ld	s0,0(sp)
 69c:	0141                	addi	sp,sp,16
 69e:	8082                	ret

00000000000006a0 <sbrklazy>:

char *
sbrklazy(int n)
{
 6a0:	1141                	addi	sp,sp,-16
 6a2:	e406                	sd	ra,8(sp)
 6a4:	e022                	sd	s0,0(sp)
 6a6:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 6a8:	4589                	li	a1,2
 6aa:	09c000ef          	jal	746 <sys_sbrk>
}
 6ae:	60a2                	ld	ra,8(sp)
 6b0:	6402                	ld	s0,0(sp)
 6b2:	0141                	addi	sp,sp,16
 6b4:	8082                	ret

00000000000006b6 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 6b6:	4885                	li	a7,1
 ecall
 6b8:	00000073          	ecall
 ret
 6bc:	8082                	ret

00000000000006be <exit>:
.global exit
exit:
 li a7, SYS_exit
 6be:	4889                	li	a7,2
 ecall
 6c0:	00000073          	ecall
 ret
 6c4:	8082                	ret

00000000000006c6 <wait>:
.global wait
wait:
 li a7, SYS_wait
 6c6:	488d                	li	a7,3
 ecall
 6c8:	00000073          	ecall
 ret
 6cc:	8082                	ret

00000000000006ce <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 6ce:	4891                	li	a7,4
 ecall
 6d0:	00000073          	ecall
 ret
 6d4:	8082                	ret

00000000000006d6 <read>:
.global read
read:
 li a7, SYS_read
 6d6:	4895                	li	a7,5
 ecall
 6d8:	00000073          	ecall
 ret
 6dc:	8082                	ret

00000000000006de <write>:
.global write
write:
 li a7, SYS_write
 6de:	48c1                	li	a7,16
 ecall
 6e0:	00000073          	ecall
 ret
 6e4:	8082                	ret

00000000000006e6 <close>:
.global close
close:
 li a7, SYS_close
 6e6:	48d5                	li	a7,21
 ecall
 6e8:	00000073          	ecall
 ret
 6ec:	8082                	ret

00000000000006ee <kill>:
.global kill
kill:
 li a7, SYS_kill
 6ee:	4899                	li	a7,6
 ecall
 6f0:	00000073          	ecall
 ret
 6f4:	8082                	ret

00000000000006f6 <exec>:
.global exec
exec:
 li a7, SYS_exec
 6f6:	489d                	li	a7,7
 ecall
 6f8:	00000073          	ecall
 ret
 6fc:	8082                	ret

00000000000006fe <open>:
.global open
open:
 li a7, SYS_open
 6fe:	48bd                	li	a7,15
 ecall
 700:	00000073          	ecall
 ret
 704:	8082                	ret

0000000000000706 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 706:	48c5                	li	a7,17
 ecall
 708:	00000073          	ecall
 ret
 70c:	8082                	ret

000000000000070e <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 70e:	48c9                	li	a7,18
 ecall
 710:	00000073          	ecall
 ret
 714:	8082                	ret

0000000000000716 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 716:	48a1                	li	a7,8
 ecall
 718:	00000073          	ecall
 ret
 71c:	8082                	ret

000000000000071e <link>:
.global link
link:
 li a7, SYS_link
 71e:	48cd                	li	a7,19
 ecall
 720:	00000073          	ecall
 ret
 724:	8082                	ret

0000000000000726 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 726:	48d1                	li	a7,20
 ecall
 728:	00000073          	ecall
 ret
 72c:	8082                	ret

000000000000072e <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 72e:	48a5                	li	a7,9
 ecall
 730:	00000073          	ecall
 ret
 734:	8082                	ret

0000000000000736 <dup>:
.global dup
dup:
 li a7, SYS_dup
 736:	48a9                	li	a7,10
 ecall
 738:	00000073          	ecall
 ret
 73c:	8082                	ret

000000000000073e <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 73e:	48ad                	li	a7,11
 ecall
 740:	00000073          	ecall
 ret
 744:	8082                	ret

0000000000000746 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 746:	48b1                	li	a7,12
 ecall
 748:	00000073          	ecall
 ret
 74c:	8082                	ret

000000000000074e <pause>:
.global pause
pause:
 li a7, SYS_pause
 74e:	48b5                	li	a7,13
 ecall
 750:	00000073          	ecall
 ret
 754:	8082                	ret

0000000000000756 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 756:	48b9                	li	a7,14
 ecall
 758:	00000073          	ecall
 ret
 75c:	8082                	ret

000000000000075e <sync>:
.global sync
sync:
 li a7, SYS_sync
 75e:	48d9                	li	a7,22
 ecall
 760:	00000073          	ecall
 ret
 764:	8082                	ret

0000000000000766 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 766:	48e5                	li	a7,25
 ecall
 768:	00000073          	ecall
 ret
 76c:	8082                	ret

000000000000076e <trace>:
.global trace
trace:
 li a7, SYS_trace
 76e:	48f1                	li	a7,28
 ecall
 770:	00000073          	ecall
 ret
 774:	8082                	ret

0000000000000776 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 776:	48e9                	li	a7,26
 ecall
 778:	00000073          	ecall
 ret
 77c:	8082                	ret

000000000000077e <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 77e:	48ed                	li	a7,27
 ecall
 780:	00000073          	ecall
 ret
 784:	8082                	ret

0000000000000786 <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 786:	48dd                	li	a7,23
 ecall
 788:	00000073          	ecall
 ret
 78c:	8082                	ret

000000000000078e <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 78e:	48e1                	li	a7,24
 ecall
 790:	00000073          	ecall
 ret
 794:	8082                	ret

0000000000000796 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 796:	1101                	addi	sp,sp,-32
 798:	ec06                	sd	ra,24(sp)
 79a:	e822                	sd	s0,16(sp)
 79c:	1000                	addi	s0,sp,32
 79e:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 7a2:	4605                	li	a2,1
 7a4:	fef40593          	addi	a1,s0,-17
 7a8:	f37ff0ef          	jal	6de <write>
}
 7ac:	60e2                	ld	ra,24(sp)
 7ae:	6442                	ld	s0,16(sp)
 7b0:	6105                	addi	sp,sp,32
 7b2:	8082                	ret

00000000000007b4 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 7b4:	715d                	addi	sp,sp,-80
 7b6:	e486                	sd	ra,72(sp)
 7b8:	e0a2                	sd	s0,64(sp)
 7ba:	f84a                	sd	s2,48(sp)
 7bc:	0880                	addi	s0,sp,80
 7be:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 7c0:	c299                	beqz	a3,7c6 <printint+0x12>
 7c2:	0805c363          	bltz	a1,848 <printint+0x94>
  neg = 0;
 7c6:	4881                	li	a7,0
 7c8:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 7cc:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 7ce:	00000517          	auipc	a0,0x0
 7d2:	58250513          	addi	a0,a0,1410 # d50 <digits>
 7d6:	883e                	mv	a6,a5
 7d8:	2785                	addiw	a5,a5,1
 7da:	02c5f733          	remu	a4,a1,a2
 7de:	972a                	add	a4,a4,a0
 7e0:	00074703          	lbu	a4,0(a4)
 7e4:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 7e8:	872e                	mv	a4,a1
 7ea:	02c5d5b3          	divu	a1,a1,a2
 7ee:	0685                	addi	a3,a3,1
 7f0:	fec773e3          	bgeu	a4,a2,7d6 <printint+0x22>
  if (neg)
 7f4:	00088b63          	beqz	a7,80a <printint+0x56>
    buf[i++] = '-';
 7f8:	fd078793          	addi	a5,a5,-48
 7fc:	97a2                	add	a5,a5,s0
 7fe:	02d00713          	li	a4,45
 802:	fee78423          	sb	a4,-24(a5)
 806:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 80a:	02f05a63          	blez	a5,83e <printint+0x8a>
 80e:	fc26                	sd	s1,56(sp)
 810:	f44e                	sd	s3,40(sp)
 812:	fb840713          	addi	a4,s0,-72
 816:	00f704b3          	add	s1,a4,a5
 81a:	fff70993          	addi	s3,a4,-1
 81e:	99be                	add	s3,s3,a5
 820:	37fd                	addiw	a5,a5,-1
 822:	1782                	slli	a5,a5,0x20
 824:	9381                	srli	a5,a5,0x20
 826:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 82a:	fff4c583          	lbu	a1,-1(s1)
 82e:	854a                	mv	a0,s2
 830:	f67ff0ef          	jal	796 <putc>
  while (--i >= 0)
 834:	14fd                	addi	s1,s1,-1
 836:	ff349ae3          	bne	s1,s3,82a <printint+0x76>
 83a:	74e2                	ld	s1,56(sp)
 83c:	79a2                	ld	s3,40(sp)
}
 83e:	60a6                	ld	ra,72(sp)
 840:	6406                	ld	s0,64(sp)
 842:	7942                	ld	s2,48(sp)
 844:	6161                	addi	sp,sp,80
 846:	8082                	ret
    x = -xx;
 848:	40b005b3          	neg	a1,a1
    neg = 1;
 84c:	4885                	li	a7,1
    x = -xx;
 84e:	bfad                	j	7c8 <printint+0x14>

0000000000000850 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 850:	711d                	addi	sp,sp,-96
 852:	ec86                	sd	ra,88(sp)
 854:	e8a2                	sd	s0,80(sp)
 856:	e0ca                	sd	s2,64(sp)
 858:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 85a:	0005c903          	lbu	s2,0(a1)
 85e:	28090663          	beqz	s2,aea <vprintf+0x29a>
 862:	e4a6                	sd	s1,72(sp)
 864:	fc4e                	sd	s3,56(sp)
 866:	f852                	sd	s4,48(sp)
 868:	f456                	sd	s5,40(sp)
 86a:	f05a                	sd	s6,32(sp)
 86c:	ec5e                	sd	s7,24(sp)
 86e:	e862                	sd	s8,16(sp)
 870:	e466                	sd	s9,8(sp)
 872:	8b2a                	mv	s6,a0
 874:	8a2e                	mv	s4,a1
 876:	8bb2                	mv	s7,a2
  state = 0;
 878:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 87a:	4481                	li	s1,0
 87c:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 87e:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 882:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 886:	06c00c93          	li	s9,108
 88a:	a005                	j	8aa <vprintf+0x5a>
        putc(fd, c0);
 88c:	85ca                	mv	a1,s2
 88e:	855a                	mv	a0,s6
 890:	f07ff0ef          	jal	796 <putc>
 894:	a019                	j	89a <vprintf+0x4a>
    } else if (state == '%') {
 896:	03598263          	beq	s3,s5,8ba <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 89a:	2485                	addiw	s1,s1,1
 89c:	8726                	mv	a4,s1
 89e:	009a07b3          	add	a5,s4,s1
 8a2:	0007c903          	lbu	s2,0(a5)
 8a6:	22090a63          	beqz	s2,ada <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 8aa:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 8ae:	fe0994e3          	bnez	s3,896 <vprintf+0x46>
      if (c0 == '%') {
 8b2:	fd579de3          	bne	a5,s5,88c <vprintf+0x3c>
        state = '%';
 8b6:	89be                	mv	s3,a5
 8b8:	b7cd                	j	89a <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 8ba:	00ea06b3          	add	a3,s4,a4
 8be:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 8c2:	8636                	mv	a2,a3
      if (c1)
 8c4:	c681                	beqz	a3,8cc <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 8c6:	9752                	add	a4,a4,s4
 8c8:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 8cc:	05878363          	beq	a5,s8,912 <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 8d0:	05978d63          	beq	a5,s9,92a <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 8d4:	07500713          	li	a4,117
 8d8:	0ee78763          	beq	a5,a4,9c6 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 8dc:	07800713          	li	a4,120
 8e0:	12e78963          	beq	a5,a4,a12 <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 8e4:	07000713          	li	a4,112
 8e8:	14e78e63          	beq	a5,a4,a44 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 8ec:	06300713          	li	a4,99
 8f0:	18e78e63          	beq	a5,a4,a8c <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 8f4:	07300713          	li	a4,115
 8f8:	1ae78463          	beq	a5,a4,aa0 <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 8fc:	02500713          	li	a4,37
 900:	04e79563          	bne	a5,a4,94a <vprintf+0xfa>
        putc(fd, '%');
 904:	02500593          	li	a1,37
 908:	855a                	mv	a0,s6
 90a:	e8dff0ef          	jal	796 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 90e:	4981                	li	s3,0
 910:	b769                	j	89a <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 912:	008b8913          	addi	s2,s7,8
 916:	4685                	li	a3,1
 918:	4629                	li	a2,10
 91a:	000ba583          	lw	a1,0(s7)
 91e:	855a                	mv	a0,s6
 920:	e95ff0ef          	jal	7b4 <printint>
 924:	8bca                	mv	s7,s2
      state = 0;
 926:	4981                	li	s3,0
 928:	bf8d                	j	89a <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 92a:	06400793          	li	a5,100
 92e:	02f68963          	beq	a3,a5,960 <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 932:	06c00793          	li	a5,108
 936:	04f68263          	beq	a3,a5,97a <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 93a:	07500793          	li	a5,117
 93e:	0af68063          	beq	a3,a5,9de <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 942:	07800793          	li	a5,120
 946:	0ef68263          	beq	a3,a5,a2a <vprintf+0x1da>
        putc(fd, '%');
 94a:	02500593          	li	a1,37
 94e:	855a                	mv	a0,s6
 950:	e47ff0ef          	jal	796 <putc>
        putc(fd, c0);
 954:	85ca                	mv	a1,s2
 956:	855a                	mv	a0,s6
 958:	e3fff0ef          	jal	796 <putc>
      state = 0;
 95c:	4981                	li	s3,0
 95e:	bf35                	j	89a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 960:	008b8913          	addi	s2,s7,8
 964:	4685                	li	a3,1
 966:	4629                	li	a2,10
 968:	000bb583          	ld	a1,0(s7)
 96c:	855a                	mv	a0,s6
 96e:	e47ff0ef          	jal	7b4 <printint>
        i += 1;
 972:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 974:	8bca                	mv	s7,s2
      state = 0;
 976:	4981                	li	s3,0
        i += 1;
 978:	b70d                	j	89a <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 97a:	06400793          	li	a5,100
 97e:	02f60763          	beq	a2,a5,9ac <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 982:	07500793          	li	a5,117
 986:	06f60963          	beq	a2,a5,9f8 <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 98a:	07800793          	li	a5,120
 98e:	faf61ee3          	bne	a2,a5,94a <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 992:	008b8913          	addi	s2,s7,8
 996:	4681                	li	a3,0
 998:	4641                	li	a2,16
 99a:	000bb583          	ld	a1,0(s7)
 99e:	855a                	mv	a0,s6
 9a0:	e15ff0ef          	jal	7b4 <printint>
        i += 2;
 9a4:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 9a6:	8bca                	mv	s7,s2
      state = 0;
 9a8:	4981                	li	s3,0
        i += 2;
 9aa:	bdc5                	j	89a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 9ac:	008b8913          	addi	s2,s7,8
 9b0:	4685                	li	a3,1
 9b2:	4629                	li	a2,10
 9b4:	000bb583          	ld	a1,0(s7)
 9b8:	855a                	mv	a0,s6
 9ba:	dfbff0ef          	jal	7b4 <printint>
        i += 2;
 9be:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 9c0:	8bca                	mv	s7,s2
      state = 0;
 9c2:	4981                	li	s3,0
        i += 2;
 9c4:	bdd9                	j	89a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 9c6:	008b8913          	addi	s2,s7,8
 9ca:	4681                	li	a3,0
 9cc:	4629                	li	a2,10
 9ce:	000be583          	lwu	a1,0(s7)
 9d2:	855a                	mv	a0,s6
 9d4:	de1ff0ef          	jal	7b4 <printint>
 9d8:	8bca                	mv	s7,s2
      state = 0;
 9da:	4981                	li	s3,0
 9dc:	bd7d                	j	89a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 9de:	008b8913          	addi	s2,s7,8
 9e2:	4681                	li	a3,0
 9e4:	4629                	li	a2,10
 9e6:	000bb583          	ld	a1,0(s7)
 9ea:	855a                	mv	a0,s6
 9ec:	dc9ff0ef          	jal	7b4 <printint>
        i += 1;
 9f0:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 9f2:	8bca                	mv	s7,s2
      state = 0;
 9f4:	4981                	li	s3,0
        i += 1;
 9f6:	b555                	j	89a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 9f8:	008b8913          	addi	s2,s7,8
 9fc:	4681                	li	a3,0
 9fe:	4629                	li	a2,10
 a00:	000bb583          	ld	a1,0(s7)
 a04:	855a                	mv	a0,s6
 a06:	dafff0ef          	jal	7b4 <printint>
        i += 2;
 a0a:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 a0c:	8bca                	mv	s7,s2
      state = 0;
 a0e:	4981                	li	s3,0
        i += 2;
 a10:	b569                	j	89a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 a12:	008b8913          	addi	s2,s7,8
 a16:	4681                	li	a3,0
 a18:	4641                	li	a2,16
 a1a:	000be583          	lwu	a1,0(s7)
 a1e:	855a                	mv	a0,s6
 a20:	d95ff0ef          	jal	7b4 <printint>
 a24:	8bca                	mv	s7,s2
      state = 0;
 a26:	4981                	li	s3,0
 a28:	bd8d                	j	89a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 a2a:	008b8913          	addi	s2,s7,8
 a2e:	4681                	li	a3,0
 a30:	4641                	li	a2,16
 a32:	000bb583          	ld	a1,0(s7)
 a36:	855a                	mv	a0,s6
 a38:	d7dff0ef          	jal	7b4 <printint>
        i += 1;
 a3c:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 a3e:	8bca                	mv	s7,s2
      state = 0;
 a40:	4981                	li	s3,0
        i += 1;
 a42:	bda1                	j	89a <vprintf+0x4a>
 a44:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 a46:	008b8d13          	addi	s10,s7,8
 a4a:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 a4e:	03000593          	li	a1,48
 a52:	855a                	mv	a0,s6
 a54:	d43ff0ef          	jal	796 <putc>
  putc(fd, 'x');
 a58:	07800593          	li	a1,120
 a5c:	855a                	mv	a0,s6
 a5e:	d39ff0ef          	jal	796 <putc>
 a62:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 a64:	00000b97          	auipc	s7,0x0
 a68:	2ecb8b93          	addi	s7,s7,748 # d50 <digits>
 a6c:	03c9d793          	srli	a5,s3,0x3c
 a70:	97de                	add	a5,a5,s7
 a72:	0007c583          	lbu	a1,0(a5)
 a76:	855a                	mv	a0,s6
 a78:	d1fff0ef          	jal	796 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 a7c:	0992                	slli	s3,s3,0x4
 a7e:	397d                	addiw	s2,s2,-1
 a80:	fe0916e3          	bnez	s2,a6c <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 a84:	8bea                	mv	s7,s10
      state = 0;
 a86:	4981                	li	s3,0
 a88:	6d02                	ld	s10,0(sp)
 a8a:	bd01                	j	89a <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 a8c:	008b8913          	addi	s2,s7,8
 a90:	000bc583          	lbu	a1,0(s7)
 a94:	855a                	mv	a0,s6
 a96:	d01ff0ef          	jal	796 <putc>
 a9a:	8bca                	mv	s7,s2
      state = 0;
 a9c:	4981                	li	s3,0
 a9e:	bbf5                	j	89a <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 aa0:	008b8993          	addi	s3,s7,8
 aa4:	000bb903          	ld	s2,0(s7)
 aa8:	00090f63          	beqz	s2,ac6 <vprintf+0x276>
        for (; *s; s++)
 aac:	00094583          	lbu	a1,0(s2)
 ab0:	c195                	beqz	a1,ad4 <vprintf+0x284>
          putc(fd, *s);
 ab2:	855a                	mv	a0,s6
 ab4:	ce3ff0ef          	jal	796 <putc>
        for (; *s; s++)
 ab8:	0905                	addi	s2,s2,1
 aba:	00094583          	lbu	a1,0(s2)
 abe:	f9f5                	bnez	a1,ab2 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 ac0:	8bce                	mv	s7,s3
      state = 0;
 ac2:	4981                	li	s3,0
 ac4:	bbd9                	j	89a <vprintf+0x4a>
          s = "(null)";
 ac6:	00000917          	auipc	s2,0x0
 aca:	28290913          	addi	s2,s2,642 # d48 <malloc+0x176>
        for (; *s; s++)
 ace:	02800593          	li	a1,40
 ad2:	b7c5                	j	ab2 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 ad4:	8bce                	mv	s7,s3
      state = 0;
 ad6:	4981                	li	s3,0
 ad8:	b3c9                	j	89a <vprintf+0x4a>
 ada:	64a6                	ld	s1,72(sp)
 adc:	79e2                	ld	s3,56(sp)
 ade:	7a42                	ld	s4,48(sp)
 ae0:	7aa2                	ld	s5,40(sp)
 ae2:	7b02                	ld	s6,32(sp)
 ae4:	6be2                	ld	s7,24(sp)
 ae6:	6c42                	ld	s8,16(sp)
 ae8:	6ca2                	ld	s9,8(sp)
    }
  }
}
 aea:	60e6                	ld	ra,88(sp)
 aec:	6446                	ld	s0,80(sp)
 aee:	6906                	ld	s2,64(sp)
 af0:	6125                	addi	sp,sp,96
 af2:	8082                	ret

0000000000000af4 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 af4:	715d                	addi	sp,sp,-80
 af6:	ec06                	sd	ra,24(sp)
 af8:	e822                	sd	s0,16(sp)
 afa:	1000                	addi	s0,sp,32
 afc:	e010                	sd	a2,0(s0)
 afe:	e414                	sd	a3,8(s0)
 b00:	e818                	sd	a4,16(s0)
 b02:	ec1c                	sd	a5,24(s0)
 b04:	03043023          	sd	a6,32(s0)
 b08:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 b0c:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 b10:	8622                	mv	a2,s0
 b12:	d3fff0ef          	jal	850 <vprintf>
}
 b16:	60e2                	ld	ra,24(sp)
 b18:	6442                	ld	s0,16(sp)
 b1a:	6161                	addi	sp,sp,80
 b1c:	8082                	ret

0000000000000b1e <printf>:

void
printf(const char *fmt, ...)
{
 b1e:	711d                	addi	sp,sp,-96
 b20:	ec06                	sd	ra,24(sp)
 b22:	e822                	sd	s0,16(sp)
 b24:	1000                	addi	s0,sp,32
 b26:	e40c                	sd	a1,8(s0)
 b28:	e810                	sd	a2,16(s0)
 b2a:	ec14                	sd	a3,24(s0)
 b2c:	f018                	sd	a4,32(s0)
 b2e:	f41c                	sd	a5,40(s0)
 b30:	03043823          	sd	a6,48(s0)
 b34:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 b38:	00840613          	addi	a2,s0,8
 b3c:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 b40:	85aa                	mv	a1,a0
 b42:	4505                	li	a0,1
 b44:	d0dff0ef          	jal	850 <vprintf>
}
 b48:	60e2                	ld	ra,24(sp)
 b4a:	6442                	ld	s0,16(sp)
 b4c:	6125                	addi	sp,sp,96
 b4e:	8082                	ret

0000000000000b50 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 b50:	1141                	addi	sp,sp,-16
 b52:	e422                	sd	s0,8(sp)
 b54:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 b56:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b5a:	00001797          	auipc	a5,0x1
 b5e:	4be7b783          	ld	a5,1214(a5) # 2018 <freep>
 b62:	a02d                	j	b8c <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 b64:	4618                	lw	a4,8(a2)
 b66:	9f2d                	addw	a4,a4,a1
 b68:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 b6c:	6398                	ld	a4,0(a5)
 b6e:	6310                	ld	a2,0(a4)
 b70:	a83d                	j	bae <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 b72:	ff852703          	lw	a4,-8(a0)
 b76:	9f31                	addw	a4,a4,a2
 b78:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 b7a:	ff053683          	ld	a3,-16(a0)
 b7e:	a091                	j	bc2 <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b80:	6398                	ld	a4,0(a5)
 b82:	00e7e463          	bltu	a5,a4,b8a <free+0x3a>
 b86:	00e6ea63          	bltu	a3,a4,b9a <free+0x4a>
{
 b8a:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b8c:	fed7fae3          	bgeu	a5,a3,b80 <free+0x30>
 b90:	6398                	ld	a4,0(a5)
 b92:	00e6e463          	bltu	a3,a4,b9a <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b96:	fee7eae3          	bltu	a5,a4,b8a <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 b9a:	ff852583          	lw	a1,-8(a0)
 b9e:	6390                	ld	a2,0(a5)
 ba0:	02059813          	slli	a6,a1,0x20
 ba4:	01c85713          	srli	a4,a6,0x1c
 ba8:	9736                	add	a4,a4,a3
 baa:	fae60de3          	beq	a2,a4,b64 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 bae:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 bb2:	4790                	lw	a2,8(a5)
 bb4:	02061593          	slli	a1,a2,0x20
 bb8:	01c5d713          	srli	a4,a1,0x1c
 bbc:	973e                	add	a4,a4,a5
 bbe:	fae68ae3          	beq	a3,a4,b72 <free+0x22>
    p->s.ptr = bp->s.ptr;
 bc2:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 bc4:	00001717          	auipc	a4,0x1
 bc8:	44f73a23          	sd	a5,1108(a4) # 2018 <freep>
}
 bcc:	6422                	ld	s0,8(sp)
 bce:	0141                	addi	sp,sp,16
 bd0:	8082                	ret

0000000000000bd2 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 bd2:	7139                	addi	sp,sp,-64
 bd4:	fc06                	sd	ra,56(sp)
 bd6:	f822                	sd	s0,48(sp)
 bd8:	f426                	sd	s1,40(sp)
 bda:	ec4e                	sd	s3,24(sp)
 bdc:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 bde:	02051493          	slli	s1,a0,0x20
 be2:	9081                	srli	s1,s1,0x20
 be4:	04bd                	addi	s1,s1,15
 be6:	8091                	srli	s1,s1,0x4
 be8:	0014899b          	addiw	s3,s1,1
 bec:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 bee:	00001517          	auipc	a0,0x1
 bf2:	42a53503          	ld	a0,1066(a0) # 2018 <freep>
 bf6:	c915                	beqz	a0,c2a <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 bf8:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 bfa:	4798                	lw	a4,8(a5)
 bfc:	08977a63          	bgeu	a4,s1,c90 <malloc+0xbe>
 c00:	f04a                	sd	s2,32(sp)
 c02:	e852                	sd	s4,16(sp)
 c04:	e456                	sd	s5,8(sp)
 c06:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 c08:	8a4e                	mv	s4,s3
 c0a:	0009871b          	sext.w	a4,s3
 c0e:	6685                	lui	a3,0x1
 c10:	00d77363          	bgeu	a4,a3,c16 <malloc+0x44>
 c14:	6a05                	lui	s4,0x1
 c16:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 c1a:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 c1e:	00001917          	auipc	s2,0x1
 c22:	3fa90913          	addi	s2,s2,1018 # 2018 <freep>
  if (p == SBRK_ERROR)
 c26:	5afd                	li	s5,-1
 c28:	a081                	j	c68 <malloc+0x96>
 c2a:	f04a                	sd	s2,32(sp)
 c2c:	e852                	sd	s4,16(sp)
 c2e:	e456                	sd	s5,8(sp)
 c30:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 c32:	00012797          	auipc	a5,0x12
 c36:	82e78793          	addi	a5,a5,-2002 # 12460 <base>
 c3a:	00001717          	auipc	a4,0x1
 c3e:	3cf73f23          	sd	a5,990(a4) # 2018 <freep>
 c42:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 c44:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 c48:	b7c1                	j	c08 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 c4a:	6398                	ld	a4,0(a5)
 c4c:	e118                	sd	a4,0(a0)
 c4e:	a8a9                	j	ca8 <malloc+0xd6>
  hp->s.size = nu;
 c50:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 c54:	0541                	addi	a0,a0,16
 c56:	efbff0ef          	jal	b50 <free>
  return freep;
 c5a:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 c5e:	c12d                	beqz	a0,cc0 <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 c60:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 c62:	4798                	lw	a4,8(a5)
 c64:	02977263          	bgeu	a4,s1,c88 <malloc+0xb6>
    if (p == freep)
 c68:	00093703          	ld	a4,0(s2)
 c6c:	853e                	mv	a0,a5
 c6e:	fef719e3          	bne	a4,a5,c60 <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 c72:	8552                	mv	a0,s4
 c74:	a17ff0ef          	jal	68a <sbrk>
  if (p == SBRK_ERROR)
 c78:	fd551ce3          	bne	a0,s5,c50 <malloc+0x7e>
        return 0;
 c7c:	4501                	li	a0,0
 c7e:	7902                	ld	s2,32(sp)
 c80:	6a42                	ld	s4,16(sp)
 c82:	6aa2                	ld	s5,8(sp)
 c84:	6b02                	ld	s6,0(sp)
 c86:	a03d                	j	cb4 <malloc+0xe2>
 c88:	7902                	ld	s2,32(sp)
 c8a:	6a42                	ld	s4,16(sp)
 c8c:	6aa2                	ld	s5,8(sp)
 c8e:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 c90:	fae48de3          	beq	s1,a4,c4a <malloc+0x78>
        p->s.size -= nunits;
 c94:	4137073b          	subw	a4,a4,s3
 c98:	c798                	sw	a4,8(a5)
        p += p->s.size;
 c9a:	02071693          	slli	a3,a4,0x20
 c9e:	01c6d713          	srli	a4,a3,0x1c
 ca2:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 ca4:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 ca8:	00001717          	auipc	a4,0x1
 cac:	36a73823          	sd	a0,880(a4) # 2018 <freep>
      return (void *)(p + 1);
 cb0:	01078513          	addi	a0,a5,16
  }
}
 cb4:	70e2                	ld	ra,56(sp)
 cb6:	7442                	ld	s0,48(sp)
 cb8:	74a2                	ld	s1,40(sp)
 cba:	69e2                	ld	s3,24(sp)
 cbc:	6121                	addi	sp,sp,64
 cbe:	8082                	ret
 cc0:	7902                	ld	s2,32(sp)
 cc2:	6a42                	ld	s4,16(sp)
 cc4:	6aa2                	ld	s5,8(sp)
 cc6:	6b02                	ld	s6,0(sp)
 cc8:	b7f5                	j	cb4 <malloc+0xe2>
