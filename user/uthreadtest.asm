
user/_uthreadtest:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <worker>:
struct mutex lock;
volatile int shared_counter = 0;

void
worker(void *arg)
{
   0:	715d                	addi	sp,sp,-80
   2:	e486                	sd	ra,72(sp)
   4:	e0a2                	sd	s0,64(sp)
   6:	fc26                	sd	s1,56(sp)
   8:	f84a                	sd	s2,48(sp)
   a:	f44e                	sd	s3,40(sp)
   c:	f052                	sd	s4,32(sp)
   e:	ec56                	sd	s5,24(sp)
  10:	e85a                	sd	s6,16(sp)
  12:	e45e                	sd	s7,8(sp)
  14:	0880                	addi	s0,sp,80
  int id = (int)(uint64)arg;
  16:	00050a9b          	sext.w	s5,a0
  for (int i = 0; i < 5; i++) {
  1a:	4901                	li	s2,0
    mutex_lock(&lock);
  1c:	00002a17          	auipc	s4,0x2
  20:	feca0a13          	addi	s4,s4,-20 # 2008 <lock>
    int tmp = shared_counter;
  24:	00002997          	auipc	s3,0x2
  28:	fdc98993          	addi	s3,s3,-36 # 2000 <shared_counter>
    thread_yield(); // Force context switch while holding lock to test mutex!
    shared_counter = tmp + 1;
    mutex_unlock(&lock);

    printf("thread %d (arg=%d) iteration %d\n", thread_self(), id, i);
  2c:	00001b97          	auipc	s7,0x1
  30:	d44b8b93          	addi	s7,s7,-700 # d70 <malloc+0x102>
  for (int i = 0; i < 5; i++) {
  34:	4b15                	li	s6,5
    mutex_lock(&lock);
  36:	8552                	mv	a0,s4
  38:	3e4000ef          	jal	41c <mutex_lock>
    int tmp = shared_counter;
  3c:	0009a483          	lw	s1,0(s3)
  40:	2481                	sext.w	s1,s1
    thread_yield(); // Force context switch while holding lock to test mutex!
  42:	220000ef          	jal	262 <thread_yield>
    shared_counter = tmp + 1;
  46:	2485                	addiw	s1,s1,1
  48:	0099a023          	sw	s1,0(s3)
    mutex_unlock(&lock);
  4c:	8552                	mv	a0,s4
  4e:	3fa000ef          	jal	448 <mutex_unlock>
    printf("thread %d (arg=%d) iteration %d\n", thread_self(), id, i);
  52:	15c000ef          	jal	1ae <thread_self>
  56:	85aa                	mv	a1,a0
  58:	86ca                	mv	a3,s2
  5a:	8656                	mv	a2,s5
  5c:	855e                	mv	a0,s7
  5e:	35d000ef          	jal	bba <printf>
    thread_yield();
  62:	200000ef          	jal	262 <thread_yield>
  for (int i = 0; i < 5; i++) {
  66:	2905                	addiw	s2,s2,1
  68:	fd6917e3          	bne	s2,s6,36 <worker+0x36>
  }
}
  6c:	60a6                	ld	ra,72(sp)
  6e:	6406                	ld	s0,64(sp)
  70:	74e2                	ld	s1,56(sp)
  72:	7942                	ld	s2,48(sp)
  74:	79a2                	ld	s3,40(sp)
  76:	7a02                	ld	s4,32(sp)
  78:	6ae2                	ld	s5,24(sp)
  7a:	6b42                	ld	s6,16(sp)
  7c:	6ba2                	ld	s7,8(sp)
  7e:	6161                	addi	sp,sp,80
  80:	8082                	ret

0000000000000082 <main>:

int
main(int argc, char *argv[])
{
  82:	715d                	addi	sp,sp,-80
  84:	e486                	sd	ra,72(sp)
  86:	e0a2                	sd	s0,64(sp)
  88:	fc26                	sd	s1,56(sp)
  8a:	f84a                	sd	s2,48(sp)
  8c:	f44e                	sd	s3,40(sp)
  8e:	f052                	sd	s4,32(sp)
  90:	ec56                	sd	s5,24(sp)
  92:	0880                	addi	s0,sp,80
  thread_init();
  94:	0c4000ef          	jal	158 <thread_init>
  printf("main thread id: %d\n", thread_self());
  98:	116000ef          	jal	1ae <thread_self>
  9c:	85aa                	mv	a1,a0
  9e:	00001517          	auipc	a0,0x1
  a2:	cfa50513          	addi	a0,a0,-774 # d98 <malloc+0x12a>
  a6:	315000ef          	jal	bba <printf>

  int tids[3];
  for (int i = 0; i < 3; i++) {
  aa:	fb040493          	addi	s1,s0,-80
  printf("main thread id: %d\n", thread_self());
  ae:	89a6                	mv	s3,s1
  b0:	4905                	li	s2,1
    tids[i] = thread_create(worker, (void *)(uint64)(i + 1));
  b2:	00000a17          	auipc	s4,0x0
  b6:	f4ea0a13          	addi	s4,s4,-178 # 0 <worker>
  for (int i = 0; i < 3; i++) {
  ba:	4a91                	li	s5,4
    tids[i] = thread_create(worker, (void *)(uint64)(i + 1));
  bc:	85ca                	mv	a1,s2
  be:	8552                	mv	a0,s4
  c0:	102000ef          	jal	1c2 <thread_create>
  c4:	00a9a023          	sw	a0,0(s3)
    if (tids[i] < 0) {
  c8:	0905                	addi	s2,s2,1
  ca:	0991                	addi	s3,s3,4
  cc:	04054a63          	bltz	a0,120 <main+0x9e>
  for (int i = 0; i < 3; i++) {
  d0:	ff5916e3          	bne	s2,s5,bc <main+0x3a>
  d4:	00c48993          	addi	s3,s1,12
      exit(1);
    }
  }

  for (int i = 0; i < 3; i++) {
    if (thread_join(tids[i]) < 0) {
  d8:	0004a903          	lw	s2,0(s1)
  dc:	854a                	mv	a0,s2
  de:	2aa000ef          	jal	388 <thread_join>
  e2:	04054863          	bltz	a0,132 <main+0xb0>
  for (int i = 0; i < 3; i++) {
  e6:	0491                	addi	s1,s1,4
  e8:	ff3498e3          	bne	s1,s3,d8 <main+0x56>
      printf("FAIL: thread_join failed for %d\n", tids[i]);
      exit(1);
    }
  }

  printf("shared_counter = %d (expected 15)\n", shared_counter);
  ec:	00002597          	auipc	a1,0x2
  f0:	f145a583          	lw	a1,-236(a1) # 2000 <shared_counter>
  f4:	00001517          	auipc	a0,0x1
  f8:	d0450513          	addi	a0,a0,-764 # df8 <malloc+0x18a>
  fc:	2bf000ef          	jal	bba <printf>
  if (shared_counter != 15) {
 100:	00002717          	auipc	a4,0x2
 104:	f0072703          	lw	a4,-256(a4) # 2000 <shared_counter>
 108:	47bd                	li	a5,15
 10a:	02f70e63          	beq	a4,a5,146 <main+0xc4>
    printf("FAIL: mutex did not protect shared_counter\n");
 10e:	00001517          	auipc	a0,0x1
 112:	d1250513          	addi	a0,a0,-750 # e20 <malloc+0x1b2>
 116:	2a5000ef          	jal	bba <printf>
    exit(1);
 11a:	4505                	li	a0,1
 11c:	63e000ef          	jal	75a <exit>
      printf("FAIL: thread_create failed\n");
 120:	00001517          	auipc	a0,0x1
 124:	c9050513          	addi	a0,a0,-880 # db0 <malloc+0x142>
 128:	293000ef          	jal	bba <printf>
      exit(1);
 12c:	4505                	li	a0,1
 12e:	62c000ef          	jal	75a <exit>
      printf("FAIL: thread_join failed for %d\n", tids[i]);
 132:	85ca                	mv	a1,s2
 134:	00001517          	auipc	a0,0x1
 138:	c9c50513          	addi	a0,a0,-868 # dd0 <malloc+0x162>
 13c:	27f000ef          	jal	bba <printf>
      exit(1);
 140:	4505                	li	a0,1
 142:	618000ef          	jal	75a <exit>
  }

  printf("uthreadtest: ALL CHECKS PASSED\n");
 146:	00001517          	auipc	a0,0x1
 14a:	d0a50513          	addi	a0,a0,-758 # e50 <malloc+0x1e2>
 14e:	26d000ef          	jal	bba <printf>
  exit(0);
 152:	4501                	li	a0,0
 154:	606000ef          	jal	75a <exit>

0000000000000158 <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
 158:	1141                	addi	sp,sp,-16
 15a:	e422                	sd	s0,8(sp)
 15c:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
 15e:	00004797          	auipc	a5,0x4
 162:	f407a523          	sw	zero,-182(a5) # 40a8 <threads+0x2088>
 166:	00006797          	auipc	a5,0x6
 16a:	fc07a523          	sw	zero,-54(a5) # 6130 <threads+0x4110>
 16e:	00008797          	auipc	a5,0x8
 172:	0407a523          	sw	zero,74(a5) # 81b8 <threads+0x6198>
 176:	0000a797          	auipc	a5,0xa
 17a:	0c07a523          	sw	zero,202(a5) # a240 <threads+0x8220>
 17e:	0000c797          	auipc	a5,0xc
 182:	1407a523          	sw	zero,330(a5) # c2c8 <threads+0xa2a8>
 186:	0000e797          	auipc	a5,0xe
 18a:	1c07a523          	sw	zero,458(a5) # e350 <threads+0xc330>
 18e:	00010797          	auipc	a5,0x10
 192:	2407a523          	sw	zero,586(a5) # 103d8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
 196:	4785                	li	a5,1
 198:	00002717          	auipc	a4,0x2
 19c:	e8f72423          	sw	a5,-376(a4) # 2020 <threads>
  current_tid = 0;
 1a0:	00002797          	auipc	a5,0x2
 1a4:	e607a623          	sw	zero,-404(a5) # 200c <current_tid>
}
 1a8:	6422                	ld	s0,8(sp)
 1aa:	0141                	addi	sp,sp,16
 1ac:	8082                	ret

00000000000001ae <thread_self>:

int
thread_self(void)
{
 1ae:	1141                	addi	sp,sp,-16
 1b0:	e422                	sd	s0,8(sp)
 1b2:	0800                	addi	s0,sp,16
  return current_tid;
}
 1b4:	00002517          	auipc	a0,0x2
 1b8:	e5852503          	lw	a0,-424(a0) # 200c <current_tid>
 1bc:	6422                	ld	s0,8(sp)
 1be:	0141                	addi	sp,sp,16
 1c0:	8082                	ret

00000000000001c2 <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
 1c2:	7139                	addi	sp,sp,-64
 1c4:	fc06                	sd	ra,56(sp)
 1c6:	f822                	sd	s0,48(sp)
 1c8:	f426                	sd	s1,40(sp)
 1ca:	f04a                	sd	s2,32(sp)
 1cc:	ec4e                	sd	s3,24(sp)
 1ce:	e852                	sd	s4,16(sp)
 1d0:	e456                	sd	s5,8(sp)
 1d2:	e05a                	sd	s6,0(sp)
 1d4:	0080                	addi	s0,sp,64
 1d6:	8aaa                	mv	s5,a0
 1d8:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
 1da:	00004797          	auipc	a5,0x4
 1de:	ece78793          	addi	a5,a5,-306 # 40a8 <threads+0x2088>
 1e2:	4485                	li	s1,1
 1e4:	6689                	lui	a3,0x2
 1e6:	08868693          	addi	a3,a3,136 # 2088 <threads+0x68>
 1ea:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
 1ec:	4398                	lw	a4,0(a5)
 1ee:	c719                	beqz	a4,1fc <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
 1f0:	2485                	addiw	s1,s1,1
 1f2:	97b6                	add	a5,a5,a3
 1f4:	fec49ce3          	bne	s1,a2,1ec <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 1f8:	54fd                	li	s1,-1
 1fa:	a0b9                	j	248 <thread_create+0x86>
  if (tid < 0) {
 1fc:	0604c163          	bltz	s1,25e <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 200:	6989                	lui	s3,0x2
 202:	08898993          	addi	s3,s3,136 # 2088 <threads+0x68>
 206:	03348933          	mul	s2,s1,s3
 20a:	00890513          	addi	a0,s2,8
 20e:	00002a17          	auipc	s4,0x2
 212:	e12a0a13          	addi	s4,s4,-494 # 2020 <threads>
 216:	07000613          	li	a2,112
 21a:	4581                	li	a1,0
 21c:	9552                	add	a0,a0,s4
 21e:	32a000ef          	jal	548 <memset>
  t->fn = fn;
 222:	012a07b3          	add	a5,s4,s2
 226:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 22a:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 22e:	994e                	add	s2,s2,s3
 230:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 232:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 236:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 23a:	00000717          	auipc	a4,0x0
 23e:	12070713          	addi	a4,a4,288 # 35a <thread_entry>
 242:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 244:	4709                	li	a4,2
 246:	c398                	sw	a4,0(a5)

  return tid;
}
 248:	8526                	mv	a0,s1
 24a:	70e2                	ld	ra,56(sp)
 24c:	7442                	ld	s0,48(sp)
 24e:	74a2                	ld	s1,40(sp)
 250:	7902                	ld	s2,32(sp)
 252:	69e2                	ld	s3,24(sp)
 254:	6a42                	ld	s4,16(sp)
 256:	6aa2                	ld	s5,8(sp)
 258:	6b02                	ld	s6,0(sp)
 25a:	6121                	addi	sp,sp,64
 25c:	8082                	ret
    return -1;
 25e:	54fd                	li	s1,-1
 260:	b7e5                	j	248 <thread_create+0x86>

0000000000000262 <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 262:	00002817          	auipc	a6,0x2
 266:	daa82803          	lw	a6,-598(a6) # 200c <current_tid>
 26a:	0018071b          	addiw	a4,a6,1
 26e:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 272:	00002897          	auipc	a7,0x2
 276:	dae88893          	addi	a7,a7,-594 # 2020 <threads>
 27a:	6609                	lui	a2,0x2
 27c:	08860613          	addi	a2,a2,136 # 2088 <threads+0x68>
 280:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 282:	41f7569b          	sraiw	a3,a4,0x1f
 286:	01d6d69b          	srliw	a3,a3,0x1d
 28a:	00e687bb          	addw	a5,a3,a4
 28e:	8b9d                	andi	a5,a5,7
 290:	9f95                	subw	a5,a5,a3
 292:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 296:	02c586b3          	mul	a3,a1,a2
 29a:	96c6                	add	a3,a3,a7
 29c:	4294                	lw	a3,0(a3)
 29e:	00a68663          	beq	a3,a0,2aa <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 2a2:	2705                	addiw	a4,a4,1
 2a4:	fc671fe3          	bne	a4,t1,282 <thread_yield+0x20>
 2a8:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 2aa:	0605ce63          	bltz	a1,326 <thread_yield+0xc4>
{
 2ae:	1141                	addi	sp,sp,-16
 2b0:	e406                	sd	ra,8(sp)
 2b2:	e022                	sd	s0,0(sp)
 2b4:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 2b6:	6709                	lui	a4,0x2
 2b8:	08870713          	addi	a4,a4,136 # 2088 <threads+0x68>
 2bc:	02e80733          	mul	a4,a6,a4
 2c0:	00002697          	auipc	a3,0x2
 2c4:	d6068693          	addi	a3,a3,-672 # 2020 <threads>
 2c8:	9736                	add	a4,a4,a3
 2ca:	4314                	lw	a3,0(a4)
 2cc:	4705                	li	a4,1
 2ce:	02e68f63          	beq	a3,a4,30c <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 2d2:	00002517          	auipc	a0,0x2
 2d6:	d4e50513          	addi	a0,a0,-690 # 2020 <threads>
 2da:	6709                	lui	a4,0x2
 2dc:	08870713          	addi	a4,a4,136 # 2088 <threads+0x68>
 2e0:	02e585b3          	mul	a1,a1,a4
 2e4:	00b506b3          	add	a3,a0,a1
 2e8:	4605                	li	a2,1
 2ea:	c290                	sw	a2,0(a3)
  current_tid = next;
 2ec:	00002697          	auipc	a3,0x2
 2f0:	d2f6a023          	sw	a5,-736(a3) # 200c <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 2f4:	05a1                	addi	a1,a1,8
 2f6:	02e80833          	mul	a6,a6,a4
 2fa:	0821                	addi	a6,a6,8
 2fc:	95aa                	add	a1,a1,a0
 2fe:	9542                	add	a0,a0,a6
 300:	15c000ef          	jal	45c <thread_switch>
}
 304:	60a2                	ld	ra,8(sp)
 306:	6402                	ld	s0,0(sp)
 308:	0141                	addi	sp,sp,16
 30a:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 30c:	6709                	lui	a4,0x2
 30e:	08870713          	addi	a4,a4,136 # 2088 <threads+0x68>
 312:	02e80733          	mul	a4,a6,a4
 316:	00002697          	auipc	a3,0x2
 31a:	d0a68693          	addi	a3,a3,-758 # 2020 <threads>
 31e:	9736                	add	a4,a4,a3
 320:	4689                	li	a3,2
 322:	c314                	sw	a3,0(a4)
 324:	b77d                	j	2d2 <thread_yield+0x70>
 326:	8082                	ret

0000000000000328 <thread_exit>:

void
thread_exit(void)
{
 328:	1141                	addi	sp,sp,-16
 32a:	e406                	sd	ra,8(sp)
 32c:	e022                	sd	s0,0(sp)
 32e:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 330:	00002717          	auipc	a4,0x2
 334:	cdc72703          	lw	a4,-804(a4) # 200c <current_tid>
 338:	6789                	lui	a5,0x2
 33a:	08878793          	addi	a5,a5,136 # 2088 <threads+0x68>
 33e:	02f70733          	mul	a4,a4,a5
 342:	00002797          	auipc	a5,0x2
 346:	cde78793          	addi	a5,a5,-802 # 2020 <threads>
 34a:	97ba                	add	a5,a5,a4
 34c:	470d                	li	a4,3
 34e:	c398                	sw	a4,0(a5)
  thread_yield();
 350:	f13ff0ef          	jal	262 <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 354:	4501                	li	a0,0
 356:	404000ef          	jal	75a <exit>

000000000000035a <thread_entry>:
{
 35a:	1141                	addi	sp,sp,-16
 35c:	e406                	sd	ra,8(sp)
 35e:	e022                	sd	s0,0(sp)
 360:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 362:	00002717          	auipc	a4,0x2
 366:	caa72703          	lw	a4,-854(a4) # 200c <current_tid>
  t->fn(t->arg);
 36a:	6789                	lui	a5,0x2
 36c:	08878793          	addi	a5,a5,136 # 2088 <threads+0x68>
 370:	02f70733          	mul	a4,a4,a5
 374:	00002797          	auipc	a5,0x2
 378:	cac78793          	addi	a5,a5,-852 # 2020 <threads>
 37c:	97ba                	add	a5,a5,a4
 37e:	7fb8                	ld	a4,120(a5)
 380:	63c8                	ld	a0,128(a5)
 382:	9702                	jalr	a4
  thread_exit();
 384:	fa5ff0ef          	jal	328 <thread_exit>

0000000000000388 <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 388:	479d                	li	a5,7
 38a:	08a7e363          	bltu	a5,a0,410 <thread_join+0x88>
{
 38e:	7179                	addi	sp,sp,-48
 390:	f406                	sd	ra,40(sp)
 392:	f022                	sd	s0,32(sp)
 394:	e44e                	sd	s3,8(sp)
 396:	1800                	addi	s0,sp,48
 398:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 39a:	00002797          	auipc	a5,0x2
 39e:	c727a783          	lw	a5,-910(a5) # 200c <current_tid>
 3a2:	06a78963          	beq	a5,a0,414 <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 3a6:	6789                	lui	a5,0x2
 3a8:	08878793          	addi	a5,a5,136 # 2088 <threads+0x68>
 3ac:	02f507b3          	mul	a5,a0,a5
 3b0:	00002717          	auipc	a4,0x2
 3b4:	c7070713          	addi	a4,a4,-912 # 2020 <threads>
 3b8:	97ba                	add	a5,a5,a4
 3ba:	439c                	lw	a5,0(a5)
 3bc:	cfb1                	beqz	a5,418 <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 3be:	470d                	li	a4,3
 3c0:	02e78663          	beq	a5,a4,3ec <thread_join+0x64>
 3c4:	ec26                	sd	s1,24(sp)
 3c6:	e84a                	sd	s2,16(sp)
 3c8:	6789                	lui	a5,0x2
 3ca:	08878793          	addi	a5,a5,136 # 2088 <threads+0x68>
 3ce:	02f507b3          	mul	a5,a0,a5
 3d2:	00002497          	auipc	s1,0x2
 3d6:	c4e48493          	addi	s1,s1,-946 # 2020 <threads>
 3da:	94be                	add	s1,s1,a5
 3dc:	490d                	li	s2,3
    thread_yield();
 3de:	e85ff0ef          	jal	262 <thread_yield>
  while (threads[tid].state != T_EXITED) {
 3e2:	409c                	lw	a5,0(s1)
 3e4:	ff279de3          	bne	a5,s2,3de <thread_join+0x56>
 3e8:	64e2                	ld	s1,24(sp)
 3ea:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 3ec:	6789                	lui	a5,0x2
 3ee:	08878793          	addi	a5,a5,136 # 2088 <threads+0x68>
 3f2:	02f989b3          	mul	s3,s3,a5
 3f6:	00002797          	auipc	a5,0x2
 3fa:	c2a78793          	addi	a5,a5,-982 # 2020 <threads>
 3fe:	97ce                	add	a5,a5,s3
 400:	0007a023          	sw	zero,0(a5)
  return 0;
 404:	4501                	li	a0,0
}
 406:	70a2                	ld	ra,40(sp)
 408:	7402                	ld	s0,32(sp)
 40a:	69a2                	ld	s3,8(sp)
 40c:	6145                	addi	sp,sp,48
 40e:	8082                	ret
    return -1;
 410:	557d                	li	a0,-1
}
 412:	8082                	ret
    return -1;
 414:	557d                	li	a0,-1
 416:	bfc5                	j	406 <thread_join+0x7e>
    return -1;
 418:	557d                	li	a0,-1
 41a:	b7f5                	j	406 <thread_join+0x7e>

000000000000041c <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 41c:	1101                	addi	sp,sp,-32
 41e:	ec06                	sd	ra,24(sp)
 420:	e822                	sd	s0,16(sp)
 422:	e426                	sd	s1,8(sp)
 424:	e04a                	sd	s2,0(sp)
 426:	1000                	addi	s0,sp,32
 428:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 42a:	4905                	li	s2,1
 42c:	a019                	j	432 <mutex_lock+0x16>
    thread_yield();
 42e:	e35ff0ef          	jal	262 <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 432:	87ca                	mv	a5,s2
 434:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 438:	2781                	sext.w	a5,a5
 43a:	fbf5                	bnez	a5,42e <mutex_lock+0x12>
  }
}
 43c:	60e2                	ld	ra,24(sp)
 43e:	6442                	ld	s0,16(sp)
 440:	64a2                	ld	s1,8(sp)
 442:	6902                	ld	s2,0(sp)
 444:	6105                	addi	sp,sp,32
 446:	8082                	ret

0000000000000448 <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 448:	1141                	addi	sp,sp,-16
 44a:	e422                	sd	s0,8(sp)
 44c:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 44e:	0310000f          	fence	rw,w
 452:	00052023          	sw	zero,0(a0)
}
 456:	6422                	ld	s0,8(sp)
 458:	0141                	addi	sp,sp,16
 45a:	8082                	ret

000000000000045c <thread_switch>:
 45c:	00153023          	sd	ra,0(a0)
 460:	00253423          	sd	sp,8(a0)
 464:	e900                	sd	s0,16(a0)
 466:	ed04                	sd	s1,24(a0)
 468:	03253023          	sd	s2,32(a0)
 46c:	03353423          	sd	s3,40(a0)
 470:	03453823          	sd	s4,48(a0)
 474:	03553c23          	sd	s5,56(a0)
 478:	05653023          	sd	s6,64(a0)
 47c:	05753423          	sd	s7,72(a0)
 480:	05853823          	sd	s8,80(a0)
 484:	05953c23          	sd	s9,88(a0)
 488:	07a53023          	sd	s10,96(a0)
 48c:	07b53423          	sd	s11,104(a0)
 490:	0005b083          	ld	ra,0(a1)
 494:	0085b103          	ld	sp,8(a1)
 498:	6980                	ld	s0,16(a1)
 49a:	6d84                	ld	s1,24(a1)
 49c:	0205b903          	ld	s2,32(a1)
 4a0:	0285b983          	ld	s3,40(a1)
 4a4:	0305ba03          	ld	s4,48(a1)
 4a8:	0385ba83          	ld	s5,56(a1)
 4ac:	0405bb03          	ld	s6,64(a1)
 4b0:	0485bb83          	ld	s7,72(a1)
 4b4:	0505bc03          	ld	s8,80(a1)
 4b8:	0585bc83          	ld	s9,88(a1)
 4bc:	0605bd03          	ld	s10,96(a1)
 4c0:	0685bd83          	ld	s11,104(a1)
 4c4:	8082                	ret

00000000000004c6 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 4c6:	1141                	addi	sp,sp,-16
 4c8:	e406                	sd	ra,8(sp)
 4ca:	e022                	sd	s0,0(sp)
 4cc:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 4ce:	bb5ff0ef          	jal	82 <main>
  exit(r);
 4d2:	288000ef          	jal	75a <exit>

00000000000004d6 <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 4d6:	1141                	addi	sp,sp,-16
 4d8:	e422                	sd	s0,8(sp)
 4da:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 4dc:	87aa                	mv	a5,a0
 4de:	0585                	addi	a1,a1,1
 4e0:	0785                	addi	a5,a5,1
 4e2:	fff5c703          	lbu	a4,-1(a1)
 4e6:	fee78fa3          	sb	a4,-1(a5)
 4ea:	fb75                	bnez	a4,4de <strcpy+0x8>
    ;
  return os;
}
 4ec:	6422                	ld	s0,8(sp)
 4ee:	0141                	addi	sp,sp,16
 4f0:	8082                	ret

00000000000004f2 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 4f2:	1141                	addi	sp,sp,-16
 4f4:	e422                	sd	s0,8(sp)
 4f6:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 4f8:	00054783          	lbu	a5,0(a0)
 4fc:	cb91                	beqz	a5,510 <strcmp+0x1e>
 4fe:	0005c703          	lbu	a4,0(a1)
 502:	00f71763          	bne	a4,a5,510 <strcmp+0x1e>
    p++, q++;
 506:	0505                	addi	a0,a0,1
 508:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 50a:	00054783          	lbu	a5,0(a0)
 50e:	fbe5                	bnez	a5,4fe <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 510:	0005c503          	lbu	a0,0(a1)
}
 514:	40a7853b          	subw	a0,a5,a0
 518:	6422                	ld	s0,8(sp)
 51a:	0141                	addi	sp,sp,16
 51c:	8082                	ret

000000000000051e <strlen>:

uint
strlen(const char *s)
{
 51e:	1141                	addi	sp,sp,-16
 520:	e422                	sd	s0,8(sp)
 522:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 524:	00054783          	lbu	a5,0(a0)
 528:	cf91                	beqz	a5,544 <strlen+0x26>
 52a:	0505                	addi	a0,a0,1
 52c:	87aa                	mv	a5,a0
 52e:	86be                	mv	a3,a5
 530:	0785                	addi	a5,a5,1
 532:	fff7c703          	lbu	a4,-1(a5)
 536:	ff65                	bnez	a4,52e <strlen+0x10>
 538:	40a6853b          	subw	a0,a3,a0
 53c:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 53e:	6422                	ld	s0,8(sp)
 540:	0141                	addi	sp,sp,16
 542:	8082                	ret
  for (n = 0; s[n]; n++)
 544:	4501                	li	a0,0
 546:	bfe5                	j	53e <strlen+0x20>

0000000000000548 <memset>:

void *
memset(void *dst, int c, uint n)
{
 548:	1141                	addi	sp,sp,-16
 54a:	e422                	sd	s0,8(sp)
 54c:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 54e:	ca19                	beqz	a2,564 <memset+0x1c>
 550:	87aa                	mv	a5,a0
 552:	1602                	slli	a2,a2,0x20
 554:	9201                	srli	a2,a2,0x20
 556:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 55a:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 55e:	0785                	addi	a5,a5,1
 560:	fee79de3          	bne	a5,a4,55a <memset+0x12>
  }
  return dst;
}
 564:	6422                	ld	s0,8(sp)
 566:	0141                	addi	sp,sp,16
 568:	8082                	ret

000000000000056a <strchr>:

char *
strchr(const char *s, char c)
{
 56a:	1141                	addi	sp,sp,-16
 56c:	e422                	sd	s0,8(sp)
 56e:	0800                	addi	s0,sp,16
  for (; *s; s++)
 570:	00054783          	lbu	a5,0(a0)
 574:	cb99                	beqz	a5,58a <strchr+0x20>
    if (*s == c)
 576:	00f58763          	beq	a1,a5,584 <strchr+0x1a>
  for (; *s; s++)
 57a:	0505                	addi	a0,a0,1
 57c:	00054783          	lbu	a5,0(a0)
 580:	fbfd                	bnez	a5,576 <strchr+0xc>
      return (char *)s;
  return 0;
 582:	4501                	li	a0,0
}
 584:	6422                	ld	s0,8(sp)
 586:	0141                	addi	sp,sp,16
 588:	8082                	ret
  return 0;
 58a:	4501                	li	a0,0
 58c:	bfe5                	j	584 <strchr+0x1a>

000000000000058e <gets>:

char *
gets(char *buf, int max)
{
 58e:	711d                	addi	sp,sp,-96
 590:	ec86                	sd	ra,88(sp)
 592:	e8a2                	sd	s0,80(sp)
 594:	e4a6                	sd	s1,72(sp)
 596:	e0ca                	sd	s2,64(sp)
 598:	fc4e                	sd	s3,56(sp)
 59a:	f852                	sd	s4,48(sp)
 59c:	f456                	sd	s5,40(sp)
 59e:	f05a                	sd	s6,32(sp)
 5a0:	ec5e                	sd	s7,24(sp)
 5a2:	1080                	addi	s0,sp,96
 5a4:	8baa                	mv	s7,a0
 5a6:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 5a8:	892a                	mv	s2,a0
 5aa:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 5ac:	4aa9                	li	s5,10
 5ae:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 5b0:	89a6                	mv	s3,s1
 5b2:	2485                	addiw	s1,s1,1
 5b4:	0344d663          	bge	s1,s4,5e0 <gets+0x52>
    cc = read(0, &c, 1);
 5b8:	4605                	li	a2,1
 5ba:	faf40593          	addi	a1,s0,-81
 5be:	4501                	li	a0,0
 5c0:	1b2000ef          	jal	772 <read>
    if (cc < 1)
 5c4:	00a05e63          	blez	a0,5e0 <gets+0x52>
    buf[i++] = c;
 5c8:	faf44783          	lbu	a5,-81(s0)
 5cc:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 5d0:	01578763          	beq	a5,s5,5de <gets+0x50>
 5d4:	0905                	addi	s2,s2,1
 5d6:	fd679de3          	bne	a5,s6,5b0 <gets+0x22>
    buf[i++] = c;
 5da:	89a6                	mv	s3,s1
 5dc:	a011                	j	5e0 <gets+0x52>
 5de:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 5e0:	99de                	add	s3,s3,s7
 5e2:	00098023          	sb	zero,0(s3)
  return buf;
}
 5e6:	855e                	mv	a0,s7
 5e8:	60e6                	ld	ra,88(sp)
 5ea:	6446                	ld	s0,80(sp)
 5ec:	64a6                	ld	s1,72(sp)
 5ee:	6906                	ld	s2,64(sp)
 5f0:	79e2                	ld	s3,56(sp)
 5f2:	7a42                	ld	s4,48(sp)
 5f4:	7aa2                	ld	s5,40(sp)
 5f6:	7b02                	ld	s6,32(sp)
 5f8:	6be2                	ld	s7,24(sp)
 5fa:	6125                	addi	sp,sp,96
 5fc:	8082                	ret

00000000000005fe <stat>:

int
stat(const char *n, struct stat *st)
{
 5fe:	1101                	addi	sp,sp,-32
 600:	ec06                	sd	ra,24(sp)
 602:	e822                	sd	s0,16(sp)
 604:	e04a                	sd	s2,0(sp)
 606:	1000                	addi	s0,sp,32
 608:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 60a:	4581                	li	a1,0
 60c:	18e000ef          	jal	79a <open>
  if (fd < 0)
 610:	02054263          	bltz	a0,634 <stat+0x36>
 614:	e426                	sd	s1,8(sp)
 616:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 618:	85ca                	mv	a1,s2
 61a:	198000ef          	jal	7b2 <fstat>
 61e:	892a                	mv	s2,a0
  close(fd);
 620:	8526                	mv	a0,s1
 622:	160000ef          	jal	782 <close>
  return r;
 626:	64a2                	ld	s1,8(sp)
}
 628:	854a                	mv	a0,s2
 62a:	60e2                	ld	ra,24(sp)
 62c:	6442                	ld	s0,16(sp)
 62e:	6902                	ld	s2,0(sp)
 630:	6105                	addi	sp,sp,32
 632:	8082                	ret
    return -1;
 634:	597d                	li	s2,-1
 636:	bfcd                	j	628 <stat+0x2a>

0000000000000638 <atoi>:

int
atoi(const char *s)
{
 638:	1141                	addi	sp,sp,-16
 63a:	e422                	sd	s0,8(sp)
 63c:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 63e:	00054683          	lbu	a3,0(a0)
 642:	fd06879b          	addiw	a5,a3,-48
 646:	0ff7f793          	zext.b	a5,a5
 64a:	4625                	li	a2,9
 64c:	02f66863          	bltu	a2,a5,67c <atoi+0x44>
 650:	872a                	mv	a4,a0
  n = 0;
 652:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 654:	0705                	addi	a4,a4,1
 656:	0025179b          	slliw	a5,a0,0x2
 65a:	9fa9                	addw	a5,a5,a0
 65c:	0017979b          	slliw	a5,a5,0x1
 660:	9fb5                	addw	a5,a5,a3
 662:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 666:	00074683          	lbu	a3,0(a4)
 66a:	fd06879b          	addiw	a5,a3,-48
 66e:	0ff7f793          	zext.b	a5,a5
 672:	fef671e3          	bgeu	a2,a5,654 <atoi+0x1c>
  return n;
}
 676:	6422                	ld	s0,8(sp)
 678:	0141                	addi	sp,sp,16
 67a:	8082                	ret
  n = 0;
 67c:	4501                	li	a0,0
 67e:	bfe5                	j	676 <atoi+0x3e>

0000000000000680 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 680:	1141                	addi	sp,sp,-16
 682:	e422                	sd	s0,8(sp)
 684:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 686:	02b57463          	bgeu	a0,a1,6ae <memmove+0x2e>
    while (n-- > 0)
 68a:	00c05f63          	blez	a2,6a8 <memmove+0x28>
 68e:	1602                	slli	a2,a2,0x20
 690:	9201                	srli	a2,a2,0x20
 692:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 696:	872a                	mv	a4,a0
      *dst++ = *src++;
 698:	0585                	addi	a1,a1,1
 69a:	0705                	addi	a4,a4,1
 69c:	fff5c683          	lbu	a3,-1(a1)
 6a0:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 6a4:	fef71ae3          	bne	a4,a5,698 <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 6a8:	6422                	ld	s0,8(sp)
 6aa:	0141                	addi	sp,sp,16
 6ac:	8082                	ret
    dst += n;
 6ae:	00c50733          	add	a4,a0,a2
    src += n;
 6b2:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 6b4:	fec05ae3          	blez	a2,6a8 <memmove+0x28>
 6b8:	fff6079b          	addiw	a5,a2,-1
 6bc:	1782                	slli	a5,a5,0x20
 6be:	9381                	srli	a5,a5,0x20
 6c0:	fff7c793          	not	a5,a5
 6c4:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 6c6:	15fd                	addi	a1,a1,-1
 6c8:	177d                	addi	a4,a4,-1
 6ca:	0005c683          	lbu	a3,0(a1)
 6ce:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 6d2:	fee79ae3          	bne	a5,a4,6c6 <memmove+0x46>
 6d6:	bfc9                	j	6a8 <memmove+0x28>

00000000000006d8 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 6d8:	1141                	addi	sp,sp,-16
 6da:	e422                	sd	s0,8(sp)
 6dc:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 6de:	ca05                	beqz	a2,70e <memcmp+0x36>
 6e0:	fff6069b          	addiw	a3,a2,-1
 6e4:	1682                	slli	a3,a3,0x20
 6e6:	9281                	srli	a3,a3,0x20
 6e8:	0685                	addi	a3,a3,1
 6ea:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 6ec:	00054783          	lbu	a5,0(a0)
 6f0:	0005c703          	lbu	a4,0(a1)
 6f4:	00e79863          	bne	a5,a4,704 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 6f8:	0505                	addi	a0,a0,1
    p2++;
 6fa:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 6fc:	fed518e3          	bne	a0,a3,6ec <memcmp+0x14>
  }
  return 0;
 700:	4501                	li	a0,0
 702:	a019                	j	708 <memcmp+0x30>
      return *p1 - *p2;
 704:	40e7853b          	subw	a0,a5,a4
}
 708:	6422                	ld	s0,8(sp)
 70a:	0141                	addi	sp,sp,16
 70c:	8082                	ret
  return 0;
 70e:	4501                	li	a0,0
 710:	bfe5                	j	708 <memcmp+0x30>

