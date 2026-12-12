
user/_mkdir:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:
#include "kernel/stat.h"
#include "user/user.h"

int
main(int argc, char *argv[])
{
   0:	1101                	addi	sp,sp,-32
   2:	ec06                	sd	ra,24(sp)
   4:	e822                	sd	s0,16(sp)
   6:	1000                	addi	s0,sp,32
  int i;

  if (argc < 2) {
   8:	4785                	li	a5,1
   a:	02a7d763          	bge	a5,a0,38 <main+0x38>
   e:	e426                	sd	s1,8(sp)
  10:	e04a                	sd	s2,0(sp)
  12:	00858493          	addi	s1,a1,8
  16:	ffe5091b          	addiw	s2,a0,-2
  1a:	02091793          	slli	a5,s2,0x20
  1e:	01d7d913          	srli	s2,a5,0x1d
  22:	05c1                	addi	a1,a1,16
  24:	992e                	add	s2,s2,a1
    fprintf(2, "Usage: mkdir files...\n");
    exit(1);
  }

  for (i = 1; i < argc; i++) {
    if (mkdir(argv[i]) < 0) {
  26:	6088                	ld	a0,0(s1)
  28:	6a8000ef          	jal	6d0 <mkdir>
  2c:	02054263          	bltz	a0,50 <main+0x50>
  for (i = 1; i < argc; i++) {
  30:	04a1                	addi	s1,s1,8
  32:	ff249ae3          	bne	s1,s2,26 <main+0x26>
  36:	a02d                	j	60 <main+0x60>
  38:	e426                	sd	s1,8(sp)
  3a:	e04a                	sd	s2,0(sp)
    fprintf(2, "Usage: mkdir files...\n");
  3c:	00001597          	auipc	a1,0x1
  40:	c4458593          	addi	a1,a1,-956 # c80 <malloc+0x104>
  44:	4509                	li	a0,2
  46:	259000ef          	jal	a9e <fprintf>
    exit(1);
  4a:	4505                	li	a0,1
  4c:	61c000ef          	jal	668 <exit>
      fprintf(2, "mkdir: %s failed to create\n", argv[i]);
  50:	6090                	ld	a2,0(s1)
  52:	00001597          	auipc	a1,0x1
  56:	c4658593          	addi	a1,a1,-954 # c98 <malloc+0x11c>
  5a:	4509                	li	a0,2
  5c:	243000ef          	jal	a9e <fprintf>
      break;
    }
  }

  exit(0);
  60:	4501                	li	a0,0
  62:	606000ef          	jal	668 <exit>

0000000000000066 <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
  66:	1141                	addi	sp,sp,-16
  68:	e422                	sd	s0,8(sp)
  6a:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
  6c:	00004797          	auipc	a5,0x4
  70:	0207a623          	sw	zero,44(a5) # 4098 <threads+0x2088>
  74:	00006797          	auipc	a5,0x6
  78:	0a07a623          	sw	zero,172(a5) # 6120 <threads+0x4110>
  7c:	00008797          	auipc	a5,0x8
  80:	1207a623          	sw	zero,300(a5) # 81a8 <threads+0x6198>
  84:	0000a797          	auipc	a5,0xa
  88:	1a07a623          	sw	zero,428(a5) # a230 <threads+0x8220>
  8c:	0000c797          	auipc	a5,0xc
  90:	2207a623          	sw	zero,556(a5) # c2b8 <threads+0xa2a8>
  94:	0000e797          	auipc	a5,0xe
  98:	2a07a623          	sw	zero,684(a5) # e340 <threads+0xc330>
  9c:	00010797          	auipc	a5,0x10
  a0:	3207a623          	sw	zero,812(a5) # 103c8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
  a4:	4785                	li	a5,1
  a6:	00002717          	auipc	a4,0x2
  aa:	f6f72523          	sw	a5,-150(a4) # 2010 <threads>
  current_tid = 0;
  ae:	00002797          	auipc	a5,0x2
  b2:	f407a923          	sw	zero,-174(a5) # 2000 <current_tid>
}
  b6:	6422                	ld	s0,8(sp)
  b8:	0141                	addi	sp,sp,16
  ba:	8082                	ret

00000000000000bc <thread_self>:

int
thread_self(void)
{
  bc:	1141                	addi	sp,sp,-16
  be:	e422                	sd	s0,8(sp)
  c0:	0800                	addi	s0,sp,16
  return current_tid;
}
  c2:	00002517          	auipc	a0,0x2
  c6:	f3e52503          	lw	a0,-194(a0) # 2000 <current_tid>
  ca:	6422                	ld	s0,8(sp)
  cc:	0141                	addi	sp,sp,16
  ce:	8082                	ret

00000000000000d0 <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
  d0:	7139                	addi	sp,sp,-64
  d2:	fc06                	sd	ra,56(sp)
  d4:	f822                	sd	s0,48(sp)
  d6:	f426                	sd	s1,40(sp)
  d8:	f04a                	sd	s2,32(sp)
  da:	ec4e                	sd	s3,24(sp)
  dc:	e852                	sd	s4,16(sp)
  de:	e456                	sd	s5,8(sp)
  e0:	e05a                	sd	s6,0(sp)
  e2:	0080                	addi	s0,sp,64
  e4:	8aaa                	mv	s5,a0
  e6:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
  e8:	00004797          	auipc	a5,0x4
  ec:	fb078793          	addi	a5,a5,-80 # 4098 <threads+0x2088>
  f0:	4485                	li	s1,1
  f2:	6689                	lui	a3,0x2
  f4:	08868693          	addi	a3,a3,136 # 2088 <threads+0x78>
  f8:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
  fa:	4398                	lw	a4,0(a5)
  fc:	c719                	beqz	a4,10a <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
  fe:	2485                	addiw	s1,s1,1
 100:	97b6                	add	a5,a5,a3
 102:	fec49ce3          	bne	s1,a2,fa <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 106:	54fd                	li	s1,-1
 108:	a0b9                	j	156 <thread_create+0x86>
  if (tid < 0) {
 10a:	0604c163          	bltz	s1,16c <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 10e:	6989                	lui	s3,0x2
 110:	08898993          	addi	s3,s3,136 # 2088 <threads+0x78>
 114:	03348933          	mul	s2,s1,s3
 118:	00890513          	addi	a0,s2,8
 11c:	00002a17          	auipc	s4,0x2
 120:	ef4a0a13          	addi	s4,s4,-268 # 2010 <threads>
 124:	07000613          	li	a2,112
 128:	4581                	li	a1,0
 12a:	9552                	add	a0,a0,s4
 12c:	32a000ef          	jal	456 <memset>
  t->fn = fn;
 130:	012a07b3          	add	a5,s4,s2
 134:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 138:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 13c:	994e                	add	s2,s2,s3
 13e:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 140:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 144:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 148:	00000717          	auipc	a4,0x0
 14c:	12070713          	addi	a4,a4,288 # 268 <thread_entry>
 150:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 152:	4709                	li	a4,2
 154:	c398                	sw	a4,0(a5)

  return tid;
}
 156:	8526                	mv	a0,s1
 158:	70e2                	ld	ra,56(sp)
 15a:	7442                	ld	s0,48(sp)
 15c:	74a2                	ld	s1,40(sp)
 15e:	7902                	ld	s2,32(sp)
 160:	69e2                	ld	s3,24(sp)
 162:	6a42                	ld	s4,16(sp)
 164:	6aa2                	ld	s5,8(sp)
 166:	6b02                	ld	s6,0(sp)
 168:	6121                	addi	sp,sp,64
 16a:	8082                	ret
    return -1;
 16c:	54fd                	li	s1,-1
 16e:	b7e5                	j	156 <thread_create+0x86>

0000000000000170 <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 170:	00002817          	auipc	a6,0x2
 174:	e9082803          	lw	a6,-368(a6) # 2000 <current_tid>
 178:	0018071b          	addiw	a4,a6,1
 17c:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 180:	00002897          	auipc	a7,0x2
 184:	e9088893          	addi	a7,a7,-368 # 2010 <threads>
 188:	6609                	lui	a2,0x2
 18a:	08860613          	addi	a2,a2,136 # 2088 <threads+0x78>
 18e:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 190:	41f7569b          	sraiw	a3,a4,0x1f
 194:	01d6d69b          	srliw	a3,a3,0x1d
 198:	00e687bb          	addw	a5,a3,a4
 19c:	8b9d                	andi	a5,a5,7
 19e:	9f95                	subw	a5,a5,a3
 1a0:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 1a4:	02c586b3          	mul	a3,a1,a2
 1a8:	96c6                	add	a3,a3,a7
 1aa:	4294                	lw	a3,0(a3)
 1ac:	00a68663          	beq	a3,a0,1b8 <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 1b0:	2705                	addiw	a4,a4,1
 1b2:	fc671fe3          	bne	a4,t1,190 <thread_yield+0x20>
 1b6:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 1b8:	0605ce63          	bltz	a1,234 <thread_yield+0xc4>
{
 1bc:	1141                	addi	sp,sp,-16
 1be:	e406                	sd	ra,8(sp)
 1c0:	e022                	sd	s0,0(sp)
 1c2:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 1c4:	6709                	lui	a4,0x2
 1c6:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 1ca:	02e80733          	mul	a4,a6,a4
 1ce:	00002697          	auipc	a3,0x2
 1d2:	e4268693          	addi	a3,a3,-446 # 2010 <threads>
 1d6:	9736                	add	a4,a4,a3
 1d8:	4314                	lw	a3,0(a4)
 1da:	4705                	li	a4,1
 1dc:	02e68f63          	beq	a3,a4,21a <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 1e0:	00002517          	auipc	a0,0x2
 1e4:	e3050513          	addi	a0,a0,-464 # 2010 <threads>
 1e8:	6709                	lui	a4,0x2
 1ea:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 1ee:	02e585b3          	mul	a1,a1,a4
 1f2:	00b506b3          	add	a3,a0,a1
 1f6:	4605                	li	a2,1
 1f8:	c290                	sw	a2,0(a3)
  current_tid = next;
 1fa:	00002697          	auipc	a3,0x2
 1fe:	e0f6a323          	sw	a5,-506(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 202:	05a1                	addi	a1,a1,8
 204:	02e80833          	mul	a6,a6,a4
 208:	0821                	addi	a6,a6,8
 20a:	95aa                	add	a1,a1,a0
 20c:	9542                	add	a0,a0,a6
 20e:	15c000ef          	jal	36a <thread_switch>
}
 212:	60a2                	ld	ra,8(sp)
 214:	6402                	ld	s0,0(sp)
 216:	0141                	addi	sp,sp,16
 218:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 21a:	6709                	lui	a4,0x2
 21c:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 220:	02e80733          	mul	a4,a6,a4
 224:	00002697          	auipc	a3,0x2
 228:	dec68693          	addi	a3,a3,-532 # 2010 <threads>
 22c:	9736                	add	a4,a4,a3
 22e:	4689                	li	a3,2
 230:	c314                	sw	a3,0(a4)
 232:	b77d                	j	1e0 <thread_yield+0x70>
 234:	8082                	ret

0000000000000236 <thread_exit>:

void
thread_exit(void)
{
 236:	1141                	addi	sp,sp,-16
 238:	e406                	sd	ra,8(sp)
 23a:	e022                	sd	s0,0(sp)
 23c:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 23e:	00002717          	auipc	a4,0x2
 242:	dc272703          	lw	a4,-574(a4) # 2000 <current_tid>
 246:	6789                	lui	a5,0x2
 248:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 24c:	02f70733          	mul	a4,a4,a5
 250:	00002797          	auipc	a5,0x2
 254:	dc078793          	addi	a5,a5,-576 # 2010 <threads>
 258:	97ba                	add	a5,a5,a4
 25a:	470d                	li	a4,3
 25c:	c398                	sw	a4,0(a5)
  thread_yield();
 25e:	f13ff0ef          	jal	170 <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 262:	4501                	li	a0,0
 264:	404000ef          	jal	668 <exit>

0000000000000268 <thread_entry>:
{
 268:	1141                	addi	sp,sp,-16
 26a:	e406                	sd	ra,8(sp)
 26c:	e022                	sd	s0,0(sp)
 26e:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 270:	00002717          	auipc	a4,0x2
 274:	d9072703          	lw	a4,-624(a4) # 2000 <current_tid>
  t->fn(t->arg);
 278:	6789                	lui	a5,0x2
 27a:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 27e:	02f70733          	mul	a4,a4,a5
 282:	00002797          	auipc	a5,0x2
 286:	d8e78793          	addi	a5,a5,-626 # 2010 <threads>
 28a:	97ba                	add	a5,a5,a4
 28c:	7fb8                	ld	a4,120(a5)
 28e:	63c8                	ld	a0,128(a5)
 290:	9702                	jalr	a4
  thread_exit();
 292:	fa5ff0ef          	jal	236 <thread_exit>

0000000000000296 <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 296:	479d                	li	a5,7
 298:	08a7e363          	bltu	a5,a0,31e <thread_join+0x88>
{
 29c:	7179                	addi	sp,sp,-48
 29e:	f406                	sd	ra,40(sp)
 2a0:	f022                	sd	s0,32(sp)
 2a2:	e44e                	sd	s3,8(sp)
 2a4:	1800                	addi	s0,sp,48
 2a6:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 2a8:	00002797          	auipc	a5,0x2
 2ac:	d587a783          	lw	a5,-680(a5) # 2000 <current_tid>
 2b0:	06a78963          	beq	a5,a0,322 <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 2b4:	6789                	lui	a5,0x2
 2b6:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 2ba:	02f507b3          	mul	a5,a0,a5
 2be:	00002717          	auipc	a4,0x2
 2c2:	d5270713          	addi	a4,a4,-686 # 2010 <threads>
 2c6:	97ba                	add	a5,a5,a4
 2c8:	439c                	lw	a5,0(a5)
 2ca:	cfb1                	beqz	a5,326 <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 2cc:	470d                	li	a4,3
 2ce:	02e78663          	beq	a5,a4,2fa <thread_join+0x64>
 2d2:	ec26                	sd	s1,24(sp)
 2d4:	e84a                	sd	s2,16(sp)
 2d6:	6789                	lui	a5,0x2
 2d8:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 2dc:	02f507b3          	mul	a5,a0,a5
 2e0:	00002497          	auipc	s1,0x2
 2e4:	d3048493          	addi	s1,s1,-720 # 2010 <threads>
 2e8:	94be                	add	s1,s1,a5
 2ea:	490d                	li	s2,3
    thread_yield();
 2ec:	e85ff0ef          	jal	170 <thread_yield>
  while (threads[tid].state != T_EXITED) {
 2f0:	409c                	lw	a5,0(s1)
 2f2:	ff279de3          	bne	a5,s2,2ec <thread_join+0x56>
 2f6:	64e2                	ld	s1,24(sp)
 2f8:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 2fa:	6789                	lui	a5,0x2
 2fc:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 300:	02f989b3          	mul	s3,s3,a5
 304:	00002797          	auipc	a5,0x2
 308:	d0c78793          	addi	a5,a5,-756 # 2010 <threads>
 30c:	97ce                	add	a5,a5,s3
 30e:	0007a023          	sw	zero,0(a5)
  return 0;
 312:	4501                	li	a0,0
}
 314:	70a2                	ld	ra,40(sp)
 316:	7402                	ld	s0,32(sp)
 318:	69a2                	ld	s3,8(sp)
 31a:	6145                	addi	sp,sp,48
 31c:	8082                	ret
    return -1;
 31e:	557d                	li	a0,-1
}
 320:	8082                	ret
    return -1;
 322:	557d                	li	a0,-1
 324:	bfc5                	j	314 <thread_join+0x7e>
    return -1;
 326:	557d                	li	a0,-1
 328:	b7f5                	j	314 <thread_join+0x7e>

000000000000032a <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 32a:	1101                	addi	sp,sp,-32
 32c:	ec06                	sd	ra,24(sp)
 32e:	e822                	sd	s0,16(sp)
 330:	e426                	sd	s1,8(sp)
 332:	e04a                	sd	s2,0(sp)
 334:	1000                	addi	s0,sp,32
 336:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 338:	4905                	li	s2,1
 33a:	a019                	j	340 <mutex_lock+0x16>
    thread_yield();
 33c:	e35ff0ef          	jal	170 <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 340:	87ca                	mv	a5,s2
 342:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 346:	2781                	sext.w	a5,a5
 348:	fbf5                	bnez	a5,33c <mutex_lock+0x12>
  }
}
 34a:	60e2                	ld	ra,24(sp)
 34c:	6442                	ld	s0,16(sp)
 34e:	64a2                	ld	s1,8(sp)
 350:	6902                	ld	s2,0(sp)
 352:	6105                	addi	sp,sp,32
 354:	8082                	ret

0000000000000356 <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 356:	1141                	addi	sp,sp,-16
 358:	e422                	sd	s0,8(sp)
 35a:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 35c:	0310000f          	fence	rw,w
 360:	00052023          	sw	zero,0(a0)
}
 364:	6422                	ld	s0,8(sp)
 366:	0141                	addi	sp,sp,16
 368:	8082                	ret

000000000000036a <thread_switch>:
 36a:	00153023          	sd	ra,0(a0)
 36e:	00253423          	sd	sp,8(a0)
 372:	e900                	sd	s0,16(a0)
 374:	ed04                	sd	s1,24(a0)
 376:	03253023          	sd	s2,32(a0)
 37a:	03353423          	sd	s3,40(a0)
 37e:	03453823          	sd	s4,48(a0)
 382:	03553c23          	sd	s5,56(a0)
 386:	05653023          	sd	s6,64(a0)
 38a:	05753423          	sd	s7,72(a0)
 38e:	05853823          	sd	s8,80(a0)
 392:	05953c23          	sd	s9,88(a0)
 396:	07a53023          	sd	s10,96(a0)
 39a:	07b53423          	sd	s11,104(a0)
 39e:	0005b083          	ld	ra,0(a1)
 3a2:	0085b103          	ld	sp,8(a1)
 3a6:	6980                	ld	s0,16(a1)
 3a8:	6d84                	ld	s1,24(a1)
 3aa:	0205b903          	ld	s2,32(a1)
 3ae:	0285b983          	ld	s3,40(a1)
 3b2:	0305ba03          	ld	s4,48(a1)
 3b6:	0385ba83          	ld	s5,56(a1)
 3ba:	0405bb03          	ld	s6,64(a1)
 3be:	0485bb83          	ld	s7,72(a1)
 3c2:	0505bc03          	ld	s8,80(a1)
 3c6:	0585bc83          	ld	s9,88(a1)
 3ca:	0605bd03          	ld	s10,96(a1)
 3ce:	0685bd83          	ld	s11,104(a1)
 3d2:	8082                	ret

00000000000003d4 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 3d4:	1141                	addi	sp,sp,-16
 3d6:	e406                	sd	ra,8(sp)
 3d8:	e022                	sd	s0,0(sp)
 3da:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 3dc:	c25ff0ef          	jal	0 <main>
  exit(r);
 3e0:	288000ef          	jal	668 <exit>

00000000000003e4 <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 3e4:	1141                	addi	sp,sp,-16
 3e6:	e422                	sd	s0,8(sp)
 3e8:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 3ea:	87aa                	mv	a5,a0
 3ec:	0585                	addi	a1,a1,1
 3ee:	0785                	addi	a5,a5,1
 3f0:	fff5c703          	lbu	a4,-1(a1)
 3f4:	fee78fa3          	sb	a4,-1(a5)
 3f8:	fb75                	bnez	a4,3ec <strcpy+0x8>
    ;
  return os;
}
 3fa:	6422                	ld	s0,8(sp)
 3fc:	0141                	addi	sp,sp,16
 3fe:	8082                	ret

