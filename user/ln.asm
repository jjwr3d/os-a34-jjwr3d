
user/_ln:     file format elf64-littleriscv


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
  if (argc != 3) {
   8:	478d                	li	a5,3
   a:	00f50d63          	beq	a0,a5,24 <main+0x24>
   e:	e426                	sd	s1,8(sp)
    fprintf(2, "Usage: ln old new\n");
  10:	00001597          	auipc	a1,0x1
  14:	c5058593          	addi	a1,a1,-944 # c60 <malloc+0xfc>
  18:	4509                	li	a0,2
  1a:	26d000ef          	jal	a86 <fprintf>
    exit(1);
  1e:	4505                	li	a0,1
  20:	630000ef          	jal	650 <exit>
  24:	e426                	sd	s1,8(sp)
  26:	84ae                	mv	s1,a1
  }
  if (link(argv[1], argv[2]) < 0)
  28:	698c                	ld	a1,16(a1)
  2a:	6488                	ld	a0,8(s1)
  2c:	684000ef          	jal	6b0 <link>
  30:	00054563          	bltz	a0,3a <main+0x3a>
    fprintf(2, "link %s %s: failed\n", argv[1], argv[2]);
  exit(0);
  34:	4501                	li	a0,0
  36:	61a000ef          	jal	650 <exit>
    fprintf(2, "link %s %s: failed\n", argv[1], argv[2]);
  3a:	6894                	ld	a3,16(s1)
  3c:	6490                	ld	a2,8(s1)
  3e:	00001597          	auipc	a1,0x1
  42:	c3a58593          	addi	a1,a1,-966 # c78 <malloc+0x114>
  46:	4509                	li	a0,2
  48:	23f000ef          	jal	a86 <fprintf>
  4c:	b7e5                	j	34 <main+0x34>

000000000000004e <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
  4e:	1141                	addi	sp,sp,-16
  50:	e422                	sd	s0,8(sp)
  52:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
  54:	00004797          	auipc	a5,0x4
  58:	0407a223          	sw	zero,68(a5) # 4098 <threads+0x2088>
  5c:	00006797          	auipc	a5,0x6
  60:	0c07a223          	sw	zero,196(a5) # 6120 <threads+0x4110>
  64:	00008797          	auipc	a5,0x8
  68:	1407a223          	sw	zero,324(a5) # 81a8 <threads+0x6198>
  6c:	0000a797          	auipc	a5,0xa
  70:	1c07a223          	sw	zero,452(a5) # a230 <threads+0x8220>
  74:	0000c797          	auipc	a5,0xc
  78:	2407a223          	sw	zero,580(a5) # c2b8 <threads+0xa2a8>
  7c:	0000e797          	auipc	a5,0xe
  80:	2c07a223          	sw	zero,708(a5) # e340 <threads+0xc330>
  84:	00010797          	auipc	a5,0x10
  88:	3407a223          	sw	zero,836(a5) # 103c8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
  8c:	4785                	li	a5,1
  8e:	00002717          	auipc	a4,0x2
  92:	f8f72123          	sw	a5,-126(a4) # 2010 <threads>
  current_tid = 0;
  96:	00002797          	auipc	a5,0x2
  9a:	f607a523          	sw	zero,-150(a5) # 2000 <current_tid>
}
  9e:	6422                	ld	s0,8(sp)
  a0:	0141                	addi	sp,sp,16
  a2:	8082                	ret

00000000000000a4 <thread_self>:

int
thread_self(void)
{
  a4:	1141                	addi	sp,sp,-16
  a6:	e422                	sd	s0,8(sp)
  a8:	0800                	addi	s0,sp,16
  return current_tid;
}
  aa:	00002517          	auipc	a0,0x2
  ae:	f5652503          	lw	a0,-170(a0) # 2000 <current_tid>
  b2:	6422                	ld	s0,8(sp)
  b4:	0141                	addi	sp,sp,16
  b6:	8082                	ret

00000000000000b8 <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
  b8:	7139                	addi	sp,sp,-64
  ba:	fc06                	sd	ra,56(sp)
  bc:	f822                	sd	s0,48(sp)
  be:	f426                	sd	s1,40(sp)
  c0:	f04a                	sd	s2,32(sp)
  c2:	ec4e                	sd	s3,24(sp)
  c4:	e852                	sd	s4,16(sp)
  c6:	e456                	sd	s5,8(sp)
  c8:	e05a                	sd	s6,0(sp)
  ca:	0080                	addi	s0,sp,64
  cc:	8aaa                	mv	s5,a0
  ce:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
  d0:	00004797          	auipc	a5,0x4
  d4:	fc878793          	addi	a5,a5,-56 # 4098 <threads+0x2088>
  d8:	4485                	li	s1,1
  da:	6689                	lui	a3,0x2
  dc:	08868693          	addi	a3,a3,136 # 2088 <threads+0x78>
  e0:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
  e2:	4398                	lw	a4,0(a5)
  e4:	c719                	beqz	a4,f2 <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
  e6:	2485                	addiw	s1,s1,1
  e8:	97b6                	add	a5,a5,a3
  ea:	fec49ce3          	bne	s1,a2,e2 <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
  ee:	54fd                	li	s1,-1
  f0:	a0b9                	j	13e <thread_create+0x86>
  if (tid < 0) {
  f2:	0604c163          	bltz	s1,154 <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
  f6:	6989                	lui	s3,0x2
  f8:	08898993          	addi	s3,s3,136 # 2088 <threads+0x78>
  fc:	03348933          	mul	s2,s1,s3
 100:	00890513          	addi	a0,s2,8
 104:	00002a17          	auipc	s4,0x2
 108:	f0ca0a13          	addi	s4,s4,-244 # 2010 <threads>
 10c:	07000613          	li	a2,112
 110:	4581                	li	a1,0
 112:	9552                	add	a0,a0,s4
 114:	32a000ef          	jal	43e <memset>
  t->fn = fn;
 118:	012a07b3          	add	a5,s4,s2
 11c:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 120:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 124:	994e                	add	s2,s2,s3
 126:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 128:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 12c:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 130:	00000717          	auipc	a4,0x0
 134:	12070713          	addi	a4,a4,288 # 250 <thread_entry>
 138:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 13a:	4709                	li	a4,2
 13c:	c398                	sw	a4,0(a5)

  return tid;
}
 13e:	8526                	mv	a0,s1
 140:	70e2                	ld	ra,56(sp)
 142:	7442                	ld	s0,48(sp)
 144:	74a2                	ld	s1,40(sp)
 146:	7902                	ld	s2,32(sp)
 148:	69e2                	ld	s3,24(sp)
 14a:	6a42                	ld	s4,16(sp)
 14c:	6aa2                	ld	s5,8(sp)
 14e:	6b02                	ld	s6,0(sp)
 150:	6121                	addi	sp,sp,64
 152:	8082                	ret
    return -1;
 154:	54fd                	li	s1,-1
 156:	b7e5                	j	13e <thread_create+0x86>

