
user/_sleep:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:

#include "kernel/types.h"
#include "kernel/stat.h"
#include "user/user.h"

int main(int argc, char *argv[]) {
   0:	1141                	addi	sp,sp,-16
   2:	e406                	sd	ra,8(sp)
   4:	e022                	sd	s0,0(sp)
   6:	0800                	addi	s0,sp,16
    if (argc != 2) {
   8:	4789                	li	a5,2
   a:	04f51063          	bne	a0,a5,4a <main+0x4a>
        fprintf(2, "usage: sleep <ticks>\n");
        exit(1);
    }

    char *s = argv[1];
   e:	6588                	ld	a0,8(a1)
    // Check if the argument is negative, empty, or contains non-digits
    if (s[0] == '\0') {
  10:	00054783          	lbu	a5,0(a0)
  14:	c7a9                	beqz	a5,5e <main+0x5e>
        fprintf(2, "usage: sleep <ticks>\n");
        exit(1);
    }
    
    int start = 0;
    if (s[0] == '-') { // Catch explicit negatives upfront
  16:	02d00713          	li	a4,45
  1a:	04e78c63          	beq	a5,a4,72 <main+0x72>
        fprintf(2, "usage: sleep <ticks>\n");
        exit(1);
    }

    for (int i = start; s[i] != '\0'; i++) {
  1e:	00150713          	addi	a4,a0,1
        if (s[i] < '0' || s[i] > '9') {
  22:	46a5                	li	a3,9
  24:	fd07879b          	addiw	a5,a5,-48
  28:	0ff7f793          	zext.b	a5,a5
  2c:	04f6ed63          	bltu	a3,a5,86 <main+0x86>
    for (int i = start; s[i] != '\0'; i++) {
  30:	0705                	addi	a4,a4,1
  32:	fff74783          	lbu	a5,-1(a4)
  36:	f7fd                	bnez	a5,24 <main+0x24>
            fprintf(2, "usage: sleep <ticks>\n");
            exit(1);
        }
    }

    int ticks = atoi(argv[1]);
  38:	548000ef          	jal	580 <atoi>
    if (pause(ticks) < 0) { // Using pause() per instructions
  3c:	6f6000ef          	jal	732 <pause>
  40:	04054d63          	bltz	a0,9a <main+0x9a>
        exit(1);
    }

    exit(0);
  44:	4501                	li	a0,0
  46:	65c000ef          	jal	6a2 <exit>
        fprintf(2, "usage: sleep <ticks>\n");
  4a:	00001597          	auipc	a1,0x1
  4e:	c6658593          	addi	a1,a1,-922 # cb0 <malloc+0xfa>
  52:	4509                	li	a0,2
  54:	285000ef          	jal	ad8 <fprintf>
        exit(1);
  58:	4505                	li	a0,1
  5a:	648000ef          	jal	6a2 <exit>
        fprintf(2, "usage: sleep <ticks>\n");
  5e:	00001597          	auipc	a1,0x1
  62:	c5258593          	addi	a1,a1,-942 # cb0 <malloc+0xfa>
  66:	4509                	li	a0,2
  68:	271000ef          	jal	ad8 <fprintf>
        exit(1);
  6c:	4505                	li	a0,1
  6e:	634000ef          	jal	6a2 <exit>
        fprintf(2, "usage: sleep <ticks>\n");
  72:	00001597          	auipc	a1,0x1
  76:	c3e58593          	addi	a1,a1,-962 # cb0 <malloc+0xfa>
  7a:	4509                	li	a0,2
  7c:	25d000ef          	jal	ad8 <fprintf>
        exit(1);
  80:	4505                	li	a0,1
  82:	620000ef          	jal	6a2 <exit>
            fprintf(2, "usage: sleep <ticks>\n");
  86:	00001597          	auipc	a1,0x1
  8a:	c2a58593          	addi	a1,a1,-982 # cb0 <malloc+0xfa>
  8e:	4509                	li	a0,2
  90:	249000ef          	jal	ad8 <fprintf>
            exit(1);
  94:	4505                	li	a0,1
  96:	60c000ef          	jal	6a2 <exit>
        exit(1);
  9a:	4505                	li	a0,1
  9c:	606000ef          	jal	6a2 <exit>

00000000000000a0 <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
  a0:	1141                	addi	sp,sp,-16
  a2:	e422                	sd	s0,8(sp)
  a4:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
  a6:	00004797          	auipc	a5,0x4
  aa:	fe07a923          	sw	zero,-14(a5) # 4098 <threads+0x2088>
  ae:	00006797          	auipc	a5,0x6
  b2:	0607a923          	sw	zero,114(a5) # 6120 <threads+0x4110>
  b6:	00008797          	auipc	a5,0x8
  ba:	0e07a923          	sw	zero,242(a5) # 81a8 <threads+0x6198>
  be:	0000a797          	auipc	a5,0xa
  c2:	1607a923          	sw	zero,370(a5) # a230 <threads+0x8220>
  c6:	0000c797          	auipc	a5,0xc
  ca:	1e07a923          	sw	zero,498(a5) # c2b8 <threads+0xa2a8>
  ce:	0000e797          	auipc	a5,0xe
  d2:	2607a923          	sw	zero,626(a5) # e340 <threads+0xc330>
  d6:	00010797          	auipc	a5,0x10
  da:	2e07a923          	sw	zero,754(a5) # 103c8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
  de:	4785                	li	a5,1
  e0:	00002717          	auipc	a4,0x2
  e4:	f2f72823          	sw	a5,-208(a4) # 2010 <threads>
  current_tid = 0;
  e8:	00002797          	auipc	a5,0x2
  ec:	f007ac23          	sw	zero,-232(a5) # 2000 <current_tid>
}
  f0:	6422                	ld	s0,8(sp)
  f2:	0141                	addi	sp,sp,16
  f4:	8082                	ret

00000000000000f6 <thread_self>:

int
thread_self(void)
{
  f6:	1141                	addi	sp,sp,-16
  f8:	e422                	sd	s0,8(sp)
  fa:	0800                	addi	s0,sp,16
  return current_tid;
}
  fc:	00002517          	auipc	a0,0x2
 100:	f0452503          	lw	a0,-252(a0) # 2000 <current_tid>
 104:	6422                	ld	s0,8(sp)
 106:	0141                	addi	sp,sp,16
 108:	8082                	ret

000000000000010a <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
 10a:	7139                	addi	sp,sp,-64
 10c:	fc06                	sd	ra,56(sp)
 10e:	f822                	sd	s0,48(sp)
 110:	f426                	sd	s1,40(sp)
 112:	f04a                	sd	s2,32(sp)
 114:	ec4e                	sd	s3,24(sp)
 116:	e852                	sd	s4,16(sp)
 118:	e456                	sd	s5,8(sp)
 11a:	e05a                	sd	s6,0(sp)
 11c:	0080                	addi	s0,sp,64
 11e:	8aaa                	mv	s5,a0
 120:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
 122:	00004797          	auipc	a5,0x4
 126:	f7678793          	addi	a5,a5,-138 # 4098 <threads+0x2088>
 12a:	4485                	li	s1,1
 12c:	6689                	lui	a3,0x2
 12e:	08868693          	addi	a3,a3,136 # 2088 <threads+0x78>
 132:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
 134:	4398                	lw	a4,0(a5)
 136:	c719                	beqz	a4,144 <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
 138:	2485                	addiw	s1,s1,1
 13a:	97b6                	add	a5,a5,a3
 13c:	fec49ce3          	bne	s1,a2,134 <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 140:	54fd                	li	s1,-1
 142:	a0b9                	j	190 <thread_create+0x86>
  if (tid < 0) {
 144:	0604c163          	bltz	s1,1a6 <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 148:	6989                	lui	s3,0x2
 14a:	08898993          	addi	s3,s3,136 # 2088 <threads+0x78>
 14e:	03348933          	mul	s2,s1,s3
 152:	00890513          	addi	a0,s2,8
 156:	00002a17          	auipc	s4,0x2
 15a:	ebaa0a13          	addi	s4,s4,-326 # 2010 <threads>
 15e:	07000613          	li	a2,112
 162:	4581                	li	a1,0
 164:	9552                	add	a0,a0,s4
 166:	32a000ef          	jal	490 <memset>
  t->fn = fn;
 16a:	012a07b3          	add	a5,s4,s2
 16e:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 172:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 176:	994e                	add	s2,s2,s3
 178:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 17a:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 17e:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 182:	00000717          	auipc	a4,0x0
 186:	12070713          	addi	a4,a4,288 # 2a2 <thread_entry>
 18a:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 18c:	4709                	li	a4,2
 18e:	c398                	sw	a4,0(a5)

  return tid;
}
 190:	8526                	mv	a0,s1
 192:	70e2                	ld	ra,56(sp)
 194:	7442                	ld	s0,48(sp)
 196:	74a2                	ld	s1,40(sp)
 198:	7902                	ld	s2,32(sp)
 19a:	69e2                	ld	s3,24(sp)
 19c:	6a42                	ld	s4,16(sp)
 19e:	6aa2                	ld	s5,8(sp)
 1a0:	6b02                	ld	s6,0(sp)
 1a2:	6121                	addi	sp,sp,64
 1a4:	8082                	ret
    return -1;
 1a6:	54fd                	li	s1,-1
 1a8:	b7e5                	j	190 <thread_create+0x86>

00000000000001aa <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 1aa:	00002817          	auipc	a6,0x2
 1ae:	e5682803          	lw	a6,-426(a6) # 2000 <current_tid>
 1b2:	0018071b          	addiw	a4,a6,1
 1b6:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 1ba:	00002897          	auipc	a7,0x2
 1be:	e5688893          	addi	a7,a7,-426 # 2010 <threads>
 1c2:	6609                	lui	a2,0x2
 1c4:	08860613          	addi	a2,a2,136 # 2088 <threads+0x78>
 1c8:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 1ca:	41f7569b          	sraiw	a3,a4,0x1f
 1ce:	01d6d69b          	srliw	a3,a3,0x1d
 1d2:	00e687bb          	addw	a5,a3,a4
 1d6:	8b9d                	andi	a5,a5,7
 1d8:	9f95                	subw	a5,a5,a3
 1da:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 1de:	02c586b3          	mul	a3,a1,a2
 1e2:	96c6                	add	a3,a3,a7
 1e4:	4294                	lw	a3,0(a3)
 1e6:	00a68663          	beq	a3,a0,1f2 <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 1ea:	2705                	addiw	a4,a4,1
 1ec:	fc671fe3          	bne	a4,t1,1ca <thread_yield+0x20>
 1f0:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 1f2:	0605ce63          	bltz	a1,26e <thread_yield+0xc4>
{
 1f6:	1141                	addi	sp,sp,-16
 1f8:	e406                	sd	ra,8(sp)
 1fa:	e022                	sd	s0,0(sp)
 1fc:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 1fe:	6709                	lui	a4,0x2
 200:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 204:	02e80733          	mul	a4,a6,a4
 208:	00002697          	auipc	a3,0x2
 20c:	e0868693          	addi	a3,a3,-504 # 2010 <threads>
 210:	9736                	add	a4,a4,a3
 212:	4314                	lw	a3,0(a4)
 214:	4705                	li	a4,1
 216:	02e68f63          	beq	a3,a4,254 <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 21a:	00002517          	auipc	a0,0x2
 21e:	df650513          	addi	a0,a0,-522 # 2010 <threads>
 222:	6709                	lui	a4,0x2
 224:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 228:	02e585b3          	mul	a1,a1,a4
 22c:	00b506b3          	add	a3,a0,a1
 230:	4605                	li	a2,1
 232:	c290                	sw	a2,0(a3)
  current_tid = next;
 234:	00002697          	auipc	a3,0x2
 238:	dcf6a623          	sw	a5,-564(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 23c:	05a1                	addi	a1,a1,8
 23e:	02e80833          	mul	a6,a6,a4
 242:	0821                	addi	a6,a6,8
 244:	95aa                	add	a1,a1,a0
 246:	9542                	add	a0,a0,a6
 248:	15c000ef          	jal	3a4 <thread_switch>
}
 24c:	60a2                	ld	ra,8(sp)
 24e:	6402                	ld	s0,0(sp)
 250:	0141                	addi	sp,sp,16
 252:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 254:	6709                	lui	a4,0x2
 256:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 25a:	02e80733          	mul	a4,a6,a4
 25e:	00002697          	auipc	a3,0x2
 262:	db268693          	addi	a3,a3,-590 # 2010 <threads>
 266:	9736                	add	a4,a4,a3
 268:	4689                	li	a3,2
 26a:	c314                	sw	a3,0(a4)
 26c:	b77d                	j	21a <thread_yield+0x70>
 26e:	8082                	ret

0000000000000270 <thread_exit>:

void
thread_exit(void)
{
 270:	1141                	addi	sp,sp,-16
 272:	e406                	sd	ra,8(sp)
 274:	e022                	sd	s0,0(sp)
 276:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 278:	00002717          	auipc	a4,0x2
 27c:	d8872703          	lw	a4,-632(a4) # 2000 <current_tid>
 280:	6789                	lui	a5,0x2
 282:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 286:	02f70733          	mul	a4,a4,a5
 28a:	00002797          	auipc	a5,0x2
 28e:	d8678793          	addi	a5,a5,-634 # 2010 <threads>
 292:	97ba                	add	a5,a5,a4
 294:	470d                	li	a4,3
 296:	c398                	sw	a4,0(a5)
  thread_yield();
 298:	f13ff0ef          	jal	1aa <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 29c:	4501                	li	a0,0
 29e:	404000ef          	jal	6a2 <exit>

00000000000002a2 <thread_entry>:
{
 2a2:	1141                	addi	sp,sp,-16
 2a4:	e406                	sd	ra,8(sp)
 2a6:	e022                	sd	s0,0(sp)
 2a8:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 2aa:	00002717          	auipc	a4,0x2
 2ae:	d5672703          	lw	a4,-682(a4) # 2000 <current_tid>
  t->fn(t->arg);
 2b2:	6789                	lui	a5,0x2
 2b4:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 2b8:	02f70733          	mul	a4,a4,a5
 2bc:	00002797          	auipc	a5,0x2
 2c0:	d5478793          	addi	a5,a5,-684 # 2010 <threads>
 2c4:	97ba                	add	a5,a5,a4
 2c6:	7fb8                	ld	a4,120(a5)
 2c8:	63c8                	ld	a0,128(a5)
 2ca:	9702                	jalr	a4
  thread_exit();
 2cc:	fa5ff0ef          	jal	270 <thread_exit>

00000000000002d0 <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 2d0:	479d                	li	a5,7
 2d2:	08a7e363          	bltu	a5,a0,358 <thread_join+0x88>
{
 2d6:	7179                	addi	sp,sp,-48
 2d8:	f406                	sd	ra,40(sp)
 2da:	f022                	sd	s0,32(sp)
 2dc:	e44e                	sd	s3,8(sp)
 2de:	1800                	addi	s0,sp,48
 2e0:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 2e2:	00002797          	auipc	a5,0x2
 2e6:	d1e7a783          	lw	a5,-738(a5) # 2000 <current_tid>
 2ea:	06a78963          	beq	a5,a0,35c <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 2ee:	6789                	lui	a5,0x2
 2f0:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 2f4:	02f507b3          	mul	a5,a0,a5
 2f8:	00002717          	auipc	a4,0x2
 2fc:	d1870713          	addi	a4,a4,-744 # 2010 <threads>
 300:	97ba                	add	a5,a5,a4
 302:	439c                	lw	a5,0(a5)
 304:	cfb1                	beqz	a5,360 <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 306:	470d                	li	a4,3
 308:	02e78663          	beq	a5,a4,334 <thread_join+0x64>
 30c:	ec26                	sd	s1,24(sp)
 30e:	e84a                	sd	s2,16(sp)
 310:	6789                	lui	a5,0x2
 312:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 316:	02f507b3          	mul	a5,a0,a5
 31a:	00002497          	auipc	s1,0x2
 31e:	cf648493          	addi	s1,s1,-778 # 2010 <threads>
 322:	94be                	add	s1,s1,a5
 324:	490d                	li	s2,3
    thread_yield();
 326:	e85ff0ef          	jal	1aa <thread_yield>
  while (threads[tid].state != T_EXITED) {
 32a:	409c                	lw	a5,0(s1)
 32c:	ff279de3          	bne	a5,s2,326 <thread_join+0x56>
 330:	64e2                	ld	s1,24(sp)
 332:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 334:	6789                	lui	a5,0x2
 336:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 33a:	02f989b3          	mul	s3,s3,a5
 33e:	00002797          	auipc	a5,0x2
 342:	cd278793          	addi	a5,a5,-814 # 2010 <threads>
 346:	97ce                	add	a5,a5,s3
 348:	0007a023          	sw	zero,0(a5)
  return 0;
 34c:	4501                	li	a0,0
}
 34e:	70a2                	ld	ra,40(sp)
 350:	7402                	ld	s0,32(sp)
 352:	69a2                	ld	s3,8(sp)
 354:	6145                	addi	sp,sp,48
 356:	8082                	ret
    return -1;
 358:	557d                	li	a0,-1
}
 35a:	8082                	ret
    return -1;
 35c:	557d                	li	a0,-1
 35e:	bfc5                	j	34e <thread_join+0x7e>
    return -1;
 360:	557d                	li	a0,-1
 362:	b7f5                	j	34e <thread_join+0x7e>

0000000000000364 <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 364:	1101                	addi	sp,sp,-32
 366:	ec06                	sd	ra,24(sp)
 368:	e822                	sd	s0,16(sp)
 36a:	e426                	sd	s1,8(sp)
 36c:	e04a                	sd	s2,0(sp)
 36e:	1000                	addi	s0,sp,32
 370:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 372:	4905                	li	s2,1
 374:	a019                	j	37a <mutex_lock+0x16>
    thread_yield();
 376:	e35ff0ef          	jal	1aa <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 37a:	87ca                	mv	a5,s2
 37c:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 380:	2781                	sext.w	a5,a5
 382:	fbf5                	bnez	a5,376 <mutex_lock+0x12>
  }
}
 384:	60e2                	ld	ra,24(sp)
 386:	6442                	ld	s0,16(sp)
 388:	64a2                	ld	s1,8(sp)
 38a:	6902                	ld	s2,0(sp)
 38c:	6105                	addi	sp,sp,32
 38e:	8082                	ret

0000000000000390 <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 390:	1141                	addi	sp,sp,-16
 392:	e422                	sd	s0,8(sp)
 394:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 396:	0310000f          	fence	rw,w
 39a:	00052023          	sw	zero,0(a0)
}
 39e:	6422                	ld	s0,8(sp)
 3a0:	0141                	addi	sp,sp,16
 3a2:	8082                	ret

00000000000003a4 <thread_switch>:
 3a4:	00153023          	sd	ra,0(a0)
 3a8:	00253423          	sd	sp,8(a0)
 3ac:	e900                	sd	s0,16(a0)
 3ae:	ed04                	sd	s1,24(a0)
 3b0:	03253023          	sd	s2,32(a0)
 3b4:	03353423          	sd	s3,40(a0)
 3b8:	03453823          	sd	s4,48(a0)
 3bc:	03553c23          	sd	s5,56(a0)
 3c0:	05653023          	sd	s6,64(a0)
 3c4:	05753423          	sd	s7,72(a0)
 3c8:	05853823          	sd	s8,80(a0)
 3cc:	05953c23          	sd	s9,88(a0)
 3d0:	07a53023          	sd	s10,96(a0)
 3d4:	07b53423          	sd	s11,104(a0)
 3d8:	0005b083          	ld	ra,0(a1)
 3dc:	0085b103          	ld	sp,8(a1)
 3e0:	6980                	ld	s0,16(a1)
 3e2:	6d84                	ld	s1,24(a1)
 3e4:	0205b903          	ld	s2,32(a1)
 3e8:	0285b983          	ld	s3,40(a1)
 3ec:	0305ba03          	ld	s4,48(a1)
 3f0:	0385ba83          	ld	s5,56(a1)
 3f4:	0405bb03          	ld	s6,64(a1)
 3f8:	0485bb83          	ld	s7,72(a1)
 3fc:	0505bc03          	ld	s8,80(a1)
 400:	0585bc83          	ld	s9,88(a1)
 404:	0605bd03          	ld	s10,96(a1)
 408:	0685bd83          	ld	s11,104(a1)
 40c:	8082                	ret

000000000000040e <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 40e:	1141                	addi	sp,sp,-16
 410:	e406                	sd	ra,8(sp)
 412:	e022                	sd	s0,0(sp)
 414:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 416:	bebff0ef          	jal	0 <main>
  exit(r);
 41a:	288000ef          	jal	6a2 <exit>

000000000000041e <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 41e:	1141                	addi	sp,sp,-16
 420:	e422                	sd	s0,8(sp)
 422:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 424:	87aa                	mv	a5,a0
 426:	0585                	addi	a1,a1,1
 428:	0785                	addi	a5,a5,1
 42a:	fff5c703          	lbu	a4,-1(a1)
 42e:	fee78fa3          	sb	a4,-1(a5)
 432:	fb75                	bnez	a4,426 <strcpy+0x8>
    ;
  return os;
}
 434:	6422                	ld	s0,8(sp)
 436:	0141                	addi	sp,sp,16
 438:	8082                	ret

