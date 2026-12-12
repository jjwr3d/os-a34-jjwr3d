
user/_cat:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <cat>:

char buf[512];

void
cat(int fd)
{
   0:	7179                	addi	sp,sp,-48
   2:	f406                	sd	ra,40(sp)
   4:	f022                	sd	s0,32(sp)
   6:	ec26                	sd	s1,24(sp)
   8:	e84a                	sd	s2,16(sp)
   a:	e44e                	sd	s3,8(sp)
   c:	1800                	addi	s0,sp,48
   e:	89aa                	mv	s3,a0
  int n;

  while ((n = read(fd, buf, sizeof(buf))) > 0) {
  10:	00002917          	auipc	s2,0x2
  14:	00090913          	mv	s2,s2
  18:	20000613          	li	a2,512
  1c:	85ca                	mv	a1,s2
  1e:	854e                	mv	a0,s3
  20:	6e4000ef          	jal	704 <read>
  24:	84aa                	mv	s1,a0
  26:	02a05363          	blez	a0,4c <cat+0x4c>
    if (write(1, buf, n) != n) {
  2a:	8626                	mv	a2,s1
  2c:	85ca                	mv	a1,s2
  2e:	4505                	li	a0,1
  30:	6dc000ef          	jal	70c <write>
  34:	fe9502e3          	beq	a0,s1,18 <cat+0x18>
      fprintf(2, "cat: write error\n");
  38:	00001597          	auipc	a1,0x1
  3c:	cc858593          	addi	a1,a1,-824 # d00 <malloc+0x100>
  40:	4509                	li	a0,2
  42:	2e1000ef          	jal	b22 <fprintf>
      exit(1);
  46:	4505                	li	a0,1
  48:	6a4000ef          	jal	6ec <exit>
    }
  }
  if (n < 0) {
  4c:	00054963          	bltz	a0,5e <cat+0x5e>
    fprintf(2, "cat: read error\n");
    exit(1);
  }
}
  50:	70a2                	ld	ra,40(sp)
  52:	7402                	ld	s0,32(sp)
  54:	64e2                	ld	s1,24(sp)
  56:	6942                	ld	s2,16(sp)
  58:	69a2                	ld	s3,8(sp)
  5a:	6145                	addi	sp,sp,48
  5c:	8082                	ret
    fprintf(2, "cat: read error\n");
  5e:	00001597          	auipc	a1,0x1
  62:	cba58593          	addi	a1,a1,-838 # d18 <malloc+0x118>
  66:	4509                	li	a0,2
  68:	2bb000ef          	jal	b22 <fprintf>
    exit(1);
  6c:	4505                	li	a0,1
  6e:	67e000ef          	jal	6ec <exit>

0000000000000072 <main>:

int
main(int argc, char *argv[])
{
  72:	7179                	addi	sp,sp,-48
  74:	f406                	sd	ra,40(sp)
  76:	f022                	sd	s0,32(sp)
  78:	1800                	addi	s0,sp,48
  int fd, i;

  if (argc <= 1) {
  7a:	4785                	li	a5,1
  7c:	04a7d263          	bge	a5,a0,c0 <main+0x4e>
  80:	ec26                	sd	s1,24(sp)
  82:	e84a                	sd	s2,16(sp)
  84:	e44e                	sd	s3,8(sp)
  86:	00858913          	addi	s2,a1,8
  8a:	ffe5099b          	addiw	s3,a0,-2
  8e:	02099793          	slli	a5,s3,0x20
  92:	01d7d993          	srli	s3,a5,0x1d
  96:	05c1                	addi	a1,a1,16
  98:	99ae                	add	s3,s3,a1
    cat(0);
    exit(0);
  }

  for (i = 1; i < argc; i++) {
    if ((fd = open(argv[i], O_RDONLY)) < 0) {
  9a:	4581                	li	a1,0
  9c:	00093503          	ld	a0,0(s2) # 2010 <buf>
  a0:	68c000ef          	jal	72c <open>
  a4:	84aa                	mv	s1,a0
  a6:	02054663          	bltz	a0,d2 <main+0x60>
      fprintf(2, "cat: cannot open %s\n", argv[i]);
      exit(1);
    }
    cat(fd);
  aa:	f57ff0ef          	jal	0 <cat>
    close(fd);
  ae:	8526                	mv	a0,s1
  b0:	664000ef          	jal	714 <close>
  for (i = 1; i < argc; i++) {
  b4:	0921                	addi	s2,s2,8
  b6:	ff3912e3          	bne	s2,s3,9a <main+0x28>
  }
  exit(0);
  ba:	4501                	li	a0,0
  bc:	630000ef          	jal	6ec <exit>
  c0:	ec26                	sd	s1,24(sp)
  c2:	e84a                	sd	s2,16(sp)
  c4:	e44e                	sd	s3,8(sp)
    cat(0);
  c6:	4501                	li	a0,0
  c8:	f39ff0ef          	jal	0 <cat>
    exit(0);
  cc:	4501                	li	a0,0
  ce:	61e000ef          	jal	6ec <exit>
      fprintf(2, "cat: cannot open %s\n", argv[i]);
  d2:	00093603          	ld	a2,0(s2)
  d6:	00001597          	auipc	a1,0x1
  da:	c5a58593          	addi	a1,a1,-934 # d30 <malloc+0x130>
  de:	4509                	li	a0,2
  e0:	243000ef          	jal	b22 <fprintf>
      exit(1);
  e4:	4505                	li	a0,1
  e6:	606000ef          	jal	6ec <exit>

00000000000000ea <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
  ea:	1141                	addi	sp,sp,-16
  ec:	e422                	sd	s0,8(sp)
  ee:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
  f0:	00004797          	auipc	a5,0x4
  f4:	1a07a423          	sw	zero,424(a5) # 4298 <threads+0x2088>
  f8:	00006797          	auipc	a5,0x6
  fc:	2207a423          	sw	zero,552(a5) # 6320 <threads+0x4110>
 100:	00008797          	auipc	a5,0x8
 104:	2a07a423          	sw	zero,680(a5) # 83a8 <threads+0x6198>
 108:	0000a797          	auipc	a5,0xa
 10c:	3207a423          	sw	zero,808(a5) # a430 <threads+0x8220>
 110:	0000c797          	auipc	a5,0xc
 114:	3a07a423          	sw	zero,936(a5) # c4b8 <threads+0xa2a8>
 118:	0000e797          	auipc	a5,0xe
 11c:	4207a423          	sw	zero,1064(a5) # e540 <threads+0xc330>
 120:	00010797          	auipc	a5,0x10
 124:	4a07a423          	sw	zero,1192(a5) # 105c8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
 128:	4785                	li	a5,1
 12a:	00002717          	auipc	a4,0x2
 12e:	0ef72323          	sw	a5,230(a4) # 2210 <threads>
  current_tid = 0;
 132:	00002797          	auipc	a5,0x2
 136:	ec07a723          	sw	zero,-306(a5) # 2000 <current_tid>
}
 13a:	6422                	ld	s0,8(sp)
 13c:	0141                	addi	sp,sp,16
 13e:	8082                	ret

0000000000000140 <thread_self>:

int
thread_self(void)
{
 140:	1141                	addi	sp,sp,-16
 142:	e422                	sd	s0,8(sp)
 144:	0800                	addi	s0,sp,16
  return current_tid;
}
 146:	00002517          	auipc	a0,0x2
 14a:	eba52503          	lw	a0,-326(a0) # 2000 <current_tid>
 14e:	6422                	ld	s0,8(sp)
 150:	0141                	addi	sp,sp,16
 152:	8082                	ret

0000000000000154 <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
 154:	7139                	addi	sp,sp,-64
 156:	fc06                	sd	ra,56(sp)
 158:	f822                	sd	s0,48(sp)
 15a:	f426                	sd	s1,40(sp)
 15c:	f04a                	sd	s2,32(sp)
 15e:	ec4e                	sd	s3,24(sp)
 160:	e852                	sd	s4,16(sp)
 162:	e456                	sd	s5,8(sp)
 164:	e05a                	sd	s6,0(sp)
 166:	0080                	addi	s0,sp,64
 168:	8aaa                	mv	s5,a0
 16a:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
 16c:	00004797          	auipc	a5,0x4
 170:	12c78793          	addi	a5,a5,300 # 4298 <threads+0x2088>
 174:	4485                	li	s1,1
 176:	6689                	lui	a3,0x2
 178:	08868693          	addi	a3,a3,136 # 2088 <buf+0x78>
 17c:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
 17e:	4398                	lw	a4,0(a5)
 180:	c719                	beqz	a4,18e <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
 182:	2485                	addiw	s1,s1,1
 184:	97b6                	add	a5,a5,a3
 186:	fec49ce3          	bne	s1,a2,17e <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 18a:	54fd                	li	s1,-1
 18c:	a0b9                	j	1da <thread_create+0x86>
  if (tid < 0) {
 18e:	0604c163          	bltz	s1,1f0 <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 192:	6989                	lui	s3,0x2
 194:	08898993          	addi	s3,s3,136 # 2088 <buf+0x78>
 198:	03348933          	mul	s2,s1,s3
 19c:	00890513          	addi	a0,s2,8
 1a0:	00002a17          	auipc	s4,0x2
 1a4:	070a0a13          	addi	s4,s4,112 # 2210 <threads>
 1a8:	07000613          	li	a2,112
 1ac:	4581                	li	a1,0
 1ae:	9552                	add	a0,a0,s4
 1b0:	32a000ef          	jal	4da <memset>
  t->fn = fn;
 1b4:	012a07b3          	add	a5,s4,s2
 1b8:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 1bc:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 1c0:	994e                	add	s2,s2,s3
 1c2:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 1c4:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 1c8:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 1cc:	00000717          	auipc	a4,0x0
 1d0:	12070713          	addi	a4,a4,288 # 2ec <thread_entry>
 1d4:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 1d6:	4709                	li	a4,2
 1d8:	c398                	sw	a4,0(a5)

  return tid;
}
 1da:	8526                	mv	a0,s1
 1dc:	70e2                	ld	ra,56(sp)
 1de:	7442                	ld	s0,48(sp)
 1e0:	74a2                	ld	s1,40(sp)
 1e2:	7902                	ld	s2,32(sp)
 1e4:	69e2                	ld	s3,24(sp)
 1e6:	6a42                	ld	s4,16(sp)
 1e8:	6aa2                	ld	s5,8(sp)
 1ea:	6b02                	ld	s6,0(sp)
 1ec:	6121                	addi	sp,sp,64
 1ee:	8082                	ret
    return -1;
 1f0:	54fd                	li	s1,-1
 1f2:	b7e5                	j	1da <thread_create+0x86>

00000000000001f4 <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 1f4:	00002817          	auipc	a6,0x2
 1f8:	e0c82803          	lw	a6,-500(a6) # 2000 <current_tid>
 1fc:	0018071b          	addiw	a4,a6,1
 200:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 204:	00002897          	auipc	a7,0x2
 208:	00c88893          	addi	a7,a7,12 # 2210 <threads>
 20c:	6609                	lui	a2,0x2
 20e:	08860613          	addi	a2,a2,136 # 2088 <buf+0x78>
 212:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 214:	41f7569b          	sraiw	a3,a4,0x1f
 218:	01d6d69b          	srliw	a3,a3,0x1d
 21c:	00e687bb          	addw	a5,a3,a4
 220:	8b9d                	andi	a5,a5,7
 222:	9f95                	subw	a5,a5,a3
 224:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 228:	02c586b3          	mul	a3,a1,a2
 22c:	96c6                	add	a3,a3,a7
 22e:	4294                	lw	a3,0(a3)
 230:	00a68663          	beq	a3,a0,23c <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 234:	2705                	addiw	a4,a4,1
 236:	fc671fe3          	bne	a4,t1,214 <thread_yield+0x20>
 23a:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 23c:	0605ce63          	bltz	a1,2b8 <thread_yield+0xc4>
{
 240:	1141                	addi	sp,sp,-16
 242:	e406                	sd	ra,8(sp)
 244:	e022                	sd	s0,0(sp)
 246:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 248:	6709                	lui	a4,0x2
 24a:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 24e:	02e80733          	mul	a4,a6,a4
 252:	00002697          	auipc	a3,0x2
 256:	fbe68693          	addi	a3,a3,-66 # 2210 <threads>
 25a:	9736                	add	a4,a4,a3
 25c:	4314                	lw	a3,0(a4)
 25e:	4705                	li	a4,1
 260:	02e68f63          	beq	a3,a4,29e <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 264:	00002517          	auipc	a0,0x2
 268:	fac50513          	addi	a0,a0,-84 # 2210 <threads>
 26c:	6709                	lui	a4,0x2
 26e:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 272:	02e585b3          	mul	a1,a1,a4
 276:	00b506b3          	add	a3,a0,a1
 27a:	4605                	li	a2,1
 27c:	c290                	sw	a2,0(a3)
  current_tid = next;
 27e:	00002697          	auipc	a3,0x2
 282:	d8f6a123          	sw	a5,-638(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 286:	05a1                	addi	a1,a1,8
 288:	02e80833          	mul	a6,a6,a4
 28c:	0821                	addi	a6,a6,8
 28e:	95aa                	add	a1,a1,a0
 290:	9542                	add	a0,a0,a6
 292:	15c000ef          	jal	3ee <thread_switch>
}
 296:	60a2                	ld	ra,8(sp)
 298:	6402                	ld	s0,0(sp)
 29a:	0141                	addi	sp,sp,16
 29c:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 29e:	6709                	lui	a4,0x2
 2a0:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 2a4:	02e80733          	mul	a4,a6,a4
 2a8:	00002697          	auipc	a3,0x2
 2ac:	f6868693          	addi	a3,a3,-152 # 2210 <threads>
 2b0:	9736                	add	a4,a4,a3
 2b2:	4689                	li	a3,2
 2b4:	c314                	sw	a3,0(a4)
 2b6:	b77d                	j	264 <thread_yield+0x70>
 2b8:	8082                	ret

00000000000002ba <thread_exit>:

void
thread_exit(void)
{
 2ba:	1141                	addi	sp,sp,-16
 2bc:	e406                	sd	ra,8(sp)
 2be:	e022                	sd	s0,0(sp)
 2c0:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 2c2:	00002717          	auipc	a4,0x2
 2c6:	d3e72703          	lw	a4,-706(a4) # 2000 <current_tid>
 2ca:	6789                	lui	a5,0x2
 2cc:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 2d0:	02f70733          	mul	a4,a4,a5
 2d4:	00002797          	auipc	a5,0x2
 2d8:	f3c78793          	addi	a5,a5,-196 # 2210 <threads>
 2dc:	97ba                	add	a5,a5,a4
 2de:	470d                	li	a4,3
 2e0:	c398                	sw	a4,0(a5)
  thread_yield();
 2e2:	f13ff0ef          	jal	1f4 <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 2e6:	4501                	li	a0,0
 2e8:	404000ef          	jal	6ec <exit>

00000000000002ec <thread_entry>:
{
 2ec:	1141                	addi	sp,sp,-16
 2ee:	e406                	sd	ra,8(sp)
 2f0:	e022                	sd	s0,0(sp)
 2f2:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 2f4:	00002717          	auipc	a4,0x2
 2f8:	d0c72703          	lw	a4,-756(a4) # 2000 <current_tid>
  t->fn(t->arg);
 2fc:	6789                	lui	a5,0x2
 2fe:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 302:	02f70733          	mul	a4,a4,a5
 306:	00002797          	auipc	a5,0x2
 30a:	f0a78793          	addi	a5,a5,-246 # 2210 <threads>
 30e:	97ba                	add	a5,a5,a4
 310:	7fb8                	ld	a4,120(a5)
 312:	63c8                	ld	a0,128(a5)
 314:	9702                	jalr	a4
  thread_exit();
 316:	fa5ff0ef          	jal	2ba <thread_exit>

000000000000031a <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 31a:	479d                	li	a5,7
 31c:	08a7e363          	bltu	a5,a0,3a2 <thread_join+0x88>
{
 320:	7179                	addi	sp,sp,-48
 322:	f406                	sd	ra,40(sp)
 324:	f022                	sd	s0,32(sp)
 326:	e44e                	sd	s3,8(sp)
 328:	1800                	addi	s0,sp,48
 32a:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 32c:	00002797          	auipc	a5,0x2
 330:	cd47a783          	lw	a5,-812(a5) # 2000 <current_tid>
 334:	06a78963          	beq	a5,a0,3a6 <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 338:	6789                	lui	a5,0x2
 33a:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 33e:	02f507b3          	mul	a5,a0,a5
 342:	00002717          	auipc	a4,0x2
 346:	ece70713          	addi	a4,a4,-306 # 2210 <threads>
 34a:	97ba                	add	a5,a5,a4
 34c:	439c                	lw	a5,0(a5)
 34e:	cfb1                	beqz	a5,3aa <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 350:	470d                	li	a4,3
 352:	02e78663          	beq	a5,a4,37e <thread_join+0x64>
 356:	ec26                	sd	s1,24(sp)
 358:	e84a                	sd	s2,16(sp)
 35a:	6789                	lui	a5,0x2
 35c:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 360:	02f507b3          	mul	a5,a0,a5
 364:	00002497          	auipc	s1,0x2
 368:	eac48493          	addi	s1,s1,-340 # 2210 <threads>
 36c:	94be                	add	s1,s1,a5
 36e:	490d                	li	s2,3
    thread_yield();
 370:	e85ff0ef          	jal	1f4 <thread_yield>
  while (threads[tid].state != T_EXITED) {
 374:	409c                	lw	a5,0(s1)
 376:	ff279de3          	bne	a5,s2,370 <thread_join+0x56>
 37a:	64e2                	ld	s1,24(sp)
 37c:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 37e:	6789                	lui	a5,0x2
 380:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 384:	02f989b3          	mul	s3,s3,a5
 388:	00002797          	auipc	a5,0x2
 38c:	e8878793          	addi	a5,a5,-376 # 2210 <threads>
 390:	97ce                	add	a5,a5,s3
 392:	0007a023          	sw	zero,0(a5)
  return 0;
 396:	4501                	li	a0,0
}
 398:	70a2                	ld	ra,40(sp)
 39a:	7402                	ld	s0,32(sp)
 39c:	69a2                	ld	s3,8(sp)
 39e:	6145                	addi	sp,sp,48
 3a0:	8082                	ret
    return -1;
 3a2:	557d                	li	a0,-1
}
 3a4:	8082                	ret
    return -1;
 3a6:	557d                	li	a0,-1
 3a8:	bfc5                	j	398 <thread_join+0x7e>
    return -1;
 3aa:	557d                	li	a0,-1
 3ac:	b7f5                	j	398 <thread_join+0x7e>

00000000000003ae <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 3ae:	1101                	addi	sp,sp,-32
 3b0:	ec06                	sd	ra,24(sp)
 3b2:	e822                	sd	s0,16(sp)
 3b4:	e426                	sd	s1,8(sp)
 3b6:	e04a                	sd	s2,0(sp)
 3b8:	1000                	addi	s0,sp,32
 3ba:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 3bc:	4905                	li	s2,1
 3be:	a019                	j	3c4 <mutex_lock+0x16>
    thread_yield();
 3c0:	e35ff0ef          	jal	1f4 <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 3c4:	87ca                	mv	a5,s2
 3c6:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 3ca:	2781                	sext.w	a5,a5
 3cc:	fbf5                	bnez	a5,3c0 <mutex_lock+0x12>
  }
}
 3ce:	60e2                	ld	ra,24(sp)
 3d0:	6442                	ld	s0,16(sp)
 3d2:	64a2                	ld	s1,8(sp)
 3d4:	6902                	ld	s2,0(sp)
 3d6:	6105                	addi	sp,sp,32
 3d8:	8082                	ret

00000000000003da <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 3da:	1141                	addi	sp,sp,-16
 3dc:	e422                	sd	s0,8(sp)
 3de:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 3e0:	0310000f          	fence	rw,w
 3e4:	00052023          	sw	zero,0(a0)
}
 3e8:	6422                	ld	s0,8(sp)
 3ea:	0141                	addi	sp,sp,16
 3ec:	8082                	ret

00000000000003ee <thread_switch>:
 3ee:	00153023          	sd	ra,0(a0)
 3f2:	00253423          	sd	sp,8(a0)
 3f6:	e900                	sd	s0,16(a0)
 3f8:	ed04                	sd	s1,24(a0)
 3fa:	03253023          	sd	s2,32(a0)
 3fe:	03353423          	sd	s3,40(a0)
 402:	03453823          	sd	s4,48(a0)
 406:	03553c23          	sd	s5,56(a0)
 40a:	05653023          	sd	s6,64(a0)
 40e:	05753423          	sd	s7,72(a0)
 412:	05853823          	sd	s8,80(a0)
 416:	05953c23          	sd	s9,88(a0)
 41a:	07a53023          	sd	s10,96(a0)
 41e:	07b53423          	sd	s11,104(a0)
 422:	0005b083          	ld	ra,0(a1)
 426:	0085b103          	ld	sp,8(a1)
 42a:	6980                	ld	s0,16(a1)
 42c:	6d84                	ld	s1,24(a1)
 42e:	0205b903          	ld	s2,32(a1)
 432:	0285b983          	ld	s3,40(a1)
 436:	0305ba03          	ld	s4,48(a1)
 43a:	0385ba83          	ld	s5,56(a1)
 43e:	0405bb03          	ld	s6,64(a1)
 442:	0485bb83          	ld	s7,72(a1)
 446:	0505bc03          	ld	s8,80(a1)
 44a:	0585bc83          	ld	s9,88(a1)
 44e:	0605bd03          	ld	s10,96(a1)
 452:	0685bd83          	ld	s11,104(a1)
 456:	8082                	ret

0000000000000458 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 458:	1141                	addi	sp,sp,-16
 45a:	e406                	sd	ra,8(sp)
 45c:	e022                	sd	s0,0(sp)
 45e:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 460:	c13ff0ef          	jal	72 <main>
  exit(r);
 464:	288000ef          	jal	6ec <exit>

0000000000000468 <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 468:	1141                	addi	sp,sp,-16
 46a:	e422                	sd	s0,8(sp)
 46c:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 46e:	87aa                	mv	a5,a0
 470:	0585                	addi	a1,a1,1
 472:	0785                	addi	a5,a5,1
 474:	fff5c703          	lbu	a4,-1(a1)
 478:	fee78fa3          	sb	a4,-1(a5)
 47c:	fb75                	bnez	a4,470 <strcpy+0x8>
    ;
  return os;
}
 47e:	6422                	ld	s0,8(sp)
 480:	0141                	addi	sp,sp,16
 482:	8082                	ret

