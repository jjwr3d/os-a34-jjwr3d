
user/_kill:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:
#include "kernel/stat.h"
#include "user/user.h"

int
main(int argc, char **argv)
{
   0:	1101                	addi	sp,sp,-32
   2:	ec06                	sd	ra,24(sp)
   4:	e822                	sd	s0,16(sp)
   6:	1000                	addi	s0,sp,32
  int i;

  if (argc < 2) {
   8:	4785                	li	a5,1
   a:	02a7d963          	bge	a5,a0,3c <main+0x3c>
   e:	e426                	sd	s1,8(sp)
  10:	e04a                	sd	s2,0(sp)
  12:	00858493          	addi	s1,a1,8
  16:	ffe5091b          	addiw	s2,a0,-2
  1a:	02091793          	slli	a5,s2,0x20
  1e:	01d7d913          	srli	s2,a5,0x1d
  22:	05c1                	addi	a1,a1,16
  24:	992e                	add	s2,s2,a1
    fprintf(2, "usage: kill pid...\n");
    exit(1);
  }
  for (i = 1; i < argc; i++)
    kill(atoi(argv[i]));
  26:	6088                	ld	a0,0(s1)
  28:	50c000ef          	jal	534 <atoi>
  2c:	65a000ef          	jal	686 <kill>
  for (i = 1; i < argc; i++)
  30:	04a1                	addi	s1,s1,8
  32:	ff249ae3          	bne	s1,s2,26 <main+0x26>
  exit(0);
  36:	4501                	li	a0,0
  38:	61e000ef          	jal	656 <exit>
  3c:	e426                	sd	s1,8(sp)
  3e:	e04a                	sd	s2,0(sp)
    fprintf(2, "usage: kill pid...\n");
  40:	00001597          	auipc	a1,0x1
  44:	c3058593          	addi	a1,a1,-976 # c70 <malloc+0x106>
  48:	4509                	li	a0,2
  4a:	243000ef          	jal	a8c <fprintf>
    exit(1);
  4e:	4505                	li	a0,1
  50:	606000ef          	jal	656 <exit>

0000000000000054 <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
  54:	1141                	addi	sp,sp,-16
  56:	e422                	sd	s0,8(sp)
  58:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
  5a:	00004797          	auipc	a5,0x4
  5e:	0207af23          	sw	zero,62(a5) # 4098 <threads+0x2088>
  62:	00006797          	auipc	a5,0x6
  66:	0a07af23          	sw	zero,190(a5) # 6120 <threads+0x4110>
  6a:	00008797          	auipc	a5,0x8
  6e:	1207af23          	sw	zero,318(a5) # 81a8 <threads+0x6198>
  72:	0000a797          	auipc	a5,0xa
  76:	1a07af23          	sw	zero,446(a5) # a230 <threads+0x8220>
  7a:	0000c797          	auipc	a5,0xc
  7e:	2207af23          	sw	zero,574(a5) # c2b8 <threads+0xa2a8>
  82:	0000e797          	auipc	a5,0xe
  86:	2a07af23          	sw	zero,702(a5) # e340 <threads+0xc330>
  8a:	00010797          	auipc	a5,0x10
  8e:	3207af23          	sw	zero,830(a5) # 103c8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
  92:	4785                	li	a5,1
  94:	00002717          	auipc	a4,0x2
  98:	f6f72e23          	sw	a5,-132(a4) # 2010 <threads>
  current_tid = 0;
  9c:	00002797          	auipc	a5,0x2
  a0:	f607a223          	sw	zero,-156(a5) # 2000 <current_tid>
}
  a4:	6422                	ld	s0,8(sp)
  a6:	0141                	addi	sp,sp,16
  a8:	8082                	ret

00000000000000aa <thread_self>:

int
thread_self(void)
{
  aa:	1141                	addi	sp,sp,-16
  ac:	e422                	sd	s0,8(sp)
  ae:	0800                	addi	s0,sp,16
  return current_tid;
}
  b0:	00002517          	auipc	a0,0x2
  b4:	f5052503          	lw	a0,-176(a0) # 2000 <current_tid>
  b8:	6422                	ld	s0,8(sp)
  ba:	0141                	addi	sp,sp,16
  bc:	8082                	ret

00000000000000be <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
  be:	7139                	addi	sp,sp,-64
  c0:	fc06                	sd	ra,56(sp)
  c2:	f822                	sd	s0,48(sp)
  c4:	f426                	sd	s1,40(sp)
  c6:	f04a                	sd	s2,32(sp)
  c8:	ec4e                	sd	s3,24(sp)
  ca:	e852                	sd	s4,16(sp)
  cc:	e456                	sd	s5,8(sp)
  ce:	e05a                	sd	s6,0(sp)
  d0:	0080                	addi	s0,sp,64
  d2:	8aaa                	mv	s5,a0
  d4:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
  d6:	00004797          	auipc	a5,0x4
  da:	fc278793          	addi	a5,a5,-62 # 4098 <threads+0x2088>
  de:	4485                	li	s1,1
  e0:	6689                	lui	a3,0x2
  e2:	08868693          	addi	a3,a3,136 # 2088 <threads+0x78>
  e6:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
  e8:	4398                	lw	a4,0(a5)
  ea:	c719                	beqz	a4,f8 <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
  ec:	2485                	addiw	s1,s1,1
  ee:	97b6                	add	a5,a5,a3
  f0:	fec49ce3          	bne	s1,a2,e8 <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
  f4:	54fd                	li	s1,-1
  f6:	a0b9                	j	144 <thread_create+0x86>
  if (tid < 0) {
  f8:	0604c163          	bltz	s1,15a <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
  fc:	6989                	lui	s3,0x2
  fe:	08898993          	addi	s3,s3,136 # 2088 <threads+0x78>
 102:	03348933          	mul	s2,s1,s3
 106:	00890513          	addi	a0,s2,8
 10a:	00002a17          	auipc	s4,0x2
 10e:	f06a0a13          	addi	s4,s4,-250 # 2010 <threads>
 112:	07000613          	li	a2,112
 116:	4581                	li	a1,0
 118:	9552                	add	a0,a0,s4
 11a:	32a000ef          	jal	444 <memset>
  t->fn = fn;
 11e:	012a07b3          	add	a5,s4,s2
 122:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 126:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 12a:	994e                	add	s2,s2,s3
 12c:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 12e:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 132:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 136:	00000717          	auipc	a4,0x0
 13a:	12070713          	addi	a4,a4,288 # 256 <thread_entry>
 13e:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 140:	4709                	li	a4,2
 142:	c398                	sw	a4,0(a5)

  return tid;
}
 144:	8526                	mv	a0,s1
 146:	70e2                	ld	ra,56(sp)
 148:	7442                	ld	s0,48(sp)
 14a:	74a2                	ld	s1,40(sp)
 14c:	7902                	ld	s2,32(sp)
 14e:	69e2                	ld	s3,24(sp)
 150:	6a42                	ld	s4,16(sp)
 152:	6aa2                	ld	s5,8(sp)
 154:	6b02                	ld	s6,0(sp)
 156:	6121                	addi	sp,sp,64
 158:	8082                	ret
    return -1;
 15a:	54fd                	li	s1,-1
 15c:	b7e5                	j	144 <thread_create+0x86>