0000000000000400 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 400:	1141                	addi	sp,sp,-16
 402:	e422                	sd	s0,8(sp)
 404:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 406:	00054783          	lbu	a5,0(a0)
 40a:	cb91                	beqz	a5,41e <strcmp+0x1e>
 40c:	0005c703          	lbu	a4,0(a1)
 410:	00f71763          	bne	a4,a5,41e <strcmp+0x1e>
    p++, q++;
 414:	0505                	addi	a0,a0,1
 416:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 418:	00054783          	lbu	a5,0(a0)
 41c:	fbe5                	bnez	a5,40c <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 41e:	0005c503          	lbu	a0,0(a1)
}
 422:	40a7853b          	subw	a0,a5,a0
 426:	6422                	ld	s0,8(sp)
 428:	0141                	addi	sp,sp,16
 42a:	8082                	ret

000000000000042c <strlen>:

uint
strlen(const char *s)
{
 42c:	1141                	addi	sp,sp,-16
 42e:	e422                	sd	s0,8(sp)
 430:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 432:	00054783          	lbu	a5,0(a0)
 436:	cf91                	beqz	a5,452 <strlen+0x26>
 438:	0505                	addi	a0,a0,1
 43a:	87aa                	mv	a5,a0
 43c:	86be                	mv	a3,a5
 43e:	0785                	addi	a5,a5,1
 440:	fff7c703          	lbu	a4,-1(a5)
 444:	ff65                	bnez	a4,43c <strlen+0x10>
 446:	40a6853b          	subw	a0,a3,a0
 44a:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 44c:	6422                	ld	s0,8(sp)
 44e:	0141                	addi	sp,sp,16
 450:	8082                	ret
  for (n = 0; s[n]; n++)
 452:	4501                	li	a0,0
 454:	bfe5                	j	44c <strlen+0x20>

0000000000000456 <memset>:

void *
memset(void *dst, int c, uint n)
{
 456:	1141                	addi	sp,sp,-16
 458:	e422                	sd	s0,8(sp)
 45a:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 45c:	ca19                	beqz	a2,472 <memset+0x1c>
 45e:	87aa                	mv	a5,a0
 460:	1602                	slli	a2,a2,0x20
 462:	9201                	srli	a2,a2,0x20
 464:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 468:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 46c:	0785                	addi	a5,a5,1
 46e:	fee79de3          	bne	a5,a4,468 <memset+0x12>
  }
  return dst;
}
 472:	6422                	ld	s0,8(sp)
 474:	0141                	addi	sp,sp,16
 476:	8082                	ret

