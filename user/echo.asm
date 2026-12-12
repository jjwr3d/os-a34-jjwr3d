
user/_echo:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:
#include "kernel/stat.h"
#include "user/user.h"

int
main(int argc, char *argv[])
{
   0:	7139                	addi	sp,sp,-64
   2:	fc06                	sd	ra,56(sp)
   4:	f822                	sd	s0,48(sp)
   6:	f426                	sd	s1,40(sp)
   8:	f04a                	sd	s2,32(sp)
   a:	ec4e                	sd	s3,24(sp)
   c:	e852                	sd	s4,16(sp)
   e:	e456                	sd	s5,8(sp)
  10:	0080                	addi	s0,sp,64
  int i;

  for (i = 1; i < argc; i++) {
  12:	4785                	li	a5,1
  14:	06a7d063          	bge	a5,a0,74 <main+0x74>
  18:	00858493          	addi	s1,a1,8
  1c:	3579                	addiw	a0,a0,-2
  1e:	02051793          	slli	a5,a0,0x20
  22:	01d7d513          	srli	a0,a5,0x1d
  26:	00a48a33          	add	s4,s1,a0
  2a:	05c1                	addi	a1,a1,16
  2c:	00a589b3          	add	s3,a1,a0
    write(1, argv[i], strlen(argv[i]));
    if (i + 1 < argc) {
      write(1, " ", 1);
  30:	00001a97          	auipc	s5,0x1
  34:	c60a8a93          	addi	s5,s5,-928 # c90 <malloc+0x100>
  38:	a809                	j	4a <main+0x4a>
  3a:	4605                	li	a2,1
  3c:	85d6                	mv	a1,s5
  3e:	4505                	li	a0,1
  40:	65c000ef          	jal	69c <write>
  for (i = 1; i < argc; i++) {
  44:	04a1                	addi	s1,s1,8
  46:	03348763          	beq	s1,s3,74 <main+0x74>
    write(1, argv[i], strlen(argv[i]));
  4a:	0004b903          	ld	s2,0(s1)
  4e:	854a                	mv	a0,s2
  50:	3f0000ef          	jal	440 <strlen>
  54:	0005061b          	sext.w	a2,a0
  58:	85ca                	mv	a1,s2
  5a:	4505                	li	a0,1
  5c:	640000ef          	jal	69c <write>
    if (i + 1 < argc) {
  60:	fd449de3          	bne	s1,s4,3a <main+0x3a>
    } else {
      write(1, "\n", 1);
  64:	4605                	li	a2,1
  66:	00001597          	auipc	a1,0x1
  6a:	c3258593          	addi	a1,a1,-974 # c98 <malloc+0x108>
  6e:	4505                	li	a0,1
  70:	62c000ef          	jal	69c <write>
    }
  }
  exit(0);
  74:	4501                	li	a0,0
  76:	606000ef          	jal	67c <exit>

000000000000007a <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
  7a:	1141                	addi	sp,sp,-16
  7c:	e422                	sd	s0,8(sp)
  7e:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
  80:	00004797          	auipc	a5,0x4
  84:	0007ac23          	sw	zero,24(a5) # 4098 <threads+0x2088>
  88:	00006797          	auipc	a5,0x6
  8c:	0807ac23          	sw	zero,152(a5) # 6120 <threads+0x4110>
  90:	00008797          	auipc	a5,0x8
  94:	1007ac23          	sw	zero,280(a5) # 81a8 <threads+0x6198>
  98:	0000a797          	auipc	a5,0xa
  9c:	1807ac23          	sw	zero,408(a5) # a230 <threads+0x8220>
  a0:	0000c797          	auipc	a5,0xc
  a4:	2007ac23          	sw	zero,536(a5) # c2b8 <threads+0xa2a8>
  a8:	0000e797          	auipc	a5,0xe
  ac:	2807ac23          	sw	zero,664(a5) # e340 <threads+0xc330>
  b0:	00010797          	auipc	a5,0x10
  b4:	3007ac23          	sw	zero,792(a5) # 103c8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
  b8:	4785                	li	a5,1
  ba:	00002717          	auipc	a4,0x2
  be:	f4f72b23          	sw	a5,-170(a4) # 2010 <threads>
  current_tid = 0;
  c2:	00002797          	auipc	a5,0x2
  c6:	f207af23          	sw	zero,-194(a5) # 2000 <current_tid>
}
  ca:	6422                	ld	s0,8(sp)
  cc:	0141                	addi	sp,sp,16
  ce:	8082                	ret

00000000000000d0 <thread_self>:

int
thread_self(void)
{
  d0:	1141                	addi	sp,sp,-16
  d2:	e422                	sd	s0,8(sp)
  d4:	0800                	addi	s0,sp,16
  return current_tid;
}
  d6:	00002517          	auipc	a0,0x2
  da:	f2a52503          	lw	a0,-214(a0) # 2000 <current_tid>
  de:	6422                	ld	s0,8(sp)
  e0:	0141                	addi	sp,sp,16
  e2:	8082                	ret

00000000000000e4 <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
  e4:	7139                	addi	sp,sp,-64
  e6:	fc06                	sd	ra,56(sp)
  e8:	f822                	sd	s0,48(sp)
  ea:	f426                	sd	s1,40(sp)
  ec:	f04a                	sd	s2,32(sp)
  ee:	ec4e                	sd	s3,24(sp)
  f0:	e852                	sd	s4,16(sp)
  f2:	e456                	sd	s5,8(sp)
  f4:	e05a                	sd	s6,0(sp)
  f6:	0080                	addi	s0,sp,64
  f8:	8aaa                	mv	s5,a0
  fa:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
  fc:	00004797          	auipc	a5,0x4
 100:	f9c78793          	addi	a5,a5,-100 # 4098 <threads+0x2088>
 104:	4485                	li	s1,1
 106:	6689                	lui	a3,0x2
 108:	08868693          	addi	a3,a3,136 # 2088 <threads+0x78>
 10c:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
 10e:	4398                	lw	a4,0(a5)
 110:	c719                	beqz	a4,11e <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
 112:	2485                	addiw	s1,s1,1
 114:	97b6                	add	a5,a5,a3
 116:	fec49ce3          	bne	s1,a2,10e <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 11a:	54fd                	li	s1,-1
 11c:	a0b9                	j	16a <thread_create+0x86>
  if (tid < 0) {
 11e:	0604c163          	bltz	s1,180 <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 122:	6989                	lui	s3,0x2
 124:	08898993          	addi	s3,s3,136 # 2088 <threads+0x78>
 128:	03348933          	mul	s2,s1,s3
 12c:	00890513          	addi	a0,s2,8
 130:	00002a17          	auipc	s4,0x2
 134:	ee0a0a13          	addi	s4,s4,-288 # 2010 <threads>
 138:	07000613          	li	a2,112
 13c:	4581                	li	a1,0
 13e:	9552                	add	a0,a0,s4
 140:	32a000ef          	jal	46a <memset>
  t->fn = fn;
 144:	012a07b3          	add	a5,s4,s2
 148:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 14c:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 150:	994e                	add	s2,s2,s3
 152:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 154:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 158:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 15c:	00000717          	auipc	a4,0x0
 160:	12070713          	addi	a4,a4,288 # 27c <thread_entry>
 164:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 166:	4709                	li	a4,2
 168:	c398                	sw	a4,0(a5)

  return tid;
}
 16a:	8526                	mv	a0,s1
 16c:	70e2                	ld	ra,56(sp)
 16e:	7442                	ld	s0,48(sp)
 170:	74a2                	ld	s1,40(sp)
 172:	7902                	ld	s2,32(sp)
 174:	69e2                	ld	s3,24(sp)
 176:	6a42                	ld	s4,16(sp)
 178:	6aa2                	ld	s5,8(sp)
 17a:	6b02                	ld	s6,0(sp)
 17c:	6121                	addi	sp,sp,64
 17e:	8082                	ret
    return -1;
 180:	54fd                	li	s1,-1
 182:	b7e5                	j	16a <thread_create+0x86>

0000000000000184 <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 184:	00002817          	auipc	a6,0x2
 188:	e7c82803          	lw	a6,-388(a6) # 2000 <current_tid>
 18c:	0018071b          	addiw	a4,a6,1
 190:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 194:	00002897          	auipc	a7,0x2
 198:	e7c88893          	addi	a7,a7,-388 # 2010 <threads>
 19c:	6609                	lui	a2,0x2
 19e:	08860613          	addi	a2,a2,136 # 2088 <threads+0x78>
 1a2:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 1a4:	41f7569b          	sraiw	a3,a4,0x1f
 1a8:	01d6d69b          	srliw	a3,a3,0x1d
 1ac:	00e687bb          	addw	a5,a3,a4
 1b0:	8b9d                	andi	a5,a5,7
 1b2:	9f95                	subw	a5,a5,a3
 1b4:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 1b8:	02c586b3          	mul	a3,a1,a2
 1bc:	96c6                	add	a3,a3,a7
 1be:	4294                	lw	a3,0(a3)
 1c0:	00a68663          	beq	a3,a0,1cc <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 1c4:	2705                	addiw	a4,a4,1
 1c6:	fc671fe3          	bne	a4,t1,1a4 <thread_yield+0x20>
 1ca:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 1cc:	0605ce63          	bltz	a1,248 <thread_yield+0xc4>
{
 1d0:	1141                	addi	sp,sp,-16
 1d2:	e406                	sd	ra,8(sp)
 1d4:	e022                	sd	s0,0(sp)
 1d6:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 1d8:	6709                	lui	a4,0x2
 1da:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 1de:	02e80733          	mul	a4,a6,a4
 1e2:	00002697          	auipc	a3,0x2
 1e6:	e2e68693          	addi	a3,a3,-466 # 2010 <threads>
 1ea:	9736                	add	a4,a4,a3
 1ec:	4314                	lw	a3,0(a4)
 1ee:	4705                	li	a4,1
 1f0:	02e68f63          	beq	a3,a4,22e <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 1f4:	00002517          	auipc	a0,0x2
 1f8:	e1c50513          	addi	a0,a0,-484 # 2010 <threads>
 1fc:	6709                	lui	a4,0x2
 1fe:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 202:	02e585b3          	mul	a1,a1,a4
 206:	00b506b3          	add	a3,a0,a1
 20a:	4605                	li	a2,1
 20c:	c290                	sw	a2,0(a3)
  current_tid = next;
 20e:	00002697          	auipc	a3,0x2
 212:	def6a923          	sw	a5,-526(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 216:	05a1                	addi	a1,a1,8
 218:	02e80833          	mul	a6,a6,a4
 21c:	0821                	addi	a6,a6,8
 21e:	95aa                	add	a1,a1,a0
 220:	9542                	add	a0,a0,a6
 222:	15c000ef          	jal	37e <thread_switch>
}
 226:	60a2                	ld	ra,8(sp)
 228:	6402                	ld	s0,0(sp)
 22a:	0141                	addi	sp,sp,16
 22c:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 22e:	6709                	lui	a4,0x2
 230:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 234:	02e80733          	mul	a4,a6,a4
 238:	00002697          	auipc	a3,0x2
 23c:	dd868693          	addi	a3,a3,-552 # 2010 <threads>
 240:	9736                	add	a4,a4,a3
 242:	4689                	li	a3,2
 244:	c314                	sw	a3,0(a4)
 246:	b77d                	j	1f4 <thread_yield+0x70>
 248:	8082                	ret

000000000000024a <thread_exit>:

void
thread_exit(void)
{
 24a:	1141                	addi	sp,sp,-16
 24c:	e406                	sd	ra,8(sp)
 24e:	e022                	sd	s0,0(sp)
 250:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 252:	00002717          	auipc	a4,0x2
 256:	dae72703          	lw	a4,-594(a4) # 2000 <current_tid>
 25a:	6789                	lui	a5,0x2
 25c:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 260:	02f70733          	mul	a4,a4,a5
 264:	00002797          	auipc	a5,0x2
 268:	dac78793          	addi	a5,a5,-596 # 2010 <threads>
 26c:	97ba                	add	a5,a5,a4
 26e:	470d                	li	a4,3
 270:	c398                	sw	a4,0(a5)
  thread_yield();
 272:	f13ff0ef          	jal	184 <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 276:	4501                	li	a0,0
 278:	404000ef          	jal	67c <exit>

000000000000027c <thread_entry>:
{
 27c:	1141                	addi	sp,sp,-16
 27e:	e406                	sd	ra,8(sp)
 280:	e022                	sd	s0,0(sp)
 282:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 284:	00002717          	auipc	a4,0x2
 288:	d7c72703          	lw	a4,-644(a4) # 2000 <current_tid>
  t->fn(t->arg);
 28c:	6789                	lui	a5,0x2
 28e:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 292:	02f70733          	mul	a4,a4,a5
 296:	00002797          	auipc	a5,0x2
 29a:	d7a78793          	addi	a5,a5,-646 # 2010 <threads>
 29e:	97ba                	add	a5,a5,a4
 2a0:	7fb8                	ld	a4,120(a5)
 2a2:	63c8                	ld	a0,128(a5)
 2a4:	9702                	jalr	a4
  thread_exit();
 2a6:	fa5ff0ef          	jal	24a <thread_exit>

00000000000002aa <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 2aa:	479d                	li	a5,7
 2ac:	08a7e363          	bltu	a5,a0,332 <thread_join+0x88>
{
 2b0:	7179                	addi	sp,sp,-48
 2b2:	f406                	sd	ra,40(sp)
 2b4:	f022                	sd	s0,32(sp)
 2b6:	e44e                	sd	s3,8(sp)
 2b8:	1800                	addi	s0,sp,48
 2ba:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 2bc:	00002797          	auipc	a5,0x2
 2c0:	d447a783          	lw	a5,-700(a5) # 2000 <current_tid>
 2c4:	06a78963          	beq	a5,a0,336 <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 2c8:	6789                	lui	a5,0x2
 2ca:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 2ce:	02f507b3          	mul	a5,a0,a5
 2d2:	00002717          	auipc	a4,0x2
 2d6:	d3e70713          	addi	a4,a4,-706 # 2010 <threads>
 2da:	97ba                	add	a5,a5,a4
 2dc:	439c                	lw	a5,0(a5)
 2de:	cfb1                	beqz	a5,33a <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 2e0:	470d                	li	a4,3
 2e2:	02e78663          	beq	a5,a4,30e <thread_join+0x64>
 2e6:	ec26                	sd	s1,24(sp)
 2e8:	e84a                	sd	s2,16(sp)
 2ea:	6789                	lui	a5,0x2
 2ec:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 2f0:	02f507b3          	mul	a5,a0,a5
 2f4:	00002497          	auipc	s1,0x2
 2f8:	d1c48493          	addi	s1,s1,-740 # 2010 <threads>
 2fc:	94be                	add	s1,s1,a5
 2fe:	490d                	li	s2,3
    thread_yield();
 300:	e85ff0ef          	jal	184 <thread_yield>
  while (threads[tid].state != T_EXITED) {
 304:	409c                	lw	a5,0(s1)
 306:	ff279de3          	bne	a5,s2,300 <thread_join+0x56>
 30a:	64e2                	ld	s1,24(sp)
 30c:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 30e:	6789                	lui	a5,0x2
 310:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 314:	02f989b3          	mul	s3,s3,a5
 318:	00002797          	auipc	a5,0x2
 31c:	cf878793          	addi	a5,a5,-776 # 2010 <threads>
 320:	97ce                	add	a5,a5,s3
 322:	0007a023          	sw	zero,0(a5)
  return 0;
 326:	4501                	li	a0,0
}
 328:	70a2                	ld	ra,40(sp)
 32a:	7402                	ld	s0,32(sp)
 32c:	69a2                	ld	s3,8(sp)
 32e:	6145                	addi	sp,sp,48
 330:	8082                	ret
    return -1;
 332:	557d                	li	a0,-1
}
 334:	8082                	ret
    return -1;
 336:	557d                	li	a0,-1
 338:	bfc5                	j	328 <thread_join+0x7e>
    return -1;
 33a:	557d                	li	a0,-1
 33c:	b7f5                	j	328 <thread_join+0x7e>

000000000000033e <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 33e:	1101                	addi	sp,sp,-32
 340:	ec06                	sd	ra,24(sp)
 342:	e822                	sd	s0,16(sp)
 344:	e426                	sd	s1,8(sp)
 346:	e04a                	sd	s2,0(sp)
 348:	1000                	addi	s0,sp,32
 34a:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 34c:	4905                	li	s2,1
 34e:	a019                	j	354 <mutex_lock+0x16>
    thread_yield();
 350:	e35ff0ef          	jal	184 <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 354:	87ca                	mv	a5,s2
 356:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 35a:	2781                	sext.w	a5,a5
 35c:	fbf5                	bnez	a5,350 <mutex_lock+0x12>
  }
}
 35e:	60e2                	ld	ra,24(sp)
 360:	6442                	ld	s0,16(sp)
 362:	64a2                	ld	s1,8(sp)
 364:	6902                	ld	s2,0(sp)
 366:	6105                	addi	sp,sp,32
 368:	8082                	ret

000000000000036a <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 36a:	1141                	addi	sp,sp,-16
 36c:	e422                	sd	s0,8(sp)
 36e:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 370:	0310000f          	fence	rw,w
 374:	00052023          	sw	zero,0(a0)
}
 378:	6422                	ld	s0,8(sp)
 37a:	0141                	addi	sp,sp,16
 37c:	8082                	ret

000000000000037e <thread_switch>:
 37e:	00153023          	sd	ra,0(a0)
 382:	00253423          	sd	sp,8(a0)
 386:	e900                	sd	s0,16(a0)
 388:	ed04                	sd	s1,24(a0)
 38a:	03253023          	sd	s2,32(a0)
 38e:	03353423          	sd	s3,40(a0)
 392:	03453823          	sd	s4,48(a0)
 396:	03553c23          	sd	s5,56(a0)
 39a:	05653023          	sd	s6,64(a0)
 39e:	05753423          	sd	s7,72(a0)
 3a2:	05853823          	sd	s8,80(a0)
 3a6:	05953c23          	sd	s9,88(a0)
 3aa:	07a53023          	sd	s10,96(a0)
 3ae:	07b53423          	sd	s11,104(a0)
 3b2:	0005b083          	ld	ra,0(a1)
 3b6:	0085b103          	ld	sp,8(a1)
 3ba:	6980                	ld	s0,16(a1)
 3bc:	6d84                	ld	s1,24(a1)
 3be:	0205b903          	ld	s2,32(a1)
 3c2:	0285b983          	ld	s3,40(a1)
 3c6:	0305ba03          	ld	s4,48(a1)
 3ca:	0385ba83          	ld	s5,56(a1)
 3ce:	0405bb03          	ld	s6,64(a1)
 3d2:	0485bb83          	ld	s7,72(a1)
 3d6:	0505bc03          	ld	s8,80(a1)
 3da:	0585bc83          	ld	s9,88(a1)
 3de:	0605bd03          	ld	s10,96(a1)
 3e2:	0685bd83          	ld	s11,104(a1)
 3e6:	8082                	ret

00000000000003e8 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 3e8:	1141                	addi	sp,sp,-16
 3ea:	e406                	sd	ra,8(sp)
 3ec:	e022                	sd	s0,0(sp)
 3ee:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 3f0:	c11ff0ef          	jal	0 <main>
  exit(r);
 3f4:	288000ef          	jal	67c <exit>

00000000000003f8 <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 3f8:	1141                	addi	sp,sp,-16
 3fa:	e422                	sd	s0,8(sp)
 3fc:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 3fe:	87aa                	mv	a5,a0
 400:	0585                	addi	a1,a1,1
 402:	0785                	addi	a5,a5,1
 404:	fff5c703          	lbu	a4,-1(a1)
 408:	fee78fa3          	sb	a4,-1(a5)
 40c:	fb75                	bnez	a4,400 <strcpy+0x8>
    ;
  return os;
}
 40e:	6422                	ld	s0,8(sp)
 410:	0141                	addi	sp,sp,16
 412:	8082                	ret

0000000000000414 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 414:	1141                	addi	sp,sp,-16
 416:	e422                	sd	s0,8(sp)
 418:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 41a:	00054783          	lbu	a5,0(a0)
 41e:	cb91                	beqz	a5,432 <strcmp+0x1e>
 420:	0005c703          	lbu	a4,0(a1)
 424:	00f71763          	bne	a4,a5,432 <strcmp+0x1e>
    p++, q++;
 428:	0505                	addi	a0,a0,1
 42a:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 42c:	00054783          	lbu	a5,0(a0)
 430:	fbe5                	bnez	a5,420 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 432:	0005c503          	lbu	a0,0(a1)
}
 436:	40a7853b          	subw	a0,a5,a0
 43a:	6422                	ld	s0,8(sp)
 43c:	0141                	addi	sp,sp,16
 43e:	8082                	ret