000000000000015e <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 15e:	00002817          	auipc	a6,0x2
 162:	ea282803          	lw	a6,-350(a6) # 2000 <current_tid>
 166:	0018071b          	addiw	a4,a6,1
 16a:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 16e:	00002897          	auipc	a7,0x2
 172:	ea288893          	addi	a7,a7,-350 # 2010 <threads>
 176:	6609                	lui	a2,0x2
 178:	08860613          	addi	a2,a2,136 # 2088 <threads+0x78>
 17c:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 17e:	41f7569b          	sraiw	a3,a4,0x1f
 182:	01d6d69b          	srliw	a3,a3,0x1d
 186:	00e687bb          	addw	a5,a3,a4
 18a:	8b9d                	andi	a5,a5,7
 18c:	9f95                	subw	a5,a5,a3
 18e:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 192:	02c586b3          	mul	a3,a1,a2
 196:	96c6                	add	a3,a3,a7
 198:	4294                	lw	a3,0(a3)
 19a:	00a68663          	beq	a3,a0,1a6 <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 19e:	2705                	addiw	a4,a4,1
 1a0:	fc671fe3          	bne	a4,t1,17e <thread_yield+0x20>
 1a4:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 1a6:	0605ce63          	bltz	a1,222 <thread_yield+0xc4>
{
 1aa:	1141                	addi	sp,sp,-16
 1ac:	e406                	sd	ra,8(sp)
 1ae:	e022                	sd	s0,0(sp)
 1b0:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 1b2:	6709                	lui	a4,0x2
 1b4:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 1b8:	02e80733          	mul	a4,a6,a4
 1bc:	00002697          	auipc	a3,0x2
 1c0:	e5468693          	addi	a3,a3,-428 # 2010 <threads>
 1c4:	9736                	add	a4,a4,a3
 1c6:	4314                	lw	a3,0(a4)
 1c8:	4705                	li	a4,1
 1ca:	02e68f63          	beq	a3,a4,208 <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 1ce:	00002517          	auipc	a0,0x2
 1d2:	e4250513          	addi	a0,a0,-446 # 2010 <threads>
 1d6:	6709                	lui	a4,0x2
 1d8:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 1dc:	02e585b3          	mul	a1,a1,a4
 1e0:	00b506b3          	add	a3,a0,a1
 1e4:	4605                	li	a2,1
 1e6:	c290                	sw	a2,0(a3)
  current_tid = next;
 1e8:	00002697          	auipc	a3,0x2
 1ec:	e0f6ac23          	sw	a5,-488(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 1f0:	05a1                	addi	a1,a1,8
 1f2:	02e80833          	mul	a6,a6,a4
 1f6:	0821                	addi	a6,a6,8
 1f8:	95aa                	add	a1,a1,a0
 1fa:	9542                	add	a0,a0,a6
 1fc:	15c000ef          	jal	358 <thread_switch>
}
 200:	60a2                	ld	ra,8(sp)
 202:	6402                	ld	s0,0(sp)
 204:	0141                	addi	sp,sp,16
 206:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 208:	6709                	lui	a4,0x2
 20a:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 20e:	02e80733          	mul	a4,a6,a4
 212:	00002697          	auipc	a3,0x2
 216:	dfe68693          	addi	a3,a3,-514 # 2010 <threads>
 21a:	9736                	add	a4,a4,a3
 21c:	4689                	li	a3,2
 21e:	c314                	sw	a3,0(a4)
 220:	b77d                	j	1ce <thread_yield+0x70>
 222:	8082                	ret

0000000000000224 <thread_exit>:

void
thread_exit(void)
{
 224:	1141                	addi	sp,sp,-16
 226:	e406                	sd	ra,8(sp)
 228:	e022                	sd	s0,0(sp)
 22a:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 22c:	00002717          	auipc	a4,0x2
 230:	dd472703          	lw	a4,-556(a4) # 2000 <current_tid>
 234:	6789                	lui	a5,0x2
 236:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 23a:	02f70733          	mul	a4,a4,a5
 23e:	00002797          	auipc	a5,0x2
 242:	dd278793          	addi	a5,a5,-558 # 2010 <threads>
 246:	97ba                	add	a5,a5,a4
 248:	470d                	li	a4,3
 24a:	c398                	sw	a4,0(a5)
  thread_yield();
 24c:	f13ff0ef          	jal	15e <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 250:	4501                	li	a0,0
 252:	404000ef          	jal	656 <exit>

0000000000000256 <thread_entry>:
{
 256:	1141                	addi	sp,sp,-16
 258:	e406                	sd	ra,8(sp)
 25a:	e022                	sd	s0,0(sp)
 25c:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 25e:	00002717          	auipc	a4,0x2
 262:	da272703          	lw	a4,-606(a4) # 2000 <current_tid>
  t->fn(t->arg);
 266:	6789                	lui	a5,0x2
 268:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 26c:	02f70733          	mul	a4,a4,a5
 270:	00002797          	auipc	a5,0x2
 274:	da078793          	addi	a5,a5,-608 # 2010 <threads>
 278:	97ba                	add	a5,a5,a4
 27a:	7fb8                	ld	a4,120(a5)
 27c:	63c8                	ld	a0,128(a5)
 27e:	9702                	jalr	a4
  thread_exit();
 280:	fa5ff0ef          	jal	224 <thread_exit>

0000000000000284 <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 284:	479d                	li	a5,7
 286:	08a7e363          	bltu	a5,a0,30c <thread_join+0x88>
{
 28a:	7179                	addi	sp,sp,-48
 28c:	f406                	sd	ra,40(sp)
 28e:	f022                	sd	s0,32(sp)
 290:	e44e                	sd	s3,8(sp)
 292:	1800                	addi	s0,sp,48
 294:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 296:	00002797          	auipc	a5,0x2
 29a:	d6a7a783          	lw	a5,-662(a5) # 2000 <current_tid>
 29e:	06a78963          	beq	a5,a0,310 <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 2a2:	6789                	lui	a5,0x2
 2a4:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 2a8:	02f507b3          	mul	a5,a0,a5
 2ac:	00002717          	auipc	a4,0x2
 2b0:	d6470713          	addi	a4,a4,-668 # 2010 <threads>
 2b4:	97ba                	add	a5,a5,a4
 2b6:	439c                	lw	a5,0(a5)
 2b8:	cfb1                	beqz	a5,314 <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 2ba:	470d                	li	a4,3
 2bc:	02e78663          	beq	a5,a4,2e8 <thread_join+0x64>
 2c0:	ec26                	sd	s1,24(sp)
 2c2:	e84a                	sd	s2,16(sp)
 2c4:	6789                	lui	a5,0x2
 2c6:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 2ca:	02f507b3          	mul	a5,a0,a5
 2ce:	00002497          	auipc	s1,0x2
 2d2:	d4248493          	addi	s1,s1,-702 # 2010 <threads>
 2d6:	94be                	add	s1,s1,a5
 2d8:	490d                	li	s2,3
    thread_yield();
 2da:	e85ff0ef          	jal	15e <thread_yield>
  while (threads[tid].state != T_EXITED) {
 2de:	409c                	lw	a5,0(s1)
 2e0:	ff279de3          	bne	a5,s2,2da <thread_join+0x56>
 2e4:	64e2                	ld	s1,24(sp)
 2e6:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 2e8:	6789                	lui	a5,0x2
 2ea:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 2ee:	02f989b3          	mul	s3,s3,a5
 2f2:	00002797          	auipc	a5,0x2
 2f6:	d1e78793          	addi	a5,a5,-738 # 2010 <threads>
 2fa:	97ce                	add	a5,a5,s3
 2fc:	0007a023          	sw	zero,0(a5)
  return 0;
 300:	4501                	li	a0,0
}
 302:	70a2                	ld	ra,40(sp)
 304:	7402                	ld	s0,32(sp)
 306:	69a2                	ld	s3,8(sp)
 308:	6145                	addi	sp,sp,48
 30a:	8082                	ret
    return -1;
 30c:	557d                	li	a0,-1
}
 30e:	8082                	ret
    return -1;
 310:	557d                	li	a0,-1
 312:	bfc5                	j	302 <thread_join+0x7e>
    return -1;
 314:	557d                	li	a0,-1
 316:	b7f5                	j	302 <thread_join+0x7e>

0000000000000318 <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 318:	1101                	addi	sp,sp,-32
 31a:	ec06                	sd	ra,24(sp)
 31c:	e822                	sd	s0,16(sp)
 31e:	e426                	sd	s1,8(sp)
 320:	e04a                	sd	s2,0(sp)
 322:	1000                	addi	s0,sp,32
 324:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 326:	4905                	li	s2,1
 328:	a019                	j	32e <mutex_lock+0x16>
    thread_yield();
 32a:	e35ff0ef          	jal	15e <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 32e:	87ca                	mv	a5,s2
 330:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 334:	2781                	sext.w	a5,a5
 336:	fbf5                	bnez	a5,32a <mutex_lock+0x12>
  }
}
 338:	60e2                	ld	ra,24(sp)
 33a:	6442                	ld	s0,16(sp)
 33c:	64a2                	ld	s1,8(sp)
 33e:	6902                	ld	s2,0(sp)
 340:	6105                	addi	sp,sp,32
 342:	8082                	ret

0000000000000344 <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 344:	1141                	addi	sp,sp,-16
 346:	e422                	sd	s0,8(sp)
 348:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 34a:	0310000f          	fence	rw,w
 34e:	00052023          	sw	zero,0(a0)
}
 352:	6422                	ld	s0,8(sp)
 354:	0141                	addi	sp,sp,16
 356:	8082                	ret

