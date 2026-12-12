
user/_zombie:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:
#include "kernel/stat.h"
#include "user/user.h"

int
main(void)
{
   0:	1141                	addi	sp,sp,-16
   2:	e406                	sd	ra,8(sp)
   4:	e022                	sd	s0,0(sp)
   6:	0800                	addi	s0,sp,16
  if (fork() > 0)
   8:	610000ef          	jal	618 <fork>
   c:	00a04563          	bgtz	a0,16 <main+0x16>
    pause(5); // Let child exit before parent.
  exit(0);
  10:	4501                	li	a0,0
  12:	60e000ef          	jal	620 <exit>
    pause(5); // Let child exit before parent.
  16:	4515                	li	a0,5
  18:	698000ef          	jal	6b0 <pause>
  1c:	bfd5                	j	10 <main+0x10>

000000000000001e <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
  1e:	1141                	addi	sp,sp,-16
  20:	e422                	sd	s0,8(sp)
  22:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
  24:	00004797          	auipc	a5,0x4
  28:	0607aa23          	sw	zero,116(a5) # 4098 <threads+0x2088>
  2c:	00006797          	auipc	a5,0x6
  30:	0e07aa23          	sw	zero,244(a5) # 6120 <threads+0x4110>
  34:	00008797          	auipc	a5,0x8
  38:	1607aa23          	sw	zero,372(a5) # 81a8 <threads+0x6198>
  3c:	0000a797          	auipc	a5,0xa
  40:	1e07aa23          	sw	zero,500(a5) # a230 <threads+0x8220>
  44:	0000c797          	auipc	a5,0xc
  48:	2607aa23          	sw	zero,628(a5) # c2b8 <threads+0xa2a8>
  4c:	0000e797          	auipc	a5,0xe
  50:	2e07aa23          	sw	zero,756(a5) # e340 <threads+0xc330>
  54:	00010797          	auipc	a5,0x10
  58:	3607aa23          	sw	zero,884(a5) # 103c8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
  5c:	4785                	li	a5,1
  5e:	00002717          	auipc	a4,0x2
  62:	faf72923          	sw	a5,-78(a4) # 2010 <threads>
  current_tid = 0;
  66:	00002797          	auipc	a5,0x2
  6a:	f807ad23          	sw	zero,-102(a5) # 2000 <current_tid>
}
  6e:	6422                	ld	s0,8(sp)
  70:	0141                	addi	sp,sp,16
  72:	8082                	ret

0000000000000074 <thread_self>:

int
thread_self(void)
{
  74:	1141                	addi	sp,sp,-16
  76:	e422                	sd	s0,8(sp)
  78:	0800                	addi	s0,sp,16
  return current_tid;
}
  7a:	00002517          	auipc	a0,0x2
  7e:	f8652503          	lw	a0,-122(a0) # 2000 <current_tid>
  82:	6422                	ld	s0,8(sp)
  84:	0141                	addi	sp,sp,16
  86:	8082                	ret

0000000000000088 <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
  88:	7139                	addi	sp,sp,-64
  8a:	fc06                	sd	ra,56(sp)
  8c:	f822                	sd	s0,48(sp)
  8e:	f426                	sd	s1,40(sp)
  90:	f04a                	sd	s2,32(sp)
  92:	ec4e                	sd	s3,24(sp)
  94:	e852                	sd	s4,16(sp)
  96:	e456                	sd	s5,8(sp)
  98:	e05a                	sd	s6,0(sp)
  9a:	0080                	addi	s0,sp,64
  9c:	8aaa                	mv	s5,a0
  9e:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
  a0:	00004797          	auipc	a5,0x4
  a4:	ff878793          	addi	a5,a5,-8 # 4098 <threads+0x2088>
  a8:	4485                	li	s1,1
  aa:	6689                	lui	a3,0x2
  ac:	08868693          	addi	a3,a3,136 # 2088 <threads+0x78>
  b0:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
  b2:	4398                	lw	a4,0(a5)
  b4:	c719                	beqz	a4,c2 <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
  b6:	2485                	addiw	s1,s1,1
  b8:	97b6                	add	a5,a5,a3
  ba:	fec49ce3          	bne	s1,a2,b2 <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
  be:	54fd                	li	s1,-1
  c0:	a0b9                	j	10e <thread_create+0x86>
  if (tid < 0) {
  c2:	0604c163          	bltz	s1,124 <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
  c6:	6989                	lui	s3,0x2
  c8:	08898993          	addi	s3,s3,136 # 2088 <threads+0x78>
  cc:	03348933          	mul	s2,s1,s3
  d0:	00890513          	addi	a0,s2,8
  d4:	00002a17          	auipc	s4,0x2
  d8:	f3ca0a13          	addi	s4,s4,-196 # 2010 <threads>
  dc:	07000613          	li	a2,112
  e0:	4581                	li	a1,0
  e2:	9552                	add	a0,a0,s4
  e4:	32a000ef          	jal	40e <memset>
  t->fn = fn;
  e8:	012a07b3          	add	a5,s4,s2
  ec:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
  f0:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
  f4:	994e                	add	s2,s2,s3
  f6:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
  f8:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
  fc:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 100:	00000717          	auipc	a4,0x0
 104:	12070713          	addi	a4,a4,288 # 220 <thread_entry>
 108:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 10a:	4709                	li	a4,2
 10c:	c398                	sw	a4,0(a5)

  return tid;
}
 10e:	8526                	mv	a0,s1
 110:	70e2                	ld	ra,56(sp)
 112:	7442                	ld	s0,48(sp)
 114:	74a2                	ld	s1,40(sp)
 116:	7902                	ld	s2,32(sp)
 118:	69e2                	ld	s3,24(sp)
 11a:	6a42                	ld	s4,16(sp)
 11c:	6aa2                	ld	s5,8(sp)
 11e:	6b02                	ld	s6,0(sp)
 120:	6121                	addi	sp,sp,64
 122:	8082                	ret
    return -1;
 124:	54fd                	li	s1,-1
 126:	b7e5                	j	10e <thread_create+0x86>

