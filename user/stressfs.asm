
user/_stressfs:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:
#include "kernel/fs.h"
#include "kernel/fcntl.h"

int
main(int argc, char *argv[])
{
   0:	dd010113          	addi	sp,sp,-560
   4:	22113423          	sd	ra,552(sp)
   8:	22813023          	sd	s0,544(sp)
   c:	20913c23          	sd	s1,536(sp)
  10:	21213823          	sd	s2,528(sp)
  14:	1c00                	addi	s0,sp,560
  int fd, i;
  char path[] = "stressfs0";
  16:	00001797          	auipc	a5,0x1
  1a:	d0a78793          	addi	a5,a5,-758 # d20 <malloc+0x132>
  1e:	6398                	ld	a4,0(a5)
  20:	fce43823          	sd	a4,-48(s0)
  24:	0087d783          	lhu	a5,8(a5)
  28:	fcf41c23          	sh	a5,-40(s0)
  char data[512];

  printf("stressfs starting\n");
  2c:	00001517          	auipc	a0,0x1
  30:	cc450513          	addi	a0,a0,-828 # cf0 <malloc+0x102>
  34:	307000ef          	jal	b3a <printf>
  memset(data, 'a', sizeof(data));
  38:	20000613          	li	a2,512
  3c:	06100593          	li	a1,97
  40:	dd040513          	addi	a0,s0,-560
  44:	484000ef          	jal	4c8 <memset>

  for (i = 0; i < 4; i++)
  48:	4481                	li	s1,0
  4a:	4911                	li	s2,4
    if (fork() > 0)
  4c:	686000ef          	jal	6d2 <fork>
  50:	00a04563          	bgtz	a0,5a <main+0x5a>
  for (i = 0; i < 4; i++)
  54:	2485                	addiw	s1,s1,1
  56:	ff249be3          	bne	s1,s2,4c <main+0x4c>
      break;

  printf("write %d\n", i);
  5a:	85a6                	mv	a1,s1
  5c:	00001517          	auipc	a0,0x1
  60:	cac50513          	addi	a0,a0,-852 # d08 <malloc+0x11a>
  64:	2d7000ef          	jal	b3a <printf>

  path[8] += i;
  68:	fd844783          	lbu	a5,-40(s0)
  6c:	9fa5                	addw	a5,a5,s1
  6e:	fcf40c23          	sb	a5,-40(s0)
  fd = open(path, O_CREATE | O_RDWR);
  72:	20200593          	li	a1,514
  76:	fd040513          	addi	a0,s0,-48
  7a:	6a0000ef          	jal	71a <open>
  7e:	892a                	mv	s2,a0
  80:	44d1                	li	s1,20
  for (i = 0; i < 20; i++) {
    // printf(fd, "%d\n", i);
    write(fd, data, sizeof(data));
  82:	20000613          	li	a2,512
  86:	dd040593          	addi	a1,s0,-560
  8a:	854a                	mv	a0,s2
  8c:	66e000ef          	jal	6fa <write>
  for (i = 0; i < 20; i++) {
  90:	34fd                	addiw	s1,s1,-1
  92:	f8e5                	bnez	s1,82 <main+0x82>
  }
  close(fd);
  94:	854a                	mv	a0,s2
  96:	66c000ef          	jal	702 <close>

  printf("read\n");
  9a:	00001517          	auipc	a0,0x1
  9e:	c7e50513          	addi	a0,a0,-898 # d18 <malloc+0x12a>
  a2:	299000ef          	jal	b3a <printf>

  fd = open(path, O_RDONLY);
  a6:	4581                	li	a1,0
  a8:	fd040513          	addi	a0,s0,-48
  ac:	66e000ef          	jal	71a <open>
  b0:	892a                	mv	s2,a0
  b2:	44d1                	li	s1,20
  for (i = 0; i < 20; i++)
    read(fd, data, sizeof(data));
  b4:	20000613          	li	a2,512
  b8:	dd040593          	addi	a1,s0,-560
  bc:	854a                	mv	a0,s2
  be:	634000ef          	jal	6f2 <read>
  for (i = 0; i < 20; i++)
  c2:	34fd                	addiw	s1,s1,-1
  c4:	f8e5                	bnez	s1,b4 <main+0xb4>
  close(fd);
  c6:	854a                	mv	a0,s2
  c8:	63a000ef          	jal	702 <close>

  wait(0);
  cc:	4501                	li	a0,0
  ce:	614000ef          	jal	6e2 <wait>

  exit(0);
  d2:	4501                	li	a0,0
  d4:	606000ef          	jal	6da <exit>

00000000000000d8 <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
  d8:	1141                	addi	sp,sp,-16
  da:	e422                	sd	s0,8(sp)
  dc:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
  de:	00004797          	auipc	a5,0x4
  e2:	fa07ad23          	sw	zero,-70(a5) # 4098 <threads+0x2088>
  e6:	00006797          	auipc	a5,0x6
  ea:	0207ad23          	sw	zero,58(a5) # 6120 <threads+0x4110>
  ee:	00008797          	auipc	a5,0x8
  f2:	0a07ad23          	sw	zero,186(a5) # 81a8 <threads+0x6198>
  f6:	0000a797          	auipc	a5,0xa
  fa:	1207ad23          	sw	zero,314(a5) # a230 <threads+0x8220>
  fe:	0000c797          	auipc	a5,0xc
 102:	1a07ad23          	sw	zero,442(a5) # c2b8 <threads+0xa2a8>
 106:	0000e797          	auipc	a5,0xe
 10a:	2207ad23          	sw	zero,570(a5) # e340 <threads+0xc330>
 10e:	00010797          	auipc	a5,0x10
 112:	2a07ad23          	sw	zero,698(a5) # 103c8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
 116:	4785                	li	a5,1
 118:	00002717          	auipc	a4,0x2
 11c:	eef72c23          	sw	a5,-264(a4) # 2010 <threads>
  current_tid = 0;
 120:	00002797          	auipc	a5,0x2
 124:	ee07a023          	sw	zero,-288(a5) # 2000 <current_tid>
}
 128:	6422                	ld	s0,8(sp)
 12a:	0141                	addi	sp,sp,16
 12c:	8082                	ret

000000000000012e <thread_self>:

int
thread_self(void)
{
 12e:	1141                	addi	sp,sp,-16
 130:	e422                	sd	s0,8(sp)
 132:	0800                	addi	s0,sp,16
  return current_tid;
}
 134:	00002517          	auipc	a0,0x2
 138:	ecc52503          	lw	a0,-308(a0) # 2000 <current_tid>
 13c:	6422                	ld	s0,8(sp)
 13e:	0141                	addi	sp,sp,16
 140:	8082                	ret

0000000000000142 <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
 142:	7139                	addi	sp,sp,-64
 144:	fc06                	sd	ra,56(sp)
 146:	f822                	sd	s0,48(sp)
 148:	f426                	sd	s1,40(sp)
 14a:	f04a                	sd	s2,32(sp)
 14c:	ec4e                	sd	s3,24(sp)
 14e:	e852                	sd	s4,16(sp)
 150:	e456                	sd	s5,8(sp)
 152:	e05a                	sd	s6,0(sp)
 154:	0080                	addi	s0,sp,64
 156:	8aaa                	mv	s5,a0
 158:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
 15a:	00004797          	auipc	a5,0x4
 15e:	f3e78793          	addi	a5,a5,-194 # 4098 <threads+0x2088>
 162:	4485                	li	s1,1
 164:	6689                	lui	a3,0x2
 166:	08868693          	addi	a3,a3,136 # 2088 <threads+0x78>
 16a:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
 16c:	4398                	lw	a4,0(a5)
 16e:	c719                	beqz	a4,17c <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
 170:	2485                	addiw	s1,s1,1
 172:	97b6                	add	a5,a5,a3
 174:	fec49ce3          	bne	s1,a2,16c <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 178:	54fd                	li	s1,-1
 17a:	a0b9                	j	1c8 <thread_create+0x86>
  if (tid < 0) {
 17c:	0604c163          	bltz	s1,1de <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 180:	6989                	lui	s3,0x2
 182:	08898993          	addi	s3,s3,136 # 2088 <threads+0x78>
 186:	03348933          	mul	s2,s1,s3
 18a:	00890513          	addi	a0,s2,8
 18e:	00002a17          	auipc	s4,0x2
 192:	e82a0a13          	addi	s4,s4,-382 # 2010 <threads>
 196:	07000613          	li	a2,112
 19a:	4581                	li	a1,0
 19c:	9552                	add	a0,a0,s4
 19e:	32a000ef          	jal	4c8 <memset>
  t->fn = fn;
 1a2:	012a07b3          	add	a5,s4,s2
 1a6:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 1aa:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 1ae:	994e                	add	s2,s2,s3
 1b0:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 1b2:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 1b6:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 1ba:	00000717          	auipc	a4,0x0
 1be:	12070713          	addi	a4,a4,288 # 2da <thread_entry>
 1c2:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 1c4:	4709                	li	a4,2
 1c6:	c398                	sw	a4,0(a5)

  return tid;
}
 1c8:	8526                	mv	a0,s1
 1ca:	70e2                	ld	ra,56(sp)
 1cc:	7442                	ld	s0,48(sp)
 1ce:	74a2                	ld	s1,40(sp)
 1d0:	7902                	ld	s2,32(sp)
 1d2:	69e2                	ld	s3,24(sp)
 1d4:	6a42                	ld	s4,16(sp)
 1d6:	6aa2                	ld	s5,8(sp)
 1d8:	6b02                	ld	s6,0(sp)
 1da:	6121                	addi	sp,sp,64
 1dc:	8082                	ret
    return -1;
 1de:	54fd                	li	s1,-1
 1e0:	b7e5                	j	1c8 <thread_create+0x86>

00000000000001e2 <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 1e2:	00002817          	auipc	a6,0x2
 1e6:	e1e82803          	lw	a6,-482(a6) # 2000 <current_tid>
 1ea:	0018071b          	addiw	a4,a6,1
 1ee:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 1f2:	00002897          	auipc	a7,0x2
 1f6:	e1e88893          	addi	a7,a7,-482 # 2010 <threads>
 1fa:	6609                	lui	a2,0x2
 1fc:	08860613          	addi	a2,a2,136 # 2088 <threads+0x78>
 200:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 202:	41f7569b          	sraiw	a3,a4,0x1f
 206:	01d6d69b          	srliw	a3,a3,0x1d
 20a:	00e687bb          	addw	a5,a3,a4
 20e:	8b9d                	andi	a5,a5,7
 210:	9f95                	subw	a5,a5,a3
 212:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 216:	02c586b3          	mul	a3,a1,a2
 21a:	96c6                	add	a3,a3,a7
 21c:	4294                	lw	a3,0(a3)
 21e:	00a68663          	beq	a3,a0,22a <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 222:	2705                	addiw	a4,a4,1
 224:	fc671fe3          	bne	a4,t1,202 <thread_yield+0x20>
 228:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 22a:	0605ce63          	bltz	a1,2a6 <thread_yield+0xc4>
{
 22e:	1141                	addi	sp,sp,-16
 230:	e406                	sd	ra,8(sp)
 232:	e022                	sd	s0,0(sp)
 234:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 236:	6709                	lui	a4,0x2
 238:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 23c:	02e80733          	mul	a4,a6,a4
 240:	00002697          	auipc	a3,0x2
 244:	dd068693          	addi	a3,a3,-560 # 2010 <threads>
 248:	9736                	add	a4,a4,a3
 24a:	4314                	lw	a3,0(a4)
 24c:	4705                	li	a4,1
 24e:	02e68f63          	beq	a3,a4,28c <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 252:	00002517          	auipc	a0,0x2
 256:	dbe50513          	addi	a0,a0,-578 # 2010 <threads>
 25a:	6709                	lui	a4,0x2
 25c:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 260:	02e585b3          	mul	a1,a1,a4
 264:	00b506b3          	add	a3,a0,a1
 268:	4605                	li	a2,1
 26a:	c290                	sw	a2,0(a3)
  current_tid = next;
 26c:	00002697          	auipc	a3,0x2
 270:	d8f6aa23          	sw	a5,-620(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 274:	05a1                	addi	a1,a1,8
 276:	02e80833          	mul	a6,a6,a4
 27a:	0821                	addi	a6,a6,8
 27c:	95aa                	add	a1,a1,a0
 27e:	9542                	add	a0,a0,a6
 280:	15c000ef          	jal	3dc <thread_switch>
}
 284:	60a2                	ld	ra,8(sp)
 286:	6402                	ld	s0,0(sp)
 288:	0141                	addi	sp,sp,16
 28a:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 28c:	6709                	lui	a4,0x2
 28e:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 292:	02e80733          	mul	a4,a6,a4
 296:	00002697          	auipc	a3,0x2
 29a:	d7a68693          	addi	a3,a3,-646 # 2010 <threads>
 29e:	9736                	add	a4,a4,a3
 2a0:	4689                	li	a3,2
 2a2:	c314                	sw	a3,0(a4)
 2a4:	b77d                	j	252 <thread_yield+0x70>
 2a6:	8082                	ret

00000000000002a8 <thread_exit>:

void
thread_exit(void)
{
 2a8:	1141                	addi	sp,sp,-16
 2aa:	e406                	sd	ra,8(sp)
 2ac:	e022                	sd	s0,0(sp)
 2ae:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 2b0:	00002717          	auipc	a4,0x2
 2b4:	d5072703          	lw	a4,-688(a4) # 2000 <current_tid>
 2b8:	6789                	lui	a5,0x2
 2ba:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 2be:	02f70733          	mul	a4,a4,a5
 2c2:	00002797          	auipc	a5,0x2
 2c6:	d4e78793          	addi	a5,a5,-690 # 2010 <threads>
 2ca:	97ba                	add	a5,a5,a4
 2cc:	470d                	li	a4,3
 2ce:	c398                	sw	a4,0(a5)
  thread_yield();
 2d0:	f13ff0ef          	jal	1e2 <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 2d4:	4501                	li	a0,0
 2d6:	404000ef          	jal	6da <exit>

00000000000002da <thread_entry>:
{
 2da:	1141                	addi	sp,sp,-16
 2dc:	e406                	sd	ra,8(sp)
 2de:	e022                	sd	s0,0(sp)
 2e0:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 2e2:	00002717          	auipc	a4,0x2
 2e6:	d1e72703          	lw	a4,-738(a4) # 2000 <current_tid>
  t->fn(t->arg);
 2ea:	6789                	lui	a5,0x2
 2ec:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 2f0:	02f70733          	mul	a4,a4,a5
 2f4:	00002797          	auipc	a5,0x2
 2f8:	d1c78793          	addi	a5,a5,-740 # 2010 <threads>
 2fc:	97ba                	add	a5,a5,a4
 2fe:	7fb8                	ld	a4,120(a5)
 300:	63c8                	ld	a0,128(a5)
 302:	9702                	jalr	a4
  thread_exit();
 304:	fa5ff0ef          	jal	2a8 <thread_exit>

0000000000000308 <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 308:	479d                	li	a5,7
 30a:	08a7e363          	bltu	a5,a0,390 <thread_join+0x88>
{
 30e:	7179                	addi	sp,sp,-48
 310:	f406                	sd	ra,40(sp)
 312:	f022                	sd	s0,32(sp)
 314:	e44e                	sd	s3,8(sp)
 316:	1800                	addi	s0,sp,48
 318:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 31a:	00002797          	auipc	a5,0x2
 31e:	ce67a783          	lw	a5,-794(a5) # 2000 <current_tid>
 322:	06a78963          	beq	a5,a0,394 <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 326:	6789                	lui	a5,0x2
 328:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 32c:	02f507b3          	mul	a5,a0,a5
 330:	00002717          	auipc	a4,0x2
 334:	ce070713          	addi	a4,a4,-800 # 2010 <threads>
 338:	97ba                	add	a5,a5,a4
 33a:	439c                	lw	a5,0(a5)
 33c:	cfb1                	beqz	a5,398 <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 33e:	470d                	li	a4,3
 340:	02e78663          	beq	a5,a4,36c <thread_join+0x64>
 344:	ec26                	sd	s1,24(sp)
 346:	e84a                	sd	s2,16(sp)
 348:	6789                	lui	a5,0x2
 34a:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 34e:	02f507b3          	mul	a5,a0,a5
 352:	00002497          	auipc	s1,0x2
 356:	cbe48493          	addi	s1,s1,-834 # 2010 <threads>
 35a:	94be                	add	s1,s1,a5
 35c:	490d                	li	s2,3
    thread_yield();
 35e:	e85ff0ef          	jal	1e2 <thread_yield>
  while (threads[tid].state != T_EXITED) {
 362:	409c                	lw	a5,0(s1)
 364:	ff279de3          	bne	a5,s2,35e <thread_join+0x56>
 368:	64e2                	ld	s1,24(sp)
 36a:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 36c:	6789                	lui	a5,0x2
 36e:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 372:	02f989b3          	mul	s3,s3,a5
 376:	00002797          	auipc	a5,0x2
 37a:	c9a78793          	addi	a5,a5,-870 # 2010 <threads>
 37e:	97ce                	add	a5,a5,s3
 380:	0007a023          	sw	zero,0(a5)
  return 0;
 384:	4501                	li	a0,0
}
 386:	70a2                	ld	ra,40(sp)
 388:	7402                	ld	s0,32(sp)
 38a:	69a2                	ld	s3,8(sp)
 38c:	6145                	addi	sp,sp,48
 38e:	8082                	ret
    return -1;
 390:	557d                	li	a0,-1
}
 392:	8082                	ret
    return -1;
 394:	557d                	li	a0,-1
 396:	bfc5                	j	386 <thread_join+0x7e>
    return -1;
 398:	557d                	li	a0,-1
 39a:	b7f5                	j	386 <thread_join+0x7e>

000000000000039c <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 39c:	1101                	addi	sp,sp,-32
 39e:	ec06                	sd	ra,24(sp)
 3a0:	e822                	sd	s0,16(sp)
 3a2:	e426                	sd	s1,8(sp)
 3a4:	e04a                	sd	s2,0(sp)
 3a6:	1000                	addi	s0,sp,32
 3a8:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 3aa:	4905                	li	s2,1
 3ac:	a019                	j	3b2 <mutex_lock+0x16>
    thread_yield();
 3ae:	e35ff0ef          	jal	1e2 <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 3b2:	87ca                	mv	a5,s2
 3b4:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 3b8:	2781                	sext.w	a5,a5
 3ba:	fbf5                	bnez	a5,3ae <mutex_lock+0x12>
  }
}
 3bc:	60e2                	ld	ra,24(sp)
 3be:	6442                	ld	s0,16(sp)
 3c0:	64a2                	ld	s1,8(sp)
 3c2:	6902                	ld	s2,0(sp)
 3c4:	6105                	addi	sp,sp,32
 3c6:	8082                	ret

00000000000003c8 <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 3c8:	1141                	addi	sp,sp,-16
 3ca:	e422                	sd	s0,8(sp)
 3cc:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 3ce:	0310000f          	fence	rw,w
 3d2:	00052023          	sw	zero,0(a0)
}
 3d6:	6422                	ld	s0,8(sp)
 3d8:	0141                	addi	sp,sp,16
 3da:	8082                	ret

00000000000003dc <thread_switch>:
 3dc:	00153023          	sd	ra,0(a0)
 3e0:	00253423          	sd	sp,8(a0)
 3e4:	e900                	sd	s0,16(a0)
 3e6:	ed04                	sd	s1,24(a0)
 3e8:	03253023          	sd	s2,32(a0)
 3ec:	03353423          	sd	s3,40(a0)
 3f0:	03453823          	sd	s4,48(a0)
 3f4:	03553c23          	sd	s5,56(a0)
 3f8:	05653023          	sd	s6,64(a0)
 3fc:	05753423          	sd	s7,72(a0)
 400:	05853823          	sd	s8,80(a0)
 404:	05953c23          	sd	s9,88(a0)
 408:	07a53023          	sd	s10,96(a0)
 40c:	07b53423          	sd	s11,104(a0)
 410:	0005b083          	ld	ra,0(a1)
 414:	0085b103          	ld	sp,8(a1)
 418:	6980                	ld	s0,16(a1)
 41a:	6d84                	ld	s1,24(a1)
 41c:	0205b903          	ld	s2,32(a1)
 420:	0285b983          	ld	s3,40(a1)
 424:	0305ba03          	ld	s4,48(a1)
 428:	0385ba83          	ld	s5,56(a1)
 42c:	0405bb03          	ld	s6,64(a1)
 430:	0485bb83          	ld	s7,72(a1)
 434:	0505bc03          	ld	s8,80(a1)
 438:	0585bc83          	ld	s9,88(a1)
 43c:	0605bd03          	ld	s10,96(a1)
 440:	0685bd83          	ld	s11,104(a1)
 444:	8082                	ret

0000000000000446 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 446:	1141                	addi	sp,sp,-16
 448:	e406                	sd	ra,8(sp)
 44a:	e022                	sd	s0,0(sp)
 44c:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 44e:	bb3ff0ef          	jal	0 <main>
  exit(r);
 452:	288000ef          	jal	6da <exit>

0000000000000456 <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 456:	1141                	addi	sp,sp,-16
 458:	e422                	sd	s0,8(sp)
 45a:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 45c:	87aa                	mv	a5,a0
 45e:	0585                	addi	a1,a1,1
 460:	0785                	addi	a5,a5,1
 462:	fff5c703          	lbu	a4,-1(a1)
 466:	fee78fa3          	sb	a4,-1(a5)
 46a:	fb75                	bnez	a4,45e <strcpy+0x8>
    ;
  return os;
}
 46c:	6422                	ld	s0,8(sp)
 46e:	0141                	addi	sp,sp,16
 470:	8082                	ret

