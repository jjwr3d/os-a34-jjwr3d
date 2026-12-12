
user/_pgtbl:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <print_vmstat>:
#include "user/user.h"
#include "kernel/vmstat.h"

void
print_vmstat(char *label)
{
   0:	715d                	addi	sp,sp,-80
   2:	e486                	sd	ra,72(sp)
   4:	e0a2                	sd	s0,64(sp)
   6:	fc26                	sd	s1,56(sp)
   8:	0880                	addi	s0,sp,80
   a:	84aa                	mv	s1,a0
  struct vmstat st;
  if (vmstat(&st) < 0) {
   c:	fb840513          	addi	a0,s0,-72
  10:	778000ef          	jal	788 <vmstat>
  14:	02054863          	bltz	a0,44 <print_vmstat+0x44>
    printf("FAIL: vmstat failed\n");
    exit(1);
  }
  printf("[%s] sz=%lu resident=%lu lazy=%lu ptpages=%lu freepages=%lu\n",
  18:	fd843803          	ld	a6,-40(s0)
  1c:	fd043783          	ld	a5,-48(s0)
  20:	fc843703          	ld	a4,-56(s0)
  24:	fc043683          	ld	a3,-64(s0)
  28:	fb843603          	ld	a2,-72(s0)
  2c:	85a6                	mv	a1,s1
  2e:	00001517          	auipc	a0,0x1
  32:	cba50513          	addi	a0,a0,-838 # ce8 <malloc+0x11c>
  36:	2e3000ef          	jal	b18 <printf>
         label, st.sz, st.resident, st.lazy, st.ptpages, st.freepages);
}
  3a:	60a6                	ld	ra,72(sp)
  3c:	6406                	ld	s0,64(sp)
  3e:	74e2                	ld	s1,56(sp)
  40:	6161                	addi	sp,sp,80
  42:	8082                	ret
    printf("FAIL: vmstat failed\n");
  44:	00001517          	auipc	a0,0x1
  48:	c8c50513          	addi	a0,a0,-884 # cd0 <malloc+0x104>
  4c:	2cd000ef          	jal	b18 <printf>
    exit(1);
  50:	4505                	li	a0,1
  52:	666000ef          	jal	6b8 <exit>

0000000000000056 <main>:

int
main(int argc, char *argv[])
{
  56:	1101                	addi	sp,sp,-32
  58:	ec06                	sd	ra,24(sp)
  5a:	e822                	sd	s0,16(sp)
  5c:	e426                	sd	s1,8(sp)
  5e:	1000                	addi	s0,sp,32
  printf("=== Page Table Dump ===\n");
  60:	00001517          	auipc	a0,0x1
  64:	cc850513          	addi	a0,a0,-824 # d28 <malloc+0x15c>
  68:	2b1000ef          	jal	b18 <printf>
  vmprint();
  6c:	714000ef          	jal	780 <vmprint>

  printf("\n=== vmstat Lazy Allocation Test ===\n");
  70:	00001517          	auipc	a0,0x1
  74:	cd850513          	addi	a0,a0,-808 # d48 <malloc+0x17c>
  78:	2a1000ef          	jal	b18 <printf>
  print_vmstat("initial");
  7c:	00001517          	auipc	a0,0x1
  80:	cf450513          	addi	a0,a0,-780 # d70 <malloc+0x1a4>
  84:	f7dff0ef          	jal	0 <print_vmstat>

  // Allocate 3 pages lazily (sbrk raises p->sz without mapping pages yet)
  char *p = sbrk(3 * 4096);
  88:	650d                	lui	a0,0x3
  8a:	5fa000ef          	jal	684 <sbrk>
  8e:	84aa                	mv	s1,a0
  print_vmstat("after sbrk(3 pages)");
  90:	00001517          	auipc	a0,0x1
  94:	ce850513          	addi	a0,a0,-792 # d78 <malloc+0x1ac>
  98:	f69ff0ef          	jal	0 <print_vmstat>

  // Touch the first lazy page to trigger a page fault and map it
  p[0] = 'A';
  9c:	04100793          	li	a5,65
  a0:	00f48023          	sb	a5,0(s1)
  print_vmstat("after touching page 0");
  a4:	00001517          	auipc	a0,0x1
  a8:	cec50513          	addi	a0,a0,-788 # d90 <malloc+0x1c4>
  ac:	f55ff0ef          	jal	0 <print_vmstat>

  exit(0);
  b0:	4501                	li	a0,0
  b2:	606000ef          	jal	6b8 <exit>

00000000000000b6 <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
  b6:	1141                	addi	sp,sp,-16
  b8:	e422                	sd	s0,8(sp)
  ba:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
  bc:	00004797          	auipc	a5,0x4
  c0:	fc07ae23          	sw	zero,-36(a5) # 4098 <threads+0x2088>
  c4:	00006797          	auipc	a5,0x6
  c8:	0407ae23          	sw	zero,92(a5) # 6120 <threads+0x4110>
  cc:	00008797          	auipc	a5,0x8
  d0:	0c07ae23          	sw	zero,220(a5) # 81a8 <threads+0x6198>
  d4:	0000a797          	auipc	a5,0xa
  d8:	1407ae23          	sw	zero,348(a5) # a230 <threads+0x8220>
  dc:	0000c797          	auipc	a5,0xc
  e0:	1c07ae23          	sw	zero,476(a5) # c2b8 <threads+0xa2a8>
  e4:	0000e797          	auipc	a5,0xe
  e8:	2407ae23          	sw	zero,604(a5) # e340 <threads+0xc330>
  ec:	00010797          	auipc	a5,0x10
  f0:	2c07ae23          	sw	zero,732(a5) # 103c8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
  f4:	4785                	li	a5,1
  f6:	00002717          	auipc	a4,0x2
  fa:	f0f72d23          	sw	a5,-230(a4) # 2010 <threads>
  current_tid = 0;
  fe:	00002797          	auipc	a5,0x2
 102:	f007a123          	sw	zero,-254(a5) # 2000 <current_tid>
}
 106:	6422                	ld	s0,8(sp)
 108:	0141                	addi	sp,sp,16
 10a:	8082                	ret

000000000000010c <thread_self>:

int
thread_self(void)
{
 10c:	1141                	addi	sp,sp,-16
 10e:	e422                	sd	s0,8(sp)
 110:	0800                	addi	s0,sp,16
  return current_tid;
}
 112:	00002517          	auipc	a0,0x2
 116:	eee52503          	lw	a0,-274(a0) # 2000 <current_tid>
 11a:	6422                	ld	s0,8(sp)
 11c:	0141                	addi	sp,sp,16
 11e:	8082                	ret

0000000000000120 <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
 120:	7139                	addi	sp,sp,-64
 122:	fc06                	sd	ra,56(sp)
 124:	f822                	sd	s0,48(sp)
 126:	f426                	sd	s1,40(sp)
 128:	f04a                	sd	s2,32(sp)
 12a:	ec4e                	sd	s3,24(sp)
 12c:	e852                	sd	s4,16(sp)
 12e:	e456                	sd	s5,8(sp)
 130:	e05a                	sd	s6,0(sp)
 132:	0080                	addi	s0,sp,64
 134:	8aaa                	mv	s5,a0
 136:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
 138:	00004797          	auipc	a5,0x4
 13c:	f6078793          	addi	a5,a5,-160 # 4098 <threads+0x2088>
 140:	4485                	li	s1,1
 142:	6689                	lui	a3,0x2
 144:	08868693          	addi	a3,a3,136 # 2088 <threads+0x78>
 148:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
 14a:	4398                	lw	a4,0(a5)
 14c:	c719                	beqz	a4,15a <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
 14e:	2485                	addiw	s1,s1,1
 150:	97b6                	add	a5,a5,a3
 152:	fec49ce3          	bne	s1,a2,14a <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 156:	54fd                	li	s1,-1
 158:	a0b9                	j	1a6 <thread_create+0x86>
  if (tid < 0) {
 15a:	0604c163          	bltz	s1,1bc <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 15e:	6989                	lui	s3,0x2
 160:	08898993          	addi	s3,s3,136 # 2088 <threads+0x78>
 164:	03348933          	mul	s2,s1,s3
 168:	00890513          	addi	a0,s2,8
 16c:	00002a17          	auipc	s4,0x2
 170:	ea4a0a13          	addi	s4,s4,-348 # 2010 <threads>
 174:	07000613          	li	a2,112
 178:	4581                	li	a1,0
 17a:	9552                	add	a0,a0,s4
 17c:	32a000ef          	jal	4a6 <memset>
  t->fn = fn;
 180:	012a07b3          	add	a5,s4,s2
 184:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 188:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 18c:	994e                	add	s2,s2,s3
 18e:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 190:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 194:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 198:	00000717          	auipc	a4,0x0
 19c:	12070713          	addi	a4,a4,288 # 2b8 <thread_entry>
 1a0:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 1a2:	4709                	li	a4,2
 1a4:	c398                	sw	a4,0(a5)

  return tid;
}
 1a6:	8526                	mv	a0,s1
 1a8:	70e2                	ld	ra,56(sp)
 1aa:	7442                	ld	s0,48(sp)
 1ac:	74a2                	ld	s1,40(sp)
 1ae:	7902                	ld	s2,32(sp)
 1b0:	69e2                	ld	s3,24(sp)
 1b2:	6a42                	ld	s4,16(sp)
 1b4:	6aa2                	ld	s5,8(sp)
 1b6:	6b02                	ld	s6,0(sp)
 1b8:	6121                	addi	sp,sp,64
 1ba:	8082                	ret
    return -1;
 1bc:	54fd                	li	s1,-1
 1be:	b7e5                	j	1a6 <thread_create+0x86>

