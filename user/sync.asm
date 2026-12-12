
user/_sync:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:
#include "kernel/stat.h"
#include "user/user.h"

int
main(int argc, char *argv[])
{
   0:	1141                	addi	sp,sp,-16
   2:	e406                	sd	ra,8(sp)
   4:	e022                	sd	s0,0(sp)
   6:	0800                	addi	s0,sp,16
  sync();
   8:	6ac000ef          	jal	6b4 <sync>
  exit(0);
   c:	4501                	li	a0,0
   e:	606000ef          	jal	614 <exit>

0000000000000012 <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
  12:	1141                	addi	sp,sp,-16
  14:	e422                	sd	s0,8(sp)
  16:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
  18:	00004797          	auipc	a5,0x4
  1c:	0807a023          	sw	zero,128(a5) # 4098 <threads+0x2088>
  20:	00006797          	auipc	a5,0x6
  24:	1007a023          	sw	zero,256(a5) # 6120 <threads+0x4110>
  28:	00008797          	auipc	a5,0x8
  2c:	1807a023          	sw	zero,384(a5) # 81a8 <threads+0x6198>
  30:	0000a797          	auipc	a5,0xa
  34:	2007a023          	sw	zero,512(a5) # a230 <threads+0x8220>
  38:	0000c797          	auipc	a5,0xc
  3c:	2807a023          	sw	zero,640(a5) # c2b8 <threads+0xa2a8>
  40:	0000e797          	auipc	a5,0xe
  44:	3007a023          	sw	zero,768(a5) # e340 <threads+0xc330>
  48:	00010797          	auipc	a5,0x10
  4c:	3807a023          	sw	zero,896(a5) # 103c8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
  50:	4785                	li	a5,1
  52:	00002717          	auipc	a4,0x2
  56:	faf72f23          	sw	a5,-66(a4) # 2010 <threads>
  current_tid = 0;
  5a:	00002797          	auipc	a5,0x2
  5e:	fa07a323          	sw	zero,-90(a5) # 2000 <current_tid>
}
  62:	6422                	ld	s0,8(sp)
  64:	0141                	addi	sp,sp,16
  66:	8082                	ret

0000000000000068 <thread_self>:

int
thread_self(void)
{
  68:	1141                	addi	sp,sp,-16
  6a:	e422                	sd	s0,8(sp)
  6c:	0800                	addi	s0,sp,16
  return current_tid;
}
  6e:	00002517          	auipc	a0,0x2
  72:	f9252503          	lw	a0,-110(a0) # 2000 <current_tid>
  76:	6422                	ld	s0,8(sp)
  78:	0141                	addi	sp,sp,16
  7a:	8082                	ret

000000000000007c <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
  7c:	7139                	addi	sp,sp,-64
  7e:	fc06                	sd	ra,56(sp)
  80:	f822                	sd	s0,48(sp)
  82:	f426                	sd	s1,40(sp)
  84:	f04a                	sd	s2,32(sp)
  86:	ec4e                	sd	s3,24(sp)
  88:	e852                	sd	s4,16(sp)
  8a:	e456                	sd	s5,8(sp)
  8c:	e05a                	sd	s6,0(sp)
  8e:	0080                	addi	s0,sp,64
  90:	8aaa                	mv	s5,a0
  92:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
  94:	00004797          	auipc	a5,0x4
  98:	00478793          	addi	a5,a5,4 # 4098 <threads+0x2088>
  9c:	4485                	li	s1,1
  9e:	6689                	lui	a3,0x2
  a0:	08868693          	addi	a3,a3,136 # 2088 <threads+0x78>
  a4:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
  a6:	4398                	lw	a4,0(a5)
  a8:	c719                	beqz	a4,b6 <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
  aa:	2485                	addiw	s1,s1,1
  ac:	97b6                	add	a5,a5,a3
  ae:	fec49ce3          	bne	s1,a2,a6 <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
  b2:	54fd                	li	s1,-1
  b4:	a0b9                	j	102 <thread_create+0x86>
  if (tid < 0) {
  b6:	0604c163          	bltz	s1,118 <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
  ba:	6989                	lui	s3,0x2
  bc:	08898993          	addi	s3,s3,136 # 2088 <threads+0x78>
  c0:	03348933          	mul	s2,s1,s3
  c4:	00890513          	addi	a0,s2,8
  c8:	00002a17          	auipc	s4,0x2
  cc:	f48a0a13          	addi	s4,s4,-184 # 2010 <threads>
  d0:	07000613          	li	a2,112
  d4:	4581                	li	a1,0
  d6:	9552                	add	a0,a0,s4
  d8:	32a000ef          	jal	402 <memset>
  t->fn = fn;
  dc:	012a07b3          	add	a5,s4,s2
  e0:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
  e4:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
  e8:	994e                	add	s2,s2,s3
  ea:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
  ec:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
  f0:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
  f4:	00000717          	auipc	a4,0x0
  f8:	12070713          	addi	a4,a4,288 # 214 <thread_entry>
  fc:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
  fe:	4709                	li	a4,2
 100:	c398                	sw	a4,0(a5)

  return tid;
}
 102:	8526                	mv	a0,s1
 104:	70e2                	ld	ra,56(sp)
 106:	7442                	ld	s0,48(sp)
 108:	74a2                	ld	s1,40(sp)
 10a:	7902                	ld	s2,32(sp)
 10c:	69e2                	ld	s3,24(sp)
 10e:	6a42                	ld	s4,16(sp)
 110:	6aa2                	ld	s5,8(sp)
 112:	6b02                	ld	s6,0(sp)
 114:	6121                	addi	sp,sp,64
 116:	8082                	ret
    return -1;
 118:	54fd                	li	s1,-1
 11a:	b7e5                	j	102 <thread_create+0x86>