0000000000000478 <strchr>:

char *
strchr(const char *s, char c)
{
 478:	1141                	addi	sp,sp,-16
 47a:	e422                	sd	s0,8(sp)
 47c:	0800                	addi	s0,sp,16
  for (; *s; s++)
 47e:	00054783          	lbu	a5,0(a0)
 482:	cb99                	beqz	a5,498 <strchr+0x20>
    if (*s == c)
 484:	00f58763          	beq	a1,a5,492 <strchr+0x1a>
  for (; *s; s++)
 488:	0505                	addi	a0,a0,1
 48a:	00054783          	lbu	a5,0(a0)
 48e:	fbfd                	bnez	a5,484 <strchr+0xc>
      return (char *)s;
  return 0;
 490:	4501                	li	a0,0
}
 492:	6422                	ld	s0,8(sp)
 494:	0141                	addi	sp,sp,16
 496:	8082                	ret
  return 0;
 498:	4501                	li	a0,0
 49a:	bfe5                	j	492 <strchr+0x1a>

000000000000049c <gets>:

char *
gets(char *buf, int max)
{
 49c:	711d                	addi	sp,sp,-96
 49e:	ec86                	sd	ra,88(sp)
 4a0:	e8a2                	sd	s0,80(sp)
 4a2:	e4a6                	sd	s1,72(sp)
 4a4:	e0ca                	sd	s2,64(sp)
 4a6:	fc4e                	sd	s3,56(sp)
 4a8:	f852                	sd	s4,48(sp)
 4aa:	f456                	sd	s5,40(sp)
 4ac:	f05a                	sd	s6,32(sp)
 4ae:	ec5e                	sd	s7,24(sp)
 4b0:	1080                	addi	s0,sp,96
 4b2:	8baa                	mv	s7,a0
 4b4:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 4b6:	892a                	mv	s2,a0
 4b8:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 4ba:	4aa9                	li	s5,10
 4bc:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 4be:	89a6                	mv	s3,s1
 4c0:	2485                	addiw	s1,s1,1
 4c2:	0344d663          	bge	s1,s4,4ee <gets+0x52>
    cc = read(0, &c, 1);
 4c6:	4605                	li	a2,1
 4c8:	faf40593          	addi	a1,s0,-81
 4cc:	4501                	li	a0,0
 4ce:	1b2000ef          	jal	680 <read>
    if (cc < 1)
 4d2:	00a05e63          	blez	a0,4ee <gets+0x52>
    buf[i++] = c;
 4d6:	faf44783          	lbu	a5,-81(s0)
 4da:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 4de:	01578763          	beq	a5,s5,4ec <gets+0x50>
 4e2:	0905                	addi	s2,s2,1
 4e4:	fd679de3          	bne	a5,s6,4be <gets+0x22>
    buf[i++] = c;
 4e8:	89a6                	mv	s3,s1
 4ea:	a011                	j	4ee <gets+0x52>
 4ec:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 4ee:	99de                	add	s3,s3,s7
 4f0:	00098023          	sb	zero,0(s3)
  return buf;
}
 4f4:	855e                	mv	a0,s7
 4f6:	60e6                	ld	ra,88(sp)
 4f8:	6446                	ld	s0,80(sp)
 4fa:	64a6                	ld	s1,72(sp)
 4fc:	6906                	ld	s2,64(sp)
 4fe:	79e2                	ld	s3,56(sp)
 500:	7a42                	ld	s4,48(sp)
 502:	7aa2                	ld	s5,40(sp)
 504:	7b02                	ld	s6,32(sp)
 506:	6be2                	ld	s7,24(sp)
 508:	6125                	addi	sp,sp,96
 50a:	8082                	ret