0000000000000712 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 712:	1141                	addi	sp,sp,-16
 714:	e406                	sd	ra,8(sp)
 716:	e022                	sd	s0,0(sp)
 718:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 71a:	f67ff0ef          	jal	680 <memmove>
}
 71e:	60a2                	ld	ra,8(sp)
 720:	6402                	ld	s0,0(sp)
 722:	0141                	addi	sp,sp,16
 724:	8082                	ret

0000000000000726 <sbrk>:

char *
sbrk(int n)
{
 726:	1141                	addi	sp,sp,-16
 728:	e406                	sd	ra,8(sp)
 72a:	e022                	sd	s0,0(sp)
 72c:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 72e:	4585                	li	a1,1
 730:	0b2000ef          	jal	7e2 <sys_sbrk>
}
 734:	60a2                	ld	ra,8(sp)
 736:	6402                	ld	s0,0(sp)
 738:	0141                	addi	sp,sp,16
 73a:	8082                	ret

000000000000073c <sbrklazy>:

char *
sbrklazy(int n)
{
 73c:	1141                	addi	sp,sp,-16
 73e:	e406                	sd	ra,8(sp)
 740:	e022                	sd	s0,0(sp)
 742:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 744:	4589                	li	a1,2
 746:	09c000ef          	jal	7e2 <sys_sbrk>
}
 74a:	60a2                	ld	ra,8(sp)
 74c:	6402                	ld	s0,0(sp)
 74e:	0141                	addi	sp,sp,16
 750:	8082                	ret

