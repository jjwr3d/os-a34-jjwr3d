
user/_dorphan:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:

char buf[BUFSZ];

int
main(int argc, char **argv)
{
   0:	1101                	addi	sp,sp,-32
   2:	ec06                	sd	ra,24(sp)
   4:	e822                	sd	s0,16(sp)
   6:	e426                	sd	s1,8(sp)
   8:	1000                	addi	s0,sp,32
  char *s = argv[0];
   a:	6184                	ld	s1,0(a1)

  if (mkdir("dd") != 0) {
   c:	00001517          	auipc	a0,0x1
  10:	c9450513          	addi	a0,a0,-876 # ca0 <malloc+0x100>
  14:	6e0000ef          	jal	6f4 <mkdir>
  18:	c919                	beqz	a0,2e <main+0x2e>
    printf("%s: mkdir dd failed\n", s);
  1a:	85a6                	mv	a1,s1
  1c:	00001517          	auipc	a0,0x1
  20:	c8c50513          	addi	a0,a0,-884 # ca8 <malloc+0x108>
  24:	2c9000ef          	jal	aec <printf>
    exit(1);
  28:	4505                	li	a0,1
  2a:	662000ef          	jal	68c <exit>
  }

  if (chdir("dd") != 0) {
  2e:	00001517          	auipc	a0,0x1
  32:	c7250513          	addi	a0,a0,-910 # ca0 <malloc+0x100>
  36:	6c6000ef          	jal	6fc <chdir>
  3a:	c919                	beqz	a0,50 <main+0x50>
    printf("%s: chdir dd failed\n", s);
  3c:	85a6                	mv	a1,s1
  3e:	00001517          	auipc	a0,0x1
  42:	c8250513          	addi	a0,a0,-894 # cc0 <malloc+0x120>
  46:	2a7000ef          	jal	aec <printf>
    exit(1);
  4a:	4505                	li	a0,1
  4c:	640000ef          	jal	68c <exit>
  }

  if (unlink("../dd") < 0) {
  50:	00001517          	auipc	a0,0x1
  54:	c8850513          	addi	a0,a0,-888 # cd8 <malloc+0x138>
  58:	684000ef          	jal	6dc <unlink>
  5c:	00054d63          	bltz	a0,76 <main+0x76>
    printf("%s: unlink failed\n", s);
    exit(1);
  }
  printf("wait for kill and reclaim\n");
  60:	00001517          	auipc	a0,0x1
  64:	c9850513          	addi	a0,a0,-872 # cf8 <malloc+0x158>
  68:	285000ef          	jal	aec <printf>
  // sit around until killed
  for (;;)
    pause(1000);
  6c:	3e800513          	li	a0,1000
  70:	6ac000ef          	jal	71c <pause>
  for (;;)
  74:	bfe5                	j	6c <main+0x6c>
    printf("%s: unlink failed\n", s);
  76:	85a6                	mv	a1,s1
  78:	00001517          	auipc	a0,0x1
  7c:	c6850513          	addi	a0,a0,-920 # ce0 <malloc+0x140>
  80:	26d000ef          	jal	aec <printf>
    exit(1);
  84:	4505                	li	a0,1
  86:	606000ef          	jal	68c <exit>

000000000000008a <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
  8a:	1141                	addi	sp,sp,-16
  8c:	e422                	sd	s0,8(sp)
  8e:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
  90:	00004797          	auipc	a5,0x4
  94:	2007a023          	sw	zero,512(a5) # 4290 <threads+0x2088>
  98:	00006797          	auipc	a5,0x6
  9c:	2807a023          	sw	zero,640(a5) # 6318 <threads+0x4110>
  a0:	00008797          	auipc	a5,0x8
  a4:	3007a023          	sw	zero,768(a5) # 83a0 <threads+0x6198>
  a8:	0000a797          	auipc	a5,0xa
  ac:	3807a023          	sw	zero,896(a5) # a428 <threads+0x8220>
  b0:	0000c797          	auipc	a5,0xc
  b4:	4007a023          	sw	zero,1024(a5) # c4b0 <threads+0xa2a8>
  b8:	0000e797          	auipc	a5,0xe
  bc:	4807a023          	sw	zero,1152(a5) # e538 <threads+0xc330>
  c0:	00010797          	auipc	a5,0x10
  c4:	5007a023          	sw	zero,1280(a5) # 105c0 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
  c8:	4785                	li	a5,1
  ca:	00002717          	auipc	a4,0x2
  ce:	12f72f23          	sw	a5,318(a4) # 2208 <threads>
  current_tid = 0;
  d2:	00002797          	auipc	a5,0x2
  d6:	f207a723          	sw	zero,-210(a5) # 2000 <current_tid>
}
  da:	6422                	ld	s0,8(sp)
  dc:	0141                	addi	sp,sp,16
  de:	8082                	ret

00000000000000e0 <thread_self>:

int
thread_self(void)
{
  e0:	1141                	addi	sp,sp,-16
  e2:	e422                	sd	s0,8(sp)
  e4:	0800                	addi	s0,sp,16
  return current_tid;
}
  e6:	00002517          	auipc	a0,0x2
  ea:	f1a52503          	lw	a0,-230(a0) # 2000 <current_tid>
  ee:	6422                	ld	s0,8(sp)
  f0:	0141                	addi	sp,sp,16
  f2:	8082                	ret

00000000000000f4 <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
  f4:	7139                	addi	sp,sp,-64
  f6:	fc06                	sd	ra,56(sp)
  f8:	f822                	sd	s0,48(sp)
  fa:	f426                	sd	s1,40(sp)
  fc:	f04a                	sd	s2,32(sp)
  fe:	ec4e                	sd	s3,24(sp)
 100:	e852                	sd	s4,16(sp)
 102:	e456                	sd	s5,8(sp)
 104:	e05a                	sd	s6,0(sp)
 106:	0080                	addi	s0,sp,64
 108:	8aaa                	mv	s5,a0
 10a:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
 10c:	00004797          	auipc	a5,0x4
 110:	18478793          	addi	a5,a5,388 # 4290 <threads+0x2088>
 114:	4485                	li	s1,1
 116:	6689                	lui	a3,0x2
 118:	08868693          	addi	a3,a3,136 # 2088 <buf+0x78>
 11c:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
 11e:	4398                	lw	a4,0(a5)
 120:	c719                	beqz	a4,12e <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
 122:	2485                	addiw	s1,s1,1
 124:	97b6                	add	a5,a5,a3
 126:	fec49ce3          	bne	s1,a2,11e <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 12a:	54fd                	li	s1,-1
 12c:	a0b9                	j	17a <thread_create+0x86>
  if (tid < 0) {
 12e:	0604c163          	bltz	s1,190 <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 132:	6989                	lui	s3,0x2
 134:	08898993          	addi	s3,s3,136 # 2088 <buf+0x78>
 138:	03348933          	mul	s2,s1,s3
 13c:	00890513          	addi	a0,s2,8
 140:	00002a17          	auipc	s4,0x2
 144:	0c8a0a13          	addi	s4,s4,200 # 2208 <threads>
 148:	07000613          	li	a2,112
 14c:	4581                	li	a1,0
 14e:	9552                	add	a0,a0,s4
 150:	32a000ef          	jal	47a <memset>
  t->fn = fn;
 154:	012a07b3          	add	a5,s4,s2
 158:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 15c:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 160:	994e                	add	s2,s2,s3
 162:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 164:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 168:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 16c:	00000717          	auipc	a4,0x0
 170:	12070713          	addi	a4,a4,288 # 28c <thread_entry>
 174:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 176:	4709                	li	a4,2
 178:	c398                	sw	a4,0(a5)

  return tid;
}
 17a:	8526                	mv	a0,s1
 17c:	70e2                	ld	ra,56(sp)
 17e:	7442                	ld	s0,48(sp)
 180:	74a2                	ld	s1,40(sp)
 182:	7902                	ld	s2,32(sp)
 184:	69e2                	ld	s3,24(sp)
 186:	6a42                	ld	s4,16(sp)
 188:	6aa2                	ld	s5,8(sp)
 18a:	6b02                	ld	s6,0(sp)
 18c:	6121                	addi	sp,sp,64
 18e:	8082                	ret
    return -1;
 190:	54fd                	li	s1,-1
 192:	b7e5                	j	17a <thread_create+0x86>