0000000000000128 <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 128:	00002817          	auipc	a6,0x2
 12c:	ed882803          	lw	a6,-296(a6) # 2000 <current_tid>
 130:	0018071b          	addiw	a4,a6,1
 134:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 138:	00002897          	auipc	a7,0x2
 13c:	ed888893          	addi	a7,a7,-296 # 2010 <threads>
 140:	6609                	lui	a2,0x2
 142:	08860613          	addi	a2,a2,136 # 2088 <threads+0x78>
 146:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 148:	41f7569b          	sraiw	a3,a4,0x1f
 14c:	01d6d69b          	srliw	a3,a3,0x1d
 150:	00e687bb          	addw	a5,a3,a4
 154:	8b9d                	andi	a5,a5,7
 156:	9f95                	subw	a5,a5,a3
 158:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 15c:	02c586b3          	mul	a3,a1,a2
 160:	96c6                	add	a3,a3,a7
 162:	4294                	lw	a3,0(a3)
 164:	00a68663          	beq	a3,a0,170 <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 168:	2705                	addiw	a4,a4,1
 16a:	fc671fe3          	bne	a4,t1,148 <thread_yield+0x20>
 16e:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 170:	0605ce63          	bltz	a1,1ec <thread_yield+0xc4>
{
 174:	1141                	addi	sp,sp,-16
 176:	e406                	sd	ra,8(sp)
 178:	e022                	sd	s0,0(sp)
 17a:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 17c:	6709                	lui	a4,0x2
 17e:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 182:	02e80733          	mul	a4,a6,a4
 186:	00002697          	auipc	a3,0x2
 18a:	e8a68693          	addi	a3,a3,-374 # 2010 <threads>
 18e:	9736                	add	a4,a4,a3
 190:	4314                	lw	a3,0(a4)
 192:	4705                	li	a4,1
 194:	02e68f63          	beq	a3,a4,1d2 <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 198:	00002517          	auipc	a0,0x2
 19c:	e7850513          	addi	a0,a0,-392 # 2010 <threads>
 1a0:	6709                	lui	a4,0x2
 1a2:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 1a6:	02e585b3          	mul	a1,a1,a4
 1aa:	00b506b3          	add	a3,a0,a1
 1ae:	4605                	li	a2,1
 1b0:	c290                	sw	a2,0(a3)
  current_tid = next;
 1b2:	00002697          	auipc	a3,0x2
 1b6:	e4f6a723          	sw	a5,-434(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 1ba:	05a1                	addi	a1,a1,8
 1bc:	02e80833          	mul	a6,a6,a4
 1c0:	0821                	addi	a6,a6,8
 1c2:	95aa                	add	a1,a1,a0
 1c4:	9542                	add	a0,a0,a6
 1c6:	15c000ef          	jal	322 <thread_switch>
}
 1ca:	60a2                	ld	ra,8(sp)
 1cc:	6402                	ld	s0,0(sp)
 1ce:	0141                	addi	sp,sp,16
 1d0:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 1d2:	6709                	lui	a4,0x2
 1d4:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 1d8:	02e80733          	mul	a4,a6,a4
 1dc:	00002697          	auipc	a3,0x2
 1e0:	e3468693          	addi	a3,a3,-460 # 2010 <threads>
 1e4:	9736                	add	a4,a4,a3
 1e6:	4689                	li	a3,2
 1e8:	c314                	sw	a3,0(a4)
 1ea:	b77d                	j	198 <thread_yield+0x70>
 1ec:	8082                	ret

00000000000001ee <thread_exit>:

void
thread_exit(void)
{
 1ee:	1141                	addi	sp,sp,-16
 1f0:	e406                	sd	ra,8(sp)
 1f2:	e022                	sd	s0,0(sp)
 1f4:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 1f6:	00002717          	auipc	a4,0x2
 1fa:	e0a72703          	lw	a4,-502(a4) # 2000 <current_tid>
 1fe:	6789                	lui	a5,0x2
 200:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 204:	02f70733          	mul	a4,a4,a5
 208:	00002797          	auipc	a5,0x2
 20c:	e0878793          	addi	a5,a5,-504 # 2010 <threads>
 210:	97ba                	add	a5,a5,a4
 212:	470d                	li	a4,3
 214:	c398                	sw	a4,0(a5)
  thread_yield();
 216:	f13ff0ef          	jal	128 <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 21a:	4501                	li	a0,0
 21c:	404000ef          	jal	620 <exit>

0000000000000220 <thread_entry>:
{
 220:	1141                	addi	sp,sp,-16
 222:	e406                	sd	ra,8(sp)
 224:	e022                	sd	s0,0(sp)
 226:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 228:	00002717          	auipc	a4,0x2
 22c:	dd872703          	lw	a4,-552(a4) # 2000 <current_tid>
  t->fn(t->arg);
 230:	6789                	lui	a5,0x2
 232:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 236:	02f70733          	mul	a4,a4,a5
 23a:	00002797          	auipc	a5,0x2
 23e:	dd678793          	addi	a5,a5,-554 # 2010 <threads>
 242:	97ba                	add	a5,a5,a4
 244:	7fb8                	ld	a4,120(a5)
 246:	63c8                	ld	a0,128(a5)
 248:	9702                	jalr	a4
  thread_exit();
 24a:	fa5ff0ef          	jal	1ee <thread_exit>

000000000000024e <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 24e:	479d                	li	a5,7
 250:	08a7e363          	bltu	a5,a0,2d6 <thread_join+0x88>
{
 254:	7179                	addi	sp,sp,-48
 256:	f406                	sd	ra,40(sp)
 258:	f022                	sd	s0,32(sp)
 25a:	e44e                	sd	s3,8(sp)
 25c:	1800                	addi	s0,sp,48
 25e:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 260:	00002797          	auipc	a5,0x2
 264:	da07a783          	lw	a5,-608(a5) # 2000 <current_tid>
 268:	06a78963          	beq	a5,a0,2da <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 26c:	6789                	lui	a5,0x2
 26e:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 272:	02f507b3          	mul	a5,a0,a5
 276:	00002717          	auipc	a4,0x2
 27a:	d9a70713          	addi	a4,a4,-614 # 2010 <threads>
 27e:	97ba                	add	a5,a5,a4
 280:	439c                	lw	a5,0(a5)
 282:	cfb1                	beqz	a5,2de <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 284:	470d                	li	a4,3
 286:	02e78663          	beq	a5,a4,2b2 <thread_join+0x64>
 28a:	ec26                	sd	s1,24(sp)
 28c:	e84a                	sd	s2,16(sp)
 28e:	6789                	lui	a5,0x2
 290:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 294:	02f507b3          	mul	a5,a0,a5
 298:	00002497          	auipc	s1,0x2
 29c:	d7848493          	addi	s1,s1,-648 # 2010 <threads>
 2a0:	94be                	add	s1,s1,a5
 2a2:	490d                	li	s2,3
    thread_yield();
 2a4:	e85ff0ef          	jal	128 <thread_yield>
  while (threads[tid].state != T_EXITED) {
 2a8:	409c                	lw	a5,0(s1)
 2aa:	ff279de3          	bne	a5,s2,2a4 <thread_join+0x56>
 2ae:	64e2                	ld	s1,24(sp)
 2b0:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 2b2:	6789                	lui	a5,0x2
 2b4:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 2b8:	02f989b3          	mul	s3,s3,a5
 2bc:	00002797          	auipc	a5,0x2
 2c0:	d5478793          	addi	a5,a5,-684 # 2010 <threads>
 2c4:	97ce                	add	a5,a5,s3
 2c6:	0007a023          	sw	zero,0(a5)
  return 0;
 2ca:	4501                	li	a0,0
}
 2cc:	70a2                	ld	ra,40(sp)
 2ce:	7402                	ld	s0,32(sp)
 2d0:	69a2                	ld	s3,8(sp)
 2d2:	6145                	addi	sp,sp,48
 2d4:	8082                	ret
    return -1;
 2d6:	557d                	li	a0,-1
}
 2d8:	8082                	ret
    return -1;
 2da:	557d                	li	a0,-1
 2dc:	bfc5                	j	2cc <thread_join+0x7e>
    return -1;
 2de:	557d                	li	a0,-1
 2e0:	b7f5                	j	2cc <thread_join+0x7e>

00000000000002e2 <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 2e2:	1101                	addi	sp,sp,-32
 2e4:	ec06                	sd	ra,24(sp)
 2e6:	e822                	sd	s0,16(sp)
 2e8:	e426                	sd	s1,8(sp)
 2ea:	e04a                	sd	s2,0(sp)
 2ec:	1000                	addi	s0,sp,32
 2ee:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 2f0:	4905                	li	s2,1
 2f2:	a019                	j	2f8 <mutex_lock+0x16>
    thread_yield();
 2f4:	e35ff0ef          	jal	128 <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 2f8:	87ca                	mv	a5,s2
 2fa:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 2fe:	2781                	sext.w	a5,a5
 300:	fbf5                	bnez	a5,2f4 <mutex_lock+0x12>
  }
}
 302:	60e2                	ld	ra,24(sp)
 304:	6442                	ld	s0,16(sp)
 306:	64a2                	ld	s1,8(sp)
 308:	6902                	ld	s2,0(sp)
 30a:	6105                	addi	sp,sp,32
 30c:	8082                	ret

000000000000030e <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 30e:	1141                	addi	sp,sp,-16
 310:	e422                	sd	s0,8(sp)
 312:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 314:	0310000f          	fence	rw,w
 318:	00052023          	sw	zero,0(a0)
}
 31c:	6422                	ld	s0,8(sp)
 31e:	0141                	addi	sp,sp,16
 320:	8082                	ret