000000000000050c <stat>:

int
stat(const char *n, struct stat *st)
{
 50c:	1101                	addi	sp,sp,-32
 50e:	ec06                	sd	ra,24(sp)
 510:	e822                	sd	s0,16(sp)
 512:	e04a                	sd	s2,0(sp)
 514:	1000                	addi	s0,sp,32
 516:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 518:	4581                	li	a1,0
 51a:	18e000ef          	jal	6a8 <open>
  if (fd < 0)
 51e:	02054263          	bltz	a0,542 <stat+0x36>
 522:	e426                	sd	s1,8(sp)
 524:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 526:	85ca                	mv	a1,s2
 528:	198000ef          	jal	6c0 <fstat>
 52c:	892a                	mv	s2,a0
  close(fd);
 52e:	8526                	mv	a0,s1
 530:	160000ef          	jal	690 <close>
  return r;
 534:	64a2                	ld	s1,8(sp)
}
 536:	854a                	mv	a0,s2
 538:	60e2                	ld	ra,24(sp)
 53a:	6442                	ld	s0,16(sp)
 53c:	6902                	ld	s2,0(sp)
 53e:	6105                	addi	sp,sp,32
 540:	8082                	ret
    return -1;
 542:	597d                	li	s2,-1
 544:	bfcd                	j	536 <stat+0x2a>

0000000000000546 <atoi>:

int
atoi(const char *s)
{
 546:	1141                	addi	sp,sp,-16
 548:	e422                	sd	s0,8(sp)
 54a:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 54c:	00054683          	lbu	a3,0(a0)
 550:	fd06879b          	addiw	a5,a3,-48
 554:	0ff7f793          	zext.b	a5,a5
 558:	4625                	li	a2,9
 55a:	02f66863          	bltu	a2,a5,58a <atoi+0x44>
 55e:	872a                	mv	a4,a0
  n = 0;
 560:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 562:	0705                	addi	a4,a4,1
 564:	0025179b          	slliw	a5,a0,0x2
 568:	9fa9                	addw	a5,a5,a0
 56a:	0017979b          	slliw	a5,a5,0x1
 56e:	9fb5                	addw	a5,a5,a3
 570:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 574:	00074683          	lbu	a3,0(a4)
 578:	fd06879b          	addiw	a5,a3,-48
 57c:	0ff7f793          	zext.b	a5,a5
 580:	fef671e3          	bgeu	a2,a5,562 <atoi+0x1c>
  return n;
}
 584:	6422                	ld	s0,8(sp)
 586:	0141                	addi	sp,sp,16
 588:	8082                	ret
  n = 0;
 58a:	4501                	li	a0,0
 58c:	bfe5                	j	584 <atoi+0x3e>

000000000000058e <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 58e:	1141                	addi	sp,sp,-16
 590:	e422                	sd	s0,8(sp)
 592:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 594:	02b57463          	bgeu	a0,a1,5bc <memmove+0x2e>
    while (n-- > 0)
 598:	00c05f63          	blez	a2,5b6 <memmove+0x28>
 59c:	1602                	slli	a2,a2,0x20
 59e:	9201                	srli	a2,a2,0x20
 5a0:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 5a4:	872a                	mv	a4,a0
      *dst++ = *src++;
 5a6:	0585                	addi	a1,a1,1
 5a8:	0705                	addi	a4,a4,1
 5aa:	fff5c683          	lbu	a3,-1(a1)
 5ae:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 5b2:	fef71ae3          	bne	a4,a5,5a6 <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 5b6:	6422                	ld	s0,8(sp)
 5b8:	0141                	addi	sp,sp,16
 5ba:	8082                	ret
    dst += n;
 5bc:	00c50733          	add	a4,a0,a2
    src += n;
 5c0:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 5c2:	fec05ae3          	blez	a2,5b6 <memmove+0x28>
 5c6:	fff6079b          	addiw	a5,a2,-1
 5ca:	1782                	slli	a5,a5,0x20
 5cc:	9381                	srli	a5,a5,0x20
 5ce:	fff7c793          	not	a5,a5
 5d2:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 5d4:	15fd                	addi	a1,a1,-1
 5d6:	177d                	addi	a4,a4,-1
 5d8:	0005c683          	lbu	a3,0(a1)
 5dc:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 5e0:	fee79ae3          	bne	a5,a4,5d4 <memmove+0x46>
 5e4:	bfc9                	j	5b6 <memmove+0x28>

00000000000005e6 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 5e6:	1141                	addi	sp,sp,-16
 5e8:	e422                	sd	s0,8(sp)
 5ea:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 5ec:	ca05                	beqz	a2,61c <memcmp+0x36>
 5ee:	fff6069b          	addiw	a3,a2,-1
 5f2:	1682                	slli	a3,a3,0x20
 5f4:	9281                	srli	a3,a3,0x20
 5f6:	0685                	addi	a3,a3,1
 5f8:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 5fa:	00054783          	lbu	a5,0(a0)
 5fe:	0005c703          	lbu	a4,0(a1)
 602:	00e79863          	bne	a5,a4,612 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 606:	0505                	addi	a0,a0,1
    p2++;
 608:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 60a:	fed518e3          	bne	a0,a3,5fa <memcmp+0x14>
  }
  return 0;
 60e:	4501                	li	a0,0
 610:	a019                	j	616 <memcmp+0x30>
      return *p1 - *p2;
 612:	40e7853b          	subw	a0,a5,a4
}
 616:	6422                	ld	s0,8(sp)
 618:	0141                	addi	sp,sp,16
 61a:	8082                	ret
  return 0;
 61c:	4501                	li	a0,0
 61e:	bfe5                	j	616 <memcmp+0x30>