0000000000000158 <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 158:	00002817          	auipc	a6,0x2
 15c:	ea882803          	lw	a6,-344(a6) # 2000 <current_tid>
 160:	0018071b          	addiw	a4,a6,1
 164:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 168:	00002897          	auipc	a7,0x2
 16c:	ea888893          	addi	a7,a7,-344 # 2010 <threads>
 170:	6609                	lui	a2,0x2
 172:	08860613          	addi	a2,a2,136 # 2088 <threads+0x78>
 176:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 178:	41f7569b          	sraiw	a3,a4,0x1f
 17c:	01d6d69b          	srliw	a3,a3,0x1d
 180:	00e687bb          	addw	a5,a3,a4
 184:	8b9d                	andi	a5,a5,7
 186:	9f95                	subw	a5,a5,a3
 188:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 18c:	02c586b3          	mul	a3,a1,a2
 190:	96c6                	add	a3,a3,a7
 192:	4294                	lw	a3,0(a3)
 194:	00a68663          	beq	a3,a0,1a0 <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 198:	2705                	addiw	a4,a4,1
 19a:	fc671fe3          	bne	a4,t1,178 <thread_yield+0x20>
 19e:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 1a0:	0605ce63          	bltz	a1,21c <thread_yield+0xc4>
{
 1a4:	1141                	addi	sp,sp,-16
 1a6:	e406                	sd	ra,8(sp)
 1a8:	e022                	sd	s0,0(sp)
 1aa:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 1ac:	6709                	lui	a4,0x2
 1ae:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 1b2:	02e80733          	mul	a4,a6,a4
 1b6:	00002697          	auipc	a3,0x2
 1ba:	e5a68693          	addi	a3,a3,-422 # 2010 <threads>
 1be:	9736                	add	a4,a4,a3
 1c0:	4314                	lw	a3,0(a4)
 1c2:	4705                	li	a4,1
 1c4:	02e68f63          	beq	a3,a4,202 <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 1c8:	00002517          	auipc	a0,0x2
 1cc:	e4850513          	addi	a0,a0,-440 # 2010 <threads>
 1d0:	6709                	lui	a4,0x2
 1d2:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 1d6:	02e585b3          	mul	a1,a1,a4
 1da:	00b506b3          	add	a3,a0,a1
 1de:	4605                	li	a2,1
 1e0:	c290                	sw	a2,0(a3)
  current_tid = next;
 1e2:	00002697          	auipc	a3,0x2
 1e6:	e0f6af23          	sw	a5,-482(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 1ea:	05a1                	addi	a1,a1,8
 1ec:	02e80833          	mul	a6,a6,a4
 1f0:	0821                	addi	a6,a6,8
 1f2:	95aa                	add	a1,a1,a0
 1f4:	9542                	add	a0,a0,a6
 1f6:	15c000ef          	jal	352 <thread_switch>
}
 1fa:	60a2                	ld	ra,8(sp)
 1fc:	6402                	ld	s0,0(sp)
 1fe:	0141                	addi	sp,sp,16
 200:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 202:	6709                	lui	a4,0x2
 204:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 208:	02e80733          	mul	a4,a6,a4
 20c:	00002697          	auipc	a3,0x2
 210:	e0468693          	addi	a3,a3,-508 # 2010 <threads>
 214:	9736                	add	a4,a4,a3
 216:	4689                	li	a3,2
 218:	c314                	sw	a3,0(a4)
 21a:	b77d                	j	1c8 <thread_yield+0x70>
 21c:	8082                	ret

000000000000021e <thread_exit>:

void
thread_exit(void)
{
 21e:	1141                	addi	sp,sp,-16
 220:	e406                	sd	ra,8(sp)
 222:	e022                	sd	s0,0(sp)
 224:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 226:	00002717          	auipc	a4,0x2
 22a:	dda72703          	lw	a4,-550(a4) # 2000 <current_tid>
 22e:	6789                	lui	a5,0x2
 230:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 234:	02f70733          	mul	a4,a4,a5
 238:	00002797          	auipc	a5,0x2
 23c:	dd878793          	addi	a5,a5,-552 # 2010 <threads>
 240:	97ba                	add	a5,a5,a4
 242:	470d                	li	a4,3
 244:	c398                	sw	a4,0(a5)
  thread_yield();
 246:	f13ff0ef          	jal	158 <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 24a:	4501                	li	a0,0
 24c:	404000ef          	jal	650 <exit>

0000000000000250 <thread_entry>:
{
 250:	1141                	addi	sp,sp,-16
 252:	e406                	sd	ra,8(sp)
 254:	e022                	sd	s0,0(sp)
 256:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 258:	00002717          	auipc	a4,0x2
 25c:	da872703          	lw	a4,-600(a4) # 2000 <current_tid>
  t->fn(t->arg);
 260:	6789                	lui	a5,0x2
 262:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 266:	02f70733          	mul	a4,a4,a5
 26a:	00002797          	auipc	a5,0x2
 26e:	da678793          	addi	a5,a5,-602 # 2010 <threads>
 272:	97ba                	add	a5,a5,a4
 274:	7fb8                	ld	a4,120(a5)
 276:	63c8                	ld	a0,128(a5)
 278:	9702                	jalr	a4
  thread_exit();
 27a:	fa5ff0ef          	jal	21e <thread_exit>

000000000000027e <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 27e:	479d                	li	a5,7
 280:	08a7e363          	bltu	a5,a0,306 <thread_join+0x88>
{
 284:	7179                	addi	sp,sp,-48
 286:	f406                	sd	ra,40(sp)
 288:	f022                	sd	s0,32(sp)
 28a:	e44e                	sd	s3,8(sp)
 28c:	1800                	addi	s0,sp,48
 28e:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 290:	00002797          	auipc	a5,0x2
 294:	d707a783          	lw	a5,-656(a5) # 2000 <current_tid>
 298:	06a78963          	beq	a5,a0,30a <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 29c:	6789                	lui	a5,0x2
 29e:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 2a2:	02f507b3          	mul	a5,a0,a5
 2a6:	00002717          	auipc	a4,0x2
 2aa:	d6a70713          	addi	a4,a4,-662 # 2010 <threads>
 2ae:	97ba                	add	a5,a5,a4
 2b0:	439c                	lw	a5,0(a5)
 2b2:	cfb1                	beqz	a5,30e <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 2b4:	470d                	li	a4,3
 2b6:	02e78663          	beq	a5,a4,2e2 <thread_join+0x64>
 2ba:	ec26                	sd	s1,24(sp)
 2bc:	e84a                	sd	s2,16(sp)
 2be:	6789                	lui	a5,0x2
 2c0:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 2c4:	02f507b3          	mul	a5,a0,a5
 2c8:	00002497          	auipc	s1,0x2
 2cc:	d4848493          	addi	s1,s1,-696 # 2010 <threads>
 2d0:	94be                	add	s1,s1,a5
 2d2:	490d                	li	s2,3
    thread_yield();
 2d4:	e85ff0ef          	jal	158 <thread_yield>
  while (threads[tid].state != T_EXITED) {
 2d8:	409c                	lw	a5,0(s1)
 2da:	ff279de3          	bne	a5,s2,2d4 <thread_join+0x56>
 2de:	64e2                	ld	s1,24(sp)
 2e0:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 2e2:	6789                	lui	a5,0x2
 2e4:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 2e8:	02f989b3          	mul	s3,s3,a5
 2ec:	00002797          	auipc	a5,0x2
 2f0:	d2478793          	addi	a5,a5,-732 # 2010 <threads>
 2f4:	97ce                	add	a5,a5,s3
 2f6:	0007a023          	sw	zero,0(a5)
  return 0;
 2fa:	4501                	li	a0,0
}
 2fc:	70a2                	ld	ra,40(sp)
 2fe:	7402                	ld	s0,32(sp)
 300:	69a2                	ld	s3,8(sp)
 302:	6145                	addi	sp,sp,48
 304:	8082                	ret
    return -1;
 306:	557d                	li	a0,-1
}
 308:	8082                	ret
    return -1;
 30a:	557d                	li	a0,-1
 30c:	bfc5                	j	2fc <thread_join+0x7e>
    return -1;
 30e:	557d                	li	a0,-1
 310:	b7f5                	j	2fc <thread_join+0x7e>

0000000000000312 <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 312:	1101                	addi	sp,sp,-32
 314:	ec06                	sd	ra,24(sp)
 316:	e822                	sd	s0,16(sp)
 318:	e426                	sd	s1,8(sp)
 31a:	e04a                	sd	s2,0(sp)
 31c:	1000                	addi	s0,sp,32
 31e:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 320:	4905                	li	s2,1
 322:	a019                	j	328 <mutex_lock+0x16>
    thread_yield();
 324:	e35ff0ef          	jal	158 <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 328:	87ca                	mv	a5,s2
 32a:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 32e:	2781                	sext.w	a5,a5
 330:	fbf5                	bnez	a5,324 <mutex_lock+0x12>
  }
}
 332:	60e2                	ld	ra,24(sp)
 334:	6442                	ld	s0,16(sp)
 336:	64a2                	ld	s1,8(sp)
 338:	6902                	ld	s2,0(sp)
 33a:	6105                	addi	sp,sp,32
 33c:	8082                	ret

000000000000033e <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 33e:	1141                	addi	sp,sp,-16
 340:	e422                	sd	s0,8(sp)
 342:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 344:	0310000f          	fence	rw,w
 348:	00052023          	sw	zero,0(a0)
}
 34c:	6422                	ld	s0,8(sp)
 34e:	0141                	addi	sp,sp,16
 350:	8082                	ret