0000000000000194 <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 194:	00002817          	auipc	a6,0x2
 198:	e6c82803          	lw	a6,-404(a6) # 2000 <current_tid>
 19c:	0018071b          	addiw	a4,a6,1
 1a0:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 1a4:	00002897          	auipc	a7,0x2
 1a8:	06488893          	addi	a7,a7,100 # 2208 <threads>
 1ac:	6609                	lui	a2,0x2
 1ae:	08860613          	addi	a2,a2,136 # 2088 <buf+0x78>
 1b2:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 1b4:	41f7569b          	sraiw	a3,a4,0x1f
 1b8:	01d6d69b          	srliw	a3,a3,0x1d
 1bc:	00e687bb          	addw	a5,a3,a4
 1c0:	8b9d                	andi	a5,a5,7
 1c2:	9f95                	subw	a5,a5,a3
 1c4:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 1c8:	02c586b3          	mul	a3,a1,a2
 1cc:	96c6                	add	a3,a3,a7
 1ce:	4294                	lw	a3,0(a3)
 1d0:	00a68663          	beq	a3,a0,1dc <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 1d4:	2705                	addiw	a4,a4,1
 1d6:	fc671fe3          	bne	a4,t1,1b4 <thread_yield+0x20>
 1da:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 1dc:	0605ce63          	bltz	a1,258 <thread_yield+0xc4>
{
 1e0:	1141                	addi	sp,sp,-16
 1e2:	e406                	sd	ra,8(sp)
 1e4:	e022                	sd	s0,0(sp)
 1e6:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 1e8:	6709                	lui	a4,0x2
 1ea:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 1ee:	02e80733          	mul	a4,a6,a4
 1f2:	00002697          	auipc	a3,0x2
 1f6:	01668693          	addi	a3,a3,22 # 2208 <threads>
 1fa:	9736                	add	a4,a4,a3
 1fc:	4314                	lw	a3,0(a4)
 1fe:	4705                	li	a4,1
 200:	02e68f63          	beq	a3,a4,23e <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 204:	00002517          	auipc	a0,0x2
 208:	00450513          	addi	a0,a0,4 # 2208 <threads>
 20c:	6709                	lui	a4,0x2
 20e:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 212:	02e585b3          	mul	a1,a1,a4
 216:	00b506b3          	add	a3,a0,a1
 21a:	4605                	li	a2,1
 21c:	c290                	sw	a2,0(a3)
  current_tid = next;
 21e:	00002697          	auipc	a3,0x2
 222:	def6a123          	sw	a5,-542(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 226:	05a1                	addi	a1,a1,8
 228:	02e80833          	mul	a6,a6,a4
 22c:	0821                	addi	a6,a6,8
 22e:	95aa                	add	a1,a1,a0
 230:	9542                	add	a0,a0,a6
 232:	15c000ef          	jal	38e <thread_switch>
}
 236:	60a2                	ld	ra,8(sp)
 238:	6402                	ld	s0,0(sp)
 23a:	0141                	addi	sp,sp,16
 23c:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 23e:	6709                	lui	a4,0x2
 240:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 244:	02e80733          	mul	a4,a6,a4
 248:	00002697          	auipc	a3,0x2
 24c:	fc068693          	addi	a3,a3,-64 # 2208 <threads>
 250:	9736                	add	a4,a4,a3
 252:	4689                	li	a3,2
 254:	c314                	sw	a3,0(a4)
 256:	b77d                	j	204 <thread_yield+0x70>
 258:	8082                	ret

000000000000025a <thread_exit>:

void
thread_exit(void)
{
 25a:	1141                	addi	sp,sp,-16
 25c:	e406                	sd	ra,8(sp)
 25e:	e022                	sd	s0,0(sp)
 260:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 262:	00002717          	auipc	a4,0x2
 266:	d9e72703          	lw	a4,-610(a4) # 2000 <current_tid>
 26a:	6789                	lui	a5,0x2
 26c:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 270:	02f70733          	mul	a4,a4,a5
 274:	00002797          	auipc	a5,0x2
 278:	f9478793          	addi	a5,a5,-108 # 2208 <threads>
 27c:	97ba                	add	a5,a5,a4
 27e:	470d                	li	a4,3
 280:	c398                	sw	a4,0(a5)
  thread_yield();
 282:	f13ff0ef          	jal	194 <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 286:	4501                	li	a0,0
 288:	404000ef          	jal	68c <exit>

000000000000028c <thread_entry>:
{
 28c:	1141                	addi	sp,sp,-16
 28e:	e406                	sd	ra,8(sp)
 290:	e022                	sd	s0,0(sp)
 292:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 294:	00002717          	auipc	a4,0x2
 298:	d6c72703          	lw	a4,-660(a4) # 2000 <current_tid>
  t->fn(t->arg);
 29c:	6789                	lui	a5,0x2
 29e:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 2a2:	02f70733          	mul	a4,a4,a5
 2a6:	00002797          	auipc	a5,0x2
 2aa:	f6278793          	addi	a5,a5,-158 # 2208 <threads>
 2ae:	97ba                	add	a5,a5,a4
 2b0:	7fb8                	ld	a4,120(a5)
 2b2:	63c8                	ld	a0,128(a5)
 2b4:	9702                	jalr	a4
  thread_exit();
 2b6:	fa5ff0ef          	jal	25a <thread_exit>

00000000000002ba <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 2ba:	479d                	li	a5,7
 2bc:	08a7e363          	bltu	a5,a0,342 <thread_join+0x88>
{
 2c0:	7179                	addi	sp,sp,-48
 2c2:	f406                	sd	ra,40(sp)
 2c4:	f022                	sd	s0,32(sp)
 2c6:	e44e                	sd	s3,8(sp)
 2c8:	1800                	addi	s0,sp,48
 2ca:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 2cc:	00002797          	auipc	a5,0x2
 2d0:	d347a783          	lw	a5,-716(a5) # 2000 <current_tid>
 2d4:	06a78963          	beq	a5,a0,346 <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 2d8:	6789                	lui	a5,0x2
 2da:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 2de:	02f507b3          	mul	a5,a0,a5
 2e2:	00002717          	auipc	a4,0x2
 2e6:	f2670713          	addi	a4,a4,-218 # 2208 <threads>
 2ea:	97ba                	add	a5,a5,a4
 2ec:	439c                	lw	a5,0(a5)
 2ee:	cfb1                	beqz	a5,34a <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 2f0:	470d                	li	a4,3
 2f2:	02e78663          	beq	a5,a4,31e <thread_join+0x64>
 2f6:	ec26                	sd	s1,24(sp)
 2f8:	e84a                	sd	s2,16(sp)
 2fa:	6789                	lui	a5,0x2
 2fc:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 300:	02f507b3          	mul	a5,a0,a5
 304:	00002497          	auipc	s1,0x2
 308:	f0448493          	addi	s1,s1,-252 # 2208 <threads>
 30c:	94be                	add	s1,s1,a5
 30e:	490d                	li	s2,3
    thread_yield();
 310:	e85ff0ef          	jal	194 <thread_yield>
  while (threads[tid].state != T_EXITED) {
 314:	409c                	lw	a5,0(s1)
 316:	ff279de3          	bne	a5,s2,310 <thread_join+0x56>
 31a:	64e2                	ld	s1,24(sp)
 31c:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 31e:	6789                	lui	a5,0x2
 320:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 324:	02f989b3          	mul	s3,s3,a5
 328:	00002797          	auipc	a5,0x2
 32c:	ee078793          	addi	a5,a5,-288 # 2208 <threads>
 330:	97ce                	add	a5,a5,s3
 332:	0007a023          	sw	zero,0(a5)
  return 0;
 336:	4501                	li	a0,0
}
 338:	70a2                	ld	ra,40(sp)
 33a:	7402                	ld	s0,32(sp)
 33c:	69a2                	ld	s3,8(sp)
 33e:	6145                	addi	sp,sp,48
 340:	8082                	ret
    return -1;
 342:	557d                	li	a0,-1
}
 344:	8082                	ret
    return -1;
 346:	557d                	li	a0,-1
 348:	bfc5                	j	338 <thread_join+0x7e>
    return -1;
 34a:	557d                	li	a0,-1
 34c:	b7f5                	j	338 <thread_join+0x7e>

000000000000034e <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 34e:	1101                	addi	sp,sp,-32
 350:	ec06                	sd	ra,24(sp)
 352:	e822                	sd	s0,16(sp)
 354:	e426                	sd	s1,8(sp)
 356:	e04a                	sd	s2,0(sp)
 358:	1000                	addi	s0,sp,32
 35a:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 35c:	4905                	li	s2,1
 35e:	a019                	j	364 <mutex_lock+0x16>
    thread_yield();
 360:	e35ff0ef          	jal	194 <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 364:	87ca                	mv	a5,s2
 366:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 36a:	2781                	sext.w	a5,a5
 36c:	fbf5                	bnez	a5,360 <mutex_lock+0x12>
  }
}
 36e:	60e2                	ld	ra,24(sp)
 370:	6442                	ld	s0,16(sp)
 372:	64a2                	ld	s1,8(sp)
 374:	6902                	ld	s2,0(sp)
 376:	6105                	addi	sp,sp,32
 378:	8082                	ret

000000000000037a <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 37a:	1141                	addi	sp,sp,-16
 37c:	e422                	sd	s0,8(sp)
 37e:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 380:	0310000f          	fence	rw,w
 384:	00052023          	sw	zero,0(a0)
}
 388:	6422                	ld	s0,8(sp)
 38a:	0141                	addi	sp,sp,16
 38c:	8082                	ret