0000000000000358 <thread_switch>:
 358:	00153023          	sd	ra,0(a0)
 35c:	00253423          	sd	sp,8(a0)
 360:	e900                	sd	s0,16(a0)
 362:	ed04                	sd	s1,24(a0)
 364:	03253023          	sd	s2,32(a0)
 368:	03353423          	sd	s3,40(a0)
 36c:	03453823          	sd	s4,48(a0)
 370:	03553c23          	sd	s5,56(a0)
 374:	05653023          	sd	s6,64(a0)
 378:	05753423          	sd	s7,72(a0)
 37c:	05853823          	sd	s8,80(a0)
 380:	05953c23          	sd	s9,88(a0)
 384:	07a53023          	sd	s10,96(a0)
 388:	07b53423          	sd	s11,104(a0)
 38c:	0005b083          	ld	ra,0(a1)
 390:	0085b103          	ld	sp,8(a1)
 394:	6980                	ld	s0,16(a1)
 396:	6d84                	ld	s1,24(a1)
 398:	0205b903          	ld	s2,32(a1)
 39c:	0285b983          	ld	s3,40(a1)
 3a0:	0305ba03          	ld	s4,48(a1)
 3a4:	0385ba83          	ld	s5,56(a1)
 3a8:	0405bb03          	ld	s6,64(a1)
 3ac:	0485bb83          	ld	s7,72(a1)
 3b0:	0505bc03          	ld	s8,80(a1)
 3b4:	0585bc83          	ld	s9,88(a1)
 3b8:	0605bd03          	ld	s10,96(a1)
 3bc:	0685bd83          	ld	s11,104(a1)
 3c0:	8082                	ret

00000000000003c2 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 3c2:	1141                	addi	sp,sp,-16
 3c4:	e406                	sd	ra,8(sp)
 3c6:	e022                	sd	s0,0(sp)
 3c8:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 3ca:	c37ff0ef          	jal	0 <main>
  exit(r);
 3ce:	288000ef          	jal	656 <exit>

00000000000003d2 <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 3d2:	1141                	addi	sp,sp,-16
 3d4:	e422                	sd	s0,8(sp)
 3d6:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 3d8:	87aa                	mv	a5,a0
 3da:	0585                	addi	a1,a1,1
 3dc:	0785                	addi	a5,a5,1
 3de:	fff5c703          	lbu	a4,-1(a1)
 3e2:	fee78fa3          	sb	a4,-1(a5)
 3e6:	fb75                	bnez	a4,3da <strcpy+0x8>
    ;
  return os;
}
 3e8:	6422                	ld	s0,8(sp)
 3ea:	0141                	addi	sp,sp,16
 3ec:	8082                	ret

00000000000003ee <strcmp>:

int
strcmp(const char *p, const char *q)
{
 3ee:	1141                	addi	sp,sp,-16
 3f0:	e422                	sd	s0,8(sp)
 3f2:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 3f4:	00054783          	lbu	a5,0(a0)
 3f8:	cb91                	beqz	a5,40c <strcmp+0x1e>
 3fa:	0005c703          	lbu	a4,0(a1)
 3fe:	00f71763          	bne	a4,a5,40c <strcmp+0x1e>
    p++, q++;
 402:	0505                	addi	a0,a0,1
 404:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 406:	00054783          	lbu	a5,0(a0)
 40a:	fbe5                	bnez	a5,3fa <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 40c:	0005c503          	lbu	a0,0(a1)
}
 410:	40a7853b          	subw	a0,a5,a0
 414:	6422                	ld	s0,8(sp)
 416:	0141                	addi	sp,sp,16
 418:	8082                	ret

000000000000041a <strlen>:

uint
strlen(const char *s)
{
 41a:	1141                	addi	sp,sp,-16
 41c:	e422                	sd	s0,8(sp)
 41e:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 420:	00054783          	lbu	a5,0(a0)
 424:	cf91                	beqz	a5,440 <strlen+0x26>
 426:	0505                	addi	a0,a0,1
 428:	87aa                	mv	a5,a0
 42a:	86be                	mv	a3,a5
 42c:	0785                	addi	a5,a5,1
 42e:	fff7c703          	lbu	a4,-1(a5)
 432:	ff65                	bnez	a4,42a <strlen+0x10>
 434:	40a6853b          	subw	a0,a3,a0
 438:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 43a:	6422                	ld	s0,8(sp)
 43c:	0141                	addi	sp,sp,16
 43e:	8082                	ret
  for (n = 0; s[n]; n++)
 440:	4501                	li	a0,0
 442:	bfe5                	j	43a <strlen+0x20>

0000000000000444 <memset>:

void *
memset(void *dst, int c, uint n)
{
 444:	1141                	addi	sp,sp,-16
 446:	e422                	sd	s0,8(sp)
 448:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 44a:	ca19                	beqz	a2,460 <memset+0x1c>
 44c:	87aa                	mv	a5,a0
 44e:	1602                	slli	a2,a2,0x20
 450:	9201                	srli	a2,a2,0x20
 452:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 456:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 45a:	0785                	addi	a5,a5,1
 45c:	fee79de3          	bne	a5,a4,456 <memset+0x12>
  }
  return dst;
}
 460:	6422                	ld	s0,8(sp)
 462:	0141                	addi	sp,sp,16
 464:	8082                	ret

0000000000000466 <strchr>:

char *
strchr(const char *s, char c)
{
 466:	1141                	addi	sp,sp,-16
 468:	e422                	sd	s0,8(sp)
 46a:	0800                	addi	s0,sp,16
  for (; *s; s++)
 46c:	00054783          	lbu	a5,0(a0)
 470:	cb99                	beqz	a5,486 <strchr+0x20>
    if (*s == c)
 472:	00f58763          	beq	a1,a5,480 <strchr+0x1a>
  for (; *s; s++)
 476:	0505                	addi	a0,a0,1
 478:	00054783          	lbu	a5,0(a0)
 47c:	fbfd                	bnez	a5,472 <strchr+0xc>
      return (char *)s;
  return 0;
 47e:	4501                	li	a0,0
}
 480:	6422                	ld	s0,8(sp)
 482:	0141                	addi	sp,sp,16
 484:	8082                	ret
  return 0;
 486:	4501                	li	a0,0
 488:	bfe5                	j	480 <strchr+0x1a>

000000000000048a <gets>:

