
user/_trace:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:

#include "kernel/types.h"
#include "kernel/stat.h"
#include "user/user.h"

int main(int argc, char *argv[]) {
   0:	1101                	addi	sp,sp,-32
   2:	ec06                	sd	ra,24(sp)
   4:	e822                	sd	s0,16(sp)
   6:	1000                	addi	s0,sp,32
    if (argc < 3) {
   8:	4789                	li	a5,2
   a:	00a7cd63          	blt	a5,a0,24 <main+0x24>
   e:	e426                	sd	s1,8(sp)
        fprintf(2, "usage: trace <mask> <cmd> [args...]\n");
  10:	00001597          	auipc	a1,0x1
  14:	c7058593          	addi	a1,a1,-912 # c80 <malloc+0x102>
  18:	4509                	li	a0,2
  1a:	287000ef          	jal	aa0 <fprintf>
        exit(1);
  1e:	4505                	li	a0,1
  20:	64a000ef          	jal	66a <exit>
  24:	e426                	sd	s1,8(sp)
  26:	84ae                	mv	s1,a1
    }

    int mask = atoi(argv[1]);
  28:	6588                	ld	a0,8(a1)
  2a:	51e000ef          	jal	548 <atoi>
    if (trace(mask) < 0) {
  2e:	6ec000ef          	jal	71a <trace>
  32:	02054163          	bltz	a0,54 <main+0x54>
        fprintf(2, "trace: failed to set mask\n");
        exit(1);
    }

    // Shift user land command execution vector past trace arguments
    exec(argv[2], &argv[2]);
  36:	01048593          	addi	a1,s1,16
  3a:	6888                	ld	a0,16(s1)
  3c:	666000ef          	jal	6a2 <exec>
    
    fprintf(2, "trace: exec failed\n");
  40:	00001597          	auipc	a1,0x1
  44:	c8858593          	addi	a1,a1,-888 # cc8 <malloc+0x14a>
  48:	4509                	li	a0,2
  4a:	257000ef          	jal	aa0 <fprintf>
    exit(1);
  4e:	4505                	li	a0,1
  50:	61a000ef          	jal	66a <exit>
        fprintf(2, "trace: failed to set mask\n");
  54:	00001597          	auipc	a1,0x1
  58:	c5458593          	addi	a1,a1,-940 # ca8 <malloc+0x12a>
  5c:	4509                	li	a0,2
  5e:	243000ef          	jal	aa0 <fprintf>
        exit(1);
  62:	4505                	li	a0,1
  64:	606000ef          	jal	66a <exit>

0000000000000068 <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
  68:	1141                	addi	sp,sp,-16
  6a:	e422                	sd	s0,8(sp)
  6c:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
  6e:	00004797          	auipc	a5,0x4
  72:	0207a523          	sw	zero,42(a5) # 4098 <threads+0x2088>
  76:	00006797          	auipc	a5,0x6
  7a:	0a07a523          	sw	zero,170(a5) # 6120 <threads+0x4110>
  7e:	00008797          	auipc	a5,0x8
  82:	1207a523          	sw	zero,298(a5) # 81a8 <threads+0x6198>
  86:	0000a797          	auipc	a5,0xa
  8a:	1a07a523          	sw	zero,426(a5) # a230 <threads+0x8220>
  8e:	0000c797          	auipc	a5,0xc
  92:	2207a523          	sw	zero,554(a5) # c2b8 <threads+0xa2a8>
  96:	0000e797          	auipc	a5,0xe
  9a:	2a07a523          	sw	zero,682(a5) # e340 <threads+0xc330>
  9e:	00010797          	auipc	a5,0x10
  a2:	3207a523          	sw	zero,810(a5) # 103c8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
  a6:	4785                	li	a5,1
  a8:	00002717          	auipc	a4,0x2
  ac:	f6f72423          	sw	a5,-152(a4) # 2010 <threads>
  current_tid = 0;
  b0:	00002797          	auipc	a5,0x2
  b4:	f407a823          	sw	zero,-176(a5) # 2000 <current_tid>
}
  b8:	6422                	ld	s0,8(sp)
  ba:	0141                	addi	sp,sp,16
  bc:	8082                	ret

00000000000000be <thread_self>:

int
thread_self(void)
{
  be:	1141                	addi	sp,sp,-16
  c0:	e422                	sd	s0,8(sp)
  c2:	0800                	addi	s0,sp,16
  return current_tid;
}
  c4:	00002517          	auipc	a0,0x2
  c8:	f3c52503          	lw	a0,-196(a0) # 2000 <current_tid>
  cc:	6422                	ld	s0,8(sp)
  ce:	0141                	addi	sp,sp,16
  d0:	8082                	ret

00000000000000d2 <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
  d2:	7139                	addi	sp,sp,-64
  d4:	fc06                	sd	ra,56(sp)
  d6:	f822                	sd	s0,48(sp)
  d8:	f426                	sd	s1,40(sp)
  da:	f04a                	sd	s2,32(sp)
  dc:	ec4e                	sd	s3,24(sp)
  de:	e852                	sd	s4,16(sp)
  e0:	e456                	sd	s5,8(sp)
  e2:	e05a                	sd	s6,0(sp)
  e4:	0080                	addi	s0,sp,64
  e6:	8aaa                	mv	s5,a0
  e8:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
  ea:	00004797          	auipc	a5,0x4
  ee:	fae78793          	addi	a5,a5,-82 # 4098 <threads+0x2088>
  f2:	4485                	li	s1,1
  f4:	6689                	lui	a3,0x2
  f6:	08868693          	addi	a3,a3,136 # 2088 <threads+0x78>
  fa:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
  fc:	4398                	lw	a4,0(a5)
  fe:	c719                	beqz	a4,10c <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
 100:	2485                	addiw	s1,s1,1
 102:	97b6                	add	a5,a5,a3
 104:	fec49ce3          	bne	s1,a2,fc <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 108:	54fd                	li	s1,-1
 10a:	a0b9                	j	158 <thread_create+0x86>
  if (tid < 0) {
 10c:	0604c163          	bltz	s1,16e <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 110:	6989                	lui	s3,0x2
 112:	08898993          	addi	s3,s3,136 # 2088 <threads+0x78>
 116:	03348933          	mul	s2,s1,s3
 11a:	00890513          	addi	a0,s2,8
 11e:	00002a17          	auipc	s4,0x2
 122:	ef2a0a13          	addi	s4,s4,-270 # 2010 <threads>
 126:	07000613          	li	a2,112
 12a:	4581                	li	a1,0
 12c:	9552                	add	a0,a0,s4
 12e:	32a000ef          	jal	458 <memset>
  t->fn = fn;
 132:	012a07b3          	add	a5,s4,s2
 136:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 13a:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 13e:	994e                	add	s2,s2,s3
 140:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 142:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 146:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 14a:	00000717          	auipc	a4,0x0
 14e:	12070713          	addi	a4,a4,288 # 26a <thread_entry>
 152:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 154:	4709                	li	a4,2
 156:	c398                	sw	a4,0(a5)

  return tid;
}
 158:	8526                	mv	a0,s1
 15a:	70e2                	ld	ra,56(sp)
 15c:	7442                	ld	s0,48(sp)
 15e:	74a2                	ld	s1,40(sp)
 160:	7902                	ld	s2,32(sp)
 162:	69e2                	ld	s3,24(sp)
 164:	6a42                	ld	s4,16(sp)
 166:	6aa2                	ld	s5,8(sp)
 168:	6b02                	ld	s6,0(sp)
 16a:	6121                	addi	sp,sp,64
 16c:	8082                	ret
    return -1;
 16e:	54fd                	li	s1,-1
 170:	b7e5                	j	158 <thread_create+0x86>