000000000000038e <thread_switch>:
 38e:	00153023          	sd	ra,0(a0)
 392:	00253423          	sd	sp,8(a0)
 396:	e900                	sd	s0,16(a0)
 398:	ed04                	sd	s1,24(a0)
 39a:	03253023          	sd	s2,32(a0)
 39e:	03353423          	sd	s3,40(a0)
 3a2:	03453823          	sd	s4,48(a0)
 3a6:	03553c23          	sd	s5,56(a0)
 3aa:	05653023          	sd	s6,64(a0)
 3ae:	05753423          	sd	s7,72(a0)
 3b2:	05853823          	sd	s8,80(a0)
 3b6:	05953c23          	sd	s9,88(a0)
 3ba:	07a53023          	sd	s10,96(a0)
 3be:	07b53423          	sd	s11,104(a0)
 3c2:	0005b083          	ld	ra,0(a1)
 3c6:	0085b103          	ld	sp,8(a1)
 3ca:	6980                	ld	s0,16(a1)
 3cc:	6d84                	ld	s1,24(a1)
 3ce:	0205b903          	ld	s2,32(a1)
 3d2:	0285b983          	ld	s3,40(a1)
 3d6:	0305ba03          	ld	s4,48(a1)
 3da:	0385ba83          	ld	s5,56(a1)
 3de:	0405bb03          	ld	s6,64(a1)
 3e2:	0485bb83          	ld	s7,72(a1)
 3e6:	0505bc03          	ld	s8,80(a1)
 3ea:	0585bc83          	ld	s9,88(a1)
 3ee:	0605bd03          	ld	s10,96(a1)
 3f2:	0685bd83          	ld	s11,104(a1)
 3f6:	8082                	ret

00000000000003f8 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 3f8:	1141                	addi	sp,sp,-16
 3fa:	e406                	sd	ra,8(sp)
 3fc:	e022                	sd	s0,0(sp)
 3fe:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 400:	c01ff0ef          	jal	0 <main>
  exit(r);
 404:	288000ef          	jal	68c <exit>

0000000000000408 <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 408:	1141                	addi	sp,sp,-16
 40a:	e422                	sd	s0,8(sp)
 40c:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 40e:	87aa                	mv	a5,a0
 410:	0585                	addi	a1,a1,1
 412:	0785                	addi	a5,a5,1
 414:	fff5c703          	lbu	a4,-1(a1)
 418:	fee78fa3          	sb	a4,-1(a5)
 41c:	fb75                	bnez	a4,410 <strcpy+0x8>
    ;
  return os;
}
 41e:	6422                	ld	s0,8(sp)
 420:	0141                	addi	sp,sp,16
 422:	8082                	ret

0000000000000424 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 424:	1141                	addi	sp,sp,-16
 426:	e422                	sd	s0,8(sp)
 428:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 42a:	00054783          	lbu	a5,0(a0)
 42e:	cb91                	beqz	a5,442 <strcmp+0x1e>
 430:	0005c703          	lbu	a4,0(a1)
 434:	00f71763          	bne	a4,a5,442 <strcmp+0x1e>
    p++, q++;
 438:	0505                	addi	a0,a0,1
 43a:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 43c:	00054783          	lbu	a5,0(a0)
 440:	fbe5                	bnez	a5,430 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 442:	0005c503          	lbu	a0,0(a1)
}
 446:	40a7853b          	subw	a0,a5,a0
 44a:	6422                	ld	s0,8(sp)
 44c:	0141                	addi	sp,sp,16
 44e:	8082                	ret

0000000000000450 <strlen>:

uint
strlen(const char *s)
{
 450:	1141                	addi	sp,sp,-16
 452:	e422                	sd	s0,8(sp)
 454:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 456:	00054783          	lbu	a5,0(a0)
 45a:	cf91                	beqz	a5,476 <strlen+0x26>
 45c:	0505                	addi	a0,a0,1
 45e:	87aa                	mv	a5,a0
 460:	86be                	mv	a3,a5
 462:	0785                	addi	a5,a5,1
 464:	fff7c703          	lbu	a4,-1(a5)
 468:	ff65                	bnez	a4,460 <strlen+0x10>
 46a:	40a6853b          	subw	a0,a3,a0
 46e:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 470:	6422                	ld	s0,8(sp)
 472:	0141                	addi	sp,sp,16
 474:	8082                	ret
  for (n = 0; s[n]; n++)
 476:	4501                	li	a0,0
 478:	bfe5                	j	470 <strlen+0x20>

000000000000047a <memset>:

void *
memset(void *dst, int c, uint n)
{
 47a:	1141                	addi	sp,sp,-16
 47c:	e422                	sd	s0,8(sp)
 47e:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 480:	ca19                	beqz	a2,496 <memset+0x1c>
 482:	87aa                	mv	a5,a0
 484:	1602                	slli	a2,a2,0x20
 486:	9201                	srli	a2,a2,0x20
 488:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 48c:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 490:	0785                	addi	a5,a5,1
 492:	fee79de3          	bne	a5,a4,48c <memset+0x12>
  }
  return dst;
}
 496:	6422                	ld	s0,8(sp)
 498:	0141                	addi	sp,sp,16
 49a:	8082                	ret

000000000000049c <strchr>:

char *
strchr(const char *s, char c)
{
 49c:	1141                	addi	sp,sp,-16
 49e:	e422                	sd	s0,8(sp)
 4a0:	0800                	addi	s0,sp,16
  for (; *s; s++)
 4a2:	00054783          	lbu	a5,0(a0)
 4a6:	cb99                	beqz	a5,4bc <strchr+0x20>
    if (*s == c)
 4a8:	00f58763          	beq	a1,a5,4b6 <strchr+0x1a>
  for (; *s; s++)
 4ac:	0505                	addi	a0,a0,1
 4ae:	00054783          	lbu	a5,0(a0)
 4b2:	fbfd                	bnez	a5,4a8 <strchr+0xc>
      return (char *)s;
  return 0;
 4b4:	4501                	li	a0,0
}
 4b6:	6422                	ld	s0,8(sp)
 4b8:	0141                	addi	sp,sp,16
 4ba:	8082                	ret
  return 0;
 4bc:	4501                	li	a0,0
 4be:	bfe5                	j	4b6 <strchr+0x1a>