0000000000000472 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 472:	1141                	addi	sp,sp,-16
 474:	e422                	sd	s0,8(sp)
 476:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 478:	00054783          	lbu	a5,0(a0)
 47c:	cb91                	beqz	a5,490 <strcmp+0x1e>
 47e:	0005c703          	lbu	a4,0(a1)
 482:	00f71763          	bne	a4,a5,490 <strcmp+0x1e>
    p++, q++;
 486:	0505                	addi	a0,a0,1
 488:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 48a:	00054783          	lbu	a5,0(a0)
 48e:	fbe5                	bnez	a5,47e <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 490:	0005c503          	lbu	a0,0(a1)
}
 494:	40a7853b          	subw	a0,a5,a0
 498:	6422                	ld	s0,8(sp)
 49a:	0141                	addi	sp,sp,16
 49c:	8082                	ret

000000000000049e <strlen>:

uint
strlen(const char *s)
{
 49e:	1141                	addi	sp,sp,-16
 4a0:	e422                	sd	s0,8(sp)
 4a2:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 4a4:	00054783          	lbu	a5,0(a0)
 4a8:	cf91                	beqz	a5,4c4 <strlen+0x26>
 4aa:	0505                	addi	a0,a0,1
 4ac:	87aa                	mv	a5,a0
 4ae:	86be                	mv	a3,a5
 4b0:	0785                	addi	a5,a5,1
 4b2:	fff7c703          	lbu	a4,-1(a5)
 4b6:	ff65                	bnez	a4,4ae <strlen+0x10>
 4b8:	40a6853b          	subw	a0,a3,a0
 4bc:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 4be:	6422                	ld	s0,8(sp)
 4c0:	0141                	addi	sp,sp,16
 4c2:	8082                	ret
  for (n = 0; s[n]; n++)
 4c4:	4501                	li	a0,0
 4c6:	bfe5                	j	4be <strlen+0x20>

00000000000004c8 <memset>:

void *
memset(void *dst, int c, uint n)
{
 4c8:	1141                	addi	sp,sp,-16
 4ca:	e422                	sd	s0,8(sp)
 4cc:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 4ce:	ca19                	beqz	a2,4e4 <memset+0x1c>
 4d0:	87aa                	mv	a5,a0
 4d2:	1602                	slli	a2,a2,0x20
 4d4:	9201                	srli	a2,a2,0x20
 4d6:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 4da:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 4de:	0785                	addi	a5,a5,1
 4e0:	fee79de3          	bne	a5,a4,4da <memset+0x12>
  }
  return dst;
}
 4e4:	6422                	ld	s0,8(sp)
 4e6:	0141                	addi	sp,sp,16
 4e8:	8082                	ret