0000000000000484 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 484:	1141                	addi	sp,sp,-16
 486:	e422                	sd	s0,8(sp)
 488:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 48a:	00054783          	lbu	a5,0(a0)
 48e:	cb91                	beqz	a5,4a2 <strcmp+0x1e>
 490:	0005c703          	lbu	a4,0(a1)
 494:	00f71763          	bne	a4,a5,4a2 <strcmp+0x1e>
    p++, q++;
 498:	0505                	addi	a0,a0,1
 49a:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 49c:	00054783          	lbu	a5,0(a0)
 4a0:	fbe5                	bnez	a5,490 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 4a2:	0005c503          	lbu	a0,0(a1)
}
 4a6:	40a7853b          	subw	a0,a5,a0
 4aa:	6422                	ld	s0,8(sp)
 4ac:	0141                	addi	sp,sp,16
 4ae:	8082                	ret

00000000000004b0 <strlen>:

uint
strlen(const char *s)
{
 4b0:	1141                	addi	sp,sp,-16
 4b2:	e422                	sd	s0,8(sp)
 4b4:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 4b6:	00054783          	lbu	a5,0(a0)
 4ba:	cf91                	beqz	a5,4d6 <strlen+0x26>
 4bc:	0505                	addi	a0,a0,1
 4be:	87aa                	mv	a5,a0
 4c0:	86be                	mv	a3,a5
 4c2:	0785                	addi	a5,a5,1
 4c4:	fff7c703          	lbu	a4,-1(a5)
 4c8:	ff65                	bnez	a4,4c0 <strlen+0x10>
 4ca:	40a6853b          	subw	a0,a3,a0
 4ce:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 4d0:	6422                	ld	s0,8(sp)
 4d2:	0141                	addi	sp,sp,16
 4d4:	8082                	ret
  for (n = 0; s[n]; n++)
 4d6:	4501                	li	a0,0
 4d8:	bfe5                	j	4d0 <strlen+0x20>

00000000000004da <memset>:

void *
memset(void *dst, int c, uint n)
{
 4da:	1141                	addi	sp,sp,-16
 4dc:	e422                	sd	s0,8(sp)
 4de:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 4e0:	ca19                	beqz	a2,4f6 <memset+0x1c>
 4e2:	87aa                	mv	a5,a0
 4e4:	1602                	slli	a2,a2,0x20
 4e6:	9201                	srli	a2,a2,0x20
 4e8:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 4ec:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 4f0:	0785                	addi	a5,a5,1
 4f2:	fee79de3          	bne	a5,a4,4ec <memset+0x12>
  }
  return dst;
}
 4f6:	6422                	ld	s0,8(sp)
 4f8:	0141                	addi	sp,sp,16
 4fa:	8082                	ret