00000000000001c0 <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 1c0:	00002817          	auipc	a6,0x2
 1c4:	e4082803          	lw	a6,-448(a6) # 2000 <current_tid>
 1c8:	0018071b          	addiw	a4,a6,1
 1cc:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 1d0:	00002897          	auipc	a7,0x2
 1d4:	e4088893          	addi	a7,a7,-448 # 2010 <threads>
 1d8:	6609                	lui	a2,0x2
 1da:	08860613          	addi	a2,a2,136 # 2088 <threads+0x78>
 1de:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 1e0:	41f7569b          	sraiw	a3,a4,0x1f
 1e4:	01d6d69b          	srliw	a3,a3,0x1d
 1e8:	00e687bb          	addw	a5,a3,a4
 1ec:	8b9d                	andi	a5,a5,7
 1ee:	9f95                	subw	a5,a5,a3
 1f0:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 1f4:	02c586b3          	mul	a3,a1,a2
 1f8:	96c6                	add	a3,a3,a7
 1fa:	4294                	lw	a3,0(a3)
 1fc:	00a68663          	beq	a3,a0,208 <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 200:	2705                	addiw	a4,a4,1
 202:	fc671fe3          	bne	a4,t1,1e0 <thread_yield+0x20>
 206:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 208:	0605ce63          	bltz	a1,284 <thread_yield+0xc4>
{
 20c:	1141                	addi	sp,sp,-16
 20e:	e406                	sd	ra,8(sp)
 210:	e022                	sd	s0,0(sp)
 212:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 214:	6709                	lui	a4,0x2
 216:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 21a:	02e80733          	mul	a4,a6,a4
 21e:	00002697          	auipc	a3,0x2
 222:	df268693          	addi	a3,a3,-526 # 2010 <threads>
 226:	9736                	add	a4,a4,a3
 228:	4314                	lw	a3,0(a4)
 22a:	4705                	li	a4,1
 22c:	02e68f63          	beq	a3,a4,26a <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 230:	00002517          	auipc	a0,0x2
 234:	de050513          	addi	a0,a0,-544 # 2010 <threads>
 238:	6709                	lui	a4,0x2
 23a:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 23e:	02e585b3          	mul	a1,a1,a4
 242:	00b506b3          	add	a3,a0,a1
 246:	4605                	li	a2,1
 248:	c290                	sw	a2,0(a3)
  current_tid = next;
 24a:	00002697          	auipc	a3,0x2
 24e:	daf6ab23          	sw	a5,-586(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 252:	05a1                	addi	a1,a1,8
 254:	02e80833          	mul	a6,a6,a4
 258:	0821                	addi	a6,a6,8
 25a:	95aa                	add	a1,a1,a0
 25c:	9542                	add	a0,a0,a6
 25e:	15c000ef          	jal	3ba <thread_switch>
}
 262:	60a2                	ld	ra,8(sp)
 264:	6402                	ld	s0,0(sp)
 266:	0141                	addi	sp,sp,16
 268:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 26a:	6709                	lui	a4,0x2
 26c:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 270:	02e80733          	mul	a4,a6,a4
 274:	00002697          	auipc	a3,0x2
 278:	d9c68693          	addi	a3,a3,-612 # 2010 <threads>
 27c:	9736                	add	a4,a4,a3
 27e:	4689                	li	a3,2
 280:	c314                	sw	a3,0(a4)
 282:	b77d                	j	230 <thread_yield+0x70>
 284:	8082                	ret

0000000000000286 <thread_exit>:

void
thread_exit(void)
{
 286:	1141                	addi	sp,sp,-16
 288:	e406                	sd	ra,8(sp)
 28a:	e022                	sd	s0,0(sp)
 28c:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 28e:	00002717          	auipc	a4,0x2
 292:	d7272703          	lw	a4,-654(a4) # 2000 <current_tid>
 296:	6789                	lui	a5,0x2
 298:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 29c:	02f70733          	mul	a4,a4,a5
 2a0:	00002797          	auipc	a5,0x2
 2a4:	d7078793          	addi	a5,a5,-656 # 2010 <threads>
 2a8:	97ba                	add	a5,a5,a4
 2aa:	470d                	li	a4,3
 2ac:	c398                	sw	a4,0(a5)
  thread_yield();
 2ae:	f13ff0ef          	jal	1c0 <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 2b2:	4501                	li	a0,0
 2b4:	404000ef          	jal	6b8 <exit>

00000000000002b8 <thread_entry>:
{
 2b8:	1141                	addi	sp,sp,-16
 2ba:	e406                	sd	ra,8(sp)
 2bc:	e022                	sd	s0,0(sp)
 2be:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 2c0:	00002717          	auipc	a4,0x2
 2c4:	d4072703          	lw	a4,-704(a4) # 2000 <current_tid>
  t->fn(t->arg);
 2c8:	6789                	lui	a5,0x2
 2ca:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 2ce:	02f70733          	mul	a4,a4,a5
 2d2:	00002797          	auipc	a5,0x2
 2d6:	d3e78793          	addi	a5,a5,-706 # 2010 <threads>
 2da:	97ba                	add	a5,a5,a4
 2dc:	7fb8                	ld	a4,120(a5)
 2de:	63c8                	ld	a0,128(a5)
 2e0:	9702                	jalr	a4
  thread_exit();
 2e2:	fa5ff0ef          	jal	286 <thread_exit>

00000000000002e6 <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 2e6:	479d                	li	a5,7
 2e8:	08a7e363          	bltu	a5,a0,36e <thread_join+0x88>
{
 2ec:	7179                	addi	sp,sp,-48
 2ee:	f406                	sd	ra,40(sp)
 2f0:	f022                	sd	s0,32(sp)
 2f2:	e44e                	sd	s3,8(sp)
 2f4:	1800                	addi	s0,sp,48
 2f6:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 2f8:	00002797          	auipc	a5,0x2
 2fc:	d087a783          	lw	a5,-760(a5) # 2000 <current_tid>
 300:	06a78963          	beq	a5,a0,372 <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 304:	6789                	lui	a5,0x2
 306:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 30a:	02f507b3          	mul	a5,a0,a5
 30e:	00002717          	auipc	a4,0x2
 312:	d0270713          	addi	a4,a4,-766 # 2010 <threads>
 316:	97ba                	add	a5,a5,a4
 318:	439c                	lw	a5,0(a5)
 31a:	cfb1                	beqz	a5,376 <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 31c:	470d                	li	a4,3
 31e:	02e78663          	beq	a5,a4,34a <thread_join+0x64>
 322:	ec26                	sd	s1,24(sp)
 324:	e84a                	sd	s2,16(sp)
 326:	6789                	lui	a5,0x2
 328:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 32c:	02f507b3          	mul	a5,a0,a5
 330:	00002497          	auipc	s1,0x2
 334:	ce048493          	addi	s1,s1,-800 # 2010 <threads>
 338:	94be                	add	s1,s1,a5
 33a:	490d                	li	s2,3
    thread_yield();
 33c:	e85ff0ef          	jal	1c0 <thread_yield>
  while (threads[tid].state != T_EXITED) {
 340:	409c                	lw	a5,0(s1)
 342:	ff279de3          	bne	a5,s2,33c <thread_join+0x56>
 346:	64e2                	ld	s1,24(sp)
 348:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 34a:	6789                	lui	a5,0x2
 34c:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 350:	02f989b3          	mul	s3,s3,a5
 354:	00002797          	auipc	a5,0x2
 358:	cbc78793          	addi	a5,a5,-836 # 2010 <threads>
 35c:	97ce                	add	a5,a5,s3
 35e:	0007a023          	sw	zero,0(a5)
  return 0;
 362:	4501                	li	a0,0
}
 364:	70a2                	ld	ra,40(sp)
 366:	7402                	ld	s0,32(sp)
 368:	69a2                	ld	s3,8(sp)
 36a:	6145                	addi	sp,sp,48
 36c:	8082                	ret
    return -1;
 36e:	557d                	li	a0,-1
}
 370:	8082                	ret
    return -1;
 372:	557d                	li	a0,-1
 374:	bfc5                	j	364 <thread_join+0x7e>
    return -1;
 376:	557d                	li	a0,-1
 378:	b7f5                	j	364 <thread_join+0x7e>

000000000000037a <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 37a:	1101                	addi	sp,sp,-32
 37c:	ec06                	sd	ra,24(sp)
 37e:	e822                	sd	s0,16(sp)
 380:	e426                	sd	s1,8(sp)
 382:	e04a                	sd	s2,0(sp)
 384:	1000                	addi	s0,sp,32
 386:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 388:	4905                	li	s2,1
 38a:	a019                	j	390 <mutex_lock+0x16>
    thread_yield();
 38c:	e35ff0ef          	jal	1c0 <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 390:	87ca                	mv	a5,s2
 392:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 396:	2781                	sext.w	a5,a5
 398:	fbf5                	bnez	a5,38c <mutex_lock+0x12>
  }
}
 39a:	60e2                	ld	ra,24(sp)
 39c:	6442                	ld	s0,16(sp)
 39e:	64a2                	ld	s1,8(sp)
 3a0:	6902                	ld	s2,0(sp)
 3a2:	6105                	addi	sp,sp,32
 3a4:	8082                	ret

00000000000003a6 <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 3a6:	1141                	addi	sp,sp,-16
 3a8:	e422                	sd	s0,8(sp)
 3aa:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 3ac:	0310000f          	fence	rw,w
 3b0:	00052023          	sw	zero,0(a0)
}
 3b4:	6422                	ld	s0,8(sp)
 3b6:	0141                	addi	sp,sp,16
 3b8:	8082                	ret