000000000000011c <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 11c:	00002817          	auipc	a6,0x2
 120:	ee482803          	lw	a6,-284(a6) # 2000 <current_tid>
 124:	0018071b          	addiw	a4,a6,1
 128:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 12c:	00002897          	auipc	a7,0x2
 130:	ee488893          	addi	a7,a7,-284 # 2010 <threads>
 134:	6609                	lui	a2,0x2
 136:	08860613          	addi	a2,a2,136 # 2088 <threads+0x78>
 13a:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 13c:	41f7569b          	sraiw	a3,a4,0x1f
 140:	01d6d69b          	srliw	a3,a3,0x1d
 144:	00e687bb          	addw	a5,a3,a4
 148:	8b9d                	andi	a5,a5,7
 14a:	9f95                	subw	a5,a5,a3
 14c:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 150:	02c586b3          	mul	a3,a1,a2
 154:	96c6                	add	a3,a3,a7
 156:	4294                	lw	a3,0(a3)
 158:	00a68663          	beq	a3,a0,164 <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 15c:	2705                	addiw	a4,a4,1
 15e:	fc671fe3          	bne	a4,t1,13c <thread_yield+0x20>
 162:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 164:	0605ce63          	bltz	a1,1e0 <thread_yield+0xc4>
{
 168:	1141                	addi	sp,sp,-16
 16a:	e406                	sd	ra,8(sp)
 16c:	e022                	sd	s0,0(sp)
 16e:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 170:	6709                	lui	a4,0x2
 172:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 176:	02e80733          	mul	a4,a6,a4
 17a:	00002697          	auipc	a3,0x2
 17e:	e9668693          	addi	a3,a3,-362 # 2010 <threads>
 182:	9736                	add	a4,a4,a3
 184:	4314                	lw	a3,0(a4)
 186:	4705                	li	a4,1
 188:	02e68f63          	beq	a3,a4,1c6 <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 18c:	00002517          	auipc	a0,0x2
 190:	e8450513          	addi	a0,a0,-380 # 2010 <threads>
 194:	6709                	lui	a4,0x2
 196:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 19a:	02e585b3          	mul	a1,a1,a4
 19e:	00b506b3          	add	a3,a0,a1
 1a2:	4605                	li	a2,1
 1a4:	c290                	sw	a2,0(a3)
  current_tid = next;
 1a6:	00002697          	auipc	a3,0x2
 1aa:	e4f6ad23          	sw	a5,-422(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 1ae:	05a1                	addi	a1,a1,8
 1b0:	02e80833          	mul	a6,a6,a4
 1b4:	0821                	addi	a6,a6,8
 1b6:	95aa                	add	a1,a1,a0
 1b8:	9542                	add	a0,a0,a6
 1ba:	15c000ef          	jal	316 <thread_switch>
}
 1be:	60a2                	ld	ra,8(sp)
 1c0:	6402                	ld	s0,0(sp)
 1c2:	0141                	addi	sp,sp,16
 1c4:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 1c6:	6709                	lui	a4,0x2
 1c8:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 1cc:	02e80733          	mul	a4,a6,a4
 1d0:	00002697          	auipc	a3,0x2
 1d4:	e4068693          	addi	a3,a3,-448 # 2010 <threads>
 1d8:	9736                	add	a4,a4,a3
 1da:	4689                	li	a3,2
 1dc:	c314                	sw	a3,0(a4)
 1de:	b77d                	j	18c <thread_yield+0x70>
 1e0:	8082                	ret

00000000000001e2 <thread_exit>:

void
thread_exit(void)
{
 1e2:	1141                	addi	sp,sp,-16
 1e4:	e406                	sd	ra,8(sp)
 1e6:	e022                	sd	s0,0(sp)
 1e8:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 1ea:	00002717          	auipc	a4,0x2
 1ee:	e1672703          	lw	a4,-490(a4) # 2000 <current_tid>
 1f2:	6789                	lui	a5,0x2
 1f4:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 1f8:	02f70733          	mul	a4,a4,a5
 1fc:	00002797          	auipc	a5,0x2
 200:	e1478793          	addi	a5,a5,-492 # 2010 <threads>
 204:	97ba                	add	a5,a5,a4
 206:	470d                	li	a4,3
 208:	c398                	sw	a4,0(a5)
  thread_yield();
 20a:	f13ff0ef          	jal	11c <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 20e:	4501                	li	a0,0
 210:	404000ef          	jal	614 <exit>

0000000000000214 <thread_entry>:
{
 214:	1141                	addi	sp,sp,-16
 216:	e406                	sd	ra,8(sp)
 218:	e022                	sd	s0,0(sp)
 21a:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 21c:	00002717          	auipc	a4,0x2
 220:	de472703          	lw	a4,-540(a4) # 2000 <current_tid>
  t->fn(t->arg);
 224:	6789                	lui	a5,0x2
 226:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 22a:	02f70733          	mul	a4,a4,a5
 22e:	00002797          	auipc	a5,0x2
 232:	de278793          	addi	a5,a5,-542 # 2010 <threads>
 236:	97ba                	add	a5,a5,a4
 238:	7fb8                	ld	a4,120(a5)
 23a:	63c8                	ld	a0,128(a5)
 23c:	9702                	jalr	a4
  thread_exit();
 23e:	fa5ff0ef          	jal	1e2 <thread_exit>

0000000000000242 <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 242:	479d                	li	a5,7
 244:	08a7e363          	bltu	a5,a0,2ca <thread_join+0x88>
{
 248:	7179                	addi	sp,sp,-48
 24a:	f406                	sd	ra,40(sp)
 24c:	f022                	sd	s0,32(sp)
 24e:	e44e                	sd	s3,8(sp)
 250:	1800                	addi	s0,sp,48
 252:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 254:	00002797          	auipc	a5,0x2
 258:	dac7a783          	lw	a5,-596(a5) # 2000 <current_tid>
 25c:	06a78963          	beq	a5,a0,2ce <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 260:	6789                	lui	a5,0x2
 262:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 266:	02f507b3          	mul	a5,a0,a5
 26a:	00002717          	auipc	a4,0x2
 26e:	da670713          	addi	a4,a4,-602 # 2010 <threads>
 272:	97ba                	add	a5,a5,a4
 274:	439c                	lw	a5,0(a5)
 276:	cfb1                	beqz	a5,2d2 <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 278:	470d                	li	a4,3
 27a:	02e78663          	beq	a5,a4,2a6 <thread_join+0x64>
 27e:	ec26                	sd	s1,24(sp)
 280:	e84a                	sd	s2,16(sp)
 282:	6789                	lui	a5,0x2
 284:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 288:	02f507b3          	mul	a5,a0,a5
 28c:	00002497          	auipc	s1,0x2
 290:	d8448493          	addi	s1,s1,-636 # 2010 <threads>
 294:	94be                	add	s1,s1,a5
 296:	490d                	li	s2,3
    thread_yield();
 298:	e85ff0ef          	jal	11c <thread_yield>
  while (threads[tid].state != T_EXITED) {
 29c:	409c                	lw	a5,0(s1)
 29e:	ff279de3          	bne	a5,s2,298 <thread_join+0x56>
 2a2:	64e2                	ld	s1,24(sp)
 2a4:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 2a6:	6789                	lui	a5,0x2
 2a8:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 2ac:	02f989b3          	mul	s3,s3,a5
 2b0:	00002797          	auipc	a5,0x2
 2b4:	d6078793          	addi	a5,a5,-672 # 2010 <threads>
 2b8:	97ce                	add	a5,a5,s3
 2ba:	0007a023          	sw	zero,0(a5)
  return 0;
 2be:	4501                	li	a0,0
}
 2c0:	70a2                	ld	ra,40(sp)
 2c2:	7402                	ld	s0,32(sp)
 2c4:	69a2                	ld	s3,8(sp)
 2c6:	6145                	addi	sp,sp,48
 2c8:	8082                	ret
    return -1;
 2ca:	557d                	li	a0,-1
}
 2cc:	8082                	ret
    return -1;
 2ce:	557d                	li	a0,-1
 2d0:	bfc5                	j	2c0 <thread_join+0x7e>
    return -1;
 2d2:	557d                	li	a0,-1
 2d4:	b7f5                	j	2c0 <thread_join+0x7e>

00000000000002d6 <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 2d6:	1101                	addi	sp,sp,-32
 2d8:	ec06                	sd	ra,24(sp)
 2da:	e822                	sd	s0,16(sp)
 2dc:	e426                	sd	s1,8(sp)
 2de:	e04a                	sd	s2,0(sp)
 2e0:	1000                	addi	s0,sp,32
 2e2:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 2e4:	4905                	li	s2,1
 2e6:	a019                	j	2ec <mutex_lock+0x16>
    thread_yield();
 2e8:	e35ff0ef          	jal	11c <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 2ec:	87ca                	mv	a5,s2
 2ee:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 2f2:	2781                	sext.w	a5,a5
 2f4:	fbf5                	bnez	a5,2e8 <mutex_lock+0x12>
  }
}
 2f6:	60e2                	ld	ra,24(sp)
 2f8:	6442                	ld	s0,16(sp)
 2fa:	64a2                	ld	s1,8(sp)
 2fc:	6902                	ld	s2,0(sp)
 2fe:	6105                	addi	sp,sp,32
 300:	8082                	ret

0000000000000302 <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 302:	1141                	addi	sp,sp,-16
 304:	e422                	sd	s0,8(sp)
 306:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 308:	0310000f          	fence	rw,w
 30c:	00052023          	sw	zero,0(a0)
}
 310:	6422                	ld	s0,8(sp)
 312:	0141                	addi	sp,sp,16
 314:	8082                	ret