00000000000004fc <strchr>:

char *
strchr(const char *s, char c)
{
 4fc:	1141                	addi	sp,sp,-16
 4fe:	e422                	sd	s0,8(sp)
 500:	0800                	addi	s0,sp,16
  for (; *s; s++)
 502:	00054783          	lbu	a5,0(a0)
 506:	cb99                	beqz	a5,51c <strchr+0x20>
    if (*s == c)
 508:	00f58763          	beq	a1,a5,516 <strchr+0x1a>
  for (; *s; s++)
 50c:	0505                	addi	a0,a0,1
 50e:	00054783          	lbu	a5,0(a0)
 512:	fbfd                	bnez	a5,508 <strchr+0xc>
      return (char *)s;
  return 0;
 514:	4501                	li	a0,0
}
 516:	6422                	ld	s0,8(sp)
 518:	0141                	addi	sp,sp,16
 51a:	8082                	ret
  return 0;
 51c:	4501                	li	a0,0
 51e:	bfe5                	j	516 <strchr+0x1a>

0000000000000520 <gets>:

char *
gets(char *buf, int max)
{
 520:	711d                	addi	sp,sp,-96
 522:	ec86                	sd	ra,88(sp)
 524:	e8a2                	sd	s0,80(sp)
 526:	e4a6                	sd	s1,72(sp)
 528:	e0ca                	sd	s2,64(sp)
 52a:	fc4e                	sd	s3,56(sp)
 52c:	f852                	sd	s4,48(sp)
 52e:	f456                	sd	s5,40(sp)
 530:	f05a                	sd	s6,32(sp)
 532:	ec5e                	sd	s7,24(sp)
 534:	1080                	addi	s0,sp,96
 536:	8baa                	mv	s7,a0
 538:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 53a:	892a                	mv	s2,a0
 53c:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 53e:	4aa9                	li	s5,10
 540:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 542:	89a6                	mv	s3,s1
 544:	2485                	addiw	s1,s1,1
 546:	0344d663          	bge	s1,s4,572 <gets+0x52>
    cc = read(0, &c, 1);
 54a:	4605                	li	a2,1
 54c:	faf40593          	addi	a1,s0,-81
 550:	4501                	li	a0,0
 552:	1b2000ef          	jal	704 <read>
    if (cc < 1)
 556:	00a05e63          	blez	a0,572 <gets+0x52>
    buf[i++] = c;
 55a:	faf44783          	lbu	a5,-81(s0)
 55e:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 562:	01578763          	beq	a5,s5,570 <gets+0x50>
 566:	0905                	addi	s2,s2,1
 568:	fd679de3          	bne	a5,s6,542 <gets+0x22>
    buf[i++] = c;
 56c:	89a6                	mv	s3,s1
 56e:	a011                	j	572 <gets+0x52>
 570:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 572:	99de                	add	s3,s3,s7
 574:	00098023          	sb	zero,0(s3)
  return buf;
}
 578:	855e                	mv	a0,s7
 57a:	60e6                	ld	ra,88(sp)
 57c:	6446                	ld	s0,80(sp)
 57e:	64a6                	ld	s1,72(sp)
 580:	6906                	ld	s2,64(sp)
 582:	79e2                	ld	s3,56(sp)
 584:	7a42                	ld	s4,48(sp)
 586:	7aa2                	ld	s5,40(sp)
 588:	7b02                	ld	s6,32(sp)
 58a:	6be2                	ld	s7,24(sp)
 58c:	6125                	addi	sp,sp,96
 58e:	8082                	ret

0000000000000590 <stat>:

int
stat(const char *n, struct stat *st)
{
 590:	1101                	addi	sp,sp,-32
 592:	ec06                	sd	ra,24(sp)
 594:	e822                	sd	s0,16(sp)
 596:	e04a                	sd	s2,0(sp)
 598:	1000                	addi	s0,sp,32
 59a:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 59c:	4581                	li	a1,0
 59e:	18e000ef          	jal	72c <open>
  if (fd < 0)
 5a2:	02054263          	bltz	a0,5c6 <stat+0x36>
 5a6:	e426                	sd	s1,8(sp)
 5a8:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 5aa:	85ca                	mv	a1,s2
 5ac:	198000ef          	jal	744 <fstat>
 5b0:	892a                	mv	s2,a0
  close(fd);
 5b2:	8526                	mv	a0,s1
 5b4:	160000ef          	jal	714 <close>
  return r;
 5b8:	64a2                	ld	s1,8(sp)
}
 5ba:	854a                	mv	a0,s2
 5bc:	60e2                	ld	ra,24(sp)
 5be:	6442                	ld	s0,16(sp)
 5c0:	6902                	ld	s2,0(sp)
 5c2:	6105                	addi	sp,sp,32
 5c4:	8082                	ret
    return -1;
 5c6:	597d                	li	s2,-1
 5c8:	bfcd                	j	5ba <stat+0x2a>

00000000000005ca <atoi>:

int
atoi(const char *s)
{
 5ca:	1141                	addi	sp,sp,-16
 5cc:	e422                	sd	s0,8(sp)
 5ce:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 5d0:	00054683          	lbu	a3,0(a0)
 5d4:	fd06879b          	addiw	a5,a3,-48
 5d8:	0ff7f793          	zext.b	a5,a5
 5dc:	4625                	li	a2,9
 5de:	02f66863          	bltu	a2,a5,60e <atoi+0x44>
 5e2:	872a                	mv	a4,a0
  n = 0;
 5e4:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 5e6:	0705                	addi	a4,a4,1
 5e8:	0025179b          	slliw	a5,a0,0x2
 5ec:	9fa9                	addw	a5,a5,a0
 5ee:	0017979b          	slliw	a5,a5,0x1
 5f2:	9fb5                	addw	a5,a5,a3
 5f4:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 5f8:	00074683          	lbu	a3,0(a4)
 5fc:	fd06879b          	addiw	a5,a3,-48
 600:	0ff7f793          	zext.b	a5,a5
 604:	fef671e3          	bgeu	a2,a5,5e6 <atoi+0x1c>
  return n;
}
 608:	6422                	ld	s0,8(sp)
 60a:	0141                	addi	sp,sp,16
 60c:	8082                	ret
  n = 0;
 60e:	4501                	li	a0,0
 610:	bfe5                	j	608 <atoi+0x3e>

0000000000000612 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 612:	1141                	addi	sp,sp,-16
 614:	e422                	sd	s0,8(sp)
 616:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 618:	02b57463          	bgeu	a0,a1,640 <memmove+0x2e>
    while (n-- > 0)
 61c:	00c05f63          	blez	a2,63a <memmove+0x28>
 620:	1602                	slli	a2,a2,0x20
 622:	9201                	srli	a2,a2,0x20
 624:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 628:	872a                	mv	a4,a0
      *dst++ = *src++;
 62a:	0585                	addi	a1,a1,1
 62c:	0705                	addi	a4,a4,1
 62e:	fff5c683          	lbu	a3,-1(a1)
 632:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 636:	fef71ae3          	bne	a4,a5,62a <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 63a:	6422                	ld	s0,8(sp)
 63c:	0141                	addi	sp,sp,16
 63e:	8082                	ret
    dst += n;
 640:	00c50733          	add	a4,a0,a2
    src += n;
 644:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 646:	fec05ae3          	blez	a2,63a <memmove+0x28>
 64a:	fff6079b          	addiw	a5,a2,-1
 64e:	1782                	slli	a5,a5,0x20
 650:	9381                	srli	a5,a5,0x20
 652:	fff7c793          	not	a5,a5
 656:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 658:	15fd                	addi	a1,a1,-1
 65a:	177d                	addi	a4,a4,-1
 65c:	0005c683          	lbu	a3,0(a1)
 660:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 664:	fee79ae3          	bne	a5,a4,658 <memmove+0x46>
 668:	bfc9                	j	63a <memmove+0x28>