00000000000004c0 <gets>:

char *
gets(char *buf, int max)
{
 4c0:	711d                	addi	sp,sp,-96
 4c2:	ec86                	sd	ra,88(sp)
 4c4:	e8a2                	sd	s0,80(sp)
 4c6:	e4a6                	sd	s1,72(sp)
 4c8:	e0ca                	sd	s2,64(sp)
 4ca:	fc4e                	sd	s3,56(sp)
 4cc:	f852                	sd	s4,48(sp)
 4ce:	f456                	sd	s5,40(sp)
 4d0:	f05a                	sd	s6,32(sp)
 4d2:	ec5e                	sd	s7,24(sp)
 4d4:	1080                	addi	s0,sp,96
 4d6:	8baa                	mv	s7,a0
 4d8:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 4da:	892a                	mv	s2,a0
 4dc:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 4de:	4aa9                	li	s5,10
 4e0:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 4e2:	89a6                	mv	s3,s1
 4e4:	2485                	addiw	s1,s1,1
 4e6:	0344d663          	bge	s1,s4,512 <gets+0x52>
    cc = read(0, &c, 1);
 4ea:	4605                	li	a2,1
 4ec:	faf40593          	addi	a1,s0,-81
 4f0:	4501                	li	a0,0
 4f2:	1b2000ef          	jal	6a4 <read>
    if (cc < 1)
 4f6:	00a05e63          	blez	a0,512 <gets+0x52>
    buf[i++] = c;
 4fa:	faf44783          	lbu	a5,-81(s0)
 4fe:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 502:	01578763          	beq	a5,s5,510 <gets+0x50>
 506:	0905                	addi	s2,s2,1
 508:	fd679de3          	bne	a5,s6,4e2 <gets+0x22>
    buf[i++] = c;
 50c:	89a6                	mv	s3,s1
 50e:	a011                	j	512 <gets+0x52>
 510:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 512:	99de                	add	s3,s3,s7
 514:	00098023          	sb	zero,0(s3)
  return buf;
}
 518:	855e                	mv	a0,s7
 51a:	60e6                	ld	ra,88(sp)
 51c:	6446                	ld	s0,80(sp)
 51e:	64a6                	ld	s1,72(sp)
 520:	6906                	ld	s2,64(sp)
 522:	79e2                	ld	s3,56(sp)
 524:	7a42                	ld	s4,48(sp)
 526:	7aa2                	ld	s5,40(sp)
 528:	7b02                	ld	s6,32(sp)
 52a:	6be2                	ld	s7,24(sp)
 52c:	6125                	addi	sp,sp,96
 52e:	8082                	ret

0000000000000530 <stat>:

int
stat(const char *n, struct stat *st)
{
 530:	1101                	addi	sp,sp,-32
 532:	ec06                	sd	ra,24(sp)
 534:	e822                	sd	s0,16(sp)
 536:	e04a                	sd	s2,0(sp)
 538:	1000                	addi	s0,sp,32
 53a:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 53c:	4581                	li	a1,0
 53e:	18e000ef          	jal	6cc <open>
  if (fd < 0)
 542:	02054263          	bltz	a0,566 <stat+0x36>
 546:	e426                	sd	s1,8(sp)
 548:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 54a:	85ca                	mv	a1,s2
 54c:	198000ef          	jal	6e4 <fstat>
 550:	892a                	mv	s2,a0
  close(fd);
 552:	8526                	mv	a0,s1
 554:	160000ef          	jal	6b4 <close>
  return r;
 558:	64a2                	ld	s1,8(sp)
}
 55a:	854a                	mv	a0,s2
 55c:	60e2                	ld	ra,24(sp)
 55e:	6442                	ld	s0,16(sp)
 560:	6902                	ld	s2,0(sp)
 562:	6105                	addi	sp,sp,32
 564:	8082                	ret
    return -1;
 566:	597d                	li	s2,-1
 568:	bfcd                	j	55a <stat+0x2a>

000000000000056a <atoi>:

int
atoi(const char *s)
{
 56a:	1141                	addi	sp,sp,-16
 56c:	e422                	sd	s0,8(sp)
 56e:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 570:	00054683          	lbu	a3,0(a0)
 574:	fd06879b          	addiw	a5,a3,-48
 578:	0ff7f793          	zext.b	a5,a5
 57c:	4625                	li	a2,9
 57e:	02f66863          	bltu	a2,a5,5ae <atoi+0x44>
 582:	872a                	mv	a4,a0
  n = 0;
 584:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 586:	0705                	addi	a4,a4,1
 588:	0025179b          	slliw	a5,a0,0x2
 58c:	9fa9                	addw	a5,a5,a0
 58e:	0017979b          	slliw	a5,a5,0x1
 592:	9fb5                	addw	a5,a5,a3
 594:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 598:	00074683          	lbu	a3,0(a4)
 59c:	fd06879b          	addiw	a5,a3,-48
 5a0:	0ff7f793          	zext.b	a5,a5
 5a4:	fef671e3          	bgeu	a2,a5,586 <atoi+0x1c>
  return n;
}
 5a8:	6422                	ld	s0,8(sp)
 5aa:	0141                	addi	sp,sp,16
 5ac:	8082                	ret
  n = 0;
 5ae:	4501                	li	a0,0
 5b0:	bfe5                	j	5a8 <atoi+0x3e>

00000000000005b2 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 5b2:	1141                	addi	sp,sp,-16
 5b4:	e422                	sd	s0,8(sp)
 5b6:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 5b8:	02b57463          	bgeu	a0,a1,5e0 <memmove+0x2e>
    while (n-- > 0)
 5bc:	00c05f63          	blez	a2,5da <memmove+0x28>
 5c0:	1602                	slli	a2,a2,0x20
 5c2:	9201                	srli	a2,a2,0x20
 5c4:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 5c8:	872a                	mv	a4,a0
      *dst++ = *src++;
 5ca:	0585                	addi	a1,a1,1
 5cc:	0705                	addi	a4,a4,1
 5ce:	fff5c683          	lbu	a3,-1(a1)
 5d2:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 5d6:	fef71ae3          	bne	a4,a5,5ca <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 5da:	6422                	ld	s0,8(sp)
 5dc:	0141                	addi	sp,sp,16
 5de:	8082                	ret
    dst += n;
 5e0:	00c50733          	add	a4,a0,a2
    src += n;
 5e4:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 5e6:	fec05ae3          	blez	a2,5da <memmove+0x28>
 5ea:	fff6079b          	addiw	a5,a2,-1
 5ee:	1782                	slli	a5,a5,0x20
 5f0:	9381                	srli	a5,a5,0x20
 5f2:	fff7c793          	not	a5,a5
 5f6:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 5f8:	15fd                	addi	a1,a1,-1
 5fa:	177d                	addi	a4,a4,-1
 5fc:	0005c683          	lbu	a3,0(a1)
 600:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 604:	fee79ae3          	bne	a5,a4,5f8 <memmove+0x46>
 608:	bfc9                	j	5da <memmove+0x28>

000000000000060a <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 60a:	1141                	addi	sp,sp,-16
 60c:	e422                	sd	s0,8(sp)
 60e:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 610:	ca05                	beqz	a2,640 <memcmp+0x36>
 612:	fff6069b          	addiw	a3,a2,-1
 616:	1682                	slli	a3,a3,0x20
 618:	9281                	srli	a3,a3,0x20
 61a:	0685                	addi	a3,a3,1
 61c:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 61e:	00054783          	lbu	a5,0(a0)
 622:	0005c703          	lbu	a4,0(a1)
 626:	00e79863          	bne	a5,a4,636 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 62a:	0505                	addi	a0,a0,1
    p2++;
 62c:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 62e:	fed518e3          	bne	a0,a3,61e <memcmp+0x14>
  }
  return 0;
 632:	4501                	li	a0,0
 634:	a019                	j	63a <memcmp+0x30>
      return *p1 - *p2;
 636:	40e7853b          	subw	a0,a5,a4
}
 63a:	6422                	ld	s0,8(sp)
 63c:	0141                	addi	sp,sp,16
 63e:	8082                	ret
  return 0;
 640:	4501                	li	a0,0
 642:	bfe5                	j	63a <memcmp+0x30>