00000000000003ba <thread_switch>:
 3ba:	00153023          	sd	ra,0(a0)
 3be:	00253423          	sd	sp,8(a0)
 3c2:	e900                	sd	s0,16(a0)
 3c4:	ed04                	sd	s1,24(a0)
 3c6:	03253023          	sd	s2,32(a0)
 3ca:	03353423          	sd	s3,40(a0)
 3ce:	03453823          	sd	s4,48(a0)
 3d2:	03553c23          	sd	s5,56(a0)
 3d6:	05653023          	sd	s6,64(a0)
 3da:	05753423          	sd	s7,72(a0)
 3de:	05853823          	sd	s8,80(a0)
 3e2:	05953c23          	sd	s9,88(a0)
 3e6:	07a53023          	sd	s10,96(a0)
 3ea:	07b53423          	sd	s11,104(a0)
 3ee:	0005b083          	ld	ra,0(a1)
 3f2:	0085b103          	ld	sp,8(a1)
 3f6:	6980                	ld	s0,16(a1)
 3f8:	6d84                	ld	s1,24(a1)
 3fa:	0205b903          	ld	s2,32(a1)
 3fe:	0285b983          	ld	s3,40(a1)
 402:	0305ba03          	ld	s4,48(a1)
 406:	0385ba83          	ld	s5,56(a1)
 40a:	0405bb03          	ld	s6,64(a1)
 40e:	0485bb83          	ld	s7,72(a1)
 412:	0505bc03          	ld	s8,80(a1)
 416:	0585bc83          	ld	s9,88(a1)
 41a:	0605bd03          	ld	s10,96(a1)
 41e:	0685bd83          	ld	s11,104(a1)
 422:	8082                	ret

0000000000000424 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 424:	1141                	addi	sp,sp,-16
 426:	e406                	sd	ra,8(sp)
 428:	e022                	sd	s0,0(sp)
 42a:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 42c:	c2bff0ef          	jal	56 <main>
  exit(r);
 430:	288000ef          	jal	6b8 <exit>

0000000000000434 <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 434:	1141                	addi	sp,sp,-16
 436:	e422                	sd	s0,8(sp)
 438:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 43a:	87aa                	mv	a5,a0
 43c:	0585                	addi	a1,a1,1
 43e:	0785                	addi	a5,a5,1
 440:	fff5c703          	lbu	a4,-1(a1)
 444:	fee78fa3          	sb	a4,-1(a5)
 448:	fb75                	bnez	a4,43c <strcpy+0x8>
    ;
  return os;
}
 44a:	6422                	ld	s0,8(sp)
 44c:	0141                	addi	sp,sp,16
 44e:	8082                	ret

0000000000000450 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 450:	1141                	addi	sp,sp,-16
 452:	e422                	sd	s0,8(sp)
 454:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 456:	00054783          	lbu	a5,0(a0)
 45a:	cb91                	beqz	a5,46e <strcmp+0x1e>
 45c:	0005c703          	lbu	a4,0(a1)
 460:	00f71763          	bne	a4,a5,46e <strcmp+0x1e>
    p++, q++;
 464:	0505                	addi	a0,a0,1
 466:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 468:	00054783          	lbu	a5,0(a0)
 46c:	fbe5                	bnez	a5,45c <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 46e:	0005c503          	lbu	a0,0(a1)
}
 472:	40a7853b          	subw	a0,a5,a0
 476:	6422                	ld	s0,8(sp)
 478:	0141                	addi	sp,sp,16
 47a:	8082                	ret

000000000000047c <strlen>:

uint
strlen(const char *s)
{
 47c:	1141                	addi	sp,sp,-16
 47e:	e422                	sd	s0,8(sp)
 480:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 482:	00054783          	lbu	a5,0(a0)
 486:	cf91                	beqz	a5,4a2 <strlen+0x26>
 488:	0505                	addi	a0,a0,1
 48a:	87aa                	mv	a5,a0
 48c:	86be                	mv	a3,a5
 48e:	0785                	addi	a5,a5,1
 490:	fff7c703          	lbu	a4,-1(a5)
 494:	ff65                	bnez	a4,48c <strlen+0x10>
 496:	40a6853b          	subw	a0,a3,a0
 49a:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 49c:	6422                	ld	s0,8(sp)
 49e:	0141                	addi	sp,sp,16
 4a0:	8082                	ret
  for (n = 0; s[n]; n++)
 4a2:	4501                	li	a0,0
 4a4:	bfe5                	j	49c <strlen+0x20>

00000000000004a6 <memset>:

void *
memset(void *dst, int c, uint n)
{
 4a6:	1141                	addi	sp,sp,-16
 4a8:	e422                	sd	s0,8(sp)
 4aa:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 4ac:	ca19                	beqz	a2,4c2 <memset+0x1c>
 4ae:	87aa                	mv	a5,a0
 4b0:	1602                	slli	a2,a2,0x20
 4b2:	9201                	srli	a2,a2,0x20
 4b4:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 4b8:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 4bc:	0785                	addi	a5,a5,1
 4be:	fee79de3          	bne	a5,a4,4b8 <memset+0x12>
  }
  return dst;
}
 4c2:	6422                	ld	s0,8(sp)
 4c4:	0141                	addi	sp,sp,16
 4c6:	8082                	ret

00000000000004c8 <strchr>:

char *
strchr(const char *s, char c)
{
 4c8:	1141                	addi	sp,sp,-16
 4ca:	e422                	sd	s0,8(sp)
 4cc:	0800                	addi	s0,sp,16
  for (; *s; s++)
 4ce:	00054783          	lbu	a5,0(a0)
 4d2:	cb99                	beqz	a5,4e8 <strchr+0x20>
    if (*s == c)
 4d4:	00f58763          	beq	a1,a5,4e2 <strchr+0x1a>
  for (; *s; s++)
 4d8:	0505                	addi	a0,a0,1
 4da:	00054783          	lbu	a5,0(a0)
 4de:	fbfd                	bnez	a5,4d4 <strchr+0xc>
      return (char *)s;
  return 0;
 4e0:	4501                	li	a0,0
}
 4e2:	6422                	ld	s0,8(sp)
 4e4:	0141                	addi	sp,sp,16
 4e6:	8082                	ret
  return 0;
 4e8:	4501                	li	a0,0
 4ea:	bfe5                	j	4e2 <strchr+0x1a>

00000000000004ec <gets>:

char *
gets(char *buf, int max)
{
 4ec:	711d                	addi	sp,sp,-96
 4ee:	ec86                	sd	ra,88(sp)
 4f0:	e8a2                	sd	s0,80(sp)
 4f2:	e4a6                	sd	s1,72(sp)
 4f4:	e0ca                	sd	s2,64(sp)
 4f6:	fc4e                	sd	s3,56(sp)
 4f8:	f852                	sd	s4,48(sp)
 4fa:	f456                	sd	s5,40(sp)
 4fc:	f05a                	sd	s6,32(sp)
 4fe:	ec5e                	sd	s7,24(sp)
 500:	1080                	addi	s0,sp,96
 502:	8baa                	mv	s7,a0
 504:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 506:	892a                	mv	s2,a0
 508:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 50a:	4aa9                	li	s5,10
 50c:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 50e:	89a6                	mv	s3,s1
 510:	2485                	addiw	s1,s1,1
 512:	0344d663          	bge	s1,s4,53e <gets+0x52>
    cc = read(0, &c, 1);
 516:	4605                	li	a2,1
 518:	faf40593          	addi	a1,s0,-81
 51c:	4501                	li	a0,0
 51e:	1b2000ef          	jal	6d0 <read>
    if (cc < 1)
 522:	00a05e63          	blez	a0,53e <gets+0x52>
    buf[i++] = c;
 526:	faf44783          	lbu	a5,-81(s0)
 52a:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 52e:	01578763          	beq	a5,s5,53c <gets+0x50>
 532:	0905                	addi	s2,s2,1
 534:	fd679de3          	bne	a5,s6,50e <gets+0x22>
    buf[i++] = c;
 538:	89a6                	mv	s3,s1
 53a:	a011                	j	53e <gets+0x52>
 53c:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 53e:	99de                	add	s3,s3,s7
 540:	00098023          	sb	zero,0(s3)
  return buf;
}
 544:	855e                	mv	a0,s7
 546:	60e6                	ld	ra,88(sp)
 548:	6446                	ld	s0,80(sp)
 54a:	64a6                	ld	s1,72(sp)
 54c:	6906                	ld	s2,64(sp)
 54e:	79e2                	ld	s3,56(sp)
 550:	7a42                	ld	s4,48(sp)
 552:	7aa2                	ld	s5,40(sp)
 554:	7b02                	ld	s6,32(sp)
 556:	6be2                	ld	s7,24(sp)
 558:	6125                	addi	sp,sp,96
 55a:	8082                	ret

000000000000055c <stat>:

int
stat(const char *n, struct stat *st)
{
 55c:	1101                	addi	sp,sp,-32
 55e:	ec06                	sd	ra,24(sp)
 560:	e822                	sd	s0,16(sp)
 562:	e04a                	sd	s2,0(sp)
 564:	1000                	addi	s0,sp,32
 566:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 568:	4581                	li	a1,0
 56a:	18e000ef          	jal	6f8 <open>
  if (fd < 0)
 56e:	02054263          	bltz	a0,592 <stat+0x36>
 572:	e426                	sd	s1,8(sp)
 574:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 576:	85ca                	mv	a1,s2
 578:	198000ef          	jal	710 <fstat>
 57c:	892a                	mv	s2,a0
  close(fd);
 57e:	8526                	mv	a0,s1
 580:	160000ef          	jal	6e0 <close>
  return r;
 584:	64a2                	ld	s1,8(sp)
}
 586:	854a                	mv	a0,s2
 588:	60e2                	ld	ra,24(sp)
 58a:	6442                	ld	s0,16(sp)
 58c:	6902                	ld	s2,0(sp)
 58e:	6105                	addi	sp,sp,32
 590:	8082                	ret
    return -1;
 592:	597d                	li	s2,-1
 594:	bfcd                	j	586 <stat+0x2a>

0000000000000596 <atoi>:

int
atoi(const char *s)
{
 596:	1141                	addi	sp,sp,-16
 598:	e422                	sd	s0,8(sp)
 59a:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 59c:	00054683          	lbu	a3,0(a0)
 5a0:	fd06879b          	addiw	a5,a3,-48
 5a4:	0ff7f793          	zext.b	a5,a5
 5a8:	4625                	li	a2,9
 5aa:	02f66863          	bltu	a2,a5,5da <atoi+0x44>
 5ae:	872a                	mv	a4,a0
  n = 0;
 5b0:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 5b2:	0705                	addi	a4,a4,1
 5b4:	0025179b          	slliw	a5,a0,0x2
 5b8:	9fa9                	addw	a5,a5,a0
 5ba:	0017979b          	slliw	a5,a5,0x1
 5be:	9fb5                	addw	a5,a5,a3
 5c0:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 5c4:	00074683          	lbu	a3,0(a4)
 5c8:	fd06879b          	addiw	a5,a3,-48
 5cc:	0ff7f793          	zext.b	a5,a5
 5d0:	fef671e3          	bgeu	a2,a5,5b2 <atoi+0x1c>
  return n;
}
 5d4:	6422                	ld	s0,8(sp)
 5d6:	0141                	addi	sp,sp,16
 5d8:	8082                	ret
  n = 0;
 5da:	4501                	li	a0,0
 5dc:	bfe5                	j	5d4 <atoi+0x3e>

00000000000005de <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 5de:	1141                	addi	sp,sp,-16
 5e0:	e422                	sd	s0,8(sp)
 5e2:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 5e4:	02b57463          	bgeu	a0,a1,60c <memmove+0x2e>
    while (n-- > 0)
 5e8:	00c05f63          	blez	a2,606 <memmove+0x28>
 5ec:	1602                	slli	a2,a2,0x20
 5ee:	9201                	srli	a2,a2,0x20
 5f0:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 5f4:	872a                	mv	a4,a0
      *dst++ = *src++;
 5f6:	0585                	addi	a1,a1,1
 5f8:	0705                	addi	a4,a4,1
 5fa:	fff5c683          	lbu	a3,-1(a1)
 5fe:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 602:	fef71ae3          	bne	a4,a5,5f6 <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 606:	6422                	ld	s0,8(sp)
 608:	0141                	addi	sp,sp,16
 60a:	8082                	ret
    dst += n;
 60c:	00c50733          	add	a4,a0,a2
    src += n;
 610:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 612:	fec05ae3          	blez	a2,606 <memmove+0x28>
 616:	fff6079b          	addiw	a5,a2,-1
 61a:	1782                	slli	a5,a5,0x20
 61c:	9381                	srli	a5,a5,0x20
 61e:	fff7c793          	not	a5,a5
 622:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 624:	15fd                	addi	a1,a1,-1
 626:	177d                	addi	a4,a4,-1
 628:	0005c683          	lbu	a3,0(a1)
 62c:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 630:	fee79ae3          	bne	a5,a4,624 <memmove+0x46>
 634:	bfc9                	j	606 <memmove+0x28>