000000000000043a <strcmp>:

int
strcmp(const char *p, const char *q)
{
 43a:	1141                	addi	sp,sp,-16
 43c:	e422                	sd	s0,8(sp)
 43e:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 440:	00054783          	lbu	a5,0(a0)
 444:	cb91                	beqz	a5,458 <strcmp+0x1e>
 446:	0005c703          	lbu	a4,0(a1)
 44a:	00f71763          	bne	a4,a5,458 <strcmp+0x1e>
    p++, q++;
 44e:	0505                	addi	a0,a0,1
 450:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 452:	00054783          	lbu	a5,0(a0)
 456:	fbe5                	bnez	a5,446 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 458:	0005c503          	lbu	a0,0(a1)
}
 45c:	40a7853b          	subw	a0,a5,a0
 460:	6422                	ld	s0,8(sp)
 462:	0141                	addi	sp,sp,16
 464:	8082                	ret

0000000000000466 <strlen>:

uint
strlen(const char *s)
{
 466:	1141                	addi	sp,sp,-16
 468:	e422                	sd	s0,8(sp)
 46a:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 46c:	00054783          	lbu	a5,0(a0)
 470:	cf91                	beqz	a5,48c <strlen+0x26>
 472:	0505                	addi	a0,a0,1
 474:	87aa                	mv	a5,a0
 476:	86be                	mv	a3,a5
 478:	0785                	addi	a5,a5,1
 47a:	fff7c703          	lbu	a4,-1(a5)
 47e:	ff65                	bnez	a4,476 <strlen+0x10>
 480:	40a6853b          	subw	a0,a3,a0
 484:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 486:	6422                	ld	s0,8(sp)
 488:	0141                	addi	sp,sp,16
 48a:	8082                	ret
  for (n = 0; s[n]; n++)
 48c:	4501                	li	a0,0
 48e:	bfe5                	j	486 <strlen+0x20>

0000000000000490 <memset>:

void *
memset(void *dst, int c, uint n)
{
 490:	1141                	addi	sp,sp,-16
 492:	e422                	sd	s0,8(sp)
 494:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 496:	ca19                	beqz	a2,4ac <memset+0x1c>
 498:	87aa                	mv	a5,a0
 49a:	1602                	slli	a2,a2,0x20
 49c:	9201                	srli	a2,a2,0x20
 49e:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 4a2:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 4a6:	0785                	addi	a5,a5,1
 4a8:	fee79de3          	bne	a5,a4,4a2 <memset+0x12>
  }
  return dst;
}
 4ac:	6422                	ld	s0,8(sp)
 4ae:	0141                	addi	sp,sp,16
 4b0:	8082                	ret