0000000000000644 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 644:	1141                	addi	sp,sp,-16
 646:	e406                	sd	ra,8(sp)
 648:	e022                	sd	s0,0(sp)
 64a:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 64c:	f67ff0ef          	jal	5b2 <memmove>
}
 650:	60a2                	ld	ra,8(sp)
 652:	6402                	ld	s0,0(sp)
 654:	0141                	addi	sp,sp,16
 656:	8082                	ret

0000000000000658 <sbrk>:

char *
sbrk(int n)
{
 658:	1141                	addi	sp,sp,-16
 65a:	e406                	sd	ra,8(sp)
 65c:	e022                	sd	s0,0(sp)
 65e:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 660:	4585                	li	a1,1
 662:	0b2000ef          	jal	714 <sys_sbrk>
}
 666:	60a2                	ld	ra,8(sp)
 668:	6402                	ld	s0,0(sp)
 66a:	0141                	addi	sp,sp,16
 66c:	8082                	ret

000000000000066e <sbrklazy>:

char *
sbrklazy(int n)
{
 66e:	1141                	addi	sp,sp,-16
 670:	e406                	sd	ra,8(sp)
 672:	e022                	sd	s0,0(sp)
 674:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 676:	4589                	li	a1,2
 678:	09c000ef          	jal	714 <sys_sbrk>
}
 67c:	60a2                	ld	ra,8(sp)
 67e:	6402                	ld	s0,0(sp)
 680:	0141                	addi	sp,sp,16
 682:	8082                	ret

0000000000000684 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 684:	4885                	li	a7,1
 ecall
 686:	00000073          	ecall
 ret
 68a:	8082                	ret

000000000000068c <exit>:
.global exit
exit:
 li a7, SYS_exit
 68c:	4889                	li	a7,2
 ecall
 68e:	00000073          	ecall
 ret
 692:	8082                	ret

0000000000000694 <wait>:
.global wait
wait:
 li a7, SYS_wait
 694:	488d                	li	a7,3
 ecall
 696:	00000073          	ecall
 ret
 69a:	8082                	ret

000000000000069c <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 69c:	4891                	li	a7,4
 ecall
 69e:	00000073          	ecall
 ret
 6a2:	8082                	ret

00000000000006a4 <read>:
.global read
read:
 li a7, SYS_read
 6a4:	4895                	li	a7,5
 ecall
 6a6:	00000073          	ecall
 ret
 6aa:	8082                	ret

00000000000006ac <write>:
.global write
write:
 li a7, SYS_write
 6ac:	48c1                	li	a7,16
 ecall
 6ae:	00000073          	ecall
 ret
 6b2:	8082                	ret

00000000000006b4 <close>:
.global close
close:
 li a7, SYS_close
 6b4:	48d5                	li	a7,21
 ecall
 6b6:	00000073          	ecall
 ret
 6ba:	8082                	ret

00000000000006bc <kill>:
.global kill
kill:
 li a7, SYS_kill
 6bc:	4899                	li	a7,6
 ecall
 6be:	00000073          	ecall
 ret
 6c2:	8082                	ret

00000000000006c4 <exec>:
.global exec
exec:
 li a7, SYS_exec
 6c4:	489d                	li	a7,7
 ecall
 6c6:	00000073          	ecall
 ret
 6ca:	8082                	ret

00000000000006cc <open>:
.global open
open:
 li a7, SYS_open
 6cc:	48bd                	li	a7,15
 ecall
 6ce:	00000073          	ecall
 ret
 6d2:	8082                	ret

00000000000006d4 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 6d4:	48c5                	li	a7,17
 ecall
 6d6:	00000073          	ecall
 ret
 6da:	8082                	ret

00000000000006dc <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 6dc:	48c9                	li	a7,18
 ecall
 6de:	00000073          	ecall
 ret
 6e2:	8082                	ret

00000000000006e4 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 6e4:	48a1                	li	a7,8
 ecall
 6e6:	00000073          	ecall
 ret
 6ea:	8082                	ret

00000000000006ec <link>:
.global link
link:
 li a7, SYS_link
 6ec:	48cd                	li	a7,19
 ecall
 6ee:	00000073          	ecall
 ret
 6f2:	8082                	ret

00000000000006f4 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 6f4:	48d1                	li	a7,20
 ecall
 6f6:	00000073          	ecall
 ret
 6fa:	8082                	ret

00000000000006fc <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 6fc:	48a5                	li	a7,9
 ecall
 6fe:	00000073          	ecall
 ret
 702:	8082                	ret

0000000000000704 <dup>:
.global dup
dup:
 li a7, SYS_dup
 704:	48a9                	li	a7,10
 ecall
 706:	00000073          	ecall
 ret
 70a:	8082                	ret

000000000000070c <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 70c:	48ad                	li	a7,11
 ecall
 70e:	00000073          	ecall
 ret
 712:	8082                	ret

0000000000000714 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 714:	48b1                	li	a7,12
 ecall
 716:	00000073          	ecall
 ret
 71a:	8082                	ret

000000000000071c <pause>:
.global pause
pause:
 li a7, SYS_pause
 71c:	48b5                	li	a7,13
 ecall
 71e:	00000073          	ecall
 ret
 722:	8082                	ret

0000000000000724 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 724:	48b9                	li	a7,14
 ecall
 726:	00000073          	ecall
 ret
 72a:	8082                	ret

000000000000072c <sync>:
.global sync
sync:
 li a7, SYS_sync
 72c:	48d9                	li	a7,22
 ecall
 72e:	00000073          	ecall
 ret
 732:	8082                	ret

0000000000000734 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 734:	48e5                	li	a7,25
 ecall
 736:	00000073          	ecall
 ret
 73a:	8082                	ret

000000000000073c <trace>:
.global trace
trace:
 li a7, SYS_trace
 73c:	48f1                	li	a7,28
 ecall
 73e:	00000073          	ecall
 ret
 742:	8082                	ret

0000000000000744 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 744:	48e9                	li	a7,26
 ecall
 746:	00000073          	ecall
 ret
 74a:	8082                	ret

000000000000074c <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 74c:	48ed                	li	a7,27
 ecall
 74e:	00000073          	ecall
 ret
 752:	8082                	ret

0000000000000754 <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 754:	48dd                	li	a7,23
 ecall
 756:	00000073          	ecall
 ret
 75a:	8082                	ret

000000000000075c <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 75c:	48e1                	li	a7,24
 ecall
 75e:	00000073          	ecall
 ret
 762:	8082                	ret

0000000000000764 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 764:	1101                	addi	sp,sp,-32
 766:	ec06                	sd	ra,24(sp)
 768:	e822                	sd	s0,16(sp)
 76a:	1000                	addi	s0,sp,32
 76c:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 770:	4605                	li	a2,1
 772:	fef40593          	addi	a1,s0,-17
 776:	f37ff0ef          	jal	6ac <write>
}
 77a:	60e2                	ld	ra,24(sp)
 77c:	6442                	ld	s0,16(sp)
 77e:	6105                	addi	sp,sp,32
 780:	8082                	ret