0000000000000352 <thread_switch>:
 352:	00153023          	sd	ra,0(a0)
 356:	00253423          	sd	sp,8(a0)
 35a:	e900                	sd	s0,16(a0)
 35c:	ed04                	sd	s1,24(a0)
 35e:	03253023          	sd	s2,32(a0)
 362:	03353423          	sd	s3,40(a0)
 366:	03453823          	sd	s4,48(a0)
 36a:	03553c23          	sd	s5,56(a0)
 36e:	05653023          	sd	s6,64(a0)
 372:	05753423          	sd	s7,72(a0)
 376:	05853823          	sd	s8,80(a0)
 37a:	05953c23          	sd	s9,88(a0)
 37e:	07a53023          	sd	s10,96(a0)
 382:	07b53423          	sd	s11,104(a0)
 386:	0005b083          	ld	ra,0(a1)
 38a:	0085b103          	ld	sp,8(a1)
 38e:	6980                	ld	s0,16(a1)
 390:	6d84                	ld	s1,24(a1)
 392:	0205b903          	ld	s2,32(a1)
 396:	0285b983          	ld	s3,40(a1)
 39a:	0305ba03          	ld	s4,48(a1)
 39e:	0385ba83          	ld	s5,56(a1)
 3a2:	0405bb03          	ld	s6,64(a1)
 3a6:	0485bb83          	ld	s7,72(a1)
 3aa:	0505bc03          	ld	s8,80(a1)
 3ae:	0585bc83          	ld	s9,88(a1)
 3b2:	0605bd03          	ld	s10,96(a1)
 3b6:	0685bd83          	ld	s11,104(a1)
 3ba:	8082                	ret

00000000000003bc <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 3bc:	1141                	addi	sp,sp,-16
 3be:	e406                	sd	ra,8(sp)
 3c0:	e022                	sd	s0,0(sp)
 3c2:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 3c4:	c3dff0ef          	jal	0 <main>
  exit(r);
 3c8:	288000ef          	jal	650 <exit>

00000000000003cc <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 3cc:	1141                	addi	sp,sp,-16
 3ce:	e422                	sd	s0,8(sp)
 3d0:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 3d2:	87aa                	mv	a5,a0
 3d4:	0585                	addi	a1,a1,1
 3d6:	0785                	addi	a5,a5,1
 3d8:	fff5c703          	lbu	a4,-1(a1)
 3dc:	fee78fa3          	sb	a4,-1(a5)
 3e0:	fb75                	bnez	a4,3d4 <strcpy+0x8>
    ;
  return os;
}
 3e2:	6422                	ld	s0,8(sp)
 3e4:	0141                	addi	sp,sp,16
 3e6:	8082                	ret

00000000000003e8 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 3e8:	1141                	addi	sp,sp,-16
 3ea:	e422                	sd	s0,8(sp)
 3ec:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 3ee:	00054783          	lbu	a5,0(a0)
 3f2:	cb91                	beqz	a5,406 <strcmp+0x1e>
 3f4:	0005c703          	lbu	a4,0(a1)
 3f8:	00f71763          	bne	a4,a5,406 <strcmp+0x1e>
    p++, q++;
 3fc:	0505                	addi	a0,a0,1
 3fe:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 400:	00054783          	lbu	a5,0(a0)
 404:	fbe5                	bnez	a5,3f4 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 406:	0005c503          	lbu	a0,0(a1)
}
 40a:	40a7853b          	subw	a0,a5,a0
 40e:	6422                	ld	s0,8(sp)
 410:	0141                	addi	sp,sp,16
 412:	8082                	ret

0000000000000414 <strlen>:

uint
strlen(const char *s)
{
 414:	1141                	addi	sp,sp,-16
 416:	e422                	sd	s0,8(sp)
 418:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 41a:	00054783          	lbu	a5,0(a0)
 41e:	cf91                	beqz	a5,43a <strlen+0x26>
 420:	0505                	addi	a0,a0,1
 422:	87aa                	mv	a5,a0
 424:	86be                	mv	a3,a5
 426:	0785                	addi	a5,a5,1
 428:	fff7c703          	lbu	a4,-1(a5)
 42c:	ff65                	bnez	a4,424 <strlen+0x10>
 42e:	40a6853b          	subw	a0,a3,a0
 432:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 434:	6422                	ld	s0,8(sp)
 436:	0141                	addi	sp,sp,16
 438:	8082                	ret
  for (n = 0; s[n]; n++)
 43a:	4501                	li	a0,0
 43c:	bfe5                	j	434 <strlen+0x20>

000000000000043e <memset>:

void *
memset(void *dst, int c, uint n)
{
 43e:	1141                	addi	sp,sp,-16
 440:	e422                	sd	s0,8(sp)
 442:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 444:	ca19                	beqz	a2,45a <memset+0x1c>
 446:	87aa                	mv	a5,a0
 448:	1602                	slli	a2,a2,0x20
 44a:	9201                	srli	a2,a2,0x20
 44c:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 450:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 454:	0785                	addi	a5,a5,1
 456:	fee79de3          	bne	a5,a4,450 <memset+0x12>
  }
  return dst;
}
 45a:	6422                	ld	s0,8(sp)
 45c:	0141                	addi	sp,sp,16
 45e:	8082                	ret

0000000000000460 <strchr>:

char *
strchr(const char *s, char c)
{
 460:	1141                	addi	sp,sp,-16
 462:	e422                	sd	s0,8(sp)
 464:	0800                	addi	s0,sp,16
  for (; *s; s++)
 466:	00054783          	lbu	a5,0(a0)
 46a:	cb99                	beqz	a5,480 <strchr+0x20>
    if (*s == c)
 46c:	00f58763          	beq	a1,a5,47a <strchr+0x1a>
  for (; *s; s++)
 470:	0505                	addi	a0,a0,1
 472:	00054783          	lbu	a5,0(a0)
 476:	fbfd                	bnez	a5,46c <strchr+0xc>
      return (char *)s;
  return 0;
 478:	4501                	li	a0,0
}
 47a:	6422                	ld	s0,8(sp)
 47c:	0141                	addi	sp,sp,16
 47e:	8082                	ret
  return 0;
 480:	4501                	li	a0,0
 482:	bfe5                	j	47a <strchr+0x1a>

0000000000000484 <gets>:

char *
gets(char *buf, int max)
{
 484:	711d                	addi	sp,sp,-96
 486:	ec86                	sd	ra,88(sp)
 488:	e8a2                	sd	s0,80(sp)
 48a:	e4a6                	sd	s1,72(sp)
 48c:	e0ca                	sd	s2,64(sp)
 48e:	fc4e                	sd	s3,56(sp)
 490:	f852                	sd	s4,48(sp)
 492:	f456                	sd	s5,40(sp)
 494:	f05a                	sd	s6,32(sp)
 496:	ec5e                	sd	s7,24(sp)
 498:	1080                	addi	s0,sp,96
 49a:	8baa                	mv	s7,a0
 49c:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 49e:	892a                	mv	s2,a0
 4a0:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 4a2:	4aa9                	li	s5,10
 4a4:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 4a6:	89a6                	mv	s3,s1
 4a8:	2485                	addiw	s1,s1,1
 4aa:	0344d663          	bge	s1,s4,4d6 <gets+0x52>
    cc = read(0, &c, 1);
 4ae:	4605                	li	a2,1
 4b0:	faf40593          	addi	a1,s0,-81
 4b4:	4501                	li	a0,0
 4b6:	1b2000ef          	jal	668 <read>
    if (cc < 1)
 4ba:	00a05e63          	blez	a0,4d6 <gets+0x52>
    buf[i++] = c;
 4be:	faf44783          	lbu	a5,-81(s0)
 4c2:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 4c6:	01578763          	beq	a5,s5,4d4 <gets+0x50>
 4ca:	0905                	addi	s2,s2,1
 4cc:	fd679de3          	bne	a5,s6,4a6 <gets+0x22>
    buf[i++] = c;
 4d0:	89a6                	mv	s3,s1
 4d2:	a011                	j	4d6 <gets+0x52>
 4d4:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 4d6:	99de                	add	s3,s3,s7
 4d8:	00098023          	sb	zero,0(s3)
  return buf;
}
 4dc:	855e                	mv	a0,s7
 4de:	60e6                	ld	ra,88(sp)
 4e0:	6446                	ld	s0,80(sp)
 4e2:	64a6                	ld	s1,72(sp)
 4e4:	6906                	ld	s2,64(sp)
 4e6:	79e2                	ld	s3,56(sp)
 4e8:	7a42                	ld	s4,48(sp)
 4ea:	7aa2                	ld	s5,40(sp)
 4ec:	7b02                	ld	s6,32(sp)
 4ee:	6be2                	ld	s7,24(sp)
 4f0:	6125                	addi	sp,sp,96
 4f2:	8082                	ret

00000000000004f4 <stat>:

int
stat(const char *n, struct stat *st)
{
 4f4:	1101                	addi	sp,sp,-32
 4f6:	ec06                	sd	ra,24(sp)
 4f8:	e822                	sd	s0,16(sp)
 4fa:	e04a                	sd	s2,0(sp)
 4fc:	1000                	addi	s0,sp,32
 4fe:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 500:	4581                	li	a1,0
 502:	18e000ef          	jal	690 <open>
  if (fd < 0)
 506:	02054263          	bltz	a0,52a <stat+0x36>
 50a:	e426                	sd	s1,8(sp)
 50c:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 50e:	85ca                	mv	a1,s2
 510:	198000ef          	jal	6a8 <fstat>
 514:	892a                	mv	s2,a0
  close(fd);
 516:	8526                	mv	a0,s1
 518:	160000ef          	jal	678 <close>
  return r;
 51c:	64a2                	ld	s1,8(sp)
}
 51e:	854a                	mv	a0,s2
 520:	60e2                	ld	ra,24(sp)
 522:	6442                	ld	s0,16(sp)
 524:	6902                	ld	s2,0(sp)
 526:	6105                	addi	sp,sp,32
 528:	8082                	ret
    return -1;
 52a:	597d                	li	s2,-1
 52c:	bfcd                	j	51e <stat+0x2a>

000000000000052e <atoi>:

int
atoi(const char *s)
{
 52e:	1141                	addi	sp,sp,-16
 530:	e422                	sd	s0,8(sp)
 532:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 534:	00054683          	lbu	a3,0(a0)
 538:	fd06879b          	addiw	a5,a3,-48
 53c:	0ff7f793          	zext.b	a5,a5
 540:	4625                	li	a2,9
 542:	02f66863          	bltu	a2,a5,572 <atoi+0x44>
 546:	872a                	mv	a4,a0
  n = 0;
 548:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 54a:	0705                	addi	a4,a4,1
 54c:	0025179b          	slliw	a5,a0,0x2
 550:	9fa9                	addw	a5,a5,a0
 552:	0017979b          	slliw	a5,a5,0x1
 556:	9fb5                	addw	a5,a5,a3
 558:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 55c:	00074683          	lbu	a3,0(a4)
 560:	fd06879b          	addiw	a5,a3,-48
 564:	0ff7f793          	zext.b	a5,a5
 568:	fef671e3          	bgeu	a2,a5,54a <atoi+0x1c>
  return n;
}
 56c:	6422                	ld	s0,8(sp)
 56e:	0141                	addi	sp,sp,16
 570:	8082                	ret
  n = 0;
 572:	4501                	li	a0,0
 574:	bfe5                	j	56c <atoi+0x3e>

0000000000000576 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 576:	1141                	addi	sp,sp,-16
 578:	e422                	sd	s0,8(sp)
 57a:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 57c:	02b57463          	bgeu	a0,a1,5a4 <memmove+0x2e>
    while (n-- > 0)
 580:	00c05f63          	blez	a2,59e <memmove+0x28>
 584:	1602                	slli	a2,a2,0x20
 586:	9201                	srli	a2,a2,0x20
 588:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 58c:	872a                	mv	a4,a0
      *dst++ = *src++;
 58e:	0585                	addi	a1,a1,1
 590:	0705                	addi	a4,a4,1
 592:	fff5c683          	lbu	a3,-1(a1)
 596:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 59a:	fef71ae3          	bne	a4,a5,58e <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 59e:	6422                	ld	s0,8(sp)
 5a0:	0141                	addi	sp,sp,16
 5a2:	8082                	ret
    dst += n;
 5a4:	00c50733          	add	a4,a0,a2
    src += n;
 5a8:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 5aa:	fec05ae3          	blez	a2,59e <memmove+0x28>
 5ae:	fff6079b          	addiw	a5,a2,-1
 5b2:	1782                	slli	a5,a5,0x20
 5b4:	9381                	srli	a5,a5,0x20
 5b6:	fff7c793          	not	a5,a5
 5ba:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 5bc:	15fd                	addi	a1,a1,-1
 5be:	177d                	addi	a4,a4,-1
 5c0:	0005c683          	lbu	a3,0(a1)
 5c4:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 5c8:	fee79ae3          	bne	a5,a4,5bc <memmove+0x46>
 5cc:	bfc9                	j	59e <memmove+0x28>

00000000000005ce <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 5ce:	1141                	addi	sp,sp,-16
 5d0:	e422                	sd	s0,8(sp)
 5d2:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 5d4:	ca05                	beqz	a2,604 <memcmp+0x36>
 5d6:	fff6069b          	addiw	a3,a2,-1
 5da:	1682                	slli	a3,a3,0x20
 5dc:	9281                	srli	a3,a3,0x20
 5de:	0685                	addi	a3,a3,1
 5e0:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 5e2:	00054783          	lbu	a5,0(a0)
 5e6:	0005c703          	lbu	a4,0(a1)
 5ea:	00e79863          	bne	a5,a4,5fa <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 5ee:	0505                	addi	a0,a0,1
    p2++;
 5f0:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 5f2:	fed518e3          	bne	a0,a3,5e2 <memcmp+0x14>
  }
  return 0;
 5f6:	4501                	li	a0,0
 5f8:	a019                	j	5fe <memcmp+0x30>
      return *p1 - *p2;
 5fa:	40e7853b          	subw	a0,a5,a4
}
 5fe:	6422                	ld	s0,8(sp)
 600:	0141                	addi	sp,sp,16
 602:	8082                	ret
  return 0;
 604:	4501                	li	a0,0
 606:	bfe5                	j	5fe <memcmp+0x30>

0000000000000608 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 608:	1141                	addi	sp,sp,-16
 60a:	e406                	sd	ra,8(sp)
 60c:	e022                	sd	s0,0(sp)
 60e:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 610:	f67ff0ef          	jal	576 <memmove>
}
 614:	60a2                	ld	ra,8(sp)
 616:	6402                	ld	s0,0(sp)
 618:	0141                	addi	sp,sp,16
 61a:	8082                	ret