00000000000004b2 <strchr>:

char *
strchr(const char *s, char c)
{
 4b2:	1141                	addi	sp,sp,-16
 4b4:	e422                	sd	s0,8(sp)
 4b6:	0800                	addi	s0,sp,16
  for (; *s; s++)
 4b8:	00054783          	lbu	a5,0(a0)
 4bc:	cb99                	beqz	a5,4d2 <strchr+0x20>
    if (*s == c)
 4be:	00f58763          	beq	a1,a5,4cc <strchr+0x1a>
  for (; *s; s++)
 4c2:	0505                	addi	a0,a0,1
 4c4:	00054783          	lbu	a5,0(a0)
 4c8:	fbfd                	bnez	a5,4be <strchr+0xc>
      return (char *)s;
  return 0;
 4ca:	4501                	li	a0,0
}
 4cc:	6422                	ld	s0,8(sp)
 4ce:	0141                	addi	sp,sp,16
 4d0:	8082                	ret
  return 0;
 4d2:	4501                	li	a0,0
 4d4:	bfe5                	j	4cc <strchr+0x1a>

00000000000004d6 <gets>:

char *
gets(char *buf, int max)
{
 4d6:	711d                	addi	sp,sp,-96
 4d8:	ec86                	sd	ra,88(sp)
 4da:	e8a2                	sd	s0,80(sp)
 4dc:	e4a6                	sd	s1,72(sp)
 4de:	e0ca                	sd	s2,64(sp)
 4e0:	fc4e                	sd	s3,56(sp)
 4e2:	f852                	sd	s4,48(sp)
 4e4:	f456                	sd	s5,40(sp)
 4e6:	f05a                	sd	s6,32(sp)
 4e8:	ec5e                	sd	s7,24(sp)
 4ea:	1080                	addi	s0,sp,96
 4ec:	8baa                	mv	s7,a0
 4ee:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 4f0:	892a                	mv	s2,a0
 4f2:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 4f4:	4aa9                	li	s5,10
 4f6:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 4f8:	89a6                	mv	s3,s1
 4fa:	2485                	addiw	s1,s1,1
 4fc:	0344d663          	bge	s1,s4,528 <gets+0x52>
    cc = read(0, &c, 1);
 500:	4605                	li	a2,1
 502:	faf40593          	addi	a1,s0,-81
 506:	4501                	li	a0,0
 508:	1b2000ef          	jal	6ba <read>
    if (cc < 1)
 50c:	00a05e63          	blez	a0,528 <gets+0x52>
    buf[i++] = c;
 510:	faf44783          	lbu	a5,-81(s0)
 514:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 518:	01578763          	beq	a5,s5,526 <gets+0x50>
 51c:	0905                	addi	s2,s2,1
 51e:	fd679de3          	bne	a5,s6,4f8 <gets+0x22>
    buf[i++] = c;
 522:	89a6                	mv	s3,s1
 524:	a011                	j	528 <gets+0x52>
 526:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 528:	99de                	add	s3,s3,s7
 52a:	00098023          	sb	zero,0(s3)
  return buf;
}
 52e:	855e                	mv	a0,s7
 530:	60e6                	ld	ra,88(sp)
 532:	6446                	ld	s0,80(sp)
 534:	64a6                	ld	s1,72(sp)
 536:	6906                	ld	s2,64(sp)
 538:	79e2                	ld	s3,56(sp)
 53a:	7a42                	ld	s4,48(sp)
 53c:	7aa2                	ld	s5,40(sp)
 53e:	7b02                	ld	s6,32(sp)
 540:	6be2                	ld	s7,24(sp)
 542:	6125                	addi	sp,sp,96
 544:	8082                	ret