0000000000000316 <thread_switch>:
 316:	00153023          	sd	ra,0(a0)
 31a:	00253423          	sd	sp,8(a0)
 31e:	e900                	sd	s0,16(a0)
 320:	ed04                	sd	s1,24(a0)
 322:	03253023          	sd	s2,32(a0)
 326:	03353423          	sd	s3,40(a0)
 32a:	03453823          	sd	s4,48(a0)
 32e:	03553c23          	sd	s5,56(a0)
 332:	05653023          	sd	s6,64(a0)
 336:	05753423          	sd	s7,72(a0)
 33a:	05853823          	sd	s8,80(a0)
 33e:	05953c23          	sd	s9,88(a0)
 342:	07a53023          	sd	s10,96(a0)
 346:	07b53423          	sd	s11,104(a0)
 34a:	0005b083          	ld	ra,0(a1)
 34e:	0085b103          	ld	sp,8(a1)
 352:	6980                	ld	s0,16(a1)
 354:	6d84                	ld	s1,24(a1)
 356:	0205b903          	ld	s2,32(a1)
 35a:	0285b983          	ld	s3,40(a1)
 35e:	0305ba03          	ld	s4,48(a1)
 362:	0385ba83          	ld	s5,56(a1)
 366:	0405bb03          	ld	s6,64(a1)
 36a:	0485bb83          	ld	s7,72(a1)
 36e:	0505bc03          	ld	s8,80(a1)
 372:	0585bc83          	ld	s9,88(a1)
 376:	0605bd03          	ld	s10,96(a1)
 37a:	0685bd83          	ld	s11,104(a1)
 37e:	8082                	ret

0000000000000380 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 380:	1141                	addi	sp,sp,-16
 382:	e406                	sd	ra,8(sp)
 384:	e022                	sd	s0,0(sp)
 386:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 388:	c79ff0ef          	jal	0 <main>
  exit(r);
 38c:	288000ef          	jal	614 <exit>

0000000000000390 <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 390:	1141                	addi	sp,sp,-16
 392:	e422                	sd	s0,8(sp)
 394:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 396:	87aa                	mv	a5,a0
 398:	0585                	addi	a1,a1,1
 39a:	0785                	addi	a5,a5,1
 39c:	fff5c703          	lbu	a4,-1(a1)
 3a0:	fee78fa3          	sb	a4,-1(a5)
 3a4:	fb75                	bnez	a4,398 <strcpy+0x8>
    ;
  return os;
}
 3a6:	6422                	ld	s0,8(sp)
 3a8:	0141                	addi	sp,sp,16
 3aa:	8082                	ret

00000000000003ac <strcmp>:

int
strcmp(const char *p, const char *q)
{
 3ac:	1141                	addi	sp,sp,-16
 3ae:	e422                	sd	s0,8(sp)
 3b0:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 3b2:	00054783          	lbu	a5,0(a0)
 3b6:	cb91                	beqz	a5,3ca <strcmp+0x1e>
 3b8:	0005c703          	lbu	a4,0(a1)
 3bc:	00f71763          	bne	a4,a5,3ca <strcmp+0x1e>
    p++, q++;
 3c0:	0505                	addi	a0,a0,1
 3c2:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 3c4:	00054783          	lbu	a5,0(a0)
 3c8:	fbe5                	bnez	a5,3b8 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 3ca:	0005c503          	lbu	a0,0(a1)
}
 3ce:	40a7853b          	subw	a0,a5,a0
 3d2:	6422                	ld	s0,8(sp)
 3d4:	0141                	addi	sp,sp,16
 3d6:	8082                	ret

00000000000003d8 <strlen>:

uint
strlen(const char *s)
{
 3d8:	1141                	addi	sp,sp,-16
 3da:	e422                	sd	s0,8(sp)
 3dc:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 3de:	00054783          	lbu	a5,0(a0)
 3e2:	cf91                	beqz	a5,3fe <strlen+0x26>
 3e4:	0505                	addi	a0,a0,1
 3e6:	87aa                	mv	a5,a0
 3e8:	86be                	mv	a3,a5
 3ea:	0785                	addi	a5,a5,1
 3ec:	fff7c703          	lbu	a4,-1(a5)
 3f0:	ff65                	bnez	a4,3e8 <strlen+0x10>
 3f2:	40a6853b          	subw	a0,a3,a0
 3f6:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 3f8:	6422                	ld	s0,8(sp)
 3fa:	0141                	addi	sp,sp,16
 3fc:	8082                	ret
  for (n = 0; s[n]; n++)
 3fe:	4501                	li	a0,0
 400:	bfe5                	j	3f8 <strlen+0x20>

0000000000000402 <memset>:

void *
memset(void *dst, int c, uint n)
{
 402:	1141                	addi	sp,sp,-16
 404:	e422                	sd	s0,8(sp)
 406:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 408:	ca19                	beqz	a2,41e <memset+0x1c>
 40a:	87aa                	mv	a5,a0
 40c:	1602                	slli	a2,a2,0x20
 40e:	9201                	srli	a2,a2,0x20
 410:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 414:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 418:	0785                	addi	a5,a5,1
 41a:	fee79de3          	bne	a5,a4,414 <memset+0x12>
  }
  return dst;
}
 41e:	6422                	ld	s0,8(sp)
 420:	0141                	addi	sp,sp,16
 422:	8082                	ret

0000000000000424 <strchr>:

char *
strchr(const char *s, char c)
{
 424:	1141                	addi	sp,sp,-16
 426:	e422                	sd	s0,8(sp)
 428:	0800                	addi	s0,sp,16
  for (; *s; s++)
 42a:	00054783          	lbu	a5,0(a0)
 42e:	cb99                	beqz	a5,444 <strchr+0x20>
    if (*s == c)
 430:	00f58763          	beq	a1,a5,43e <strchr+0x1a>
  for (; *s; s++)
 434:	0505                	addi	a0,a0,1
 436:	00054783          	lbu	a5,0(a0)
 43a:	fbfd                	bnez	a5,430 <strchr+0xc>
      return (char *)s;
  return 0;
 43c:	4501                	li	a0,0
}
 43e:	6422                	ld	s0,8(sp)
 440:	0141                	addi	sp,sp,16
 442:	8082                	ret
  return 0;
 444:	4501                	li	a0,0
 446:	bfe5                	j	43e <strchr+0x1a>

0000000000000448 <gets>:

char *
gets(char *buf, int max)
{
 448:	711d                	addi	sp,sp,-96
 44a:	ec86                	sd	ra,88(sp)
 44c:	e8a2                	sd	s0,80(sp)
 44e:	e4a6                	sd	s1,72(sp)
 450:	e0ca                	sd	s2,64(sp)
 452:	fc4e                	sd	s3,56(sp)
 454:	f852                	sd	s4,48(sp)
 456:	f456                	sd	s5,40(sp)
 458:	f05a                	sd	s6,32(sp)
 45a:	ec5e                	sd	s7,24(sp)
 45c:	1080                	addi	s0,sp,96
 45e:	8baa                	mv	s7,a0
 460:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 462:	892a                	mv	s2,a0
 464:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 466:	4aa9                	li	s5,10
 468:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 46a:	89a6                	mv	s3,s1
 46c:	2485                	addiw	s1,s1,1
 46e:	0344d663          	bge	s1,s4,49a <gets+0x52>
    cc = read(0, &c, 1);
 472:	4605                	li	a2,1
 474:	faf40593          	addi	a1,s0,-81
 478:	4501                	li	a0,0
 47a:	1b2000ef          	jal	62c <read>
    if (cc < 1)
 47e:	00a05e63          	blez	a0,49a <gets+0x52>
    buf[i++] = c;
 482:	faf44783          	lbu	a5,-81(s0)
 486:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 48a:	01578763          	beq	a5,s5,498 <gets+0x50>
 48e:	0905                	addi	s2,s2,1
 490:	fd679de3          	bne	a5,s6,46a <gets+0x22>
    buf[i++] = c;
 494:	89a6                	mv	s3,s1
 496:	a011                	j	49a <gets+0x52>
 498:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 49a:	99de                	add	s3,s3,s7
 49c:	00098023          	sb	zero,0(s3)
  return buf;
}
 4a0:	855e                	mv	a0,s7
 4a2:	60e6                	ld	ra,88(sp)
 4a4:	6446                	ld	s0,80(sp)
 4a6:	64a6                	ld	s1,72(sp)
 4a8:	6906                	ld	s2,64(sp)
 4aa:	79e2                	ld	s3,56(sp)
 4ac:	7a42                	ld	s4,48(sp)
 4ae:	7aa2                	ld	s5,40(sp)
 4b0:	7b02                	ld	s6,32(sp)
 4b2:	6be2                	ld	s7,24(sp)
 4b4:	6125                	addi	sp,sp,96
 4b6:	8082                	ret