000000000000061c <sbrk>:

char *
sbrk(int n)
{
 61c:	1141                	addi	sp,sp,-16
 61e:	e406                	sd	ra,8(sp)
 620:	e022                	sd	s0,0(sp)
 622:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 624:	4585                	li	a1,1
 626:	0b2000ef          	jal	6d8 <sys_sbrk>
}
 62a:	60a2                	ld	ra,8(sp)
 62c:	6402                	ld	s0,0(sp)
 62e:	0141                	addi	sp,sp,16
 630:	8082                	ret

0000000000000632 <sbrklazy>:

char *
sbrklazy(int n)
{
 632:	1141                	addi	sp,sp,-16
 634:	e406                	sd	ra,8(sp)
 636:	e022                	sd	s0,0(sp)
 638:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 63a:	4589                	li	a1,2
 63c:	09c000ef          	jal	6d8 <sys_sbrk>
}
 640:	60a2                	ld	ra,8(sp)
 642:	6402                	ld	s0,0(sp)
 644:	0141                	addi	sp,sp,16
 646:	8082                	ret

0000000000000648 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 648:	4885                	li	a7,1
 ecall
 64a:	00000073          	ecall
 ret
 64e:	8082                	ret

0000000000000650 <exit>:
.global exit
exit:
 li a7, SYS_exit
 650:	4889                	li	a7,2
 ecall
 652:	00000073          	ecall
 ret
 656:	8082                	ret

0000000000000658 <wait>:
.global wait
wait:
 li a7, SYS_wait
 658:	488d                	li	a7,3
 ecall
 65a:	00000073          	ecall
 ret
 65e:	8082                	ret

0000000000000660 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 660:	4891                	li	a7,4
 ecall
 662:	00000073          	ecall
 ret
 666:	8082                	ret

0000000000000668 <read>:
.global read
read:
 li a7, SYS_read
 668:	4895                	li	a7,5
 ecall
 66a:	00000073          	ecall
 ret
 66e:	8082                	ret

0000000000000670 <write>:
.global write
write:
 li a7, SYS_write
 670:	48c1                	li	a7,16
 ecall
 672:	00000073          	ecall
 ret
 676:	8082                	ret

0000000000000678 <close>:
.global close
close:
 li a7, SYS_close
 678:	48d5                	li	a7,21
 ecall
 67a:	00000073          	ecall
 ret
 67e:	8082                	ret

0000000000000680 <kill>:
.global kill
kill:
 li a7, SYS_kill
 680:	4899                	li	a7,6
 ecall
 682:	00000073          	ecall
 ret
 686:	8082                	ret

0000000000000688 <exec>:
.global exec
exec:
 li a7, SYS_exec
 688:	489d                	li	a7,7
 ecall
 68a:	00000073          	ecall
 ret
 68e:	8082                	ret

0000000000000690 <open>:
.global open
open:
 li a7, SYS_open
 690:	48bd                	li	a7,15
 ecall
 692:	00000073          	ecall
 ret
 696:	8082                	ret

0000000000000698 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 698:	48c5                	li	a7,17
 ecall
 69a:	00000073          	ecall
 ret
 69e:	8082                	ret

00000000000006a0 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 6a0:	48c9                	li	a7,18
 ecall
 6a2:	00000073          	ecall
 ret
 6a6:	8082                	ret

00000000000006a8 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 6a8:	48a1                	li	a7,8
 ecall
 6aa:	00000073          	ecall
 ret
 6ae:	8082                	ret

00000000000006b0 <link>:
.global link
link:
 li a7, SYS_link
 6b0:	48cd                	li	a7,19
 ecall
 6b2:	00000073          	ecall
 ret
 6b6:	8082                	ret

00000000000006b8 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 6b8:	48d1                	li	a7,20
 ecall
 6ba:	00000073          	ecall
 ret
 6be:	8082                	ret

00000000000006c0 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 6c0:	48a5                	li	a7,9
 ecall
 6c2:	00000073          	ecall
 ret
 6c6:	8082                	ret

00000000000006c8 <dup>:
.global dup
dup:
 li a7, SYS_dup
 6c8:	48a9                	li	a7,10
 ecall
 6ca:	00000073          	ecall
 ret
 6ce:	8082                	ret

00000000000006d0 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 6d0:	48ad                	li	a7,11
 ecall
 6d2:	00000073          	ecall
 ret
 6d6:	8082                	ret

00000000000006d8 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 6d8:	48b1                	li	a7,12
 ecall
 6da:	00000073          	ecall
 ret
 6de:	8082                	ret

00000000000006e0 <pause>:
.global pause
pause:
 li a7, SYS_pause
 6e0:	48b5                	li	a7,13
 ecall
 6e2:	00000073          	ecall
 ret
 6e6:	8082                	ret

00000000000006e8 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 6e8:	48b9                	li	a7,14
 ecall
 6ea:	00000073          	ecall
 ret
 6ee:	8082                	ret

00000000000006f0 <sync>:
.global sync
sync:
 li a7, SYS_sync
 6f0:	48d9                	li	a7,22
 ecall
 6f2:	00000073          	ecall
 ret
 6f6:	8082                	ret

00000000000006f8 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 6f8:	48e5                	li	a7,25
 ecall
 6fa:	00000073          	ecall
 ret
 6fe:	8082                	ret

0000000000000700 <trace>:
.global trace
trace:
 li a7, SYS_trace
 700:	48f1                	li	a7,28
 ecall
 702:	00000073          	ecall
 ret
 706:	8082                	ret

0000000000000708 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 708:	48e9                	li	a7,26
 ecall
 70a:	00000073          	ecall
 ret
 70e:	8082                	ret

0000000000000710 <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 710:	48ed                	li	a7,27
 ecall
 712:	00000073          	ecall
 ret
 716:	8082                	ret

0000000000000718 <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 718:	48dd                	li	a7,23
 ecall
 71a:	00000073          	ecall
 ret
 71e:	8082                	ret

0000000000000720 <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 720:	48e1                	li	a7,24
 ecall
 722:	00000073          	ecall
 ret
 726:	8082                	ret

0000000000000728 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 728:	1101                	addi	sp,sp,-32
 72a:	ec06                	sd	ra,24(sp)
 72c:	e822                	sd	s0,16(sp)
 72e:	1000                	addi	s0,sp,32
 730:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 734:	4605                	li	a2,1
 736:	fef40593          	addi	a1,s0,-17
 73a:	f37ff0ef          	jal	670 <write>
}
 73e:	60e2                	ld	ra,24(sp)
 740:	6442                	ld	s0,16(sp)
 742:	6105                	addi	sp,sp,32
 744:	8082                	ret