0000000000000752 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 752:	4885                	li	a7,1
 ecall
 754:	00000073          	ecall
 ret
 758:	8082                	ret

000000000000075a <exit>:
.global exit
exit:
 li a7, SYS_exit
 75a:	4889                	li	a7,2
 ecall
 75c:	00000073          	ecall
 ret
 760:	8082                	ret

0000000000000762 <wait>:
.global wait
wait:
 li a7, SYS_wait
 762:	488d                	li	a7,3
 ecall
 764:	00000073          	ecall
 ret
 768:	8082                	ret

000000000000076a <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 76a:	4891                	li	a7,4
 ecall
 76c:	00000073          	ecall
 ret
 770:	8082                	ret

0000000000000772 <read>:
.global read
read:
 li a7, SYS_read
 772:	4895                	li	a7,5
 ecall
 774:	00000073          	ecall
 ret
 778:	8082                	ret

000000000000077a <write>:
.global write
write:
 li a7, SYS_write
 77a:	48c1                	li	a7,16
 ecall
 77c:	00000073          	ecall
 ret
 780:	8082                	ret

0000000000000782 <close>:
.global close
close:
 li a7, SYS_close
 782:	48d5                	li	a7,21
 ecall
 784:	00000073          	ecall
 ret
 788:	8082                	ret