0000000000000620 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 620:	1141                	addi	sp,sp,-16
 622:	e406                	sd	ra,8(sp)
 624:	e022                	sd	s0,0(sp)
 626:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 628:	f67ff0ef          	jal	58e <memmove>
}
 62c:	60a2                	ld	ra,8(sp)
 62e:	6402                	ld	s0,0(sp)
 630:	0141                	addi	sp,sp,16
 632:	8082                	ret

0000000000000634 <sbrk>:

char *
sbrk(int n)
{
 634:	1141                	addi	sp,sp,-16
 636:	e406                	sd	ra,8(sp)
 638:	e022                	sd	s0,0(sp)
 63a:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 63c:	4585                	li	a1,1
 63e:	0b2000ef          	jal	6f0 <sys_sbrk>
}
 642:	60a2                	ld	ra,8(sp)
 644:	6402                	ld	s0,0(sp)
 646:	0141                	addi	sp,sp,16
 648:	8082                	ret

000000000000064a <sbrklazy>:

char *
sbrklazy(int n)
{
 64a:	1141                	addi	sp,sp,-16
 64c:	e406                	sd	ra,8(sp)
 64e:	e022                	sd	s0,0(sp)
 650:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 652:	4589                	li	a1,2
 654:	09c000ef          	jal	6f0 <sys_sbrk>
}
 658:	60a2                	ld	ra,8(sp)
 65a:	6402                	ld	s0,0(sp)
 65c:	0141                	addi	sp,sp,16
 65e:	8082                	ret

0000000000000660 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 660:	4885                	li	a7,1
 ecall
 662:	00000073          	ecall
 ret
 666:	8082                	ret

0000000000000668 <exit>:
.global exit
exit:
 li a7, SYS_exit
 668:	4889                	li	a7,2
 ecall
 66a:	00000073          	ecall
 ret
 66e:	8082                	ret

0000000000000670 <wait>:
.global wait
wait:
 li a7, SYS_wait
 670:	488d                	li	a7,3
 ecall
 672:	00000073          	ecall
 ret
 676:	8082                	ret

0000000000000678 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 678:	4891                	li	a7,4
 ecall
 67a:	00000073          	ecall
 ret
 67e:	8082                	ret

0000000000000680 <read>:
.global read
read:
 li a7, SYS_read
 680:	4895                	li	a7,5
 ecall
 682:	00000073          	ecall
 ret
 686:	8082                	ret

0000000000000688 <write>:
.global write
write:
 li a7, SYS_write
 688:	48c1                	li	a7,16
 ecall
 68a:	00000073          	ecall
 ret
 68e:	8082                	ret

0000000000000690 <close>:
.global close
close:
 li a7, SYS_close
 690:	48d5                	li	a7,21
 ecall
 692:	00000073          	ecall
 ret
 696:	8082                	ret

0000000000000698 <kill>:
.global kill
kill:
 li a7, SYS_kill
 698:	4899                	li	a7,6
 ecall
 69a:	00000073          	ecall
 ret
 69e:	8082                	ret

00000000000006a0 <exec>:
.global exec
exec:
 li a7, SYS_exec
 6a0:	489d                	li	a7,7
 ecall
 6a2:	00000073          	ecall
 ret
 6a6:	8082                	ret

00000000000006a8 <open>:
.global open
open:
 li a7, SYS_open
 6a8:	48bd                	li	a7,15
 ecall
 6aa:	00000073          	ecall
 ret
 6ae:	8082                	ret

00000000000006b0 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 6b0:	48c5                	li	a7,17
 ecall
 6b2:	00000073          	ecall
 ret
 6b6:	8082                	ret

00000000000006b8 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 6b8:	48c9                	li	a7,18
 ecall
 6ba:	00000073          	ecall
 ret
 6be:	8082                	ret

00000000000006c0 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 6c0:	48a1                	li	a7,8
 ecall
 6c2:	00000073          	ecall
 ret
 6c6:	8082                	ret

00000000000006c8 <link>:
.global link
link:
 li a7, SYS_link
 6c8:	48cd                	li	a7,19
 ecall
 6ca:	00000073          	ecall
 ret
 6ce:	8082                	ret

00000000000006d0 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 6d0:	48d1                	li	a7,20
 ecall
 6d2:	00000073          	ecall
 ret
 6d6:	8082                	ret

00000000000006d8 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 6d8:	48a5                	li	a7,9
 ecall
 6da:	00000073          	ecall
 ret
 6de:	8082                	ret

00000000000006e0 <dup>:
.global dup
dup:
 li a7, SYS_dup
 6e0:	48a9                	li	a7,10
 ecall
 6e2:	00000073          	ecall
 ret
 6e6:	8082                	ret

00000000000006e8 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 6e8:	48ad                	li	a7,11
 ecall
 6ea:	00000073          	ecall
 ret
 6ee:	8082                	ret

00000000000006f0 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 6f0:	48b1                	li	a7,12
 ecall
 6f2:	00000073          	ecall
 ret
 6f6:	8082                	ret

00000000000006f8 <pause>:
.global pause
pause:
 li a7, SYS_pause
 6f8:	48b5                	li	a7,13
 ecall
 6fa:	00000073          	ecall
 ret
 6fe:	8082                	ret

0000000000000700 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 700:	48b9                	li	a7,14
 ecall
 702:	00000073          	ecall
 ret
 706:	8082                	ret

0000000000000708 <sync>:
.global sync
sync:
 li a7, SYS_sync
 708:	48d9                	li	a7,22
 ecall
 70a:	00000073          	ecall
 ret
 70e:	8082                	ret

0000000000000710 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 710:	48e5                	li	a7,25
 ecall
 712:	00000073          	ecall
 ret
 716:	8082                	ret

0000000000000718 <trace>:
.global trace
trace:
 li a7, SYS_trace
 718:	48f1                	li	a7,28
 ecall
 71a:	00000073          	ecall
 ret
 71e:	8082                	ret

0000000000000720 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 720:	48e9                	li	a7,26
 ecall
 722:	00000073          	ecall
 ret
 726:	8082                	ret

0000000000000728 <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 728:	48ed                	li	a7,27
 ecall
 72a:	00000073          	ecall
 ret
 72e:	8082                	ret

0000000000000730 <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 730:	48dd                	li	a7,23
 ecall
 732:	00000073          	ecall
 ret
 736:	8082                	ret

0000000000000738 <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 738:	48e1                	li	a7,24
 ecall
 73a:	00000073          	ecall
 ret
 73e:	8082                	ret

0000000000000740 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 740:	1101                	addi	sp,sp,-32
 742:	ec06                	sd	ra,24(sp)
 744:	e822                	sd	s0,16(sp)
 746:	1000                	addi	s0,sp,32
 748:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 74c:	4605                	li	a2,1
 74e:	fef40593          	addi	a1,s0,-17
 752:	f37ff0ef          	jal	688 <write>
}
 756:	60e2                	ld	ra,24(sp)
 758:	6442                	ld	s0,16(sp)
 75a:	6105                	addi	sp,sp,32
 75c:	8082                	ret