00000000000004ea <strchr>:

char *
strchr(const char *s, char c)
{
 4ea:	1141                	addi	sp,sp,-16
 4ec:	e422                	sd	s0,8(sp)
 4ee:	0800                	addi	s0,sp,16
  for (; *s; s++)
 4f0:	00054783          	lbu	a5,0(a0)
 4f4:	cb99                	beqz	a5,50a <strchr+0x20>
    if (*s == c)
 4f6:	00f58763          	beq	a1,a5,504 <strchr+0x1a>
  for (; *s; s++)
 4fa:	0505                	addi	a0,a0,1
 4fc:	00054783          	lbu	a5,0(a0)
 500:	fbfd                	bnez	a5,4f6 <strchr+0xc>
      return (char *)s;
  return 0;
 502:	4501                	li	a0,0
}
 504:	6422                	ld	s0,8(sp)
 506:	0141                	addi	sp,sp,16
 508:	8082                	ret
  return 0;
 50a:	4501                	li	a0,0
 50c:	bfe5                	j	504 <strchr+0x1a>

000000000000050e <gets>:

char *
gets(char *buf, int max)
{
 50e:	711d                	addi	sp,sp,-96
 510:	ec86                	sd	ra,88(sp)
 512:	e8a2                	sd	s0,80(sp)
 514:	e4a6                	sd	s1,72(sp)
 516:	e0ca                	sd	s2,64(sp)
 518:	fc4e                	sd	s3,56(sp)
 51a:	f852                	sd	s4,48(sp)
 51c:	f456                	sd	s5,40(sp)
 51e:	f05a                	sd	s6,32(sp)
 520:	ec5e                	sd	s7,24(sp)
 522:	1080                	addi	s0,sp,96
 524:	8baa                	mv	s7,a0
 526:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 528:	892a                	mv	s2,a0
 52a:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 52c:	4aa9                	li	s5,10
 52e:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 530:	89a6                	mv	s3,s1
 532:	2485                	addiw	s1,s1,1
 534:	0344d663          	bge	s1,s4,560 <gets+0x52>
    cc = read(0, &c, 1);
 538:	4605                	li	a2,1
 53a:	faf40593          	addi	a1,s0,-81
 53e:	4501                	li	a0,0
 540:	1b2000ef          	jal	6f2 <read>
    if (cc < 1)
 544:	00a05e63          	blez	a0,560 <gets+0x52>
    buf[i++] = c;
 548:	faf44783          	lbu	a5,-81(s0)
 54c:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 550:	01578763          	beq	a5,s5,55e <gets+0x50>
 554:	0905                	addi	s2,s2,1
 556:	fd679de3          	bne	a5,s6,530 <gets+0x22>
    buf[i++] = c;
 55a:	89a6                	mv	s3,s1
 55c:	a011                	j	560 <gets+0x52>
 55e:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 560:	99de                	add	s3,s3,s7
 562:	00098023          	sb	zero,0(s3)
  return buf;
}
 566:	855e                	mv	a0,s7
 568:	60e6                	ld	ra,88(sp)
 56a:	6446                	ld	s0,80(sp)
 56c:	64a6                	ld	s1,72(sp)
 56e:	6906                	ld	s2,64(sp)
 570:	79e2                	ld	s3,56(sp)
 572:	7a42                	ld	s4,48(sp)
 574:	7aa2                	ld	s5,40(sp)
 576:	7b02                	ld	s6,32(sp)
 578:	6be2                	ld	s7,24(sp)
 57a:	6125                	addi	sp,sp,96
 57c:	8082                	ret