0000000000000440 <strlen>:

uint
strlen(const char *s)
{
 440:	1141                	addi	sp,sp,-16
 442:	e422                	sd	s0,8(sp)
 444:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 446:	00054783          	lbu	a5,0(a0)
 44a:	cf91                	beqz	a5,466 <strlen+0x26>
 44c:	0505                	addi	a0,a0,1
 44e:	87aa                	mv	a5,a0
 450:	86be                	mv	a3,a5
 452:	0785                	addi	a5,a5,1
 454:	fff7c703          	lbu	a4,-1(a5)
 458:	ff65                	bnez	a4,450 <strlen+0x10>
 45a:	40a6853b          	subw	a0,a3,a0
 45e:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 460:	6422                	ld	s0,8(sp)
 462:	0141                	addi	sp,sp,16
 464:	8082                	ret
  for (n = 0; s[n]; n++)
 466:	4501                	li	a0,0
 468:	bfe5                	j	460 <strlen+0x20>

000000000000046a <memset>:

void *
memset(void *dst, int c, uint n)
{
 46a:	1141                	addi	sp,sp,-16
 46c:	e422                	sd	s0,8(sp)
 46e:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 470:	ca19                	beqz	a2,486 <memset+0x1c>
 472:	87aa                	mv	a5,a0
 474:	1602                	slli	a2,a2,0x20
 476:	9201                	srli	a2,a2,0x20
 478:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 47c:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 480:	0785                	addi	a5,a5,1
 482:	fee79de3          	bne	a5,a4,47c <memset+0x12>
  }
  return dst;
}
 486:	6422                	ld	s0,8(sp)
 488:	0141                	addi	sp,sp,16
 48a:	8082                	ret