0000000000000546 <stat>:

int
stat(const char *n, struct stat *st)
{
 546:	1101                	addi	sp,sp,-32
 548:	ec06                	sd	ra,24(sp)
 54a:	e822                	sd	s0,16(sp)
 54c:	e04a                	sd	s2,0(sp)
 54e:	1000                	addi	s0,sp,32
 550:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 552:	4581                	li	a1,0
 554:	18e000ef          	jal	6e2 <open>
  if (fd < 0)
 558:	02054263          	bltz	a0,57c <stat+0x36>
 55c:	e426                	sd	s1,8(sp)
 55e:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 560:	85ca                	mv	a1,s2
 562:	198000ef          	jal	6fa <fstat>
 566:	892a                	mv	s2,a0
  close(fd);
 568:	8526                	mv	a0,s1
 56a:	160000ef          	jal	6ca <close>
  return r;
 56e:	64a2                	ld	s1,8(sp)
}
 570:	854a                	mv	a0,s2
 572:	60e2                	ld	ra,24(sp)
 574:	6442                	ld	s0,16(sp)
 576:	6902                	ld	s2,0(sp)
 578:	6105                	addi	sp,sp,32
 57a:	8082                	ret
    return -1;
 57c:	597d                	li	s2,-1
 57e:	bfcd                	j	570 <stat+0x2a>

0000000000000580 <atoi>:

int
atoi(const char *s)
{
 580:	1141                	addi	sp,sp,-16
 582:	e422                	sd	s0,8(sp)
 584:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 586:	00054683          	lbu	a3,0(a0)
 58a:	fd06879b          	addiw	a5,a3,-48
 58e:	0ff7f793          	zext.b	a5,a5
 592:	4625                	li	a2,9
 594:	02f66863          	bltu	a2,a5,5c4 <atoi+0x44>
 598:	872a                	mv	a4,a0
  n = 0;
 59a:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 59c:	0705                	addi	a4,a4,1
 59e:	0025179b          	slliw	a5,a0,0x2
 5a2:	9fa9                	addw	a5,a5,a0
 5a4:	0017979b          	slliw	a5,a5,0x1
 5a8:	9fb5                	addw	a5,a5,a3
 5aa:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 5ae:	00074683          	lbu	a3,0(a4)
 5b2:	fd06879b          	addiw	a5,a3,-48
 5b6:	0ff7f793          	zext.b	a5,a5
 5ba:	fef671e3          	bgeu	a2,a5,59c <atoi+0x1c>
  return n;
}
 5be:	6422                	ld	s0,8(sp)
 5c0:	0141                	addi	sp,sp,16
 5c2:	8082                	ret
  n = 0;
 5c4:	4501                	li	a0,0
 5c6:	bfe5                	j	5be <atoi+0x3e>

00000000000005c8 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 5c8:	1141                	addi	sp,sp,-16
 5ca:	e422                	sd	s0,8(sp)
 5cc:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 5ce:	02b57463          	bgeu	a0,a1,5f6 <memmove+0x2e>
    while (n-- > 0)
 5d2:	00c05f63          	blez	a2,5f0 <memmove+0x28>
 5d6:	1602                	slli	a2,a2,0x20
 5d8:	9201                	srli	a2,a2,0x20
 5da:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 5de:	872a                	mv	a4,a0
      *dst++ = *src++;
 5e0:	0585                	addi	a1,a1,1
 5e2:	0705                	addi	a4,a4,1
 5e4:	fff5c683          	lbu	a3,-1(a1)
 5e8:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 5ec:	fef71ae3          	bne	a4,a5,5e0 <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 5f0:	6422                	ld	s0,8(sp)
 5f2:	0141                	addi	sp,sp,16
 5f4:	8082                	ret
    dst += n;
 5f6:	00c50733          	add	a4,a0,a2
    src += n;
 5fa:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 5fc:	fec05ae3          	blez	a2,5f0 <memmove+0x28>
 600:	fff6079b          	addiw	a5,a2,-1
 604:	1782                	slli	a5,a5,0x20
 606:	9381                	srli	a5,a5,0x20
 608:	fff7c793          	not	a5,a5
 60c:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 60e:	15fd                	addi	a1,a1,-1
 610:	177d                	addi	a4,a4,-1
 612:	0005c683          	lbu	a3,0(a1)
 616:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 61a:	fee79ae3          	bne	a5,a4,60e <memmove+0x46>
 61e:	bfc9                	j	5f0 <memmove+0x28>