000000000000078a <kill>:
.global kill
kill:
 li a7, SYS_kill
 78a:	4899                	li	a7,6
 ecall
 78c:	00000073          	ecall
 ret
 790:	8082                	ret

0000000000000792 <exec>:
.global exec
exec:
 li a7, SYS_exec
 792:	489d                	li	a7,7
 ecall
 794:	00000073          	ecall
 ret
 798:	8082                	ret

000000000000079a <open>:
.global open
open:
 li a7, SYS_open
 79a:	48bd                	li	a7,15
 ecall
 79c:	00000073          	ecall
 ret
 7a0:	8082                	ret

00000000000007a2 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 7a2:	48c5                	li	a7,17
 ecall
 7a4:	00000073          	ecall
 ret
 7a8:	8082                	ret

00000000000007aa <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 7aa:	48c9                	li	a7,18
 ecall
 7ac:	00000073          	ecall
 ret
 7b0:	8082                	ret

00000000000007b2 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 7b2:	48a1                	li	a7,8
 ecall
 7b4:	00000073          	ecall
 ret
 7b8:	8082                	ret

00000000000007ba <link>:
.global link
link:
 li a7, SYS_link
 7ba:	48cd                	li	a7,19
 ecall
 7bc:	00000073          	ecall
 ret
 7c0:	8082                	ret