000000000000048c <strchr>:

char *
strchr(const char *s, char c)
{
 48c:	1141                	addi	sp,sp,-16
 48e:	e422                	sd	s0,8(sp)
 490:	0800                	addi	s0,sp,16
  for (; *s; s++)
 492:	00054783          	lbu	a5,0(a0)
 496:	cb99                	beqz	a5,4ac <strchr+0x20>
    if (*s == c)
 498:	00f58763          	beq	a1,a5,4a6 <strchr+0x1a>
  for (; *s; s++)
 49c:	0505                	addi	a0,a0,1
 49e:	00054783          	lbu	a5,0(a0)
 4a2:	fbfd                	bnez	a5,498 <strchr+0xc>
      return (char *)s;
  return 0;
 4a4:	4501                	li	a0,0
}
 4a6:	6422                	ld	s0,8(sp)
 4a8:	0141                	addi	sp,sp,16
 4aa:	8082                	ret
  return 0;
 4ac:	4501                	li	a0,0
 4ae:	bfe5                	j	4a6 <strchr+0x1a>

00000000000004b0 <gets>:

char *
gets(char *buf, int max)
{
 4b0:	711d                	addi	sp,sp,-96
 4b2:	ec86                	sd	ra,88(sp)
 4b4:	e8a2                	sd	s0,80(sp)
 4b6:	e4a6                	sd	s1,72(sp)
 4b8:	e0ca                	sd	s2,64(sp)
 4ba:	fc4e                	sd	s3,56(sp)
 4bc:	f852                	sd	s4,48(sp)
 4be:	f456                	sd	s5,40(sp)
 4c0:	f05a                	sd	s6,32(sp)
 4c2:	ec5e                	sd	s7,24(sp)
 4c4:	1080                	addi	s0,sp,96
 4c6:	8baa                	mv	s7,a0
 4c8:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 4ca:	892a                	mv	s2,a0
 4cc:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 4ce:	4aa9                	li	s5,10
 4d0:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 4d2:	89a6                	mv	s3,s1
 4d4:	2485                	addiw	s1,s1,1
 4d6:	0344d663          	bge	s1,s4,502 <gets+0x52>
    cc = read(0, &c, 1);
 4da:	4605                	li	a2,1
 4dc:	faf40593          	addi	a1,s0,-81
 4e0:	4501                	li	a0,0
 4e2:	1b2000ef          	jal	694 <read>
    if (cc < 1)
 4e6:	00a05e63          	blez	a0,502 <gets+0x52>
    buf[i++] = c;
 4ea:	faf44783          	lbu	a5,-81(s0)
 4ee:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 4f2:	01578763          	beq	a5,s5,500 <gets+0x50>
 4f6:	0905                	addi	s2,s2,1
 4f8:	fd679de3          	bne	a5,s6,4d2 <gets+0x22>
    buf[i++] = c;
 4fc:	89a6                	mv	s3,s1
 4fe:	a011                	j	502 <gets+0x52>
 500:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 502:	99de                	add	s3,s3,s7
 504:	00098023          	sb	zero,0(s3)
  return buf;
}
 508:	855e                	mv	a0,s7
 50a:	60e6                	ld	ra,88(sp)
 50c:	6446                	ld	s0,80(sp)
 50e:	64a6                	ld	s1,72(sp)
 510:	6906                	ld	s2,64(sp)
 512:	79e2                	ld	s3,56(sp)
 514:	7a42                	ld	s4,48(sp)
 516:	7aa2                	ld	s5,40(sp)
 518:	7b02                	ld	s6,32(sp)
 51a:	6be2                	ld	s7,24(sp)
 51c:	6125                	addi	sp,sp,96
 51e:	8082                	ret