0000000000000620 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 620:	1141                	addi	sp,sp,-16
 622:	e422                	sd	s0,8(sp)
 624:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 626:	ca05                	beqz	a2,656 <memcmp+0x36>
 628:	fff6069b          	addiw	a3,a2,-1
 62c:	1682                	slli	a3,a3,0x20
 62e:	9281                	srli	a3,a3,0x20
 630:	0685                	addi	a3,a3,1
 632:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 634:	00054783          	lbu	a5,0(a0)
 638:	0005c703          	lbu	a4,0(a1)
 63c:	00e79863          	bne	a5,a4,64c <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 640:	0505                	addi	a0,a0,1
    p2++;
 642:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 644:	fed518e3          	bne	a0,a3,634 <memcmp+0x14>
  }
  return 0;
 648:	4501                	li	a0,0
 64a:	a019                	j	650 <memcmp+0x30>
      return *p1 - *p2;
 64c:	40e7853b          	subw	a0,a5,a4
}
 650:	6422                	ld	s0,8(sp)
 652:	0141                	addi	sp,sp,16
 654:	8082                	ret
  return 0;
 656:	4501                	li	a0,0
 658:	bfe5                	j	650 <memcmp+0x30>

000000000000065a <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 65a:	1141                	addi	sp,sp,-16
 65c:	e406                	sd	ra,8(sp)
 65e:	e022                	sd	s0,0(sp)
 660:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 662:	f67ff0ef          	jal	5c8 <memmove>
}
 666:	60a2                	ld	ra,8(sp)
 668:	6402                	ld	s0,0(sp)
 66a:	0141                	addi	sp,sp,16
 66c:	8082                	ret

000000000000066e <sbrk>:

char *
sbrk(int n)
{
 66e:	1141                	addi	sp,sp,-16
 670:	e406                	sd	ra,8(sp)
 672:	e022                	sd	s0,0(sp)
 674:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 676:	4585                	li	a1,1
 678:	0b2000ef          	jal	72a <sys_sbrk>
}
 67c:	60a2                	ld	ra,8(sp)
 67e:	6402                	ld	s0,0(sp)
 680:	0141                	addi	sp,sp,16
 682:	8082                	ret

0000000000000684 <sbrklazy>:

char *
sbrklazy(int n)
{
 684:	1141                	addi	sp,sp,-16
 686:	e406                	sd	ra,8(sp)
 688:	e022                	sd	s0,0(sp)
 68a:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 68c:	4589                	li	a1,2
 68e:	09c000ef          	jal	72a <sys_sbrk>
}
 692:	60a2                	ld	ra,8(sp)
 694:	6402                	ld	s0,0(sp)
 696:	0141                	addi	sp,sp,16
 698:	8082                	ret

000000000000069a <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 69a:	4885                	li	a7,1
 ecall
 69c:	00000073          	ecall
 ret
 6a0:	8082                	ret

00000000000006a2 <exit>:
.global exit
exit:
 li a7, SYS_exit
 6a2:	4889                	li	a7,2
 ecall
 6a4:	00000073          	ecall
 ret
 6a8:	8082                	ret

00000000000006aa <wait>:
.global wait
wait:
 li a7, SYS_wait
 6aa:	488d                	li	a7,3
 ecall
 6ac:	00000073          	ecall
 ret
 6b0:	8082                	ret

00000000000006b2 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 6b2:	4891                	li	a7,4
 ecall
 6b4:	00000073          	ecall
 ret
 6b8:	8082                	ret

00000000000006ba <read>:
.global read
read:
 li a7, SYS_read
 6ba:	4895                	li	a7,5
 ecall
 6bc:	00000073          	ecall
 ret
 6c0:	8082                	ret

00000000000006c2 <write>:
.global write
write:
 li a7, SYS_write
 6c2:	48c1                	li	a7,16
 ecall
 6c4:	00000073          	ecall
 ret
 6c8:	8082                	ret

00000000000006ca <close>:
.global close
close:
 li a7, SYS_close
 6ca:	48d5                	li	a7,21
 ecall
 6cc:	00000073          	ecall
 ret
 6d0:	8082                	ret

00000000000006d2 <kill>:
.global kill
kill:
 li a7, SYS_kill
 6d2:	4899                	li	a7,6
 ecall
 6d4:	00000073          	ecall
 ret
 6d8:	8082                	ret

00000000000006da <exec>:
.global exec
exec:
 li a7, SYS_exec
 6da:	489d                	li	a7,7
 ecall
 6dc:	00000073          	ecall
 ret
 6e0:	8082                	ret

00000000000006e2 <open>:
.global open
open:
 li a7, SYS_open
 6e2:	48bd                	li	a7,15
 ecall
 6e4:	00000073          	ecall
 ret
 6e8:	8082                	ret

00000000000006ea <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 6ea:	48c5                	li	a7,17
 ecall
 6ec:	00000073          	ecall
 ret
 6f0:	8082                	ret

00000000000006f2 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 6f2:	48c9                	li	a7,18
 ecall
 6f4:	00000073          	ecall
 ret
 6f8:	8082                	ret

00000000000006fa <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 6fa:	48a1                	li	a7,8
 ecall
 6fc:	00000073          	ecall
 ret
 700:	8082                	ret

0000000000000702 <link>:
.global link
link:
 li a7, SYS_link
 702:	48cd                	li	a7,19
 ecall
 704:	00000073          	ecall
 ret
 708:	8082                	ret

000000000000070a <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 70a:	48d1                	li	a7,20
 ecall
 70c:	00000073          	ecall
 ret
 710:	8082                	ret

0000000000000712 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 712:	48a5                	li	a7,9
 ecall
 714:	00000073          	ecall
 ret
 718:	8082                	ret

000000000000071a <dup>:
.global dup
dup:
 li a7, SYS_dup
 71a:	48a9                	li	a7,10
 ecall
 71c:	00000073          	ecall
 ret
 720:	8082                	ret

0000000000000722 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 722:	48ad                	li	a7,11
 ecall
 724:	00000073          	ecall
 ret
 728:	8082                	ret

000000000000072a <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 72a:	48b1                	li	a7,12
 ecall
 72c:	00000073          	ecall
 ret
 730:	8082                	ret

0000000000000732 <pause>:
.global pause
pause:
 li a7, SYS_pause
 732:	48b5                	li	a7,13
 ecall
 734:	00000073          	ecall
 ret
 738:	8082                	ret

000000000000073a <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 73a:	48b9                	li	a7,14
 ecall
 73c:	00000073          	ecall
 ret
 740:	8082                	ret

0000000000000742 <sync>:
.global sync
sync:
 li a7, SYS_sync
 742:	48d9                	li	a7,22
 ecall
 744:	00000073          	ecall
 ret
 748:	8082                	ret

000000000000074a <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 74a:	48e5                	li	a7,25
 ecall
 74c:	00000073          	ecall
 ret
 750:	8082                	ret

0000000000000752 <trace>:
.global trace
trace:
 li a7, SYS_trace
 752:	48f1                	li	a7,28
 ecall
 754:	00000073          	ecall
 ret
 758:	8082                	ret

000000000000075a <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 75a:	48e9                	li	a7,26
 ecall
 75c:	00000073          	ecall
 ret
 760:	8082                	ret

0000000000000762 <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 762:	48ed                	li	a7,27
 ecall
 764:	00000073          	ecall
 ret
 768:	8082                	ret

000000000000076a <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 76a:	48dd                	li	a7,23
 ecall
 76c:	00000073          	ecall
 ret
 770:	8082                	ret

0000000000000772 <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 772:	48e1                	li	a7,24
 ecall
 774:	00000073          	ecall
 ret
 778:	8082                	ret

000000000000077a <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 77a:	1101                	addi	sp,sp,-32
 77c:	ec06                	sd	ra,24(sp)
 77e:	e822                	sd	s0,16(sp)
 780:	1000                	addi	s0,sp,32
 782:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 786:	4605                	li	a2,1
 788:	fef40593          	addi	a1,s0,-17
 78c:	f37ff0ef          	jal	6c2 <write>
}
 790:	60e2                	ld	ra,24(sp)
 792:	6442                	ld	s0,16(sp)
 794:	6105                	addi	sp,sp,32
 796:	8082                	ret