0000000000000322 <thread_switch>:
 322:	00153023          	sd	ra,0(a0)
 326:	00253423          	sd	sp,8(a0)
 32a:	e900                	sd	s0,16(a0)
 32c:	ed04                	sd	s1,24(a0)
 32e:	03253023          	sd	s2,32(a0)
 332:	03353423          	sd	s3,40(a0)
 336:	03453823          	sd	s4,48(a0)
 33a:	03553c23          	sd	s5,56(a0)
 33e:	05653023          	sd	s6,64(a0)
 342:	05753423          	sd	s7,72(a0)
 346:	05853823          	sd	s8,80(a0)
 34a:	05953c23          	sd	s9,88(a0)
 34e:	07a53023          	sd	s10,96(a0)
 352:	07b53423          	sd	s11,104(a0)
 356:	0005b083          	ld	ra,0(a1)
 35a:	0085b103          	ld	sp,8(a1)
 35e:	6980                	ld	s0,16(a1)
 360:	6d84                	ld	s1,24(a1)
 362:	0205b903          	ld	s2,32(a1)
 366:	0285b983          	ld	s3,40(a1)
 36a:	0305ba03          	ld	s4,48(a1)
 36e:	0385ba83          	ld	s5,56(a1)
 372:	0405bb03          	ld	s6,64(a1)
 376:	0485bb83          	ld	s7,72(a1)
 37a:	0505bc03          	ld	s8,80(a1)
 37e:	0585bc83          	ld	s9,88(a1)
 382:	0605bd03          	ld	s10,96(a1)
 386:	0685bd83          	ld	s11,104(a1)
 38a:	8082                	ret

000000000000038c <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 38c:	1141                	addi	sp,sp,-16
 38e:	e406                	sd	ra,8(sp)
 390:	e022                	sd	s0,0(sp)
 392:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 394:	c6dff0ef          	jal	0 <main>
  exit(r);
 398:	288000ef          	jal	620 <exit>

000000000000039c <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 39c:	1141                	addi	sp,sp,-16
 39e:	e422                	sd	s0,8(sp)
 3a0:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 3a2:	87aa                	mv	a5,a0
 3a4:	0585                	addi	a1,a1,1
 3a6:	0785                	addi	a5,a5,1
 3a8:	fff5c703          	lbu	a4,-1(a1)
 3ac:	fee78fa3          	sb	a4,-1(a5)
 3b0:	fb75                	bnez	a4,3a4 <strcpy+0x8>
    ;
  return os;
}
 3b2:	6422                	ld	s0,8(sp)
 3b4:	0141                	addi	sp,sp,16
 3b6:	8082                	ret

00000000000003b8 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 3b8:	1141                	addi	sp,sp,-16
 3ba:	e422                	sd	s0,8(sp)
 3bc:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 3be:	00054783          	lbu	a5,0(a0)
 3c2:	cb91                	beqz	a5,3d6 <strcmp+0x1e>
 3c4:	0005c703          	lbu	a4,0(a1)
 3c8:	00f71763          	bne	a4,a5,3d6 <strcmp+0x1e>
    p++, q++;
 3cc:	0505                	addi	a0,a0,1
 3ce:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 3d0:	00054783          	lbu	a5,0(a0)
 3d4:	fbe5                	bnez	a5,3c4 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 3d6:	0005c503          	lbu	a0,0(a1)
}
 3da:	40a7853b          	subw	a0,a5,a0
 3de:	6422                	ld	s0,8(sp)
 3e0:	0141                	addi	sp,sp,16
 3e2:	8082                	ret

00000000000003e4 <strlen>:

uint
strlen(const char *s)
{
 3e4:	1141                	addi	sp,sp,-16
 3e6:	e422                	sd	s0,8(sp)
 3e8:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 3ea:	00054783          	lbu	a5,0(a0)
 3ee:	cf91                	beqz	a5,40a <strlen+0x26>
 3f0:	0505                	addi	a0,a0,1
 3f2:	87aa                	mv	a5,a0
 3f4:	86be                	mv	a3,a5
 3f6:	0785                	addi	a5,a5,1
 3f8:	fff7c703          	lbu	a4,-1(a5)
 3fc:	ff65                	bnez	a4,3f4 <strlen+0x10>
 3fe:	40a6853b          	subw	a0,a3,a0
 402:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 404:	6422                	ld	s0,8(sp)
 406:	0141                	addi	sp,sp,16
 408:	8082                	ret
  for (n = 0; s[n]; n++)
 40a:	4501                	li	a0,0
 40c:	bfe5                	j	404 <strlen+0x20>

000000000000040e <memset>:

void *
memset(void *dst, int c, uint n)
{
 40e:	1141                	addi	sp,sp,-16
 410:	e422                	sd	s0,8(sp)
 412:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 414:	ca19                	beqz	a2,42a <memset+0x1c>
 416:	87aa                	mv	a5,a0
 418:	1602                	slli	a2,a2,0x20
 41a:	9201                	srli	a2,a2,0x20
 41c:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 420:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 424:	0785                	addi	a5,a5,1
 426:	fee79de3          	bne	a5,a4,420 <memset+0x12>
  }
  return dst;
}
 42a:	6422                	ld	s0,8(sp)
 42c:	0141                	addi	sp,sp,16
 42e:	8082                	ret

0000000000000430 <strchr>:

char *
strchr(const char *s, char c)
{
 430:	1141                	addi	sp,sp,-16
 432:	e422                	sd	s0,8(sp)
 434:	0800                	addi	s0,sp,16
  for (; *s; s++)
 436:	00054783          	lbu	a5,0(a0)
 43a:	cb99                	beqz	a5,450 <strchr+0x20>
    if (*s == c)
 43c:	00f58763          	beq	a1,a5,44a <strchr+0x1a>
  for (; *s; s++)
 440:	0505                	addi	a0,a0,1
 442:	00054783          	lbu	a5,0(a0)
 446:	fbfd                	bnez	a5,43c <strchr+0xc>
      return (char *)s;
  return 0;
 448:	4501                	li	a0,0
}
 44a:	6422                	ld	s0,8(sp)
 44c:	0141                	addi	sp,sp,16
 44e:	8082                	ret
  return 0;
 450:	4501                	li	a0,0
 452:	bfe5                	j	44a <strchr+0x1a>

0000000000000454 <gets>:

char *
gets(char *buf, int max)
{
 454:	711d                	addi	sp,sp,-96
 456:	ec86                	sd	ra,88(sp)
 458:	e8a2                	sd	s0,80(sp)
 45a:	e4a6                	sd	s1,72(sp)
 45c:	e0ca                	sd	s2,64(sp)
 45e:	fc4e                	sd	s3,56(sp)
 460:	f852                	sd	s4,48(sp)
 462:	f456                	sd	s5,40(sp)
 464:	f05a                	sd	s6,32(sp)
 466:	ec5e                	sd	s7,24(sp)
 468:	1080                	addi	s0,sp,96
 46a:	8baa                	mv	s7,a0
 46c:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 46e:	892a                	mv	s2,a0
 470:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 472:	4aa9                	li	s5,10
 474:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 476:	89a6                	mv	s3,s1
 478:	2485                	addiw	s1,s1,1
 47a:	0344d663          	bge	s1,s4,4a6 <gets+0x52>
    cc = read(0, &c, 1);
 47e:	4605                	li	a2,1
 480:	faf40593          	addi	a1,s0,-81
 484:	4501                	li	a0,0
 486:	1b2000ef          	jal	638 <read>
    if (cc < 1)
 48a:	00a05e63          	blez	a0,4a6 <gets+0x52>
    buf[i++] = c;
 48e:	faf44783          	lbu	a5,-81(s0)
 492:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 496:	01578763          	beq	a5,s5,4a4 <gets+0x50>
 49a:	0905                	addi	s2,s2,1
 49c:	fd679de3          	bne	a5,s6,476 <gets+0x22>
    buf[i++] = c;
 4a0:	89a6                	mv	s3,s1
 4a2:	a011                	j	4a6 <gets+0x52>
 4a4:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 4a6:	99de                	add	s3,s3,s7
 4a8:	00098023          	sb	zero,0(s3)
  return buf;
}
 4ac:	855e                	mv	a0,s7
 4ae:	60e6                	ld	ra,88(sp)
 4b0:	6446                	ld	s0,80(sp)
 4b2:	64a6                	ld	s1,72(sp)
 4b4:	6906                	ld	s2,64(sp)
 4b6:	79e2                	ld	s3,56(sp)
 4b8:	7a42                	ld	s4,48(sp)
 4ba:	7aa2                	ld	s5,40(sp)
 4bc:	7b02                	ld	s6,32(sp)
 4be:	6be2                	ld	s7,24(sp)
 4c0:	6125                	addi	sp,sp,96
 4c2:	8082                	ret