000000000000057e <stat>:

int
stat(const char *n, struct stat *st)
{
 57e:	1101                	addi	sp,sp,-32
 580:	ec06                	sd	ra,24(sp)
 582:	e822                	sd	s0,16(sp)
 584:	e04a                	sd	s2,0(sp)
 586:	1000                	addi	s0,sp,32
 588:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 58a:	4581                	li	a1,0
 58c:	18e000ef          	jal	71a <open>
  if (fd < 0)
 590:	02054263          	bltz	a0,5b4 <stat+0x36>
 594:	e426                	sd	s1,8(sp)
 596:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 598:	85ca                	mv	a1,s2
 59a:	198000ef          	jal	732 <fstat>
 59e:	892a                	mv	s2,a0
  close(fd);
 5a0:	8526                	mv	a0,s1
 5a2:	160000ef          	jal	702 <close>
  return r;
 5a6:	64a2                	ld	s1,8(sp)
}
 5a8:	854a                	mv	a0,s2
 5aa:	60e2                	ld	ra,24(sp)
 5ac:	6442                	ld	s0,16(sp)
 5ae:	6902                	ld	s2,0(sp)
 5b0:	6105                	addi	sp,sp,32
 5b2:	8082                	ret
    return -1;
 5b4:	597d                	li	s2,-1
 5b6:	bfcd                	j	5a8 <stat+0x2a>

00000000000005b8 <atoi>:

int
atoi(const char *s)
{
 5b8:	1141                	addi	sp,sp,-16
 5ba:	e422                	sd	s0,8(sp)
 5bc:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 5be:	00054683          	lbu	a3,0(a0)
 5c2:	fd06879b          	addiw	a5,a3,-48
 5c6:	0ff7f793          	zext.b	a5,a5
 5ca:	4625                	li	a2,9
 5cc:	02f66863          	bltu	a2,a5,5fc <atoi+0x44>
 5d0:	872a                	mv	a4,a0
  n = 0;
 5d2:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 5d4:	0705                	addi	a4,a4,1
 5d6:	0025179b          	slliw	a5,a0,0x2
 5da:	9fa9                	addw	a5,a5,a0
 5dc:	0017979b          	slliw	a5,a5,0x1
 5e0:	9fb5                	addw	a5,a5,a3
 5e2:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 5e6:	00074683          	lbu	a3,0(a4)
 5ea:	fd06879b          	addiw	a5,a3,-48
 5ee:	0ff7f793          	zext.b	a5,a5
 5f2:	fef671e3          	bgeu	a2,a5,5d4 <atoi+0x1c>
  return n;
}
 5f6:	6422                	ld	s0,8(sp)
 5f8:	0141                	addi	sp,sp,16
 5fa:	8082                	ret
  n = 0;
 5fc:	4501                	li	a0,0
 5fe:	bfe5                	j	5f6 <atoi+0x3e>

0000000000000600 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 600:	1141                	addi	sp,sp,-16
 602:	e422                	sd	s0,8(sp)
 604:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 606:	02b57463          	bgeu	a0,a1,62e <memmove+0x2e>
    while (n-- > 0)
 60a:	00c05f63          	blez	a2,628 <memmove+0x28>
 60e:	1602                	slli	a2,a2,0x20
 610:	9201                	srli	a2,a2,0x20
 612:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 616:	872a                	mv	a4,a0
      *dst++ = *src++;
 618:	0585                	addi	a1,a1,1
 61a:	0705                	addi	a4,a4,1
 61c:	fff5c683          	lbu	a3,-1(a1)
 620:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 624:	fef71ae3          	bne	a4,a5,618 <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 628:	6422                	ld	s0,8(sp)
 62a:	0141                	addi	sp,sp,16
 62c:	8082                	ret
    dst += n;
 62e:	00c50733          	add	a4,a0,a2
    src += n;
 632:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 634:	fec05ae3          	blez	a2,628 <memmove+0x28>
 638:	fff6079b          	addiw	a5,a2,-1
 63c:	1782                	slli	a5,a5,0x20
 63e:	9381                	srli	a5,a5,0x20
 640:	fff7c793          	not	a5,a5
 644:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 646:	15fd                	addi	a1,a1,-1
 648:	177d                	addi	a4,a4,-1
 64a:	0005c683          	lbu	a3,0(a1)
 64e:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 652:	fee79ae3          	bne	a5,a4,646 <memmove+0x46>
 656:	bfc9                	j	628 <memmove+0x28>