0000000000000798 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 798:	715d                	addi	sp,sp,-80
 79a:	e486                	sd	ra,72(sp)
 79c:	e0a2                	sd	s0,64(sp)
 79e:	f84a                	sd	s2,48(sp)
 7a0:	0880                	addi	s0,sp,80
 7a2:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 7a4:	c299                	beqz	a3,7aa <printint+0x12>
 7a6:	0805c363          	bltz	a1,82c <printint+0x94>
  neg = 0;
 7aa:	4881                	li	a7,0
 7ac:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 7b0:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 7b2:	00000517          	auipc	a0,0x0
 7b6:	51e50513          	addi	a0,a0,1310 # cd0 <digits>
 7ba:	883e                	mv	a6,a5
 7bc:	2785                	addiw	a5,a5,1
 7be:	02c5f733          	remu	a4,a1,a2
 7c2:	972a                	add	a4,a4,a0
 7c4:	00074703          	lbu	a4,0(a4)
 7c8:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 7cc:	872e                	mv	a4,a1
 7ce:	02c5d5b3          	divu	a1,a1,a2
 7d2:	0685                	addi	a3,a3,1
 7d4:	fec773e3          	bgeu	a4,a2,7ba <printint+0x22>
  if (neg)
 7d8:	00088b63          	beqz	a7,7ee <printint+0x56>
    buf[i++] = '-';
 7dc:	fd078793          	addi	a5,a5,-48
 7e0:	97a2                	add	a5,a5,s0
 7e2:	02d00713          	li	a4,45
 7e6:	fee78423          	sb	a4,-24(a5)
 7ea:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 7ee:	02f05a63          	blez	a5,822 <printint+0x8a>
 7f2:	fc26                	sd	s1,56(sp)
 7f4:	f44e                	sd	s3,40(sp)
 7f6:	fb840713          	addi	a4,s0,-72
 7fa:	00f704b3          	add	s1,a4,a5
 7fe:	fff70993          	addi	s3,a4,-1
 802:	99be                	add	s3,s3,a5
 804:	37fd                	addiw	a5,a5,-1
 806:	1782                	slli	a5,a5,0x20
 808:	9381                	srli	a5,a5,0x20
 80a:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 80e:	fff4c583          	lbu	a1,-1(s1)
 812:	854a                	mv	a0,s2
 814:	f67ff0ef          	jal	77a <putc>
  while (--i >= 0)
 818:	14fd                	addi	s1,s1,-1
 81a:	ff349ae3          	bne	s1,s3,80e <printint+0x76>
 81e:	74e2                	ld	s1,56(sp)
 820:	79a2                	ld	s3,40(sp)
}
 822:	60a6                	ld	ra,72(sp)
 824:	6406                	ld	s0,64(sp)
 826:	7942                	ld	s2,48(sp)
 828:	6161                	addi	sp,sp,80
 82a:	8082                	ret
    x = -xx;
 82c:	40b005b3          	neg	a1,a1
    neg = 1;
 830:	4885                	li	a7,1
    x = -xx;
 832:	bfad                	j	7ac <printint+0x14>