00000000000004c4 <stat>:

int
stat(const char *n, struct stat *st)
{
 4c4:	1101                	addi	sp,sp,-32
 4c6:	ec06                	sd	ra,24(sp)
 4c8:	e822                	sd	s0,16(sp)
 4ca:	e04a                	sd	s2,0(sp)
 4cc:	1000                	addi	s0,sp,32
 4ce:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 4d0:	4581                	li	a1,0
 4d2:	18e000ef          	jal	660 <open>
  if (fd < 0)
 4d6:	02054263          	bltz	a0,4fa <stat+0x36>
 4da:	e426                	sd	s1,8(sp)
 4dc:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 4de:	85ca                	mv	a1,s2
 4e0:	198000ef          	jal	678 <fstat>
 4e4:	892a                	mv	s2,a0
  close(fd);
 4e6:	8526                	mv	a0,s1
 4e8:	160000ef          	jal	648 <close>
  return r;
 4ec:	64a2                	ld	s1,8(sp)
}
 4ee:	854a                	mv	a0,s2
 4f0:	60e2                	ld	ra,24(sp)
 4f2:	6442                	ld	s0,16(sp)
 4f4:	6902                	ld	s2,0(sp)
 4f6:	6105                	addi	sp,sp,32
 4f8:	8082                	ret
    return -1;
 4fa:	597d                	li	s2,-1
 4fc:	bfcd                	j	4ee <stat+0x2a>

00000000000004fe <atoi>:

int
atoi(const char *s)
{
 4fe:	1141                	addi	sp,sp,-16
 500:	e422                	sd	s0,8(sp)
 502:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 504:	00054683          	lbu	a3,0(a0)
 508:	fd06879b          	addiw	a5,a3,-48
 50c:	0ff7f793          	zext.b	a5,a5
 510:	4625                	li	a2,9
 512:	02f66863          	bltu	a2,a5,542 <atoi+0x44>
 516:	872a                	mv	a4,a0
  n = 0;
 518:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 51a:	0705                	addi	a4,a4,1
 51c:	0025179b          	slliw	a5,a0,0x2
 520:	9fa9                	addw	a5,a5,a0
 522:	0017979b          	slliw	a5,a5,0x1
 526:	9fb5                	addw	a5,a5,a3
 528:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 52c:	00074683          	lbu	a3,0(a4)
 530:	fd06879b          	addiw	a5,a3,-48
 534:	0ff7f793          	zext.b	a5,a5
 538:	fef671e3          	bgeu	a2,a5,51a <atoi+0x1c>
  return n;
}
 53c:	6422                	ld	s0,8(sp)
 53e:	0141                	addi	sp,sp,16
 540:	8082                	ret
  n = 0;
 542:	4501                	li	a0,0
 544:	bfe5                	j	53c <atoi+0x3e>

0000000000000546 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 546:	1141                	addi	sp,sp,-16
 548:	e422                	sd	s0,8(sp)
 54a:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 54c:	02b57463          	bgeu	a0,a1,574 <memmove+0x2e>
    while (n-- > 0)
 550:	00c05f63          	blez	a2,56e <memmove+0x28>
 554:	1602                	slli	a2,a2,0x20
 556:	9201                	srli	a2,a2,0x20
 558:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 55c:	872a                	mv	a4,a0
      *dst++ = *src++;
 55e:	0585                	addi	a1,a1,1
 560:	0705                	addi	a4,a4,1
 562:	fff5c683          	lbu	a3,-1(a1)
 566:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 56a:	fef71ae3          	bne	a4,a5,55e <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 56e:	6422                	ld	s0,8(sp)
 570:	0141                	addi	sp,sp,16
 572:	8082                	ret
    dst += n;
 574:	00c50733          	add	a4,a0,a2
    src += n;
 578:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 57a:	fec05ae3          	blez	a2,56e <memmove+0x28>
 57e:	fff6079b          	addiw	a5,a2,-1
 582:	1782                	slli	a5,a5,0x20
 584:	9381                	srli	a5,a5,0x20
 586:	fff7c793          	not	a5,a5
 58a:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 58c:	15fd                	addi	a1,a1,-1
 58e:	177d                	addi	a4,a4,-1
 590:	0005c683          	lbu	a3,0(a1)
 594:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 598:	fee79ae3          	bne	a5,a4,58c <memmove+0x46>
 59c:	bfc9                	j	56e <memmove+0x28>

000000000000059e <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 59e:	1141                	addi	sp,sp,-16
 5a0:	e422                	sd	s0,8(sp)
 5a2:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 5a4:	ca05                	beqz	a2,5d4 <memcmp+0x36>
 5a6:	fff6069b          	addiw	a3,a2,-1
 5aa:	1682                	slli	a3,a3,0x20
 5ac:	9281                	srli	a3,a3,0x20
 5ae:	0685                	addi	a3,a3,1
 5b0:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 5b2:	00054783          	lbu	a5,0(a0)
 5b6:	0005c703          	lbu	a4,0(a1)
 5ba:	00e79863          	bne	a5,a4,5ca <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 5be:	0505                	addi	a0,a0,1
    p2++;
 5c0:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 5c2:	fed518e3          	bne	a0,a3,5b2 <memcmp+0x14>
  }
  return 0;
 5c6:	4501                	li	a0,0
 5c8:	a019                	j	5ce <memcmp+0x30>
      return *p1 - *p2;
 5ca:	40e7853b          	subw	a0,a5,a4
}
 5ce:	6422                	ld	s0,8(sp)
 5d0:	0141                	addi	sp,sp,16
 5d2:	8082                	ret
  return 0;
 5d4:	4501                	li	a0,0
 5d6:	bfe5                	j	5ce <memcmp+0x30>

00000000000005d8 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 5d8:	1141                	addi	sp,sp,-16
 5da:	e406                	sd	ra,8(sp)
 5dc:	e022                	sd	s0,0(sp)
 5de:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 5e0:	f67ff0ef          	jal	546 <memmove>
}
 5e4:	60a2                	ld	ra,8(sp)
 5e6:	6402                	ld	s0,0(sp)
 5e8:	0141                	addi	sp,sp,16
 5ea:	8082                	ret

00000000000005ec <sbrk>:

char *
sbrk(int n)
{
 5ec:	1141                	addi	sp,sp,-16
 5ee:	e406                	sd	ra,8(sp)
 5f0:	e022                	sd	s0,0(sp)
 5f2:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 5f4:	4585                	li	a1,1
 5f6:	0b2000ef          	jal	6a8 <sys_sbrk>
}
 5fa:	60a2                	ld	ra,8(sp)
 5fc:	6402                	ld	s0,0(sp)
 5fe:	0141                	addi	sp,sp,16
 600:	8082                	ret