000000000000066a <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 66a:	1141                	addi	sp,sp,-16
 66c:	e422                	sd	s0,8(sp)
 66e:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 670:	ca05                	beqz	a2,6a0 <memcmp+0x36>
 672:	fff6069b          	addiw	a3,a2,-1
 676:	1682                	slli	a3,a3,0x20
 678:	9281                	srli	a3,a3,0x20
 67a:	0685                	addi	a3,a3,1
 67c:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 67e:	00054783          	lbu	a5,0(a0)
 682:	0005c703          	lbu	a4,0(a1)
 686:	00e79863          	bne	a5,a4,696 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 68a:	0505                	addi	a0,a0,1
    p2++;
 68c:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 68e:	fed518e3          	bne	a0,a3,67e <memcmp+0x14>
  }
  return 0;
 692:	4501                	li	a0,0
 694:	a019                	j	69a <memcmp+0x30>
      return *p1 - *p2;
 696:	40e7853b          	subw	a0,a5,a4
}
 69a:	6422                	ld	s0,8(sp)
 69c:	0141                	addi	sp,sp,16
 69e:	8082                	ret
  return 0;
 6a0:	4501                	li	a0,0
 6a2:	bfe5                	j	69a <memcmp+0x30>

00000000000006a4 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 6a4:	1141                	addi	sp,sp,-16
 6a6:	e406                	sd	ra,8(sp)
 6a8:	e022                	sd	s0,0(sp)
 6aa:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 6ac:	f67ff0ef          	jal	612 <memmove>
}
 6b0:	60a2                	ld	ra,8(sp)
 6b2:	6402                	ld	s0,0(sp)
 6b4:	0141                	addi	sp,sp,16
 6b6:	8082                	ret

00000000000006b8 <sbrk>:

char *
sbrk(int n)
{
 6b8:	1141                	addi	sp,sp,-16
 6ba:	e406                	sd	ra,8(sp)
 6bc:	e022                	sd	s0,0(sp)
 6be:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 6c0:	4585                	li	a1,1
 6c2:	0b2000ef          	jal	774 <sys_sbrk>
}
 6c6:	60a2                	ld	ra,8(sp)
 6c8:	6402                	ld	s0,0(sp)
 6ca:	0141                	addi	sp,sp,16
 6cc:	8082                	ret

00000000000006ce <sbrklazy>:

char *
sbrklazy(int n)
{
 6ce:	1141                	addi	sp,sp,-16
 6d0:	e406                	sd	ra,8(sp)
 6d2:	e022                	sd	s0,0(sp)
 6d4:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 6d6:	4589                	li	a1,2
 6d8:	09c000ef          	jal	774 <sys_sbrk>
}
 6dc:	60a2                	ld	ra,8(sp)
 6de:	6402                	ld	s0,0(sp)
 6e0:	0141                	addi	sp,sp,16
 6e2:	8082                	ret

00000000000006e4 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 6e4:	4885                	li	a7,1
 ecall
 6e6:	00000073          	ecall
 ret
 6ea:	8082                	ret

00000000000006ec <exit>:
.global exit
exit:
 li a7, SYS_exit
 6ec:	4889                	li	a7,2
 ecall
 6ee:	00000073          	ecall
 ret
 6f2:	8082                	ret

00000000000006f4 <wait>:
.global wait
wait:
 li a7, SYS_wait
 6f4:	488d                	li	a7,3
 ecall
 6f6:	00000073          	ecall
 ret
 6fa:	8082                	ret

00000000000006fc <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 6fc:	4891                	li	a7,4
 ecall
 6fe:	00000073          	ecall
 ret
 702:	8082                	ret

0000000000000704 <read>:
.global read
read:
 li a7, SYS_read
 704:	4895                	li	a7,5
 ecall
 706:	00000073          	ecall
 ret
 70a:	8082                	ret

000000000000070c <write>:
.global write
write:
 li a7, SYS_write
 70c:	48c1                	li	a7,16
 ecall
 70e:	00000073          	ecall
 ret
 712:	8082                	ret

0000000000000714 <close>:
.global close
close:
 li a7, SYS_close
 714:	48d5                	li	a7,21
 ecall
 716:	00000073          	ecall
 ret
 71a:	8082                	ret

000000000000071c <kill>:
.global kill
kill:
 li a7, SYS_kill
 71c:	4899                	li	a7,6
 ecall
 71e:	00000073          	ecall
 ret
 722:	8082                	ret

0000000000000724 <exec>:
.global exec
exec:
 li a7, SYS_exec
 724:	489d                	li	a7,7
 ecall
 726:	00000073          	ecall
 ret
 72a:	8082                	ret

000000000000072c <open>:
.global open
open:
 li a7, SYS_open
 72c:	48bd                	li	a7,15
 ecall
 72e:	00000073          	ecall
 ret
 732:	8082                	ret

0000000000000734 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 734:	48c5                	li	a7,17
 ecall
 736:	00000073          	ecall
 ret
 73a:	8082                	ret

000000000000073c <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 73c:	48c9                	li	a7,18
 ecall
 73e:	00000073          	ecall
 ret
 742:	8082                	ret

0000000000000744 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 744:	48a1                	li	a7,8
 ecall
 746:	00000073          	ecall
 ret
 74a:	8082                	ret

000000000000074c <link>:
.global link
link:
 li a7, SYS_link
 74c:	48cd                	li	a7,19
 ecall
 74e:	00000073          	ecall
 ret
 752:	8082                	ret

0000000000000754 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 754:	48d1                	li	a7,20
 ecall
 756:	00000073          	ecall
 ret
 75a:	8082                	ret

000000000000075c <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 75c:	48a5                	li	a7,9
 ecall
 75e:	00000073          	ecall
 ret
 762:	8082                	ret

0000000000000764 <dup>:
.global dup
dup:
 li a7, SYS_dup
 764:	48a9                	li	a7,10
 ecall
 766:	00000073          	ecall
 ret
 76a:	8082                	ret

000000000000076c <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 76c:	48ad                	li	a7,11
 ecall
 76e:	00000073          	ecall
 ret
 772:	8082                	ret

0000000000000774 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 774:	48b1                	li	a7,12
 ecall
 776:	00000073          	ecall
 ret
 77a:	8082                	ret

000000000000077c <pause>:
.global pause
pause:
 li a7, SYS_pause
 77c:	48b5                	li	a7,13
 ecall
 77e:	00000073          	ecall
 ret
 782:	8082                	ret

0000000000000784 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 784:	48b9                	li	a7,14
 ecall
 786:	00000073          	ecall
 ret
 78a:	8082                	ret

000000000000078c <sync>:
.global sync
sync:
 li a7, SYS_sync
 78c:	48d9                	li	a7,22
 ecall
 78e:	00000073          	ecall
 ret
 792:	8082                	ret

0000000000000794 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 794:	48e5                	li	a7,25
 ecall
 796:	00000073          	ecall
 ret
 79a:	8082                	ret

000000000000079c <trace>:
.global trace
trace:
 li a7, SYS_trace
 79c:	48f1                	li	a7,28
 ecall
 79e:	00000073          	ecall
 ret
 7a2:	8082                	ret

00000000000007a4 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 7a4:	48e9                	li	a7,26
 ecall
 7a6:	00000073          	ecall
 ret
 7aa:	8082                	ret

00000000000007ac <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 7ac:	48ed                	li	a7,27
 ecall
 7ae:	00000073          	ecall
 ret
 7b2:	8082                	ret

00000000000007b4 <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 7b4:	48dd                	li	a7,23
 ecall
 7b6:	00000073          	ecall
 ret
 7ba:	8082                	ret

00000000000007bc <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 7bc:	48e1                	li	a7,24
 ecall
 7be:	00000073          	ecall
 ret
 7c2:	8082                	ret

00000000000007c4 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 7c4:	1101                	addi	sp,sp,-32
 7c6:	ec06                	sd	ra,24(sp)
 7c8:	e822                	sd	s0,16(sp)
 7ca:	1000                	addi	s0,sp,32
 7cc:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 7d0:	4605                	li	a2,1
 7d2:	fef40593          	addi	a1,s0,-17
 7d6:	f37ff0ef          	jal	70c <write>
}
 7da:	60e2                	ld	ra,24(sp)
 7dc:	6442                	ld	s0,16(sp)
 7de:	6105                	addi	sp,sp,32
 7e0:	8082                	ret