0000000000000658 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 658:	1141                	addi	sp,sp,-16
 65a:	e422                	sd	s0,8(sp)
 65c:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 65e:	ca05                	beqz	a2,68e <memcmp+0x36>
 660:	fff6069b          	addiw	a3,a2,-1
 664:	1682                	slli	a3,a3,0x20
 666:	9281                	srli	a3,a3,0x20
 668:	0685                	addi	a3,a3,1
 66a:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 66c:	00054783          	lbu	a5,0(a0)
 670:	0005c703          	lbu	a4,0(a1)
 674:	00e79863          	bne	a5,a4,684 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 678:	0505                	addi	a0,a0,1
    p2++;
 67a:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 67c:	fed518e3          	bne	a0,a3,66c <memcmp+0x14>
  }
  return 0;
 680:	4501                	li	a0,0
 682:	a019                	j	688 <memcmp+0x30>
      return *p1 - *p2;
 684:	40e7853b          	subw	a0,a5,a4
}
 688:	6422                	ld	s0,8(sp)
 68a:	0141                	addi	sp,sp,16
 68c:	8082                	ret
  return 0;
 68e:	4501                	li	a0,0
 690:	bfe5                	j	688 <memcmp+0x30>

0000000000000692 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 692:	1141                	addi	sp,sp,-16
 694:	e406                	sd	ra,8(sp)
 696:	e022                	sd	s0,0(sp)
 698:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 69a:	f67ff0ef          	jal	600 <memmove>
}
 69e:	60a2                	ld	ra,8(sp)
 6a0:	6402                	ld	s0,0(sp)
 6a2:	0141                	addi	sp,sp,16
 6a4:	8082                	ret

00000000000006a6 <sbrk>:

char *
sbrk(int n)
{
 6a6:	1141                	addi	sp,sp,-16
 6a8:	e406                	sd	ra,8(sp)
 6aa:	e022                	sd	s0,0(sp)
 6ac:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 6ae:	4585                	li	a1,1
 6b0:	0b2000ef          	jal	762 <sys_sbrk>
}
 6b4:	60a2                	ld	ra,8(sp)
 6b6:	6402                	ld	s0,0(sp)
 6b8:	0141                	addi	sp,sp,16
 6ba:	8082                	ret

00000000000006bc <sbrklazy>:

char *
sbrklazy(int n)
{
 6bc:	1141                	addi	sp,sp,-16
 6be:	e406                	sd	ra,8(sp)
 6c0:	e022                	sd	s0,0(sp)
 6c2:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 6c4:	4589                	li	a1,2
 6c6:	09c000ef          	jal	762 <sys_sbrk>
}
 6ca:	60a2                	ld	ra,8(sp)
 6cc:	6402                	ld	s0,0(sp)
 6ce:	0141                	addi	sp,sp,16
 6d0:	8082                	ret

00000000000006d2 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 6d2:	4885                	li	a7,1
 ecall
 6d4:	00000073          	ecall
 ret
 6d8:	8082                	ret

00000000000006da <exit>:
.global exit
exit:
 li a7, SYS_exit
 6da:	4889                	li	a7,2
 ecall
 6dc:	00000073          	ecall
 ret
 6e0:	8082                	ret

00000000000006e2 <wait>:
.global wait
wait:
 li a7, SYS_wait
 6e2:	488d                	li	a7,3
 ecall
 6e4:	00000073          	ecall
 ret
 6e8:	8082                	ret

00000000000006ea <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 6ea:	4891                	li	a7,4
 ecall
 6ec:	00000073          	ecall
 ret
 6f0:	8082                	ret

00000000000006f2 <read>:
.global read
read:
 li a7, SYS_read
 6f2:	4895                	li	a7,5
 ecall
 6f4:	00000073          	ecall
 ret
 6f8:	8082                	ret

00000000000006fa <write>:
.global write
write:
 li a7, SYS_write
 6fa:	48c1                	li	a7,16
 ecall
 6fc:	00000073          	ecall
 ret
 700:	8082                	ret

0000000000000702 <close>:
.global close
close:
 li a7, SYS_close
 702:	48d5                	li	a7,21
 ecall
 704:	00000073          	ecall
 ret
 708:	8082                	ret

000000000000070a <kill>:
.global kill
kill:
 li a7, SYS_kill
 70a:	4899                	li	a7,6
 ecall
 70c:	00000073          	ecall
 ret
 710:	8082                	ret

0000000000000712 <exec>:
.global exec
exec:
 li a7, SYS_exec
 712:	489d                	li	a7,7
 ecall
 714:	00000073          	ecall
 ret
 718:	8082                	ret

000000000000071a <open>:
.global open
open:
 li a7, SYS_open
 71a:	48bd                	li	a7,15
 ecall
 71c:	00000073          	ecall
 ret
 720:	8082                	ret

0000000000000722 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 722:	48c5                	li	a7,17
 ecall
 724:	00000073          	ecall
 ret
 728:	8082                	ret

000000000000072a <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 72a:	48c9                	li	a7,18
 ecall
 72c:	00000073          	ecall
 ret
 730:	8082                	ret

0000000000000732 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 732:	48a1                	li	a7,8
 ecall
 734:	00000073          	ecall
 ret
 738:	8082                	ret

000000000000073a <link>:
.global link
link:
 li a7, SYS_link
 73a:	48cd                	li	a7,19
 ecall
 73c:	00000073          	ecall
 ret
 740:	8082                	ret

0000000000000742 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 742:	48d1                	li	a7,20
 ecall
 744:	00000073          	ecall
 ret
 748:	8082                	ret

000000000000074a <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 74a:	48a5                	li	a7,9
 ecall
 74c:	00000073          	ecall
 ret
 750:	8082                	ret

0000000000000752 <dup>:
.global dup
dup:
 li a7, SYS_dup
 752:	48a9                	li	a7,10
 ecall
 754:	00000073          	ecall
 ret
 758:	8082                	ret

000000000000075a <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 75a:	48ad                	li	a7,11
 ecall
 75c:	00000073          	ecall
 ret
 760:	8082                	ret

0000000000000762 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 762:	48b1                	li	a7,12
 ecall
 764:	00000073          	ecall
 ret
 768:	8082                	ret

000000000000076a <pause>:
.global pause
pause:
 li a7, SYS_pause
 76a:	48b5                	li	a7,13
 ecall
 76c:	00000073          	ecall
 ret
 770:	8082                	ret

0000000000000772 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 772:	48b9                	li	a7,14
 ecall
 774:	00000073          	ecall
 ret
 778:	8082                	ret

000000000000077a <sync>:
.global sync
sync:
 li a7, SYS_sync
 77a:	48d9                	li	a7,22
 ecall
 77c:	00000073          	ecall
 ret
 780:	8082                	ret

0000000000000782 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 782:	48e5                	li	a7,25
 ecall
 784:	00000073          	ecall
 ret
 788:	8082                	ret

000000000000078a <trace>:
.global trace
trace:
 li a7, SYS_trace
 78a:	48f1                	li	a7,28
 ecall
 78c:	00000073          	ecall
 ret
 790:	8082                	ret

0000000000000792 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 792:	48e9                	li	a7,26
 ecall
 794:	00000073          	ecall
 ret
 798:	8082                	ret

000000000000079a <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 79a:	48ed                	li	a7,27
 ecall
 79c:	00000073          	ecall
 ret
 7a0:	8082                	ret

00000000000007a2 <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 7a2:	48dd                	li	a7,23
 ecall
 7a4:	00000073          	ecall
 ret
 7a8:	8082                	ret

00000000000007aa <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 7aa:	48e1                	li	a7,24
 ecall
 7ac:	00000073          	ecall
 ret
 7b0:	8082                	ret

00000000000007b2 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 7b2:	1101                	addi	sp,sp,-32
 7b4:	ec06                	sd	ra,24(sp)
 7b6:	e822                	sd	s0,16(sp)
 7b8:	1000                	addi	s0,sp,32
 7ba:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 7be:	4605                	li	a2,1
 7c0:	fef40593          	addi	a1,s0,-17
 7c4:	f37ff0ef          	jal	6fa <write>
}
 7c8:	60e2                	ld	ra,24(sp)
 7ca:	6442                	ld	s0,16(sp)
 7cc:	6105                	addi	sp,sp,32
 7ce:	8082                	ret