char *
gets(char *buf, int max)
{
 48a:	711d                	addi	sp,sp,-96
 48c:	ec86                	sd	ra,88(sp)
 48e:	e8a2                	sd	s0,80(sp)
 490:	e4a6                	sd	s1,72(sp)
 492:	e0ca                	sd	s2,64(sp)
 494:	fc4e                	sd	s3,56(sp)
 496:	f852                	sd	s4,48(sp)
 498:	f456                	sd	s5,40(sp)
 49a:	f05a                	sd	s6,32(sp)
 49c:	ec5e                	sd	s7,24(sp)
 49e:	1080                	addi	s0,sp,96
 4a0:	8baa                	mv	s7,a0
 4a2:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 4a4:	892a                	mv	s2,a0
 4a6:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 4a8:	4aa9                	li	s5,10
 4aa:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 4ac:	89a6                	mv	s3,s1
 4ae:	2485                	addiw	s1,s1,1
 4b0:	0344d663          	bge	s1,s4,4dc <gets+0x52>
    cc = read(0, &c, 1);
 4b4:	4605                	li	a2,1
 4b6:	faf40593          	addi	a1,s0,-81
 4ba:	4501                	li	a0,0
 4bc:	1b2000ef          	jal	66e <read>
    if (cc < 1)
 4c0:	00a05e63          	blez	a0,4dc <gets+0x52>
    buf[i++] = c;
 4c4:	faf44783          	lbu	a5,-81(s0)
 4c8:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 4cc:	01578763          	beq	a5,s5,4da <gets+0x50>
 4d0:	0905                	addi	s2,s2,1
 4d2:	fd679de3          	bne	a5,s6,4ac <gets+0x22>
    buf[i++] = c;
 4d6:	89a6                	mv	s3,s1
 4d8:	a011                	j	4dc <gets+0x52>
 4da:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 4dc:	99de                	add	s3,s3,s7
 4de:	00098023          	sb	zero,0(s3)
  return buf;
}
 4e2:	855e                	mv	a0,s7
 4e4:	60e6                	ld	ra,88(sp)
 4e6:	6446                	ld	s0,80(sp)
 4e8:	64a6                	ld	s1,72(sp)
 4ea:	6906                	ld	s2,64(sp)
 4ec:	79e2                	ld	s3,56(sp)
 4ee:	7a42                	ld	s4,48(sp)
 4f0:	7aa2                	ld	s5,40(sp)
 4f2:	7b02                	ld	s6,32(sp)
 4f4:	6be2                	ld	s7,24(sp)
 4f6:	6125                	addi	sp,sp,96
 4f8:	8082                	ret

00000000000004fa <stat>:

int
stat(const char *n, struct stat *st)
{
 4fa:	1101                	addi	sp,sp,-32
 4fc:	ec06                	sd	ra,24(sp)
 4fe:	e822                	sd	s0,16(sp)
 500:	e04a                	sd	s2,0(sp)
 502:	1000                	addi	s0,sp,32
 504:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 506:	4581                	li	a1,0
 508:	18e000ef          	jal	696 <open>
  if (fd < 0)
 50c:	02054263          	bltz	a0,530 <stat+0x36>
 510:	e426                	sd	s1,8(sp)
 512:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 514:	85ca                	mv	a1,s2
 516:	198000ef          	jal	6ae <fstat>
 51a:	892a                	mv	s2,a0
  close(fd);
 51c:	8526                	mv	a0,s1
 51e:	160000ef          	jal	67e <close>
  return r;
 522:	64a2                	ld	s1,8(sp)
}
 524:	854a                	mv	a0,s2
 526:	60e2                	ld	ra,24(sp)
 528:	6442                	ld	s0,16(sp)
 52a:	6902                	ld	s2,0(sp)
 52c:	6105                	addi	sp,sp,32
 52e:	8082                	ret
    return -1;
 530:	597d                	li	s2,-1
 532:	bfcd                	j	524 <stat+0x2a>

0000000000000534 <atoi>:

int
atoi(const char *s)
{
 534:	1141                	addi	sp,sp,-16
 536:	e422                	sd	s0,8(sp)
 538:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 53a:	00054683          	lbu	a3,0(a0)
 53e:	fd06879b          	addiw	a5,a3,-48
 542:	0ff7f793          	zext.b	a5,a5
 546:	4625                	li	a2,9
 548:	02f66863          	bltu	a2,a5,578 <atoi+0x44>
 54c:	872a                	mv	a4,a0
  n = 0;
 54e:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 550:	0705                	addi	a4,a4,1
 552:	0025179b          	slliw	a5,a0,0x2
 556:	9fa9                	addw	a5,a5,a0
 558:	0017979b          	slliw	a5,a5,0x1
 55c:	9fb5                	addw	a5,a5,a3
 55e:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 562:	00074683          	lbu	a3,0(a4)
 566:	fd06879b          	addiw	a5,a3,-48
 56a:	0ff7f793          	zext.b	a5,a5
 56e:	fef671e3          	bgeu	a2,a5,550 <atoi+0x1c>
  return n;
}
 572:	6422                	ld	s0,8(sp)
 574:	0141                	addi	sp,sp,16
 576:	8082                	ret
  n = 0;
 578:	4501                	li	a0,0
 57a:	bfe5                	j	572 <atoi+0x3e>

000000000000057c <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 57c:	1141                	addi	sp,sp,-16
 57e:	e422                	sd	s0,8(sp)
 580:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 582:	02b57463          	bgeu	a0,a1,5aa <memmove+0x2e>
    while (n-- > 0)
 586:	00c05f63          	blez	a2,5a4 <memmove+0x28>
 58a:	1602                	slli	a2,a2,0x20
 58c:	9201                	srli	a2,a2,0x20
 58e:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 592:	872a                	mv	a4,a0
      *dst++ = *src++;
 594:	0585                	addi	a1,a1,1
 596:	0705                	addi	a4,a4,1
 598:	fff5c683          	lbu	a3,-1(a1)
 59c:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 5a0:	fef71ae3          	bne	a4,a5,594 <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 5a4:	6422                	ld	s0,8(sp)
 5a6:	0141                	addi	sp,sp,16
 5a8:	8082                	ret
    dst += n;
 5aa:	00c50733          	add	a4,a0,a2
    src += n;
 5ae:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 5b0:	fec05ae3          	blez	a2,5a4 <memmove+0x28>
 5b4:	fff6079b          	addiw	a5,a2,-1
 5b8:	1782                	slli	a5,a5,0x20
 5ba:	9381                	srli	a5,a5,0x20
 5bc:	fff7c793          	not	a5,a5
 5c0:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 5c2:	15fd                	addi	a1,a1,-1
 5c4:	177d                	addi	a4,a4,-1
 5c6:	0005c683          	lbu	a3,0(a1)
 5ca:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 5ce:	fee79ae3          	bne	a5,a4,5c2 <memmove+0x46>
 5d2:	bfc9                	j	5a4 <memmove+0x28>

00000000000005d4 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 5d4:	1141                	addi	sp,sp,-16
 5d6:	e422                	sd	s0,8(sp)
 5d8:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 5da:	ca05                	beqz	a2,60a <memcmp+0x36>
 5dc:	fff6069b          	addiw	a3,a2,-1
 5e0:	1682                	slli	a3,a3,0x20
 5e2:	9281                	srli	a3,a3,0x20
 5e4:	0685                	addi	a3,a3,1
 5e6:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 5e8:	00054783          	lbu	a5,0(a0)
 5ec:	0005c703          	lbu	a4,0(a1)
 5f0:	00e79863          	bne	a5,a4,600 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 5f4:	0505                	addi	a0,a0,1
    p2++;
 5f6:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 5f8:	fed518e3          	bne	a0,a3,5e8 <memcmp+0x14>
  }
  return 0;
 5fc:	4501                	li	a0,0
 5fe:	a019                	j	604 <memcmp+0x30>
      return *p1 - *p2;
 600:	40e7853b          	subw	a0,a5,a4
}
 604:	6422                	ld	s0,8(sp)
 606:	0141                	addi	sp,sp,16
 608:	8082                	ret
  return 0;
 60a:	4501                	li	a0,0
 60c:	bfe5                	j	604 <memcmp+0x30>