0000000000000746 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 746:	715d                	addi	sp,sp,-80
 748:	e486                	sd	ra,72(sp)
 74a:	e0a2                	sd	s0,64(sp)
 74c:	f84a                	sd	s2,48(sp)
 74e:	0880                	addi	s0,sp,80
 750:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 752:	c299                	beqz	a3,758 <printint+0x12>
 754:	0805c363          	bltz	a1,7da <printint+0x94>
  neg = 0;
 758:	4881                	li	a7,0
 75a:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 75e:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 760:	00000517          	auipc	a0,0x0
 764:	53850513          	addi	a0,a0,1336 # c98 <digits>
 768:	883e                	mv	a6,a5
 76a:	2785                	addiw	a5,a5,1
 76c:	02c5f733          	remu	a4,a1,a2
 770:	972a                	add	a4,a4,a0
 772:	00074703          	lbu	a4,0(a4)
 776:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 77a:	872e                	mv	a4,a1
 77c:	02c5d5b3          	divu	a1,a1,a2
 780:	0685                	addi	a3,a3,1
 782:	fec773e3          	bgeu	a4,a2,768 <printint+0x22>
  if (neg)
 786:	00088b63          	beqz	a7,79c <printint+0x56>
    buf[i++] = '-';
 78a:	fd078793          	addi	a5,a5,-48
 78e:	97a2                	add	a5,a5,s0
 790:	02d00713          	li	a4,45
 794:	fee78423          	sb	a4,-24(a5)
 798:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 79c:	02f05a63          	blez	a5,7d0 <printint+0x8a>
 7a0:	fc26                	sd	s1,56(sp)
 7a2:	f44e                	sd	s3,40(sp)
 7a4:	fb840713          	addi	a4,s0,-72
 7a8:	00f704b3          	add	s1,a4,a5
 7ac:	fff70993          	addi	s3,a4,-1
 7b0:	99be                	add	s3,s3,a5
 7b2:	37fd                	addiw	a5,a5,-1
 7b4:	1782                	slli	a5,a5,0x20
 7b6:	9381                	srli	a5,a5,0x20
 7b8:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 7bc:	fff4c583          	lbu	a1,-1(s1)
 7c0:	854a                	mv	a0,s2
 7c2:	f67ff0ef          	jal	728 <putc>
  while (--i >= 0)
 7c6:	14fd                	addi	s1,s1,-1
 7c8:	ff349ae3          	bne	s1,s3,7bc <printint+0x76>
 7cc:	74e2                	ld	s1,56(sp)
 7ce:	79a2                	ld	s3,40(sp)
}
 7d0:	60a6                	ld	ra,72(sp)
 7d2:	6406                	ld	s0,64(sp)
 7d4:	7942                	ld	s2,48(sp)
 7d6:	6161                	addi	sp,sp,80
 7d8:	8082                	ret
    x = -xx;
 7da:	40b005b3          	neg	a1,a1
    neg = 1;
 7de:	4885                	li	a7,1
    x = -xx;
 7e0:	bfad                	j	75a <printint+0x14>