0000000000000782 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 782:	715d                	addi	sp,sp,-80
 784:	e486                	sd	ra,72(sp)
 786:	e0a2                	sd	s0,64(sp)
 788:	f84a                	sd	s2,48(sp)
 78a:	0880                	addi	s0,sp,80
 78c:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 78e:	c299                	beqz	a3,794 <printint+0x12>
 790:	0805c363          	bltz	a1,816 <printint+0x94>
  neg = 0;
 794:	4881                	li	a7,0
 796:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 79a:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 79c:	00000517          	auipc	a0,0x0
 7a0:	58450513          	addi	a0,a0,1412 # d20 <digits>
 7a4:	883e                	mv	a6,a5
 7a6:	2785                	addiw	a5,a5,1
 7a8:	02c5f733          	remu	a4,a1,a2
 7ac:	972a                	add	a4,a4,a0
 7ae:	00074703          	lbu	a4,0(a4)
 7b2:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 7b6:	872e                	mv	a4,a1
 7b8:	02c5d5b3          	divu	a1,a1,a2
 7bc:	0685                	addi	a3,a3,1
 7be:	fec773e3          	bgeu	a4,a2,7a4 <printint+0x22>
  if (neg)
 7c2:	00088b63          	beqz	a7,7d8 <printint+0x56>
    buf[i++] = '-';
 7c6:	fd078793          	addi	a5,a5,-48
 7ca:	97a2                	add	a5,a5,s0
 7cc:	02d00713          	li	a4,45
 7d0:	fee78423          	sb	a4,-24(a5)
 7d4:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 7d8:	02f05a63          	blez	a5,80c <printint+0x8a>
 7dc:	fc26                	sd	s1,56(sp)
 7de:	f44e                	sd	s3,40(sp)
 7e0:	fb840713          	addi	a4,s0,-72
 7e4:	00f704b3          	add	s1,a4,a5
 7e8:	fff70993          	addi	s3,a4,-1
 7ec:	99be                	add	s3,s3,a5
 7ee:	37fd                	addiw	a5,a5,-1
 7f0:	1782                	slli	a5,a5,0x20
 7f2:	9381                	srli	a5,a5,0x20
 7f4:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 7f8:	fff4c583          	lbu	a1,-1(s1)
 7fc:	854a                	mv	a0,s2
 7fe:	f67ff0ef          	jal	764 <putc>
  while (--i >= 0)
 802:	14fd                	addi	s1,s1,-1
 804:	ff349ae3          	bne	s1,s3,7f8 <printint+0x76>
 808:	74e2                	ld	s1,56(sp)
 80a:	79a2                	ld	s3,40(sp)
}
 80c:	60a6                	ld	ra,72(sp)
 80e:	6406                	ld	s0,64(sp)
 810:	7942                	ld	s2,48(sp)
 812:	6161                	addi	sp,sp,80
 814:	8082                	ret
    x = -xx;
 816:	40b005b3          	neg	a1,a1
    neg = 1;
 81a:	4885                	li	a7,1
    x = -xx;
 81c:	bfad                	j	796 <printint+0x14>