0000000000000636 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 636:	1141                	addi	sp,sp,-16
 638:	e422                	sd	s0,8(sp)
 63a:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 63c:	ca05                	beqz	a2,66c <memcmp+0x36>
 63e:	fff6069b          	addiw	a3,a2,-1
 642:	1682                	slli	a3,a3,0x20
 644:	9281                	srli	a3,a3,0x20
 646:	0685                	addi	a3,a3,1
 648:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 64a:	00054783          	lbu	a5,0(a0)
 64e:	0005c703          	lbu	a4,0(a1)
 652:	00e79863          	bne	a5,a4,662 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 656:	0505                	addi	a0,a0,1
    p2++;
 658:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 65a:	fed518e3          	bne	a0,a3,64a <memcmp+0x14>
  }
  return 0;
 65e:	4501                	li	a0,0
 660:	a019                	j	666 <memcmp+0x30>
      return *p1 - *p2;
 662:	40e7853b          	subw	a0,a5,a4
}
 666:	6422                	ld	s0,8(sp)
 668:	0141                	addi	sp,sp,16
 66a:	8082                	ret
  return 0;
 66c:	4501                	li	a0,0
 66e:	bfe5                	j	666 <memcmp+0x30>

0000000000000670 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 670:	1141                	addi	sp,sp,-16
 672:	e406                	sd	ra,8(sp)
 674:	e022                	sd	s0,0(sp)
 676:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 678:	f67ff0ef          	jal	5de <memmove>
}
 67c:	60a2                	ld	ra,8(sp)
 67e:	6402                	ld	s0,0(sp)
 680:	0141                	addi	sp,sp,16
 682:	8082                	ret

0000000000000684 <sbrk>:

char *
sbrk(int n)
{
 684:	1141                	addi	sp,sp,-16
 686:	e406                	sd	ra,8(sp)
 688:	e022                	sd	s0,0(sp)
 68a:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 68c:	4585                	li	a1,1
 68e:	0b2000ef          	jal	740 <sys_sbrk>
}
 692:	60a2                	ld	ra,8(sp)
 694:	6402                	ld	s0,0(sp)
 696:	0141                	addi	sp,sp,16
 698:	8082                	ret

000000000000069a <sbrklazy>:

char *
sbrklazy(int n)
{
 69a:	1141                	addi	sp,sp,-16
 69c:	e406                	sd	ra,8(sp)
 69e:	e022                	sd	s0,0(sp)
 6a0:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 6a2:	4589                	li	a1,2
 6a4:	09c000ef          	jal	740 <sys_sbrk>
}
 6a8:	60a2                	ld	ra,8(sp)
 6aa:	6402                	ld	s0,0(sp)
 6ac:	0141                	addi	sp,sp,16
 6ae:	8082                	ret

00000000000006b0 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 6b0:	4885                	li	a7,1
 ecall
 6b2:	00000073          	ecall
 ret
 6b6:	8082                	ret

00000000000006b8 <exit>:
.global exit
exit:
 li a7, SYS_exit
 6b8:	4889                	li	a7,2
 ecall
 6ba:	00000073          	ecall
 ret
 6be:	8082                	ret

00000000000006c0 <wait>:
.global wait
wait:
 li a7, SYS_wait
 6c0:	488d                	li	a7,3
 ecall
 6c2:	00000073          	ecall
 ret
 6c6:	8082                	ret

00000000000006c8 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 6c8:	4891                	li	a7,4
 ecall
 6ca:	00000073          	ecall
 ret
 6ce:	8082                	ret

00000000000006d0 <read>:
.global read
read:
 li a7, SYS_read
 6d0:	4895                	li	a7,5
 ecall
 6d2:	00000073          	ecall
 ret
 6d6:	8082                	ret

00000000000006d8 <write>:
.global write
write:
 li a7, SYS_write
 6d8:	48c1                	li	a7,16
 ecall
 6da:	00000073          	ecall
 ret
 6de:	8082                	ret

00000000000006e0 <close>:
.global close
close:
 li a7, SYS_close
 6e0:	48d5                	li	a7,21
 ecall
 6e2:	00000073          	ecall
 ret
 6e6:	8082                	ret

00000000000006e8 <kill>:
.global kill
kill:
 li a7, SYS_kill
 6e8:	4899                	li	a7,6
 ecall
 6ea:	00000073          	ecall
 ret
 6ee:	8082                	ret

00000000000006f0 <exec>:
.global exec
exec:
 li a7, SYS_exec
 6f0:	489d                	li	a7,7
 ecall
 6f2:	00000073          	ecall
 ret
 6f6:	8082                	ret

00000000000006f8 <open>:
.global open
open:
 li a7, SYS_open
 6f8:	48bd                	li	a7,15
 ecall
 6fa:	00000073          	ecall
 ret
 6fe:	8082                	ret

0000000000000700 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 700:	48c5                	li	a7,17
 ecall
 702:	00000073          	ecall
 ret
 706:	8082                	ret

0000000000000708 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 708:	48c9                	li	a7,18
 ecall
 70a:	00000073          	ecall
 ret
 70e:	8082                	ret

0000000000000710 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 710:	48a1                	li	a7,8
 ecall
 712:	00000073          	ecall
 ret
 716:	8082                	ret

0000000000000718 <link>:
.global link
link:
 li a7, SYS_link
 718:	48cd                	li	a7,19
 ecall
 71a:	00000073          	ecall
 ret
 71e:	8082                	ret

0000000000000720 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 720:	48d1                	li	a7,20
 ecall
 722:	00000073          	ecall
 ret
 726:	8082                	ret

0000000000000728 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 728:	48a5                	li	a7,9
 ecall
 72a:	00000073          	ecall
 ret
 72e:	8082                	ret

0000000000000730 <dup>:
.global dup
dup:
 li a7, SYS_dup
 730:	48a9                	li	a7,10
 ecall
 732:	00000073          	ecall
 ret
 736:	8082                	ret

0000000000000738 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 738:	48ad                	li	a7,11
 ecall
 73a:	00000073          	ecall
 ret
 73e:	8082                	ret

0000000000000740 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 740:	48b1                	li	a7,12
 ecall
 742:	00000073          	ecall
 ret
 746:	8082                	ret

0000000000000748 <pause>:
.global pause
pause:
 li a7, SYS_pause
 748:	48b5                	li	a7,13
 ecall
 74a:	00000073          	ecall
 ret
 74e:	8082                	ret

0000000000000750 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 750:	48b9                	li	a7,14
 ecall
 752:	00000073          	ecall
 ret
 756:	8082                	ret

0000000000000758 <sync>:
.global sync
sync:
 li a7, SYS_sync
 758:	48d9                	li	a7,22
 ecall
 75a:	00000073          	ecall
 ret
 75e:	8082                	ret

0000000000000760 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 760:	48e5                	li	a7,25
 ecall
 762:	00000073          	ecall
 ret
 766:	8082                	ret

0000000000000768 <trace>:
.global trace
trace:
 li a7, SYS_trace
 768:	48f1                	li	a7,28
 ecall
 76a:	00000073          	ecall
 ret
 76e:	8082                	ret

0000000000000770 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 770:	48e9                	li	a7,26
 ecall
 772:	00000073          	ecall
 ret
 776:	8082                	ret

0000000000000778 <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 778:	48ed                	li	a7,27
 ecall
 77a:	00000073          	ecall
 ret
 77e:	8082                	ret

0000000000000780 <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 780:	48dd                	li	a7,23
 ecall
 782:	00000073          	ecall
 ret
 786:	8082                	ret

0000000000000788 <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 788:	48e1                	li	a7,24
 ecall
 78a:	00000073          	ecall
 ret
 78e:	8082                	ret

0000000000000790 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 790:	1101                	addi	sp,sp,-32
 792:	ec06                	sd	ra,24(sp)
 794:	e822                	sd	s0,16(sp)
 796:	1000                	addi	s0,sp,32
 798:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 79c:	4605                	li	a2,1
 79e:	fef40593          	addi	a1,s0,-17
 7a2:	f37ff0ef          	jal	6d8 <write>
}
 7a6:	60e2                	ld	ra,24(sp)
 7a8:	6442                	ld	s0,16(sp)
 7aa:	6105                	addi	sp,sp,32
 7ac:	8082                	ret