0000000000000172 <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 172:	00002817          	auipc	a6,0x2
 176:	e8e82803          	lw	a6,-370(a6) # 2000 <current_tid>
 17a:	0018071b          	addiw	a4,a6,1
 17e:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 182:	00002897          	auipc	a7,0x2
 186:	e8e88893          	addi	a7,a7,-370 # 2010 <threads>
 18a:	6609                	lui	a2,0x2
 18c:	08860613          	addi	a2,a2,136 # 2088 <threads+0x78>
 190:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 192:	41f7569b          	sraiw	a3,a4,0x1f
 196:	01d6d69b          	srliw	a3,a3,0x1d
 19a:	00e687bb          	addw	a5,a3,a4
 19e:	8b9d                	andi	a5,a5,7
 1a0:	9f95                	subw	a5,a5,a3
 1a2:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 1a6:	02c586b3          	mul	a3,a1,a2
 1aa:	96c6                	add	a3,a3,a7
 1ac:	4294                	lw	a3,0(a3)
 1ae:	00a68663          	beq	a3,a0,1ba <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 1b2:	2705                	addiw	a4,a4,1
 1b4:	fc671fe3          	bne	a4,t1,192 <thread_yield+0x20>
 1b8:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 1ba:	0605ce63          	bltz	a1,236 <thread_yield+0xc4>
{
 1be:	1141                	addi	sp,sp,-16
 1c0:	e406                	sd	ra,8(sp)
 1c2:	e022                	sd	s0,0(sp)
 1c4:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 1c6:	6709                	lui	a4,0x2
 1c8:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 1cc:	02e80733          	mul	a4,a6,a4
 1d0:	00002697          	auipc	a3,0x2
 1d4:	e4068693          	addi	a3,a3,-448 # 2010 <threads>
 1d8:	9736                	add	a4,a4,a3
 1da:	4314                	lw	a3,0(a4)
 1dc:	4705                	li	a4,1
 1de:	02e68f63          	beq	a3,a4,21c <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 1e2:	00002517          	auipc	a0,0x2
 1e6:	e2e50513          	addi	a0,a0,-466 # 2010 <threads>
 1ea:	6709                	lui	a4,0x2
 1ec:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 1f0:	02e585b3          	mul	a1,a1,a4
 1f4:	00b506b3          	add	a3,a0,a1
 1f8:	4605                	li	a2,1
 1fa:	c290                	sw	a2,0(a3)
  current_tid = next;
 1fc:	00002697          	auipc	a3,0x2
 200:	e0f6a223          	sw	a5,-508(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 204:	05a1                	addi	a1,a1,8
 206:	02e80833          	mul	a6,a6,a4
 20a:	0821                	addi	a6,a6,8
 20c:	95aa                	add	a1,a1,a0
 20e:	9542                	add	a0,a0,a6
 210:	15c000ef          	jal	36c <thread_switch>
}
 214:	60a2                	ld	ra,8(sp)
 216:	6402                	ld	s0,0(sp)
 218:	0141                	addi	sp,sp,16
 21a:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 21c:	6709                	lui	a4,0x2
 21e:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 222:	02e80733          	mul	a4,a6,a4
 226:	00002697          	auipc	a3,0x2
 22a:	dea68693          	addi	a3,a3,-534 # 2010 <threads>
 22e:	9736                	add	a4,a4,a3
 230:	4689                	li	a3,2
 232:	c314                	sw	a3,0(a4)
 234:	b77d                	j	1e2 <thread_yield+0x70>
 236:	8082                	ret

0000000000000238 <thread_exit>:

void
thread_exit(void)
{
 238:	1141                	addi	sp,sp,-16
 23a:	e406                	sd	ra,8(sp)
 23c:	e022                	sd	s0,0(sp)
 23e:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 240:	00002717          	auipc	a4,0x2
 244:	dc072703          	lw	a4,-576(a4) # 2000 <current_tid>
 248:	6789                	lui	a5,0x2
 24a:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 24e:	02f70733          	mul	a4,a4,a5
 252:	00002797          	auipc	a5,0x2
 256:	dbe78793          	addi	a5,a5,-578 # 2010 <threads>
 25a:	97ba                	add	a5,a5,a4
 25c:	470d                	li	a4,3
 25e:	c398                	sw	a4,0(a5)
  thread_yield();
 260:	f13ff0ef          	jal	172 <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 264:	4501                	li	a0,0
 266:	404000ef          	jal	66a <exit>

000000000000026a <thread_entry>:
{
 26a:	1141                	addi	sp,sp,-16
 26c:	e406                	sd	ra,8(sp)
 26e:	e022                	sd	s0,0(sp)
 270:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 272:	00002717          	auipc	a4,0x2
 276:	d8e72703          	lw	a4,-626(a4) # 2000 <current_tid>
  t->fn(t->arg);
 27a:	6789                	lui	a5,0x2
 27c:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 280:	02f70733          	mul	a4,a4,a5
 284:	00002797          	auipc	a5,0x2
 288:	d8c78793          	addi	a5,a5,-628 # 2010 <threads>
 28c:	97ba                	add	a5,a5,a4
 28e:	7fb8                	ld	a4,120(a5)
 290:	63c8                	ld	a0,128(a5)
 292:	9702                	jalr	a4
  thread_exit();
 294:	fa5ff0ef          	jal	238 <thread_exit>

0000000000000298 <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 298:	479d                	li	a5,7
 29a:	08a7e363          	bltu	a5,a0,320 <thread_join+0x88>
{
 29e:	7179                	addi	sp,sp,-48
 2a0:	f406                	sd	ra,40(sp)
 2a2:	f022                	sd	s0,32(sp)
 2a4:	e44e                	sd	s3,8(sp)
 2a6:	1800                	addi	s0,sp,48
 2a8:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 2aa:	00002797          	auipc	a5,0x2
 2ae:	d567a783          	lw	a5,-682(a5) # 2000 <current_tid>
 2b2:	06a78963          	beq	a5,a0,324 <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 2b6:	6789                	lui	a5,0x2
 2b8:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 2bc:	02f507b3          	mul	a5,a0,a5
 2c0:	00002717          	auipc	a4,0x2
 2c4:	d5070713          	addi	a4,a4,-688 # 2010 <threads>
 2c8:	97ba                	add	a5,a5,a4
 2ca:	439c                	lw	a5,0(a5)
 2cc:	cfb1                	beqz	a5,328 <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 2ce:	470d                	li	a4,3
 2d0:	02e78663          	beq	a5,a4,2fc <thread_join+0x64>
 2d4:	ec26                	sd	s1,24(sp)
 2d6:	e84a                	sd	s2,16(sp)
 2d8:	6789                	lui	a5,0x2
 2da:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 2de:	02f507b3          	mul	a5,a0,a5
 2e2:	00002497          	auipc	s1,0x2
 2e6:	d2e48493          	addi	s1,s1,-722 # 2010 <threads>
 2ea:	94be                	add	s1,s1,a5
 2ec:	490d                	li	s2,3
    thread_yield();
 2ee:	e85ff0ef          	jal	172 <thread_yield>
  while (threads[tid].state != T_EXITED) {
 2f2:	409c                	lw	a5,0(s1)
 2f4:	ff279de3          	bne	a5,s2,2ee <thread_join+0x56>
 2f8:	64e2                	ld	s1,24(sp)
 2fa:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 2fc:	6789                	lui	a5,0x2
 2fe:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 302:	02f989b3          	mul	s3,s3,a5
 306:	00002797          	auipc	a5,0x2
 30a:	d0a78793          	addi	a5,a5,-758 # 2010 <threads>
 30e:	97ce                	add	a5,a5,s3
 310:	0007a023          	sw	zero,0(a5)
  return 0;
 314:	4501                	li	a0,0
}
 316:	70a2                	ld	ra,40(sp)
 318:	7402                	ld	s0,32(sp)
 31a:	69a2                	ld	s3,8(sp)
 31c:	6145                	addi	sp,sp,48
 31e:	8082                	ret
    return -1;
 320:	557d                	li	a0,-1
}
 322:	8082                	ret
    return -1;
 324:	557d                	li	a0,-1
 326:	bfc5                	j	316 <thread_join+0x7e>
    return -1;
 328:	557d                	li	a0,-1
 32a:	b7f5                	j	316 <thread_join+0x7e>

000000000000032c <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 32c:	1101                	addi	sp,sp,-32
 32e:	ec06                	sd	ra,24(sp)
 330:	e822                	sd	s0,16(sp)
 332:	e426                	sd	s1,8(sp)
 334:	e04a                	sd	s2,0(sp)
 336:	1000                	addi	s0,sp,32
 338:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 33a:	4905                	li	s2,1
 33c:	a019                	j	342 <mutex_lock+0x16>
    thread_yield();
 33e:	e35ff0ef          	jal	172 <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 342:	87ca                	mv	a5,s2
 344:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 348:	2781                	sext.w	a5,a5
 34a:	fbf5                	bnez	a5,33e <mutex_lock+0x12>
  }
}
 34c:	60e2                	ld	ra,24(sp)
 34e:	6442                	ld	s0,16(sp)
 350:	64a2                	ld	s1,8(sp)
 352:	6902                	ld	s2,0(sp)
 354:	6105                	addi	sp,sp,32
 356:	8082                	ret

0000000000000358 <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 358:	1141                	addi	sp,sp,-16
 35a:	e422                	sd	s0,8(sp)
 35c:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 35e:	0310000f          	fence	rw,w
 362:	00052023          	sw	zero,0(a0)
}
 366:	6422                	ld	s0,8(sp)
 368:	0141                	addi	sp,sp,16
 36a:	8082                	ret