000000000000075e <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 75e:	715d                	addi	sp,sp,-80
 760:	e486                	sd	ra,72(sp)
 762:	e0a2                	sd	s0,64(sp)
 764:	f84a                	sd	s2,48(sp)
 766:	0880                	addi	s0,sp,80
 768:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 76a:	c299                	beqz	a3,770 <printint+0x12>
 76c:	0805c363          	bltz	a1,7f2 <printint+0x94>
  neg = 0;
 770:	4881                	li	a7,0
 772:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 776:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 778:	00000517          	auipc	a0,0x0
 77c:	54850513          	addi	a0,a0,1352 # cc0 <digits>
 780:	883e                	mv	a6,a5
 782:	2785                	addiw	a5,a5,1
 784:	02c5f733          	remu	a4,a1,a2
 788:	972a                	add	a4,a4,a0
 78a:	00074703          	lbu	a4,0(a4)
 78e:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 792:	872e                	mv	a4,a1
 794:	02c5d5b3          	divu	a1,a1,a2
 798:	0685                	addi	a3,a3,1
 79a:	fec773e3          	bgeu	a4,a2,780 <printint+0x22>
  if (neg)
 79e:	00088b63          	beqz	a7,7b4 <printint+0x56>
    buf[i++] = '-';
 7a2:	fd078793          	addi	a5,a5,-48
 7a6:	97a2                	add	a5,a5,s0
 7a8:	02d00713          	li	a4,45
 7ac:	fee78423          	sb	a4,-24(a5)
 7b0:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 7b4:	02f05a63          	blez	a5,7e8 <printint+0x8a>
 7b8:	fc26                	sd	s1,56(sp)
 7ba:	f44e                	sd	s3,40(sp)
 7bc:	fb840713          	addi	a4,s0,-72
 7c0:	00f704b3          	add	s1,a4,a5
 7c4:	fff70993          	addi	s3,a4,-1
 7c8:	99be                	add	s3,s3,a5
 7ca:	37fd                	addiw	a5,a5,-1
 7cc:	1782                	slli	a5,a5,0x20
 7ce:	9381                	srli	a5,a5,0x20
 7d0:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 7d4:	fff4c583          	lbu	a1,-1(s1)
 7d8:	854a                	mv	a0,s2
 7da:	f67ff0ef          	jal	740 <putc>
  while (--i >= 0)
 7de:	14fd                	addi	s1,s1,-1
 7e0:	ff349ae3          	bne	s1,s3,7d4 <printint+0x76>
 7e4:	74e2                	ld	s1,56(sp)
 7e6:	79a2                	ld	s3,40(sp)
}
 7e8:	60a6                	ld	ra,72(sp)
 7ea:	6406                	ld	s0,64(sp)
 7ec:	7942                	ld	s2,48(sp)
 7ee:	6161                	addi	sp,sp,80
 7f0:	8082                	ret
    x = -xx;
 7f2:	40b005b3          	neg	a1,a1
    neg = 1;
 7f6:	4885                	li	a7,1
    x = -xx;
 7f8:	bfad                	j	772 <printint+0x14>