0000000000000520 <stat>:

int
stat(const char *n, struct stat *st)
{
 520:	1101                	addi	sp,sp,-32
 522:	ec06                	sd	ra,24(sp)
 524:	e822                	sd	s0,16(sp)
 526:	e04a                	sd	s2,0(sp)
 528:	1000                	addi	s0,sp,32
 52a:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 52c:	4581                	li	a1,0
 52e:	18e000ef          	jal	6bc <open>
  if (fd < 0)
 532:	02054263          	bltz	a0,556 <stat+0x36>
 536:	e426                	sd	s1,8(sp)
 538:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 53a:	85ca                	mv	a1,s2
 53c:	198000ef          	jal	6d4 <fstat>
 540:	892a                	mv	s2,a0
  close(fd);
 542:	8526                	mv	a0,s1
 544:	160000ef          	jal	6a4 <close>
  return r;
 548:	64a2                	ld	s1,8(sp)
}
 54a:	854a                	mv	a0,s2
 54c:	60e2                	ld	ra,24(sp)
 54e:	6442                	ld	s0,16(sp)
 550:	6902                	ld	s2,0(sp)
 552:	6105                	addi	sp,sp,32
 554:	8082                	ret
    return -1;
 556:	597d                	li	s2,-1
 558:	bfcd                	j	54a <stat+0x2a>

000000000000055a <atoi>:

int
atoi(const char *s)
{
 55a:	1141                	addi	sp,sp,-16
 55c:	e422                	sd	s0,8(sp)
 55e:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 560:	00054683          	lbu	a3,0(a0)
 564:	fd06879b          	addiw	a5,a3,-48
 568:	0ff7f793          	zext.b	a5,a5
 56c:	4625                	li	a2,9
 56e:	02f66863          	bltu	a2,a5,59e <atoi+0x44>
 572:	872a                	mv	a4,a0
  n = 0;
 574:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 576:	0705                	addi	a4,a4,1
 578:	0025179b          	slliw	a5,a0,0x2
 57c:	9fa9                	addw	a5,a5,a0
 57e:	0017979b          	slliw	a5,a5,0x1
 582:	9fb5                	addw	a5,a5,a3
 584:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 588:	00074683          	lbu	a3,0(a4)
 58c:	fd06879b          	addiw	a5,a3,-48
 590:	0ff7f793          	zext.b	a5,a5
 594:	fef671e3          	bgeu	a2,a5,576 <atoi+0x1c>
  return n;
}
 598:	6422                	ld	s0,8(sp)
 59a:	0141                	addi	sp,sp,16
 59c:	8082                	ret
  n = 0;
 59e:	4501                	li	a0,0
 5a0:	bfe5                	j	598 <atoi+0x3e>

00000000000005a2 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 5a2:	1141                	addi	sp,sp,-16
 5a4:	e422                	sd	s0,8(sp)
 5a6:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 5a8:	02b57463          	bgeu	a0,a1,5d0 <memmove+0x2e>
    while (n-- > 0)
 5ac:	00c05f63          	blez	a2,5ca <memmove+0x28>
 5b0:	1602                	slli	a2,a2,0x20
 5b2:	9201                	srli	a2,a2,0x20
 5b4:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 5b8:	872a                	mv	a4,a0
      *dst++ = *src++;
 5ba:	0585                	addi	a1,a1,1
 5bc:	0705                	addi	a4,a4,1
 5be:	fff5c683          	lbu	a3,-1(a1)
 5c2:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 5c6:	fef71ae3          	bne	a4,a5,5ba <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 5ca:	6422                	ld	s0,8(sp)
 5cc:	0141                	addi	sp,sp,16
 5ce:	8082                	ret
    dst += n;
 5d0:	00c50733          	add	a4,a0,a2
    src += n;
 5d4:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 5d6:	fec05ae3          	blez	a2,5ca <memmove+0x28>
 5da:	fff6079b          	addiw	a5,a2,-1
 5de:	1782                	slli	a5,a5,0x20
 5e0:	9381                	srli	a5,a5,0x20
 5e2:	fff7c793          	not	a5,a5
 5e6:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 5e8:	15fd                	addi	a1,a1,-1
 5ea:	177d                	addi	a4,a4,-1
 5ec:	0005c683          	lbu	a3,0(a1)
 5f0:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 5f4:	fee79ae3          	bne	a5,a4,5e8 <memmove+0x46>
 5f8:	bfc9                	j	5ca <memmove+0x28>

00000000000005fa <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 5fa:	1141                	addi	sp,sp,-16
 5fc:	e422                	sd	s0,8(sp)
 5fe:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 600:	ca05                	beqz	a2,630 <memcmp+0x36>
 602:	fff6069b          	addiw	a3,a2,-1
 606:	1682                	slli	a3,a3,0x20
 608:	9281                	srli	a3,a3,0x20
 60a:	0685                	addi	a3,a3,1
 60c:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 60e:	00054783          	lbu	a5,0(a0)
 612:	0005c703          	lbu	a4,0(a1)
 616:	00e79863          	bne	a5,a4,626 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 61a:	0505                	addi	a0,a0,1
    p2++;
 61c:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 61e:	fed518e3          	bne	a0,a3,60e <memcmp+0x14>
  }
  return 0;
 622:	4501                	li	a0,0
 624:	a019                	j	62a <memcmp+0x30>
      return *p1 - *p2;
 626:	40e7853b          	subw	a0,a5,a4
}
 62a:	6422                	ld	s0,8(sp)
 62c:	0141                	addi	sp,sp,16
 62e:	8082                	ret
  return 0;
 630:	4501                	li	a0,0
 632:	bfe5                	j	62a <memcmp+0x30>