0000000000000602 <sbrklazy>:

char *
sbrklazy(int n)
{
 602:	1141                	addi	sp,sp,-16
 604:	e406                	sd	ra,8(sp)
 606:	e022                	sd	s0,0(sp)
 608:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 60a:	4589                	li	a1,2
 60c:	09c000ef          	jal	6a8 <sys_sbrk>
}
 610:	60a2                	ld	ra,8(sp)
 612:	6402                	ld	s0,0(sp)
 614:	0141                	addi	sp,sp,16
 616:	8082                	ret

0000000000000618 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 618:	4885                	li	a7,1
 ecall
 61a:	00000073          	ecall
 ret
 61e:	8082                	ret

0000000000000620 <exit>:
.global exit
exit:
 li a7, SYS_exit
 620:	4889                	li	a7,2
 ecall
 622:	00000073          	ecall
 ret
 626:	8082                	ret

0000000000000628 <wait>:
.global wait
wait:
 li a7, SYS_wait
 628:	488d                	li	a7,3
 ecall
 62a:	00000073          	ecall
 ret
 62e:	8082                	ret

0000000000000630 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 630:	4891                	li	a7,4
 ecall
 632:	00000073          	ecall
 ret
 636:	8082                	ret

0000000000000638 <read>:
.global read
read:
 li a7, SYS_read
 638:	4895                	li	a7,5
 ecall
 63a:	00000073          	ecall
 ret
 63e:	8082                	ret

0000000000000640 <write>:
.global write
write:
 li a7, SYS_write
 640:	48c1                	li	a7,16
 ecall
 642:	00000073          	ecall
 ret
 646:	8082                	ret

0000000000000648 <close>:
.global close
close:
 li a7, SYS_close
 648:	48d5                	li	a7,21
 ecall
 64a:	00000073          	ecall
 ret
 64e:	8082                	ret

0000000000000650 <kill>:
.global kill
kill:
 li a7, SYS_kill
 650:	4899                	li	a7,6
 ecall
 652:	00000073          	ecall
 ret
 656:	8082                	ret

0000000000000658 <exec>:
.global exec
exec:
 li a7, SYS_exec
 658:	489d                	li	a7,7
 ecall
 65a:	00000073          	ecall
 ret
 65e:	8082                	ret

0000000000000660 <open>:
.global open
open:
 li a7, SYS_open
 660:	48bd                	li	a7,15
 ecall
 662:	00000073          	ecall
 ret
 666:	8082                	ret

0000000000000668 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 668:	48c5                	li	a7,17
 ecall
 66a:	00000073          	ecall
 ret
 66e:	8082                	ret

0000000000000670 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 670:	48c9                	li	a7,18
 ecall
 672:	00000073          	ecall
 ret
 676:	8082                	ret

0000000000000678 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 678:	48a1                	li	a7,8
 ecall
 67a:	00000073          	ecall
 ret
 67e:	8082                	ret

0000000000000680 <link>:
.global link
link:
 li a7, SYS_link
 680:	48cd                	li	a7,19
 ecall
 682:	00000073          	ecall
 ret
 686:	8082                	ret

0000000000000688 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 688:	48d1                	li	a7,20
 ecall
 68a:	00000073          	ecall
 ret
 68e:	8082                	ret

0000000000000690 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 690:	48a5                	li	a7,9
 ecall
 692:	00000073          	ecall
 ret
 696:	8082                	ret

0000000000000698 <dup>:
.global dup
dup:
 li a7, SYS_dup
 698:	48a9                	li	a7,10
 ecall
 69a:	00000073          	ecall
 ret
 69e:	8082                	ret

00000000000006a0 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 6a0:	48ad                	li	a7,11
 ecall
 6a2:	00000073          	ecall
 ret
 6a6:	8082                	ret

00000000000006a8 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 6a8:	48b1                	li	a7,12
 ecall
 6aa:	00000073          	ecall
 ret
 6ae:	8082                	ret

00000000000006b0 <pause>:
.global pause
pause:
 li a7, SYS_pause
 6b0:	48b5                	li	a7,13
 ecall
 6b2:	00000073          	ecall
 ret
 6b6:	8082                	ret

00000000000006b8 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 6b8:	48b9                	li	a7,14
 ecall
 6ba:	00000073          	ecall
 ret
 6be:	8082                	ret

00000000000006c0 <sync>:
.global sync
sync:
 li a7, SYS_sync
 6c0:	48d9                	li	a7,22
 ecall
 6c2:	00000073          	ecall
 ret
 6c6:	8082                	ret

00000000000006c8 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 6c8:	48e5                	li	a7,25
 ecall
 6ca:	00000073          	ecall
 ret
 6ce:	8082                	ret

00000000000006d0 <trace>:
.global trace
trace:
 li a7, SYS_trace
 6d0:	48f1                	li	a7,28
 ecall
 6d2:	00000073          	ecall
 ret
 6d6:	8082                	ret

00000000000006d8 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 6d8:	48e9                	li	a7,26
 ecall
 6da:	00000073          	ecall
 ret
 6de:	8082                	ret

00000000000006e0 <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 6e0:	48ed                	li	a7,27
 ecall
 6e2:	00000073          	ecall
 ret
 6e6:	8082                	ret

00000000000006e8 <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 6e8:	48dd                	li	a7,23
 ecall
 6ea:	00000073          	ecall
 ret
 6ee:	8082                	ret

00000000000006f0 <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 6f0:	48e1                	li	a7,24
 ecall
 6f2:	00000073          	ecall
 ret
 6f6:	8082                	ret

00000000000006f8 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 6f8:	1101                	addi	sp,sp,-32
 6fa:	ec06                	sd	ra,24(sp)
 6fc:	e822                	sd	s0,16(sp)
 6fe:	1000                	addi	s0,sp,32
 700:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 704:	4605                	li	a2,1
 706:	fef40593          	addi	a1,s0,-17
 70a:	f37ff0ef          	jal	640 <write>
}
 70e:	60e2                	ld	ra,24(sp)
 710:	6442                	ld	s0,16(sp)
 712:	6105                	addi	sp,sp,32
 714:	8082                	ret

0000000000000716 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 716:	715d                	addi	sp,sp,-80
 718:	e486                	sd	ra,72(sp)
 71a:	e0a2                	sd	s0,64(sp)
 71c:	f84a                	sd	s2,48(sp)
 71e:	0880                	addi	s0,sp,80
 720:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 722:	c299                	beqz	a3,728 <printint+0x12>
 724:	0805c363          	bltz	a1,7aa <printint+0x94>
  neg = 0;
 728:	4881                	li	a7,0
 72a:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 72e:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 730:	00000517          	auipc	a0,0x0
 734:	50850513          	addi	a0,a0,1288 # c38 <digits>
 738:	883e                	mv	a6,a5
 73a:	2785                	addiw	a5,a5,1
 73c:	02c5f733          	remu	a4,a1,a2
 740:	972a                	add	a4,a4,a0
 742:	00074703          	lbu	a4,0(a4)
 746:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 74a:	872e                	mv	a4,a1
 74c:	02c5d5b3          	divu	a1,a1,a2
 750:	0685                	addi	a3,a3,1
 752:	fec773e3          	bgeu	a4,a2,738 <printint+0x22>
  if (neg)
 756:	00088b63          	beqz	a7,76c <printint+0x56>
    buf[i++] = '-';
 75a:	fd078793          	addi	a5,a5,-48
 75e:	97a2                	add	a5,a5,s0
 760:	02d00713          	li	a4,45
 764:	fee78423          	sb	a4,-24(a5)
 768:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 76c:	02f05a63          	blez	a5,7a0 <printint+0x8a>
 770:	fc26                	sd	s1,56(sp)
 772:	f44e                	sd	s3,40(sp)
 774:	fb840713          	addi	a4,s0,-72
 778:	00f704b3          	add	s1,a4,a5
 77c:	fff70993          	addi	s3,a4,-1
 780:	99be                	add	s3,s3,a5
 782:	37fd                	addiw	a5,a5,-1
 784:	1782                	slli	a5,a5,0x20
 786:	9381                	srli	a5,a5,0x20
 788:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 78c:	fff4c583          	lbu	a1,-1(s1)
 790:	854a                	mv	a0,s2
 792:	f67ff0ef          	jal	6f8 <putc>
  while (--i >= 0)
 796:	14fd                	addi	s1,s1,-1
 798:	ff349ae3          	bne	s1,s3,78c <printint+0x76>
 79c:	74e2                	ld	s1,56(sp)
 79e:	79a2                	ld	s3,40(sp)
}
 7a0:	60a6                	ld	ra,72(sp)
 7a2:	6406                	ld	s0,64(sp)
 7a4:	7942                	ld	s2,48(sp)
 7a6:	6161                	addi	sp,sp,80
 7a8:	8082                	ret
    x = -xx;
 7aa:	40b005b3          	neg	a1,a1
    neg = 1;
 7ae:	4885                	li	a7,1
    x = -xx;
 7b0:	bfad                	j	72a <printint+0x14>