000000000000036c <thread_switch>:
 36c:	00153023          	sd	ra,0(a0)
 370:	00253423          	sd	sp,8(a0)
 374:	e900                	sd	s0,16(a0)
 376:	ed04                	sd	s1,24(a0)
 378:	03253023          	sd	s2,32(a0)
 37c:	03353423          	sd	s3,40(a0)
 380:	03453823          	sd	s4,48(a0)
 384:	03553c23          	sd	s5,56(a0)
 388:	05653023          	sd	s6,64(a0)
 38c:	05753423          	sd	s7,72(a0)
 390:	05853823          	sd	s8,80(a0)
 394:	05953c23          	sd	s9,88(a0)
 398:	07a53023          	sd	s10,96(a0)
 39c:	07b53423          	sd	s11,104(a0)
 3a0:	0005b083          	ld	ra,0(a1)
 3a4:	0085b103          	ld	sp,8(a1)
 3a8:	6980                	ld	s0,16(a1)
 3aa:	6d84                	ld	s1,24(a1)
 3ac:	0205b903          	ld	s2,32(a1)
 3b0:	0285b983          	ld	s3,40(a1)
 3b4:	0305ba03          	ld	s4,48(a1)
 3b8:	0385ba83          	ld	s5,56(a1)
 3bc:	0405bb03          	ld	s6,64(a1)
 3c0:	0485bb83          	ld	s7,72(a1)
 3c4:	0505bc03          	ld	s8,80(a1)
 3c8:	0585bc83          	ld	s9,88(a1)
 3cc:	0605bd03          	ld	s10,96(a1)
 3d0:	0685bd83          	ld	s11,104(a1)
 3d4:	8082                	ret

00000000000003d6 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 3d6:	1141                	addi	sp,sp,-16
 3d8:	e406                	sd	ra,8(sp)
 3da:	e022                	sd	s0,0(sp)
 3dc:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 3de:	c23ff0ef          	jal	0 <main>
  exit(r);
 3e2:	288000ef          	jal	66a <exit>

00000000000003e6 <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 3e6:	1141                	addi	sp,sp,-16
 3e8:	e422                	sd	s0,8(sp)
 3ea:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 3ec:	87aa                	mv	a5,a0
 3ee:	0585                	addi	a1,a1,1
 3f0:	0785                	addi	a5,a5,1
 3f2:	fff5c703          	lbu	a4,-1(a1)
 3f6:	fee78fa3          	sb	a4,-1(a5)
 3fa:	fb75                	bnez	a4,3ee <strcpy+0x8>
    ;
  return os;
}
 3fc:	6422                	ld	s0,8(sp)
 3fe:	0141                	addi	sp,sp,16
 400:	8082                	ret

0000000000000402 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 402:	1141                	addi	sp,sp,-16
 404:	e422                	sd	s0,8(sp)
 406:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 408:	00054783          	lbu	a5,0(a0)
 40c:	cb91                	beqz	a5,420 <strcmp+0x1e>
 40e:	0005c703          	lbu	a4,0(a1)
 412:	00f71763          	bne	a4,a5,420 <strcmp+0x1e>
    p++, q++;
 416:	0505                	addi	a0,a0,1
 418:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 41a:	00054783          	lbu	a5,0(a0)
 41e:	fbe5                	bnez	a5,40e <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 420:	0005c503          	lbu	a0,0(a1)
}
 424:	40a7853b          	subw	a0,a5,a0
 428:	6422                	ld	s0,8(sp)
 42a:	0141                	addi	sp,sp,16
 42c:	8082                	ret

000000000000042e <strlen>:

uint
strlen(const char *s)
{
 42e:	1141                	addi	sp,sp,-16
 430:	e422                	sd	s0,8(sp)
 432:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 434:	00054783          	lbu	a5,0(a0)
 438:	cf91                	beqz	a5,454 <strlen+0x26>
 43a:	0505                	addi	a0,a0,1
 43c:	87aa                	mv	a5,a0
 43e:	86be                	mv	a3,a5
 440:	0785                	addi	a5,a5,1
 442:	fff7c703          	lbu	a4,-1(a5)
 446:	ff65                	bnez	a4,43e <strlen+0x10>
 448:	40a6853b          	subw	a0,a3,a0
 44c:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 44e:	6422                	ld	s0,8(sp)
 450:	0141                	addi	sp,sp,16
 452:	8082                	ret
  for (n = 0; s[n]; n++)
 454:	4501                	li	a0,0
 456:	bfe5                	j	44e <strlen+0x20>

0000000000000458 <memset>:

void *
memset(void *dst, int c, uint n)
{
 458:	1141                	addi	sp,sp,-16
 45a:	e422                	sd	s0,8(sp)
 45c:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 45e:	ca19                	beqz	a2,474 <memset+0x1c>
 460:	87aa                	mv	a5,a0
 462:	1602                	slli	a2,a2,0x20
 464:	9201                	srli	a2,a2,0x20
 466:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 46a:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 46e:	0785                	addi	a5,a5,1
 470:	fee79de3          	bne	a5,a4,46a <memset+0x12>
  }
  return dst;
}
 474:	6422                	ld	s0,8(sp)
 476:	0141                	addi	sp,sp,16
 478:	8082                	ret

000000000000047a <strchr>:

char *
strchr(const char *s, char c)
{
 47a:	1141                	addi	sp,sp,-16
 47c:	e422                	sd	s0,8(sp)
 47e:	0800                	addi	s0,sp,16
  for (; *s; s++)
 480:	00054783          	lbu	a5,0(a0)
 484:	cb99                	beqz	a5,49a <strchr+0x20>
    if (*s == c)
 486:	00f58763          	beq	a1,a5,494 <strchr+0x1a>
  for (; *s; s++)
 48a:	0505                	addi	a0,a0,1
 48c:	00054783          	lbu	a5,0(a0)
 490:	fbfd                	bnez	a5,486 <strchr+0xc>
      return (char *)s;
  return 0;
 492:	4501                	li	a0,0
}
 494:	6422                	ld	s0,8(sp)
 496:	0141                	addi	sp,sp,16
 498:	8082                	ret
  return 0;
 49a:	4501                	li	a0,0
 49c:	bfe5                	j	494 <strchr+0x1a>

000000000000049e <gets>:

char *
gets(char *buf, int max)
{
 49e:	711d                	addi	sp,sp,-96
 4a0:	ec86                	sd	ra,88(sp)
 4a2:	e8a2                	sd	s0,80(sp)
 4a4:	e4a6                	sd	s1,72(sp)
 4a6:	e0ca                	sd	s2,64(sp)
 4a8:	fc4e                	sd	s3,56(sp)
 4aa:	f852                	sd	s4,48(sp)
 4ac:	f456                	sd	s5,40(sp)
 4ae:	f05a                	sd	s6,32(sp)
 4b0:	ec5e                	sd	s7,24(sp)
 4b2:	1080                	addi	s0,sp,96
 4b4:	8baa                	mv	s7,a0
 4b6:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 4b8:	892a                	mv	s2,a0
 4ba:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 4bc:	4aa9                	li	s5,10
 4be:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 4c0:	89a6                	mv	s3,s1
 4c2:	2485                	addiw	s1,s1,1
 4c4:	0344d663          	bge	s1,s4,4f0 <gets+0x52>
    cc = read(0, &c, 1);
 4c8:	4605                	li	a2,1
 4ca:	faf40593          	addi	a1,s0,-81
 4ce:	4501                	li	a0,0
 4d0:	1b2000ef          	jal	682 <read>
    if (cc < 1)
 4d4:	00a05e63          	blez	a0,4f0 <gets+0x52>
    buf[i++] = c;
 4d8:	faf44783          	lbu	a5,-81(s0)
 4dc:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 4e0:	01578763          	beq	a5,s5,4ee <gets+0x50>
 4e4:	0905                	addi	s2,s2,1
 4e6:	fd679de3          	bne	a5,s6,4c0 <gets+0x22>
    buf[i++] = c;
 4ea:	89a6                	mv	s3,s1
 4ec:	a011                	j	4f0 <gets+0x52>
 4ee:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 4f0:	99de                	add	s3,s3,s7
 4f2:	00098023          	sb	zero,0(s3)
  return buf;
}
 4f6:	855e                	mv	a0,s7
 4f8:	60e6                	ld	ra,88(sp)
 4fa:	6446                	ld	s0,80(sp)
 4fc:	64a6                	ld	s1,72(sp)
 4fe:	6906                	ld	s2,64(sp)
 500:	79e2                	ld	s3,56(sp)
 502:	7a42                	ld	s4,48(sp)
 504:	7aa2                	ld	s5,40(sp)
 506:	7b02                	ld	s6,32(sp)
 508:	6be2                	ld	s7,24(sp)
 50a:	6125                	addi	sp,sp,96
 50c:	8082                	ret

000000000000050e <stat>:

int
stat(const char *n, struct stat *st)
{
 50e:	1101                	addi	sp,sp,-32
 510:	ec06                	sd	ra,24(sp)
 512:	e822                	sd	s0,16(sp)
 514:	e04a                	sd	s2,0(sp)
 516:	1000                	addi	s0,sp,32
 518:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 51a:	4581                	li	a1,0
 51c:	18e000ef          	jal	6aa <open>
  if (fd < 0)
 520:	02054263          	bltz	a0,544 <stat+0x36>
 524:	e426                	sd	s1,8(sp)
 526:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 528:	85ca                	mv	a1,s2
 52a:	198000ef          	jal	6c2 <fstat>
 52e:	892a                	mv	s2,a0
  close(fd);
 530:	8526                	mv	a0,s1
 532:	160000ef          	jal	692 <close>
  return r;
 536:	64a2                	ld	s1,8(sp)
}
 538:	854a                	mv	a0,s2
 53a:	60e2                	ld	ra,24(sp)
 53c:	6442                	ld	s0,16(sp)
 53e:	6902                	ld	s2,0(sp)
 540:	6105                	addi	sp,sp,32
 542:	8082                	ret
    return -1;
 544:	597d                	li	s2,-1
 546:	bfcd                	j	538 <stat+0x2a>

0000000000000548 <atoi>:

int
atoi(const char *s)
{
 548:	1141                	addi	sp,sp,-16
 54a:	e422                	sd	s0,8(sp)
 54c:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 54e:	00054683          	lbu	a3,0(a0)
 552:	fd06879b          	addiw	a5,a3,-48
 556:	0ff7f793          	zext.b	a5,a5
 55a:	4625                	li	a2,9
 55c:	02f66863          	bltu	a2,a5,58c <atoi+0x44>
 560:	872a                	mv	a4,a0
  n = 0;
 562:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 564:	0705                	addi	a4,a4,1
 566:	0025179b          	slliw	a5,a0,0x2
 56a:	9fa9                	addw	a5,a5,a0
 56c:	0017979b          	slliw	a5,a5,0x1
 570:	9fb5                	addw	a5,a5,a3
 572:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 576:	00074683          	lbu	a3,0(a4)
 57a:	fd06879b          	addiw	a5,a3,-48
 57e:	0ff7f793          	zext.b	a5,a5
 582:	fef671e3          	bgeu	a2,a5,564 <atoi+0x1c>
  return n;
}
 586:	6422                	ld	s0,8(sp)
 588:	0141                	addi	sp,sp,16
 58a:	8082                	ret
  n = 0;
 58c:	4501                	li	a0,0
 58e:	bfe5                	j	586 <atoi+0x3e>

0000000000000590 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 590:	1141                	addi	sp,sp,-16
 592:	e422                	sd	s0,8(sp)
 594:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 596:	02b57463          	bgeu	a0,a1,5be <memmove+0x2e>
    while (n-- > 0)
 59a:	00c05f63          	blez	a2,5b8 <memmove+0x28>
 59e:	1602                	slli	a2,a2,0x20
 5a0:	9201                	srli	a2,a2,0x20
 5a2:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 5a6:	872a                	mv	a4,a0
      *dst++ = *src++;
 5a8:	0585                	addi	a1,a1,1
 5aa:	0705                	addi	a4,a4,1
 5ac:	fff5c683          	lbu	a3,-1(a1)
 5b0:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 5b4:	fef71ae3          	bne	a4,a5,5a8 <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 5b8:	6422                	ld	s0,8(sp)
 5ba:	0141                	addi	sp,sp,16
 5bc:	8082                	ret
    dst += n;
 5be:	00c50733          	add	a4,a0,a2
    src += n;
 5c2:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 5c4:	fec05ae3          	blez	a2,5b8 <memmove+0x28>
 5c8:	fff6079b          	addiw	a5,a2,-1
 5cc:	1782                	slli	a5,a5,0x20
 5ce:	9381                	srli	a5,a5,0x20
 5d0:	fff7c793          	not	a5,a5
 5d4:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 5d6:	15fd                	addi	a1,a1,-1
 5d8:	177d                	addi	a4,a4,-1
 5da:	0005c683          	lbu	a3,0(a1)
 5de:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 5e2:	fee79ae3          	bne	a5,a4,5d6 <memmove+0x46>
 5e6:	bfc9                	j	5b8 <memmove+0x28>

00000000000005e8 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 5e8:	1141                	addi	sp,sp,-16
 5ea:	e422                	sd	s0,8(sp)
 5ec:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 5ee:	ca05                	beqz	a2,61e <memcmp+0x36>
 5f0:	fff6069b          	addiw	a3,a2,-1
 5f4:	1682                	slli	a3,a3,0x20
 5f6:	9281                	srli	a3,a3,0x20
 5f8:	0685                	addi	a3,a3,1
 5fa:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 5fc:	00054783          	lbu	a5,0(a0)
 600:	0005c703          	lbu	a4,0(a1)
 604:	00e79863          	bne	a5,a4,614 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 608:	0505                	addi	a0,a0,1
    p2++;
 60a:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 60c:	fed518e3          	bne	a0,a3,5fc <memcmp+0x14>
  }
  return 0;
 610:	4501                	li	a0,0
 612:	a019                	j	618 <memcmp+0x30>
      return *p1 - *p2;
 614:	40e7853b          	subw	a0,a5,a4
}
 618:	6422                	ld	s0,8(sp)
 61a:	0141                	addi	sp,sp,16
 61c:	8082                	ret
  return 0;
 61e:	4501                	li	a0,0
 620:	bfe5                	j	618 <memcmp+0x30>