0000000000000634 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 634:	1141                	addi	sp,sp,-16
 636:	e406                	sd	ra,8(sp)
 638:	e022                	sd	s0,0(sp)
 63a:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 63c:	f67ff0ef          	jal	5a2 <memmove>
}
 640:	60a2                	ld	ra,8(sp)
 642:	6402                	ld	s0,0(sp)
 644:	0141                	addi	sp,sp,16
 646:	8082                	ret

0000000000000648 <sbrk>:

char *
sbrk(int n)
{
 648:	1141                	addi	sp,sp,-16
 64a:	e406                	sd	ra,8(sp)
 64c:	e022                	sd	s0,0(sp)
 64e:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 650:	4585                	li	a1,1
 652:	0b2000ef          	jal	704 <sys_sbrk>
}
 656:	60a2                	ld	ra,8(sp)
 658:	6402                	ld	s0,0(sp)
 65a:	0141                	addi	sp,sp,16
 65c:	8082                	ret

000000000000065e <sbrklazy>:

char *
sbrklazy(int n)
{
 65e:	1141                	addi	sp,sp,-16
 660:	e406                	sd	ra,8(sp)
 662:	e022                	sd	s0,0(sp)
 664:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 666:	4589                	li	a1,2
 668:	09c000ef          	jal	704 <sys_sbrk>
}
 66c:	60a2                	ld	ra,8(sp)
 66e:	6402                	ld	s0,0(sp)
 670:	0141                	addi	sp,sp,16
 672:	8082                	ret

0000000000000674 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 674:	4885                	li	a7,1
 ecall
 676:	00000073          	ecall
 ret
 67a:	8082                	ret

000000000000067c <exit>:
.global exit
exit:
 li a7, SYS_exit
 67c:	4889                	li	a7,2
 ecall
 67e:	00000073          	ecall
 ret
 682:	8082                	ret

0000000000000684 <wait>:
.global wait
wait:
 li a7, SYS_wait
 684:	488d                	li	a7,3
 ecall
 686:	00000073          	ecall
 ret
 68a:	8082                	ret

000000000000068c <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 68c:	4891                	li	a7,4
 ecall
 68e:	00000073          	ecall
 ret
 692:	8082                	ret

0000000000000694 <read>:
.global read
read:
 li a7, SYS_read
 694:	4895                	li	a7,5
 ecall
 696:	00000073          	ecall
 ret
 69a:	8082                	ret

000000000000069c <write>:
.global write
write:
 li a7, SYS_write
 69c:	48c1                	li	a7,16
 ecall
 69e:	00000073          	ecall
 ret
 6a2:	8082                	ret

00000000000006a4 <close>:
.global close
close:
 li a7, SYS_close
 6a4:	48d5                	li	a7,21
 ecall
 6a6:	00000073          	ecall
 ret
 6aa:	8082                	ret

00000000000006ac <kill>:
.global kill
kill:
 li a7, SYS_kill
 6ac:	4899                	li	a7,6
 ecall
 6ae:	00000073          	ecall
 ret
 6b2:	8082                	ret

00000000000006b4 <exec>:
.global exec
exec:
 li a7, SYS_exec
 6b4:	489d                	li	a7,7
 ecall
 6b6:	00000073          	ecall
 ret
 6ba:	8082                	ret

00000000000006bc <open>:
.global open
open:
 li a7, SYS_open
 6bc:	48bd                	li	a7,15
 ecall
 6be:	00000073          	ecall
 ret
 6c2:	8082                	ret

00000000000006c4 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 6c4:	48c5                	li	a7,17
 ecall
 6c6:	00000073          	ecall
 ret
 6ca:	8082                	ret

00000000000006cc <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 6cc:	48c9                	li	a7,18
 ecall
 6ce:	00000073          	ecall
 ret
 6d2:	8082                	ret

00000000000006d4 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 6d4:	48a1                	li	a7,8
 ecall
 6d6:	00000073          	ecall
 ret
 6da:	8082                	ret

00000000000006dc <link>:
.global link
link:
 li a7, SYS_link
 6dc:	48cd                	li	a7,19
 ecall
 6de:	00000073          	ecall
 ret
 6e2:	8082                	ret

00000000000006e4 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 6e4:	48d1                	li	a7,20
 ecall
 6e6:	00000073          	ecall
 ret
 6ea:	8082                	ret

00000000000006ec <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 6ec:	48a5                	li	a7,9
 ecall
 6ee:	00000073          	ecall
 ret
 6f2:	8082                	ret

00000000000006f4 <dup>:
.global dup
dup:
 li a7, SYS_dup
 6f4:	48a9                	li	a7,10
 ecall
 6f6:	00000073          	ecall
 ret
 6fa:	8082                	ret

00000000000006fc <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 6fc:	48ad                	li	a7,11
 ecall
 6fe:	00000073          	ecall
 ret
 702:	8082                	ret

0000000000000704 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 704:	48b1                	li	a7,12
 ecall
 706:	00000073          	ecall
 ret
 70a:	8082                	ret

000000000000070c <pause>:
.global pause
pause:
 li a7, SYS_pause
 70c:	48b5                	li	a7,13
 ecall
 70e:	00000073          	ecall
 ret
 712:	8082                	ret

0000000000000714 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 714:	48b9                	li	a7,14
 ecall
 716:	00000073          	ecall
 ret
 71a:	8082                	ret

000000000000071c <sync>:
.global sync
sync:
 li a7, SYS_sync
 71c:	48d9                	li	a7,22
 ecall
 71e:	00000073          	ecall
 ret
 722:	8082                	ret

0000000000000724 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 724:	48e5                	li	a7,25
 ecall
 726:	00000073          	ecall
 ret
 72a:	8082                	ret

000000000000072c <trace>:
.global trace
trace:
 li a7, SYS_trace
 72c:	48f1                	li	a7,28
 ecall
 72e:	00000073          	ecall
 ret
 732:	8082                	ret

0000000000000734 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 734:	48e9                	li	a7,26
 ecall
 736:	00000073          	ecall
 ret
 73a:	8082                	ret

000000000000073c <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 73c:	48ed                	li	a7,27
 ecall
 73e:	00000073          	ecall
 ret
 742:	8082                	ret

0000000000000744 <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 744:	48dd                	li	a7,23
 ecall
 746:	00000073          	ecall
 ret
 74a:	8082                	ret

000000000000074c <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 74c:	48e1                	li	a7,24
 ecall
 74e:	00000073          	ecall
 ret
 752:	8082                	ret

0000000000000754 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 754:	1101                	addi	sp,sp,-32
 756:	ec06                	sd	ra,24(sp)
 758:	e822                	sd	s0,16(sp)
 75a:	1000                	addi	s0,sp,32
 75c:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 760:	4605                	li	a2,1
 762:	fef40593          	addi	a1,s0,-17
 766:	f37ff0ef          	jal	69c <write>
}
 76a:	60e2                	ld	ra,24(sp)
 76c:	6442                	ld	s0,16(sp)
 76e:	6105                	addi	sp,sp,32
 770:	8082                	ret