00000000000007c2 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 7c2:	48d1                	li	a7,20
 ecall
 7c4:	00000073          	ecall
 ret
 7c8:	8082                	ret

00000000000007ca <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 7ca:	48a5                	li	a7,9
 ecall
 7cc:	00000073          	ecall
 ret
 7d0:	8082                	ret

00000000000007d2 <dup>:
.global dup
dup:
 li a7, SYS_dup
 7d2:	48a9                	li	a7,10
 ecall
 7d4:	00000073          	ecall
 ret
 7d8:	8082                	ret

00000000000007da <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 7da:	48ad                	li	a7,11
 ecall
 7dc:	00000073          	ecall
 ret
 7e0:	8082                	ret

00000000000007e2 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 7e2:	48b1                	li	a7,12
 ecall
 7e4:	00000073          	ecall
 ret
 7e8:	8082                	ret

00000000000007ea <pause>:
.global pause
pause:
 li a7, SYS_pause
 7ea:	48b5                	li	a7,13
 ecall
 7ec:	00000073          	ecall
 ret
 7f0:	8082                	ret

00000000000007f2 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 7f2:	48b9                	li	a7,14
 ecall
 7f4:	00000073          	ecall
 ret
 7f8:	8082                	ret

00000000000007fa <sync>:
.global sync
sync:
 li a7, SYS_sync
 7fa:	48d9                	li	a7,22
 ecall
 7fc:	00000073          	ecall
 ret
 800:	8082                	ret