0000000000000622 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 622:	1141                	addi	sp,sp,-16
 624:	e406                	sd	ra,8(sp)
 626:	e022                	sd	s0,0(sp)
 628:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 62a:	f67ff0ef          	jal	590 <memmove>
}
 62e:	60a2                	ld	ra,8(sp)
 630:	6402                	ld	s0,0(sp)
 632:	0141                	addi	sp,sp,16
 634:	8082                	ret

0000000000000636 <sbrk>:

char *
sbrk(int n)
{
 636:	1141                	addi	sp,sp,-16
 638:	e406                	sd	ra,8(sp)
 63a:	e022                	sd	s0,0(sp)
 63c:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 63e:	4585                	li	a1,1
 640:	0b2000ef          	jal	6f2 <sys_sbrk>
}
 644:	60a2                	ld	ra,8(sp)
 646:	6402                	ld	s0,0(sp)
 648:	0141                	addi	sp,sp,16
 64a:	8082                	ret

000000000000064c <sbrklazy>:

char *
sbrklazy(int n)
{
 64c:	1141                	addi	sp,sp,-16
 64e:	e406                	sd	ra,8(sp)
 650:	e022                	sd	s0,0(sp)
 652:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 654:	4589                	li	a1,2
 656:	09c000ef          	jal	6f2 <sys_sbrk>
}
 65a:	60a2                	ld	ra,8(sp)
 65c:	6402                	ld	s0,0(sp)
 65e:	0141                	addi	sp,sp,16
 660:	8082                	ret

0000000000000662 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 662:	4885                	li	a7,1
 ecall
 664:	00000073          	ecall
 ret
 668:	8082                	ret

000000000000066a <exit>:
.global exit
exit:
 li a7, SYS_exit
 66a:	4889                	li	a7,2
 ecall
 66c:	00000073          	ecall
 ret
 670:	8082                	ret

0000000000000672 <wait>:
.global wait
wait:
 li a7, SYS_wait
 672:	488d                	li	a7,3
 ecall
 674:	00000073          	ecall
 ret
 678:	8082                	ret

000000000000067a <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 67a:	4891                	li	a7,4
 ecall
 67c:	00000073          	ecall
 ret
 680:	8082                	ret

0000000000000682 <read>:
.global read
read:
 li a7, SYS_read
 682:	4895                	li	a7,5
 ecall
 684:	00000073          	ecall
 ret
 688:	8082                	ret

000000000000068a <write>:
.global write
write:
 li a7, SYS_write
 68a:	48c1                	li	a7,16
 ecall
 68c:	00000073          	ecall
 ret
 690:	8082                	ret

0000000000000692 <close>:
.global close
close:
 li a7, SYS_close
 692:	48d5                	li	a7,21
 ecall
 694:	00000073          	ecall
 ret
 698:	8082                	ret

000000000000069a <kill>:
.global kill
kill:
 li a7, SYS_kill
 69a:	4899                	li	a7,6
 ecall
 69c:	00000073          	ecall
 ret
 6a0:	8082                	ret

00000000000006a2 <exec>:
.global exec
exec:
 li a7, SYS_exec
 6a2:	489d                	li	a7,7
 ecall
 6a4:	00000073          	ecall
 ret
 6a8:	8082                	ret

00000000000006aa <open>:
.global open
open:
 li a7, SYS_open
 6aa:	48bd                	li	a7,15
 ecall
 6ac:	00000073          	ecall
 ret
 6b0:	8082                	ret

00000000000006b2 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 6b2:	48c5                	li	a7,17
 ecall
 6b4:	00000073          	ecall
 ret
 6b8:	8082                	ret

00000000000006ba <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 6ba:	48c9                	li	a7,18
 ecall
 6bc:	00000073          	ecall
 ret
 6c0:	8082                	ret

00000000000006c2 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 6c2:	48a1                	li	a7,8
 ecall
 6c4:	00000073          	ecall
 ret
 6c8:	8082                	ret

00000000000006ca <link>:
.global link
link:
 li a7, SYS_link
 6ca:	48cd                	li	a7,19
 ecall
 6cc:	00000073          	ecall
 ret
 6d0:	8082                	ret

00000000000006d2 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 6d2:	48d1                	li	a7,20
 ecall
 6d4:	00000073          	ecall
 ret
 6d8:	8082                	ret

00000000000006da <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 6da:	48a5                	li	a7,9
 ecall
 6dc:	00000073          	ecall
 ret
 6e0:	8082                	ret

00000000000006e2 <dup>:
.global dup
dup:
 li a7, SYS_dup
 6e2:	48a9                	li	a7,10
 ecall
 6e4:	00000073          	ecall
 ret
 6e8:	8082                	ret

00000000000006ea <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 6ea:	48ad                	li	a7,11
 ecall
 6ec:	00000073          	ecall
 ret
 6f0:	8082                	ret

00000000000006f2 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 6f2:	48b1                	li	a7,12
 ecall
 6f4:	00000073          	ecall
 ret
 6f8:	8082                	ret

00000000000006fa <pause>:
.global pause
pause:
 li a7, SYS_pause
 6fa:	48b5                	li	a7,13
 ecall
 6fc:	00000073          	ecall
 ret
 700:	8082                	ret

0000000000000702 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 702:	48b9                	li	a7,14
 ecall
 704:	00000073          	ecall
 ret
 708:	8082                	ret

000000000000070a <sync>:
.global sync
sync:
 li a7, SYS_sync
 70a:	48d9                	li	a7,22
 ecall
 70c:	00000073          	ecall
 ret
 710:	8082                	ret

0000000000000712 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 712:	48e5                	li	a7,25
 ecall
 714:	00000073          	ecall
 ret
 718:	8082                	ret

000000000000071a <trace>:
.global trace
trace:
 li a7, SYS_trace
 71a:	48f1                	li	a7,28
 ecall
 71c:	00000073          	ecall
 ret
 720:	8082                	ret

0000000000000722 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 722:	48e9                	li	a7,26
 ecall
 724:	00000073          	ecall
 ret
 728:	8082                	ret

000000000000072a <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 72a:	48ed                	li	a7,27
 ecall
 72c:	00000073          	ecall
 ret
 730:	8082                	ret

0000000000000732 <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 732:	48dd                	li	a7,23
 ecall
 734:	00000073          	ecall
 ret
 738:	8082                	ret

000000000000073a <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 73a:	48e1                	li	a7,24
 ecall
 73c:	00000073          	ecall
 ret
 740:	8082                	ret

0000000000000742 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 742:	1101                	addi	sp,sp,-32
 744:	ec06                	sd	ra,24(sp)
 746:	e822                	sd	s0,16(sp)
 748:	1000                	addi	s0,sp,32
 74a:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 74e:	4605                	li	a2,1
 750:	fef40593          	addi	a1,s0,-17
 754:	f37ff0ef          	jal	68a <write>
}
 758:	60e2                	ld	ra,24(sp)
 75a:	6442                	ld	s0,16(sp)
 75c:	6105                	addi	sp,sp,32
 75e:	8082                	ret