00000000000004b8 <stat>:

int
stat(const char *n, struct stat *st)
{
 4b8:	1101                	addi	sp,sp,-32
 4ba:	ec06                	sd	ra,24(sp)
 4bc:	e822                	sd	s0,16(sp)
 4be:	e04a                	sd	s2,0(sp)
 4c0:	1000                	addi	s0,sp,32
 4c2:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 4c4:	4581                	li	a1,0
 4c6:	18e000ef          	jal	654 <open>
  if (fd < 0)
 4ca:	02054263          	bltz	a0,4ee <stat+0x36>
 4ce:	e426                	sd	s1,8(sp)
 4d0:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 4d2:	85ca                	mv	a1,s2
 4d4:	198000ef          	jal	66c <fstat>
 4d8:	892a                	mv	s2,a0
  close(fd);
 4da:	8526                	mv	a0,s1
 4dc:	160000ef          	jal	63c <close>
  return r;
 4e0:	64a2                	ld	s1,8(sp)
}
 4e2:	854a                	mv	a0,s2
 4e4:	60e2                	ld	ra,24(sp)
 4e6:	6442                	ld	s0,16(sp)
 4e8:	6902                	ld	s2,0(sp)
 4ea:	6105                	addi	sp,sp,32
 4ec:	8082                	ret
    return -1;
 4ee:	597d                	li	s2,-1
 4f0:	bfcd                	j	4e2 <stat+0x2a>

00000000000004f2 <atoi>:

int
atoi(const char *s)
{
 4f2:	1141                	addi	sp,sp,-16
 4f4:	e422                	sd	s0,8(sp)
 4f6:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 4f8:	00054683          	lbu	a3,0(a0)
 4fc:	fd06879b          	addiw	a5,a3,-48
 500:	0ff7f793          	zext.b	a5,a5
 504:	4625                	li	a2,9
 506:	02f66863          	bltu	a2,a5,536 <atoi+0x44>
 50a:	872a                	mv	a4,a0
  n = 0;
 50c:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 50e:	0705                	addi	a4,a4,1
 510:	0025179b          	slliw	a5,a0,0x2
 514:	9fa9                	addw	a5,a5,a0
 516:	0017979b          	slliw	a5,a5,0x1
 51a:	9fb5                	addw	a5,a5,a3
 51c:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 520:	00074683          	lbu	a3,0(a4)
 524:	fd06879b          	addiw	a5,a3,-48
 528:	0ff7f793          	zext.b	a5,a5
 52c:	fef671e3          	bgeu	a2,a5,50e <atoi+0x1c>
  return n;
}
 530:	6422                	ld	s0,8(sp)
 532:	0141                	addi	sp,sp,16
 534:	8082                	ret
  n = 0;
 536:	4501                	li	a0,0
 538:	bfe5                	j	530 <atoi+0x3e>

000000000000053a <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 53a:	1141                	addi	sp,sp,-16
 53c:	e422                	sd	s0,8(sp)
 53e:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 540:	02b57463          	bgeu	a0,a1,568 <memmove+0x2e>
    while (n-- > 0)
 544:	00c05f63          	blez	a2,562 <memmove+0x28>
 548:	1602                	slli	a2,a2,0x20
 54a:	9201                	srli	a2,a2,0x20
 54c:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 550:	872a                	mv	a4,a0
      *dst++ = *src++;
 552:	0585                	addi	a1,a1,1
 554:	0705                	addi	a4,a4,1
 556:	fff5c683          	lbu	a3,-1(a1)
 55a:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 55e:	fef71ae3          	bne	a4,a5,552 <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 562:	6422                	ld	s0,8(sp)
 564:	0141                	addi	sp,sp,16
 566:	8082                	ret
    dst += n;
 568:	00c50733          	add	a4,a0,a2
    src += n;
 56c:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 56e:	fec05ae3          	blez	a2,562 <memmove+0x28>
 572:	fff6079b          	addiw	a5,a2,-1
 576:	1782                	slli	a5,a5,0x20
 578:	9381                	srli	a5,a5,0x20
 57a:	fff7c793          	not	a5,a5
 57e:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 580:	15fd                	addi	a1,a1,-1
 582:	177d                	addi	a4,a4,-1
 584:	0005c683          	lbu	a3,0(a1)
 588:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 58c:	fee79ae3          	bne	a5,a4,580 <memmove+0x46>
 590:	bfc9                	j	562 <memmove+0x28>

0000000000000592 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 592:	1141                	addi	sp,sp,-16
 594:	e422                	sd	s0,8(sp)
 596:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 598:	ca05                	beqz	a2,5c8 <memcmp+0x36>
 59a:	fff6069b          	addiw	a3,a2,-1
 59e:	1682                	slli	a3,a3,0x20
 5a0:	9281                	srli	a3,a3,0x20
 5a2:	0685                	addi	a3,a3,1
 5a4:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 5a6:	00054783          	lbu	a5,0(a0)
 5aa:	0005c703          	lbu	a4,0(a1)
 5ae:	00e79863          	bne	a5,a4,5be <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 5b2:	0505                	addi	a0,a0,1
    p2++;
 5b4:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 5b6:	fed518e3          	bne	a0,a3,5a6 <memcmp+0x14>
  }
  return 0;
 5ba:	4501                	li	a0,0
 5bc:	a019                	j	5c2 <memcmp+0x30>
      return *p1 - *p2;
 5be:	40e7853b          	subw	a0,a5,a4
}
 5c2:	6422                	ld	s0,8(sp)
 5c4:	0141                	addi	sp,sp,16
 5c6:	8082                	ret
  return 0;
 5c8:	4501                	li	a0,0
 5ca:	bfe5                	j	5c2 <memcmp+0x30>

00000000000005cc <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 5cc:	1141                	addi	sp,sp,-16
 5ce:	e406                	sd	ra,8(sp)
 5d0:	e022                	sd	s0,0(sp)
 5d2:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 5d4:	f67ff0ef          	jal	53a <memmove>
}
 5d8:	60a2                	ld	ra,8(sp)
 5da:	6402                	ld	s0,0(sp)
 5dc:	0141                	addi	sp,sp,16
 5de:	8082                	ret

00000000000005e0 <sbrk>:

char *
sbrk(int n)
{
 5e0:	1141                	addi	sp,sp,-16
 5e2:	e406                	sd	ra,8(sp)
 5e4:	e022                	sd	s0,0(sp)
 5e6:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 5e8:	4585                	li	a1,1
 5ea:	0b2000ef          	jal	69c <sys_sbrk>
}
 5ee:	60a2                	ld	ra,8(sp)
 5f0:	6402                	ld	s0,0(sp)
 5f2:	0141                	addi	sp,sp,16
 5f4:	8082                	ret