00000000000007e2 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 7e2:	715d                	addi	sp,sp,-80
 7e4:	e486                	sd	ra,72(sp)
 7e6:	e0a2                	sd	s0,64(sp)
 7e8:	f84a                	sd	s2,48(sp)
 7ea:	0880                	addi	s0,sp,80
 7ec:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 7ee:	c299                	beqz	a3,7f4 <printint+0x12>
 7f0:	0805c363          	bltz	a1,876 <printint+0x94>
  neg = 0;
 7f4:	4881                	li	a7,0
 7f6:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 7fa:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 7fc:	00000517          	auipc	a0,0x0
 800:	55450513          	addi	a0,a0,1364 # d50 <digits>
 804:	883e                	mv	a6,a5
 806:	2785                	addiw	a5,a5,1
 808:	02c5f733          	remu	a4,a1,a2
 80c:	972a                	add	a4,a4,a0
 80e:	00074703          	lbu	a4,0(a4)
 812:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 816:	872e                	mv	a4,a1
 818:	02c5d5b3          	divu	a1,a1,a2
 81c:	0685                	addi	a3,a3,1
 81e:	fec773e3          	bgeu	a4,a2,804 <printint+0x22>
  if (neg)
 822:	00088b63          	beqz	a7,838 <printint+0x56>
    buf[i++] = '-';
 826:	fd078793          	addi	a5,a5,-48
 82a:	97a2                	add	a5,a5,s0
 82c:	02d00713          	li	a4,45
 830:	fee78423          	sb	a4,-24(a5)
 834:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 838:	02f05a63          	blez	a5,86c <printint+0x8a>
 83c:	fc26                	sd	s1,56(sp)
 83e:	f44e                	sd	s3,40(sp)
 840:	fb840713          	addi	a4,s0,-72
 844:	00f704b3          	add	s1,a4,a5
 848:	fff70993          	addi	s3,a4,-1
 84c:	99be                	add	s3,s3,a5
 84e:	37fd                	addiw	a5,a5,-1
 850:	1782                	slli	a5,a5,0x20
 852:	9381                	srli	a5,a5,0x20
 854:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 858:	fff4c583          	lbu	a1,-1(s1)
 85c:	854a                	mv	a0,s2
 85e:	f67ff0ef          	jal	7c4 <putc>
  while (--i >= 0)
 862:	14fd                	addi	s1,s1,-1
 864:	ff349ae3          	bne	s1,s3,858 <printint+0x76>
 868:	74e2                	ld	s1,56(sp)
 86a:	79a2                	ld	s3,40(sp)
}
 86c:	60a6                	ld	ra,72(sp)
 86e:	6406                	ld	s0,64(sp)
 870:	7942                	ld	s2,48(sp)
 872:	6161                	addi	sp,sp,80
 874:	8082                	ret
    x = -xx;
 876:	40b005b3          	neg	a1,a1
    neg = 1;
 87a:	4885                	li	a7,1
    x = -xx;
 87c:	bfad                	j	7f6 <printint+0x14>