00000000000007fa <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 7fa:	711d                	addi	sp,sp,-96
 7fc:	ec86                	sd	ra,88(sp)
 7fe:	e8a2                	sd	s0,80(sp)
 800:	e0ca                	sd	s2,64(sp)
 802:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 804:	0005c903          	lbu	s2,0(a1)
 808:	28090663          	beqz	s2,a94 <vprintf+0x29a>
 80c:	e4a6                	sd	s1,72(sp)
 80e:	fc4e                	sd	s3,56(sp)
 810:	f852                	sd	s4,48(sp)
 812:	f456                	sd	s5,40(sp)
 814:	f05a                	sd	s6,32(sp)
 816:	ec5e                	sd	s7,24(sp)
 818:	e862                	sd	s8,16(sp)
 81a:	e466                	sd	s9,8(sp)
 81c:	8b2a                	mv	s6,a0
 81e:	8a2e                	mv	s4,a1
 820:	8bb2                	mv	s7,a2
  state = 0;
 822:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 824:	4481                	li	s1,0
 826:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 828:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 82c:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 830:	06c00c93          	li	s9,108
 834:	a005                	j	854 <vprintf+0x5a>
        putc(fd, c0);
 836:	85ca                	mv	a1,s2
 838:	855a                	mv	a0,s6
 83a:	f07ff0ef          	jal	740 <putc>
 83e:	a019                	j	844 <vprintf+0x4a>
    } else if (state == '%') {
 840:	03598263          	beq	s3,s5,864 <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 844:	2485                	addiw	s1,s1,1
 846:	8726                	mv	a4,s1
 848:	009a07b3          	add	a5,s4,s1
 84c:	0007c903          	lbu	s2,0(a5)
 850:	22090a63          	beqz	s2,a84 <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 854:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 858:	fe0994e3          	bnez	s3,840 <vprintf+0x46>
      if (c0 == '%') {
 85c:	fd579de3          	bne	a5,s5,836 <vprintf+0x3c>
        state = '%';
 860:	89be                	mv	s3,a5
 862:	b7cd                	j	844 <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 864:	00ea06b3          	add	a3,s4,a4
 868:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 86c:	8636                	mv	a2,a3
      if (c1)
 86e:	c681                	beqz	a3,876 <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 870:	9752                	add	a4,a4,s4
 872:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 876:	05878363          	beq	a5,s8,8bc <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 87a:	05978d63          	beq	a5,s9,8d4 <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 87e:	07500713          	li	a4,117
 882:	0ee78763          	beq	a5,a4,970 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 886:	07800713          	li	a4,120
 88a:	12e78963          	beq	a5,a4,9bc <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 88e:	07000713          	li	a4,112
 892:	14e78e63          	beq	a5,a4,9ee <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 896:	06300713          	li	a4,99
 89a:	18e78e63          	beq	a5,a4,a36 <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 89e:	07300713          	li	a4,115
 8a2:	1ae78463          	beq	a5,a4,a4a <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 8a6:	02500713          	li	a4,37
 8aa:	04e79563          	bne	a5,a4,8f4 <vprintf+0xfa>
        putc(fd, '%');
 8ae:	02500593          	li	a1,37
 8b2:	855a                	mv	a0,s6
 8b4:	e8dff0ef          	jal	740 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 8b8:	4981                	li	s3,0
 8ba:	b769                	j	844 <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 8bc:	008b8913          	addi	s2,s7,8
 8c0:	4685                	li	a3,1
 8c2:	4629                	li	a2,10
 8c4:	000ba583          	lw	a1,0(s7)
 8c8:	855a                	mv	a0,s6
 8ca:	e95ff0ef          	jal	75e <printint>
 8ce:	8bca                	mv	s7,s2
      state = 0;
 8d0:	4981                	li	s3,0
 8d2:	bf8d                	j	844 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 8d4:	06400793          	li	a5,100
 8d8:	02f68963          	beq	a3,a5,90a <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 8dc:	06c00793          	li	a5,108
 8e0:	04f68263          	beq	a3,a5,924 <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 8e4:	07500793          	li	a5,117
 8e8:	0af68063          	beq	a3,a5,988 <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 8ec:	07800793          	li	a5,120
 8f0:	0ef68263          	beq	a3,a5,9d4 <vprintf+0x1da>
        putc(fd, '%');
 8f4:	02500593          	li	a1,37
 8f8:	855a                	mv	a0,s6
 8fa:	e47ff0ef          	jal	740 <putc>
        putc(fd, c0);
 8fe:	85ca                	mv	a1,s2
 900:	855a                	mv	a0,s6
 902:	e3fff0ef          	jal	740 <putc>
      state = 0;
 906:	4981                	li	s3,0
 908:	bf35                	j	844 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 90a:	008b8913          	addi	s2,s7,8
 90e:	4685                	li	a3,1
 910:	4629                	li	a2,10
 912:	000bb583          	ld	a1,0(s7)
 916:	855a                	mv	a0,s6
 918:	e47ff0ef          	jal	75e <printint>
        i += 1;
 91c:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 91e:	8bca                	mv	s7,s2
      state = 0;
 920:	4981                	li	s3,0
        i += 1;
 922:	b70d                	j	844 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 924:	06400793          	li	a5,100
 928:	02f60763          	beq	a2,a5,956 <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 92c:	07500793          	li	a5,117
 930:	06f60963          	beq	a2,a5,9a2 <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 934:	07800793          	li	a5,120
 938:	faf61ee3          	bne	a2,a5,8f4 <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 93c:	008b8913          	addi	s2,s7,8
 940:	4681                	li	a3,0
 942:	4641                	li	a2,16
 944:	000bb583          	ld	a1,0(s7)
 948:	855a                	mv	a0,s6
 94a:	e15ff0ef          	jal	75e <printint>
        i += 2;
 94e:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 950:	8bca                	mv	s7,s2
      state = 0;
 952:	4981                	li	s3,0
        i += 2;
 954:	bdc5                	j	844 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 956:	008b8913          	addi	s2,s7,8
 95a:	4685                	li	a3,1
 95c:	4629                	li	a2,10
 95e:	000bb583          	ld	a1,0(s7)
 962:	855a                	mv	a0,s6
 964:	dfbff0ef          	jal	75e <printint>
        i += 2;
 968:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 96a:	8bca                	mv	s7,s2
      state = 0;
 96c:	4981                	li	s3,0
        i += 2;
 96e:	bdd9                	j	844 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 970:	008b8913          	addi	s2,s7,8
 974:	4681                	li	a3,0
 976:	4629                	li	a2,10
 978:	000be583          	lwu	a1,0(s7)
 97c:	855a                	mv	a0,s6
 97e:	de1ff0ef          	jal	75e <printint>
 982:	8bca                	mv	s7,s2
      state = 0;
 984:	4981                	li	s3,0
 986:	bd7d                	j	844 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 988:	008b8913          	addi	s2,s7,8
 98c:	4681                	li	a3,0
 98e:	4629                	li	a2,10
 990:	000bb583          	ld	a1,0(s7)
 994:	855a                	mv	a0,s6
 996:	dc9ff0ef          	jal	75e <printint>
        i += 1;
 99a:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 99c:	8bca                	mv	s7,s2
      state = 0;
 99e:	4981                	li	s3,0
        i += 1;
 9a0:	b555                	j	844 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 9a2:	008b8913          	addi	s2,s7,8
 9a6:	4681                	li	a3,0
 9a8:	4629                	li	a2,10
 9aa:	000bb583          	ld	a1,0(s7)
 9ae:	855a                	mv	a0,s6
 9b0:	dafff0ef          	jal	75e <printint>
        i += 2;
 9b4:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 9b6:	8bca                	mv	s7,s2
      state = 0;
 9b8:	4981                	li	s3,0
        i += 2;
 9ba:	b569                	j	844 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 9bc:	008b8913          	addi	s2,s7,8
 9c0:	4681                	li	a3,0
 9c2:	4641                	li	a2,16
 9c4:	000be583          	lwu	a1,0(s7)
 9c8:	855a                	mv	a0,s6
 9ca:	d95ff0ef          	jal	75e <printint>
 9ce:	8bca                	mv	s7,s2
      state = 0;
 9d0:	4981                	li	s3,0
 9d2:	bd8d                	j	844 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 9d4:	008b8913          	addi	s2,s7,8
 9d8:	4681                	li	a3,0
 9da:	4641                	li	a2,16
 9dc:	000bb583          	ld	a1,0(s7)
 9e0:	855a                	mv	a0,s6
 9e2:	d7dff0ef          	jal	75e <printint>
        i += 1;
 9e6:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 9e8:	8bca                	mv	s7,s2
      state = 0;
 9ea:	4981                	li	s3,0
        i += 1;
 9ec:	bda1                	j	844 <vprintf+0x4a>
 9ee:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 9f0:	008b8d13          	addi	s10,s7,8
 9f4:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 9f8:	03000593          	li	a1,48
 9fc:	855a                	mv	a0,s6
 9fe:	d43ff0ef          	jal	740 <putc>
  putc(fd, 'x');
 a02:	07800593          	li	a1,120
 a06:	855a                	mv	a0,s6
 a08:	d39ff0ef          	jal	740 <putc>
 a0c:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 a0e:	00000b97          	auipc	s7,0x0
 a12:	2b2b8b93          	addi	s7,s7,690 # cc0 <digits>
 a16:	03c9d793          	srli	a5,s3,0x3c
 a1a:	97de                	add	a5,a5,s7
 a1c:	0007c583          	lbu	a1,0(a5)
 a20:	855a                	mv	a0,s6
 a22:	d1fff0ef          	jal	740 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 a26:	0992                	slli	s3,s3,0x4
 a28:	397d                	addiw	s2,s2,-1
 a2a:	fe0916e3          	bnez	s2,a16 <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 a2e:	8bea                	mv	s7,s10
      state = 0;
 a30:	4981                	li	s3,0
 a32:	6d02                	ld	s10,0(sp)
 a34:	bd01                	j	844 <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 a36:	008b8913          	addi	s2,s7,8
 a3a:	000bc583          	lbu	a1,0(s7)
 a3e:	855a                	mv	a0,s6
 a40:	d01ff0ef          	jal	740 <putc>
 a44:	8bca                	mv	s7,s2
      state = 0;
 a46:	4981                	li	s3,0
 a48:	bbf5                	j	844 <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 a4a:	008b8993          	addi	s3,s7,8
 a4e:	000bb903          	ld	s2,0(s7)
 a52:	00090f63          	beqz	s2,a70 <vprintf+0x276>
        for (; *s; s++)
 a56:	00094583          	lbu	a1,0(s2)
 a5a:	c195                	beqz	a1,a7e <vprintf+0x284>
          putc(fd, *s);
 a5c:	855a                	mv	a0,s6
 a5e:	ce3ff0ef          	jal	740 <putc>
        for (; *s; s++)
 a62:	0905                	addi	s2,s2,1
 a64:	00094583          	lbu	a1,0(s2)
 a68:	f9f5                	bnez	a1,a5c <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 a6a:	8bce                	mv	s7,s3
      state = 0;
 a6c:	4981                	li	s3,0
 a6e:	bbd9                	j	844 <vprintf+0x4a>
          s = "(null)";
 a70:	00000917          	auipc	s2,0x0
 a74:	24890913          	addi	s2,s2,584 # cb8 <malloc+0x13c>
        for (; *s; s++)
 a78:	02800593          	li	a1,40
 a7c:	b7c5                	j	a5c <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 a7e:	8bce                	mv	s7,s3
      state = 0;
 a80:	4981                	li	s3,0
 a82:	b3c9                	j	844 <vprintf+0x4a>
 a84:	64a6                	ld	s1,72(sp)
 a86:	79e2                	ld	s3,56(sp)
 a88:	7a42                	ld	s4,48(sp)
 a8a:	7aa2                	ld	s5,40(sp)
 a8c:	7b02                	ld	s6,32(sp)
 a8e:	6be2                	ld	s7,24(sp)
 a90:	6c42                	ld	s8,16(sp)
 a92:	6ca2                	ld	s9,8(sp)
    }
  }
}
 a94:	60e6                	ld	ra,88(sp)
 a96:	6446                	ld	s0,80(sp)
 a98:	6906                	ld	s2,64(sp)
 a9a:	6125                	addi	sp,sp,96
 a9c:	8082                	ret

0000000000000a9e <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 a9e:	715d                	addi	sp,sp,-80
 aa0:	ec06                	sd	ra,24(sp)
 aa2:	e822                	sd	s0,16(sp)
 aa4:	1000                	addi	s0,sp,32
 aa6:	e010                	sd	a2,0(s0)
 aa8:	e414                	sd	a3,8(s0)
 aaa:	e818                	sd	a4,16(s0)
 aac:	ec1c                	sd	a5,24(s0)
 aae:	03043023          	sd	a6,32(s0)
 ab2:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 ab6:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 aba:	8622                	mv	a2,s0
 abc:	d3fff0ef          	jal	7fa <vprintf>
}
 ac0:	60e2                	ld	ra,24(sp)
 ac2:	6442                	ld	s0,16(sp)
 ac4:	6161                	addi	sp,sp,80
 ac6:	8082                	ret

0000000000000ac8 <printf>:

void
printf(const char *fmt, ...)
{
 ac8:	711d                	addi	sp,sp,-96
 aca:	ec06                	sd	ra,24(sp)
 acc:	e822                	sd	s0,16(sp)
 ace:	1000                	addi	s0,sp,32
 ad0:	e40c                	sd	a1,8(s0)
 ad2:	e810                	sd	a2,16(s0)
 ad4:	ec14                	sd	a3,24(s0)
 ad6:	f018                	sd	a4,32(s0)
 ad8:	f41c                	sd	a5,40(s0)
 ada:	03043823          	sd	a6,48(s0)
 ade:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 ae2:	00840613          	addi	a2,s0,8
 ae6:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 aea:	85aa                	mv	a1,a0
 aec:	4505                	li	a0,1
 aee:	d0dff0ef          	jal	7fa <vprintf>
}
 af2:	60e2                	ld	ra,24(sp)
 af4:	6442                	ld	s0,16(sp)
 af6:	6125                	addi	sp,sp,96
 af8:	8082                	ret

0000000000000afa <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 afa:	1141                	addi	sp,sp,-16
 afc:	e422                	sd	s0,8(sp)
 afe:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 b00:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b04:	00001797          	auipc	a5,0x1
 b08:	5047b783          	ld	a5,1284(a5) # 2008 <freep>
 b0c:	a02d                	j	b36 <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 b0e:	4618                	lw	a4,8(a2)
 b10:	9f2d                	addw	a4,a4,a1
 b12:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 b16:	6398                	ld	a4,0(a5)
 b18:	6310                	ld	a2,0(a4)
 b1a:	a83d                	j	b58 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 b1c:	ff852703          	lw	a4,-8(a0)
 b20:	9f31                	addw	a4,a4,a2
 b22:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 b24:	ff053683          	ld	a3,-16(a0)
 b28:	a091                	j	b6c <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b2a:	6398                	ld	a4,0(a5)
 b2c:	00e7e463          	bltu	a5,a4,b34 <free+0x3a>
 b30:	00e6ea63          	bltu	a3,a4,b44 <free+0x4a>
{
 b34:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b36:	fed7fae3          	bgeu	a5,a3,b2a <free+0x30>
 b3a:	6398                	ld	a4,0(a5)
 b3c:	00e6e463          	bltu	a3,a4,b44 <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b40:	fee7eae3          	bltu	a5,a4,b34 <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 b44:	ff852583          	lw	a1,-8(a0)
 b48:	6390                	ld	a2,0(a5)
 b4a:	02059813          	slli	a6,a1,0x20
 b4e:	01c85713          	srli	a4,a6,0x1c
 b52:	9736                	add	a4,a4,a3
 b54:	fae60de3          	beq	a2,a4,b0e <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 b58:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 b5c:	4790                	lw	a2,8(a5)
 b5e:	02061593          	slli	a1,a2,0x20
 b62:	01c5d713          	srli	a4,a1,0x1c
 b66:	973e                	add	a4,a4,a5
 b68:	fae68ae3          	beq	a3,a4,b1c <free+0x22>
    p->s.ptr = bp->s.ptr;
 b6c:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 b6e:	00001717          	auipc	a4,0x1
 b72:	48f73d23          	sd	a5,1178(a4) # 2008 <freep>
}
 b76:	6422                	ld	s0,8(sp)
 b78:	0141                	addi	sp,sp,16
 b7a:	8082                	ret

0000000000000b7c <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 b7c:	7139                	addi	sp,sp,-64
 b7e:	fc06                	sd	ra,56(sp)
 b80:	f822                	sd	s0,48(sp)
 b82:	f426                	sd	s1,40(sp)
 b84:	ec4e                	sd	s3,24(sp)
 b86:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 b88:	02051493          	slli	s1,a0,0x20
 b8c:	9081                	srli	s1,s1,0x20
 b8e:	04bd                	addi	s1,s1,15
 b90:	8091                	srli	s1,s1,0x4
 b92:	0014899b          	addiw	s3,s1,1
 b96:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 b98:	00001517          	auipc	a0,0x1
 b9c:	47053503          	ld	a0,1136(a0) # 2008 <freep>
 ba0:	c915                	beqz	a0,bd4 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 ba2:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 ba4:	4798                	lw	a4,8(a5)
 ba6:	08977a63          	bgeu	a4,s1,c3a <malloc+0xbe>
 baa:	f04a                	sd	s2,32(sp)
 bac:	e852                	sd	s4,16(sp)
 bae:	e456                	sd	s5,8(sp)
 bb0:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 bb2:	8a4e                	mv	s4,s3
 bb4:	0009871b          	sext.w	a4,s3
 bb8:	6685                	lui	a3,0x1
 bba:	00d77363          	bgeu	a4,a3,bc0 <malloc+0x44>
 bbe:	6a05                	lui	s4,0x1
 bc0:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 bc4:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 bc8:	00001917          	auipc	s2,0x1
 bcc:	44090913          	addi	s2,s2,1088 # 2008 <freep>
  if (p == SBRK_ERROR)
 bd0:	5afd                	li	s5,-1
 bd2:	a081                	j	c12 <malloc+0x96>
 bd4:	f04a                	sd	s2,32(sp)
 bd6:	e852                	sd	s4,16(sp)
 bd8:	e456                	sd	s5,8(sp)
 bda:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 bdc:	00012797          	auipc	a5,0x12
 be0:	87478793          	addi	a5,a5,-1932 # 12450 <base>
 be4:	00001717          	auipc	a4,0x1
 be8:	42f73223          	sd	a5,1060(a4) # 2008 <freep>
 bec:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 bee:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 bf2:	b7c1                	j	bb2 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 bf4:	6398                	ld	a4,0(a5)
 bf6:	e118                	sd	a4,0(a0)
 bf8:	a8a9                	j	c52 <malloc+0xd6>
  hp->s.size = nu;
 bfa:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 bfe:	0541                	addi	a0,a0,16
 c00:	efbff0ef          	jal	afa <free>
  return freep;
 c04:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 c08:	c12d                	beqz	a0,c6a <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 c0a:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 c0c:	4798                	lw	a4,8(a5)
 c0e:	02977263          	bgeu	a4,s1,c32 <malloc+0xb6>
    if (p == freep)
 c12:	00093703          	ld	a4,0(s2)
 c16:	853e                	mv	a0,a5
 c18:	fef719e3          	bne	a4,a5,c0a <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 c1c:	8552                	mv	a0,s4
 c1e:	a17ff0ef          	jal	634 <sbrk>
  if (p == SBRK_ERROR)
 c22:	fd551ce3          	bne	a0,s5,bfa <malloc+0x7e>
        return 0;
 c26:	4501                	li	a0,0
 c28:	7902                	ld	s2,32(sp)
 c2a:	6a42                	ld	s4,16(sp)
 c2c:	6aa2                	ld	s5,8(sp)
 c2e:	6b02                	ld	s6,0(sp)
 c30:	a03d                	j	c5e <malloc+0xe2>
 c32:	7902                	ld	s2,32(sp)
 c34:	6a42                	ld	s4,16(sp)
 c36:	6aa2                	ld	s5,8(sp)
 c38:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 c3a:	fae48de3          	beq	s1,a4,bf4 <malloc+0x78>
        p->s.size -= nunits;
 c3e:	4137073b          	subw	a4,a4,s3
 c42:	c798                	sw	a4,8(a5)
        p += p->s.size;
 c44:	02071693          	slli	a3,a4,0x20
 c48:	01c6d713          	srli	a4,a3,0x1c
 c4c:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 c4e:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 c52:	00001717          	auipc	a4,0x1
 c56:	3aa73b23          	sd	a0,950(a4) # 2008 <freep>
      return (void *)(p + 1);
 c5a:	01078513          	addi	a0,a5,16
  }
}
 c5e:	70e2                	ld	ra,56(sp)
 c60:	7442                	ld	s0,48(sp)
 c62:	74a2                	ld	s1,40(sp)
 c64:	69e2                	ld	s3,24(sp)
 c66:	6121                	addi	sp,sp,64
 c68:	8082                	ret
 c6a:	7902                	ld	s2,32(sp)
 c6c:	6a42                	ld	s4,16(sp)
 c6e:	6aa2                	ld	s5,8(sp)
 c70:	6b02                	ld	s6,0(sp)
 c72:	b7f5                	j	c5e <malloc+0xe2>