00000000000005f6 <sbrklazy>:

char *
sbrklazy(int n)
{
 5f6:	1141                	addi	sp,sp,-16
 5f8:	e406                	sd	ra,8(sp)
 5fa:	e022                	sd	s0,0(sp)
 5fc:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 5fe:	4589                	li	a1,2
 600:	09c000ef          	jal	69c <sys_sbrk>
}
 604:	60a2                	ld	ra,8(sp)
 606:	6402                	ld	s0,0(sp)
 608:	0141                	addi	sp,sp,16
 60a:	8082                	ret

000000000000060c <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 60c:	4885                	li	a7,1
 ecall
 60e:	00000073          	ecall
 ret
 612:	8082                	ret

0000000000000614 <exit>:
.global exit
exit:
 li a7, SYS_exit
 614:	4889                	li	a7,2
 ecall
 616:	00000073          	ecall
 ret
 61a:	8082                	ret

000000000000061c <wait>:
.global wait
wait:
 li a7, SYS_wait
 61c:	488d                	li	a7,3
 ecall
 61e:	00000073          	ecall
 ret
 622:	8082                	ret

0000000000000624 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 624:	4891                	li	a7,4
 ecall
 626:	00000073          	ecall
 ret
 62a:	8082                	ret

000000000000062c <read>:
.global read
read:
 li a7, SYS_read
 62c:	4895                	li	a7,5
 ecall
 62e:	00000073          	ecall
 ret
 632:	8082                	ret

0000000000000634 <write>:
.global write
write:
 li a7, SYS_write
 634:	48c1                	li	a7,16
 ecall
 636:	00000073          	ecall
 ret
 63a:	8082                	ret

000000000000063c <close>:
.global close
close:
 li a7, SYS_close
 63c:	48d5                	li	a7,21
 ecall
 63e:	00000073          	ecall
 ret
 642:	8082                	ret

0000000000000644 <kill>:
.global kill
kill:
 li a7, SYS_kill
 644:	4899                	li	a7,6
 ecall
 646:	00000073          	ecall
 ret
 64a:	8082                	ret

000000000000064c <exec>:
.global exec
exec:
 li a7, SYS_exec
 64c:	489d                	li	a7,7
 ecall
 64e:	00000073          	ecall
 ret
 652:	8082                	ret

0000000000000654 <open>:
.global open
open:
 li a7, SYS_open
 654:	48bd                	li	a7,15
 ecall
 656:	00000073          	ecall
 ret
 65a:	8082                	ret

000000000000065c <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 65c:	48c5                	li	a7,17
 ecall
 65e:	00000073          	ecall
 ret
 662:	8082                	ret

0000000000000664 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 664:	48c9                	li	a7,18
 ecall
 666:	00000073          	ecall
 ret
 66a:	8082                	ret

000000000000066c <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 66c:	48a1                	li	a7,8
 ecall
 66e:	00000073          	ecall
 ret
 672:	8082                	ret

0000000000000674 <link>:
.global link
link:
 li a7, SYS_link
 674:	48cd                	li	a7,19
 ecall
 676:	00000073          	ecall
 ret
 67a:	8082                	ret

000000000000067c <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 67c:	48d1                	li	a7,20
 ecall
 67e:	00000073          	ecall
 ret
 682:	8082                	ret

0000000000000684 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 684:	48a5                	li	a7,9
 ecall
 686:	00000073          	ecall
 ret
 68a:	8082                	ret

000000000000068c <dup>:
.global dup
dup:
 li a7, SYS_dup
 68c:	48a9                	li	a7,10
 ecall
 68e:	00000073          	ecall
 ret
 692:	8082                	ret

0000000000000694 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 694:	48ad                	li	a7,11
 ecall
 696:	00000073          	ecall
 ret
 69a:	8082                	ret

000000000000069c <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 69c:	48b1                	li	a7,12
 ecall
 69e:	00000073          	ecall
 ret
 6a2:	8082                	ret

00000000000006a4 <pause>:
.global pause
pause:
 li a7, SYS_pause
 6a4:	48b5                	li	a7,13
 ecall
 6a6:	00000073          	ecall
 ret
 6aa:	8082                	ret

00000000000006ac <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 6ac:	48b9                	li	a7,14
 ecall
 6ae:	00000073          	ecall
 ret
 6b2:	8082                	ret

00000000000006b4 <sync>:
.global sync
sync:
 li a7, SYS_sync
 6b4:	48d9                	li	a7,22
 ecall
 6b6:	00000073          	ecall
 ret
 6ba:	8082                	ret

00000000000006bc <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 6bc:	48e5                	li	a7,25
 ecall
 6be:	00000073          	ecall
 ret
 6c2:	8082                	ret

00000000000006c4 <trace>:
.global trace
trace:
 li a7, SYS_trace
 6c4:	48f1                	li	a7,28
 ecall
 6c6:	00000073          	ecall
 ret
 6ca:	8082                	ret

00000000000006cc <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 6cc:	48e9                	li	a7,26
 ecall
 6ce:	00000073          	ecall
 ret
 6d2:	8082                	ret

00000000000006d4 <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 6d4:	48ed                	li	a7,27
 ecall
 6d6:	00000073          	ecall
 ret
 6da:	8082                	ret

00000000000006dc <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 6dc:	48dd                	li	a7,23
 ecall
 6de:	00000073          	ecall
 ret
 6e2:	8082                	ret

00000000000006e4 <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 6e4:	48e1                	li	a7,24
 ecall
 6e6:	00000073          	ecall
 ret
 6ea:	8082                	ret

00000000000006ec <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 6ec:	1101                	addi	sp,sp,-32
 6ee:	ec06                	sd	ra,24(sp)
 6f0:	e822                	sd	s0,16(sp)
 6f2:	1000                	addi	s0,sp,32
 6f4:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 6f8:	4605                	li	a2,1
 6fa:	fef40593          	addi	a1,s0,-17
 6fe:	f37ff0ef          	jal	634 <write>
}
 702:	60e2                	ld	ra,24(sp)
 704:	6442                	ld	s0,16(sp)
 706:	6105                	addi	sp,sp,32
 708:	8082                	ret

000000000000070a <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 70a:	715d                	addi	sp,sp,-80
 70c:	e486                	sd	ra,72(sp)
 70e:	e0a2                	sd	s0,64(sp)
 710:	f84a                	sd	s2,48(sp)
 712:	0880                	addi	s0,sp,80
 714:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 716:	c299                	beqz	a3,71c <printint+0x12>
 718:	0805c363          	bltz	a1,79e <printint+0x94>
  neg = 0;
 71c:	4881                	li	a7,0
 71e:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 722:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 724:	00000517          	auipc	a0,0x0
 728:	50450513          	addi	a0,a0,1284 # c28 <digits>
 72c:	883e                	mv	a6,a5
 72e:	2785                	addiw	a5,a5,1
 730:	02c5f733          	remu	a4,a1,a2
 734:	972a                	add	a4,a4,a0
 736:	00074703          	lbu	a4,0(a4)
 73a:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 73e:	872e                	mv	a4,a1
 740:	02c5d5b3          	divu	a1,a1,a2
 744:	0685                	addi	a3,a3,1
 746:	fec773e3          	bgeu	a4,a2,72c <printint+0x22>
  if (neg)
 74a:	00088b63          	beqz	a7,760 <printint+0x56>
    buf[i++] = '-';
 74e:	fd078793          	addi	a5,a5,-48
 752:	97a2                	add	a5,a5,s0
 754:	02d00713          	li	a4,45
 758:	fee78423          	sb	a4,-24(a5)
 75c:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 760:	02f05a63          	blez	a5,794 <printint+0x8a>
 764:	fc26                	sd	s1,56(sp)
 766:	f44e                	sd	s3,40(sp)
 768:	fb840713          	addi	a4,s0,-72
 76c:	00f704b3          	add	s1,a4,a5
 770:	fff70993          	addi	s3,a4,-1
 774:	99be                	add	s3,s3,a5
 776:	37fd                	addiw	a5,a5,-1
 778:	1782                	slli	a5,a5,0x20
 77a:	9381                	srli	a5,a5,0x20
 77c:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 780:	fff4c583          	lbu	a1,-1(s1)
 784:	854a                	mv	a0,s2
 786:	f67ff0ef          	jal	6ec <putc>
  while (--i >= 0)
 78a:	14fd                	addi	s1,s1,-1
 78c:	ff349ae3          	bne	s1,s3,780 <printint+0x76>
 790:	74e2                	ld	s1,56(sp)
 792:	79a2                	ld	s3,40(sp)
}
 794:	60a6                	ld	ra,72(sp)
 796:	6406                	ld	s0,64(sp)
 798:	7942                	ld	s2,48(sp)
 79a:	6161                	addi	sp,sp,80
 79c:	8082                	ret
    x = -xx;
 79e:	40b005b3          	neg	a1,a1
    neg = 1;
 7a2:	4885                	li	a7,1
    x = -xx;
 7a4:	bfad                	j	71e <printint+0x14>