000000000000081e <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 81e:	711d                	addi	sp,sp,-96
 820:	ec86                	sd	ra,88(sp)
 822:	e8a2                	sd	s0,80(sp)
 824:	e0ca                	sd	s2,64(sp)
 826:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 828:	0005c903          	lbu	s2,0(a1)
 82c:	28090663          	beqz	s2,ab8 <vprintf+0x29a>
 830:	e4a6                	sd	s1,72(sp)
 832:	fc4e                	sd	s3,56(sp)
 834:	f852                	sd	s4,48(sp)
 836:	f456                	sd	s5,40(sp)
 838:	f05a                	sd	s6,32(sp)
 83a:	ec5e                	sd	s7,24(sp)
 83c:	e862                	sd	s8,16(sp)
 83e:	e466                	sd	s9,8(sp)
 840:	8b2a                	mv	s6,a0
 842:	8a2e                	mv	s4,a1
 844:	8bb2                	mv	s7,a2
  state = 0;
 846:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 848:	4481                	li	s1,0
 84a:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 84c:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 850:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 854:	06c00c93          	li	s9,108
 858:	a005                	j	878 <vprintf+0x5a>
        putc(fd, c0);
 85a:	85ca                	mv	a1,s2
 85c:	855a                	mv	a0,s6
 85e:	f07ff0ef          	jal	764 <putc>
 862:	a019                	j	868 <vprintf+0x4a>
    } else if (state == '%') {
 864:	03598263          	beq	s3,s5,888 <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 868:	2485                	addiw	s1,s1,1
 86a:	8726                	mv	a4,s1
 86c:	009a07b3          	add	a5,s4,s1
 870:	0007c903          	lbu	s2,0(a5)
 874:	22090a63          	beqz	s2,aa8 <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 878:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 87c:	fe0994e3          	bnez	s3,864 <vprintf+0x46>
      if (c0 == '%') {
 880:	fd579de3          	bne	a5,s5,85a <vprintf+0x3c>
        state = '%';
 884:	89be                	mv	s3,a5
 886:	b7cd                	j	868 <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 888:	00ea06b3          	add	a3,s4,a4
 88c:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 890:	8636                	mv	a2,a3
      if (c1)
 892:	c681                	beqz	a3,89a <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 894:	9752                	add	a4,a4,s4
 896:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 89a:	05878363          	beq	a5,s8,8e0 <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 89e:	05978d63          	beq	a5,s9,8f8 <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 8a2:	07500713          	li	a4,117
 8a6:	0ee78763          	beq	a5,a4,994 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 8aa:	07800713          	li	a4,120
 8ae:	12e78963          	beq	a5,a4,9e0 <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 8b2:	07000713          	li	a4,112
 8b6:	14e78e63          	beq	a5,a4,a12 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 8ba:	06300713          	li	a4,99
 8be:	18e78e63          	beq	a5,a4,a5a <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 8c2:	07300713          	li	a4,115
 8c6:	1ae78463          	beq	a5,a4,a6e <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 8ca:	02500713          	li	a4,37
 8ce:	04e79563          	bne	a5,a4,918 <vprintf+0xfa>
        putc(fd, '%');
 8d2:	02500593          	li	a1,37
 8d6:	855a                	mv	a0,s6
 8d8:	e8dff0ef          	jal	764 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 8dc:	4981                	li	s3,0
 8de:	b769                	j	868 <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 8e0:	008b8913          	addi	s2,s7,8
 8e4:	4685                	li	a3,1
 8e6:	4629                	li	a2,10
 8e8:	000ba583          	lw	a1,0(s7)
 8ec:	855a                	mv	a0,s6
 8ee:	e95ff0ef          	jal	782 <printint>
 8f2:	8bca                	mv	s7,s2
      state = 0;
 8f4:	4981                	li	s3,0
 8f6:	bf8d                	j	868 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 8f8:	06400793          	li	a5,100
 8fc:	02f68963          	beq	a3,a5,92e <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 900:	06c00793          	li	a5,108
 904:	04f68263          	beq	a3,a5,948 <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 908:	07500793          	li	a5,117
 90c:	0af68063          	beq	a3,a5,9ac <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 910:	07800793          	li	a5,120
 914:	0ef68263          	beq	a3,a5,9f8 <vprintf+0x1da>
        putc(fd, '%');
 918:	02500593          	li	a1,37
 91c:	855a                	mv	a0,s6
 91e:	e47ff0ef          	jal	764 <putc>
        putc(fd, c0);
 922:	85ca                	mv	a1,s2
 924:	855a                	mv	a0,s6
 926:	e3fff0ef          	jal	764 <putc>
      state = 0;
 92a:	4981                	li	s3,0
 92c:	bf35                	j	868 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 92e:	008b8913          	addi	s2,s7,8
 932:	4685                	li	a3,1
 934:	4629                	li	a2,10
 936:	000bb583          	ld	a1,0(s7)
 93a:	855a                	mv	a0,s6
 93c:	e47ff0ef          	jal	782 <printint>
        i += 1;
 940:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 942:	8bca                	mv	s7,s2
      state = 0;
 944:	4981                	li	s3,0
        i += 1;
 946:	b70d                	j	868 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 948:	06400793          	li	a5,100
 94c:	02f60763          	beq	a2,a5,97a <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 950:	07500793          	li	a5,117
 954:	06f60963          	beq	a2,a5,9c6 <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 958:	07800793          	li	a5,120
 95c:	faf61ee3          	bne	a2,a5,918 <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 960:	008b8913          	addi	s2,s7,8
 964:	4681                	li	a3,0
 966:	4641                	li	a2,16
 968:	000bb583          	ld	a1,0(s7)
 96c:	855a                	mv	a0,s6
 96e:	e15ff0ef          	jal	782 <printint>
        i += 2;
 972:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 974:	8bca                	mv	s7,s2
      state = 0;
 976:	4981                	li	s3,0
        i += 2;
 978:	bdc5                	j	868 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 97a:	008b8913          	addi	s2,s7,8
 97e:	4685                	li	a3,1
 980:	4629                	li	a2,10
 982:	000bb583          	ld	a1,0(s7)
 986:	855a                	mv	a0,s6
 988:	dfbff0ef          	jal	782 <printint>
        i += 2;
 98c:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 98e:	8bca                	mv	s7,s2
      state = 0;
 990:	4981                	li	s3,0
        i += 2;
 992:	bdd9                	j	868 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 994:	008b8913          	addi	s2,s7,8
 998:	4681                	li	a3,0
 99a:	4629                	li	a2,10
 99c:	000be583          	lwu	a1,0(s7)
 9a0:	855a                	mv	a0,s6
 9a2:	de1ff0ef          	jal	782 <printint>
 9a6:	8bca                	mv	s7,s2
      state = 0;
 9a8:	4981                	li	s3,0
 9aa:	bd7d                	j	868 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 9ac:	008b8913          	addi	s2,s7,8
 9b0:	4681                	li	a3,0
 9b2:	4629                	li	a2,10
 9b4:	000bb583          	ld	a1,0(s7)
 9b8:	855a                	mv	a0,s6
 9ba:	dc9ff0ef          	jal	782 <printint>
        i += 1;
 9be:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 9c0:	8bca                	mv	s7,s2
      state = 0;
 9c2:	4981                	li	s3,0
        i += 1;
 9c4:	b555                	j	868 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 9c6:	008b8913          	addi	s2,s7,8
 9ca:	4681                	li	a3,0
 9cc:	4629                	li	a2,10
 9ce:	000bb583          	ld	a1,0(s7)
 9d2:	855a                	mv	a0,s6
 9d4:	dafff0ef          	jal	782 <printint>
        i += 2;
 9d8:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 9da:	8bca                	mv	s7,s2
      state = 0;
 9dc:	4981                	li	s3,0
        i += 2;
 9de:	b569                	j	868 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 9e0:	008b8913          	addi	s2,s7,8
 9e4:	4681                	li	a3,0
 9e6:	4641                	li	a2,16
 9e8:	000be583          	lwu	a1,0(s7)
 9ec:	855a                	mv	a0,s6
 9ee:	d95ff0ef          	jal	782 <printint>
 9f2:	8bca                	mv	s7,s2
      state = 0;
 9f4:	4981                	li	s3,0
 9f6:	bd8d                	j	868 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 9f8:	008b8913          	addi	s2,s7,8
 9fc:	4681                	li	a3,0
 9fe:	4641                	li	a2,16
 a00:	000bb583          	ld	a1,0(s7)
 a04:	855a                	mv	a0,s6
 a06:	d7dff0ef          	jal	782 <printint>
        i += 1;
 a0a:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 a0c:	8bca                	mv	s7,s2
      state = 0;
 a0e:	4981                	li	s3,0
        i += 1;
 a10:	bda1                	j	868 <vprintf+0x4a>
 a12:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 a14:	008b8d13          	addi	s10,s7,8
 a18:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 a1c:	03000593          	li	a1,48
 a20:	855a                	mv	a0,s6
 a22:	d43ff0ef          	jal	764 <putc>
  putc(fd, 'x');
 a26:	07800593          	li	a1,120
 a2a:	855a                	mv	a0,s6
 a2c:	d39ff0ef          	jal	764 <putc>
 a30:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 a32:	00000b97          	auipc	s7,0x0
 a36:	2eeb8b93          	addi	s7,s7,750 # d20 <digits>
 a3a:	03c9d793          	srli	a5,s3,0x3c
 a3e:	97de                	add	a5,a5,s7
 a40:	0007c583          	lbu	a1,0(a5)
 a44:	855a                	mv	a0,s6
 a46:	d1fff0ef          	jal	764 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 a4a:	0992                	slli	s3,s3,0x4
 a4c:	397d                	addiw	s2,s2,-1
 a4e:	fe0916e3          	bnez	s2,a3a <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 a52:	8bea                	mv	s7,s10
      state = 0;
 a54:	4981                	li	s3,0
 a56:	6d02                	ld	s10,0(sp)
 a58:	bd01                	j	868 <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 a5a:	008b8913          	addi	s2,s7,8
 a5e:	000bc583          	lbu	a1,0(s7)
 a62:	855a                	mv	a0,s6
 a64:	d01ff0ef          	jal	764 <putc>
 a68:	8bca                	mv	s7,s2
      state = 0;
 a6a:	4981                	li	s3,0
 a6c:	bbf5                	j	868 <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 a6e:	008b8993          	addi	s3,s7,8
 a72:	000bb903          	ld	s2,0(s7)
 a76:	00090f63          	beqz	s2,a94 <vprintf+0x276>
        for (; *s; s++)
 a7a:	00094583          	lbu	a1,0(s2)
 a7e:	c195                	beqz	a1,aa2 <vprintf+0x284>
          putc(fd, *s);
 a80:	855a                	mv	a0,s6
 a82:	ce3ff0ef          	jal	764 <putc>
        for (; *s; s++)
 a86:	0905                	addi	s2,s2,1
 a88:	00094583          	lbu	a1,0(s2)
 a8c:	f9f5                	bnez	a1,a80 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 a8e:	8bce                	mv	s7,s3
      state = 0;
 a90:	4981                	li	s3,0
 a92:	bbd9                	j	868 <vprintf+0x4a>
          s = "(null)";
 a94:	00000917          	auipc	s2,0x0
 a98:	28490913          	addi	s2,s2,644 # d18 <malloc+0x178>
        for (; *s; s++)
 a9c:	02800593          	li	a1,40
 aa0:	b7c5                	j	a80 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 aa2:	8bce                	mv	s7,s3
      state = 0;
 aa4:	4981                	li	s3,0
 aa6:	b3c9                	j	868 <vprintf+0x4a>
 aa8:	64a6                	ld	s1,72(sp)
 aaa:	79e2                	ld	s3,56(sp)
 aac:	7a42                	ld	s4,48(sp)
 aae:	7aa2                	ld	s5,40(sp)
 ab0:	7b02                	ld	s6,32(sp)
 ab2:	6be2                	ld	s7,24(sp)
 ab4:	6c42                	ld	s8,16(sp)
 ab6:	6ca2                	ld	s9,8(sp)
    }
  }
}
 ab8:	60e6                	ld	ra,88(sp)
 aba:	6446                	ld	s0,80(sp)
 abc:	6906                	ld	s2,64(sp)
 abe:	6125                	addi	sp,sp,96
 ac0:	8082                	ret

0000000000000ac2 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 ac2:	715d                	addi	sp,sp,-80
 ac4:	ec06                	sd	ra,24(sp)
 ac6:	e822                	sd	s0,16(sp)
 ac8:	1000                	addi	s0,sp,32
 aca:	e010                	sd	a2,0(s0)
 acc:	e414                	sd	a3,8(s0)
 ace:	e818                	sd	a4,16(s0)
 ad0:	ec1c                	sd	a5,24(s0)
 ad2:	03043023          	sd	a6,32(s0)
 ad6:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 ada:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 ade:	8622                	mv	a2,s0
 ae0:	d3fff0ef          	jal	81e <vprintf>
}
 ae4:	60e2                	ld	ra,24(sp)
 ae6:	6442                	ld	s0,16(sp)
 ae8:	6161                	addi	sp,sp,80
 aea:	8082                	ret

0000000000000aec <printf>:

void
printf(const char *fmt, ...)
{
 aec:	711d                	addi	sp,sp,-96
 aee:	ec06                	sd	ra,24(sp)
 af0:	e822                	sd	s0,16(sp)
 af2:	1000                	addi	s0,sp,32
 af4:	e40c                	sd	a1,8(s0)
 af6:	e810                	sd	a2,16(s0)
 af8:	ec14                	sd	a3,24(s0)
 afa:	f018                	sd	a4,32(s0)
 afc:	f41c                	sd	a5,40(s0)
 afe:	03043823          	sd	a6,48(s0)
 b02:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 b06:	00840613          	addi	a2,s0,8
 b0a:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 b0e:	85aa                	mv	a1,a0
 b10:	4505                	li	a0,1
 b12:	d0dff0ef          	jal	81e <vprintf>
}
 b16:	60e2                	ld	ra,24(sp)
 b18:	6442                	ld	s0,16(sp)
 b1a:	6125                	addi	sp,sp,96
 b1c:	8082                	ret

0000000000000b1e <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 b1e:	1141                	addi	sp,sp,-16
 b20:	e422                	sd	s0,8(sp)
 b22:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 b24:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b28:	00001797          	auipc	a5,0x1
 b2c:	4e07b783          	ld	a5,1248(a5) # 2008 <freep>
 b30:	a02d                	j	b5a <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 b32:	4618                	lw	a4,8(a2)
 b34:	9f2d                	addw	a4,a4,a1
 b36:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 b3a:	6398                	ld	a4,0(a5)
 b3c:	6310                	ld	a2,0(a4)
 b3e:	a83d                	j	b7c <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 b40:	ff852703          	lw	a4,-8(a0)
 b44:	9f31                	addw	a4,a4,a2
 b46:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 b48:	ff053683          	ld	a3,-16(a0)
 b4c:	a091                	j	b90 <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b4e:	6398                	ld	a4,0(a5)
 b50:	00e7e463          	bltu	a5,a4,b58 <free+0x3a>
 b54:	00e6ea63          	bltu	a3,a4,b68 <free+0x4a>
{
 b58:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b5a:	fed7fae3          	bgeu	a5,a3,b4e <free+0x30>
 b5e:	6398                	ld	a4,0(a5)
 b60:	00e6e463          	bltu	a3,a4,b68 <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b64:	fee7eae3          	bltu	a5,a4,b58 <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 b68:	ff852583          	lw	a1,-8(a0)
 b6c:	6390                	ld	a2,0(a5)
 b6e:	02059813          	slli	a6,a1,0x20
 b72:	01c85713          	srli	a4,a6,0x1c
 b76:	9736                	add	a4,a4,a3
 b78:	fae60de3          	beq	a2,a4,b32 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 b7c:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 b80:	4790                	lw	a2,8(a5)
 b82:	02061593          	slli	a1,a2,0x20
 b86:	01c5d713          	srli	a4,a1,0x1c
 b8a:	973e                	add	a4,a4,a5
 b8c:	fae68ae3          	beq	a3,a4,b40 <free+0x22>
    p->s.ptr = bp->s.ptr;
 b90:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 b92:	00001717          	auipc	a4,0x1
 b96:	46f73b23          	sd	a5,1142(a4) # 2008 <freep>
}
 b9a:	6422                	ld	s0,8(sp)
 b9c:	0141                	addi	sp,sp,16
 b9e:	8082                	ret

0000000000000ba0 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 ba0:	7139                	addi	sp,sp,-64
 ba2:	fc06                	sd	ra,56(sp)
 ba4:	f822                	sd	s0,48(sp)
 ba6:	f426                	sd	s1,40(sp)
 ba8:	ec4e                	sd	s3,24(sp)
 baa:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 bac:	02051493          	slli	s1,a0,0x20
 bb0:	9081                	srli	s1,s1,0x20
 bb2:	04bd                	addi	s1,s1,15
 bb4:	8091                	srli	s1,s1,0x4
 bb6:	0014899b          	addiw	s3,s1,1
 bba:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 bbc:	00001517          	auipc	a0,0x1
 bc0:	44c53503          	ld	a0,1100(a0) # 2008 <freep>
 bc4:	c915                	beqz	a0,bf8 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 bc6:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 bc8:	4798                	lw	a4,8(a5)
 bca:	08977a63          	bgeu	a4,s1,c5e <malloc+0xbe>
 bce:	f04a                	sd	s2,32(sp)
 bd0:	e852                	sd	s4,16(sp)
 bd2:	e456                	sd	s5,8(sp)
 bd4:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 bd6:	8a4e                	mv	s4,s3
 bd8:	0009871b          	sext.w	a4,s3
 bdc:	6685                	lui	a3,0x1
 bde:	00d77363          	bgeu	a4,a3,be4 <malloc+0x44>
 be2:	6a05                	lui	s4,0x1
 be4:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 be8:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 bec:	00001917          	auipc	s2,0x1
 bf0:	41c90913          	addi	s2,s2,1052 # 2008 <freep>
  if (p == SBRK_ERROR)
 bf4:	5afd                	li	s5,-1
 bf6:	a081                	j	c36 <malloc+0x96>
 bf8:	f04a                	sd	s2,32(sp)
 bfa:	e852                	sd	s4,16(sp)
 bfc:	e456                	sd	s5,8(sp)
 bfe:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 c00:	00012797          	auipc	a5,0x12
 c04:	a4878793          	addi	a5,a5,-1464 # 12648 <base>
 c08:	00001717          	auipc	a4,0x1
 c0c:	40f73023          	sd	a5,1024(a4) # 2008 <freep>
 c10:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 c12:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 c16:	b7c1                	j	bd6 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 c18:	6398                	ld	a4,0(a5)
 c1a:	e118                	sd	a4,0(a0)
 c1c:	a8a9                	j	c76 <malloc+0xd6>
  hp->s.size = nu;
 c1e:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 c22:	0541                	addi	a0,a0,16
 c24:	efbff0ef          	jal	b1e <free>
  return freep;
 c28:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 c2c:	c12d                	beqz	a0,c8e <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 c2e:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 c30:	4798                	lw	a4,8(a5)
 c32:	02977263          	bgeu	a4,s1,c56 <malloc+0xb6>
    if (p == freep)
 c36:	00093703          	ld	a4,0(s2)
 c3a:	853e                	mv	a0,a5
 c3c:	fef719e3          	bne	a4,a5,c2e <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 c40:	8552                	mv	a0,s4
 c42:	a17ff0ef          	jal	658 <sbrk>
  if (p == SBRK_ERROR)
 c46:	fd551ce3          	bne	a0,s5,c1e <malloc+0x7e>
        return 0;
 c4a:	4501                	li	a0,0
 c4c:	7902                	ld	s2,32(sp)
 c4e:	6a42                	ld	s4,16(sp)
 c50:	6aa2                	ld	s5,8(sp)
 c52:	6b02                	ld	s6,0(sp)
 c54:	a03d                	j	c82 <malloc+0xe2>
 c56:	7902                	ld	s2,32(sp)
 c58:	6a42                	ld	s4,16(sp)
 c5a:	6aa2                	ld	s5,8(sp)
 c5c:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 c5e:	fae48de3          	beq	s1,a4,c18 <malloc+0x78>
        p->s.size -= nunits;
 c62:	4137073b          	subw	a4,a4,s3
 c66:	c798                	sw	a4,8(a5)
        p += p->s.size;
 c68:	02071693          	slli	a3,a4,0x20
 c6c:	01c6d713          	srli	a4,a3,0x1c
 c70:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 c72:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 c76:	00001717          	auipc	a4,0x1
 c7a:	38a73923          	sd	a0,914(a4) # 2008 <freep>
      return (void *)(p + 1);
 c7e:	01078513          	addi	a0,a5,16
  }
}
 c82:	70e2                	ld	ra,56(sp)
 c84:	7442                	ld	s0,48(sp)
 c86:	74a2                	ld	s1,40(sp)
 c88:	69e2                	ld	s3,24(sp)
 c8a:	6121                	addi	sp,sp,64
 c8c:	8082                	ret
 c8e:	7902                	ld	s2,32(sp)
 c90:	6a42                	ld	s4,16(sp)
 c92:	6aa2                	ld	s5,8(sp)
 c94:	6b02                	ld	s6,0(sp)
 c96:	b7f5                	j	c82 <malloc+0xe2>