0000000000000802 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 802:	48e5                	li	a7,25
 ecall
 804:	00000073          	ecall
 ret
 808:	8082                	ret

000000000000080a <trace>:
.global trace
trace:
 li a7, SYS_trace
 80a:	48f1                	li	a7,28
 ecall
 80c:	00000073          	ecall
 ret
 810:	8082                	ret

0000000000000812 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 812:	48e9                	li	a7,26
 ecall
 814:	00000073          	ecall
 ret
 818:	8082                	ret

000000000000081a <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 81a:	48ed                	li	a7,27
 ecall
 81c:	00000073          	ecall
 ret
 820:	8082                	ret

0000000000000822 <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 822:	48dd                	li	a7,23
 ecall
 824:	00000073          	ecall
 ret
 828:	8082                	ret

000000000000082a <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 82a:	48e1                	li	a7,24
 ecall
 82c:	00000073          	ecall
 ret
 830:	8082                	ret

0000000000000832 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 832:	1101                	addi	sp,sp,-32
 834:	ec06                	sd	ra,24(sp)
 836:	e822                	sd	s0,16(sp)
 838:	1000                	addi	s0,sp,32
 83a:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 83e:	4605                	li	a2,1
 840:	fef40593          	addi	a1,s0,-17
 844:	f37ff0ef          	jal	77a <write>
}
 848:	60e2                	ld	ra,24(sp)
 84a:	6442                	ld	s0,16(sp)
 84c:	6105                	addi	sp,sp,32
 84e:	8082                	ret

0000000000000850 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 850:	715d                	addi	sp,sp,-80
 852:	e486                	sd	ra,72(sp)
 854:	e0a2                	sd	s0,64(sp)
 856:	f84a                	sd	s2,48(sp)
 858:	0880                	addi	s0,sp,80
 85a:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 85c:	c299                	beqz	a3,862 <printint+0x12>
 85e:	0805c363          	bltz	a1,8e4 <printint+0x94>
  neg = 0;
 862:	4881                	li	a7,0
 864:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 868:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 86a:	00000517          	auipc	a0,0x0
 86e:	60e50513          	addi	a0,a0,1550 # e78 <digits>
 872:	883e                	mv	a6,a5
 874:	2785                	addiw	a5,a5,1
 876:	02c5f733          	remu	a4,a1,a2
 87a:	972a                	add	a4,a4,a0
 87c:	00074703          	lbu	a4,0(a4)
 880:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 884:	872e                	mv	a4,a1
 886:	02c5d5b3          	divu	a1,a1,a2
 88a:	0685                	addi	a3,a3,1
 88c:	fec773e3          	bgeu	a4,a2,872 <printint+0x22>
  if (neg)
 890:	00088b63          	beqz	a7,8a6 <printint+0x56>
    buf[i++] = '-';
 894:	fd078793          	addi	a5,a5,-48
 898:	97a2                	add	a5,a5,s0
 89a:	02d00713          	li	a4,45
 89e:	fee78423          	sb	a4,-24(a5)
 8a2:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 8a6:	02f05a63          	blez	a5,8da <printint+0x8a>
 8aa:	fc26                	sd	s1,56(sp)
 8ac:	f44e                	sd	s3,40(sp)
 8ae:	fb840713          	addi	a4,s0,-72
 8b2:	00f704b3          	add	s1,a4,a5
 8b6:	fff70993          	addi	s3,a4,-1
 8ba:	99be                	add	s3,s3,a5
 8bc:	37fd                	addiw	a5,a5,-1
 8be:	1782                	slli	a5,a5,0x20
 8c0:	9381                	srli	a5,a5,0x20
 8c2:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 8c6:	fff4c583          	lbu	a1,-1(s1)
 8ca:	854a                	mv	a0,s2
 8cc:	f67ff0ef          	jal	832 <putc>
  while (--i >= 0)
 8d0:	14fd                	addi	s1,s1,-1
 8d2:	ff349ae3          	bne	s1,s3,8c6 <printint+0x76>
 8d6:	74e2                	ld	s1,56(sp)
 8d8:	79a2                	ld	s3,40(sp)
}
 8da:	60a6                	ld	ra,72(sp)
 8dc:	6406                	ld	s0,64(sp)
 8de:	7942                	ld	s2,48(sp)
 8e0:	6161                	addi	sp,sp,80
 8e2:	8082                	ret
    x = -xx;
 8e4:	40b005b3          	neg	a1,a1
    neg = 1;
 8e8:	4885                	li	a7,1
    x = -xx;
 8ea:	bfad                	j	864 <printint+0x14>