0000000000000760 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 760:	715d                	addi	sp,sp,-80
 762:	e486                	sd	ra,72(sp)
 764:	e0a2                	sd	s0,64(sp)
 766:	f84a                	sd	s2,48(sp)
 768:	0880                	addi	s0,sp,80
 76a:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 76c:	c299                	beqz	a3,772 <printint+0x12>
 76e:	0805c363          	bltz	a1,7f4 <printint+0x94>
  neg = 0;
 772:	4881                	li	a7,0
 774:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 778:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 77a:	00000517          	auipc	a0,0x0
 77e:	56e50513          	addi	a0,a0,1390 # ce8 <digits>
 782:	883e                	mv	a6,a5
 784:	2785                	addiw	a5,a5,1
 786:	02c5f733          	remu	a4,a1,a2
 78a:	972a                	add	a4,a4,a0
 78c:	00074703          	lbu	a4,0(a4)
 790:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 794:	872e                	mv	a4,a1
 796:	02c5d5b3          	divu	a1,a1,a2
 79a:	0685                	addi	a3,a3,1
 79c:	fec773e3          	bgeu	a4,a2,782 <printint+0x22>
  if (neg)
 7a0:	00088b63          	beqz	a7,7b6 <printint+0x56>
    buf[i++] = '-';
 7a4:	fd078793          	addi	a5,a5,-48
 7a8:	97a2                	add	a5,a5,s0
 7aa:	02d00713          	li	a4,45
 7ae:	fee78423          	sb	a4,-24(a5)
 7b2:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 7b6:	02f05a63          	blez	a5,7ea <printint+0x8a>
 7ba:	fc26                	sd	s1,56(sp)
 7bc:	f44e                	sd	s3,40(sp)
 7be:	fb840713          	addi	a4,s0,-72
 7c2:	00f704b3          	add	s1,a4,a5
 7c6:	fff70993          	addi	s3,a4,-1
 7ca:	99be                	add	s3,s3,a5
 7cc:	37fd                	addiw	a5,a5,-1
 7ce:	1782                	slli	a5,a5,0x20
 7d0:	9381                	srli	a5,a5,0x20
 7d2:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 7d6:	fff4c583          	lbu	a1,-1(s1)
 7da:	854a                	mv	a0,s2
 7dc:	f67ff0ef          	jal	742 <putc>
  while (--i >= 0)
 7e0:	14fd                	addi	s1,s1,-1
 7e2:	ff349ae3          	bne	s1,s3,7d6 <printint+0x76>
 7e6:	74e2                	ld	s1,56(sp)
 7e8:	79a2                	ld	s3,40(sp)
}
 7ea:	60a6                	ld	ra,72(sp)
 7ec:	6406                	ld	s0,64(sp)
 7ee:	7942                	ld	s2,48(sp)
 7f0:	6161                	addi	sp,sp,80
 7f2:	8082                	ret
    x = -xx;
 7f4:	40b005b3          	neg	a1,a1
    neg = 1;
 7f8:	4885                	li	a7,1
    x = -xx;
 7fa:	bfad                	j	774 <printint+0x14>