00000000000007b2 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 7b2:	711d                	addi	sp,sp,-96
 7b4:	ec86                	sd	ra,88(sp)
 7b6:	e8a2                	sd	s0,80(sp)
 7b8:	e0ca                	sd	s2,64(sp)
 7ba:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 7bc:	0005c903          	lbu	s2,0(a1)
 7c0:	28090663          	beqz	s2,a4c <vprintf+0x29a>
 7c4:	e4a6                	sd	s1,72(sp)
 7c6:	fc4e                	sd	s3,56(sp)
 7c8:	f852                	sd	s4,48(sp)
 7ca:	f456                	sd	s5,40(sp)
 7cc:	f05a                	sd	s6,32(sp)
 7ce:	ec5e                	sd	s7,24(sp)
 7d0:	e862                	sd	s8,16(sp)
 7d2:	e466                	sd	s9,8(sp)
 7d4:	8b2a                	mv	s6,a0
 7d6:	8a2e                	mv	s4,a1
 7d8:	8bb2                	mv	s7,a2
  state = 0;
 7da:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 7dc:	4481                	li	s1,0
 7de:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 7e0:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 7e4:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 7e8:	06c00c93          	li	s9,108
 7ec:	a005                	j	80c <vprintf+0x5a>
        putc(fd, c0);
 7ee:	85ca                	mv	a1,s2
 7f0:	855a                	mv	a0,s6
 7f2:	f07ff0ef          	jal	6f8 <putc>
 7f6:	a019                	j	7fc <vprintf+0x4a>
    } else if (state == '%') {
 7f8:	03598263          	beq	s3,s5,81c <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 7fc:	2485                	addiw	s1,s1,1
 7fe:	8726                	mv	a4,s1
 800:	009a07b3          	add	a5,s4,s1
 804:	0007c903          	lbu	s2,0(a5)
 808:	22090a63          	beqz	s2,a3c <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 80c:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 810:	fe0994e3          	bnez	s3,7f8 <vprintf+0x46>
      if (c0 == '%') {
 814:	fd579de3          	bne	a5,s5,7ee <vprintf+0x3c>
        state = '%';
 818:	89be                	mv	s3,a5
 81a:	b7cd                	j	7fc <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 81c:	00ea06b3          	add	a3,s4,a4
 820:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 824:	8636                	mv	a2,a3
      if (c1)
 826:	c681                	beqz	a3,82e <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 828:	9752                	add	a4,a4,s4
 82a:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 82e:	05878363          	beq	a5,s8,874 <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 832:	05978d63          	beq	a5,s9,88c <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 836:	07500713          	li	a4,117
 83a:	0ee78763          	beq	a5,a4,928 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 83e:	07800713          	li	a4,120
 842:	12e78963          	beq	a5,a4,974 <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 846:	07000713          	li	a4,112
 84a:	14e78e63          	beq	a5,a4,9a6 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 84e:	06300713          	li	a4,99
 852:	18e78e63          	beq	a5,a4,9ee <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 856:	07300713          	li	a4,115
 85a:	1ae78463          	beq	a5,a4,a02 <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 85e:	02500713          	li	a4,37
 862:	04e79563          	bne	a5,a4,8ac <vprintf+0xfa>
        putc(fd, '%');
 866:	02500593          	li	a1,37
 86a:	855a                	mv	a0,s6
 86c:	e8dff0ef          	jal	6f8 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 870:	4981                	li	s3,0
 872:	b769                	j	7fc <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 874:	008b8913          	addi	s2,s7,8
 878:	4685                	li	a3,1
 87a:	4629                	li	a2,10
 87c:	000ba583          	lw	a1,0(s7)
 880:	855a                	mv	a0,s6
 882:	e95ff0ef          	jal	716 <printint>
 886:	8bca                	mv	s7,s2
      state = 0;
 888:	4981                	li	s3,0
 88a:	bf8d                	j	7fc <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 88c:	06400793          	li	a5,100
 890:	02f68963          	beq	a3,a5,8c2 <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 894:	06c00793          	li	a5,108
 898:	04f68263          	beq	a3,a5,8dc <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 89c:	07500793          	li	a5,117
 8a0:	0af68063          	beq	a3,a5,940 <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 8a4:	07800793          	li	a5,120
 8a8:	0ef68263          	beq	a3,a5,98c <vprintf+0x1da>
        putc(fd, '%');
 8ac:	02500593          	li	a1,37
 8b0:	855a                	mv	a0,s6
 8b2:	e47ff0ef          	jal	6f8 <putc>
        putc(fd, c0);
 8b6:	85ca                	mv	a1,s2
 8b8:	855a                	mv	a0,s6
 8ba:	e3fff0ef          	jal	6f8 <putc>
      state = 0;
 8be:	4981                	li	s3,0
 8c0:	bf35                	j	7fc <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 8c2:	008b8913          	addi	s2,s7,8
 8c6:	4685                	li	a3,1
 8c8:	4629                	li	a2,10
 8ca:	000bb583          	ld	a1,0(s7)
 8ce:	855a                	mv	a0,s6
 8d0:	e47ff0ef          	jal	716 <printint>
        i += 1;
 8d4:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 8d6:	8bca                	mv	s7,s2
      state = 0;
 8d8:	4981                	li	s3,0
        i += 1;
 8da:	b70d                	j	7fc <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 8dc:	06400793          	li	a5,100
 8e0:	02f60763          	beq	a2,a5,90e <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 8e4:	07500793          	li	a5,117
 8e8:	06f60963          	beq	a2,a5,95a <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 8ec:	07800793          	li	a5,120
 8f0:	faf61ee3          	bne	a2,a5,8ac <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 8f4:	008b8913          	addi	s2,s7,8
 8f8:	4681                	li	a3,0
 8fa:	4641                	li	a2,16
 8fc:	000bb583          	ld	a1,0(s7)
 900:	855a                	mv	a0,s6
 902:	e15ff0ef          	jal	716 <printint>
        i += 2;
 906:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 908:	8bca                	mv	s7,s2
      state = 0;
 90a:	4981                	li	s3,0
        i += 2;
 90c:	bdc5                	j	7fc <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 90e:	008b8913          	addi	s2,s7,8
 912:	4685                	li	a3,1
 914:	4629                	li	a2,10
 916:	000bb583          	ld	a1,0(s7)
 91a:	855a                	mv	a0,s6
 91c:	dfbff0ef          	jal	716 <printint>
        i += 2;
 920:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 922:	8bca                	mv	s7,s2
      state = 0;
 924:	4981                	li	s3,0
        i += 2;
 926:	bdd9                	j	7fc <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 928:	008b8913          	addi	s2,s7,8
 92c:	4681                	li	a3,0
 92e:	4629                	li	a2,10
 930:	000be583          	lwu	a1,0(s7)
 934:	855a                	mv	a0,s6
 936:	de1ff0ef          	jal	716 <printint>
 93a:	8bca                	mv	s7,s2
      state = 0;
 93c:	4981                	li	s3,0
 93e:	bd7d                	j	7fc <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 940:	008b8913          	addi	s2,s7,8
 944:	4681                	li	a3,0
 946:	4629                	li	a2,10
 948:	000bb583          	ld	a1,0(s7)
 94c:	855a                	mv	a0,s6
 94e:	dc9ff0ef          	jal	716 <printint>
        i += 1;
 952:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 954:	8bca                	mv	s7,s2
      state = 0;
 956:	4981                	li	s3,0
        i += 1;
 958:	b555                	j	7fc <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 95a:	008b8913          	addi	s2,s7,8
 95e:	4681                	li	a3,0
 960:	4629                	li	a2,10
 962:	000bb583          	ld	a1,0(s7)
 966:	855a                	mv	a0,s6
 968:	dafff0ef          	jal	716 <printint>
        i += 2;
 96c:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 96e:	8bca                	mv	s7,s2
      state = 0;
 970:	4981                	li	s3,0
        i += 2;
 972:	b569                	j	7fc <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 974:	008b8913          	addi	s2,s7,8
 978:	4681                	li	a3,0
 97a:	4641                	li	a2,16
 97c:	000be583          	lwu	a1,0(s7)
 980:	855a                	mv	a0,s6
 982:	d95ff0ef          	jal	716 <printint>
 986:	8bca                	mv	s7,s2
      state = 0;
 988:	4981                	li	s3,0
 98a:	bd8d                	j	7fc <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 98c:	008b8913          	addi	s2,s7,8
 990:	4681                	li	a3,0
 992:	4641                	li	a2,16
 994:	000bb583          	ld	a1,0(s7)
 998:	855a                	mv	a0,s6
 99a:	d7dff0ef          	jal	716 <printint>
        i += 1;
 99e:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 9a0:	8bca                	mv	s7,s2
      state = 0;
 9a2:	4981                	li	s3,0
        i += 1;
 9a4:	bda1                	j	7fc <vprintf+0x4a>
 9a6:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 9a8:	008b8d13          	addi	s10,s7,8
 9ac:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 9b0:	03000593          	li	a1,48
 9b4:	855a                	mv	a0,s6
 9b6:	d43ff0ef          	jal	6f8 <putc>
  putc(fd, 'x');
 9ba:	07800593          	li	a1,120
 9be:	855a                	mv	a0,s6
 9c0:	d39ff0ef          	jal	6f8 <putc>
 9c4:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 9c6:	00000b97          	auipc	s7,0x0
 9ca:	272b8b93          	addi	s7,s7,626 # c38 <digits>
 9ce:	03c9d793          	srli	a5,s3,0x3c
 9d2:	97de                	add	a5,a5,s7
 9d4:	0007c583          	lbu	a1,0(a5)
 9d8:	855a                	mv	a0,s6
 9da:	d1fff0ef          	jal	6f8 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 9de:	0992                	slli	s3,s3,0x4
 9e0:	397d                	addiw	s2,s2,-1
 9e2:	fe0916e3          	bnez	s2,9ce <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 9e6:	8bea                	mv	s7,s10
      state = 0;
 9e8:	4981                	li	s3,0
 9ea:	6d02                	ld	s10,0(sp)
 9ec:	bd01                	j	7fc <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 9ee:	008b8913          	addi	s2,s7,8
 9f2:	000bc583          	lbu	a1,0(s7)
 9f6:	855a                	mv	a0,s6
 9f8:	d01ff0ef          	jal	6f8 <putc>
 9fc:	8bca                	mv	s7,s2
      state = 0;
 9fe:	4981                	li	s3,0
 a00:	bbf5                	j	7fc <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 a02:	008b8993          	addi	s3,s7,8
 a06:	000bb903          	ld	s2,0(s7)
 a0a:	00090f63          	beqz	s2,a28 <vprintf+0x276>
        for (; *s; s++)
 a0e:	00094583          	lbu	a1,0(s2)
 a12:	c195                	beqz	a1,a36 <vprintf+0x284>
          putc(fd, *s);
 a14:	855a                	mv	a0,s6
 a16:	ce3ff0ef          	jal	6f8 <putc>
        for (; *s; s++)
 a1a:	0905                	addi	s2,s2,1
 a1c:	00094583          	lbu	a1,0(s2)
 a20:	f9f5                	bnez	a1,a14 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 a22:	8bce                	mv	s7,s3
      state = 0;
 a24:	4981                	li	s3,0
 a26:	bbd9                	j	7fc <vprintf+0x4a>
          s = "(null)";
 a28:	00000917          	auipc	s2,0x0
 a2c:	20890913          	addi	s2,s2,520 # c30 <malloc+0xfc>
        for (; *s; s++)
 a30:	02800593          	li	a1,40
 a34:	b7c5                	j	a14 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 a36:	8bce                	mv	s7,s3
      state = 0;
 a38:	4981                	li	s3,0
 a3a:	b3c9                	j	7fc <vprintf+0x4a>
 a3c:	64a6                	ld	s1,72(sp)
 a3e:	79e2                	ld	s3,56(sp)
 a40:	7a42                	ld	s4,48(sp)
 a42:	7aa2                	ld	s5,40(sp)
 a44:	7b02                	ld	s6,32(sp)
 a46:	6be2                	ld	s7,24(sp)
 a48:	6c42                	ld	s8,16(sp)
 a4a:	6ca2                	ld	s9,8(sp)
    }
  }
}
 a4c:	60e6                	ld	ra,88(sp)
 a4e:	6446                	ld	s0,80(sp)
 a50:	6906                	ld	s2,64(sp)
 a52:	6125                	addi	sp,sp,96
 a54:	8082                	ret