00000000000007ae <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 7ae:	715d                	addi	sp,sp,-80
 7b0:	e486                	sd	ra,72(sp)
 7b2:	e0a2                	sd	s0,64(sp)
 7b4:	f84a                	sd	s2,48(sp)
 7b6:	0880                	addi	s0,sp,80
 7b8:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 7ba:	c299                	beqz	a3,7c0 <printint+0x12>
 7bc:	0805c363          	bltz	a1,842 <printint+0x94>
  neg = 0;
 7c0:	4881                	li	a7,0
 7c2:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 7c6:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 7c8:	00000517          	auipc	a0,0x0
 7cc:	5e850513          	addi	a0,a0,1512 # db0 <digits>
 7d0:	883e                	mv	a6,a5
 7d2:	2785                	addiw	a5,a5,1
 7d4:	02c5f733          	remu	a4,a1,a2
 7d8:	972a                	add	a4,a4,a0
 7da:	00074703          	lbu	a4,0(a4)
 7de:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 7e2:	872e                	mv	a4,a1
 7e4:	02c5d5b3          	divu	a1,a1,a2
 7e8:	0685                	addi	a3,a3,1
 7ea:	fec773e3          	bgeu	a4,a2,7d0 <printint+0x22>
  if (neg)
 7ee:	00088b63          	beqz	a7,804 <printint+0x56>
    buf[i++] = '-';
 7f2:	fd078793          	addi	a5,a5,-48
 7f6:	97a2                	add	a5,a5,s0
 7f8:	02d00713          	li	a4,45
 7fc:	fee78423          	sb	a4,-24(a5)
 800:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 804:	02f05a63          	blez	a5,838 <printint+0x8a>
 808:	fc26                	sd	s1,56(sp)
 80a:	f44e                	sd	s3,40(sp)
 80c:	fb840713          	addi	a4,s0,-72
 810:	00f704b3          	add	s1,a4,a5
 814:	fff70993          	addi	s3,a4,-1
 818:	99be                	add	s3,s3,a5
 81a:	37fd                	addiw	a5,a5,-1
 81c:	1782                	slli	a5,a5,0x20
 81e:	9381                	srli	a5,a5,0x20
 820:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 824:	fff4c583          	lbu	a1,-1(s1)
 828:	854a                	mv	a0,s2
 82a:	f67ff0ef          	jal	790 <putc>
  while (--i >= 0)
 82e:	14fd                	addi	s1,s1,-1
 830:	ff349ae3          	bne	s1,s3,824 <printint+0x76>
 834:	74e2                	ld	s1,56(sp)
 836:	79a2                	ld	s3,40(sp)
}
 838:	60a6                	ld	ra,72(sp)
 83a:	6406                	ld	s0,64(sp)
 83c:	7942                	ld	s2,48(sp)
 83e:	6161                	addi	sp,sp,80
 840:	8082                	ret
    x = -xx;
 842:	40b005b3          	neg	a1,a1
    neg = 1;
 846:	4885                	li	a7,1
    x = -xx;
 848:	bfad                	j	7c2 <printint+0x14>