00000000000008ec <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 8ec:	711d                	addi	sp,sp,-96
 8ee:	ec86                	sd	ra,88(sp)
 8f0:	e8a2                	sd	s0,80(sp)
 8f2:	e0ca                	sd	s2,64(sp)
 8f4:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 8f6:	0005c903          	lbu	s2,0(a1)
 8fa:	28090663          	beqz	s2,b86 <vprintf+0x29a>
 8fe:	e4a6                	sd	s1,72(sp)
 900:	fc4e                	sd	s3,56(sp)
 902:	f852                	sd	s4,48(sp)
 904:	f456                	sd	s5,40(sp)
 906:	f05a                	sd	s6,32(sp)
 908:	ec5e                	sd	s7,24(sp)
 90a:	e862                	sd	s8,16(sp)
 90c:	e466                	sd	s9,8(sp)
 90e:	8b2a                	mv	s6,a0
 910:	8a2e                	mv	s4,a1
 912:	8bb2                	mv	s7,a2
  state = 0;
 914:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 916:	4481                	li	s1,0
 918:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 91a:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 91e:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 922:	06c00c93          	li	s9,108
 926:	a005                	j	946 <vprintf+0x5a>
        putc(fd, c0);
 928:	85ca                	mv	a1,s2
 92a:	855a                	mv	a0,s6
 92c:	f07ff0ef          	jal	832 <putc>
 930:	a019                	j	936 <vprintf+0x4a>
    } else if (state == '%') {
 932:	03598263          	beq	s3,s5,956 <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 936:	2485                	addiw	s1,s1,1
 938:	8726                	mv	a4,s1
 93a:	009a07b3          	add	a5,s4,s1
 93e:	0007c903          	lbu	s2,0(a5)
 942:	22090a63          	beqz	s2,b76 <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 946:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 94a:	fe0994e3          	bnez	s3,932 <vprintf+0x46>
      if (c0 == '%') {
 94e:	fd579de3          	bne	a5,s5,928 <vprintf+0x3c>
        state = '%';
 952:	89be                	mv	s3,a5
 954:	b7cd                	j	936 <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 956:	00ea06b3          	add	a3,s4,a4
 95a:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 95e:	8636                	mv	a2,a3
      if (c1)
 960:	c681                	beqz	a3,968 <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 962:	9752                	add	a4,a4,s4
 964:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 968:	05878363          	beq	a5,s8,9ae <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 96c:	05978d63          	beq	a5,s9,9c6 <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 970:	07500713          	li	a4,117
 974:	0ee78763          	beq	a5,a4,a62 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 978:	07800713          	li	a4,120
 97c:	12e78963          	beq	a5,a4,aae <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 980:	07000713          	li	a4,112
 984:	14e78e63          	beq	a5,a4,ae0 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 988:	06300713          	li	a4,99
 98c:	18e78e63          	beq	a5,a4,b28 <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 990:	07300713          	li	a4,115
 994:	1ae78463          	beq	a5,a4,b3c <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 998:	02500713          	li	a4,37
 99c:	04e79563          	bne	a5,a4,9e6 <vprintf+0xfa>
        putc(fd, '%');
 9a0:	02500593          	li	a1,37
 9a4:	855a                	mv	a0,s6
 9a6:	e8dff0ef          	jal	832 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 9aa:	4981                	li	s3,0
 9ac:	b769                	j	936 <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 9ae:	008b8913          	addi	s2,s7,8
 9b2:	4685                	li	a3,1
 9b4:	4629                	li	a2,10
 9b6:	000ba583          	lw	a1,0(s7)
 9ba:	855a                	mv	a0,s6
 9bc:	e95ff0ef          	jal	850 <printint>
 9c0:	8bca                	mv	s7,s2
      state = 0;
 9c2:	4981                	li	s3,0
 9c4:	bf8d                	j	936 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 9c6:	06400793          	li	a5,100
 9ca:	02f68963          	beq	a3,a5,9fc <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 9ce:	06c00793          	li	a5,108
 9d2:	04f68263          	beq	a3,a5,a16 <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 9d6:	07500793          	li	a5,117
 9da:	0af68063          	beq	a3,a5,a7a <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 9de:	07800793          	li	a5,120
 9e2:	0ef68263          	beq	a3,a5,ac6 <vprintf+0x1da>
        putc(fd, '%');
 9e6:	02500593          	li	a1,37
 9ea:	855a                	mv	a0,s6
 9ec:	e47ff0ef          	jal	832 <putc>
        putc(fd, c0);
 9f0:	85ca                	mv	a1,s2
 9f2:	855a                	mv	a0,s6
 9f4:	e3fff0ef          	jal	832 <putc>
      state = 0;
 9f8:	4981                	li	s3,0
 9fa:	bf35                	j	936 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 9fc:	008b8913          	addi	s2,s7,8
 a00:	4685                	li	a3,1
 a02:	4629                	li	a2,10
 a04:	000bb583          	ld	a1,0(s7)
 a08:	855a                	mv	a0,s6
 a0a:	e47ff0ef          	jal	850 <printint>
        i += 1;
 a0e:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 a10:	8bca                	mv	s7,s2
      state = 0;
 a12:	4981                	li	s3,0
        i += 1;
 a14:	b70d                	j	936 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 a16:	06400793          	li	a5,100
 a1a:	02f60763          	beq	a2,a5,a48 <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 a1e:	07500793          	li	a5,117
 a22:	06f60963          	beq	a2,a5,a94 <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 a26:	07800793          	li	a5,120
 a2a:	faf61ee3          	bne	a2,a5,9e6 <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 a2e:	008b8913          	addi	s2,s7,8
 a32:	4681                	li	a3,0
 a34:	4641                	li	a2,16
 a36:	000bb583          	ld	a1,0(s7)
 a3a:	855a                	mv	a0,s6
 a3c:	e15ff0ef          	jal	850 <printint>
        i += 2;
 a40:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 a42:	8bca                	mv	s7,s2
      state = 0;
 a44:	4981                	li	s3,0
        i += 2;
 a46:	bdc5                	j	936 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 a48:	008b8913          	addi	s2,s7,8
 a4c:	4685                	li	a3,1
 a4e:	4629                	li	a2,10
 a50:	000bb583          	ld	a1,0(s7)
 a54:	855a                	mv	a0,s6
 a56:	dfbff0ef          	jal	850 <printint>
        i += 2;
 a5a:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 a5c:	8bca                	mv	s7,s2
      state = 0;
 a5e:	4981                	li	s3,0
        i += 2;
 a60:	bdd9                	j	936 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 a62:	008b8913          	addi	s2,s7,8
 a66:	4681                	li	a3,0
 a68:	4629                	li	a2,10
 a6a:	000be583          	lwu	a1,0(s7)
 a6e:	855a                	mv	a0,s6
 a70:	de1ff0ef          	jal	850 <printint>
 a74:	8bca                	mv	s7,s2
      state = 0;
 a76:	4981                	li	s3,0
 a78:	bd7d                	j	936 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 a7a:	008b8913          	addi	s2,s7,8
 a7e:	4681                	li	a3,0
 a80:	4629                	li	a2,10
 a82:	000bb583          	ld	a1,0(s7)
 a86:	855a                	mv	a0,s6
 a88:	dc9ff0ef          	jal	850 <printint>
        i += 1;
 a8c:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 a8e:	8bca                	mv	s7,s2
      state = 0;
 a90:	4981                	li	s3,0
        i += 1;
 a92:	b555                	j	936 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 a94:	008b8913          	addi	s2,s7,8
 a98:	4681                	li	a3,0
 a9a:	4629                	li	a2,10
 a9c:	000bb583          	ld	a1,0(s7)
 aa0:	855a                	mv	a0,s6
 aa2:	dafff0ef          	jal	850 <printint>
        i += 2;
 aa6:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 aa8:	8bca                	mv	s7,s2
      state = 0;
 aaa:	4981                	li	s3,0
        i += 2;
 aac:	b569                	j	936 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 aae:	008b8913          	addi	s2,s7,8
 ab2:	4681                	li	a3,0
 ab4:	4641                	li	a2,16
 ab6:	000be583          	lwu	a1,0(s7)
 aba:	855a                	mv	a0,s6
 abc:	d95ff0ef          	jal	850 <printint>
 ac0:	8bca                	mv	s7,s2
      state = 0;
 ac2:	4981                	li	s3,0
 ac4:	bd8d                	j	936 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 ac6:	008b8913          	addi	s2,s7,8
 aca:	4681                	li	a3,0
 acc:	4641                	li	a2,16
 ace:	000bb583          	ld	a1,0(s7)
 ad2:	855a                	mv	a0,s6
 ad4:	d7dff0ef          	jal	850 <printint>
        i += 1;
 ad8:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 ada:	8bca                	mv	s7,s2
      state = 0;
 adc:	4981                	li	s3,0
        i += 1;
 ade:	bda1                	j	936 <vprintf+0x4a>
 ae0:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 ae2:	008b8d13          	addi	s10,s7,8
 ae6:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 aea:	03000593          	li	a1,48
 aee:	855a                	mv	a0,s6
 af0:	d43ff0ef          	jal	832 <putc>
  putc(fd, 'x');
 af4:	07800593          	li	a1,120
 af8:	855a                	mv	a0,s6
 afa:	d39ff0ef          	jal	832 <putc>
 afe:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 b00:	00000b97          	auipc	s7,0x0
 b04:	378b8b93          	addi	s7,s7,888 # e78 <digits>
 b08:	03c9d793          	srli	a5,s3,0x3c
 b0c:	97de                	add	a5,a5,s7
 b0e:	0007c583          	lbu	a1,0(a5)
 b12:	855a                	mv	a0,s6
 b14:	d1fff0ef          	jal	832 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 b18:	0992                	slli	s3,s3,0x4
 b1a:	397d                	addiw	s2,s2,-1
 b1c:	fe0916e3          	bnez	s2,b08 <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 b20:	8bea                	mv	s7,s10
      state = 0;
 b22:	4981                	li	s3,0
 b24:	6d02                	ld	s10,0(sp)
 b26:	bd01                	j	936 <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 b28:	008b8913          	addi	s2,s7,8
 b2c:	000bc583          	lbu	a1,0(s7)
 b30:	855a                	mv	a0,s6
 b32:	d01ff0ef          	jal	832 <putc>
 b36:	8bca                	mv	s7,s2
      state = 0;
 b38:	4981                	li	s3,0
 b3a:	bbf5                	j	936 <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 b3c:	008b8993          	addi	s3,s7,8
 b40:	000bb903          	ld	s2,0(s7)
 b44:	00090f63          	beqz	s2,b62 <vprintf+0x276>
        for (; *s; s++)
 b48:	00094583          	lbu	a1,0(s2)
 b4c:	c195                	beqz	a1,b70 <vprintf+0x284>
          putc(fd, *s);
 b4e:	855a                	mv	a0,s6
 b50:	ce3ff0ef          	jal	832 <putc>
        for (; *s; s++)
 b54:	0905                	addi	s2,s2,1
 b56:	00094583          	lbu	a1,0(s2)
 b5a:	f9f5                	bnez	a1,b4e <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 b5c:	8bce                	mv	s7,s3
      state = 0;
 b5e:	4981                	li	s3,0
 b60:	bbd9                	j	936 <vprintf+0x4a>
          s = "(null)";
 b62:	00000917          	auipc	s2,0x0
 b66:	30e90913          	addi	s2,s2,782 # e70 <malloc+0x202>
        for (; *s; s++)
 b6a:	02800593          	li	a1,40
 b6e:	b7c5                	j	b4e <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 b70:	8bce                	mv	s7,s3
      state = 0;
 b72:	4981                	li	s3,0
 b74:	b3c9                	j	936 <vprintf+0x4a>
 b76:	64a6                	ld	s1,72(sp)
 b78:	79e2                	ld	s3,56(sp)
 b7a:	7a42                	ld	s4,48(sp)
 b7c:	7aa2                	ld	s5,40(sp)
 b7e:	7b02                	ld	s6,32(sp)
 b80:	6be2                	ld	s7,24(sp)
 b82:	6c42                	ld	s8,16(sp)
 b84:	6ca2                	ld	s9,8(sp)
    }
  }
}
 b86:	60e6                	ld	ra,88(sp)
 b88:	6446                	ld	s0,80(sp)
 b8a:	6906                	ld	s2,64(sp)
 b8c:	6125                	addi	sp,sp,96
 b8e:	8082                	ret

0000000000000b90 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 b90:	715d                	addi	sp,sp,-80
 b92:	ec06                	sd	ra,24(sp)
 b94:	e822                	sd	s0,16(sp)
 b96:	1000                	addi	s0,sp,32
 b98:	e010                	sd	a2,0(s0)
 b9a:	e414                	sd	a3,8(s0)
 b9c:	e818                	sd	a4,16(s0)
 b9e:	ec1c                	sd	a5,24(s0)
 ba0:	03043023          	sd	a6,32(s0)
 ba4:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 ba8:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 bac:	8622                	mv	a2,s0
 bae:	d3fff0ef          	jal	8ec <vprintf>
}
 bb2:	60e2                	ld	ra,24(sp)
 bb4:	6442                	ld	s0,16(sp)
 bb6:	6161                	addi	sp,sp,80
 bb8:	8082                	ret