00000000000007fc <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 7fc:	711d                	addi	sp,sp,-96
 7fe:	ec86                	sd	ra,88(sp)
 800:	e8a2                	sd	s0,80(sp)
 802:	e0ca                	sd	s2,64(sp)
 804:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 806:	0005c903          	lbu	s2,0(a1)
 80a:	28090663          	beqz	s2,a96 <vprintf+0x29a>
 80e:	e4a6                	sd	s1,72(sp)
 810:	fc4e                	sd	s3,56(sp)
 812:	f852                	sd	s4,48(sp)
 814:	f456                	sd	s5,40(sp)
 816:	f05a                	sd	s6,32(sp)
 818:	ec5e                	sd	s7,24(sp)
 81a:	e862                	sd	s8,16(sp)
 81c:	e466                	sd	s9,8(sp)
 81e:	8b2a                	mv	s6,a0
 820:	8a2e                	mv	s4,a1
 822:	8bb2                	mv	s7,a2
  state = 0;
 824:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 826:	4481                	li	s1,0
 828:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 82a:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 82e:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 832:	06c00c93          	li	s9,108
 836:	a005                	j	856 <vprintf+0x5a>
        putc(fd, c0);
 838:	85ca                	mv	a1,s2
 83a:	855a                	mv	a0,s6
 83c:	f07ff0ef          	jal	742 <putc>
 840:	a019                	j	846 <vprintf+0x4a>
    } else if (state == '%') {
 842:	03598263          	beq	s3,s5,866 <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 846:	2485                	addiw	s1,s1,1
 848:	8726                	mv	a4,s1
 84a:	009a07b3          	add	a5,s4,s1
 84e:	0007c903          	lbu	s2,0(a5)
 852:	22090a63          	beqz	s2,a86 <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 856:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 85a:	fe0994e3          	bnez	s3,842 <vprintf+0x46>
      if (c0 == '%') {
 85e:	fd579de3          	bne	a5,s5,838 <vprintf+0x3c>
        state = '%';
 862:	89be                	mv	s3,a5
 864:	b7cd                	j	846 <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 866:	00ea06b3          	add	a3,s4,a4
 86a:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 86e:	8636                	mv	a2,a3
      if (c1)
 870:	c681                	beqz	a3,878 <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 872:	9752                	add	a4,a4,s4
 874:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 878:	05878363          	beq	a5,s8,8be <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 87c:	05978d63          	beq	a5,s9,8d6 <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 880:	07500713          	li	a4,117
 884:	0ee78763          	beq	a5,a4,972 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 888:	07800713          	li	a4,120
 88c:	12e78963          	beq	a5,a4,9be <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 890:	07000713          	li	a4,112
 894:	14e78e63          	beq	a5,a4,9f0 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 898:	06300713          	li	a4,99
 89c:	18e78e63          	beq	a5,a4,a38 <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 8a0:	07300713          	li	a4,115
 8a4:	1ae78463          	beq	a5,a4,a4c <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 8a8:	02500713          	li	a4,37
 8ac:	04e79563          	bne	a5,a4,8f6 <vprintf+0xfa>
        putc(fd, '%');
 8b0:	02500593          	li	a1,37
 8b4:	855a                	mv	a0,s6
 8b6:	e8dff0ef          	jal	742 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 8ba:	4981                	li	s3,0
 8bc:	b769                	j	846 <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 8be:	008b8913          	addi	s2,s7,8
 8c2:	4685                	li	a3,1
 8c4:	4629                	li	a2,10
 8c6:	000ba583          	lw	a1,0(s7)
 8ca:	855a                	mv	a0,s6
 8cc:	e95ff0ef          	jal	760 <printint>
 8d0:	8bca                	mv	s7,s2
      state = 0;
 8d2:	4981                	li	s3,0
 8d4:	bf8d                	j	846 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 8d6:	06400793          	li	a5,100
 8da:	02f68963          	beq	a3,a5,90c <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 8de:	06c00793          	li	a5,108
 8e2:	04f68263          	beq	a3,a5,926 <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 8e6:	07500793          	li	a5,117
 8ea:	0af68063          	beq	a3,a5,98a <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 8ee:	07800793          	li	a5,120
 8f2:	0ef68263          	beq	a3,a5,9d6 <vprintf+0x1da>
        putc(fd, '%');
 8f6:	02500593          	li	a1,37
 8fa:	855a                	mv	a0,s6
 8fc:	e47ff0ef          	jal	742 <putc>
        putc(fd, c0);
 900:	85ca                	mv	a1,s2
 902:	855a                	mv	a0,s6
 904:	e3fff0ef          	jal	742 <putc>
      state = 0;
 908:	4981                	li	s3,0
 90a:	bf35                	j	846 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 90c:	008b8913          	addi	s2,s7,8
 910:	4685                	li	a3,1
 912:	4629                	li	a2,10
 914:	000bb583          	ld	a1,0(s7)
 918:	855a                	mv	a0,s6
 91a:	e47ff0ef          	jal	760 <printint>
        i += 1;
 91e:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 920:	8bca                	mv	s7,s2
      state = 0;
 922:	4981                	li	s3,0
        i += 1;
 924:	b70d                	j	846 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 926:	06400793          	li	a5,100
 92a:	02f60763          	beq	a2,a5,958 <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 92e:	07500793          	li	a5,117
 932:	06f60963          	beq	a2,a5,9a4 <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 936:	07800793          	li	a5,120
 93a:	faf61ee3          	bne	a2,a5,8f6 <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 93e:	008b8913          	addi	s2,s7,8
 942:	4681                	li	a3,0
 944:	4641                	li	a2,16
 946:	000bb583          	ld	a1,0(s7)
 94a:	855a                	mv	a0,s6
 94c:	e15ff0ef          	jal	760 <printint>
        i += 2;
 950:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 952:	8bca                	mv	s7,s2
      state = 0;
 954:	4981                	li	s3,0
        i += 2;
 956:	bdc5                	j	846 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 958:	008b8913          	addi	s2,s7,8
 95c:	4685                	li	a3,1
 95e:	4629                	li	a2,10
 960:	000bb583          	ld	a1,0(s7)
 964:	855a                	mv	a0,s6
 966:	dfbff0ef          	jal	760 <printint>
        i += 2;
 96a:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 96c:	8bca                	mv	s7,s2
      state = 0;
 96e:	4981                	li	s3,0
        i += 2;
 970:	bdd9                	j	846 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 972:	008b8913          	addi	s2,s7,8
 976:	4681                	li	a3,0
 978:	4629                	li	a2,10
 97a:	000be583          	lwu	a1,0(s7)
 97e:	855a                	mv	a0,s6
 980:	de1ff0ef          	jal	760 <printint>
 984:	8bca                	mv	s7,s2
      state = 0;
 986:	4981                	li	s3,0
 988:	bd7d                	j	846 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 98a:	008b8913          	addi	s2,s7,8
 98e:	4681                	li	a3,0
 990:	4629                	li	a2,10
 992:	000bb583          	ld	a1,0(s7)
 996:	855a                	mv	a0,s6
 998:	dc9ff0ef          	jal	760 <printint>
        i += 1;
 99c:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 99e:	8bca                	mv	s7,s2
      state = 0;
 9a0:	4981                	li	s3,0
        i += 1;
 9a2:	b555                	j	846 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 9a4:	008b8913          	addi	s2,s7,8
 9a8:	4681                	li	a3,0
 9aa:	4629                	li	a2,10
 9ac:	000bb583          	ld	a1,0(s7)
 9b0:	855a                	mv	a0,s6
 9b2:	dafff0ef          	jal	760 <printint>
        i += 2;
 9b6:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 9b8:	8bca                	mv	s7,s2
      state = 0;
 9ba:	4981                	li	s3,0
        i += 2;
 9bc:	b569                	j	846 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 9be:	008b8913          	addi	s2,s7,8
 9c2:	4681                	li	a3,0
 9c4:	4641                	li	a2,16
 9c6:	000be583          	lwu	a1,0(s7)
 9ca:	855a                	mv	a0,s6
 9cc:	d95ff0ef          	jal	760 <printint>
 9d0:	8bca                	mv	s7,s2
      state = 0;
 9d2:	4981                	li	s3,0
 9d4:	bd8d                	j	846 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 9d6:	008b8913          	addi	s2,s7,8
 9da:	4681                	li	a3,0
 9dc:	4641                	li	a2,16
 9de:	000bb583          	ld	a1,0(s7)
 9e2:	855a                	mv	a0,s6
 9e4:	d7dff0ef          	jal	760 <printint>
        i += 1;
 9e8:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 9ea:	8bca                	mv	s7,s2
      state = 0;
 9ec:	4981                	li	s3,0
        i += 1;
 9ee:	bda1                	j	846 <vprintf+0x4a>
 9f0:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 9f2:	008b8d13          	addi	s10,s7,8
 9f6:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 9fa:	03000593          	li	a1,48
 9fe:	855a                	mv	a0,s6
 a00:	d43ff0ef          	jal	742 <putc>
  putc(fd, 'x');
 a04:	07800593          	li	a1,120
 a08:	855a                	mv	a0,s6
 a0a:	d39ff0ef          	jal	742 <putc>
 a0e:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 a10:	00000b97          	auipc	s7,0x0
 a14:	2d8b8b93          	addi	s7,s7,728 # ce8 <digits>
 a18:	03c9d793          	srli	a5,s3,0x3c
 a1c:	97de                	add	a5,a5,s7
 a1e:	0007c583          	lbu	a1,0(a5)
 a22:	855a                	mv	a0,s6
 a24:	d1fff0ef          	jal	742 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 a28:	0992                	slli	s3,s3,0x4
 a2a:	397d                	addiw	s2,s2,-1
 a2c:	fe0916e3          	bnez	s2,a18 <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 a30:	8bea                	mv	s7,s10
      state = 0;
 a32:	4981                	li	s3,0
 a34:	6d02                	ld	s10,0(sp)
 a36:	bd01                	j	846 <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 a38:	008b8913          	addi	s2,s7,8
 a3c:	000bc583          	lbu	a1,0(s7)
 a40:	855a                	mv	a0,s6
 a42:	d01ff0ef          	jal	742 <putc>
 a46:	8bca                	mv	s7,s2
      state = 0;
 a48:	4981                	li	s3,0
 a4a:	bbf5                	j	846 <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 a4c:	008b8993          	addi	s3,s7,8
 a50:	000bb903          	ld	s2,0(s7)
 a54:	00090f63          	beqz	s2,a72 <vprintf+0x276>
        for (; *s; s++)
 a58:	00094583          	lbu	a1,0(s2)
 a5c:	c195                	beqz	a1,a80 <vprintf+0x284>
          putc(fd, *s);
 a5e:	855a                	mv	a0,s6
 a60:	ce3ff0ef          	jal	742 <putc>
        for (; *s; s++)
 a64:	0905                	addi	s2,s2,1
 a66:	00094583          	lbu	a1,0(s2)
 a6a:	f9f5                	bnez	a1,a5e <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 a6c:	8bce                	mv	s7,s3
      state = 0;
 a6e:	4981                	li	s3,0
 a70:	bbd9                	j	846 <vprintf+0x4a>
          s = "(null)";
 a72:	00000917          	auipc	s2,0x0
 a76:	26e90913          	addi	s2,s2,622 # ce0 <malloc+0x162>
        for (; *s; s++)
 a7a:	02800593          	li	a1,40
 a7e:	b7c5                	j	a5e <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 a80:	8bce                	mv	s7,s3
      state = 0;
 a82:	4981                	li	s3,0
 a84:	b3c9                	j	846 <vprintf+0x4a>
 a86:	64a6                	ld	s1,72(sp)
 a88:	79e2                	ld	s3,56(sp)
 a8a:	7a42                	ld	s4,48(sp)
 a8c:	7aa2                	ld	s5,40(sp)
 a8e:	7b02                	ld	s6,32(sp)
 a90:	6be2                	ld	s7,24(sp)
 a92:	6c42                	ld	s8,16(sp)
 a94:	6ca2                	ld	s9,8(sp)
    }
  }
}
 a96:	60e6                	ld	ra,88(sp)
 a98:	6446                	ld	s0,80(sp)
 a9a:	6906                	ld	s2,64(sp)
 a9c:	6125                	addi	sp,sp,96
 a9e:	8082                	ret

0000000000000aa0 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 aa0:	715d                	addi	sp,sp,-80
 aa2:	ec06                	sd	ra,24(sp)
 aa4:	e822                	sd	s0,16(sp)
 aa6:	1000                	addi	s0,sp,32
 aa8:	e010                	sd	a2,0(s0)
 aaa:	e414                	sd	a3,8(s0)
 aac:	e818                	sd	a4,16(s0)
 aae:	ec1c                	sd	a5,24(s0)
 ab0:	03043023          	sd	a6,32(s0)
 ab4:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 ab8:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 abc:	8622                	mv	a2,s0
 abe:	d3fff0ef          	jal	7fc <vprintf>
}
 ac2:	60e2                	ld	ra,24(sp)
 ac4:	6442                	ld	s0,16(sp)
 ac6:	6161                	addi	sp,sp,80
 ac8:	8082                	ret

0000000000000aca <printf>:

void
printf(const char *fmt, ...)
{
 aca:	711d                	addi	sp,sp,-96
 acc:	ec06                	sd	ra,24(sp)
 ace:	e822                	sd	s0,16(sp)
 ad0:	1000                	addi	s0,sp,32
 ad2:	e40c                	sd	a1,8(s0)
 ad4:	e810                	sd	a2,16(s0)
 ad6:	ec14                	sd	a3,24(s0)
 ad8:	f018                	sd	a4,32(s0)
 ada:	f41c                	sd	a5,40(s0)
 adc:	03043823          	sd	a6,48(s0)
 ae0:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 ae4:	00840613          	addi	a2,s0,8
 ae8:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 aec:	85aa                	mv	a1,a0
 aee:	4505                	li	a0,1
 af0:	d0dff0ef          	jal	7fc <vprintf>
}
 af4:	60e2                	ld	ra,24(sp)
 af6:	6442                	ld	s0,16(sp)
 af8:	6125                	addi	sp,sp,96
 afa:	8082                	ret

0000000000000afc <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 afc:	1141                	addi	sp,sp,-16
 afe:	e422                	sd	s0,8(sp)
 b00:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 b02:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b06:	00001797          	auipc	a5,0x1
 b0a:	5027b783          	ld	a5,1282(a5) # 2008 <freep>
 b0e:	a02d                	j	b38 <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 b10:	4618                	lw	a4,8(a2)
 b12:	9f2d                	addw	a4,a4,a1
 b14:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 b18:	6398                	ld	a4,0(a5)
 b1a:	6310                	ld	a2,0(a4)
 b1c:	a83d                	j	b5a <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 b1e:	ff852703          	lw	a4,-8(a0)
 b22:	9f31                	addw	a4,a4,a2
 b24:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 b26:	ff053683          	ld	a3,-16(a0)
 b2a:	a091                	j	b6e <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b2c:	6398                	ld	a4,0(a5)
 b2e:	00e7e463          	bltu	a5,a4,b36 <free+0x3a>
 b32:	00e6ea63          	bltu	a3,a4,b46 <free+0x4a>
{
 b36:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b38:	fed7fae3          	bgeu	a5,a3,b2c <free+0x30>
 b3c:	6398                	ld	a4,0(a5)
 b3e:	00e6e463          	bltu	a3,a4,b46 <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b42:	fee7eae3          	bltu	a5,a4,b36 <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 b46:	ff852583          	lw	a1,-8(a0)
 b4a:	6390                	ld	a2,0(a5)
 b4c:	02059813          	slli	a6,a1,0x20
 b50:	01c85713          	srli	a4,a6,0x1c
 b54:	9736                	add	a4,a4,a3
 b56:	fae60de3          	beq	a2,a4,b10 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 b5a:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 b5e:	4790                	lw	a2,8(a5)
 b60:	02061593          	slli	a1,a2,0x20
 b64:	01c5d713          	srli	a4,a1,0x1c
 b68:	973e                	add	a4,a4,a5
 b6a:	fae68ae3          	beq	a3,a4,b1e <free+0x22>
    p->s.ptr = bp->s.ptr;
 b6e:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 b70:	00001717          	auipc	a4,0x1
 b74:	48f73c23          	sd	a5,1176(a4) # 2008 <freep>
}
 b78:	6422                	ld	s0,8(sp)
 b7a:	0141                	addi	sp,sp,16
 b7c:	8082                	ret

0000000000000b7e <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 b7e:	7139                	addi	sp,sp,-64
 b80:	fc06                	sd	ra,56(sp)
 b82:	f822                	sd	s0,48(sp)
 b84:	f426                	sd	s1,40(sp)
 b86:	ec4e                	sd	s3,24(sp)
 b88:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 b8a:	02051493          	slli	s1,a0,0x20
 b8e:	9081                	srli	s1,s1,0x20
 b90:	04bd                	addi	s1,s1,15
 b92:	8091                	srli	s1,s1,0x4
 b94:	0014899b          	addiw	s3,s1,1
 b98:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 b9a:	00001517          	auipc	a0,0x1
 b9e:	46e53503          	ld	a0,1134(a0) # 2008 <freep>
 ba2:	c915                	beqz	a0,bd6 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 ba4:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 ba6:	4798                	lw	a4,8(a5)
 ba8:	08977a63          	bgeu	a4,s1,c3c <malloc+0xbe>
 bac:	f04a                	sd	s2,32(sp)
 bae:	e852                	sd	s4,16(sp)
 bb0:	e456                	sd	s5,8(sp)
 bb2:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 bb4:	8a4e                	mv	s4,s3
 bb6:	0009871b          	sext.w	a4,s3
 bba:	6685                	lui	a3,0x1
 bbc:	00d77363          	bgeu	a4,a3,bc2 <malloc+0x44>
 bc0:	6a05                	lui	s4,0x1
 bc2:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 bc6:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 bca:	00001917          	auipc	s2,0x1
 bce:	43e90913          	addi	s2,s2,1086 # 2008 <freep>
  if (p == SBRK_ERROR)
 bd2:	5afd                	li	s5,-1
 bd4:	a081                	j	c14 <malloc+0x96>
 bd6:	f04a                	sd	s2,32(sp)
 bd8:	e852                	sd	s4,16(sp)
 bda:	e456                	sd	s5,8(sp)
 bdc:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 bde:	00012797          	auipc	a5,0x12
 be2:	87278793          	addi	a5,a5,-1934 # 12450 <base>
 be6:	00001717          	auipc	a4,0x1
 bea:	42f73123          	sd	a5,1058(a4) # 2008 <freep>
 bee:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 bf0:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 bf4:	b7c1                	j	bb4 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 bf6:	6398                	ld	a4,0(a5)
 bf8:	e118                	sd	a4,0(a0)
 bfa:	a8a9                	j	c54 <malloc+0xd6>
  hp->s.size = nu;
 bfc:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 c00:	0541                	addi	a0,a0,16
 c02:	efbff0ef          	jal	afc <free>
  return freep;
 c06:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 c0a:	c12d                	beqz	a0,c6c <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 c0c:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 c0e:	4798                	lw	a4,8(a5)
 c10:	02977263          	bgeu	a4,s1,c34 <malloc+0xb6>
    if (p == freep)
 c14:	00093703          	ld	a4,0(s2)
 c18:	853e                	mv	a0,a5
 c1a:	fef719e3          	bne	a4,a5,c0c <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 c1e:	8552                	mv	a0,s4
 c20:	a17ff0ef          	jal	636 <sbrk>
  if (p == SBRK_ERROR)
 c24:	fd551ce3          	bne	a0,s5,bfc <malloc+0x7e>
        return 0;
 c28:	4501                	li	a0,0
 c2a:	7902                	ld	s2,32(sp)
 c2c:	6a42                	ld	s4,16(sp)
 c2e:	6aa2                	ld	s5,8(sp)
 c30:	6b02                	ld	s6,0(sp)
 c32:	a03d                	j	c60 <malloc+0xe2>
 c34:	7902                	ld	s2,32(sp)
 c36:	6a42                	ld	s4,16(sp)
 c38:	6aa2                	ld	s5,8(sp)
 c3a:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 c3c:	fae48de3          	beq	s1,a4,bf6 <malloc+0x78>
        p->s.size -= nunits;
 c40:	4137073b          	subw	a4,a4,s3
 c44:	c798                	sw	a4,8(a5)
        p += p->s.size;
 c46:	02071693          	slli	a3,a4,0x20
 c4a:	01c6d713          	srli	a4,a3,0x1c
 c4e:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 c50:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 c54:	00001717          	auipc	a4,0x1
 c58:	3aa73a23          	sd	a0,948(a4) # 2008 <freep>
      return (void *)(p + 1);
 c5c:	01078513          	addi	a0,a5,16
  }
}
 c60:	70e2                	ld	ra,56(sp)
 c62:	7442                	ld	s0,48(sp)
 c64:	74a2                	ld	s1,40(sp)
 c66:	69e2                	ld	s3,24(sp)
 c68:	6121                	addi	sp,sp,64
 c6a:	8082                	ret
 c6c:	7902                	ld	s2,32(sp)
 c6e:	6a42                	ld	s4,16(sp)
 c70:	6aa2                	ld	s5,8(sp)
 c72:	6b02                	ld	s6,0(sp)
 c74:	b7f5                	j	c60 <malloc+0xe2>