0000000000000834 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 834:	711d                	addi	sp,sp,-96
 836:	ec86                	sd	ra,88(sp)
 838:	e8a2                	sd	s0,80(sp)
 83a:	e0ca                	sd	s2,64(sp)
 83c:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 83e:	0005c903          	lbu	s2,0(a1)
 842:	28090663          	beqz	s2,ace <vprintf+0x29a>
 846:	e4a6                	sd	s1,72(sp)
 848:	fc4e                	sd	s3,56(sp)
 84a:	f852                	sd	s4,48(sp)
 84c:	f456                	sd	s5,40(sp)
 84e:	f05a                	sd	s6,32(sp)
 850:	ec5e                	sd	s7,24(sp)
 852:	e862                	sd	s8,16(sp)
 854:	e466                	sd	s9,8(sp)
 856:	8b2a                	mv	s6,a0
 858:	8a2e                	mv	s4,a1
 85a:	8bb2                	mv	s7,a2
  state = 0;
 85c:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 85e:	4481                	li	s1,0
 860:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 862:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 866:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 86a:	06c00c93          	li	s9,108
 86e:	a005                	j	88e <vprintf+0x5a>
        putc(fd, c0);
 870:	85ca                	mv	a1,s2
 872:	855a                	mv	a0,s6
 874:	f07ff0ef          	jal	77a <putc>
 878:	a019                	j	87e <vprintf+0x4a>
    } else if (state == '%') {
 87a:	03598263          	beq	s3,s5,89e <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 87e:	2485                	addiw	s1,s1,1
 880:	8726                	mv	a4,s1
 882:	009a07b3          	add	a5,s4,s1
 886:	0007c903          	lbu	s2,0(a5)
 88a:	22090a63          	beqz	s2,abe <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 88e:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 892:	fe0994e3          	bnez	s3,87a <vprintf+0x46>
      if (c0 == '%') {
 896:	fd579de3          	bne	a5,s5,870 <vprintf+0x3c>
        state = '%';
 89a:	89be                	mv	s3,a5
 89c:	b7cd                	j	87e <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 89e:	00ea06b3          	add	a3,s4,a4
 8a2:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 8a6:	8636                	mv	a2,a3
      if (c1)
 8a8:	c681                	beqz	a3,8b0 <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 8aa:	9752                	add	a4,a4,s4
 8ac:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 8b0:	05878363          	beq	a5,s8,8f6 <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 8b4:	05978d63          	beq	a5,s9,90e <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 8b8:	07500713          	li	a4,117
 8bc:	0ee78763          	beq	a5,a4,9aa <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 8c0:	07800713          	li	a4,120
 8c4:	12e78963          	beq	a5,a4,9f6 <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 8c8:	07000713          	li	a4,112
 8cc:	14e78e63          	beq	a5,a4,a28 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 8d0:	06300713          	li	a4,99
 8d4:	18e78e63          	beq	a5,a4,a70 <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 8d8:	07300713          	li	a4,115
 8dc:	1ae78463          	beq	a5,a4,a84 <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 8e0:	02500713          	li	a4,37
 8e4:	04e79563          	bne	a5,a4,92e <vprintf+0xfa>
        putc(fd, '%');
 8e8:	02500593          	li	a1,37
 8ec:	855a                	mv	a0,s6
 8ee:	e8dff0ef          	jal	77a <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 8f2:	4981                	li	s3,0
 8f4:	b769                	j	87e <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 8f6:	008b8913          	addi	s2,s7,8
 8fa:	4685                	li	a3,1
 8fc:	4629                	li	a2,10
 8fe:	000ba583          	lw	a1,0(s7)
 902:	855a                	mv	a0,s6
 904:	e95ff0ef          	jal	798 <printint>
 908:	8bca                	mv	s7,s2
      state = 0;
 90a:	4981                	li	s3,0
 90c:	bf8d                	j	87e <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 90e:	06400793          	li	a5,100
 912:	02f68963          	beq	a3,a5,944 <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 916:	06c00793          	li	a5,108
 91a:	04f68263          	beq	a3,a5,95e <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 91e:	07500793          	li	a5,117
 922:	0af68063          	beq	a3,a5,9c2 <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 926:	07800793          	li	a5,120
 92a:	0ef68263          	beq	a3,a5,a0e <vprintf+0x1da>
        putc(fd, '%');
 92e:	02500593          	li	a1,37
 932:	855a                	mv	a0,s6
 934:	e47ff0ef          	jal	77a <putc>
        putc(fd, c0);
 938:	85ca                	mv	a1,s2
 93a:	855a                	mv	a0,s6
 93c:	e3fff0ef          	jal	77a <putc>
      state = 0;
 940:	4981                	li	s3,0
 942:	bf35                	j	87e <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 944:	008b8913          	addi	s2,s7,8
 948:	4685                	li	a3,1
 94a:	4629                	li	a2,10
 94c:	000bb583          	ld	a1,0(s7)
 950:	855a                	mv	a0,s6
 952:	e47ff0ef          	jal	798 <printint>
        i += 1;
 956:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 958:	8bca                	mv	s7,s2
      state = 0;
 95a:	4981                	li	s3,0
        i += 1;
 95c:	b70d                	j	87e <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 95e:	06400793          	li	a5,100
 962:	02f60763          	beq	a2,a5,990 <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 966:	07500793          	li	a5,117
 96a:	06f60963          	beq	a2,a5,9dc <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 96e:	07800793          	li	a5,120
 972:	faf61ee3          	bne	a2,a5,92e <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 976:	008b8913          	addi	s2,s7,8
 97a:	4681                	li	a3,0
 97c:	4641                	li	a2,16
 97e:	000bb583          	ld	a1,0(s7)
 982:	855a                	mv	a0,s6
 984:	e15ff0ef          	jal	798 <printint>
        i += 2;
 988:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 98a:	8bca                	mv	s7,s2
      state = 0;
 98c:	4981                	li	s3,0
        i += 2;
 98e:	bdc5                	j	87e <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 990:	008b8913          	addi	s2,s7,8
 994:	4685                	li	a3,1
 996:	4629                	li	a2,10
 998:	000bb583          	ld	a1,0(s7)
 99c:	855a                	mv	a0,s6
 99e:	dfbff0ef          	jal	798 <printint>
        i += 2;
 9a2:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 9a4:	8bca                	mv	s7,s2
      state = 0;
 9a6:	4981                	li	s3,0
        i += 2;
 9a8:	bdd9                	j	87e <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 9aa:	008b8913          	addi	s2,s7,8
 9ae:	4681                	li	a3,0
 9b0:	4629                	li	a2,10
 9b2:	000be583          	lwu	a1,0(s7)
 9b6:	855a                	mv	a0,s6
 9b8:	de1ff0ef          	jal	798 <printint>
 9bc:	8bca                	mv	s7,s2
      state = 0;
 9be:	4981                	li	s3,0
 9c0:	bd7d                	j	87e <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 9c2:	008b8913          	addi	s2,s7,8
 9c6:	4681                	li	a3,0
 9c8:	4629                	li	a2,10
 9ca:	000bb583          	ld	a1,0(s7)
 9ce:	855a                	mv	a0,s6
 9d0:	dc9ff0ef          	jal	798 <printint>
        i += 1;
 9d4:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 9d6:	8bca                	mv	s7,s2
      state = 0;
 9d8:	4981                	li	s3,0
        i += 1;
 9da:	b555                	j	87e <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 9dc:	008b8913          	addi	s2,s7,8
 9e0:	4681                	li	a3,0
 9e2:	4629                	li	a2,10
 9e4:	000bb583          	ld	a1,0(s7)
 9e8:	855a                	mv	a0,s6
 9ea:	dafff0ef          	jal	798 <printint>
        i += 2;
 9ee:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 9f0:	8bca                	mv	s7,s2
      state = 0;
 9f2:	4981                	li	s3,0
        i += 2;
 9f4:	b569                	j	87e <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 9f6:	008b8913          	addi	s2,s7,8
 9fa:	4681                	li	a3,0
 9fc:	4641                	li	a2,16
 9fe:	000be583          	lwu	a1,0(s7)
 a02:	855a                	mv	a0,s6
 a04:	d95ff0ef          	jal	798 <printint>
 a08:	8bca                	mv	s7,s2
      state = 0;
 a0a:	4981                	li	s3,0
 a0c:	bd8d                	j	87e <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 a0e:	008b8913          	addi	s2,s7,8
 a12:	4681                	li	a3,0
 a14:	4641                	li	a2,16
 a16:	000bb583          	ld	a1,0(s7)
 a1a:	855a                	mv	a0,s6
 a1c:	d7dff0ef          	jal	798 <printint>
        i += 1;
 a20:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 a22:	8bca                	mv	s7,s2
      state = 0;
 a24:	4981                	li	s3,0
        i += 1;
 a26:	bda1                	j	87e <vprintf+0x4a>
 a28:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 a2a:	008b8d13          	addi	s10,s7,8
 a2e:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 a32:	03000593          	li	a1,48
 a36:	855a                	mv	a0,s6
 a38:	d43ff0ef          	jal	77a <putc>
  putc(fd, 'x');
 a3c:	07800593          	li	a1,120
 a40:	855a                	mv	a0,s6
 a42:	d39ff0ef          	jal	77a <putc>
 a46:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 a48:	00000b97          	auipc	s7,0x0
 a4c:	288b8b93          	addi	s7,s7,648 # cd0 <digits>
 a50:	03c9d793          	srli	a5,s3,0x3c
 a54:	97de                	add	a5,a5,s7
 a56:	0007c583          	lbu	a1,0(a5)
 a5a:	855a                	mv	a0,s6
 a5c:	d1fff0ef          	jal	77a <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 a60:	0992                	slli	s3,s3,0x4
 a62:	397d                	addiw	s2,s2,-1
 a64:	fe0916e3          	bnez	s2,a50 <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 a68:	8bea                	mv	s7,s10
      state = 0;
 a6a:	4981                	li	s3,0
 a6c:	6d02                	ld	s10,0(sp)
 a6e:	bd01                	j	87e <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 a70:	008b8913          	addi	s2,s7,8
 a74:	000bc583          	lbu	a1,0(s7)
 a78:	855a                	mv	a0,s6
 a7a:	d01ff0ef          	jal	77a <putc>
 a7e:	8bca                	mv	s7,s2
      state = 0;
 a80:	4981                	li	s3,0
 a82:	bbf5                	j	87e <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 a84:	008b8993          	addi	s3,s7,8
 a88:	000bb903          	ld	s2,0(s7)
 a8c:	00090f63          	beqz	s2,aaa <vprintf+0x276>
        for (; *s; s++)
 a90:	00094583          	lbu	a1,0(s2)
 a94:	c195                	beqz	a1,ab8 <vprintf+0x284>
          putc(fd, *s);
 a96:	855a                	mv	a0,s6
 a98:	ce3ff0ef          	jal	77a <putc>
        for (; *s; s++)
 a9c:	0905                	addi	s2,s2,1
 a9e:	00094583          	lbu	a1,0(s2)
 aa2:	f9f5                	bnez	a1,a96 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 aa4:	8bce                	mv	s7,s3
      state = 0;
 aa6:	4981                	li	s3,0
 aa8:	bbd9                	j	87e <vprintf+0x4a>
          s = "(null)";
 aaa:	00000917          	auipc	s2,0x0
 aae:	21e90913          	addi	s2,s2,542 # cc8 <malloc+0x112>
        for (; *s; s++)
 ab2:	02800593          	li	a1,40
 ab6:	b7c5                	j	a96 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 ab8:	8bce                	mv	s7,s3
      state = 0;
 aba:	4981                	li	s3,0
 abc:	b3c9                	j	87e <vprintf+0x4a>
 abe:	64a6                	ld	s1,72(sp)
 ac0:	79e2                	ld	s3,56(sp)
 ac2:	7a42                	ld	s4,48(sp)
 ac4:	7aa2                	ld	s5,40(sp)
 ac6:	7b02                	ld	s6,32(sp)
 ac8:	6be2                	ld	s7,24(sp)
 aca:	6c42                	ld	s8,16(sp)
 acc:	6ca2                	ld	s9,8(sp)
    }
  }
}
 ace:	60e6                	ld	ra,88(sp)
 ad0:	6446                	ld	s0,80(sp)
 ad2:	6906                	ld	s2,64(sp)
 ad4:	6125                	addi	sp,sp,96
 ad6:	8082                	ret

0000000000000ad8 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 ad8:	715d                	addi	sp,sp,-80
 ada:	ec06                	sd	ra,24(sp)
 adc:	e822                	sd	s0,16(sp)
 ade:	1000                	addi	s0,sp,32
 ae0:	e010                	sd	a2,0(s0)
 ae2:	e414                	sd	a3,8(s0)
 ae4:	e818                	sd	a4,16(s0)
 ae6:	ec1c                	sd	a5,24(s0)
 ae8:	03043023          	sd	a6,32(s0)
 aec:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 af0:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 af4:	8622                	mv	a2,s0
 af6:	d3fff0ef          	jal	834 <vprintf>
}
 afa:	60e2                	ld	ra,24(sp)
 afc:	6442                	ld	s0,16(sp)
 afe:	6161                	addi	sp,sp,80
 b00:	8082                	ret

0000000000000b02 <printf>:

void
printf(const char *fmt, ...)
{
 b02:	711d                	addi	sp,sp,-96
 b04:	ec06                	sd	ra,24(sp)
 b06:	e822                	sd	s0,16(sp)
 b08:	1000                	addi	s0,sp,32
 b0a:	e40c                	sd	a1,8(s0)
 b0c:	e810                	sd	a2,16(s0)
 b0e:	ec14                	sd	a3,24(s0)
 b10:	f018                	sd	a4,32(s0)
 b12:	f41c                	sd	a5,40(s0)
 b14:	03043823          	sd	a6,48(s0)
 b18:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 b1c:	00840613          	addi	a2,s0,8
 b20:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 b24:	85aa                	mv	a1,a0
 b26:	4505                	li	a0,1
 b28:	d0dff0ef          	jal	834 <vprintf>
}
 b2c:	60e2                	ld	ra,24(sp)
 b2e:	6442                	ld	s0,16(sp)
 b30:	6125                	addi	sp,sp,96
 b32:	8082                	ret

0000000000000b34 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 b34:	1141                	addi	sp,sp,-16
 b36:	e422                	sd	s0,8(sp)
 b38:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 b3a:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b3e:	00001797          	auipc	a5,0x1
 b42:	4ca7b783          	ld	a5,1226(a5) # 2008 <freep>
 b46:	a02d                	j	b70 <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 b48:	4618                	lw	a4,8(a2)
 b4a:	9f2d                	addw	a4,a4,a1
 b4c:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 b50:	6398                	ld	a4,0(a5)
 b52:	6310                	ld	a2,0(a4)
 b54:	a83d                	j	b92 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 b56:	ff852703          	lw	a4,-8(a0)
 b5a:	9f31                	addw	a4,a4,a2
 b5c:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 b5e:	ff053683          	ld	a3,-16(a0)
 b62:	a091                	j	ba6 <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b64:	6398                	ld	a4,0(a5)
 b66:	00e7e463          	bltu	a5,a4,b6e <free+0x3a>
 b6a:	00e6ea63          	bltu	a3,a4,b7e <free+0x4a>
{
 b6e:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b70:	fed7fae3          	bgeu	a5,a3,b64 <free+0x30>
 b74:	6398                	ld	a4,0(a5)
 b76:	00e6e463          	bltu	a3,a4,b7e <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b7a:	fee7eae3          	bltu	a5,a4,b6e <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 b7e:	ff852583          	lw	a1,-8(a0)
 b82:	6390                	ld	a2,0(a5)
 b84:	02059813          	slli	a6,a1,0x20
 b88:	01c85713          	srli	a4,a6,0x1c
 b8c:	9736                	add	a4,a4,a3
 b8e:	fae60de3          	beq	a2,a4,b48 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 b92:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 b96:	4790                	lw	a2,8(a5)
 b98:	02061593          	slli	a1,a2,0x20
 b9c:	01c5d713          	srli	a4,a1,0x1c
 ba0:	973e                	add	a4,a4,a5
 ba2:	fae68ae3          	beq	a3,a4,b56 <free+0x22>
    p->s.ptr = bp->s.ptr;
 ba6:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 ba8:	00001717          	auipc	a4,0x1
 bac:	46f73023          	sd	a5,1120(a4) # 2008 <freep>
}
 bb0:	6422                	ld	s0,8(sp)
 bb2:	0141                	addi	sp,sp,16
 bb4:	8082                	ret

0000000000000bb6 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 bb6:	7139                	addi	sp,sp,-64
 bb8:	fc06                	sd	ra,56(sp)
 bba:	f822                	sd	s0,48(sp)
 bbc:	f426                	sd	s1,40(sp)
 bbe:	ec4e                	sd	s3,24(sp)
 bc0:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 bc2:	02051493          	slli	s1,a0,0x20
 bc6:	9081                	srli	s1,s1,0x20
 bc8:	04bd                	addi	s1,s1,15
 bca:	8091                	srli	s1,s1,0x4
 bcc:	0014899b          	addiw	s3,s1,1
 bd0:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 bd2:	00001517          	auipc	a0,0x1
 bd6:	43653503          	ld	a0,1078(a0) # 2008 <freep>
 bda:	c915                	beqz	a0,c0e <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 bdc:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 bde:	4798                	lw	a4,8(a5)
 be0:	08977a63          	bgeu	a4,s1,c74 <malloc+0xbe>
 be4:	f04a                	sd	s2,32(sp)
 be6:	e852                	sd	s4,16(sp)
 be8:	e456                	sd	s5,8(sp)
 bea:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 bec:	8a4e                	mv	s4,s3
 bee:	0009871b          	sext.w	a4,s3
 bf2:	6685                	lui	a3,0x1
 bf4:	00d77363          	bgeu	a4,a3,bfa <malloc+0x44>
 bf8:	6a05                	lui	s4,0x1
 bfa:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 bfe:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 c02:	00001917          	auipc	s2,0x1
 c06:	40690913          	addi	s2,s2,1030 # 2008 <freep>
  if (p == SBRK_ERROR)
 c0a:	5afd                	li	s5,-1
 c0c:	a081                	j	c4c <malloc+0x96>
 c0e:	f04a                	sd	s2,32(sp)
 c10:	e852                	sd	s4,16(sp)
 c12:	e456                	sd	s5,8(sp)
 c14:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 c16:	00012797          	auipc	a5,0x12
 c1a:	83a78793          	addi	a5,a5,-1990 # 12450 <base>
 c1e:	00001717          	auipc	a4,0x1
 c22:	3ef73523          	sd	a5,1002(a4) # 2008 <freep>
 c26:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 c28:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 c2c:	b7c1                	j	bec <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 c2e:	6398                	ld	a4,0(a5)
 c30:	e118                	sd	a4,0(a0)
 c32:	a8a9                	j	c8c <malloc+0xd6>
  hp->s.size = nu;
 c34:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 c38:	0541                	addi	a0,a0,16
 c3a:	efbff0ef          	jal	b34 <free>
  return freep;
 c3e:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 c42:	c12d                	beqz	a0,ca4 <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 c44:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 c46:	4798                	lw	a4,8(a5)
 c48:	02977263          	bgeu	a4,s1,c6c <malloc+0xb6>
    if (p == freep)
 c4c:	00093703          	ld	a4,0(s2)
 c50:	853e                	mv	a0,a5
 c52:	fef719e3          	bne	a4,a5,c44 <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 c56:	8552                	mv	a0,s4
 c58:	a17ff0ef          	jal	66e <sbrk>
  if (p == SBRK_ERROR)
 c5c:	fd551ce3          	bne	a0,s5,c34 <malloc+0x7e>
        return 0;
 c60:	4501                	li	a0,0
 c62:	7902                	ld	s2,32(sp)
 c64:	6a42                	ld	s4,16(sp)
 c66:	6aa2                	ld	s5,8(sp)
 c68:	6b02                	ld	s6,0(sp)
 c6a:	a03d                	j	c98 <malloc+0xe2>
 c6c:	7902                	ld	s2,32(sp)
 c6e:	6a42                	ld	s4,16(sp)
 c70:	6aa2                	ld	s5,8(sp)
 c72:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 c74:	fae48de3          	beq	s1,a4,c2e <malloc+0x78>
        p->s.size -= nunits;
 c78:	4137073b          	subw	a4,a4,s3
 c7c:	c798                	sw	a4,8(a5)
        p += p->s.size;
 c7e:	02071693          	slli	a3,a4,0x20
 c82:	01c6d713          	srli	a4,a3,0x1c
 c86:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 c88:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 c8c:	00001717          	auipc	a4,0x1
 c90:	36a73e23          	sd	a0,892(a4) # 2008 <freep>
      return (void *)(p + 1);
 c94:	01078513          	addi	a0,a5,16
  }
}
 c98:	70e2                	ld	ra,56(sp)
 c9a:	7442                	ld	s0,48(sp)
 c9c:	74a2                	ld	s1,40(sp)
 c9e:	69e2                	ld	s3,24(sp)
 ca0:	6121                	addi	sp,sp,64
 ca2:	8082                	ret
 ca4:	7902                	ld	s2,32(sp)
 ca6:	6a42                	ld	s4,16(sp)
 ca8:	6aa2                	ld	s5,8(sp)
 caa:	6b02                	ld	s6,0(sp)
 cac:	b7f5                	j	c98 <malloc+0xe2>