00000000000007d0 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 7d0:	715d                	addi	sp,sp,-80
 7d2:	e486                	sd	ra,72(sp)
 7d4:	e0a2                	sd	s0,64(sp)
 7d6:	f84a                	sd	s2,48(sp)
 7d8:	0880                	addi	s0,sp,80
 7da:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 7dc:	c299                	beqz	a3,7e2 <printint+0x12>
 7de:	0805c363          	bltz	a1,864 <printint+0x94>
  neg = 0;
 7e2:	4881                	li	a7,0
 7e4:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 7e8:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 7ea:	00000517          	auipc	a0,0x0
 7ee:	54e50513          	addi	a0,a0,1358 # d38 <digits>
 7f2:	883e                	mv	a6,a5
 7f4:	2785                	addiw	a5,a5,1
 7f6:	02c5f733          	remu	a4,a1,a2
 7fa:	972a                	add	a4,a4,a0
 7fc:	00074703          	lbu	a4,0(a4)
 800:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 804:	872e                	mv	a4,a1
 806:	02c5d5b3          	divu	a1,a1,a2
 80a:	0685                	addi	a3,a3,1
 80c:	fec773e3          	bgeu	a4,a2,7f2 <printint+0x22>
  if (neg)
 810:	00088b63          	beqz	a7,826 <printint+0x56>
    buf[i++] = '-';
 814:	fd078793          	addi	a5,a5,-48
 818:	97a2                	add	a5,a5,s0
 81a:	02d00713          	li	a4,45
 81e:	fee78423          	sb	a4,-24(a5)
 822:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 826:	02f05a63          	blez	a5,85a <printint+0x8a>
 82a:	fc26                	sd	s1,56(sp)
 82c:	f44e                	sd	s3,40(sp)
 82e:	fb840713          	addi	a4,s0,-72
 832:	00f704b3          	add	s1,a4,a5
 836:	fff70993          	addi	s3,a4,-1
 83a:	99be                	add	s3,s3,a5
 83c:	37fd                	addiw	a5,a5,-1
 83e:	1782                	slli	a5,a5,0x20
 840:	9381                	srli	a5,a5,0x20
 842:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 846:	fff4c583          	lbu	a1,-1(s1)
 84a:	854a                	mv	a0,s2
 84c:	f67ff0ef          	jal	7b2 <putc>
  while (--i >= 0)
 850:	14fd                	addi	s1,s1,-1
 852:	ff349ae3          	bne	s1,s3,846 <printint+0x76>
 856:	74e2                	ld	s1,56(sp)
 858:	79a2                	ld	s3,40(sp)
}
 85a:	60a6                	ld	ra,72(sp)
 85c:	6406                	ld	s0,64(sp)
 85e:	7942                	ld	s2,48(sp)
 860:	6161                	addi	sp,sp,80
 862:	8082                	ret
    x = -xx;
 864:	40b005b3          	neg	a1,a1
    neg = 1;
 868:	4885                	li	a7,1
    x = -xx;
 86a:	bfad                	j	7e4 <printint+0x14>