0000000000000772 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 772:	715d                	addi	sp,sp,-80
 774:	e486                	sd	ra,72(sp)
 776:	e0a2                	sd	s0,64(sp)
 778:	f84a                	sd	s2,48(sp)
 77a:	0880                	addi	s0,sp,80
 77c:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 77e:	c299                	beqz	a3,784 <printint+0x12>
 780:	0805c363          	bltz	a1,806 <printint+0x94>
  neg = 0;
 784:	4881                	li	a7,0
 786:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 78a:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 78c:	00000517          	auipc	a0,0x0
 790:	51c50513          	addi	a0,a0,1308 # ca8 <digits>
 794:	883e                	mv	a6,a5
 796:	2785                	addiw	a5,a5,1
 798:	02c5f733          	remu	a4,a1,a2
 79c:	972a                	add	a4,a4,a0
 79e:	00074703          	lbu	a4,0(a4)
 7a2:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 7a6:	872e                	mv	a4,a1
 7a8:	02c5d5b3          	divu	a1,a1,a2
 7ac:	0685                	addi	a3,a3,1
 7ae:	fec773e3          	bgeu	a4,a2,794 <printint+0x22>
  if (neg)
 7b2:	00088b63          	beqz	a7,7c8 <printint+0x56>
    buf[i++] = '-';
 7b6:	fd078793          	addi	a5,a5,-48
 7ba:	97a2                	add	a5,a5,s0
 7bc:	02d00713          	li	a4,45
 7c0:	fee78423          	sb	a4,-24(a5)
 7c4:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 7c8:	02f05a63          	blez	a5,7fc <printint+0x8a>
 7cc:	fc26                	sd	s1,56(sp)
 7ce:	f44e                	sd	s3,40(sp)
 7d0:	fb840713          	addi	a4,s0,-72
 7d4:	00f704b3          	add	s1,a4,a5
 7d8:	fff70993          	addi	s3,a4,-1
 7dc:	99be                	add	s3,s3,a5
 7de:	37fd                	addiw	a5,a5,-1
 7e0:	1782                	slli	a5,a5,0x20
 7e2:	9381                	srli	a5,a5,0x20
 7e4:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 7e8:	fff4c583          	lbu	a1,-1(s1)
 7ec:	854a                	mv	a0,s2
 7ee:	f67ff0ef          	jal	754 <putc>
  while (--i >= 0)
 7f2:	14fd                	addi	s1,s1,-1
 7f4:	ff349ae3          	bne	s1,s3,7e8 <printint+0x76>
 7f8:	74e2                	ld	s1,56(sp)
 7fa:	79a2                	ld	s3,40(sp)
}
 7fc:	60a6                	ld	ra,72(sp)
 7fe:	6406                	ld	s0,64(sp)
 800:	7942                	ld	s2,48(sp)
 802:	6161                	addi	sp,sp,80
 804:	8082                	ret
    x = -xx;
 806:	40b005b3          	neg	a1,a1
    neg = 1;
 80a:	4885                	li	a7,1
    x = -xx;
 80c:	bfad                	j	786 <printint+0x14>