0000000000000a56 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 a56:	715d                	addi	sp,sp,-80
 a58:	ec06                	sd	ra,24(sp)
 a5a:	e822                	sd	s0,16(sp)
 a5c:	1000                	addi	s0,sp,32
 a5e:	e010                	sd	a2,0(s0)
 a60:	e414                	sd	a3,8(s0)
 a62:	e818                	sd	a4,16(s0)
 a64:	ec1c                	sd	a5,24(s0)
 a66:	03043023          	sd	a6,32(s0)
 a6a:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 a6e:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 a72:	8622                	mv	a2,s0
 a74:	d3fff0ef          	jal	7b2 <vprintf>
}
 a78:	60e2                	ld	ra,24(sp)
 a7a:	6442                	ld	s0,16(sp)
 a7c:	6161                	addi	sp,sp,80
 a7e:	8082                	ret

0000000000000a80 <printf>:

void
printf(const char *fmt, ...)
{
 a80:	711d                	addi	sp,sp,-96
 a82:	ec06                	sd	ra,24(sp)
 a84:	e822                	sd	s0,16(sp)
 a86:	1000                	addi	s0,sp,32
 a88:	e40c                	sd	a1,8(s0)
 a8a:	e810                	sd	a2,16(s0)
 a8c:	ec14                	sd	a3,24(s0)
 a8e:	f018                	sd	a4,32(s0)
 a90:	f41c                	sd	a5,40(s0)
 a92:	03043823          	sd	a6,48(s0)
 a96:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 a9a:	00840613          	addi	a2,s0,8
 a9e:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 aa2:	85aa                	mv	a1,a0
 aa4:	4505                	li	a0,1
 aa6:	d0dff0ef          	jal	7b2 <vprintf>
}
 aaa:	60e2                	ld	ra,24(sp)
 aac:	6442                	ld	s0,16(sp)
 aae:	6125                	addi	sp,sp,96
 ab0:	8082                	ret