000000000000086c <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 86c:	711d                	addi	sp,sp,-96
 86e:	ec86                	sd	ra,88(sp)
 870:	e8a2                	sd	s0,80(sp)
 872:	e0ca                	sd	s2,64(sp)
 874:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 876:	0005c903          	lbu	s2,0(a1)
 87a:	28090663          	beqz	s2,b06 <vprintf+0x29a>
 87e:	e4a6                	sd	s1,72(sp)
 880:	fc4e                	sd	s3,56(sp)
 882:	f852                	sd	s4,48(sp)
 884:	f456                	sd	s5,40(sp)
 886:	f05a                	sd	s6,32(sp)
 888:	ec5e                	sd	s7,24(sp)
 88a:	e862                	sd	s8,16(sp)
 88c:	e466                	sd	s9,8(sp)
 88e:	8b2a                	mv	s6,a0
 890:	8a2e                	mv	s4,a1
 892:	8bb2                	mv	s7,a2
  state = 0;
 894:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 896:	4481                	li	s1,0
 898:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 89a:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 89e:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 8a2:	06c00c93          	li	s9,108
 8a6:	a005                	j	8c6 <vprintf+0x5a>
        putc(fd, c0);
 8a8:	85ca                	mv	a1,s2
 8aa:	855a                	mv	a0,s6
 8ac:	f07ff0ef          	jal	7b2 <putc>
 8b0:	a019                	j	8b6 <vprintf+0x4a>
    } else if (state == '%') {
 8b2:	03598263          	beq	s3,s5,8d6 <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 8b6:	2485                	addiw	s1,s1,1
 8b8:	8726                	mv	a4,s1
 8ba:	009a07b3          	add	a5,s4,s1
 8be:	0007c903          	lbu	s2,0(a5)
 8c2:	22090a63          	beqz	s2,af6 <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 8c6:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 8ca:	fe0994e3          	bnez	s3,8b2 <vprintf+0x46>
      if (c0 == '%') {
 8ce:	fd579de3          	bne	a5,s5,8a8 <vprintf+0x3c>
        state = '%';
 8d2:	89be                	mv	s3,a5
 8d4:	b7cd                	j	8b6 <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 8d6:	00ea06b3          	add	a3,s4,a4
 8da:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 8de:	8636                	mv	a2,a3
      if (c1)
 8e0:	c681                	beqz	a3,8e8 <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 8e2:	9752                	add	a4,a4,s4
 8e4:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 8e8:	05878363          	beq	a5,s8,92e <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 8ec:	05978d63          	beq	a5,s9,946 <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 8f0:	07500713          	li	a4,117
 8f4:	0ee78763          	beq	a5,a4,9e2 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 8f8:	07800713          	li	a4,120
 8fc:	12e78963          	beq	a5,a4,a2e <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 900:	07000713          	li	a4,112
 904:	14e78e63          	beq	a5,a4,a60 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 908:	06300713          	li	a4,99
 90c:	18e78e63          	beq	a5,a4,aa8 <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 910:	07300713          	li	a4,115
 914:	1ae78463          	beq	a5,a4,abc <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 918:	02500713          	li	a4,37
 91c:	04e79563          	bne	a5,a4,966 <vprintf+0xfa>
        putc(fd, '%');
 920:	02500593          	li	a1,37
 924:	855a                	mv	a0,s6
 926:	e8dff0ef          	jal	7b2 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 92a:	4981                	li	s3,0
 92c:	b769                	j	8b6 <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 92e:	008b8913          	addi	s2,s7,8
 932:	4685                	li	a3,1
 934:	4629                	li	a2,10
 936:	000ba583          	lw	a1,0(s7)
 93a:	855a                	mv	a0,s6
 93c:	e95ff0ef          	jal	7d0 <printint>
 940:	8bca                	mv	s7,s2
      state = 0;
 942:	4981                	li	s3,0
 944:	bf8d                	j	8b6 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 946:	06400793          	li	a5,100
 94a:	02f68963          	beq	a3,a5,97c <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 94e:	06c00793          	li	a5,108
 952:	04f68263          	beq	a3,a5,996 <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 956:	07500793          	li	a5,117
 95a:	0af68063          	beq	a3,a5,9fa <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 95e:	07800793          	li	a5,120
 962:	0ef68263          	beq	a3,a5,a46 <vprintf+0x1da>
        putc(fd, '%');
 966:	02500593          	li	a1,37
 96a:	855a                	mv	a0,s6
 96c:	e47ff0ef          	jal	7b2 <putc>
        putc(fd, c0);
 970:	85ca                	mv	a1,s2
 972:	855a                	mv	a0,s6
 974:	e3fff0ef          	jal	7b2 <putc>
      state = 0;
 978:	4981                	li	s3,0
 97a:	bf35                	j	8b6 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 97c:	008b8913          	addi	s2,s7,8
 980:	4685                	li	a3,1
 982:	4629                	li	a2,10
 984:	000bb583          	ld	a1,0(s7)
 988:	855a                	mv	a0,s6
 98a:	e47ff0ef          	jal	7d0 <printint>
        i += 1;
 98e:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 990:	8bca                	mv	s7,s2
      state = 0;
 992:	4981                	li	s3,0
        i += 1;
 994:	b70d                	j	8b6 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 996:	06400793          	li	a5,100
 99a:	02f60763          	beq	a2,a5,9c8 <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 99e:	07500793          	li	a5,117
 9a2:	06f60963          	beq	a2,a5,a14 <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 9a6:	07800793          	li	a5,120
 9aa:	faf61ee3          	bne	a2,a5,966 <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 9ae:	008b8913          	addi	s2,s7,8
 9b2:	4681                	li	a3,0
 9b4:	4641                	li	a2,16
 9b6:	000bb583          	ld	a1,0(s7)
 9ba:	855a                	mv	a0,s6
 9bc:	e15ff0ef          	jal	7d0 <printint>
        i += 2;
 9c0:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 9c2:	8bca                	mv	s7,s2
      state = 0;
 9c4:	4981                	li	s3,0
        i += 2;
 9c6:	bdc5                	j	8b6 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 9c8:	008b8913          	addi	s2,s7,8
 9cc:	4685                	li	a3,1
 9ce:	4629                	li	a2,10
 9d0:	000bb583          	ld	a1,0(s7)
 9d4:	855a                	mv	a0,s6
 9d6:	dfbff0ef          	jal	7d0 <printint>
        i += 2;
 9da:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 9dc:	8bca                	mv	s7,s2
      state = 0;
 9de:	4981                	li	s3,0
        i += 2;
 9e0:	bdd9                	j	8b6 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 9e2:	008b8913          	addi	s2,s7,8
 9e6:	4681                	li	a3,0
 9e8:	4629                	li	a2,10
 9ea:	000be583          	lwu	a1,0(s7)
 9ee:	855a                	mv	a0,s6
 9f0:	de1ff0ef          	jal	7d0 <printint>
 9f4:	8bca                	mv	s7,s2
      state = 0;
 9f6:	4981                	li	s3,0
 9f8:	bd7d                	j	8b6 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 9fa:	008b8913          	addi	s2,s7,8
 9fe:	4681                	li	a3,0
 a00:	4629                	li	a2,10
 a02:	000bb583          	ld	a1,0(s7)
 a06:	855a                	mv	a0,s6
 a08:	dc9ff0ef          	jal	7d0 <printint>
        i += 1;
 a0c:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 a0e:	8bca                	mv	s7,s2
      state = 0;
 a10:	4981                	li	s3,0
        i += 1;
 a12:	b555                	j	8b6 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 a14:	008b8913          	addi	s2,s7,8
 a18:	4681                	li	a3,0
 a1a:	4629                	li	a2,10
 a1c:	000bb583          	ld	a1,0(s7)
 a20:	855a                	mv	a0,s6
 a22:	dafff0ef          	jal	7d0 <printint>
        i += 2;
 a26:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 a28:	8bca                	mv	s7,s2
      state = 0;
 a2a:	4981                	li	s3,0
        i += 2;
 a2c:	b569                	j	8b6 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 a2e:	008b8913          	addi	s2,s7,8
 a32:	4681                	li	a3,0
 a34:	4641                	li	a2,16
 a36:	000be583          	lwu	a1,0(s7)
 a3a:	855a                	mv	a0,s6
 a3c:	d95ff0ef          	jal	7d0 <printint>
 a40:	8bca                	mv	s7,s2
      state = 0;
 a42:	4981                	li	s3,0
 a44:	bd8d                	j	8b6 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 a46:	008b8913          	addi	s2,s7,8
 a4a:	4681                	li	a3,0
 a4c:	4641                	li	a2,16
 a4e:	000bb583          	ld	a1,0(s7)
 a52:	855a                	mv	a0,s6
 a54:	d7dff0ef          	jal	7d0 <printint>
        i += 1;
 a58:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 a5a:	8bca                	mv	s7,s2
      state = 0;
 a5c:	4981                	li	s3,0
        i += 1;
 a5e:	bda1                	j	8b6 <vprintf+0x4a>
 a60:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 a62:	008b8d13          	addi	s10,s7,8
 a66:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 a6a:	03000593          	li	a1,48
 a6e:	855a                	mv	a0,s6
 a70:	d43ff0ef          	jal	7b2 <putc>
  putc(fd, 'x');
 a74:	07800593          	li	a1,120
 a78:	855a                	mv	a0,s6
 a7a:	d39ff0ef          	jal	7b2 <putc>
 a7e:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 a80:	00000b97          	auipc	s7,0x0
 a84:	2b8b8b93          	addi	s7,s7,696 # d38 <digits>
 a88:	03c9d793          	srli	a5,s3,0x3c
 a8c:	97de                	add	a5,a5,s7
 a8e:	0007c583          	lbu	a1,0(a5)
 a92:	855a                	mv	a0,s6
 a94:	d1fff0ef          	jal	7b2 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 a98:	0992                	slli	s3,s3,0x4
 a9a:	397d                	addiw	s2,s2,-1
 a9c:	fe0916e3          	bnez	s2,a88 <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 aa0:	8bea                	mv	s7,s10
      state = 0;
 aa2:	4981                	li	s3,0
 aa4:	6d02                	ld	s10,0(sp)
 aa6:	bd01                	j	8b6 <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 aa8:	008b8913          	addi	s2,s7,8
 aac:	000bc583          	lbu	a1,0(s7)
 ab0:	855a                	mv	a0,s6
 ab2:	d01ff0ef          	jal	7b2 <putc>
 ab6:	8bca                	mv	s7,s2
      state = 0;
 ab8:	4981                	li	s3,0
 aba:	bbf5                	j	8b6 <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 abc:	008b8993          	addi	s3,s7,8
 ac0:	000bb903          	ld	s2,0(s7)
 ac4:	00090f63          	beqz	s2,ae2 <vprintf+0x276>
        for (; *s; s++)
 ac8:	00094583          	lbu	a1,0(s2)
 acc:	c195                	beqz	a1,af0 <vprintf+0x284>
          putc(fd, *s);
 ace:	855a                	mv	a0,s6
 ad0:	ce3ff0ef          	jal	7b2 <putc>
        for (; *s; s++)
 ad4:	0905                	addi	s2,s2,1
 ad6:	00094583          	lbu	a1,0(s2)
 ada:	f9f5                	bnez	a1,ace <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 adc:	8bce                	mv	s7,s3
      state = 0;
 ade:	4981                	li	s3,0
 ae0:	bbd9                	j	8b6 <vprintf+0x4a>
          s = "(null)";
 ae2:	00000917          	auipc	s2,0x0
 ae6:	24e90913          	addi	s2,s2,590 # d30 <malloc+0x142>
        for (; *s; s++)
 aea:	02800593          	li	a1,40
 aee:	b7c5                	j	ace <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 af0:	8bce                	mv	s7,s3
      state = 0;
 af2:	4981                	li	s3,0
 af4:	b3c9                	j	8b6 <vprintf+0x4a>
 af6:	64a6                	ld	s1,72(sp)
 af8:	79e2                	ld	s3,56(sp)
 afa:	7a42                	ld	s4,48(sp)
 afc:	7aa2                	ld	s5,40(sp)
 afe:	7b02                	ld	s6,32(sp)
 b00:	6be2                	ld	s7,24(sp)
 b02:	6c42                	ld	s8,16(sp)
 b04:	6ca2                	ld	s9,8(sp)
    }
  }
}
 b06:	60e6                	ld	ra,88(sp)
 b08:	6446                	ld	s0,80(sp)
 b0a:	6906                	ld	s2,64(sp)
 b0c:	6125                	addi	sp,sp,96
 b0e:	8082                	ret

0000000000000b10 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 b10:	715d                	addi	sp,sp,-80
 b12:	ec06                	sd	ra,24(sp)
 b14:	e822                	sd	s0,16(sp)
 b16:	1000                	addi	s0,sp,32
 b18:	e010                	sd	a2,0(s0)
 b1a:	e414                	sd	a3,8(s0)
 b1c:	e818                	sd	a4,16(s0)
 b1e:	ec1c                	sd	a5,24(s0)
 b20:	03043023          	sd	a6,32(s0)
 b24:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 b28:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 b2c:	8622                	mv	a2,s0
 b2e:	d3fff0ef          	jal	86c <vprintf>
}
 b32:	60e2                	ld	ra,24(sp)
 b34:	6442                	ld	s0,16(sp)
 b36:	6161                	addi	sp,sp,80
 b38:	8082                	ret

0000000000000b3a <printf>:

void
printf(const char *fmt, ...)
{
 b3a:	711d                	addi	sp,sp,-96
 b3c:	ec06                	sd	ra,24(sp)
 b3e:	e822                	sd	s0,16(sp)
 b40:	1000                	addi	s0,sp,32
 b42:	e40c                	sd	a1,8(s0)
 b44:	e810                	sd	a2,16(s0)
 b46:	ec14                	sd	a3,24(s0)
 b48:	f018                	sd	a4,32(s0)
 b4a:	f41c                	sd	a5,40(s0)
 b4c:	03043823          	sd	a6,48(s0)
 b50:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 b54:	00840613          	addi	a2,s0,8
 b58:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 b5c:	85aa                	mv	a1,a0
 b5e:	4505                	li	a0,1
 b60:	d0dff0ef          	jal	86c <vprintf>
}
 b64:	60e2                	ld	ra,24(sp)
 b66:	6442                	ld	s0,16(sp)
 b68:	6125                	addi	sp,sp,96
 b6a:	8082                	ret

0000000000000b6c <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 b6c:	1141                	addi	sp,sp,-16
 b6e:	e422                	sd	s0,8(sp)
 b70:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 b72:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b76:	00001797          	auipc	a5,0x1
 b7a:	4927b783          	ld	a5,1170(a5) # 2008 <freep>
 b7e:	a02d                	j	ba8 <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 b80:	4618                	lw	a4,8(a2)
 b82:	9f2d                	addw	a4,a4,a1
 b84:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 b88:	6398                	ld	a4,0(a5)
 b8a:	6310                	ld	a2,0(a4)
 b8c:	a83d                	j	bca <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 b8e:	ff852703          	lw	a4,-8(a0)
 b92:	9f31                	addw	a4,a4,a2
 b94:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 b96:	ff053683          	ld	a3,-16(a0)
 b9a:	a091                	j	bde <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b9c:	6398                	ld	a4,0(a5)
 b9e:	00e7e463          	bltu	a5,a4,ba6 <free+0x3a>
 ba2:	00e6ea63          	bltu	a3,a4,bb6 <free+0x4a>
{
 ba6:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 ba8:	fed7fae3          	bgeu	a5,a3,b9c <free+0x30>
 bac:	6398                	ld	a4,0(a5)
 bae:	00e6e463          	bltu	a3,a4,bb6 <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 bb2:	fee7eae3          	bltu	a5,a4,ba6 <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 bb6:	ff852583          	lw	a1,-8(a0)
 bba:	6390                	ld	a2,0(a5)
 bbc:	02059813          	slli	a6,a1,0x20
 bc0:	01c85713          	srli	a4,a6,0x1c
 bc4:	9736                	add	a4,a4,a3
 bc6:	fae60de3          	beq	a2,a4,b80 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 bca:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 bce:	4790                	lw	a2,8(a5)
 bd0:	02061593          	slli	a1,a2,0x20
 bd4:	01c5d713          	srli	a4,a1,0x1c
 bd8:	973e                	add	a4,a4,a5
 bda:	fae68ae3          	beq	a3,a4,b8e <free+0x22>
    p->s.ptr = bp->s.ptr;
 bde:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 be0:	00001717          	auipc	a4,0x1
 be4:	42f73423          	sd	a5,1064(a4) # 2008 <freep>
}
 be8:	6422                	ld	s0,8(sp)
 bea:	0141                	addi	sp,sp,16
 bec:	8082                	ret

0000000000000bee <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 bee:	7139                	addi	sp,sp,-64
 bf0:	fc06                	sd	ra,56(sp)
 bf2:	f822                	sd	s0,48(sp)
 bf4:	f426                	sd	s1,40(sp)
 bf6:	ec4e                	sd	s3,24(sp)
 bf8:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 bfa:	02051493          	slli	s1,a0,0x20
 bfe:	9081                	srli	s1,s1,0x20
 c00:	04bd                	addi	s1,s1,15
 c02:	8091                	srli	s1,s1,0x4
 c04:	0014899b          	addiw	s3,s1,1
 c08:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 c0a:	00001517          	auipc	a0,0x1
 c0e:	3fe53503          	ld	a0,1022(a0) # 2008 <freep>
 c12:	c915                	beqz	a0,c46 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 c14:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 c16:	4798                	lw	a4,8(a5)
 c18:	08977a63          	bgeu	a4,s1,cac <malloc+0xbe>
 c1c:	f04a                	sd	s2,32(sp)
 c1e:	e852                	sd	s4,16(sp)
 c20:	e456                	sd	s5,8(sp)
 c22:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 c24:	8a4e                	mv	s4,s3
 c26:	0009871b          	sext.w	a4,s3
 c2a:	6685                	lui	a3,0x1
 c2c:	00d77363          	bgeu	a4,a3,c32 <malloc+0x44>
 c30:	6a05                	lui	s4,0x1
 c32:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 c36:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 c3a:	00001917          	auipc	s2,0x1
 c3e:	3ce90913          	addi	s2,s2,974 # 2008 <freep>
  if (p == SBRK_ERROR)
 c42:	5afd                	li	s5,-1
 c44:	a081                	j	c84 <malloc+0x96>
 c46:	f04a                	sd	s2,32(sp)
 c48:	e852                	sd	s4,16(sp)
 c4a:	e456                	sd	s5,8(sp)
 c4c:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 c4e:	00012797          	auipc	a5,0x12
 c52:	80278793          	addi	a5,a5,-2046 # 12450 <base>
 c56:	00001717          	auipc	a4,0x1
 c5a:	3af73923          	sd	a5,946(a4) # 2008 <freep>
 c5e:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 c60:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 c64:	b7c1                	j	c24 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 c66:	6398                	ld	a4,0(a5)
 c68:	e118                	sd	a4,0(a0)
 c6a:	a8a9                	j	cc4 <malloc+0xd6>
  hp->s.size = nu;
 c6c:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 c70:	0541                	addi	a0,a0,16
 c72:	efbff0ef          	jal	b6c <free>
  return freep;
 c76:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 c7a:	c12d                	beqz	a0,cdc <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 c7c:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 c7e:	4798                	lw	a4,8(a5)
 c80:	02977263          	bgeu	a4,s1,ca4 <malloc+0xb6>
    if (p == freep)
 c84:	00093703          	ld	a4,0(s2)
 c88:	853e                	mv	a0,a5
 c8a:	fef719e3          	bne	a4,a5,c7c <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 c8e:	8552                	mv	a0,s4
 c90:	a17ff0ef          	jal	6a6 <sbrk>
  if (p == SBRK_ERROR)
 c94:	fd551ce3          	bne	a0,s5,c6c <malloc+0x7e>
        return 0;
 c98:	4501                	li	a0,0
 c9a:	7902                	ld	s2,32(sp)
 c9c:	6a42                	ld	s4,16(sp)
 c9e:	6aa2                	ld	s5,8(sp)
 ca0:	6b02                	ld	s6,0(sp)
 ca2:	a03d                	j	cd0 <malloc+0xe2>
 ca4:	7902                	ld	s2,32(sp)
 ca6:	6a42                	ld	s4,16(sp)
 ca8:	6aa2                	ld	s5,8(sp)
 caa:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 cac:	fae48de3          	beq	s1,a4,c66 <malloc+0x78>
        p->s.size -= nunits;
 cb0:	4137073b          	subw	a4,a4,s3
 cb4:	c798                	sw	a4,8(a5)
        p += p->s.size;
 cb6:	02071693          	slli	a3,a4,0x20
 cba:	01c6d713          	srli	a4,a3,0x1c
 cbe:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 cc0:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 cc4:	00001717          	auipc	a4,0x1
 cc8:	34a73223          	sd	a0,836(a4) # 2008 <freep>
      return (void *)(p + 1);
 ccc:	01078513          	addi	a0,a5,16
  }
}
 cd0:	70e2                	ld	ra,56(sp)
 cd2:	7442                	ld	s0,48(sp)
 cd4:	74a2                	ld	s1,40(sp)
 cd6:	69e2                	ld	s3,24(sp)
 cd8:	6121                	addi	sp,sp,64
 cda:	8082                	ret
 cdc:	7902                	ld	s2,32(sp)
 cde:	6a42                	ld	s4,16(sp)
 ce0:	6aa2                	ld	s5,8(sp)
 ce2:	6b02                	ld	s6,0(sp)
 ce4:	b7f5                	j	cd0 <malloc+0xe2>