00000000000007e2 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 7e2:	711d                	addi	sp,sp,-96
 7e4:	ec86                	sd	ra,88(sp)
 7e6:	e8a2                	sd	s0,80(sp)
 7e8:	e0ca                	sd	s2,64(sp)
 7ea:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 7ec:	0005c903          	lbu	s2,0(a1)
 7f0:	28090663          	beqz	s2,a7c <vprintf+0x29a>
 7f4:	e4a6                	sd	s1,72(sp)
 7f6:	fc4e                	sd	s3,56(sp)
 7f8:	f852                	sd	s4,48(sp)
 7fa:	f456                	sd	s5,40(sp)
 7fc:	f05a                	sd	s6,32(sp)
 7fe:	ec5e                	sd	s7,24(sp)
 800:	e862                	sd	s8,16(sp)
 802:	e466                	sd	s9,8(sp)
 804:	8b2a                	mv	s6,a0
 806:	8a2e                	mv	s4,a1
 808:	8bb2                	mv	s7,a2
  state = 0;
 80a:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 80c:	4481                	li	s1,0
 80e:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 810:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 814:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 818:	06c00c93          	li	s9,108
 81c:	a005                	j	83c <vprintf+0x5a>
        putc(fd, c0);
 81e:	85ca                	mv	a1,s2
 820:	855a                	mv	a0,s6
 822:	f07ff0ef          	jal	728 <putc>
 826:	a019                	j	82c <vprintf+0x4a>
    } else if (state == '%') {
 828:	03598263          	beq	s3,s5,84c <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 82c:	2485                	addiw	s1,s1,1
 82e:	8726                	mv	a4,s1
 830:	009a07b3          	add	a5,s4,s1
 834:	0007c903          	lbu	s2,0(a5)
 838:	22090a63          	beqz	s2,a6c <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 83c:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 840:	fe0994e3          	bnez	s3,828 <vprintf+0x46>
      if (c0 == '%') {
 844:	fd579de3          	bne	a5,s5,81e <vprintf+0x3c>
        state = '%';
 848:	89be                	mv	s3,a5
 84a:	b7cd                	j	82c <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 84c:	00ea06b3          	add	a3,s4,a4
 850:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 854:	8636                	mv	a2,a3
      if (c1)
 856:	c681                	beqz	a3,85e <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 858:	9752                	add	a4,a4,s4
 85a:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 85e:	05878363          	beq	a5,s8,8a4 <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 862:	05978d63          	beq	a5,s9,8bc <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 866:	07500713          	li	a4,117
 86a:	0ee78763          	beq	a5,a4,958 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 86e:	07800713          	li	a4,120
 872:	12e78963          	beq	a5,a4,9a4 <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 876:	07000713          	li	a4,112
 87a:	14e78e63          	beq	a5,a4,9d6 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 87e:	06300713          	li	a4,99
 882:	18e78e63          	beq	a5,a4,a1e <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 886:	07300713          	li	a4,115
 88a:	1ae78463          	beq	a5,a4,a32 <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 88e:	02500713          	li	a4,37
 892:	04e79563          	bne	a5,a4,8dc <vprintf+0xfa>
        putc(fd, '%');
 896:	02500593          	li	a1,37
 89a:	855a                	mv	a0,s6
 89c:	e8dff0ef          	jal	728 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 8a0:	4981                	li	s3,0
 8a2:	b769                	j	82c <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 8a4:	008b8913          	addi	s2,s7,8
 8a8:	4685                	li	a3,1
 8aa:	4629                	li	a2,10
 8ac:	000ba583          	lw	a1,0(s7)
 8b0:	855a                	mv	a0,s6
 8b2:	e95ff0ef          	jal	746 <printint>
 8b6:	8bca                	mv	s7,s2
      state = 0;
 8b8:	4981                	li	s3,0
 8ba:	bf8d                	j	82c <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 8bc:	06400793          	li	a5,100
 8c0:	02f68963          	beq	a3,a5,8f2 <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 8c4:	06c00793          	li	a5,108
 8c8:	04f68263          	beq	a3,a5,90c <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 8cc:	07500793          	li	a5,117
 8d0:	0af68063          	beq	a3,a5,970 <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 8d4:	07800793          	li	a5,120
 8d8:	0ef68263          	beq	a3,a5,9bc <vprintf+0x1da>
        putc(fd, '%');
 8dc:	02500593          	li	a1,37
 8e0:	855a                	mv	a0,s6
 8e2:	e47ff0ef          	jal	728 <putc>
        putc(fd, c0);
 8e6:	85ca                	mv	a1,s2
 8e8:	855a                	mv	a0,s6
 8ea:	e3fff0ef          	jal	728 <putc>
      state = 0;
 8ee:	4981                	li	s3,0
 8f0:	bf35                	j	82c <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 8f2:	008b8913          	addi	s2,s7,8
 8f6:	4685                	li	a3,1
 8f8:	4629                	li	a2,10
 8fa:	000bb583          	ld	a1,0(s7)
 8fe:	855a                	mv	a0,s6
 900:	e47ff0ef          	jal	746 <printint>
        i += 1;
 904:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 906:	8bca                	mv	s7,s2
      state = 0;
 908:	4981                	li	s3,0
        i += 1;
 90a:	b70d                	j	82c <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 90c:	06400793          	li	a5,100
 910:	02f60763          	beq	a2,a5,93e <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 914:	07500793          	li	a5,117
 918:	06f60963          	beq	a2,a5,98a <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 91c:	07800793          	li	a5,120
 920:	faf61ee3          	bne	a2,a5,8dc <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 924:	008b8913          	addi	s2,s7,8
 928:	4681                	li	a3,0
 92a:	4641                	li	a2,16
 92c:	000bb583          	ld	a1,0(s7)
 930:	855a                	mv	a0,s6
 932:	e15ff0ef          	jal	746 <printint>
        i += 2;
 936:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 938:	8bca                	mv	s7,s2
      state = 0;
 93a:	4981                	li	s3,0
        i += 2;
 93c:	bdc5                	j	82c <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 93e:	008b8913          	addi	s2,s7,8
 942:	4685                	li	a3,1
 944:	4629                	li	a2,10
 946:	000bb583          	ld	a1,0(s7)
 94a:	855a                	mv	a0,s6
 94c:	dfbff0ef          	jal	746 <printint>
        i += 2;
 950:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 952:	8bca                	mv	s7,s2
      state = 0;
 954:	4981                	li	s3,0
        i += 2;
 956:	bdd9                	j	82c <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 958:	008b8913          	addi	s2,s7,8
 95c:	4681                	li	a3,0
 95e:	4629                	li	a2,10
 960:	000be583          	lwu	a1,0(s7)
 964:	855a                	mv	a0,s6
 966:	de1ff0ef          	jal	746 <printint>
 96a:	8bca                	mv	s7,s2
      state = 0;
 96c:	4981                	li	s3,0
 96e:	bd7d                	j	82c <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 970:	008b8913          	addi	s2,s7,8
 974:	4681                	li	a3,0
 976:	4629                	li	a2,10
 978:	000bb583          	ld	a1,0(s7)
 97c:	855a                	mv	a0,s6
 97e:	dc9ff0ef          	jal	746 <printint>
        i += 1;
 982:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 984:	8bca                	mv	s7,s2
      state = 0;
 986:	4981                	li	s3,0
        i += 1;
 988:	b555                	j	82c <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 98a:	008b8913          	addi	s2,s7,8
 98e:	4681                	li	a3,0
 990:	4629                	li	a2,10
 992:	000bb583          	ld	a1,0(s7)
 996:	855a                	mv	a0,s6
 998:	dafff0ef          	jal	746 <printint>
        i += 2;
 99c:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 99e:	8bca                	mv	s7,s2
      state = 0;
 9a0:	4981                	li	s3,0
        i += 2;
 9a2:	b569                	j	82c <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 9a4:	008b8913          	addi	s2,s7,8
 9a8:	4681                	li	a3,0
 9aa:	4641                	li	a2,16
 9ac:	000be583          	lwu	a1,0(s7)
 9b0:	855a                	mv	a0,s6
 9b2:	d95ff0ef          	jal	746 <printint>
 9b6:	8bca                	mv	s7,s2
      state = 0;
 9b8:	4981                	li	s3,0
 9ba:	bd8d                	j	82c <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 9bc:	008b8913          	addi	s2,s7,8
 9c0:	4681                	li	a3,0
 9c2:	4641                	li	a2,16
 9c4:	000bb583          	ld	a1,0(s7)
 9c8:	855a                	mv	a0,s6
 9ca:	d7dff0ef          	jal	746 <printint>
        i += 1;
 9ce:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 9d0:	8bca                	mv	s7,s2
      state = 0;
 9d2:	4981                	li	s3,0
        i += 1;
 9d4:	bda1                	j	82c <vprintf+0x4a>
 9d6:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 9d8:	008b8d13          	addi	s10,s7,8
 9dc:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 9e0:	03000593          	li	a1,48
 9e4:	855a                	mv	a0,s6
 9e6:	d43ff0ef          	jal	728 <putc>
  putc(fd, 'x');
 9ea:	07800593          	li	a1,120
 9ee:	855a                	mv	a0,s6
 9f0:	d39ff0ef          	jal	728 <putc>
 9f4:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 9f6:	00000b97          	auipc	s7,0x0
 9fa:	2a2b8b93          	addi	s7,s7,674 # c98 <digits>
 9fe:	03c9d793          	srli	a5,s3,0x3c
 a02:	97de                	add	a5,a5,s7
 a04:	0007c583          	lbu	a1,0(a5)
 a08:	855a                	mv	a0,s6
 a0a:	d1fff0ef          	jal	728 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 a0e:	0992                	slli	s3,s3,0x4
 a10:	397d                	addiw	s2,s2,-1
 a12:	fe0916e3          	bnez	s2,9fe <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 a16:	8bea                	mv	s7,s10
      state = 0;
 a18:	4981                	li	s3,0
 a1a:	6d02                	ld	s10,0(sp)
 a1c:	bd01                	j	82c <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 a1e:	008b8913          	addi	s2,s7,8
 a22:	000bc583          	lbu	a1,0(s7)
 a26:	855a                	mv	a0,s6
 a28:	d01ff0ef          	jal	728 <putc>
 a2c:	8bca                	mv	s7,s2
      state = 0;
 a2e:	4981                	li	s3,0
 a30:	bbf5                	j	82c <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 a32:	008b8993          	addi	s3,s7,8
 a36:	000bb903          	ld	s2,0(s7)
 a3a:	00090f63          	beqz	s2,a58 <vprintf+0x276>
        for (; *s; s++)
 a3e:	00094583          	lbu	a1,0(s2)
 a42:	c195                	beqz	a1,a66 <vprintf+0x284>
          putc(fd, *s);
 a44:	855a                	mv	a0,s6
 a46:	ce3ff0ef          	jal	728 <putc>
        for (; *s; s++)
 a4a:	0905                	addi	s2,s2,1
 a4c:	00094583          	lbu	a1,0(s2)
 a50:	f9f5                	bnez	a1,a44 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 a52:	8bce                	mv	s7,s3
      state = 0;
 a54:	4981                	li	s3,0
 a56:	bbd9                	j	82c <vprintf+0x4a>
          s = "(null)";
 a58:	00000917          	auipc	s2,0x0
 a5c:	23890913          	addi	s2,s2,568 # c90 <malloc+0x12c>
        for (; *s; s++)
 a60:	02800593          	li	a1,40
 a64:	b7c5                	j	a44 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 a66:	8bce                	mv	s7,s3
      state = 0;
 a68:	4981                	li	s3,0
 a6a:	b3c9                	j	82c <vprintf+0x4a>
 a6c:	64a6                	ld	s1,72(sp)
 a6e:	79e2                	ld	s3,56(sp)
 a70:	7a42                	ld	s4,48(sp)
 a72:	7aa2                	ld	s5,40(sp)
 a74:	7b02                	ld	s6,32(sp)
 a76:	6be2                	ld	s7,24(sp)
 a78:	6c42                	ld	s8,16(sp)
 a7a:	6ca2                	ld	s9,8(sp)
    }
  }
}
 a7c:	60e6                	ld	ra,88(sp)
 a7e:	6446                	ld	s0,80(sp)
 a80:	6906                	ld	s2,64(sp)
 a82:	6125                	addi	sp,sp,96
 a84:	8082                	ret

0000000000000a86 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 a86:	715d                	addi	sp,sp,-80
 a88:	ec06                	sd	ra,24(sp)
 a8a:	e822                	sd	s0,16(sp)
 a8c:	1000                	addi	s0,sp,32
 a8e:	e010                	sd	a2,0(s0)
 a90:	e414                	sd	a3,8(s0)
 a92:	e818                	sd	a4,16(s0)
 a94:	ec1c                	sd	a5,24(s0)
 a96:	03043023          	sd	a6,32(s0)
 a9a:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 a9e:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 aa2:	8622                	mv	a2,s0
 aa4:	d3fff0ef          	jal	7e2 <vprintf>
}
 aa8:	60e2                	ld	ra,24(sp)
 aaa:	6442                	ld	s0,16(sp)
 aac:	6161                	addi	sp,sp,80
 aae:	8082                	ret

0000000000000ab0 <printf>:

void
printf(const char *fmt, ...)
{
 ab0:	711d                	addi	sp,sp,-96
 ab2:	ec06                	sd	ra,24(sp)
 ab4:	e822                	sd	s0,16(sp)
 ab6:	1000                	addi	s0,sp,32
 ab8:	e40c                	sd	a1,8(s0)
 aba:	e810                	sd	a2,16(s0)
 abc:	ec14                	sd	a3,24(s0)
 abe:	f018                	sd	a4,32(s0)
 ac0:	f41c                	sd	a5,40(s0)
 ac2:	03043823          	sd	a6,48(s0)
 ac6:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 aca:	00840613          	addi	a2,s0,8
 ace:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 ad2:	85aa                	mv	a1,a0
 ad4:	4505                	li	a0,1
 ad6:	d0dff0ef          	jal	7e2 <vprintf>
}
 ada:	60e2                	ld	ra,24(sp)
 adc:	6442                	ld	s0,16(sp)
 ade:	6125                	addi	sp,sp,96
 ae0:	8082                	ret