000000000000060e <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 60e:	1141                	addi	sp,sp,-16
 610:	e406                	sd	ra,8(sp)
 612:	e022                	sd	s0,0(sp)
 614:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 616:	f67ff0ef          	jal	57c <memmove>
}
 61a:	60a2                	ld	ra,8(sp)
 61c:	6402                	ld	s0,0(sp)
 61e:	0141                	addi	sp,sp,16
 620:	8082                	ret

0000000000000622 <sbrk>:

char *
sbrk(int n)
{
 622:	1141                	addi	sp,sp,-16
 624:	e406                	sd	ra,8(sp)
 626:	e022                	sd	s0,0(sp)
 628:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 62a:	4585                	li	a1,1
 62c:	0b2000ef          	jal	6de <sys_sbrk>
}
 630:	60a2                	ld	ra,8(sp)
 632:	6402                	ld	s0,0(sp)
 634:	0141                	addi	sp,sp,16
 636:	8082                	ret

0000000000000638 <sbrklazy>:

char *
sbrklazy(int n)
{
 638:	1141                	addi	sp,sp,-16
 63a:	e406                	sd	ra,8(sp)
 63c:	e022                	sd	s0,0(sp)
 63e:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 640:	4589                	li	a1,2
 642:	09c000ef          	jal	6de <sys_sbrk>
}
 646:	60a2                	ld	ra,8(sp)
 648:	6402                	ld	s0,0(sp)
 64a:	0141                	addi	sp,sp,16
 64c:	8082                	ret

000000000000064e <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 64e:	4885                	li	a7,1
 ecall
 650:	00000073          	ecall
 ret
 654:	8082                	ret

0000000000000656 <exit>:
.global exit
exit:
 li a7, SYS_exit
 656:	4889                	li	a7,2
 ecall
 658:	00000073          	ecall
 ret
 65c:	8082                	ret

000000000000065e <wait>:
.global wait
wait:
 li a7, SYS_wait
 65e:	488d                	li	a7,3
 ecall
 660:	00000073          	ecall
 ret
 664:	8082                	ret

0000000000000666 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 666:	4891                	li	a7,4
 ecall
 668:	00000073          	ecall
 ret
 66c:	8082                	ret

000000000000066e <read>:
.global read
read:
 li a7, SYS_read
 66e:	4895                	li	a7,5
 ecall
 670:	00000073          	ecall
 ret
 674:	8082                	ret

0000000000000676 <write>:
.global write
write:
 li a7, SYS_write
 676:	48c1                	li	a7,16
 ecall
 678:	00000073          	ecall
 ret
 67c:	8082                	ret

000000000000067e <close>:
.global close
close:
 li a7, SYS_close
 67e:	48d5                	li	a7,21
 ecall
 680:	00000073          	ecall
 ret
 684:	8082                	ret

0000000000000686 <kill>:
.global kill
kill:
 li a7, SYS_kill
 686:	4899                	li	a7,6
 ecall
 688:	00000073          	ecall
 ret
 68c:	8082                	ret

000000000000068e <exec>:
.global exec
exec:
 li a7, SYS_exec
 68e:	489d                	li	a7,7
 ecall
 690:	00000073          	ecall
 ret
 694:	8082                	ret

0000000000000696 <open>:
.global open
open:
 li a7, SYS_open
 696:	48bd                	li	a7,15
 ecall
 698:	00000073          	ecall
 ret
 69c:	8082                	ret

000000000000069e <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 69e:	48c5                	li	a7,17
 ecall
 6a0:	00000073          	ecall
 ret
 6a4:	8082                	ret

00000000000006a6 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 6a6:	48c9                	li	a7,18
 ecall
 6a8:	00000073          	ecall
 ret
 6ac:	8082                	ret

00000000000006ae <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 6ae:	48a1                	li	a7,8
 ecall
 6b0:	00000073          	ecall
 ret
 6b4:	8082                	ret

00000000000006b6 <link>:
.global link
link:
 li a7, SYS_link
 6b6:	48cd                	li	a7,19
 ecall
 6b8:	00000073          	ecall
 ret
 6bc:	8082                	ret

00000000000006be <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 6be:	48d1                	li	a7,20
 ecall
 6c0:	00000073          	ecall
 ret
 6c4:	8082                	ret

00000000000006c6 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 6c6:	48a5                	li	a7,9
 ecall
 6c8:	00000073          	ecall
 ret
 6cc:	8082                	ret

00000000000006ce <dup>:
.global dup
dup:
 li a7, SYS_dup
 6ce:	48a9                	li	a7,10
 ecall
 6d0:	00000073          	ecall
 ret
 6d4:	8082                	ret

00000000000006d6 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 6d6:	48ad                	li	a7,11
 ecall
 6d8:	00000073          	ecall
 ret
 6dc:	8082                	ret

00000000000006de <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 6de:	48b1                	li	a7,12
 ecall
 6e0:	00000073          	ecall
 ret
 6e4:	8082                	ret

00000000000006e6 <pause>:
.global pause
pause:
 li a7, SYS_pause
 6e6:	48b5                	li	a7,13
 ecall
 6e8:	00000073          	ecall
 ret
 6ec:	8082                	ret

00000000000006ee <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 6ee:	48b9                	li	a7,14
 ecall
 6f0:	00000073          	ecall
 ret
 6f4:	8082                	ret

00000000000006f6 <sync>:
.global sync
sync:
 li a7, SYS_sync
 6f6:	48d9                	li	a7,22
 ecall
 6f8:	00000073          	ecall
 ret
 6fc:	8082                	ret

00000000000006fe <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 6fe:	48e5                	li	a7,25
 ecall
 700:	00000073          	ecall
 ret
 704:	8082                	ret

0000000000000706 <trace>:
.global trace
trace:
 li a7, SYS_trace
 706:	48f1                	li	a7,28
 ecall
 708:	00000073          	ecall
 ret
 70c:	8082                	ret

000000000000070e <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 70e:	48e9                	li	a7,26
 ecall
 710:	00000073          	ecall
 ret
 714:	8082                	ret

0000000000000716 <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 716:	48ed                	li	a7,27
 ecall
 718:	00000073          	ecall
 ret
 71c:	8082                	ret

000000000000071e <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 71e:	48dd                	li	a7,23
 ecall
 720:	00000073          	ecall
 ret
 724:	8082                	ret

0000000000000726 <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 726:	48e1                	li	a7,24
 ecall
 728:	00000073          	ecall
 ret
 72c:	8082                	ret

000000000000072e <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 72e:	1101                	addi	sp,sp,-32
 730:	ec06                	sd	ra,24(sp)
 732:	e822                	sd	s0,16(sp)
 734:	1000                	addi	s0,sp,32
 736:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 73a:	4605                	li	a2,1
 73c:	fef40593          	addi	a1,s0,-17
 740:	f37ff0ef          	jal	676 <write>
}
 744:	60e2                	ld	ra,24(sp)
 746:	6442                	ld	s0,16(sp)
 748:	6105                	addi	sp,sp,32
 74a:	8082                	ret