000000000000087e <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 87e:	711d                	addi	sp,sp,-96
 880:	ec86                	sd	ra,88(sp)
 882:	e8a2                	sd	s0,80(sp)
 884:	e0ca                	sd	s2,64(sp)
 886:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 888:	0005c903          	lbu	s2,0(a1)
 88c:	28090663          	beqz	s2,b18 <vprintf+0x29a>
 890:	e4a6                	sd	s1,72(sp)
 892:	fc4e                	sd	s3,56(sp)
 894:	f852                	sd	s4,48(sp)
 896:	f456                	sd	s5,40(sp)
 898:	f05a                	sd	s6,32(sp)
 89a:	ec5e                	sd	s7,24(sp)
 89c:	e862                	sd	s8,16(sp)
 89e:	e466                	sd	s9,8(sp)
 8a0:	8b2a                	mv	s6,a0
 8a2:	8a2e                	mv	s4,a1
 8a4:	8bb2                	mv	s7,a2
  state = 0;
 8a6:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 8a8:	4481                	li	s1,0
 8aa:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 8ac:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 8b0:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 8b4:	06c00c93          	li	s9,108
 8b8:	a005                	j	8d8 <vprintf+0x5a>
        putc(fd, c0);
 8ba:	85ca                	mv	a1,s2
 8bc:	855a                	mv	a0,s6
 8be:	f07ff0ef          	jal	7c4 <putc>
 8c2:	a019                	j	8c8 <vprintf+0x4a>
    } else if (state == '%') {
 8c4:	03598263          	beq	s3,s5,8e8 <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 8c8:	2485                	addiw	s1,s1,1
 8ca:	8726                	mv	a4,s1
 8cc:	009a07b3          	add	a5,s4,s1
 8d0:	0007c903          	lbu	s2,0(a5)
 8d4:	22090a63          	beqz	s2,b08 <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 8d8:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 8dc:	fe0994e3          	bnez	s3,8c4 <vprintf+0x46>
      if (c0 == '%') {
 8e0:	fd579de3          	bne	a5,s5,8ba <vprintf+0x3c>
        state = '%';
 8e4:	89be                	mv	s3,a5
 8e6:	b7cd                	j	8c8 <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 8e8:	00ea06b3          	add	a3,s4,a4
 8ec:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 8f0:	8636                	mv	a2,a3
      if (c1)
 8f2:	c681                	beqz	a3,8fa <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 8f4:	9752                	add	a4,a4,s4
 8f6:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 8fa:	05878363          	beq	a5,s8,940 <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 8fe:	05978d63          	beq	a5,s9,958 <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 902:	07500713          	li	a4,117
 906:	0ee78763          	beq	a5,a4,9f4 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 90a:	07800713          	li	a4,120
 90e:	12e78963          	beq	a5,a4,a40 <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 912:	07000713          	li	a4,112
 916:	14e78e63          	beq	a5,a4,a72 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 91a:	06300713          	li	a4,99
 91e:	18e78e63          	beq	a5,a4,aba <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 922:	07300713          	li	a4,115
 926:	1ae78463          	beq	a5,a4,ace <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 92a:	02500713          	li	a4,37
 92e:	04e79563          	bne	a5,a4,978 <vprintf+0xfa>
        putc(fd, '%');
 932:	02500593          	li	a1,37
 936:	855a                	mv	a0,s6
 938:	e8dff0ef          	jal	7c4 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 93c:	4981                	li	s3,0
 93e:	b769                	j	8c8 <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 940:	008b8913          	addi	s2,s7,8
 944:	4685                	li	a3,1
 946:	4629                	li	a2,10
 948:	000ba583          	lw	a1,0(s7)
 94c:	855a                	mv	a0,s6
 94e:	e95ff0ef          	jal	7e2 <printint>
 952:	8bca                	mv	s7,s2
      state = 0;
 954:	4981                	li	s3,0
 956:	bf8d                	j	8c8 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 958:	06400793          	li	a5,100
 95c:	02f68963          	beq	a3,a5,98e <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 960:	06c00793          	li	a5,108
 964:	04f68263          	beq	a3,a5,9a8 <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 968:	07500793          	li	a5,117
 96c:	0af68063          	beq	a3,a5,a0c <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 970:	07800793          	li	a5,120
 974:	0ef68263          	beq	a3,a5,a58 <vprintf+0x1da>
        putc(fd, '%');
 978:	02500593          	li	a1,37
 97c:	855a                	mv	a0,s6
 97e:	e47ff0ef          	jal	7c4 <putc>
        putc(fd, c0);
 982:	85ca                	mv	a1,s2
 984:	855a                	mv	a0,s6
 986:	e3fff0ef          	jal	7c4 <putc>
      state = 0;
 98a:	4981                	li	s3,0
 98c:	bf35                	j	8c8 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 98e:	008b8913          	addi	s2,s7,8
 992:	4685                	li	a3,1
 994:	4629                	li	a2,10
 996:	000bb583          	ld	a1,0(s7)
 99a:	855a                	mv	a0,s6
 99c:	e47ff0ef          	jal	7e2 <printint>
        i += 1;
 9a0:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 9a2:	8bca                	mv	s7,s2
      state = 0;
 9a4:	4981                	li	s3,0
        i += 1;
 9a6:	b70d                	j	8c8 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 9a8:	06400793          	li	a5,100
 9ac:	02f60763          	beq	a2,a5,9da <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 9b0:	07500793          	li	a5,117
 9b4:	06f60963          	beq	a2,a5,a26 <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 9b8:	07800793          	li	a5,120
 9bc:	faf61ee3          	bne	a2,a5,978 <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 9c0:	008b8913          	addi	s2,s7,8
 9c4:	4681                	li	a3,0
 9c6:	4641                	li	a2,16
 9c8:	000bb583          	ld	a1,0(s7)
 9cc:	855a                	mv	a0,s6
 9ce:	e15ff0ef          	jal	7e2 <printint>
        i += 2;
 9d2:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 9d4:	8bca                	mv	s7,s2
      state = 0;
 9d6:	4981                	li	s3,0
        i += 2;
 9d8:	bdc5                	j	8c8 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 9da:	008b8913          	addi	s2,s7,8
 9de:	4685                	li	a3,1
 9e0:	4629                	li	a2,10
 9e2:	000bb583          	ld	a1,0(s7)
 9e6:	855a                	mv	a0,s6
 9e8:	dfbff0ef          	jal	7e2 <printint>
        i += 2;
 9ec:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 9ee:	8bca                	mv	s7,s2
      state = 0;
 9f0:	4981                	li	s3,0
        i += 2;
 9f2:	bdd9                	j	8c8 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 9f4:	008b8913          	addi	s2,s7,8
 9f8:	4681                	li	a3,0
 9fa:	4629                	li	a2,10
 9fc:	000be583          	lwu	a1,0(s7)
 a00:	855a                	mv	a0,s6
 a02:	de1ff0ef          	jal	7e2 <printint>
 a06:	8bca                	mv	s7,s2
      state = 0;
 a08:	4981                	li	s3,0
 a0a:	bd7d                	j	8c8 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 a0c:	008b8913          	addi	s2,s7,8
 a10:	4681                	li	a3,0
 a12:	4629                	li	a2,10
 a14:	000bb583          	ld	a1,0(s7)
 a18:	855a                	mv	a0,s6
 a1a:	dc9ff0ef          	jal	7e2 <printint>
        i += 1;
 a1e:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 a20:	8bca                	mv	s7,s2
      state = 0;
 a22:	4981                	li	s3,0
        i += 1;
 a24:	b555                	j	8c8 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 a26:	008b8913          	addi	s2,s7,8
 a2a:	4681                	li	a3,0
 a2c:	4629                	li	a2,10
 a2e:	000bb583          	ld	a1,0(s7)
 a32:	855a                	mv	a0,s6
 a34:	dafff0ef          	jal	7e2 <printint>
        i += 2;
 a38:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 a3a:	8bca                	mv	s7,s2
      state = 0;
 a3c:	4981                	li	s3,0
        i += 2;
 a3e:	b569                	j	8c8 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 a40:	008b8913          	addi	s2,s7,8
 a44:	4681                	li	a3,0
 a46:	4641                	li	a2,16
 a48:	000be583          	lwu	a1,0(s7)
 a4c:	855a                	mv	a0,s6
 a4e:	d95ff0ef          	jal	7e2 <printint>
 a52:	8bca                	mv	s7,s2
      state = 0;
 a54:	4981                	li	s3,0
 a56:	bd8d                	j	8c8 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 a58:	008b8913          	addi	s2,s7,8
 a5c:	4681                	li	a3,0
 a5e:	4641                	li	a2,16
 a60:	000bb583          	ld	a1,0(s7)
 a64:	855a                	mv	a0,s6
 a66:	d7dff0ef          	jal	7e2 <printint>
        i += 1;
 a6a:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 a6c:	8bca                	mv	s7,s2
      state = 0;
 a6e:	4981                	li	s3,0
        i += 1;
 a70:	bda1                	j	8c8 <vprintf+0x4a>
 a72:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 a74:	008b8d13          	addi	s10,s7,8
 a78:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 a7c:	03000593          	li	a1,48
 a80:	855a                	mv	a0,s6
 a82:	d43ff0ef          	jal	7c4 <putc>
  putc(fd, 'x');
 a86:	07800593          	li	a1,120
 a8a:	855a                	mv	a0,s6
 a8c:	d39ff0ef          	jal	7c4 <putc>
 a90:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 a92:	00000b97          	auipc	s7,0x0
 a96:	2beb8b93          	addi	s7,s7,702 # d50 <digits>
 a9a:	03c9d793          	srli	a5,s3,0x3c
 a9e:	97de                	add	a5,a5,s7
 aa0:	0007c583          	lbu	a1,0(a5)
 aa4:	855a                	mv	a0,s6
 aa6:	d1fff0ef          	jal	7c4 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 aaa:	0992                	slli	s3,s3,0x4
 aac:	397d                	addiw	s2,s2,-1
 aae:	fe0916e3          	bnez	s2,a9a <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 ab2:	8bea                	mv	s7,s10
      state = 0;
 ab4:	4981                	li	s3,0
 ab6:	6d02                	ld	s10,0(sp)
 ab8:	bd01                	j	8c8 <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 aba:	008b8913          	addi	s2,s7,8
 abe:	000bc583          	lbu	a1,0(s7)
 ac2:	855a                	mv	a0,s6
 ac4:	d01ff0ef          	jal	7c4 <putc>
 ac8:	8bca                	mv	s7,s2
      state = 0;
 aca:	4981                	li	s3,0
 acc:	bbf5                	j	8c8 <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 ace:	008b8993          	addi	s3,s7,8
 ad2:	000bb903          	ld	s2,0(s7)
 ad6:	00090f63          	beqz	s2,af4 <vprintf+0x276>
        for (; *s; s++)
 ada:	00094583          	lbu	a1,0(s2)
 ade:	c195                	beqz	a1,b02 <vprintf+0x284>
          putc(fd, *s);
 ae0:	855a                	mv	a0,s6
 ae2:	ce3ff0ef          	jal	7c4 <putc>
        for (; *s; s++)
 ae6:	0905                	addi	s2,s2,1
 ae8:	00094583          	lbu	a1,0(s2)
 aec:	f9f5                	bnez	a1,ae0 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 aee:	8bce                	mv	s7,s3
      state = 0;
 af0:	4981                	li	s3,0
 af2:	bbd9                	j	8c8 <vprintf+0x4a>
          s = "(null)";
 af4:	00000917          	auipc	s2,0x0
 af8:	25490913          	addi	s2,s2,596 # d48 <malloc+0x148>
        for (; *s; s++)
 afc:	02800593          	li	a1,40
 b00:	b7c5                	j	ae0 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 b02:	8bce                	mv	s7,s3
      state = 0;
 b04:	4981                	li	s3,0
 b06:	b3c9                	j	8c8 <vprintf+0x4a>
 b08:	64a6                	ld	s1,72(sp)
 b0a:	79e2                	ld	s3,56(sp)
 b0c:	7a42                	ld	s4,48(sp)
 b0e:	7aa2                	ld	s5,40(sp)
 b10:	7b02                	ld	s6,32(sp)
 b12:	6be2                	ld	s7,24(sp)
 b14:	6c42                	ld	s8,16(sp)
 b16:	6ca2                	ld	s9,8(sp)
    }
  }
}
 b18:	60e6                	ld	ra,88(sp)
 b1a:	6446                	ld	s0,80(sp)
 b1c:	6906                	ld	s2,64(sp)
 b1e:	6125                	addi	sp,sp,96
 b20:	8082                	ret

0000000000000b22 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 b22:	715d                	addi	sp,sp,-80
 b24:	ec06                	sd	ra,24(sp)
 b26:	e822                	sd	s0,16(sp)
 b28:	1000                	addi	s0,sp,32
 b2a:	e010                	sd	a2,0(s0)
 b2c:	e414                	sd	a3,8(s0)
 b2e:	e818                	sd	a4,16(s0)
 b30:	ec1c                	sd	a5,24(s0)
 b32:	03043023          	sd	a6,32(s0)
 b36:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 b3a:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 b3e:	8622                	mv	a2,s0
 b40:	d3fff0ef          	jal	87e <vprintf>
}
 b44:	60e2                	ld	ra,24(sp)
 b46:	6442                	ld	s0,16(sp)
 b48:	6161                	addi	sp,sp,80
 b4a:	8082                	ret

0000000000000b4c <printf>:

void
printf(const char *fmt, ...)
{
 b4c:	711d                	addi	sp,sp,-96
 b4e:	ec06                	sd	ra,24(sp)
 b50:	e822                	sd	s0,16(sp)
 b52:	1000                	addi	s0,sp,32
 b54:	e40c                	sd	a1,8(s0)
 b56:	e810                	sd	a2,16(s0)
 b58:	ec14                	sd	a3,24(s0)
 b5a:	f018                	sd	a4,32(s0)
 b5c:	f41c                	sd	a5,40(s0)
 b5e:	03043823          	sd	a6,48(s0)
 b62:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 b66:	00840613          	addi	a2,s0,8
 b6a:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 b6e:	85aa                	mv	a1,a0
 b70:	4505                	li	a0,1
 b72:	d0dff0ef          	jal	87e <vprintf>
}
 b76:	60e2                	ld	ra,24(sp)
 b78:	6442                	ld	s0,16(sp)
 b7a:	6125                	addi	sp,sp,96
 b7c:	8082                	ret

0000000000000b7e <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 b7e:	1141                	addi	sp,sp,-16
 b80:	e422                	sd	s0,8(sp)
 b82:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 b84:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b88:	00001797          	auipc	a5,0x1
 b8c:	4807b783          	ld	a5,1152(a5) # 2008 <freep>
 b90:	a02d                	j	bba <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 b92:	4618                	lw	a4,8(a2)
 b94:	9f2d                	addw	a4,a4,a1
 b96:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 b9a:	6398                	ld	a4,0(a5)
 b9c:	6310                	ld	a2,0(a4)
 b9e:	a83d                	j	bdc <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 ba0:	ff852703          	lw	a4,-8(a0)
 ba4:	9f31                	addw	a4,a4,a2
 ba6:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 ba8:	ff053683          	ld	a3,-16(a0)
 bac:	a091                	j	bf0 <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 bae:	6398                	ld	a4,0(a5)
 bb0:	00e7e463          	bltu	a5,a4,bb8 <free+0x3a>
 bb4:	00e6ea63          	bltu	a3,a4,bc8 <free+0x4a>
{
 bb8:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 bba:	fed7fae3          	bgeu	a5,a3,bae <free+0x30>
 bbe:	6398                	ld	a4,0(a5)
 bc0:	00e6e463          	bltu	a3,a4,bc8 <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 bc4:	fee7eae3          	bltu	a5,a4,bb8 <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 bc8:	ff852583          	lw	a1,-8(a0)
 bcc:	6390                	ld	a2,0(a5)
 bce:	02059813          	slli	a6,a1,0x20
 bd2:	01c85713          	srli	a4,a6,0x1c
 bd6:	9736                	add	a4,a4,a3
 bd8:	fae60de3          	beq	a2,a4,b92 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 bdc:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 be0:	4790                	lw	a2,8(a5)
 be2:	02061593          	slli	a1,a2,0x20
 be6:	01c5d713          	srli	a4,a1,0x1c
 bea:	973e                	add	a4,a4,a5
 bec:	fae68ae3          	beq	a3,a4,ba0 <free+0x22>
    p->s.ptr = bp->s.ptr;
 bf0:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 bf2:	00001717          	auipc	a4,0x1
 bf6:	40f73b23          	sd	a5,1046(a4) # 2008 <freep>
}
 bfa:	6422                	ld	s0,8(sp)
 bfc:	0141                	addi	sp,sp,16
 bfe:	8082                	ret

0000000000000c00 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 c00:	7139                	addi	sp,sp,-64
 c02:	fc06                	sd	ra,56(sp)
 c04:	f822                	sd	s0,48(sp)
 c06:	f426                	sd	s1,40(sp)
 c08:	ec4e                	sd	s3,24(sp)
 c0a:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 c0c:	02051493          	slli	s1,a0,0x20
 c10:	9081                	srli	s1,s1,0x20
 c12:	04bd                	addi	s1,s1,15
 c14:	8091                	srli	s1,s1,0x4
 c16:	0014899b          	addiw	s3,s1,1
 c1a:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 c1c:	00001517          	auipc	a0,0x1
 c20:	3ec53503          	ld	a0,1004(a0) # 2008 <freep>
 c24:	c915                	beqz	a0,c58 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 c26:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 c28:	4798                	lw	a4,8(a5)
 c2a:	08977a63          	bgeu	a4,s1,cbe <malloc+0xbe>
 c2e:	f04a                	sd	s2,32(sp)
 c30:	e852                	sd	s4,16(sp)
 c32:	e456                	sd	s5,8(sp)
 c34:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 c36:	8a4e                	mv	s4,s3
 c38:	0009871b          	sext.w	a4,s3
 c3c:	6685                	lui	a3,0x1
 c3e:	00d77363          	bgeu	a4,a3,c44 <malloc+0x44>
 c42:	6a05                	lui	s4,0x1
 c44:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 c48:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 c4c:	00001917          	auipc	s2,0x1
 c50:	3bc90913          	addi	s2,s2,956 # 2008 <freep>
  if (p == SBRK_ERROR)
 c54:	5afd                	li	s5,-1
 c56:	a081                	j	c96 <malloc+0x96>
 c58:	f04a                	sd	s2,32(sp)
 c5a:	e852                	sd	s4,16(sp)
 c5c:	e456                	sd	s5,8(sp)
 c5e:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 c60:	00012797          	auipc	a5,0x12
 c64:	9f078793          	addi	a5,a5,-1552 # 12650 <base>
 c68:	00001717          	auipc	a4,0x1
 c6c:	3af73023          	sd	a5,928(a4) # 2008 <freep>
 c70:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 c72:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 c76:	b7c1                	j	c36 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 c78:	6398                	ld	a4,0(a5)
 c7a:	e118                	sd	a4,0(a0)
 c7c:	a8a9                	j	cd6 <malloc+0xd6>
  hp->s.size = nu;
 c7e:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 c82:	0541                	addi	a0,a0,16
 c84:	efbff0ef          	jal	b7e <free>
  return freep;
 c88:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 c8c:	c12d                	beqz	a0,cee <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 c8e:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 c90:	4798                	lw	a4,8(a5)
 c92:	02977263          	bgeu	a4,s1,cb6 <malloc+0xb6>
    if (p == freep)
 c96:	00093703          	ld	a4,0(s2)
 c9a:	853e                	mv	a0,a5
 c9c:	fef719e3          	bne	a4,a5,c8e <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 ca0:	8552                	mv	a0,s4
 ca2:	a17ff0ef          	jal	6b8 <sbrk>
  if (p == SBRK_ERROR)
 ca6:	fd551ce3          	bne	a0,s5,c7e <malloc+0x7e>
        return 0;
 caa:	4501                	li	a0,0
 cac:	7902                	ld	s2,32(sp)
 cae:	6a42                	ld	s4,16(sp)
 cb0:	6aa2                	ld	s5,8(sp)
 cb2:	6b02                	ld	s6,0(sp)
 cb4:	a03d                	j	ce2 <malloc+0xe2>
 cb6:	7902                	ld	s2,32(sp)
 cb8:	6a42                	ld	s4,16(sp)
 cba:	6aa2                	ld	s5,8(sp)
 cbc:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 cbe:	fae48de3          	beq	s1,a4,c78 <malloc+0x78>
        p->s.size -= nunits;
 cc2:	4137073b          	subw	a4,a4,s3
 cc6:	c798                	sw	a4,8(a5)
        p += p->s.size;
 cc8:	02071693          	slli	a3,a4,0x20
 ccc:	01c6d713          	srli	a4,a3,0x1c
 cd0:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 cd2:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 cd6:	00001717          	auipc	a4,0x1
 cda:	32a73923          	sd	a0,818(a4) # 2008 <freep>
      return (void *)(p + 1);
 cde:	01078513          	addi	a0,a5,16
  }
}
 ce2:	70e2                	ld	ra,56(sp)
 ce4:	7442                	ld	s0,48(sp)
 ce6:	74a2                	ld	s1,40(sp)
 ce8:	69e2                	ld	s3,24(sp)
 cea:	6121                	addi	sp,sp,64
 cec:	8082                	ret
 cee:	7902                	ld	s2,32(sp)
 cf0:	6a42                	ld	s4,16(sp)
 cf2:	6aa2                	ld	s5,8(sp)
 cf4:	6b02                	ld	s6,0(sp)
 cf6:	b7f5                	j	ce2 <malloc+0xe2>