0000000000000ab2 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 ab2:	1141                	addi	sp,sp,-16
 ab4:	e422                	sd	s0,8(sp)
 ab6:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 ab8:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 abc:	00001797          	auipc	a5,0x1
 ac0:	54c7b783          	ld	a5,1356(a5) # 2008 <freep>
 ac4:	a02d                	j	aee <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 ac6:	4618                	lw	a4,8(a2)
 ac8:	9f2d                	addw	a4,a4,a1
 aca:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 ace:	6398                	ld	a4,0(a5)
 ad0:	6310                	ld	a2,0(a4)
 ad2:	a83d                	j	b10 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 ad4:	ff852703          	lw	a4,-8(a0)
 ad8:	9f31                	addw	a4,a4,a2
 ada:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 adc:	ff053683          	ld	a3,-16(a0)
 ae0:	a091                	j	b24 <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 ae2:	6398                	ld	a4,0(a5)
 ae4:	00e7e463          	bltu	a5,a4,aec <free+0x3a>
 ae8:	00e6ea63          	bltu	a3,a4,afc <free+0x4a>
{
 aec:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 aee:	fed7fae3          	bgeu	a5,a3,ae2 <free+0x30>
 af2:	6398                	ld	a4,0(a5)
 af4:	00e6e463          	bltu	a3,a4,afc <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 af8:	fee7eae3          	bltu	a5,a4,aec <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 afc:	ff852583          	lw	a1,-8(a0)
 b00:	6390                	ld	a2,0(a5)
 b02:	02059813          	slli	a6,a1,0x20
 b06:	01c85713          	srli	a4,a6,0x1c
 b0a:	9736                	add	a4,a4,a3
 b0c:	fae60de3          	beq	a2,a4,ac6 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 b10:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 b14:	4790                	lw	a2,8(a5)
 b16:	02061593          	slli	a1,a2,0x20
 b1a:	01c5d713          	srli	a4,a1,0x1c
 b1e:	973e                	add	a4,a4,a5
 b20:	fae68ae3          	beq	a3,a4,ad4 <free+0x22>
    p->s.ptr = bp->s.ptr;
 b24:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 b26:	00001717          	auipc	a4,0x1
 b2a:	4ef73123          	sd	a5,1250(a4) # 2008 <freep>
}
 b2e:	6422                	ld	s0,8(sp)
 b30:	0141                	addi	sp,sp,16
 b32:	8082                	ret

0000000000000b34 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 b34:	7139                	addi	sp,sp,-64
 b36:	fc06                	sd	ra,56(sp)
 b38:	f822                	sd	s0,48(sp)
 b3a:	f426                	sd	s1,40(sp)
 b3c:	ec4e                	sd	s3,24(sp)
 b3e:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 b40:	02051493          	slli	s1,a0,0x20
 b44:	9081                	srli	s1,s1,0x20
 b46:	04bd                	addi	s1,s1,15
 b48:	8091                	srli	s1,s1,0x4
 b4a:	0014899b          	addiw	s3,s1,1
 b4e:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 b50:	00001517          	auipc	a0,0x1
 b54:	4b853503          	ld	a0,1208(a0) # 2008 <freep>
 b58:	c915                	beqz	a0,b8c <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 b5a:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 b5c:	4798                	lw	a4,8(a5)
 b5e:	08977a63          	bgeu	a4,s1,bf2 <malloc+0xbe>
 b62:	f04a                	sd	s2,32(sp)
 b64:	e852                	sd	s4,16(sp)
 b66:	e456                	sd	s5,8(sp)
 b68:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 b6a:	8a4e                	mv	s4,s3
 b6c:	0009871b          	sext.w	a4,s3
 b70:	6685                	lui	a3,0x1
 b72:	00d77363          	bgeu	a4,a3,b78 <malloc+0x44>
 b76:	6a05                	lui	s4,0x1
 b78:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 b7c:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 b80:	00001917          	auipc	s2,0x1
 b84:	48890913          	addi	s2,s2,1160 # 2008 <freep>
  if (p == SBRK_ERROR)
 b88:	5afd                	li	s5,-1
 b8a:	a081                	j	bca <malloc+0x96>
 b8c:	f04a                	sd	s2,32(sp)
 b8e:	e852                	sd	s4,16(sp)
 b90:	e456                	sd	s5,8(sp)
 b92:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 b94:	00012797          	auipc	a5,0x12
 b98:	8bc78793          	addi	a5,a5,-1860 # 12450 <base>
 b9c:	00001717          	auipc	a4,0x1
 ba0:	46f73623          	sd	a5,1132(a4) # 2008 <freep>
 ba4:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 ba6:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 baa:	b7c1                	j	b6a <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 bac:	6398                	ld	a4,0(a5)
 bae:	e118                	sd	a4,0(a0)
 bb0:	a8a9                	j	c0a <malloc+0xd6>
  hp->s.size = nu;
 bb2:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 bb6:	0541                	addi	a0,a0,16
 bb8:	efbff0ef          	jal	ab2 <free>
  return freep;
 bbc:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 bc0:	c12d                	beqz	a0,c22 <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 bc2:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 bc4:	4798                	lw	a4,8(a5)
 bc6:	02977263          	bgeu	a4,s1,bea <malloc+0xb6>
    if (p == freep)
 bca:	00093703          	ld	a4,0(s2)
 bce:	853e                	mv	a0,a5
 bd0:	fef719e3          	bne	a4,a5,bc2 <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 bd4:	8552                	mv	a0,s4
 bd6:	a17ff0ef          	jal	5ec <sbrk>
  if (p == SBRK_ERROR)
 bda:	fd551ce3          	bne	a0,s5,bb2 <malloc+0x7e>
        return 0;
 bde:	4501                	li	a0,0
 be0:	7902                	ld	s2,32(sp)
 be2:	6a42                	ld	s4,16(sp)
 be4:	6aa2                	ld	s5,8(sp)
 be6:	6b02                	ld	s6,0(sp)
 be8:	a03d                	j	c16 <malloc+0xe2>
 bea:	7902                	ld	s2,32(sp)
 bec:	6a42                	ld	s4,16(sp)
 bee:	6aa2                	ld	s5,8(sp)
 bf0:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 bf2:	fae48de3          	beq	s1,a4,bac <malloc+0x78>
        p->s.size -= nunits;
 bf6:	4137073b          	subw	a4,a4,s3
 bfa:	c798                	sw	a4,8(a5)
        p += p->s.size;
 bfc:	02071693          	slli	a3,a4,0x20
 c00:	01c6d713          	srli	a4,a3,0x1c
 c04:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 c06:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 c0a:	00001717          	auipc	a4,0x1
 c0e:	3ea73f23          	sd	a0,1022(a4) # 2008 <freep>
      return (void *)(p + 1);
 c12:	01078513          	addi	a0,a5,16
  }
}
 c16:	70e2                	ld	ra,56(sp)
 c18:	7442                	ld	s0,48(sp)
 c1a:	74a2                	ld	s1,40(sp)
 c1c:	69e2                	ld	s3,24(sp)
 c1e:	6121                	addi	sp,sp,64
 c20:	8082                	ret
 c22:	7902                	ld	s2,32(sp)
 c24:	6a42                	ld	s4,16(sp)
 c26:	6aa2                	ld	s5,8(sp)
 c28:	6b02                	ld	s6,0(sp)
 c2a:	b7f5                	j	c16 <malloc+0xe2>