000000000000084a <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 84a:	711d                	addi	sp,sp,-96
 84c:	ec86                	sd	ra,88(sp)
 84e:	e8a2                	sd	s0,80(sp)
 850:	e0ca                	sd	s2,64(sp)
 852:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 854:	0005c903          	lbu	s2,0(a1)
 858:	28090663          	beqz	s2,ae4 <vprintf+0x29a>
 85c:	e4a6                	sd	s1,72(sp)
 85e:	fc4e                	sd	s3,56(sp)
 860:	f852                	sd	s4,48(sp)
 862:	f456                	sd	s5,40(sp)
 864:	f05a                	sd	s6,32(sp)
 866:	ec5e                	sd	s7,24(sp)
 868:	e862                	sd	s8,16(sp)
 86a:	e466                	sd	s9,8(sp)
 86c:	8b2a                	mv	s6,a0
 86e:	8a2e                	mv	s4,a1
 870:	8bb2                	mv	s7,a2
  state = 0;
 872:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 874:	4481                	li	s1,0
 876:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 878:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 87c:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 880:	06c00c93          	li	s9,108
 884:	a005                	j	8a4 <vprintf+0x5a>
        putc(fd, c0);
 886:	85ca                	mv	a1,s2
 888:	855a                	mv	a0,s6
 88a:	f07ff0ef          	jal	790 <putc>
 88e:	a019                	j	894 <vprintf+0x4a>
    } else if (state == '%') {
 890:	03598263          	beq	s3,s5,8b4 <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 894:	2485                	addiw	s1,s1,1
 896:	8726                	mv	a4,s1
 898:	009a07b3          	add	a5,s4,s1
 89c:	0007c903          	lbu	s2,0(a5)
 8a0:	22090a63          	beqz	s2,ad4 <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 8a4:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 8a8:	fe0994e3          	bnez	s3,890 <vprintf+0x46>
      if (c0 == '%') {
 8ac:	fd579de3          	bne	a5,s5,886 <vprintf+0x3c>
        state = '%';
 8b0:	89be                	mv	s3,a5
 8b2:	b7cd                	j	894 <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 8b4:	00ea06b3          	add	a3,s4,a4
 8b8:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 8bc:	8636                	mv	a2,a3
      if (c1)
 8be:	c681                	beqz	a3,8c6 <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 8c0:	9752                	add	a4,a4,s4
 8c2:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 8c6:	05878363          	beq	a5,s8,90c <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 8ca:	05978d63          	beq	a5,s9,924 <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 8ce:	07500713          	li	a4,117
 8d2:	0ee78763          	beq	a5,a4,9c0 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 8d6:	07800713          	li	a4,120
 8da:	12e78963          	beq	a5,a4,a0c <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 8de:	07000713          	li	a4,112
 8e2:	14e78e63          	beq	a5,a4,a3e <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 8e6:	06300713          	li	a4,99
 8ea:	18e78e63          	beq	a5,a4,a86 <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 8ee:	07300713          	li	a4,115
 8f2:	1ae78463          	beq	a5,a4,a9a <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 8f6:	02500713          	li	a4,37
 8fa:	04e79563          	bne	a5,a4,944 <vprintf+0xfa>
        putc(fd, '%');
 8fe:	02500593          	li	a1,37
 902:	855a                	mv	a0,s6
 904:	e8dff0ef          	jal	790 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 908:	4981                	li	s3,0
 90a:	b769                	j	894 <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 90c:	008b8913          	addi	s2,s7,8
 910:	4685                	li	a3,1
 912:	4629                	li	a2,10
 914:	000ba583          	lw	a1,0(s7)
 918:	855a                	mv	a0,s6
 91a:	e95ff0ef          	jal	7ae <printint>
 91e:	8bca                	mv	s7,s2
      state = 0;
 920:	4981                	li	s3,0
 922:	bf8d                	j	894 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 924:	06400793          	li	a5,100
 928:	02f68963          	beq	a3,a5,95a <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 92c:	06c00793          	li	a5,108
 930:	04f68263          	beq	a3,a5,974 <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 934:	07500793          	li	a5,117
 938:	0af68063          	beq	a3,a5,9d8 <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 93c:	07800793          	li	a5,120
 940:	0ef68263          	beq	a3,a5,a24 <vprintf+0x1da>
        putc(fd, '%');
 944:	02500593          	li	a1,37
 948:	855a                	mv	a0,s6
 94a:	e47ff0ef          	jal	790 <putc>
        putc(fd, c0);
 94e:	85ca                	mv	a1,s2
 950:	855a                	mv	a0,s6
 952:	e3fff0ef          	jal	790 <putc>
      state = 0;
 956:	4981                	li	s3,0
 958:	bf35                	j	894 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 95a:	008b8913          	addi	s2,s7,8
 95e:	4685                	li	a3,1
 960:	4629                	li	a2,10
 962:	000bb583          	ld	a1,0(s7)
 966:	855a                	mv	a0,s6
 968:	e47ff0ef          	jal	7ae <printint>
        i += 1;
 96c:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 96e:	8bca                	mv	s7,s2
      state = 0;
 970:	4981                	li	s3,0
        i += 1;
 972:	b70d                	j	894 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 974:	06400793          	li	a5,100
 978:	02f60763          	beq	a2,a5,9a6 <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 97c:	07500793          	li	a5,117
 980:	06f60963          	beq	a2,a5,9f2 <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 984:	07800793          	li	a5,120
 988:	faf61ee3          	bne	a2,a5,944 <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 98c:	008b8913          	addi	s2,s7,8
 990:	4681                	li	a3,0
 992:	4641                	li	a2,16
 994:	000bb583          	ld	a1,0(s7)
 998:	855a                	mv	a0,s6
 99a:	e15ff0ef          	jal	7ae <printint>
        i += 2;
 99e:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 9a0:	8bca                	mv	s7,s2
      state = 0;
 9a2:	4981                	li	s3,0
        i += 2;
 9a4:	bdc5                	j	894 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 9a6:	008b8913          	addi	s2,s7,8
 9aa:	4685                	li	a3,1
 9ac:	4629                	li	a2,10
 9ae:	000bb583          	ld	a1,0(s7)
 9b2:	855a                	mv	a0,s6
 9b4:	dfbff0ef          	jal	7ae <printint>
        i += 2;
 9b8:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 9ba:	8bca                	mv	s7,s2
      state = 0;
 9bc:	4981                	li	s3,0
        i += 2;
 9be:	bdd9                	j	894 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 9c0:	008b8913          	addi	s2,s7,8
 9c4:	4681                	li	a3,0
 9c6:	4629                	li	a2,10
 9c8:	000be583          	lwu	a1,0(s7)
 9cc:	855a                	mv	a0,s6
 9ce:	de1ff0ef          	jal	7ae <printint>
 9d2:	8bca                	mv	s7,s2
      state = 0;
 9d4:	4981                	li	s3,0
 9d6:	bd7d                	j	894 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 9d8:	008b8913          	addi	s2,s7,8
 9dc:	4681                	li	a3,0
 9de:	4629                	li	a2,10
 9e0:	000bb583          	ld	a1,0(s7)
 9e4:	855a                	mv	a0,s6
 9e6:	dc9ff0ef          	jal	7ae <printint>
        i += 1;
 9ea:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 9ec:	8bca                	mv	s7,s2
      state = 0;
 9ee:	4981                	li	s3,0
        i += 1;
 9f0:	b555                	j	894 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 9f2:	008b8913          	addi	s2,s7,8
 9f6:	4681                	li	a3,0
 9f8:	4629                	li	a2,10
 9fa:	000bb583          	ld	a1,0(s7)
 9fe:	855a                	mv	a0,s6
 a00:	dafff0ef          	jal	7ae <printint>
        i += 2;
 a04:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 a06:	8bca                	mv	s7,s2
      state = 0;
 a08:	4981                	li	s3,0
        i += 2;
 a0a:	b569                	j	894 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 a0c:	008b8913          	addi	s2,s7,8
 a10:	4681                	li	a3,0
 a12:	4641                	li	a2,16
 a14:	000be583          	lwu	a1,0(s7)
 a18:	855a                	mv	a0,s6
 a1a:	d95ff0ef          	jal	7ae <printint>
 a1e:	8bca                	mv	s7,s2
      state = 0;
 a20:	4981                	li	s3,0
 a22:	bd8d                	j	894 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 a24:	008b8913          	addi	s2,s7,8
 a28:	4681                	li	a3,0
 a2a:	4641                	li	a2,16
 a2c:	000bb583          	ld	a1,0(s7)
 a30:	855a                	mv	a0,s6
 a32:	d7dff0ef          	jal	7ae <printint>
        i += 1;
 a36:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 a38:	8bca                	mv	s7,s2
      state = 0;
 a3a:	4981                	li	s3,0
        i += 1;
 a3c:	bda1                	j	894 <vprintf+0x4a>
 a3e:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 a40:	008b8d13          	addi	s10,s7,8
 a44:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 a48:	03000593          	li	a1,48
 a4c:	855a                	mv	a0,s6
 a4e:	d43ff0ef          	jal	790 <putc>
  putc(fd, 'x');
 a52:	07800593          	li	a1,120
 a56:	855a                	mv	a0,s6
 a58:	d39ff0ef          	jal	790 <putc>
 a5c:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 a5e:	00000b97          	auipc	s7,0x0
 a62:	352b8b93          	addi	s7,s7,850 # db0 <digits>
 a66:	03c9d793          	srli	a5,s3,0x3c
 a6a:	97de                	add	a5,a5,s7
 a6c:	0007c583          	lbu	a1,0(a5)
 a70:	855a                	mv	a0,s6
 a72:	d1fff0ef          	jal	790 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 a76:	0992                	slli	s3,s3,0x4
 a78:	397d                	addiw	s2,s2,-1
 a7a:	fe0916e3          	bnez	s2,a66 <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 a7e:	8bea                	mv	s7,s10
      state = 0;
 a80:	4981                	li	s3,0
 a82:	6d02                	ld	s10,0(sp)
 a84:	bd01                	j	894 <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 a86:	008b8913          	addi	s2,s7,8
 a8a:	000bc583          	lbu	a1,0(s7)
 a8e:	855a                	mv	a0,s6
 a90:	d01ff0ef          	jal	790 <putc>
 a94:	8bca                	mv	s7,s2
      state = 0;
 a96:	4981                	li	s3,0
 a98:	bbf5                	j	894 <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 a9a:	008b8993          	addi	s3,s7,8
 a9e:	000bb903          	ld	s2,0(s7)
 aa2:	00090f63          	beqz	s2,ac0 <vprintf+0x276>
        for (; *s; s++)
 aa6:	00094583          	lbu	a1,0(s2)
 aaa:	c195                	beqz	a1,ace <vprintf+0x284>
          putc(fd, *s);
 aac:	855a                	mv	a0,s6
 aae:	ce3ff0ef          	jal	790 <putc>
        for (; *s; s++)
 ab2:	0905                	addi	s2,s2,1
 ab4:	00094583          	lbu	a1,0(s2)
 ab8:	f9f5                	bnez	a1,aac <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 aba:	8bce                	mv	s7,s3
      state = 0;
 abc:	4981                	li	s3,0
 abe:	bbd9                	j	894 <vprintf+0x4a>
          s = "(null)";
 ac0:	00000917          	auipc	s2,0x0
 ac4:	2e890913          	addi	s2,s2,744 # da8 <malloc+0x1dc>
        for (; *s; s++)
 ac8:	02800593          	li	a1,40
 acc:	b7c5                	j	aac <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 ace:	8bce                	mv	s7,s3
      state = 0;
 ad0:	4981                	li	s3,0
 ad2:	b3c9                	j	894 <vprintf+0x4a>
 ad4:	64a6                	ld	s1,72(sp)
 ad6:	79e2                	ld	s3,56(sp)
 ad8:	7a42                	ld	s4,48(sp)
 ada:	7aa2                	ld	s5,40(sp)
 adc:	7b02                	ld	s6,32(sp)
 ade:	6be2                	ld	s7,24(sp)
 ae0:	6c42                	ld	s8,16(sp)
 ae2:	6ca2                	ld	s9,8(sp)
    }
  }
}
 ae4:	60e6                	ld	ra,88(sp)
 ae6:	6446                	ld	s0,80(sp)
 ae8:	6906                	ld	s2,64(sp)
 aea:	6125                	addi	sp,sp,96
 aec:	8082                	ret

0000000000000aee <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 aee:	715d                	addi	sp,sp,-80
 af0:	ec06                	sd	ra,24(sp)
 af2:	e822                	sd	s0,16(sp)
 af4:	1000                	addi	s0,sp,32
 af6:	e010                	sd	a2,0(s0)
 af8:	e414                	sd	a3,8(s0)
 afa:	e818                	sd	a4,16(s0)
 afc:	ec1c                	sd	a5,24(s0)
 afe:	03043023          	sd	a6,32(s0)
 b02:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 b06:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 b0a:	8622                	mv	a2,s0
 b0c:	d3fff0ef          	jal	84a <vprintf>
}
 b10:	60e2                	ld	ra,24(sp)
 b12:	6442                	ld	s0,16(sp)
 b14:	6161                	addi	sp,sp,80
 b16:	8082                	ret

0000000000000b18 <printf>:

void
printf(const char *fmt, ...)
{
 b18:	711d                	addi	sp,sp,-96
 b1a:	ec06                	sd	ra,24(sp)
 b1c:	e822                	sd	s0,16(sp)
 b1e:	1000                	addi	s0,sp,32
 b20:	e40c                	sd	a1,8(s0)
 b22:	e810                	sd	a2,16(s0)
 b24:	ec14                	sd	a3,24(s0)
 b26:	f018                	sd	a4,32(s0)
 b28:	f41c                	sd	a5,40(s0)
 b2a:	03043823          	sd	a6,48(s0)
 b2e:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 b32:	00840613          	addi	a2,s0,8
 b36:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 b3a:	85aa                	mv	a1,a0
 b3c:	4505                	li	a0,1
 b3e:	d0dff0ef          	jal	84a <vprintf>
}
 b42:	60e2                	ld	ra,24(sp)
 b44:	6442                	ld	s0,16(sp)
 b46:	6125                	addi	sp,sp,96
 b48:	8082                	ret

0000000000000b4a <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 b4a:	1141                	addi	sp,sp,-16
 b4c:	e422                	sd	s0,8(sp)
 b4e:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 b50:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b54:	00001797          	auipc	a5,0x1
 b58:	4b47b783          	ld	a5,1204(a5) # 2008 <freep>
 b5c:	a02d                	j	b86 <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 b5e:	4618                	lw	a4,8(a2)
 b60:	9f2d                	addw	a4,a4,a1
 b62:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 b66:	6398                	ld	a4,0(a5)
 b68:	6310                	ld	a2,0(a4)
 b6a:	a83d                	j	ba8 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 b6c:	ff852703          	lw	a4,-8(a0)
 b70:	9f31                	addw	a4,a4,a2
 b72:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 b74:	ff053683          	ld	a3,-16(a0)
 b78:	a091                	j	bbc <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b7a:	6398                	ld	a4,0(a5)
 b7c:	00e7e463          	bltu	a5,a4,b84 <free+0x3a>
 b80:	00e6ea63          	bltu	a3,a4,b94 <free+0x4a>
{
 b84:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b86:	fed7fae3          	bgeu	a5,a3,b7a <free+0x30>
 b8a:	6398                	ld	a4,0(a5)
 b8c:	00e6e463          	bltu	a3,a4,b94 <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b90:	fee7eae3          	bltu	a5,a4,b84 <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 b94:	ff852583          	lw	a1,-8(a0)
 b98:	6390                	ld	a2,0(a5)
 b9a:	02059813          	slli	a6,a1,0x20
 b9e:	01c85713          	srli	a4,a6,0x1c
 ba2:	9736                	add	a4,a4,a3
 ba4:	fae60de3          	beq	a2,a4,b5e <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 ba8:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 bac:	4790                	lw	a2,8(a5)
 bae:	02061593          	slli	a1,a2,0x20
 bb2:	01c5d713          	srli	a4,a1,0x1c
 bb6:	973e                	add	a4,a4,a5
 bb8:	fae68ae3          	beq	a3,a4,b6c <free+0x22>
    p->s.ptr = bp->s.ptr;
 bbc:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 bbe:	00001717          	auipc	a4,0x1
 bc2:	44f73523          	sd	a5,1098(a4) # 2008 <freep>
}
 bc6:	6422                	ld	s0,8(sp)
 bc8:	0141                	addi	sp,sp,16
 bca:	8082                	ret

0000000000000bcc <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 bcc:	7139                	addi	sp,sp,-64
 bce:	fc06                	sd	ra,56(sp)
 bd0:	f822                	sd	s0,48(sp)
 bd2:	f426                	sd	s1,40(sp)
 bd4:	ec4e                	sd	s3,24(sp)
 bd6:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 bd8:	02051493          	slli	s1,a0,0x20
 bdc:	9081                	srli	s1,s1,0x20
 bde:	04bd                	addi	s1,s1,15
 be0:	8091                	srli	s1,s1,0x4
 be2:	0014899b          	addiw	s3,s1,1
 be6:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 be8:	00001517          	auipc	a0,0x1
 bec:	42053503          	ld	a0,1056(a0) # 2008 <freep>
 bf0:	c915                	beqz	a0,c24 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 bf2:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 bf4:	4798                	lw	a4,8(a5)
 bf6:	08977a63          	bgeu	a4,s1,c8a <malloc+0xbe>
 bfa:	f04a                	sd	s2,32(sp)
 bfc:	e852                	sd	s4,16(sp)
 bfe:	e456                	sd	s5,8(sp)
 c00:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 c02:	8a4e                	mv	s4,s3
 c04:	0009871b          	sext.w	a4,s3
 c08:	6685                	lui	a3,0x1
 c0a:	00d77363          	bgeu	a4,a3,c10 <malloc+0x44>
 c0e:	6a05                	lui	s4,0x1
 c10:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 c14:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 c18:	00001917          	auipc	s2,0x1
 c1c:	3f090913          	addi	s2,s2,1008 # 2008 <freep>
  if (p == SBRK_ERROR)
 c20:	5afd                	li	s5,-1
 c22:	a081                	j	c62 <malloc+0x96>
 c24:	f04a                	sd	s2,32(sp)
 c26:	e852                	sd	s4,16(sp)
 c28:	e456                	sd	s5,8(sp)
 c2a:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 c2c:	00012797          	auipc	a5,0x12
 c30:	82478793          	addi	a5,a5,-2012 # 12450 <base>
 c34:	00001717          	auipc	a4,0x1
 c38:	3cf73a23          	sd	a5,980(a4) # 2008 <freep>
 c3c:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 c3e:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 c42:	b7c1                	j	c02 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 c44:	6398                	ld	a4,0(a5)
 c46:	e118                	sd	a4,0(a0)
 c48:	a8a9                	j	ca2 <malloc+0xd6>
  hp->s.size = nu;
 c4a:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 c4e:	0541                	addi	a0,a0,16
 c50:	efbff0ef          	jal	b4a <free>
  return freep;
 c54:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 c58:	c12d                	beqz	a0,cba <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 c5a:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 c5c:	4798                	lw	a4,8(a5)
 c5e:	02977263          	bgeu	a4,s1,c82 <malloc+0xb6>
    if (p == freep)
 c62:	00093703          	ld	a4,0(s2)
 c66:	853e                	mv	a0,a5
 c68:	fef719e3          	bne	a4,a5,c5a <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 c6c:	8552                	mv	a0,s4
 c6e:	a17ff0ef          	jal	684 <sbrk>
  if (p == SBRK_ERROR)
 c72:	fd551ce3          	bne	a0,s5,c4a <malloc+0x7e>
        return 0;
 c76:	4501                	li	a0,0
 c78:	7902                	ld	s2,32(sp)
 c7a:	6a42                	ld	s4,16(sp)
 c7c:	6aa2                	ld	s5,8(sp)
 c7e:	6b02                	ld	s6,0(sp)
 c80:	a03d                	j	cae <malloc+0xe2>
 c82:	7902                	ld	s2,32(sp)
 c84:	6a42                	ld	s4,16(sp)
 c86:	6aa2                	ld	s5,8(sp)
 c88:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 c8a:	fae48de3          	beq	s1,a4,c44 <malloc+0x78>
        p->s.size -= nunits;
 c8e:	4137073b          	subw	a4,a4,s3
 c92:	c798                	sw	a4,8(a5)
        p += p->s.size;
 c94:	02071693          	slli	a3,a4,0x20
 c98:	01c6d713          	srli	a4,a3,0x1c
 c9c:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 c9e:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 ca2:	00001717          	auipc	a4,0x1
 ca6:	36a73323          	sd	a0,870(a4) # 2008 <freep>
      return (void *)(p + 1);
 caa:	01078513          	addi	a0,a5,16
  }
}
 cae:	70e2                	ld	ra,56(sp)
 cb0:	7442                	ld	s0,48(sp)
 cb2:	74a2                	ld	s1,40(sp)
 cb4:	69e2                	ld	s3,24(sp)
 cb6:	6121                	addi	sp,sp,64
 cb8:	8082                	ret
 cba:	7902                	ld	s2,32(sp)
 cbc:	6a42                	ld	s4,16(sp)
 cbe:	6aa2                	ld	s5,8(sp)
 cc0:	6b02                	ld	s6,0(sp)
 cc2:	b7f5                	j	cae <malloc+0xe2>