000000000000074c <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 74c:	715d                	addi	sp,sp,-80
 74e:	e486                	sd	ra,72(sp)
 750:	e0a2                	sd	s0,64(sp)
 752:	f84a                	sd	s2,48(sp)
 754:	0880                	addi	s0,sp,80
 756:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 758:	c299                	beqz	a3,75e <printint+0x12>
 75a:	0805c363          	bltz	a1,7e0 <printint+0x94>
  neg = 0;
 75e:	4881                	li	a7,0
 760:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 764:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 766:	00000517          	auipc	a0,0x0
 76a:	52a50513          	addi	a0,a0,1322 # c90 <digits>
 76e:	883e                	mv	a6,a5
 770:	2785                	addiw	a5,a5,1
 772:	02c5f733          	remu	a4,a1,a2
 776:	972a                	add	a4,a4,a0
 778:	00074703          	lbu	a4,0(a4)
 77c:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 780:	872e                	mv	a4,a1
 782:	02c5d5b3          	divu	a1,a1,a2
 786:	0685                	addi	a3,a3,1
 788:	fec773e3          	bgeu	a4,a2,76e <printint+0x22>
  if (neg)
 78c:	00088b63          	beqz	a7,7a2 <printint+0x56>
    buf[i++] = '-';
 790:	fd078793          	addi	a5,a5,-48
 794:	97a2                	add	a5,a5,s0
 796:	02d00713          	li	a4,45
 79a:	fee78423          	sb	a4,-24(a5)
 79e:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 7a2:	02f05a63          	blez	a5,7d6 <printint+0x8a>
 7a6:	fc26                	sd	s1,56(sp)
 7a8:	f44e                	sd	s3,40(sp)
 7aa:	fb840713          	addi	a4,s0,-72
 7ae:	00f704b3          	add	s1,a4,a5
 7b2:	fff70993          	addi	s3,a4,-1
 7b6:	99be                	add	s3,s3,a5
 7b8:	37fd                	addiw	a5,a5,-1
 7ba:	1782                	slli	a5,a5,0x20
 7bc:	9381                	srli	a5,a5,0x20
 7be:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 7c2:	fff4c583          	lbu	a1,-1(s1)
 7c6:	854a                	mv	a0,s2
 7c8:	f67ff0ef          	jal	72e <putc>
  while (--i >= 0)
 7cc:	14fd                	addi	s1,s1,-1
 7ce:	ff349ae3          	bne	s1,s3,7c2 <printint+0x76>
 7d2:	74e2                	ld	s1,56(sp)
 7d4:	79a2                	ld	s3,40(sp)
}
 7d6:	60a6                	ld	ra,72(sp)
 7d8:	6406                	ld	s0,64(sp)
 7da:	7942                	ld	s2,48(sp)
 7dc:	6161                	addi	sp,sp,80
 7de:	8082                	ret
    x = -xx;
 7e0:	40b005b3          	neg	a1,a1
    neg = 1;
 7e4:	4885                	li	a7,1
    x = -xx;
 7e6:	bfad                	j	760 <printint+0x14>