000000000000080e <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 80e:	711d                	addi	sp,sp,-96
 810:	ec86                	sd	ra,88(sp)
 812:	e8a2                	sd	s0,80(sp)
 814:	e0ca                	sd	s2,64(sp)
 816:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 818:	0005c903          	lbu	s2,0(a1)
 81c:	28090663          	beqz	s2,aa8 <vprintf+0x29a>
 820:	e4a6                	sd	s1,72(sp)
 822:	fc4e                	sd	s3,56(sp)
 824:	f852                	sd	s4,48(sp)
 826:	f456                	sd	s5,40(sp)
 828:	f05a                	sd	s6,32(sp)
 82a:	ec5e                	sd	s7,24(sp)
 82c:	e862                	sd	s8,16(sp)
 82e:	e466                	sd	s9,8(sp)
 830:	8b2a                	mv	s6,a0
 832:	8a2e                	mv	s4,a1
 834:	8bb2                	mv	s7,a2
  state = 0;
 836:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 838:	4481                	li	s1,0
 83a:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 83c:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 840:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 844:	06c00c93          	li	s9,108
 848:	a005                	j	868 <vprintf+0x5a>
        putc(fd, c0);
 84a:	85ca                	mv	a1,s2
 84c:	855a                	mv	a0,s6
 84e:	f07ff0ef          	jal	754 <putc>
 852:	a019                	j	858 <vprintf+0x4a>
    } else if (state == '%') {
 854:	03598263          	beq	s3,s5,878 <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 858:	2485                	addiw	s1,s1,1
 85a:	8726                	mv	a4,s1
 85c:	009a07b3          	add	a5,s4,s1
 860:	0007c903          	lbu	s2,0(a5)
 864:	22090a63          	beqz	s2,a98 <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 868:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 86c:	fe0994e3          	bnez	s3,854 <vprintf+0x46>
      if (c0 == '%') {
 870:	fd579de3          	bne	a5,s5,84a <vprintf+0x3c>
        state = '%';
 874:	89be                	mv	s3,a5
 876:	b7cd                	j	858 <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 878:	00ea06b3          	add	a3,s4,a4
 87c:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 880:	8636                	mv	a2,a3
      if (c1)
 882:	c681                	beqz	a3,88a <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 884:	9752                	add	a4,a4,s4
 886:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 88a:	05878363          	beq	a5,s8,8d0 <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 88e:	05978d63          	beq	a5,s9,8e8 <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 892:	07500713          	li	a4,117
 896:	0ee78763          	beq	a5,a4,984 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 89a:	07800713          	li	a4,120
 89e:	12e78963          	beq	a5,a4,9d0 <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 8a2:	07000713          	li	a4,112
 8a6:	14e78e63          	beq	a5,a4,a02 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 8aa:	06300713          	li	a4,99
 8ae:	18e78e63          	beq	a5,a4,a4a <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 8b2:	07300713          	li	a4,115
 8b6:	1ae78463          	beq	a5,a4,a5e <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 8ba:	02500713          	li	a4,37
 8be:	04e79563          	bne	a5,a4,908 <vprintf+0xfa>
        putc(fd, '%');
 8c2:	02500593          	li	a1,37
 8c6:	855a                	mv	a0,s6
 8c8:	e8dff0ef          	jal	754 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 8cc:	4981                	li	s3,0
 8ce:	b769                	j	858 <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 8d0:	008b8913          	addi	s2,s7,8
 8d4:	4685                	li	a3,1
 8d6:	4629                	li	a2,10
 8d8:	000ba583          	lw	a1,0(s7)
 8dc:	855a                	mv	a0,s6
 8de:	e95ff0ef          	jal	772 <printint>
 8e2:	8bca                	mv	s7,s2
      state = 0;
 8e4:	4981                	li	s3,0
 8e6:	bf8d                	j	858 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 8e8:	06400793          	li	a5,100
 8ec:	02f68963          	beq	a3,a5,91e <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 8f0:	06c00793          	li	a5,108
 8f4:	04f68263          	beq	a3,a5,938 <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 8f8:	07500793          	li	a5,117
 8fc:	0af68063          	beq	a3,a5,99c <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 900:	07800793          	li	a5,120
 904:	0ef68263          	beq	a3,a5,9e8 <vprintf+0x1da>
        putc(fd, '%');
 908:	02500593          	li	a1,37
 90c:	855a                	mv	a0,s6
 90e:	e47ff0ef          	jal	754 <putc>
        putc(fd, c0);
 912:	85ca                	mv	a1,s2
 914:	855a                	mv	a0,s6
 916:	e3fff0ef          	jal	754 <putc>
      state = 0;
 91a:	4981                	li	s3,0
 91c:	bf35                	j	858 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 91e:	008b8913          	addi	s2,s7,8
 922:	4685                	li	a3,1
 924:	4629                	li	a2,10
 926:	000bb583          	ld	a1,0(s7)
 92a:	855a                	mv	a0,s6
 92c:	e47ff0ef          	jal	772 <printint>
        i += 1;
 930:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 932:	8bca                	mv	s7,s2
      state = 0;
 934:	4981                	li	s3,0
        i += 1;
 936:	b70d                	j	858 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 938:	06400793          	li	a5,100
 93c:	02f60763          	beq	a2,a5,96a <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 940:	07500793          	li	a5,117
 944:	06f60963          	beq	a2,a5,9b6 <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 948:	07800793          	li	a5,120
 94c:	faf61ee3          	bne	a2,a5,908 <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 950:	008b8913          	addi	s2,s7,8
 954:	4681                	li	a3,0
 956:	4641                	li	a2,16
 958:	000bb583          	ld	a1,0(s7)
 95c:	855a                	mv	a0,s6
 95e:	e15ff0ef          	jal	772 <printint>
        i += 2;
 962:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 964:	8bca                	mv	s7,s2
      state = 0;
 966:	4981                	li	s3,0
        i += 2;
 968:	bdc5                	j	858 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 96a:	008b8913          	addi	s2,s7,8
 96e:	4685                	li	a3,1
 970:	4629                	li	a2,10
 972:	000bb583          	ld	a1,0(s7)
 976:	855a                	mv	a0,s6
 978:	dfbff0ef          	jal	772 <printint>
        i += 2;
 97c:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 97e:	8bca                	mv	s7,s2
      state = 0;
 980:	4981                	li	s3,0
        i += 2;
 982:	bdd9                	j	858 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 984:	008b8913          	addi	s2,s7,8
 988:	4681                	li	a3,0
 98a:	4629                	li	a2,10
 98c:	000be583          	lwu	a1,0(s7)
 990:	855a                	mv	a0,s6
 992:	de1ff0ef          	jal	772 <printint>
 996:	8bca                	mv	s7,s2
      state = 0;
 998:	4981                	li	s3,0
 99a:	bd7d                	j	858 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 99c:	008b8913          	addi	s2,s7,8
 9a0:	4681                	li	a3,0
 9a2:	4629                	li	a2,10
 9a4:	000bb583          	ld	a1,0(s7)
 9a8:	855a                	mv	a0,s6
 9aa:	dc9ff0ef          	jal	772 <printint>
        i += 1;
 9ae:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 9b0:	8bca                	mv	s7,s2
      state = 0;
 9b2:	4981                	li	s3,0
        i += 1;
 9b4:	b555                	j	858 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 9b6:	008b8913          	addi	s2,s7,8
 9ba:	4681                	li	a3,0
 9bc:	4629                	li	a2,10
 9be:	000bb583          	ld	a1,0(s7)
 9c2:	855a                	mv	a0,s6
 9c4:	dafff0ef          	jal	772 <printint>
        i += 2;
 9c8:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 9ca:	8bca                	mv	s7,s2
      state = 0;
 9cc:	4981                	li	s3,0
        i += 2;
 9ce:	b569                	j	858 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 9d0:	008b8913          	addi	s2,s7,8
 9d4:	4681                	li	a3,0
 9d6:	4641                	li	a2,16
 9d8:	000be583          	lwu	a1,0(s7)
 9dc:	855a                	mv	a0,s6
 9de:	d95ff0ef          	jal	772 <printint>
 9e2:	8bca                	mv	s7,s2
      state = 0;
 9e4:	4981                	li	s3,0
 9e6:	bd8d                	j	858 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 9e8:	008b8913          	addi	s2,s7,8
 9ec:	4681                	li	a3,0
 9ee:	4641                	li	a2,16
 9f0:	000bb583          	ld	a1,0(s7)
 9f4:	855a                	mv	a0,s6
 9f6:	d7dff0ef          	jal	772 <printint>
        i += 1;
 9fa:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 9fc:	8bca                	mv	s7,s2
      state = 0;
 9fe:	4981                	li	s3,0
        i += 1;
 a00:	bda1                	j	858 <vprintf+0x4a>
 a02:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 a04:	008b8d13          	addi	s10,s7,8
 a08:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 a0c:	03000593          	li	a1,48
 a10:	855a                	mv	a0,s6
 a12:	d43ff0ef          	jal	754 <putc>
  putc(fd, 'x');
 a16:	07800593          	li	a1,120
 a1a:	855a                	mv	a0,s6
 a1c:	d39ff0ef          	jal	754 <putc>
 a20:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 a22:	00000b97          	auipc	s7,0x0
 a26:	286b8b93          	addi	s7,s7,646 # ca8 <digits>
 a2a:	03c9d793          	srli	a5,s3,0x3c
 a2e:	97de                	add	a5,a5,s7
 a30:	0007c583          	lbu	a1,0(a5)
 a34:	855a                	mv	a0,s6
 a36:	d1fff0ef          	jal	754 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 a3a:	0992                	slli	s3,s3,0x4
 a3c:	397d                	addiw	s2,s2,-1
 a3e:	fe0916e3          	bnez	s2,a2a <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 a42:	8bea                	mv	s7,s10
      state = 0;
 a44:	4981                	li	s3,0
 a46:	6d02                	ld	s10,0(sp)
 a48:	bd01                	j	858 <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 a4a:	008b8913          	addi	s2,s7,8
 a4e:	000bc583          	lbu	a1,0(s7)
 a52:	855a                	mv	a0,s6
 a54:	d01ff0ef          	jal	754 <putc>
 a58:	8bca                	mv	s7,s2
      state = 0;
 a5a:	4981                	li	s3,0
 a5c:	bbf5                	j	858 <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 a5e:	008b8993          	addi	s3,s7,8
 a62:	000bb903          	ld	s2,0(s7)
 a66:	00090f63          	beqz	s2,a84 <vprintf+0x276>
        for (; *s; s++)
 a6a:	00094583          	lbu	a1,0(s2)
 a6e:	c195                	beqz	a1,a92 <vprintf+0x284>
          putc(fd, *s);
 a70:	855a                	mv	a0,s6
 a72:	ce3ff0ef          	jal	754 <putc>
        for (; *s; s++)
 a76:	0905                	addi	s2,s2,1
 a78:	00094583          	lbu	a1,0(s2)
 a7c:	f9f5                	bnez	a1,a70 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 a7e:	8bce                	mv	s7,s3
      state = 0;
 a80:	4981                	li	s3,0
 a82:	bbd9                	j	858 <vprintf+0x4a>
          s = "(null)";
 a84:	00000917          	auipc	s2,0x0
 a88:	21c90913          	addi	s2,s2,540 # ca0 <malloc+0x110>
        for (; *s; s++)
 a8c:	02800593          	li	a1,40
 a90:	b7c5                	j	a70 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 a92:	8bce                	mv	s7,s3
      state = 0;
 a94:	4981                	li	s3,0
 a96:	b3c9                	j	858 <vprintf+0x4a>
 a98:	64a6                	ld	s1,72(sp)
 a9a:	79e2                	ld	s3,56(sp)
 a9c:	7a42                	ld	s4,48(sp)
 a9e:	7aa2                	ld	s5,40(sp)
 aa0:	7b02                	ld	s6,32(sp)
 aa2:	6be2                	ld	s7,24(sp)
 aa4:	6c42                	ld	s8,16(sp)
 aa6:	6ca2                	ld	s9,8(sp)
    }
  }
}
 aa8:	60e6                	ld	ra,88(sp)
 aaa:	6446                	ld	s0,80(sp)
 aac:	6906                	ld	s2,64(sp)
 aae:	6125                	addi	sp,sp,96
 ab0:	8082                	ret

0000000000000ab2 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 ab2:	715d                	addi	sp,sp,-80
 ab4:	ec06                	sd	ra,24(sp)
 ab6:	e822                	sd	s0,16(sp)
 ab8:	1000                	addi	s0,sp,32
 aba:	e010                	sd	a2,0(s0)
 abc:	e414                	sd	a3,8(s0)
 abe:	e818                	sd	a4,16(s0)
 ac0:	ec1c                	sd	a5,24(s0)
 ac2:	03043023          	sd	a6,32(s0)
 ac6:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 aca:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 ace:	8622                	mv	a2,s0
 ad0:	d3fff0ef          	jal	80e <vprintf>
}
 ad4:	60e2                	ld	ra,24(sp)
 ad6:	6442                	ld	s0,16(sp)
 ad8:	6161                	addi	sp,sp,80
 ada:	8082                	ret

0000000000000adc <printf>:

void
printf(const char *fmt, ...)
{
 adc:	711d                	addi	sp,sp,-96
 ade:	ec06                	sd	ra,24(sp)
 ae0:	e822                	sd	s0,16(sp)
 ae2:	1000                	addi	s0,sp,32
 ae4:	e40c                	sd	a1,8(s0)
 ae6:	e810                	sd	a2,16(s0)
 ae8:	ec14                	sd	a3,24(s0)
 aea:	f018                	sd	a4,32(s0)
 aec:	f41c                	sd	a5,40(s0)
 aee:	03043823          	sd	a6,48(s0)
 af2:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 af6:	00840613          	addi	a2,s0,8
 afa:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 afe:	85aa                	mv	a1,a0
 b00:	4505                	li	a0,1
 b02:	d0dff0ef          	jal	80e <vprintf>
}
 b06:	60e2                	ld	ra,24(sp)
 b08:	6442                	ld	s0,16(sp)
 b0a:	6125                	addi	sp,sp,96
 b0c:	8082                	ret

0000000000000b0e <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 b0e:	1141                	addi	sp,sp,-16
 b10:	e422                	sd	s0,8(sp)
 b12:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 b14:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b18:	00001797          	auipc	a5,0x1
 b1c:	4f07b783          	ld	a5,1264(a5) # 2008 <freep>
 b20:	a02d                	j	b4a <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 b22:	4618                	lw	a4,8(a2)
 b24:	9f2d                	addw	a4,a4,a1
 b26:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 b2a:	6398                	ld	a4,0(a5)
 b2c:	6310                	ld	a2,0(a4)
 b2e:	a83d                	j	b6c <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 b30:	ff852703          	lw	a4,-8(a0)
 b34:	9f31                	addw	a4,a4,a2
 b36:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 b38:	ff053683          	ld	a3,-16(a0)
 b3c:	a091                	j	b80 <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b3e:	6398                	ld	a4,0(a5)
 b40:	00e7e463          	bltu	a5,a4,b48 <free+0x3a>
 b44:	00e6ea63          	bltu	a3,a4,b58 <free+0x4a>
{
 b48:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b4a:	fed7fae3          	bgeu	a5,a3,b3e <free+0x30>
 b4e:	6398                	ld	a4,0(a5)
 b50:	00e6e463          	bltu	a3,a4,b58 <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b54:	fee7eae3          	bltu	a5,a4,b48 <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 b58:	ff852583          	lw	a1,-8(a0)
 b5c:	6390                	ld	a2,0(a5)
 b5e:	02059813          	slli	a6,a1,0x20
 b62:	01c85713          	srli	a4,a6,0x1c
 b66:	9736                	add	a4,a4,a3
 b68:	fae60de3          	beq	a2,a4,b22 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 b6c:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 b70:	4790                	lw	a2,8(a5)
 b72:	02061593          	slli	a1,a2,0x20
 b76:	01c5d713          	srli	a4,a1,0x1c
 b7a:	973e                	add	a4,a4,a5
 b7c:	fae68ae3          	beq	a3,a4,b30 <free+0x22>
    p->s.ptr = bp->s.ptr;
 b80:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 b82:	00001717          	auipc	a4,0x1
 b86:	48f73323          	sd	a5,1158(a4) # 2008 <freep>
}
 b8a:	6422                	ld	s0,8(sp)
 b8c:	0141                	addi	sp,sp,16
 b8e:	8082                	ret

0000000000000b90 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 b90:	7139                	addi	sp,sp,-64
 b92:	fc06                	sd	ra,56(sp)
 b94:	f822                	sd	s0,48(sp)
 b96:	f426                	sd	s1,40(sp)
 b98:	ec4e                	sd	s3,24(sp)
 b9a:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 b9c:	02051493          	slli	s1,a0,0x20
 ba0:	9081                	srli	s1,s1,0x20
 ba2:	04bd                	addi	s1,s1,15
 ba4:	8091                	srli	s1,s1,0x4
 ba6:	0014899b          	addiw	s3,s1,1
 baa:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 bac:	00001517          	auipc	a0,0x1
 bb0:	45c53503          	ld	a0,1116(a0) # 2008 <freep>
 bb4:	c915                	beqz	a0,be8 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 bb6:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 bb8:	4798                	lw	a4,8(a5)
 bba:	08977a63          	bgeu	a4,s1,c4e <malloc+0xbe>
 bbe:	f04a                	sd	s2,32(sp)
 bc0:	e852                	sd	s4,16(sp)
 bc2:	e456                	sd	s5,8(sp)
 bc4:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 bc6:	8a4e                	mv	s4,s3
 bc8:	0009871b          	sext.w	a4,s3
 bcc:	6685                	lui	a3,0x1
 bce:	00d77363          	bgeu	a4,a3,bd4 <malloc+0x44>
 bd2:	6a05                	lui	s4,0x1
 bd4:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 bd8:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 bdc:	00001917          	auipc	s2,0x1
 be0:	42c90913          	addi	s2,s2,1068 # 2008 <freep>
  if (p == SBRK_ERROR)
 be4:	5afd                	li	s5,-1
 be6:	a081                	j	c26 <malloc+0x96>
 be8:	f04a                	sd	s2,32(sp)
 bea:	e852                	sd	s4,16(sp)
 bec:	e456                	sd	s5,8(sp)
 bee:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 bf0:	00012797          	auipc	a5,0x12
 bf4:	86078793          	addi	a5,a5,-1952 # 12450 <base>
 bf8:	00001717          	auipc	a4,0x1
 bfc:	40f73823          	sd	a5,1040(a4) # 2008 <freep>
 c00:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 c02:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 c06:	b7c1                	j	bc6 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 c08:	6398                	ld	a4,0(a5)
 c0a:	e118                	sd	a4,0(a0)
 c0c:	a8a9                	j	c66 <malloc+0xd6>
  hp->s.size = nu;
 c0e:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 c12:	0541                	addi	a0,a0,16
 c14:	efbff0ef          	jal	b0e <free>
  return freep;
 c18:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 c1c:	c12d                	beqz	a0,c7e <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 c1e:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 c20:	4798                	lw	a4,8(a5)
 c22:	02977263          	bgeu	a4,s1,c46 <malloc+0xb6>
    if (p == freep)
 c26:	00093703          	ld	a4,0(s2)
 c2a:	853e                	mv	a0,a5
 c2c:	fef719e3          	bne	a4,a5,c1e <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 c30:	8552                	mv	a0,s4
 c32:	a17ff0ef          	jal	648 <sbrk>
  if (p == SBRK_ERROR)
 c36:	fd551ce3          	bne	a0,s5,c0e <malloc+0x7e>
        return 0;
 c3a:	4501                	li	a0,0
 c3c:	7902                	ld	s2,32(sp)
 c3e:	6a42                	ld	s4,16(sp)
 c40:	6aa2                	ld	s5,8(sp)
 c42:	6b02                	ld	s6,0(sp)
 c44:	a03d                	j	c72 <malloc+0xe2>
 c46:	7902                	ld	s2,32(sp)
 c48:	6a42                	ld	s4,16(sp)
 c4a:	6aa2                	ld	s5,8(sp)
 c4c:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 c4e:	fae48de3          	beq	s1,a4,c08 <malloc+0x78>
        p->s.size -= nunits;
 c52:	4137073b          	subw	a4,a4,s3
 c56:	c798                	sw	a4,8(a5)
        p += p->s.size;
 c58:	02071693          	slli	a3,a4,0x20
 c5c:	01c6d713          	srli	a4,a3,0x1c
 c60:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 c62:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 c66:	00001717          	auipc	a4,0x1
 c6a:	3aa73123          	sd	a0,930(a4) # 2008 <freep>
      return (void *)(p + 1);
 c6e:	01078513          	addi	a0,a5,16
  }
}
 c72:	70e2                	ld	ra,56(sp)
 c74:	7442                	ld	s0,48(sp)
 c76:	74a2                	ld	s1,40(sp)
 c78:	69e2                	ld	s3,24(sp)
 c7a:	6121                	addi	sp,sp,64
 c7c:	8082                	ret
 c7e:	7902                	ld	s2,32(sp)
 c80:	6a42                	ld	s4,16(sp)
 c82:	6aa2                	ld	s5,8(sp)
 c84:	6b02                	ld	s6,0(sp)
 c86:	b7f5                	j	c72 <malloc+0xe2>