0000000000000bba <printf>:

void
printf(const char *fmt, ...)
{
 bba:	711d                	addi	sp,sp,-96
 bbc:	ec06                	sd	ra,24(sp)
 bbe:	e822                	sd	s0,16(sp)
 bc0:	1000                	addi	s0,sp,32
 bc2:	e40c                	sd	a1,8(s0)
 bc4:	e810                	sd	a2,16(s0)
 bc6:	ec14                	sd	a3,24(s0)
 bc8:	f018                	sd	a4,32(s0)
 bca:	f41c                	sd	a5,40(s0)
 bcc:	03043823          	sd	a6,48(s0)
 bd0:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 bd4:	00840613          	addi	a2,s0,8
 bd8:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 bdc:	85aa                	mv	a1,a0
 bde:	4505                	li	a0,1
 be0:	d0dff0ef          	jal	8ec <vprintf>
}
 be4:	60e2                	ld	ra,24(sp)
 be6:	6442                	ld	s0,16(sp)
 be8:	6125                	addi	sp,sp,96
 bea:	8082                	ret

0000000000000bec <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 bec:	1141                	addi	sp,sp,-16
 bee:	e422                	sd	s0,8(sp)
 bf0:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 bf2:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 bf6:	00001797          	auipc	a5,0x1
 bfa:	41a7b783          	ld	a5,1050(a5) # 2010 <freep>
 bfe:	a02d                	j	c28 <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 c00:	4618                	lw	a4,8(a2)
 c02:	9f2d                	addw	a4,a4,a1
 c04:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 c08:	6398                	ld	a4,0(a5)
 c0a:	6310                	ld	a2,0(a4)
 c0c:	a83d                	j	c4a <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 c0e:	ff852703          	lw	a4,-8(a0)
 c12:	9f31                	addw	a4,a4,a2
 c14:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 c16:	ff053683          	ld	a3,-16(a0)
 c1a:	a091                	j	c5e <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 c1c:	6398                	ld	a4,0(a5)
 c1e:	00e7e463          	bltu	a5,a4,c26 <free+0x3a>
 c22:	00e6ea63          	bltu	a3,a4,c36 <free+0x4a>
{
 c26:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 c28:	fed7fae3          	bgeu	a5,a3,c1c <free+0x30>
 c2c:	6398                	ld	a4,0(a5)
 c2e:	00e6e463          	bltu	a3,a4,c36 <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 c32:	fee7eae3          	bltu	a5,a4,c26 <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 c36:	ff852583          	lw	a1,-8(a0)
 c3a:	6390                	ld	a2,0(a5)
 c3c:	02059813          	slli	a6,a1,0x20
 c40:	01c85713          	srli	a4,a6,0x1c
 c44:	9736                	add	a4,a4,a3
 c46:	fae60de3          	beq	a2,a4,c00 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 c4a:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 c4e:	4790                	lw	a2,8(a5)
 c50:	02061593          	slli	a1,a2,0x20
 c54:	01c5d713          	srli	a4,a1,0x1c
 c58:	973e                	add	a4,a4,a5
 c5a:	fae68ae3          	beq	a3,a4,c0e <free+0x22>
    p->s.ptr = bp->s.ptr;
 c5e:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 c60:	00001717          	auipc	a4,0x1
 c64:	3af73823          	sd	a5,944(a4) # 2010 <freep>
}
 c68:	6422                	ld	s0,8(sp)
 c6a:	0141                	addi	sp,sp,16
 c6c:	8082                	ret

0000000000000c6e <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 c6e:	7139                	addi	sp,sp,-64
 c70:	fc06                	sd	ra,56(sp)
 c72:	f822                	sd	s0,48(sp)
 c74:	f426                	sd	s1,40(sp)
 c76:	ec4e                	sd	s3,24(sp)
 c78:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 c7a:	02051493          	slli	s1,a0,0x20
 c7e:	9081                	srli	s1,s1,0x20
 c80:	04bd                	addi	s1,s1,15
 c82:	8091                	srli	s1,s1,0x4
 c84:	0014899b          	addiw	s3,s1,1
 c88:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 c8a:	00001517          	auipc	a0,0x1
 c8e:	38653503          	ld	a0,902(a0) # 2010 <freep>
 c92:	c915                	beqz	a0,cc6 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 c94:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 c96:	4798                	lw	a4,8(a5)
 c98:	08977a63          	bgeu	a4,s1,d2c <malloc+0xbe>
 c9c:	f04a                	sd	s2,32(sp)
 c9e:	e852                	sd	s4,16(sp)
 ca0:	e456                	sd	s5,8(sp)
 ca2:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 ca4:	8a4e                	mv	s4,s3
 ca6:	0009871b          	sext.w	a4,s3
 caa:	6685                	lui	a3,0x1
 cac:	00d77363          	bgeu	a4,a3,cb2 <malloc+0x44>
 cb0:	6a05                	lui	s4,0x1
 cb2:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 cb6:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 cba:	00001917          	auipc	s2,0x1
 cbe:	35690913          	addi	s2,s2,854 # 2010 <freep>
  if (p == SBRK_ERROR)
 cc2:	5afd                	li	s5,-1
 cc4:	a081                	j	d04 <malloc+0x96>
 cc6:	f04a                	sd	s2,32(sp)
 cc8:	e852                	sd	s4,16(sp)
 cca:	e456                	sd	s5,8(sp)
 ccc:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 cce:	00011797          	auipc	a5,0x11
 cd2:	79278793          	addi	a5,a5,1938 # 12460 <base>
 cd6:	00001717          	auipc	a4,0x1
 cda:	32f73d23          	sd	a5,826(a4) # 2010 <freep>
 cde:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 ce0:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 ce4:	b7c1                	j	ca4 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 ce6:	6398                	ld	a4,0(a5)
 ce8:	e118                	sd	a4,0(a0)
 cea:	a8a9                	j	d44 <malloc+0xd6>
  hp->s.size = nu;
 cec:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 cf0:	0541                	addi	a0,a0,16
 cf2:	efbff0ef          	jal	bec <free>
  return freep;
 cf6:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 cfa:	c12d                	beqz	a0,d5c <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 cfc:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 cfe:	4798                	lw	a4,8(a5)
 d00:	02977263          	bgeu	a4,s1,d24 <malloc+0xb6>
    if (p == freep)
 d04:	00093703          	ld	a4,0(s2)
 d08:	853e                	mv	a0,a5
 d0a:	fef719e3          	bne	a4,a5,cfc <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 d0e:	8552                	mv	a0,s4
 d10:	a17ff0ef          	jal	726 <sbrk>
  if (p == SBRK_ERROR)
 d14:	fd551ce3          	bne	a0,s5,cec <malloc+0x7e>
        return 0;
 d18:	4501                	li	a0,0
 d1a:	7902                	ld	s2,32(sp)
 d1c:	6a42                	ld	s4,16(sp)
 d1e:	6aa2                	ld	s5,8(sp)
 d20:	6b02                	ld	s6,0(sp)
 d22:	a03d                	j	d50 <malloc+0xe2>
 d24:	7902                	ld	s2,32(sp)
 d26:	6a42                	ld	s4,16(sp)
 d28:	6aa2                	ld	s5,8(sp)
 d2a:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 d2c:	fae48de3          	beq	s1,a4,ce6 <malloc+0x78>
        p->s.size -= nunits;
 d30:	4137073b          	subw	a4,a4,s3
 d34:	c798                	sw	a4,8(a5)
        p += p->s.size;
 d36:	02071693          	slli	a3,a4,0x20
 d3a:	01c6d713          	srli	a4,a3,0x1c
 d3e:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 d40:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 d44:	00001717          	auipc	a4,0x1
 d48:	2ca73623          	sd	a0,716(a4) # 2010 <freep>
      return (void *)(p + 1);
 d4c:	01078513          	addi	a0,a5,16
  }
}
 d50:	70e2                	ld	ra,56(sp)
 d52:	7442                	ld	s0,48(sp)
 d54:	74a2                	ld	s1,40(sp)
 d56:	69e2                	ld	s3,24(sp)
 d58:	6121                	addi	sp,sp,64
 d5a:	8082                	ret
 d5c:	7902                	ld	s2,32(sp)
 d5e:	6a42                	ld	s4,16(sp)
 d60:	6aa2                	ld	s5,8(sp)
 d62:	6b02                	ld	s6,0(sp)
 d64:	b7f5                	j	d50 <malloc+0xe2>