00000000000007e8 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 7e8:	711d                	addi	sp,sp,-96
 7ea:	ec86                	sd	ra,88(sp)
 7ec:	e8a2                	sd	s0,80(sp)
 7ee:	e0ca                	sd	s2,64(sp)
 7f0:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 7f2:	0005c903          	lbu	s2,0(a1)
 7f6:	28090663          	beqz	s2,a82 <vprintf+0x29a>
 7fa:	e4a6                	sd	s1,72(sp)
 7fc:	fc4e                	sd	s3,56(sp)
 7fe:	f852                	sd	s4,48(sp)
 800:	f456                	sd	s5,40(sp)
 802:	f05a                	sd	s6,32(sp)
 804:	ec5e                	sd	s7,24(sp)
 806:	e862                	sd	s8,16(sp)
 808:	e466                	sd	s9,8(sp)
 80a:	8b2a                	mv	s6,a0
 80c:	8a2e                	mv	s4,a1
 80e:	8bb2                	mv	s7,a2
  state = 0;
 810:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 812:	4481                	li	s1,0
 814:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 816:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 81a:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 81e:	06c00c93          	li	s9,108
 822:	a005                	j	842 <vprintf+0x5a>
        putc(fd, c0);
 824:	85ca                	mv	a1,s2
 826:	855a                	mv	a0,s6
 828:	f07ff0ef          	jal	72e <putc>
 82c:	a019                	j	832 <vprintf+0x4a>
    } else if (state == '%') {
 82e:	03598263          	beq	s3,s5,852 <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 832:	2485                	addiw	s1,s1,1
 834:	8726                	mv	a4,s1
 836:	009a07b3          	add	a5,s4,s1
 83a:	0007c903          	lbu	s2,0(a5)
 83e:	22090a63          	beqz	s2,a72 <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 842:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 846:	fe0994e3          	bnez	s3,82e <vprintf+0x46>
      if (c0 == '%') {
 84a:	fd579de3          	bne	a5,s5,824 <vprintf+0x3c>
        state = '%';
 84e:	89be                	mv	s3,a5
 850:	b7cd                	j	832 <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 852:	00ea06b3          	add	a3,s4,a4
 856:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 85a:	8636                	mv	a2,a3
      if (c1)
 85c:	c681                	beqz	a3,864 <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 85e:	9752                	add	a4,a4,s4
 860:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 864:	05878363          	beq	a5,s8,8aa <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 868:	05978d63          	beq	a5,s9,8c2 <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 86c:	07500713          	li	a4,117
 870:	0ee78763          	beq	a5,a4,95e <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 874:	07800713          	li	a4,120
 878:	12e78963          	beq	a5,a4,9aa <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 87c:	07000713          	li	a4,112
 880:	14e78e63          	beq	a5,a4,9dc <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 884:	06300713          	li	a4,99
 888:	18e78e63          	beq	a5,a4,a24 <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 88c:	07300713          	li	a4,115
 890:	1ae78463          	beq	a5,a4,a38 <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 894:	02500713          	li	a4,37
 898:	04e79563          	bne	a5,a4,8e2 <vprintf+0xfa>
        putc(fd, '%');
 89c:	02500593          	li	a1,37
 8a0:	855a                	mv	a0,s6
 8a2:	e8dff0ef          	jal	72e <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 8a6:	4981                	li	s3,0
 8a8:	b769                	j	832 <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 8aa:	008b8913          	addi	s2,s7,8
 8ae:	4685                	li	a3,1
 8b0:	4629                	li	a2,10
 8b2:	000ba583          	lw	a1,0(s7)
 8b6:	855a                	mv	a0,s6
 8b8:	e95ff0ef          	jal	74c <printint>
 8bc:	8bca                	mv	s7,s2
      state = 0;
 8be:	4981                	li	s3,0
 8c0:	bf8d                	j	832 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 8c2:	06400793          	li	a5,100
 8c6:	02f68963          	beq	a3,a5,8f8 <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 8ca:	06c00793          	li	a5,108
 8ce:	04f68263          	beq	a3,a5,912 <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 8d2:	07500793          	li	a5,117
 8d6:	0af68063          	beq	a3,a5,976 <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 8da:	07800793          	li	a5,120
 8de:	0ef68263          	beq	a3,a5,9c2 <vprintf+0x1da>
        putc(fd, '%');
 8e2:	02500593          	li	a1,37
 8e6:	855a                	mv	a0,s6
 8e8:	e47ff0ef          	jal	72e <putc>
        putc(fd, c0);
 8ec:	85ca                	mv	a1,s2
 8ee:	855a                	mv	a0,s6
 8f0:	e3fff0ef          	jal	72e <putc>
      state = 0;
 8f4:	4981                	li	s3,0
 8f6:	bf35                	j	832 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 8f8:	008b8913          	addi	s2,s7,8
 8fc:	4685                	li	a3,1
 8fe:	4629                	li	a2,10
 900:	000bb583          	ld	a1,0(s7)
 904:	855a                	mv	a0,s6
 906:	e47ff0ef          	jal	74c <printint>
        i += 1;
 90a:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 90c:	8bca                	mv	s7,s2
      state = 0;
 90e:	4981                	li	s3,0
        i += 1;
 910:	b70d                	j	832 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 912:	06400793          	li	a5,100
 916:	02f60763          	beq	a2,a5,944 <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 91a:	07500793          	li	a5,117
 91e:	06f60963          	beq	a2,a5,990 <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 922:	07800793          	li	a5,120
 926:	faf61ee3          	bne	a2,a5,8e2 <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 92a:	008b8913          	addi	s2,s7,8
 92e:	4681                	li	a3,0
 930:	4641                	li	a2,16
 932:	000bb583          	ld	a1,0(s7)
 936:	855a                	mv	a0,s6
 938:	e15ff0ef          	jal	74c <printint>
        i += 2;
 93c:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 93e:	8bca                	mv	s7,s2
      state = 0;
 940:	4981                	li	s3,0
        i += 2;
 942:	bdc5                	j	832 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 944:	008b8913          	addi	s2,s7,8
 948:	4685                	li	a3,1
 94a:	4629                	li	a2,10
 94c:	000bb583          	ld	a1,0(s7)
 950:	855a                	mv	a0,s6
 952:	dfbff0ef          	jal	74c <printint>
        i += 2;
 956:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 958:	8bca                	mv	s7,s2
      state = 0;
 95a:	4981                	li	s3,0
        i += 2;
 95c:	bdd9                	j	832 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 95e:	008b8913          	addi	s2,s7,8
 962:	4681                	li	a3,0
 964:	4629                	li	a2,10
 966:	000be583          	lwu	a1,0(s7)
 96a:	855a                	mv	a0,s6
 96c:	de1ff0ef          	jal	74c <printint>
 970:	8bca                	mv	s7,s2
      state = 0;
 972:	4981                	li	s3,0
 974:	bd7d                	j	832 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 976:	008b8913          	addi	s2,s7,8
 97a:	4681                	li	a3,0
 97c:	4629                	li	a2,10
 97e:	000bb583          	ld	a1,0(s7)
 982:	855a                	mv	a0,s6
 984:	dc9ff0ef          	jal	74c <printint>
        i += 1;
 988:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 98a:	8bca                	mv	s7,s2
      state = 0;
 98c:	4981                	li	s3,0
        i += 1;
 98e:	b555                	j	832 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 990:	008b8913          	addi	s2,s7,8
 994:	4681                	li	a3,0
 996:	4629                	li	a2,10
 998:	000bb583          	ld	a1,0(s7)
 99c:	855a                	mv	a0,s6
 99e:	dafff0ef          	jal	74c <printint>
        i += 2;
 9a2:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 9a4:	8bca                	mv	s7,s2
      state = 0;
 9a6:	4981                	li	s3,0
        i += 2;
 9a8:	b569                	j	832 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 9aa:	008b8913          	addi	s2,s7,8
 9ae:	4681                	li	a3,0
 9b0:	4641                	li	a2,16
 9b2:	000be583          	lwu	a1,0(s7)
 9b6:	855a                	mv	a0,s6
 9b8:	d95ff0ef          	jal	74c <printint>
 9bc:	8bca                	mv	s7,s2
      state = 0;
 9be:	4981                	li	s3,0
 9c0:	bd8d                	j	832 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 9c2:	008b8913          	addi	s2,s7,8
 9c6:	4681                	li	a3,0
 9c8:	4641                	li	a2,16
 9ca:	000bb583          	ld	a1,0(s7)
 9ce:	855a                	mv	a0,s6
 9d0:	d7dff0ef          	jal	74c <printint>
        i += 1;
 9d4:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 9d6:	8bca                	mv	s7,s2
      state = 0;
 9d8:	4981                	li	s3,0
        i += 1;
 9da:	bda1                	j	832 <vprintf+0x4a>
 9dc:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 9de:	008b8d13          	addi	s10,s7,8
 9e2:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 9e6:	03000593          	li	a1,48
 9ea:	855a                	mv	a0,s6
 9ec:	d43ff0ef          	jal	72e <putc>
  putc(fd, 'x');
 9f0:	07800593          	li	a1,120
 9f4:	855a                	mv	a0,s6
 9f6:	d39ff0ef          	jal	72e <putc>
 9fa:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 9fc:	00000b97          	auipc	s7,0x0
 a00:	294b8b93          	addi	s7,s7,660 # c90 <digits>
 a04:	03c9d793          	srli	a5,s3,0x3c
 a08:	97de                	add	a5,a5,s7
 a0a:	0007c583          	lbu	a1,0(a5)
 a0e:	855a                	mv	a0,s6
 a10:	d1fff0ef          	jal	72e <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 a14:	0992                	slli	s3,s3,0x4
 a16:	397d                	addiw	s2,s2,-1
 a18:	fe0916e3          	bnez	s2,a04 <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 a1c:	8bea                	mv	s7,s10
      state = 0;
 a1e:	4981                	li	s3,0
 a20:	6d02                	ld	s10,0(sp)
 a22:	bd01                	j	832 <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 a24:	008b8913          	addi	s2,s7,8
 a28:	000bc583          	lbu	a1,0(s7)
 a2c:	855a                	mv	a0,s6
 a2e:	d01ff0ef          	jal	72e <putc>
 a32:	8bca                	mv	s7,s2
      state = 0;
 a34:	4981                	li	s3,0
 a36:	bbf5                	j	832 <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 a38:	008b8993          	addi	s3,s7,8
 a3c:	000bb903          	ld	s2,0(s7)
 a40:	00090f63          	beqz	s2,a5e <vprintf+0x276>
        for (; *s; s++)
 a44:	00094583          	lbu	a1,0(s2)
 a48:	c195                	beqz	a1,a6c <vprintf+0x284>
          putc(fd, *s);
 a4a:	855a                	mv	a0,s6
 a4c:	ce3ff0ef          	jal	72e <putc>
        for (; *s; s++)
 a50:	0905                	addi	s2,s2,1
 a52:	00094583          	lbu	a1,0(s2)
 a56:	f9f5                	bnez	a1,a4a <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 a58:	8bce                	mv	s7,s3
      state = 0;
 a5a:	4981                	li	s3,0
 a5c:	bbd9                	j	832 <vprintf+0x4a>
          s = "(null)";
 a5e:	00000917          	auipc	s2,0x0
 a62:	22a90913          	addi	s2,s2,554 # c88 <malloc+0x11e>
        for (; *s; s++)
 a66:	02800593          	li	a1,40
 a6a:	b7c5                	j	a4a <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 a6c:	8bce                	mv	s7,s3
      state = 0;
 a6e:	4981                	li	s3,0
 a70:	b3c9                	j	832 <vprintf+0x4a>
 a72:	64a6                	ld	s1,72(sp)
 a74:	79e2                	ld	s3,56(sp)
 a76:	7a42                	ld	s4,48(sp)
 a78:	7aa2                	ld	s5,40(sp)
 a7a:	7b02                	ld	s6,32(sp)
 a7c:	6be2                	ld	s7,24(sp)
 a7e:	6c42                	ld	s8,16(sp)
 a80:	6ca2                	ld	s9,8(sp)
    }
  }
}
 a82:	60e6                	ld	ra,88(sp)
 a84:	6446                	ld	s0,80(sp)
 a86:	6906                	ld	s2,64(sp)
 a88:	6125                	addi	sp,sp,96
 a8a:	8082                	ret

0000000000000a8c <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 a8c:	715d                	addi	sp,sp,-80
 a8e:	ec06                	sd	ra,24(sp)
 a90:	e822                	sd	s0,16(sp)
 a92:	1000                	addi	s0,sp,32
 a94:	e010                	sd	a2,0(s0)
 a96:	e414                	sd	a3,8(s0)
 a98:	e818                	sd	a4,16(s0)
 a9a:	ec1c                	sd	a5,24(s0)
 a9c:	03043023          	sd	a6,32(s0)
 aa0:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 aa4:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 aa8:	8622                	mv	a2,s0
 aaa:	d3fff0ef          	jal	7e8 <vprintf>
}
 aae:	60e2                	ld	ra,24(sp)
 ab0:	6442                	ld	s0,16(sp)
 ab2:	6161                	addi	sp,sp,80
 ab4:	8082                	ret

0000000000000ab6 <printf>:

void
printf(const char *fmt, ...)
{
 ab6:	711d                	addi	sp,sp,-96
 ab8:	ec06                	sd	ra,24(sp)
 aba:	e822                	sd	s0,16(sp)
 abc:	1000                	addi	s0,sp,32
 abe:	e40c                	sd	a1,8(s0)
 ac0:	e810                	sd	a2,16(s0)
 ac2:	ec14                	sd	a3,24(s0)
 ac4:	f018                	sd	a4,32(s0)
 ac6:	f41c                	sd	a5,40(s0)
 ac8:	03043823          	sd	a6,48(s0)
 acc:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 ad0:	00840613          	addi	a2,s0,8
 ad4:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 ad8:	85aa                	mv	a1,a0
 ada:	4505                	li	a0,1
 adc:	d0dff0ef          	jal	7e8 <vprintf>
}
 ae0:	60e2                	ld	ra,24(sp)
 ae2:	6442                	ld	s0,16(sp)
 ae4:	6125                	addi	sp,sp,96
 ae6:	8082                	ret

0000000000000ae8 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 ae8:	1141                	addi	sp,sp,-16
 aea:	e422                	sd	s0,8(sp)
 aec:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 aee:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 af2:	00001797          	auipc	a5,0x1
 af6:	5167b783          	ld	a5,1302(a5) # 2008 <freep>
 afa:	a02d                	j	b24 <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 afc:	4618                	lw	a4,8(a2)
 afe:	9f2d                	addw	a4,a4,a1
 b00:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 b04:	6398                	ld	a4,0(a5)
 b06:	6310                	ld	a2,0(a4)
 b08:	a83d                	j	b46 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 b0a:	ff852703          	lw	a4,-8(a0)
 b0e:	9f31                	addw	a4,a4,a2
 b10:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 b12:	ff053683          	ld	a3,-16(a0)
 b16:	a091                	j	b5a <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b18:	6398                	ld	a4,0(a5)
 b1a:	00e7e463          	bltu	a5,a4,b22 <free+0x3a>
 b1e:	00e6ea63          	bltu	a3,a4,b32 <free+0x4a>
{
 b22:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b24:	fed7fae3          	bgeu	a5,a3,b18 <free+0x30>
 b28:	6398                	ld	a4,0(a5)
 b2a:	00e6e463          	bltu	a3,a4,b32 <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b2e:	fee7eae3          	bltu	a5,a4,b22 <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 b32:	ff852583          	lw	a1,-8(a0)
 b36:	6390                	ld	a2,0(a5)
 b38:	02059813          	slli	a6,a1,0x20
 b3c:	01c85713          	srli	a4,a6,0x1c
 b40:	9736                	add	a4,a4,a3
 b42:	fae60de3          	beq	a2,a4,afc <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 b46:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 b4a:	4790                	lw	a2,8(a5)
 b4c:	02061593          	slli	a1,a2,0x20
 b50:	01c5d713          	srli	a4,a1,0x1c
 b54:	973e                	add	a4,a4,a5
 b56:	fae68ae3          	beq	a3,a4,b0a <free+0x22>
    p->s.ptr = bp->s.ptr;
 b5a:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 b5c:	00001717          	auipc	a4,0x1
 b60:	4af73623          	sd	a5,1196(a4) # 2008 <freep>
}
 b64:	6422                	ld	s0,8(sp)
 b66:	0141                	addi	sp,sp,16
 b68:	8082                	ret

0000000000000b6a <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 b6a:	7139                	addi	sp,sp,-64
 b6c:	fc06                	sd	ra,56(sp)
 b6e:	f822                	sd	s0,48(sp)
 b70:	f426                	sd	s1,40(sp)
 b72:	ec4e                	sd	s3,24(sp)
 b74:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 b76:	02051493          	slli	s1,a0,0x20
 b7a:	9081                	srli	s1,s1,0x20
 b7c:	04bd                	addi	s1,s1,15
 b7e:	8091                	srli	s1,s1,0x4
 b80:	0014899b          	addiw	s3,s1,1
 b84:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 b86:	00001517          	auipc	a0,0x1
 b8a:	48253503          	ld	a0,1154(a0) # 2008 <freep>
 b8e:	c915                	beqz	a0,bc2 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 b90:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 b92:	4798                	lw	a4,8(a5)
 b94:	08977a63          	bgeu	a4,s1,c28 <malloc+0xbe>
 b98:	f04a                	sd	s2,32(sp)
 b9a:	e852                	sd	s4,16(sp)
 b9c:	e456                	sd	s5,8(sp)
 b9e:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 ba0:	8a4e                	mv	s4,s3
 ba2:	0009871b          	sext.w	a4,s3
 ba6:	6685                	lui	a3,0x1
 ba8:	00d77363          	bgeu	a4,a3,bae <malloc+0x44>
 bac:	6a05                	lui	s4,0x1
 bae:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 bb2:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 bb6:	00001917          	auipc	s2,0x1
 bba:	45290913          	addi	s2,s2,1106 # 2008 <freep>
  if (p == SBRK_ERROR)
 bbe:	5afd                	li	s5,-1
 bc0:	a081                	j	c00 <malloc+0x96>
 bc2:	f04a                	sd	s2,32(sp)
 bc4:	e852                	sd	s4,16(sp)
 bc6:	e456                	sd	s5,8(sp)
 bc8:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 bca:	00012797          	auipc	a5,0x12
 bce:	88678793          	addi	a5,a5,-1914 # 12450 <base>
 bd2:	00001717          	auipc	a4,0x1
 bd6:	42f73b23          	sd	a5,1078(a4) # 2008 <freep>
 bda:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 bdc:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 be0:	b7c1                	j	ba0 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 be2:	6398                	ld	a4,0(a5)
 be4:	e118                	sd	a4,0(a0)
 be6:	a8a9                	j	c40 <malloc+0xd6>
  hp->s.size = nu;
 be8:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 bec:	0541                	addi	a0,a0,16
 bee:	efbff0ef          	jal	ae8 <free>
  return freep;
 bf2:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 bf6:	c12d                	beqz	a0,c58 <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 bf8:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 bfa:	4798                	lw	a4,8(a5)
 bfc:	02977263          	bgeu	a4,s1,c20 <malloc+0xb6>
    if (p == freep)
 c00:	00093703          	ld	a4,0(s2)
 c04:	853e                	mv	a0,a5
 c06:	fef719e3          	bne	a4,a5,bf8 <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 c0a:	8552                	mv	a0,s4
 c0c:	a17ff0ef          	jal	622 <sbrk>
  if (p == SBRK_ERROR)
 c10:	fd551ce3          	bne	a0,s5,be8 <malloc+0x7e>
        return 0;
 c14:	4501                	li	a0,0
 c16:	7902                	ld	s2,32(sp)
 c18:	6a42                	ld	s4,16(sp)
 c1a:	6aa2                	ld	s5,8(sp)
 c1c:	6b02                	ld	s6,0(sp)
 c1e:	a03d                	j	c4c <malloc+0xe2>
 c20:	7902                	ld	s2,32(sp)
 c22:	6a42                	ld	s4,16(sp)
 c24:	6aa2                	ld	s5,8(sp)
 c26:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 c28:	fae48de3          	beq	s1,a4,be2 <malloc+0x78>
        p->s.size -= nunits;
 c2c:	4137073b          	subw	a4,a4,s3
 c30:	c798                	sw	a4,8(a5)
        p += p->s.size;
 c32:	02071693          	slli	a3,a4,0x20
 c36:	01c6d713          	srli	a4,a3,0x1c
 c3a:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 c3c:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 c40:	00001717          	auipc	a4,0x1
 c44:	3ca73423          	sd	a0,968(a4) # 2008 <freep>
      return (void *)(p + 1);
 c48:	01078513          	addi	a0,a5,16
  }
}
 c4c:	70e2                	ld	ra,56(sp)
 c4e:	7442                	ld	s0,48(sp)
 c50:	74a2                	ld	s1,40(sp)
 c52:	69e2                	ld	s3,24(sp)
 c54:	6121                	addi	sp,sp,64
 c56:	8082                	ret
 c58:	7902                	ld	s2,32(sp)
 c5a:	6a42                	ld	s4,16(sp)
 c5c:	6aa2                	ld	s5,8(sp)
 c5e:	6b02                	ld	s6,0(sp)
 c60:	b7f5                	j	c4c <malloc+0xe2>