00000000000007a6 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 7a6:	711d                	addi	sp,sp,-96
 7a8:	ec86                	sd	ra,88(sp)
 7aa:	e8a2                	sd	s0,80(sp)
 7ac:	e0ca                	sd	s2,64(sp)
 7ae:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 7b0:	0005c903          	lbu	s2,0(a1)
 7b4:	28090663          	beqz	s2,a40 <vprintf+0x29a>
 7b8:	e4a6                	sd	s1,72(sp)
 7ba:	fc4e                	sd	s3,56(sp)
 7bc:	f852                	sd	s4,48(sp)
 7be:	f456                	sd	s5,40(sp)
 7c0:	f05a                	sd	s6,32(sp)
 7c2:	ec5e                	sd	s7,24(sp)
 7c4:	e862                	sd	s8,16(sp)
 7c6:	e466                	sd	s9,8(sp)
 7c8:	8b2a                	mv	s6,a0
 7ca:	8a2e                	mv	s4,a1
 7cc:	8bb2                	mv	s7,a2
  state = 0;
 7ce:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 7d0:	4481                	li	s1,0
 7d2:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 7d4:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 7d8:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 7dc:	06c00c93          	li	s9,108
 7e0:	a005                	j	800 <vprintf+0x5a>
        putc(fd, c0);
 7e2:	85ca                	mv	a1,s2
 7e4:	855a                	mv	a0,s6
 7e6:	f07ff0ef          	jal	6ec <putc>
 7ea:	a019                	j	7f0 <vprintf+0x4a>
    } else if (state == '%') {
 7ec:	03598263          	beq	s3,s5,810 <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 7f0:	2485                	addiw	s1,s1,1
 7f2:	8726                	mv	a4,s1
 7f4:	009a07b3          	add	a5,s4,s1
 7f8:	0007c903          	lbu	s2,0(a5)
 7fc:	22090a63          	beqz	s2,a30 <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 800:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 804:	fe0994e3          	bnez	s3,7ec <vprintf+0x46>
      if (c0 == '%') {
 808:	fd579de3          	bne	a5,s5,7e2 <vprintf+0x3c>
        state = '%';
 80c:	89be                	mv	s3,a5
 80e:	b7cd                	j	7f0 <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 810:	00ea06b3          	add	a3,s4,a4
 814:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 818:	8636                	mv	a2,a3
      if (c1)
 81a:	c681                	beqz	a3,822 <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 81c:	9752                	add	a4,a4,s4
 81e:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 822:	05878363          	beq	a5,s8,868 <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 826:	05978d63          	beq	a5,s9,880 <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 82a:	07500713          	li	a4,117
 82e:	0ee78763          	beq	a5,a4,91c <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 832:	07800713          	li	a4,120
 836:	12e78963          	beq	a5,a4,968 <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 83a:	07000713          	li	a4,112
 83e:	14e78e63          	beq	a5,a4,99a <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 842:	06300713          	li	a4,99
 846:	18e78e63          	beq	a5,a4,9e2 <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 84a:	07300713          	li	a4,115
 84e:	1ae78463          	beq	a5,a4,9f6 <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 852:	02500713          	li	a4,37
 856:	04e79563          	bne	a5,a4,8a0 <vprintf+0xfa>
        putc(fd, '%');
 85a:	02500593          	li	a1,37
 85e:	855a                	mv	a0,s6
 860:	e8dff0ef          	jal	6ec <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 864:	4981                	li	s3,0
 866:	b769                	j	7f0 <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 868:	008b8913          	addi	s2,s7,8
 86c:	4685                	li	a3,1
 86e:	4629                	li	a2,10
 870:	000ba583          	lw	a1,0(s7)
 874:	855a                	mv	a0,s6
 876:	e95ff0ef          	jal	70a <printint>
 87a:	8bca                	mv	s7,s2
      state = 0;
 87c:	4981                	li	s3,0
 87e:	bf8d                	j	7f0 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 880:	06400793          	li	a5,100
 884:	02f68963          	beq	a3,a5,8b6 <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 888:	06c00793          	li	a5,108
 88c:	04f68263          	beq	a3,a5,8d0 <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 890:	07500793          	li	a5,117
 894:	0af68063          	beq	a3,a5,934 <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 898:	07800793          	li	a5,120
 89c:	0ef68263          	beq	a3,a5,980 <vprintf+0x1da>
        putc(fd, '%');
 8a0:	02500593          	li	a1,37
 8a4:	855a                	mv	a0,s6
 8a6:	e47ff0ef          	jal	6ec <putc>
        putc(fd, c0);
 8aa:	85ca                	mv	a1,s2
 8ac:	855a                	mv	a0,s6
 8ae:	e3fff0ef          	jal	6ec <putc>
      state = 0;
 8b2:	4981                	li	s3,0
 8b4:	bf35                	j	7f0 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 8b6:	008b8913          	addi	s2,s7,8
 8ba:	4685                	li	a3,1
 8bc:	4629                	li	a2,10
 8be:	000bb583          	ld	a1,0(s7)
 8c2:	855a                	mv	a0,s6
 8c4:	e47ff0ef          	jal	70a <printint>
        i += 1;
 8c8:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 8ca:	8bca                	mv	s7,s2
      state = 0;
 8cc:	4981                	li	s3,0
        i += 1;
 8ce:	b70d                	j	7f0 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 8d0:	06400793          	li	a5,100
 8d4:	02f60763          	beq	a2,a5,902 <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 8d8:	07500793          	li	a5,117
 8dc:	06f60963          	beq	a2,a5,94e <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 8e0:	07800793          	li	a5,120
 8e4:	faf61ee3          	bne	a2,a5,8a0 <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 8e8:	008b8913          	addi	s2,s7,8
 8ec:	4681                	li	a3,0
 8ee:	4641                	li	a2,16
 8f0:	000bb583          	ld	a1,0(s7)
 8f4:	855a                	mv	a0,s6
 8f6:	e15ff0ef          	jal	70a <printint>
        i += 2;
 8fa:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 8fc:	8bca                	mv	s7,s2
      state = 0;
 8fe:	4981                	li	s3,0
        i += 2;
 900:	bdc5                	j	7f0 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 902:	008b8913          	addi	s2,s7,8
 906:	4685                	li	a3,1
 908:	4629                	li	a2,10
 90a:	000bb583          	ld	a1,0(s7)
 90e:	855a                	mv	a0,s6
 910:	dfbff0ef          	jal	70a <printint>
        i += 2;
 914:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 916:	8bca                	mv	s7,s2
      state = 0;
 918:	4981                	li	s3,0
        i += 2;
 91a:	bdd9                	j	7f0 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 91c:	008b8913          	addi	s2,s7,8
 920:	4681                	li	a3,0
 922:	4629                	li	a2,10
 924:	000be583          	lwu	a1,0(s7)
 928:	855a                	mv	a0,s6
 92a:	de1ff0ef          	jal	70a <printint>
 92e:	8bca                	mv	s7,s2
      state = 0;
 930:	4981                	li	s3,0
 932:	bd7d                	j	7f0 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 934:	008b8913          	addi	s2,s7,8
 938:	4681                	li	a3,0
 93a:	4629                	li	a2,10
 93c:	000bb583          	ld	a1,0(s7)
 940:	855a                	mv	a0,s6
 942:	dc9ff0ef          	jal	70a <printint>
        i += 1;
 946:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 948:	8bca                	mv	s7,s2
      state = 0;
 94a:	4981                	li	s3,0
        i += 1;
 94c:	b555                	j	7f0 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 94e:	008b8913          	addi	s2,s7,8
 952:	4681                	li	a3,0
 954:	4629                	li	a2,10
 956:	000bb583          	ld	a1,0(s7)
 95a:	855a                	mv	a0,s6
 95c:	dafff0ef          	jal	70a <printint>
        i += 2;
 960:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 962:	8bca                	mv	s7,s2
      state = 0;
 964:	4981                	li	s3,0
        i += 2;
 966:	b569                	j	7f0 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 968:	008b8913          	addi	s2,s7,8
 96c:	4681                	li	a3,0
 96e:	4641                	li	a2,16
 970:	000be583          	lwu	a1,0(s7)
 974:	855a                	mv	a0,s6
 976:	d95ff0ef          	jal	70a <printint>
 97a:	8bca                	mv	s7,s2
      state = 0;
 97c:	4981                	li	s3,0
 97e:	bd8d                	j	7f0 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 980:	008b8913          	addi	s2,s7,8
 984:	4681                	li	a3,0
 986:	4641                	li	a2,16
 988:	000bb583          	ld	a1,0(s7)
 98c:	855a                	mv	a0,s6
 98e:	d7dff0ef          	jal	70a <printint>
        i += 1;
 992:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 994:	8bca                	mv	s7,s2
      state = 0;
 996:	4981                	li	s3,0
        i += 1;
 998:	bda1                	j	7f0 <vprintf+0x4a>
 99a:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 99c:	008b8d13          	addi	s10,s7,8
 9a0:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 9a4:	03000593          	li	a1,48
 9a8:	855a                	mv	a0,s6
 9aa:	d43ff0ef          	jal	6ec <putc>
  putc(fd, 'x');
 9ae:	07800593          	li	a1,120
 9b2:	855a                	mv	a0,s6
 9b4:	d39ff0ef          	jal	6ec <putc>
 9b8:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 9ba:	00000b97          	auipc	s7,0x0
 9be:	26eb8b93          	addi	s7,s7,622 # c28 <digits>
 9c2:	03c9d793          	srli	a5,s3,0x3c
 9c6:	97de                	add	a5,a5,s7
 9c8:	0007c583          	lbu	a1,0(a5)
 9cc:	855a                	mv	a0,s6
 9ce:	d1fff0ef          	jal	6ec <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 9d2:	0992                	slli	s3,s3,0x4
 9d4:	397d                	addiw	s2,s2,-1
 9d6:	fe0916e3          	bnez	s2,9c2 <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 9da:	8bea                	mv	s7,s10
      state = 0;
 9dc:	4981                	li	s3,0
 9de:	6d02                	ld	s10,0(sp)
 9e0:	bd01                	j	7f0 <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 9e2:	008b8913          	addi	s2,s7,8
 9e6:	000bc583          	lbu	a1,0(s7)
 9ea:	855a                	mv	a0,s6
 9ec:	d01ff0ef          	jal	6ec <putc>
 9f0:	8bca                	mv	s7,s2
      state = 0;
 9f2:	4981                	li	s3,0
 9f4:	bbf5                	j	7f0 <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 9f6:	008b8993          	addi	s3,s7,8
 9fa:	000bb903          	ld	s2,0(s7)
 9fe:	00090f63          	beqz	s2,a1c <vprintf+0x276>
        for (; *s; s++)
 a02:	00094583          	lbu	a1,0(s2)
 a06:	c195                	beqz	a1,a2a <vprintf+0x284>
          putc(fd, *s);
 a08:	855a                	mv	a0,s6
 a0a:	ce3ff0ef          	jal	6ec <putc>
        for (; *s; s++)
 a0e:	0905                	addi	s2,s2,1
 a10:	00094583          	lbu	a1,0(s2)
 a14:	f9f5                	bnez	a1,a08 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 a16:	8bce                	mv	s7,s3
      state = 0;
 a18:	4981                	li	s3,0
 a1a:	bbd9                	j	7f0 <vprintf+0x4a>
          s = "(null)";
 a1c:	00000917          	auipc	s2,0x0
 a20:	20490913          	addi	s2,s2,516 # c20 <malloc+0xf8>
        for (; *s; s++)
 a24:	02800593          	li	a1,40
 a28:	b7c5                	j	a08 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 a2a:	8bce                	mv	s7,s3
      state = 0;
 a2c:	4981                	li	s3,0
 a2e:	b3c9                	j	7f0 <vprintf+0x4a>
 a30:	64a6                	ld	s1,72(sp)
 a32:	79e2                	ld	s3,56(sp)
 a34:	7a42                	ld	s4,48(sp)
 a36:	7aa2                	ld	s5,40(sp)
 a38:	7b02                	ld	s6,32(sp)
 a3a:	6be2                	ld	s7,24(sp)
 a3c:	6c42                	ld	s8,16(sp)
 a3e:	6ca2                	ld	s9,8(sp)
    }
  }
}
 a40:	60e6                	ld	ra,88(sp)
 a42:	6446                	ld	s0,80(sp)
 a44:	6906                	ld	s2,64(sp)
 a46:	6125                	addi	sp,sp,96
 a48:	8082                	ret