0000000000000ae2 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 ae2:	1141                	addi	sp,sp,-16
 ae4:	e422                	sd	s0,8(sp)
 ae6:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 ae8:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 aec:	00001797          	auipc	a5,0x1
 af0:	51c7b783          	ld	a5,1308(a5) # 2008 <freep>
 af4:	a02d                	j	b1e <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 af6:	4618                	lw	a4,8(a2)
 af8:	9f2d                	addw	a4,a4,a1
 afa:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 afe:	6398                	ld	a4,0(a5)
 b00:	6310                	ld	a2,0(a4)
 b02:	a83d                	j	b40 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 b04:	ff852703          	lw	a4,-8(a0)
 b08:	9f31                	addw	a4,a4,a2
 b0a:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 b0c:	ff053683          	ld	a3,-16(a0)
 b10:	a091                	j	b54 <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b12:	6398                	ld	a4,0(a5)
 b14:	00e7e463          	bltu	a5,a4,b1c <free+0x3a>
 b18:	00e6ea63          	bltu	a3,a4,b2c <free+0x4a>
{
 b1c:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b1e:	fed7fae3          	bgeu	a5,a3,b12 <free+0x30>
 b22:	6398                	ld	a4,0(a5)
 b24:	00e6e463          	bltu	a3,a4,b2c <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b28:	fee7eae3          	bltu	a5,a4,b1c <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 b2c:	ff852583          	lw	a1,-8(a0)
 b30:	6390                	ld	a2,0(a5)
 b32:	02059813          	slli	a6,a1,0x20
 b36:	01c85713          	srli	a4,a6,0x1c
 b3a:	9736                	add	a4,a4,a3
 b3c:	fae60de3          	beq	a2,a4,af6 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 b40:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 b44:	4790                	lw	a2,8(a5)
 b46:	02061593          	slli	a1,a2,0x20
 b4a:	01c5d713          	srli	a4,a1,0x1c
 b4e:	973e                	add	a4,a4,a5
 b50:	fae68ae3          	beq	a3,a4,b04 <free+0x22>
    p->s.ptr = bp->s.ptr;
 b54:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 b56:	00001717          	auipc	a4,0x1
 b5a:	4af73923          	sd	a5,1202(a4) # 2008 <freep>
}
 b5e:	6422                	ld	s0,8(sp)
 b60:	0141                	addi	sp,sp,16
 b62:	8082                	ret

0000000000000b64 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 b64:	7139                	addi	sp,sp,-64
 b66:	fc06                	sd	ra,56(sp)
 b68:	f822                	sd	s0,48(sp)
 b6a:	f426                	sd	s1,40(sp)
 b6c:	ec4e                	sd	s3,24(sp)
 b6e:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 b70:	02051493          	slli	s1,a0,0x20
 b74:	9081                	srli	s1,s1,0x20
 b76:	04bd                	addi	s1,s1,15
 b78:	8091                	srli	s1,s1,0x4
 b7a:	0014899b          	addiw	s3,s1,1
 b7e:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 b80:	00001517          	auipc	a0,0x1
 b84:	48853503          	ld	a0,1160(a0) # 2008 <freep>
 b88:	c915                	beqz	a0,bbc <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 b8a:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 b8c:	4798                	lw	a4,8(a5)
 b8e:	08977a63          	bgeu	a4,s1,c22 <malloc+0xbe>
 b92:	f04a                	sd	s2,32(sp)
 b94:	e852                	sd	s4,16(sp)
 b96:	e456                	sd	s5,8(sp)
 b98:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 b9a:	8a4e                	mv	s4,s3
 b9c:	0009871b          	sext.w	a4,s3
 ba0:	6685                	lui	a3,0x1
 ba2:	00d77363          	bgeu	a4,a3,ba8 <malloc+0x44>
 ba6:	6a05                	lui	s4,0x1
 ba8:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 bac:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 bb0:	00001917          	auipc	s2,0x1
 bb4:	45890913          	addi	s2,s2,1112 # 2008 <freep>
  if (p == SBRK_ERROR)
 bb8:	5afd                	li	s5,-1
 bba:	a081                	j	bfa <malloc+0x96>
 bbc:	f04a                	sd	s2,32(sp)
 bbe:	e852                	sd	s4,16(sp)
 bc0:	e456                	sd	s5,8(sp)
 bc2:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 bc4:	00012797          	auipc	a5,0x12
 bc8:	88c78793          	addi	a5,a5,-1908 # 12450 <base>
 bcc:	00001717          	auipc	a4,0x1
 bd0:	42f73e23          	sd	a5,1084(a4) # 2008 <freep>
 bd4:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 bd6:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 bda:	b7c1                	j	b9a <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 bdc:	6398                	ld	a4,0(a5)
 bde:	e118                	sd	a4,0(a0)
 be0:	a8a9                	j	c3a <malloc+0xd6>
  hp->s.size = nu;
 be2:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 be6:	0541                	addi	a0,a0,16
 be8:	efbff0ef          	jal	ae2 <free>
  return freep;
 bec:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 bf0:	c12d                	beqz	a0,c52 <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 bf2:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 bf4:	4798                	lw	a4,8(a5)
 bf6:	02977263          	bgeu	a4,s1,c1a <malloc+0xb6>
    if (p == freep)
 bfa:	00093703          	ld	a4,0(s2)
 bfe:	853e                	mv	a0,a5
 c00:	fef719e3          	bne	a4,a5,bf2 <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 c04:	8552                	mv	a0,s4
 c06:	a17ff0ef          	jal	61c <sbrk>
  if (p == SBRK_ERROR)
 c0a:	fd551ce3          	bne	a0,s5,be2 <malloc+0x7e>
        return 0;
 c0e:	4501                	li	a0,0
 c10:	7902                	ld	s2,32(sp)
 c12:	6a42                	ld	s4,16(sp)
 c14:	6aa2                	ld	s5,8(sp)
 c16:	6b02                	ld	s6,0(sp)
 c18:	a03d                	j	c46 <malloc+0xe2>
 c1a:	7902                	ld	s2,32(sp)
 c1c:	6a42                	ld	s4,16(sp)
 c1e:	6aa2                	ld	s5,8(sp)
 c20:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 c22:	fae48de3          	beq	s1,a4,bdc <malloc+0x78>
        p->s.size -= nunits;
 c26:	4137073b          	subw	a4,a4,s3
 c2a:	c798                	sw	a4,8(a5)
        p += p->s.size;
 c2c:	02071693          	slli	a3,a4,0x20
 c30:	01c6d713          	srli	a4,a3,0x1c
 c34:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 c36:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 c3a:	00001717          	auipc	a4,0x1
 c3e:	3ca73723          	sd	a0,974(a4) # 2008 <freep>
      return (void *)(p + 1);
 c42:	01078513          	addi	a0,a5,16
  }
}
 c46:	70e2                	ld	ra,56(sp)
 c48:	7442                	ld	s0,48(sp)
 c4a:	74a2                	ld	s1,40(sp)
 c4c:	69e2                	ld	s3,24(sp)
 c4e:	6121                	addi	sp,sp,64
 c50:	8082                	ret
 c52:	7902                	ld	s2,32(sp)
 c54:	6a42                	ld	s4,16(sp)
 c56:	6aa2                	ld	s5,8(sp)
 c58:	6b02                	ld	s6,0(sp)
 c5a:	b7f5                	j	c46 <malloc+0xe2>