0000000000000a4a <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 a4a:	715d                	addi	sp,sp,-80
 a4c:	ec06                	sd	ra,24(sp)
 a4e:	e822                	sd	s0,16(sp)
 a50:	1000                	addi	s0,sp,32
 a52:	e010                	sd	a2,0(s0)
 a54:	e414                	sd	a3,8(s0)
 a56:	e818                	sd	a4,16(s0)
 a58:	ec1c                	sd	a5,24(s0)
 a5a:	03043023          	sd	a6,32(s0)
 a5e:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 a62:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 a66:	8622                	mv	a2,s0
 a68:	d3fff0ef          	jal	7a6 <vprintf>
}
 a6c:	60e2                	ld	ra,24(sp)
 a6e:	6442                	ld	s0,16(sp)
 a70:	6161                	addi	sp,sp,80
 a72:	8082                	ret

0000000000000a74 <printf>:

void
printf(const char *fmt, ...)
{
 a74:	711d                	addi	sp,sp,-96
 a76:	ec06                	sd	ra,24(sp)
 a78:	e822                	sd	s0,16(sp)
 a7a:	1000                	addi	s0,sp,32
 a7c:	e40c                	sd	a1,8(s0)
 a7e:	e810                	sd	a2,16(s0)
 a80:	ec14                	sd	a3,24(s0)
 a82:	f018                	sd	a4,32(s0)
 a84:	f41c                	sd	a5,40(s0)
 a86:	03043823          	sd	a6,48(s0)
 a8a:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 a8e:	00840613          	addi	a2,s0,8
 a92:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 a96:	85aa                	mv	a1,a0
 a98:	4505                	li	a0,1
 a9a:	d0dff0ef          	jal	7a6 <vprintf>
}
 a9e:	60e2                	ld	ra,24(sp)
 aa0:	6442                	ld	s0,16(sp)
 aa2:	6125                	addi	sp,sp,96
 aa4:	8082                	ret

0000000000000aa6 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 aa6:	1141                	addi	sp,sp,-16
 aa8:	e422                	sd	s0,8(sp)
 aaa:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 aac:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 ab0:	00001797          	auipc	a5,0x1
 ab4:	5587b783          	ld	a5,1368(a5) # 2008 <freep>
 ab8:	a02d                	j	ae2 <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 aba:	4618                	lw	a4,8(a2)
 abc:	9f2d                	addw	a4,a4,a1
 abe:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 ac2:	6398                	ld	a4,0(a5)
 ac4:	6310                	ld	a2,0(a4)
 ac6:	a83d                	j	b04 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 ac8:	ff852703          	lw	a4,-8(a0)
 acc:	9f31                	addw	a4,a4,a2
 ace:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 ad0:	ff053683          	ld	a3,-16(a0)
 ad4:	a091                	j	b18 <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 ad6:	6398                	ld	a4,0(a5)
 ad8:	00e7e463          	bltu	a5,a4,ae0 <free+0x3a>
 adc:	00e6ea63          	bltu	a3,a4,af0 <free+0x4a>
{
 ae0:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 ae2:	fed7fae3          	bgeu	a5,a3,ad6 <free+0x30>
 ae6:	6398                	ld	a4,0(a5)
 ae8:	00e6e463          	bltu	a3,a4,af0 <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 aec:	fee7eae3          	bltu	a5,a4,ae0 <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 af0:	ff852583          	lw	a1,-8(a0)
 af4:	6390                	ld	a2,0(a5)
 af6:	02059813          	slli	a6,a1,0x20
 afa:	01c85713          	srli	a4,a6,0x1c
 afe:	9736                	add	a4,a4,a3
 b00:	fae60de3          	beq	a2,a4,aba <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 b04:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 b08:	4790                	lw	a2,8(a5)
 b0a:	02061593          	slli	a1,a2,0x20
 b0e:	01c5d713          	srli	a4,a1,0x1c
 b12:	973e                	add	a4,a4,a5
 b14:	fae68ae3          	beq	a3,a4,ac8 <free+0x22>
    p->s.ptr = bp->s.ptr;
 b18:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 b1a:	00001717          	auipc	a4,0x1
 b1e:	4ef73723          	sd	a5,1262(a4) # 2008 <freep>
}
 b22:	6422                	ld	s0,8(sp)
 b24:	0141                	addi	sp,sp,16
 b26:	8082                	ret

0000000000000b28 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 b28:	7139                	addi	sp,sp,-64
 b2a:	fc06                	sd	ra,56(sp)
 b2c:	f822                	sd	s0,48(sp)
 b2e:	f426                	sd	s1,40(sp)
 b30:	ec4e                	sd	s3,24(sp)
 b32:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 b34:	02051493          	slli	s1,a0,0x20
 b38:	9081                	srli	s1,s1,0x20
 b3a:	04bd                	addi	s1,s1,15
 b3c:	8091                	srli	s1,s1,0x4
 b3e:	0014899b          	addiw	s3,s1,1
 b42:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 b44:	00001517          	auipc	a0,0x1
 b48:	4c453503          	ld	a0,1220(a0) # 2008 <freep>
 b4c:	c915                	beqz	a0,b80 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 b4e:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 b50:	4798                	lw	a4,8(a5)
 b52:	08977a63          	bgeu	a4,s1,be6 <malloc+0xbe>
 b56:	f04a                	sd	s2,32(sp)
 b58:	e852                	sd	s4,16(sp)
 b5a:	e456                	sd	s5,8(sp)
 b5c:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 b5e:	8a4e                	mv	s4,s3
 b60:	0009871b          	sext.w	a4,s3
 b64:	6685                	lui	a3,0x1
 b66:	00d77363          	bgeu	a4,a3,b6c <malloc+0x44>
 b6a:	6a05                	lui	s4,0x1
 b6c:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 b70:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 b74:	00001917          	auipc	s2,0x1
 b78:	49490913          	addi	s2,s2,1172 # 2008 <freep>
  if (p == SBRK_ERROR)
 b7c:	5afd                	li	s5,-1
 b7e:	a081                	j	bbe <malloc+0x96>
 b80:	f04a                	sd	s2,32(sp)
 b82:	e852                	sd	s4,16(sp)
 b84:	e456                	sd	s5,8(sp)
 b86:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 b88:	00012797          	auipc	a5,0x12
 b8c:	8c878793          	addi	a5,a5,-1848 # 12450 <base>
 b90:	00001717          	auipc	a4,0x1
 b94:	46f73c23          	sd	a5,1144(a4) # 2008 <freep>
 b98:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 b9a:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 b9e:	b7c1                	j	b5e <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 ba0:	6398                	ld	a4,0(a5)
 ba2:	e118                	sd	a4,0(a0)
 ba4:	a8a9                	j	bfe <malloc+0xd6>
  hp->s.size = nu;
 ba6:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 baa:	0541                	addi	a0,a0,16
 bac:	efbff0ef          	jal	aa6 <free>
  return freep;
 bb0:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 bb4:	c12d                	beqz	a0,c16 <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 bb6:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 bb8:	4798                	lw	a4,8(a5)
 bba:	02977263          	bgeu	a4,s1,bde <malloc+0xb6>
    if (p == freep)
 bbe:	00093703          	ld	a4,0(s2)
 bc2:	853e                	mv	a0,a5
 bc4:	fef719e3          	bne	a4,a5,bb6 <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 bc8:	8552                	mv	a0,s4
 bca:	a17ff0ef          	jal	5e0 <sbrk>
  if (p == SBRK_ERROR)
 bce:	fd551ce3          	bne	a0,s5,ba6 <malloc+0x7e>
        return 0;
 bd2:	4501                	li	a0,0
 bd4:	7902                	ld	s2,32(sp)
 bd6:	6a42                	ld	s4,16(sp)
 bd8:	6aa2                	ld	s5,8(sp)
 bda:	6b02                	ld	s6,0(sp)
 bdc:	a03d                	j	c0a <malloc+0xe2>
 bde:	7902                	ld	s2,32(sp)
 be0:	6a42                	ld	s4,16(sp)
 be2:	6aa2                	ld	s5,8(sp)
 be4:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 be6:	fae48de3          	beq	s1,a4,ba0 <malloc+0x78>
        p->s.size -= nunits;
 bea:	4137073b          	subw	a4,a4,s3
 bee:	c798                	sw	a4,8(a5)
        p += p->s.size;
 bf0:	02071693          	slli	a3,a4,0x20
 bf4:	01c6d713          	srli	a4,a3,0x1c
 bf8:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 bfa:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 bfe:	00001717          	auipc	a4,0x1
 c02:	40a73523          	sd	a0,1034(a4) # 2008 <freep>
      return (void *)(p + 1);
 c06:	01078513          	addi	a0,a5,16
  }
}
 c0a:	70e2                	ld	ra,56(sp)
 c0c:	7442                	ld	s0,48(sp)
 c0e:	74a2                	ld	s1,40(sp)
 c10:	69e2                	ld	s3,24(sp)
 c12:	6121                	addi	sp,sp,64
 c14:	8082                	ret
 c16:	7902                	ld	s2,32(sp)
 c18:	6a42                	ld	s4,16(sp)
 c1a:	6aa2                	ld	s5,8(sp)
 c1c:	6b02                	ld	s6,0(sp)
 c1e:	b7f5                	j	c0a <malloc+0xe2>
