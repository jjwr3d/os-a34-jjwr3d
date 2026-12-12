
user/_mlfqtest:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <get_my_info>:

struct pinfo buf[64];

int
get_my_info(int pid, int *level, int *runticks)
{
   0:	7179                	addi	sp,sp,-48
   2:	f406                	sd	ra,40(sp)
   4:	f022                	sd	s0,32(sp)
   6:	ec26                	sd	s1,24(sp)
   8:	e84a                	sd	s2,16(sp)
   a:	e44e                	sd	s3,8(sp)
   c:	1800                	addi	s0,sp,48
   e:	84aa                	mv	s1,a0
  10:	89ae                	mv	s3,a1
  12:	8932                	mv	s2,a2
  int n = getpinfo(buf, 64);
  14:	04000593          	li	a1,64
  18:	00002517          	auipc	a0,0x2
  1c:	ff850513          	addi	a0,a0,-8 # 2010 <buf>
  20:	7c4000ef          	jal	7e4 <getpinfo>
  for (int i = 0; i < n; i++) {
  24:	04a05c63          	blez	a0,7c <get_my_info+0x7c>
  28:	00002717          	auipc	a4,0x2
  2c:	fe870713          	addi	a4,a4,-24 # 2010 <buf>
  30:	4781                	li	a5,0
    if (buf[i].pid == pid) {
  32:	4314                	lw	a3,0(a4)
  34:	00968963          	beq	a3,s1,46 <get_my_info+0x46>
  for (int i = 0; i < n; i++) {
  38:	2785                	addiw	a5,a5,1
  3a:	02870713          	addi	a4,a4,40
  3e:	fef51ae3          	bne	a0,a5,32 <get_my_info+0x32>
      *level = buf[i].level;
      *runticks = buf[i].runticks;
      return 0;
    }
  }
  return -1;
  42:	557d                	li	a0,-1
  44:	a02d                	j	6e <get_my_info+0x6e>
      *level = buf[i].level;
  46:	00002617          	auipc	a2,0x2
  4a:	fca60613          	addi	a2,a2,-54 # 2010 <buf>
  4e:	00279713          	slli	a4,a5,0x2
  52:	00f706b3          	add	a3,a4,a5
  56:	068e                	slli	a3,a3,0x3
  58:	96b2                	add	a3,a3,a2
  5a:	4694                	lw	a3,8(a3)
  5c:	00d9a023          	sw	a3,0(s3)
      *runticks = buf[i].runticks;
  60:	973e                	add	a4,a4,a5
  62:	070e                	slli	a4,a4,0x3
  64:	963a                	add	a2,a2,a4
  66:	465c                	lw	a5,12(a2)
  68:	00f92023          	sw	a5,0(s2)
      return 0;
  6c:	4501                	li	a0,0
}
  6e:	70a2                	ld	ra,40(sp)
  70:	7402                	ld	s0,32(sp)
  72:	64e2                	ld	s1,24(sp)
  74:	6942                	ld	s2,16(sp)
  76:	69a2                	ld	s3,8(sp)
  78:	6145                	addi	sp,sp,48
  7a:	8082                	ret
  return -1;
  7c:	557d                	li	a0,-1
  7e:	bfc5                	j	6e <get_my_info+0x6e>

0000000000000080 <main>:

int
main(int argc, char *argv[])
{
  80:	711d                	addi	sp,sp,-96
  82:	ec86                	sd	ra,88(sp)
  84:	e8a2                	sd	s0,80(sp)
  86:	e4a6                	sd	s1,72(sp)
  88:	e0ca                	sd	s2,64(sp)
  8a:	fc4e                	sd	s3,56(sp)
  8c:	f852                	sd	s4,48(sp)
  8e:	f456                	sd	s5,40(sp)
  90:	f05a                	sd	s6,32(sp)
  92:	ec5e                	sd	s7,24(sp)
  94:	1080                	addi	s0,sp,96
  int pid = getpid();
  96:	726000ef          	jal	7bc <getpid>
  9a:	8aaa                	mv	s5,a0
  int lvl = 0, rt = 0;
  9c:	fa042623          	sw	zero,-84(s0)
  a0:	fa042423          	sw	zero,-88(s0)

  get_my_info(pid, &lvl, &rt);
  a4:	fa840613          	addi	a2,s0,-88
  a8:	fac40593          	addi	a1,s0,-84
  ac:	f55ff0ef          	jal	0 <get_my_info>
  printf("mlfqtest: starting (pid %d, level %d, runticks %d)\n", pid, lvl, rt);
  b0:	fa842683          	lw	a3,-88(s0)
  b4:	fac42603          	lw	a2,-84(s0)
  b8:	85d6                	mv	a1,s5
  ba:	00001517          	auipc	a0,0x1
  be:	c9650513          	addi	a0,a0,-874 # d50 <malloc+0x100>
  c2:	2db000ef          	jal	b9c <printf>

  int last_level = -1;
  volatile int x = 0;
  c6:	fa042223          	sw	zero,-92(s0)
  for (int iter = 0; iter < 500000000; iter++) {
  ca:	4481                	li	s1,0
  int last_level = -1;
  cc:	5b7d                	li	s6,-1
    x += iter;
    if (iter % 5000000 == 0) {
  ce:	004c59b7          	lui	s3,0x4c5
  d2:	b409899b          	addiw	s3,s3,-1216 # 4c4b40 <base+0x4b1cf0>
      if (get_my_info(pid, &lvl, &rt) == 0 && lvl != last_level) {
        printf("  [runticks=%d] transitioned to MLFQ level %d\n", rt, lvl);
  d6:	00001b97          	auipc	s7,0x1
  da:	cb2b8b93          	addi	s7,s7,-846 # d88 <malloc+0x138>
  for (int iter = 0; iter < 500000000; iter++) {
  de:	1dcd6937          	lui	s2,0x1dcd6
  e2:	50090913          	addi	s2,s2,1280 # 1dcd6500 <base+0x1dcc36b0>
  e6:	a819                	j	fc <main+0x7c>
        printf("  [runticks=%d] transitioned to MLFQ level %d\n", rt, lvl);
  e8:	8652                	mv	a2,s4
  ea:	fa842583          	lw	a1,-88(s0)
  ee:	855e                	mv	a0,s7
  f0:	2ad000ef          	jal	b9c <printf>
        last_level = lvl;
  f4:	8b52                	mv	s6,s4
  for (int iter = 0; iter < 500000000; iter++) {
  f6:	2485                	addiw	s1,s1,1
  f8:	03248863          	beq	s1,s2,128 <main+0xa8>
    x += iter;
  fc:	fa442783          	lw	a5,-92(s0)
 100:	9fa5                	addw	a5,a5,s1
 102:	faf42223          	sw	a5,-92(s0)
    if (iter % 5000000 == 0) {
 106:	0334e7bb          	remw	a5,s1,s3
 10a:	f7f5                	bnez	a5,f6 <main+0x76>
      if (get_my_info(pid, &lvl, &rt) == 0 && lvl != last_level) {
 10c:	fa840613          	addi	a2,s0,-88
 110:	fac40593          	addi	a1,s0,-84
 114:	8556                	mv	a0,s5
 116:	eebff0ef          	jal	0 <get_my_info>
 11a:	fd71                	bnez	a0,f6 <main+0x76>
 11c:	fac42a03          	lw	s4,-84(s0)
 120:	fd6a14e3          	bne	s4,s6,e8 <main+0x68>
 124:	8b52                	mv	s6,s4
 126:	bfc1                	j	f6 <main+0x76>
      }
    }
  }

  printf("mlfqtest: DONE\n");
 128:	00001517          	auipc	a0,0x1
 12c:	c9050513          	addi	a0,a0,-880 # db8 <malloc+0x168>
 130:	26d000ef          	jal	b9c <printf>
  exit(0);
 134:	4501                	li	a0,0
 136:	606000ef          	jal	73c <exit>

000000000000013a <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
 13a:	1141                	addi	sp,sp,-16
 13c:	e422                	sd	s0,8(sp)
 13e:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
 140:	00005797          	auipc	a5,0x5
 144:	9407ac23          	sw	zero,-1704(a5) # 4a98 <threads+0x2088>
 148:	00007797          	auipc	a5,0x7
 14c:	9c07ac23          	sw	zero,-1576(a5) # 6b20 <threads+0x4110>
 150:	00009797          	auipc	a5,0x9
 154:	a407ac23          	sw	zero,-1448(a5) # 8ba8 <threads+0x6198>
 158:	0000b797          	auipc	a5,0xb
 15c:	ac07ac23          	sw	zero,-1320(a5) # ac30 <threads+0x8220>
 160:	0000d797          	auipc	a5,0xd
 164:	b407ac23          	sw	zero,-1192(a5) # ccb8 <threads+0xa2a8>
 168:	0000f797          	auipc	a5,0xf
 16c:	bc07ac23          	sw	zero,-1064(a5) # ed40 <threads+0xc330>
 170:	00011797          	auipc	a5,0x11
 174:	c407ac23          	sw	zero,-936(a5) # 10dc8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
 178:	4785                	li	a5,1
 17a:	00003717          	auipc	a4,0x3
 17e:	88f72b23          	sw	a5,-1898(a4) # 2a10 <threads>
  current_tid = 0;
 182:	00002797          	auipc	a5,0x2
 186:	e607af23          	sw	zero,-386(a5) # 2000 <current_tid>
}
 18a:	6422                	ld	s0,8(sp)
 18c:	0141                	addi	sp,sp,16
 18e:	8082                	ret

0000000000000190 <thread_self>:

int
thread_self(void)
{
 190:	1141                	addi	sp,sp,-16
 192:	e422                	sd	s0,8(sp)
 194:	0800                	addi	s0,sp,16
  return current_tid;
}
 196:	00002517          	auipc	a0,0x2
 19a:	e6a52503          	lw	a0,-406(a0) # 2000 <current_tid>
 19e:	6422                	ld	s0,8(sp)
 1a0:	0141                	addi	sp,sp,16
 1a2:	8082                	ret

00000000000001a4 <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
 1a4:	7139                	addi	sp,sp,-64
 1a6:	fc06                	sd	ra,56(sp)
 1a8:	f822                	sd	s0,48(sp)
 1aa:	f426                	sd	s1,40(sp)
 1ac:	f04a                	sd	s2,32(sp)
 1ae:	ec4e                	sd	s3,24(sp)
 1b0:	e852                	sd	s4,16(sp)
 1b2:	e456                	sd	s5,8(sp)
 1b4:	e05a                	sd	s6,0(sp)
 1b6:	0080                	addi	s0,sp,64
 1b8:	8aaa                	mv	s5,a0
 1ba:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
 1bc:	00005797          	auipc	a5,0x5
 1c0:	8dc78793          	addi	a5,a5,-1828 # 4a98 <threads+0x2088>
 1c4:	4485                	li	s1,1
 1c6:	6689                	lui	a3,0x2
 1c8:	08868693          	addi	a3,a3,136 # 2088 <buf+0x78>
 1cc:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
 1ce:	4398                	lw	a4,0(a5)
 1d0:	c719                	beqz	a4,1de <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
 1d2:	2485                	addiw	s1,s1,1
 1d4:	97b6                	add	a5,a5,a3
 1d6:	fec49ce3          	bne	s1,a2,1ce <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 1da:	54fd                	li	s1,-1
 1dc:	a0b9                	j	22a <thread_create+0x86>
  if (tid < 0) {
 1de:	0604c163          	bltz	s1,240 <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 1e2:	6989                	lui	s3,0x2
 1e4:	08898993          	addi	s3,s3,136 # 2088 <buf+0x78>
 1e8:	03348933          	mul	s2,s1,s3
 1ec:	00890513          	addi	a0,s2,8
 1f0:	00003a17          	auipc	s4,0x3
 1f4:	820a0a13          	addi	s4,s4,-2016 # 2a10 <threads>
 1f8:	07000613          	li	a2,112
 1fc:	4581                	li	a1,0
 1fe:	9552                	add	a0,a0,s4
 200:	32a000ef          	jal	52a <memset>
  t->fn = fn;
 204:	012a07b3          	add	a5,s4,s2
 208:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 20c:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 210:	994e                	add	s2,s2,s3
 212:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 214:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 218:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 21c:	00000717          	auipc	a4,0x0
 220:	12070713          	addi	a4,a4,288 # 33c <thread_entry>
 224:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 226:	4709                	li	a4,2
 228:	c398                	sw	a4,0(a5)

  return tid;
}
 22a:	8526                	mv	a0,s1
 22c:	70e2                	ld	ra,56(sp)
 22e:	7442                	ld	s0,48(sp)
 230:	74a2                	ld	s1,40(sp)
 232:	7902                	ld	s2,32(sp)
 234:	69e2                	ld	s3,24(sp)
 236:	6a42                	ld	s4,16(sp)
 238:	6aa2                	ld	s5,8(sp)
 23a:	6b02                	ld	s6,0(sp)
 23c:	6121                	addi	sp,sp,64
 23e:	8082                	ret
    return -1;
 240:	54fd                	li	s1,-1
 242:	b7e5                	j	22a <thread_create+0x86>

0000000000000244 <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 244:	00002817          	auipc	a6,0x2
 248:	dbc82803          	lw	a6,-580(a6) # 2000 <current_tid>
 24c:	0018071b          	addiw	a4,a6,1
 250:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 254:	00002897          	auipc	a7,0x2
 258:	7bc88893          	addi	a7,a7,1980 # 2a10 <threads>
 25c:	6609                	lui	a2,0x2
 25e:	08860613          	addi	a2,a2,136 # 2088 <buf+0x78>
 262:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 264:	41f7569b          	sraiw	a3,a4,0x1f
 268:	01d6d69b          	srliw	a3,a3,0x1d
 26c:	00e687bb          	addw	a5,a3,a4
 270:	8b9d                	andi	a5,a5,7
 272:	9f95                	subw	a5,a5,a3
 274:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 278:	02c586b3          	mul	a3,a1,a2
 27c:	96c6                	add	a3,a3,a7
 27e:	4294                	lw	a3,0(a3)
 280:	00a68663          	beq	a3,a0,28c <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 284:	2705                	addiw	a4,a4,1
 286:	fc671fe3          	bne	a4,t1,264 <thread_yield+0x20>
 28a:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 28c:	0605ce63          	bltz	a1,308 <thread_yield+0xc4>
{
 290:	1141                	addi	sp,sp,-16
 292:	e406                	sd	ra,8(sp)
 294:	e022                	sd	s0,0(sp)
 296:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 298:	6709                	lui	a4,0x2
 29a:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 29e:	02e80733          	mul	a4,a6,a4
 2a2:	00002697          	auipc	a3,0x2
 2a6:	76e68693          	addi	a3,a3,1902 # 2a10 <threads>
 2aa:	9736                	add	a4,a4,a3
 2ac:	4314                	lw	a3,0(a4)
 2ae:	4705                	li	a4,1
 2b0:	02e68f63          	beq	a3,a4,2ee <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 2b4:	00002517          	auipc	a0,0x2
 2b8:	75c50513          	addi	a0,a0,1884 # 2a10 <threads>
 2bc:	6709                	lui	a4,0x2
 2be:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 2c2:	02e585b3          	mul	a1,a1,a4
 2c6:	00b506b3          	add	a3,a0,a1
 2ca:	4605                	li	a2,1
 2cc:	c290                	sw	a2,0(a3)
  current_tid = next;
 2ce:	00002697          	auipc	a3,0x2
 2d2:	d2f6a923          	sw	a5,-718(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 2d6:	05a1                	addi	a1,a1,8
 2d8:	02e80833          	mul	a6,a6,a4
 2dc:	0821                	addi	a6,a6,8
 2de:	95aa                	add	a1,a1,a0
 2e0:	9542                	add	a0,a0,a6
 2e2:	15c000ef          	jal	43e <thread_switch>
}
 2e6:	60a2                	ld	ra,8(sp)
 2e8:	6402                	ld	s0,0(sp)
 2ea:	0141                	addi	sp,sp,16
 2ec:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 2ee:	6709                	lui	a4,0x2
 2f0:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 2f4:	02e80733          	mul	a4,a6,a4
 2f8:	00002697          	auipc	a3,0x2
 2fc:	71868693          	addi	a3,a3,1816 # 2a10 <threads>
 300:	9736                	add	a4,a4,a3
 302:	4689                	li	a3,2
 304:	c314                	sw	a3,0(a4)
 306:	b77d                	j	2b4 <thread_yield+0x70>
 308:	8082                	ret

000000000000030a <thread_exit>:

void
thread_exit(void)
{
 30a:	1141                	addi	sp,sp,-16
 30c:	e406                	sd	ra,8(sp)
 30e:	e022                	sd	s0,0(sp)
 310:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 312:	00002717          	auipc	a4,0x2
 316:	cee72703          	lw	a4,-786(a4) # 2000 <current_tid>
 31a:	6789                	lui	a5,0x2
 31c:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 320:	02f70733          	mul	a4,a4,a5
 324:	00002797          	auipc	a5,0x2
 328:	6ec78793          	addi	a5,a5,1772 # 2a10 <threads>
 32c:	97ba                	add	a5,a5,a4
 32e:	470d                	li	a4,3
 330:	c398                	sw	a4,0(a5)
  thread_yield();
 332:	f13ff0ef          	jal	244 <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 336:	4501                	li	a0,0
 338:	404000ef          	jal	73c <exit>

000000000000033c <thread_entry>:
{
 33c:	1141                	addi	sp,sp,-16
 33e:	e406                	sd	ra,8(sp)
 340:	e022                	sd	s0,0(sp)
 342:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 344:	00002717          	auipc	a4,0x2
 348:	cbc72703          	lw	a4,-836(a4) # 2000 <current_tid>
  t->fn(t->arg);
 34c:	6789                	lui	a5,0x2
 34e:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 352:	02f70733          	mul	a4,a4,a5
 356:	00002797          	auipc	a5,0x2
 35a:	6ba78793          	addi	a5,a5,1722 # 2a10 <threads>
 35e:	97ba                	add	a5,a5,a4
 360:	7fb8                	ld	a4,120(a5)
 362:	63c8                	ld	a0,128(a5)
 364:	9702                	jalr	a4
  thread_exit();
 366:	fa5ff0ef          	jal	30a <thread_exit>

000000000000036a <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 36a:	479d                	li	a5,7
 36c:	08a7e363          	bltu	a5,a0,3f2 <thread_join+0x88>
{
 370:	7179                	addi	sp,sp,-48
 372:	f406                	sd	ra,40(sp)
 374:	f022                	sd	s0,32(sp)
 376:	e44e                	sd	s3,8(sp)
 378:	1800                	addi	s0,sp,48
 37a:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 37c:	00002797          	auipc	a5,0x2
 380:	c847a783          	lw	a5,-892(a5) # 2000 <current_tid>
 384:	06a78963          	beq	a5,a0,3f6 <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 388:	6789                	lui	a5,0x2
 38a:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 38e:	02f507b3          	mul	a5,a0,a5
 392:	00002717          	auipc	a4,0x2
 396:	67e70713          	addi	a4,a4,1662 # 2a10 <threads>
 39a:	97ba                	add	a5,a5,a4
 39c:	439c                	lw	a5,0(a5)
 39e:	cfb1                	beqz	a5,3fa <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 3a0:	470d                	li	a4,3
 3a2:	02e78663          	beq	a5,a4,3ce <thread_join+0x64>
 3a6:	ec26                	sd	s1,24(sp)
 3a8:	e84a                	sd	s2,16(sp)
 3aa:	6789                	lui	a5,0x2
 3ac:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 3b0:	02f507b3          	mul	a5,a0,a5
 3b4:	00002497          	auipc	s1,0x2
 3b8:	65c48493          	addi	s1,s1,1628 # 2a10 <threads>
 3bc:	94be                	add	s1,s1,a5
 3be:	490d                	li	s2,3
    thread_yield();
 3c0:	e85ff0ef          	jal	244 <thread_yield>
  while (threads[tid].state != T_EXITED) {
 3c4:	409c                	lw	a5,0(s1)
 3c6:	ff279de3          	bne	a5,s2,3c0 <thread_join+0x56>
 3ca:	64e2                	ld	s1,24(sp)
 3cc:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 3ce:	6789                	lui	a5,0x2
 3d0:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 3d4:	02f989b3          	mul	s3,s3,a5
 3d8:	00002797          	auipc	a5,0x2
 3dc:	63878793          	addi	a5,a5,1592 # 2a10 <threads>
 3e0:	97ce                	add	a5,a5,s3
 3e2:	0007a023          	sw	zero,0(a5)
  return 0;
 3e6:	4501                	li	a0,0
}
 3e8:	70a2                	ld	ra,40(sp)
 3ea:	7402                	ld	s0,32(sp)
 3ec:	69a2                	ld	s3,8(sp)
 3ee:	6145                	addi	sp,sp,48
 3f0:	8082                	ret
    return -1;
 3f2:	557d                	li	a0,-1
}
 3f4:	8082                	ret
    return -1;
 3f6:	557d                	li	a0,-1
 3f8:	bfc5                	j	3e8 <thread_join+0x7e>
    return -1;
 3fa:	557d                	li	a0,-1
 3fc:	b7f5                	j	3e8 <thread_join+0x7e>

00000000000003fe <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 3fe:	1101                	addi	sp,sp,-32
 400:	ec06                	sd	ra,24(sp)
 402:	e822                	sd	s0,16(sp)
 404:	e426                	sd	s1,8(sp)
 406:	e04a                	sd	s2,0(sp)
 408:	1000                	addi	s0,sp,32
 40a:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 40c:	4905                	li	s2,1
 40e:	a019                	j	414 <mutex_lock+0x16>
    thread_yield();
 410:	e35ff0ef          	jal	244 <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 414:	87ca                	mv	a5,s2
 416:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 41a:	2781                	sext.w	a5,a5
 41c:	fbf5                	bnez	a5,410 <mutex_lock+0x12>
  }
}
 41e:	60e2                	ld	ra,24(sp)
 420:	6442                	ld	s0,16(sp)
 422:	64a2                	ld	s1,8(sp)
 424:	6902                	ld	s2,0(sp)
 426:	6105                	addi	sp,sp,32
 428:	8082                	ret

000000000000042a <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 42a:	1141                	addi	sp,sp,-16
 42c:	e422                	sd	s0,8(sp)
 42e:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 430:	0310000f          	fence	rw,w
 434:	00052023          	sw	zero,0(a0)
}
 438:	6422                	ld	s0,8(sp)
 43a:	0141                	addi	sp,sp,16
 43c:	8082                	ret

000000000000043e <thread_switch>:
 43e:	00153023          	sd	ra,0(a0)
 442:	00253423          	sd	sp,8(a0)
 446:	e900                	sd	s0,16(a0)
 448:	ed04                	sd	s1,24(a0)
 44a:	03253023          	sd	s2,32(a0)
 44e:	03353423          	sd	s3,40(a0)
 452:	03453823          	sd	s4,48(a0)
 456:	03553c23          	sd	s5,56(a0)
 45a:	05653023          	sd	s6,64(a0)
 45e:	05753423          	sd	s7,72(a0)
 462:	05853823          	sd	s8,80(a0)
 466:	05953c23          	sd	s9,88(a0)
 46a:	07a53023          	sd	s10,96(a0)
 46e:	07b53423          	sd	s11,104(a0)
 472:	0005b083          	ld	ra,0(a1)
 476:	0085b103          	ld	sp,8(a1)
 47a:	6980                	ld	s0,16(a1)
 47c:	6d84                	ld	s1,24(a1)
 47e:	0205b903          	ld	s2,32(a1)
 482:	0285b983          	ld	s3,40(a1)
 486:	0305ba03          	ld	s4,48(a1)
 48a:	0385ba83          	ld	s5,56(a1)
 48e:	0405bb03          	ld	s6,64(a1)
 492:	0485bb83          	ld	s7,72(a1)
 496:	0505bc03          	ld	s8,80(a1)
 49a:	0585bc83          	ld	s9,88(a1)
 49e:	0605bd03          	ld	s10,96(a1)
 4a2:	0685bd83          	ld	s11,104(a1)
 4a6:	8082                	ret

00000000000004a8 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 4a8:	1141                	addi	sp,sp,-16
 4aa:	e406                	sd	ra,8(sp)
 4ac:	e022                	sd	s0,0(sp)
 4ae:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 4b0:	bd1ff0ef          	jal	80 <main>
  exit(r);
 4b4:	288000ef          	jal	73c <exit>

00000000000004b8 <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 4b8:	1141                	addi	sp,sp,-16
 4ba:	e422                	sd	s0,8(sp)
 4bc:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 4be:	87aa                	mv	a5,a0
 4c0:	0585                	addi	a1,a1,1
 4c2:	0785                	addi	a5,a5,1
 4c4:	fff5c703          	lbu	a4,-1(a1)
 4c8:	fee78fa3          	sb	a4,-1(a5)
 4cc:	fb75                	bnez	a4,4c0 <strcpy+0x8>
    ;
  return os;
}
 4ce:	6422                	ld	s0,8(sp)
 4d0:	0141                	addi	sp,sp,16
 4d2:	8082                	ret

00000000000004d4 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 4d4:	1141                	addi	sp,sp,-16
 4d6:	e422                	sd	s0,8(sp)
 4d8:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 4da:	00054783          	lbu	a5,0(a0)
 4de:	cb91                	beqz	a5,4f2 <strcmp+0x1e>
 4e0:	0005c703          	lbu	a4,0(a1)
 4e4:	00f71763          	bne	a4,a5,4f2 <strcmp+0x1e>
    p++, q++;
 4e8:	0505                	addi	a0,a0,1
 4ea:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 4ec:	00054783          	lbu	a5,0(a0)
 4f0:	fbe5                	bnez	a5,4e0 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 4f2:	0005c503          	lbu	a0,0(a1)
}
 4f6:	40a7853b          	subw	a0,a5,a0
 4fa:	6422                	ld	s0,8(sp)
 4fc:	0141                	addi	sp,sp,16
 4fe:	8082                	ret

0000000000000500 <strlen>:

uint
strlen(const char *s)
{
 500:	1141                	addi	sp,sp,-16
 502:	e422                	sd	s0,8(sp)
 504:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 506:	00054783          	lbu	a5,0(a0)
 50a:	cf91                	beqz	a5,526 <strlen+0x26>
 50c:	0505                	addi	a0,a0,1
 50e:	87aa                	mv	a5,a0
 510:	86be                	mv	a3,a5
 512:	0785                	addi	a5,a5,1
 514:	fff7c703          	lbu	a4,-1(a5)
 518:	ff65                	bnez	a4,510 <strlen+0x10>
 51a:	40a6853b          	subw	a0,a3,a0
 51e:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 520:	6422                	ld	s0,8(sp)
 522:	0141                	addi	sp,sp,16
 524:	8082                	ret
  for (n = 0; s[n]; n++)
 526:	4501                	li	a0,0
 528:	bfe5                	j	520 <strlen+0x20>

000000000000052a <memset>:

void *
memset(void *dst, int c, uint n)
{
 52a:	1141                	addi	sp,sp,-16
 52c:	e422                	sd	s0,8(sp)
 52e:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 530:	ca19                	beqz	a2,546 <memset+0x1c>
 532:	87aa                	mv	a5,a0
 534:	1602                	slli	a2,a2,0x20
 536:	9201                	srli	a2,a2,0x20
 538:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 53c:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 540:	0785                	addi	a5,a5,1
 542:	fee79de3          	bne	a5,a4,53c <memset+0x12>
  }
  return dst;
}
 546:	6422                	ld	s0,8(sp)
 548:	0141                	addi	sp,sp,16
 54a:	8082                	ret

000000000000054c <strchr>:

char *
strchr(const char *s, char c)
{
 54c:	1141                	addi	sp,sp,-16
 54e:	e422                	sd	s0,8(sp)
 550:	0800                	addi	s0,sp,16
  for (; *s; s++)
 552:	00054783          	lbu	a5,0(a0)
 556:	cb99                	beqz	a5,56c <strchr+0x20>
    if (*s == c)
 558:	00f58763          	beq	a1,a5,566 <strchr+0x1a>
  for (; *s; s++)
 55c:	0505                	addi	a0,a0,1
 55e:	00054783          	lbu	a5,0(a0)
 562:	fbfd                	bnez	a5,558 <strchr+0xc>
      return (char *)s;
  return 0;
 564:	4501                	li	a0,0
}
 566:	6422                	ld	s0,8(sp)
 568:	0141                	addi	sp,sp,16
 56a:	8082                	ret
  return 0;
 56c:	4501                	li	a0,0
 56e:	bfe5                	j	566 <strchr+0x1a>

0000000000000570 <gets>:

char *
gets(char *buf, int max)
{
 570:	711d                	addi	sp,sp,-96
 572:	ec86                	sd	ra,88(sp)
 574:	e8a2                	sd	s0,80(sp)
 576:	e4a6                	sd	s1,72(sp)
 578:	e0ca                	sd	s2,64(sp)
 57a:	fc4e                	sd	s3,56(sp)
 57c:	f852                	sd	s4,48(sp)
 57e:	f456                	sd	s5,40(sp)
 580:	f05a                	sd	s6,32(sp)
 582:	ec5e                	sd	s7,24(sp)
 584:	1080                	addi	s0,sp,96
 586:	8baa                	mv	s7,a0
 588:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 58a:	892a                	mv	s2,a0
 58c:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 58e:	4aa9                	li	s5,10
 590:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 592:	89a6                	mv	s3,s1
 594:	2485                	addiw	s1,s1,1
 596:	0344d663          	bge	s1,s4,5c2 <gets+0x52>
    cc = read(0, &c, 1);
 59a:	4605                	li	a2,1
 59c:	faf40593          	addi	a1,s0,-81
 5a0:	4501                	li	a0,0
 5a2:	1b2000ef          	jal	754 <read>
    if (cc < 1)
 5a6:	00a05e63          	blez	a0,5c2 <gets+0x52>
    buf[i++] = c;
 5aa:	faf44783          	lbu	a5,-81(s0)
 5ae:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 5b2:	01578763          	beq	a5,s5,5c0 <gets+0x50>
 5b6:	0905                	addi	s2,s2,1
 5b8:	fd679de3          	bne	a5,s6,592 <gets+0x22>
    buf[i++] = c;
 5bc:	89a6                	mv	s3,s1
 5be:	a011                	j	5c2 <gets+0x52>
 5c0:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 5c2:	99de                	add	s3,s3,s7
 5c4:	00098023          	sb	zero,0(s3)
  return buf;
}
 5c8:	855e                	mv	a0,s7
 5ca:	60e6                	ld	ra,88(sp)
 5cc:	6446                	ld	s0,80(sp)
 5ce:	64a6                	ld	s1,72(sp)
 5d0:	6906                	ld	s2,64(sp)
 5d2:	79e2                	ld	s3,56(sp)
 5d4:	7a42                	ld	s4,48(sp)
 5d6:	7aa2                	ld	s5,40(sp)
 5d8:	7b02                	ld	s6,32(sp)
 5da:	6be2                	ld	s7,24(sp)
 5dc:	6125                	addi	sp,sp,96
 5de:	8082                	ret

00000000000005e0 <stat>:

int
stat(const char *n, struct stat *st)
{
 5e0:	1101                	addi	sp,sp,-32
 5e2:	ec06                	sd	ra,24(sp)
 5e4:	e822                	sd	s0,16(sp)
 5e6:	e04a                	sd	s2,0(sp)
 5e8:	1000                	addi	s0,sp,32
 5ea:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 5ec:	4581                	li	a1,0
 5ee:	18e000ef          	jal	77c <open>
  if (fd < 0)
 5f2:	02054263          	bltz	a0,616 <stat+0x36>
 5f6:	e426                	sd	s1,8(sp)
 5f8:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 5fa:	85ca                	mv	a1,s2
 5fc:	198000ef          	jal	794 <fstat>
 600:	892a                	mv	s2,a0
  close(fd);
 602:	8526                	mv	a0,s1
 604:	160000ef          	jal	764 <close>
  return r;
 608:	64a2                	ld	s1,8(sp)
}
 60a:	854a                	mv	a0,s2
 60c:	60e2                	ld	ra,24(sp)
 60e:	6442                	ld	s0,16(sp)
 610:	6902                	ld	s2,0(sp)
 612:	6105                	addi	sp,sp,32
 614:	8082                	ret
    return -1;
 616:	597d                	li	s2,-1
 618:	bfcd                	j	60a <stat+0x2a>

000000000000061a <atoi>:

int
atoi(const char *s)
{
 61a:	1141                	addi	sp,sp,-16
 61c:	e422                	sd	s0,8(sp)
 61e:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 620:	00054683          	lbu	a3,0(a0)
 624:	fd06879b          	addiw	a5,a3,-48
 628:	0ff7f793          	zext.b	a5,a5
 62c:	4625                	li	a2,9
 62e:	02f66863          	bltu	a2,a5,65e <atoi+0x44>
 632:	872a                	mv	a4,a0
  n = 0;
 634:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 636:	0705                	addi	a4,a4,1
 638:	0025179b          	slliw	a5,a0,0x2
 63c:	9fa9                	addw	a5,a5,a0
 63e:	0017979b          	slliw	a5,a5,0x1
 642:	9fb5                	addw	a5,a5,a3
 644:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 648:	00074683          	lbu	a3,0(a4)
 64c:	fd06879b          	addiw	a5,a3,-48
 650:	0ff7f793          	zext.b	a5,a5
 654:	fef671e3          	bgeu	a2,a5,636 <atoi+0x1c>
  return n;
}
 658:	6422                	ld	s0,8(sp)
 65a:	0141                	addi	sp,sp,16
 65c:	8082                	ret
  n = 0;
 65e:	4501                	li	a0,0
 660:	bfe5                	j	658 <atoi+0x3e>

0000000000000662 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 662:	1141                	addi	sp,sp,-16
 664:	e422                	sd	s0,8(sp)
 666:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 668:	02b57463          	bgeu	a0,a1,690 <memmove+0x2e>
    while (n-- > 0)
 66c:	00c05f63          	blez	a2,68a <memmove+0x28>
 670:	1602                	slli	a2,a2,0x20
 672:	9201                	srli	a2,a2,0x20
 674:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 678:	872a                	mv	a4,a0
      *dst++ = *src++;
 67a:	0585                	addi	a1,a1,1
 67c:	0705                	addi	a4,a4,1
 67e:	fff5c683          	lbu	a3,-1(a1)
 682:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 686:	fef71ae3          	bne	a4,a5,67a <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 68a:	6422                	ld	s0,8(sp)
 68c:	0141                	addi	sp,sp,16
 68e:	8082                	ret
    dst += n;
 690:	00c50733          	add	a4,a0,a2
    src += n;
 694:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 696:	fec05ae3          	blez	a2,68a <memmove+0x28>
 69a:	fff6079b          	addiw	a5,a2,-1
 69e:	1782                	slli	a5,a5,0x20
 6a0:	9381                	srli	a5,a5,0x20
 6a2:	fff7c793          	not	a5,a5
 6a6:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 6a8:	15fd                	addi	a1,a1,-1
 6aa:	177d                	addi	a4,a4,-1
 6ac:	0005c683          	lbu	a3,0(a1)
 6b0:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 6b4:	fee79ae3          	bne	a5,a4,6a8 <memmove+0x46>
 6b8:	bfc9                	j	68a <memmove+0x28>

00000000000006ba <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 6ba:	1141                	addi	sp,sp,-16
 6bc:	e422                	sd	s0,8(sp)
 6be:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 6c0:	ca05                	beqz	a2,6f0 <memcmp+0x36>
 6c2:	fff6069b          	addiw	a3,a2,-1
 6c6:	1682                	slli	a3,a3,0x20
 6c8:	9281                	srli	a3,a3,0x20
 6ca:	0685                	addi	a3,a3,1
 6cc:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 6ce:	00054783          	lbu	a5,0(a0)
 6d2:	0005c703          	lbu	a4,0(a1)
 6d6:	00e79863          	bne	a5,a4,6e6 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 6da:	0505                	addi	a0,a0,1
    p2++;
 6dc:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 6de:	fed518e3          	bne	a0,a3,6ce <memcmp+0x14>
  }
  return 0;
 6e2:	4501                	li	a0,0
 6e4:	a019                	j	6ea <memcmp+0x30>
      return *p1 - *p2;
 6e6:	40e7853b          	subw	a0,a5,a4
}
 6ea:	6422                	ld	s0,8(sp)
 6ec:	0141                	addi	sp,sp,16
 6ee:	8082                	ret
  return 0;
 6f0:	4501                	li	a0,0
 6f2:	bfe5                	j	6ea <memcmp+0x30>

00000000000006f4 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 6f4:	1141                	addi	sp,sp,-16
 6f6:	e406                	sd	ra,8(sp)
 6f8:	e022                	sd	s0,0(sp)
 6fa:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 6fc:	f67ff0ef          	jal	662 <memmove>
}
 700:	60a2                	ld	ra,8(sp)
 702:	6402                	ld	s0,0(sp)
 704:	0141                	addi	sp,sp,16
 706:	8082                	ret

0000000000000708 <sbrk>:

char *
sbrk(int n)
{
 708:	1141                	addi	sp,sp,-16
 70a:	e406                	sd	ra,8(sp)
 70c:	e022                	sd	s0,0(sp)
 70e:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 710:	4585                	li	a1,1
 712:	0b2000ef          	jal	7c4 <sys_sbrk>
}
 716:	60a2                	ld	ra,8(sp)
 718:	6402                	ld	s0,0(sp)
 71a:	0141                	addi	sp,sp,16
 71c:	8082                	ret

000000000000071e <sbrklazy>:

char *
sbrklazy(int n)
{
 71e:	1141                	addi	sp,sp,-16
 720:	e406                	sd	ra,8(sp)
 722:	e022                	sd	s0,0(sp)
 724:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 726:	4589                	li	a1,2
 728:	09c000ef          	jal	7c4 <sys_sbrk>
}
 72c:	60a2                	ld	ra,8(sp)
 72e:	6402                	ld	s0,0(sp)
 730:	0141                	addi	sp,sp,16
 732:	8082                	ret

0000000000000734 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 734:	4885                	li	a7,1
 ecall
 736:	00000073          	ecall
 ret
 73a:	8082                	ret

000000000000073c <exit>:
.global exit
exit:
 li a7, SYS_exit
 73c:	4889                	li	a7,2
 ecall
 73e:	00000073          	ecall
 ret
 742:	8082                	ret

0000000000000744 <wait>:
.global wait
wait:
 li a7, SYS_wait
 744:	488d                	li	a7,3
 ecall
 746:	00000073          	ecall
 ret
 74a:	8082                	ret

000000000000074c <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 74c:	4891                	li	a7,4
 ecall
 74e:	00000073          	ecall
 ret
 752:	8082                	ret

0000000000000754 <read>:
.global read
read:
 li a7, SYS_read
 754:	4895                	li	a7,5
 ecall
 756:	00000073          	ecall
 ret
 75a:	8082                	ret

000000000000075c <write>:
.global write
write:
 li a7, SYS_write
 75c:	48c1                	li	a7,16
 ecall
 75e:	00000073          	ecall
 ret
 762:	8082                	ret

0000000000000764 <close>:
.global close
close:
 li a7, SYS_close
 764:	48d5                	li	a7,21
 ecall
 766:	00000073          	ecall
 ret
 76a:	8082                	ret

000000000000076c <kill>:
.global kill
kill:
 li a7, SYS_kill
 76c:	4899                	li	a7,6
 ecall
 76e:	00000073          	ecall
 ret
 772:	8082                	ret

0000000000000774 <exec>:
.global exec
exec:
 li a7, SYS_exec
 774:	489d                	li	a7,7
 ecall
 776:	00000073          	ecall
 ret
 77a:	8082                	ret

000000000000077c <open>:
.global open
open:
 li a7, SYS_open
 77c:	48bd                	li	a7,15
 ecall
 77e:	00000073          	ecall
 ret
 782:	8082                	ret

0000000000000784 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 784:	48c5                	li	a7,17
 ecall
 786:	00000073          	ecall
 ret
 78a:	8082                	ret

000000000000078c <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 78c:	48c9                	li	a7,18
 ecall
 78e:	00000073          	ecall
 ret
 792:	8082                	ret

0000000000000794 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 794:	48a1                	li	a7,8
 ecall
 796:	00000073          	ecall
 ret
 79a:	8082                	ret

000000000000079c <link>:
.global link
link:
 li a7, SYS_link
 79c:	48cd                	li	a7,19
 ecall
 79e:	00000073          	ecall
 ret
 7a2:	8082                	ret

00000000000007a4 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 7a4:	48d1                	li	a7,20
 ecall
 7a6:	00000073          	ecall
 ret
 7aa:	8082                	ret

00000000000007ac <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 7ac:	48a5                	li	a7,9
 ecall
 7ae:	00000073          	ecall
 ret
 7b2:	8082                	ret

00000000000007b4 <dup>:
.global dup
dup:
 li a7, SYS_dup
 7b4:	48a9                	li	a7,10
 ecall
 7b6:	00000073          	ecall
 ret
 7ba:	8082                	ret

00000000000007bc <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 7bc:	48ad                	li	a7,11
 ecall
 7be:	00000073          	ecall
 ret
 7c2:	8082                	ret

00000000000007c4 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 7c4:	48b1                	li	a7,12
 ecall
 7c6:	00000073          	ecall
 ret
 7ca:	8082                	ret

00000000000007cc <pause>:
.global pause
pause:
 li a7, SYS_pause
 7cc:	48b5                	li	a7,13
 ecall
 7ce:	00000073          	ecall
 ret
 7d2:	8082                	ret

00000000000007d4 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 7d4:	48b9                	li	a7,14
 ecall
 7d6:	00000073          	ecall
 ret
 7da:	8082                	ret

00000000000007dc <sync>:
.global sync
sync:
 li a7, SYS_sync
 7dc:	48d9                	li	a7,22
 ecall
 7de:	00000073          	ecall
 ret
 7e2:	8082                	ret

00000000000007e4 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 7e4:	48e5                	li	a7,25
 ecall
 7e6:	00000073          	ecall
 ret
 7ea:	8082                	ret

00000000000007ec <trace>:
.global trace
trace:
 li a7, SYS_trace
 7ec:	48f1                	li	a7,28
 ecall
 7ee:	00000073          	ecall
 ret
 7f2:	8082                	ret

00000000000007f4 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 7f4:	48e9                	li	a7,26
 ecall
 7f6:	00000073          	ecall
 ret
 7fa:	8082                	ret

00000000000007fc <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 7fc:	48ed                	li	a7,27
 ecall
 7fe:	00000073          	ecall
 ret
 802:	8082                	ret

0000000000000804 <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 804:	48dd                	li	a7,23
 ecall
 806:	00000073          	ecall
 ret
 80a:	8082                	ret

000000000000080c <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 80c:	48e1                	li	a7,24
 ecall
 80e:	00000073          	ecall
 ret
 812:	8082                	ret

0000000000000814 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 814:	1101                	addi	sp,sp,-32
 816:	ec06                	sd	ra,24(sp)
 818:	e822                	sd	s0,16(sp)
 81a:	1000                	addi	s0,sp,32
 81c:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 820:	4605                	li	a2,1
 822:	fef40593          	addi	a1,s0,-17
 826:	f37ff0ef          	jal	75c <write>
}
 82a:	60e2                	ld	ra,24(sp)
 82c:	6442                	ld	s0,16(sp)
 82e:	6105                	addi	sp,sp,32
 830:	8082                	ret

0000000000000832 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 832:	715d                	addi	sp,sp,-80
 834:	e486                	sd	ra,72(sp)
 836:	e0a2                	sd	s0,64(sp)
 838:	f84a                	sd	s2,48(sp)
 83a:	0880                	addi	s0,sp,80
 83c:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 83e:	c299                	beqz	a3,844 <printint+0x12>
 840:	0805c363          	bltz	a1,8c6 <printint+0x94>
  neg = 0;
 844:	4881                	li	a7,0
 846:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 84a:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 84c:	00000517          	auipc	a0,0x0
 850:	58450513          	addi	a0,a0,1412 # dd0 <digits>
 854:	883e                	mv	a6,a5
 856:	2785                	addiw	a5,a5,1
 858:	02c5f733          	remu	a4,a1,a2
 85c:	972a                	add	a4,a4,a0
 85e:	00074703          	lbu	a4,0(a4)
 862:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 866:	872e                	mv	a4,a1
 868:	02c5d5b3          	divu	a1,a1,a2
 86c:	0685                	addi	a3,a3,1
 86e:	fec773e3          	bgeu	a4,a2,854 <printint+0x22>
  if (neg)
 872:	00088b63          	beqz	a7,888 <printint+0x56>
    buf[i++] = '-';
 876:	fd078793          	addi	a5,a5,-48
 87a:	97a2                	add	a5,a5,s0
 87c:	02d00713          	li	a4,45
 880:	fee78423          	sb	a4,-24(a5)
 884:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 888:	02f05a63          	blez	a5,8bc <printint+0x8a>
 88c:	fc26                	sd	s1,56(sp)
 88e:	f44e                	sd	s3,40(sp)
 890:	fb840713          	addi	a4,s0,-72
 894:	00f704b3          	add	s1,a4,a5
 898:	fff70993          	addi	s3,a4,-1
 89c:	99be                	add	s3,s3,a5
 89e:	37fd                	addiw	a5,a5,-1
 8a0:	1782                	slli	a5,a5,0x20
 8a2:	9381                	srli	a5,a5,0x20
 8a4:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 8a8:	fff4c583          	lbu	a1,-1(s1)
 8ac:	854a                	mv	a0,s2
 8ae:	f67ff0ef          	jal	814 <putc>
  while (--i >= 0)
 8b2:	14fd                	addi	s1,s1,-1
 8b4:	ff349ae3          	bne	s1,s3,8a8 <printint+0x76>
 8b8:	74e2                	ld	s1,56(sp)
 8ba:	79a2                	ld	s3,40(sp)
}
 8bc:	60a6                	ld	ra,72(sp)
 8be:	6406                	ld	s0,64(sp)
 8c0:	7942                	ld	s2,48(sp)
 8c2:	6161                	addi	sp,sp,80
 8c4:	8082                	ret
    x = -xx;
 8c6:	40b005b3          	neg	a1,a1
    neg = 1;
 8ca:	4885                	li	a7,1
    x = -xx;
 8cc:	bfad                	j	846 <printint+0x14>

00000000000008ce <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 8ce:	711d                	addi	sp,sp,-96
 8d0:	ec86                	sd	ra,88(sp)
 8d2:	e8a2                	sd	s0,80(sp)
 8d4:	e0ca                	sd	s2,64(sp)
 8d6:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 8d8:	0005c903          	lbu	s2,0(a1)
 8dc:	28090663          	beqz	s2,b68 <vprintf+0x29a>
 8e0:	e4a6                	sd	s1,72(sp)
 8e2:	fc4e                	sd	s3,56(sp)
 8e4:	f852                	sd	s4,48(sp)
 8e6:	f456                	sd	s5,40(sp)
 8e8:	f05a                	sd	s6,32(sp)
 8ea:	ec5e                	sd	s7,24(sp)
 8ec:	e862                	sd	s8,16(sp)
 8ee:	e466                	sd	s9,8(sp)
 8f0:	8b2a                	mv	s6,a0
 8f2:	8a2e                	mv	s4,a1
 8f4:	8bb2                	mv	s7,a2
  state = 0;
 8f6:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 8f8:	4481                	li	s1,0
 8fa:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 8fc:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 900:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 904:	06c00c93          	li	s9,108
 908:	a005                	j	928 <vprintf+0x5a>
        putc(fd, c0);
 90a:	85ca                	mv	a1,s2
 90c:	855a                	mv	a0,s6
 90e:	f07ff0ef          	jal	814 <putc>
 912:	a019                	j	918 <vprintf+0x4a>
    } else if (state == '%') {
 914:	03598263          	beq	s3,s5,938 <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 918:	2485                	addiw	s1,s1,1
 91a:	8726                	mv	a4,s1
 91c:	009a07b3          	add	a5,s4,s1
 920:	0007c903          	lbu	s2,0(a5)
 924:	22090a63          	beqz	s2,b58 <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 928:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 92c:	fe0994e3          	bnez	s3,914 <vprintf+0x46>
      if (c0 == '%') {
 930:	fd579de3          	bne	a5,s5,90a <vprintf+0x3c>
        state = '%';
 934:	89be                	mv	s3,a5
 936:	b7cd                	j	918 <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 938:	00ea06b3          	add	a3,s4,a4
 93c:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 940:	8636                	mv	a2,a3
      if (c1)
 942:	c681                	beqz	a3,94a <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 944:	9752                	add	a4,a4,s4
 946:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 94a:	05878363          	beq	a5,s8,990 <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 94e:	05978d63          	beq	a5,s9,9a8 <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 952:	07500713          	li	a4,117
 956:	0ee78763          	beq	a5,a4,a44 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 95a:	07800713          	li	a4,120
 95e:	12e78963          	beq	a5,a4,a90 <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 962:	07000713          	li	a4,112
 966:	14e78e63          	beq	a5,a4,ac2 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 96a:	06300713          	li	a4,99
 96e:	18e78e63          	beq	a5,a4,b0a <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 972:	07300713          	li	a4,115
 976:	1ae78463          	beq	a5,a4,b1e <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 97a:	02500713          	li	a4,37
 97e:	04e79563          	bne	a5,a4,9c8 <vprintf+0xfa>
        putc(fd, '%');
 982:	02500593          	li	a1,37
 986:	855a                	mv	a0,s6
 988:	e8dff0ef          	jal	814 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 98c:	4981                	li	s3,0
 98e:	b769                	j	918 <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 990:	008b8913          	addi	s2,s7,8
 994:	4685                	li	a3,1
 996:	4629                	li	a2,10
 998:	000ba583          	lw	a1,0(s7)
 99c:	855a                	mv	a0,s6
 99e:	e95ff0ef          	jal	832 <printint>
 9a2:	8bca                	mv	s7,s2
      state = 0;
 9a4:	4981                	li	s3,0
 9a6:	bf8d                	j	918 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 9a8:	06400793          	li	a5,100
 9ac:	02f68963          	beq	a3,a5,9de <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 9b0:	06c00793          	li	a5,108
 9b4:	04f68263          	beq	a3,a5,9f8 <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 9b8:	07500793          	li	a5,117
 9bc:	0af68063          	beq	a3,a5,a5c <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 9c0:	07800793          	li	a5,120
 9c4:	0ef68263          	beq	a3,a5,aa8 <vprintf+0x1da>
        putc(fd, '%');
 9c8:	02500593          	li	a1,37
 9cc:	855a                	mv	a0,s6
 9ce:	e47ff0ef          	jal	814 <putc>
        putc(fd, c0);
 9d2:	85ca                	mv	a1,s2
 9d4:	855a                	mv	a0,s6
 9d6:	e3fff0ef          	jal	814 <putc>
      state = 0;
 9da:	4981                	li	s3,0
 9dc:	bf35                	j	918 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 9de:	008b8913          	addi	s2,s7,8
 9e2:	4685                	li	a3,1
 9e4:	4629                	li	a2,10
 9e6:	000bb583          	ld	a1,0(s7)
 9ea:	855a                	mv	a0,s6
 9ec:	e47ff0ef          	jal	832 <printint>
        i += 1;
 9f0:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 9f2:	8bca                	mv	s7,s2
      state = 0;
 9f4:	4981                	li	s3,0
        i += 1;
 9f6:	b70d                	j	918 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 9f8:	06400793          	li	a5,100
 9fc:	02f60763          	beq	a2,a5,a2a <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 a00:	07500793          	li	a5,117
 a04:	06f60963          	beq	a2,a5,a76 <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 a08:	07800793          	li	a5,120
 a0c:	faf61ee3          	bne	a2,a5,9c8 <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 a10:	008b8913          	addi	s2,s7,8
 a14:	4681                	li	a3,0
 a16:	4641                	li	a2,16
 a18:	000bb583          	ld	a1,0(s7)
 a1c:	855a                	mv	a0,s6
 a1e:	e15ff0ef          	jal	832 <printint>
        i += 2;
 a22:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 a24:	8bca                	mv	s7,s2
      state = 0;
 a26:	4981                	li	s3,0
        i += 2;
 a28:	bdc5                	j	918 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 a2a:	008b8913          	addi	s2,s7,8
 a2e:	4685                	li	a3,1
 a30:	4629                	li	a2,10
 a32:	000bb583          	ld	a1,0(s7)
 a36:	855a                	mv	a0,s6
 a38:	dfbff0ef          	jal	832 <printint>
        i += 2;
 a3c:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 a3e:	8bca                	mv	s7,s2
      state = 0;
 a40:	4981                	li	s3,0
        i += 2;
 a42:	bdd9                	j	918 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 a44:	008b8913          	addi	s2,s7,8
 a48:	4681                	li	a3,0
 a4a:	4629                	li	a2,10
 a4c:	000be583          	lwu	a1,0(s7)
 a50:	855a                	mv	a0,s6
 a52:	de1ff0ef          	jal	832 <printint>
 a56:	8bca                	mv	s7,s2
      state = 0;
 a58:	4981                	li	s3,0
 a5a:	bd7d                	j	918 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 a5c:	008b8913          	addi	s2,s7,8
 a60:	4681                	li	a3,0
 a62:	4629                	li	a2,10
 a64:	000bb583          	ld	a1,0(s7)
 a68:	855a                	mv	a0,s6
 a6a:	dc9ff0ef          	jal	832 <printint>
        i += 1;
 a6e:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 a70:	8bca                	mv	s7,s2
      state = 0;
 a72:	4981                	li	s3,0
        i += 1;
 a74:	b555                	j	918 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 a76:	008b8913          	addi	s2,s7,8
 a7a:	4681                	li	a3,0
 a7c:	4629                	li	a2,10
 a7e:	000bb583          	ld	a1,0(s7)
 a82:	855a                	mv	a0,s6
 a84:	dafff0ef          	jal	832 <printint>
        i += 2;
 a88:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 a8a:	8bca                	mv	s7,s2
      state = 0;
 a8c:	4981                	li	s3,0
        i += 2;
 a8e:	b569                	j	918 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 a90:	008b8913          	addi	s2,s7,8
 a94:	4681                	li	a3,0
 a96:	4641                	li	a2,16
 a98:	000be583          	lwu	a1,0(s7)
 a9c:	855a                	mv	a0,s6
 a9e:	d95ff0ef          	jal	832 <printint>
 aa2:	8bca                	mv	s7,s2
      state = 0;
 aa4:	4981                	li	s3,0
 aa6:	bd8d                	j	918 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 aa8:	008b8913          	addi	s2,s7,8
 aac:	4681                	li	a3,0
 aae:	4641                	li	a2,16
 ab0:	000bb583          	ld	a1,0(s7)
 ab4:	855a                	mv	a0,s6
 ab6:	d7dff0ef          	jal	832 <printint>
        i += 1;
 aba:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 abc:	8bca                	mv	s7,s2
      state = 0;
 abe:	4981                	li	s3,0
        i += 1;
 ac0:	bda1                	j	918 <vprintf+0x4a>
 ac2:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 ac4:	008b8d13          	addi	s10,s7,8
 ac8:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 acc:	03000593          	li	a1,48
 ad0:	855a                	mv	a0,s6
 ad2:	d43ff0ef          	jal	814 <putc>
  putc(fd, 'x');
 ad6:	07800593          	li	a1,120
 ada:	855a                	mv	a0,s6
 adc:	d39ff0ef          	jal	814 <putc>
 ae0:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 ae2:	00000b97          	auipc	s7,0x0
 ae6:	2eeb8b93          	addi	s7,s7,750 # dd0 <digits>
 aea:	03c9d793          	srli	a5,s3,0x3c
 aee:	97de                	add	a5,a5,s7
 af0:	0007c583          	lbu	a1,0(a5)
 af4:	855a                	mv	a0,s6
 af6:	d1fff0ef          	jal	814 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 afa:	0992                	slli	s3,s3,0x4
 afc:	397d                	addiw	s2,s2,-1
 afe:	fe0916e3          	bnez	s2,aea <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 b02:	8bea                	mv	s7,s10
      state = 0;
 b04:	4981                	li	s3,0
 b06:	6d02                	ld	s10,0(sp)
 b08:	bd01                	j	918 <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 b0a:	008b8913          	addi	s2,s7,8
 b0e:	000bc583          	lbu	a1,0(s7)
 b12:	855a                	mv	a0,s6
 b14:	d01ff0ef          	jal	814 <putc>
 b18:	8bca                	mv	s7,s2
      state = 0;
 b1a:	4981                	li	s3,0
 b1c:	bbf5                	j	918 <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 b1e:	008b8993          	addi	s3,s7,8
 b22:	000bb903          	ld	s2,0(s7)
 b26:	00090f63          	beqz	s2,b44 <vprintf+0x276>
        for (; *s; s++)
 b2a:	00094583          	lbu	a1,0(s2)
 b2e:	c195                	beqz	a1,b52 <vprintf+0x284>
          putc(fd, *s);
 b30:	855a                	mv	a0,s6
 b32:	ce3ff0ef          	jal	814 <putc>
        for (; *s; s++)
 b36:	0905                	addi	s2,s2,1
 b38:	00094583          	lbu	a1,0(s2)
 b3c:	f9f5                	bnez	a1,b30 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 b3e:	8bce                	mv	s7,s3
      state = 0;
 b40:	4981                	li	s3,0
 b42:	bbd9                	j	918 <vprintf+0x4a>
          s = "(null)";
 b44:	00000917          	auipc	s2,0x0
 b48:	28490913          	addi	s2,s2,644 # dc8 <malloc+0x178>
        for (; *s; s++)
 b4c:	02800593          	li	a1,40
 b50:	b7c5                	j	b30 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 b52:	8bce                	mv	s7,s3
      state = 0;
 b54:	4981                	li	s3,0
 b56:	b3c9                	j	918 <vprintf+0x4a>
 b58:	64a6                	ld	s1,72(sp)
 b5a:	79e2                	ld	s3,56(sp)
 b5c:	7a42                	ld	s4,48(sp)
 b5e:	7aa2                	ld	s5,40(sp)
 b60:	7b02                	ld	s6,32(sp)
 b62:	6be2                	ld	s7,24(sp)
 b64:	6c42                	ld	s8,16(sp)
 b66:	6ca2                	ld	s9,8(sp)
    }
  }
}
 b68:	60e6                	ld	ra,88(sp)
 b6a:	6446                	ld	s0,80(sp)
 b6c:	6906                	ld	s2,64(sp)
 b6e:	6125                	addi	sp,sp,96
 b70:	8082                	ret

0000000000000b72 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 b72:	715d                	addi	sp,sp,-80
 b74:	ec06                	sd	ra,24(sp)
 b76:	e822                	sd	s0,16(sp)
 b78:	1000                	addi	s0,sp,32
 b7a:	e010                	sd	a2,0(s0)
 b7c:	e414                	sd	a3,8(s0)
 b7e:	e818                	sd	a4,16(s0)
 b80:	ec1c                	sd	a5,24(s0)
 b82:	03043023          	sd	a6,32(s0)
 b86:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 b8a:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 b8e:	8622                	mv	a2,s0
 b90:	d3fff0ef          	jal	8ce <vprintf>
}
 b94:	60e2                	ld	ra,24(sp)
 b96:	6442                	ld	s0,16(sp)
 b98:	6161                	addi	sp,sp,80
 b9a:	8082                	ret

0000000000000b9c <printf>:

void
printf(const char *fmt, ...)
{
 b9c:	711d                	addi	sp,sp,-96
 b9e:	ec06                	sd	ra,24(sp)
 ba0:	e822                	sd	s0,16(sp)
 ba2:	1000                	addi	s0,sp,32
 ba4:	e40c                	sd	a1,8(s0)
 ba6:	e810                	sd	a2,16(s0)
 ba8:	ec14                	sd	a3,24(s0)
 baa:	f018                	sd	a4,32(s0)
 bac:	f41c                	sd	a5,40(s0)
 bae:	03043823          	sd	a6,48(s0)
 bb2:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 bb6:	00840613          	addi	a2,s0,8
 bba:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 bbe:	85aa                	mv	a1,a0
 bc0:	4505                	li	a0,1
 bc2:	d0dff0ef          	jal	8ce <vprintf>
}
 bc6:	60e2                	ld	ra,24(sp)
 bc8:	6442                	ld	s0,16(sp)
 bca:	6125                	addi	sp,sp,96
 bcc:	8082                	ret

0000000000000bce <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 bce:	1141                	addi	sp,sp,-16
 bd0:	e422                	sd	s0,8(sp)
 bd2:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 bd4:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 bd8:	00001797          	auipc	a5,0x1
 bdc:	4307b783          	ld	a5,1072(a5) # 2008 <freep>
 be0:	a02d                	j	c0a <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 be2:	4618                	lw	a4,8(a2)
 be4:	9f2d                	addw	a4,a4,a1
 be6:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 bea:	6398                	ld	a4,0(a5)
 bec:	6310                	ld	a2,0(a4)
 bee:	a83d                	j	c2c <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 bf0:	ff852703          	lw	a4,-8(a0)
 bf4:	9f31                	addw	a4,a4,a2
 bf6:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 bf8:	ff053683          	ld	a3,-16(a0)
 bfc:	a091                	j	c40 <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 bfe:	6398                	ld	a4,0(a5)
 c00:	00e7e463          	bltu	a5,a4,c08 <free+0x3a>
 c04:	00e6ea63          	bltu	a3,a4,c18 <free+0x4a>
{
 c08:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 c0a:	fed7fae3          	bgeu	a5,a3,bfe <free+0x30>
 c0e:	6398                	ld	a4,0(a5)
 c10:	00e6e463          	bltu	a3,a4,c18 <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 c14:	fee7eae3          	bltu	a5,a4,c08 <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 c18:	ff852583          	lw	a1,-8(a0)
 c1c:	6390                	ld	a2,0(a5)
 c1e:	02059813          	slli	a6,a1,0x20
 c22:	01c85713          	srli	a4,a6,0x1c
 c26:	9736                	add	a4,a4,a3
 c28:	fae60de3          	beq	a2,a4,be2 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 c2c:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 c30:	4790                	lw	a2,8(a5)
 c32:	02061593          	slli	a1,a2,0x20
 c36:	01c5d713          	srli	a4,a1,0x1c
 c3a:	973e                	add	a4,a4,a5
 c3c:	fae68ae3          	beq	a3,a4,bf0 <free+0x22>
    p->s.ptr = bp->s.ptr;
 c40:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 c42:	00001717          	auipc	a4,0x1
 c46:	3cf73323          	sd	a5,966(a4) # 2008 <freep>
}
 c4a:	6422                	ld	s0,8(sp)
 c4c:	0141                	addi	sp,sp,16
 c4e:	8082                	ret

0000000000000c50 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 c50:	7139                	addi	sp,sp,-64
 c52:	fc06                	sd	ra,56(sp)
 c54:	f822                	sd	s0,48(sp)
 c56:	f426                	sd	s1,40(sp)
 c58:	ec4e                	sd	s3,24(sp)
 c5a:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 c5c:	02051493          	slli	s1,a0,0x20
 c60:	9081                	srli	s1,s1,0x20
 c62:	04bd                	addi	s1,s1,15
 c64:	8091                	srli	s1,s1,0x4
 c66:	0014899b          	addiw	s3,s1,1
 c6a:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 c6c:	00001517          	auipc	a0,0x1
 c70:	39c53503          	ld	a0,924(a0) # 2008 <freep>
 c74:	c915                	beqz	a0,ca8 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 c76:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 c78:	4798                	lw	a4,8(a5)
 c7a:	08977a63          	bgeu	a4,s1,d0e <malloc+0xbe>
 c7e:	f04a                	sd	s2,32(sp)
 c80:	e852                	sd	s4,16(sp)
 c82:	e456                	sd	s5,8(sp)
 c84:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 c86:	8a4e                	mv	s4,s3
 c88:	0009871b          	sext.w	a4,s3
 c8c:	6685                	lui	a3,0x1
 c8e:	00d77363          	bgeu	a4,a3,c94 <malloc+0x44>
 c92:	6a05                	lui	s4,0x1
 c94:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 c98:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 c9c:	00001917          	auipc	s2,0x1
 ca0:	36c90913          	addi	s2,s2,876 # 2008 <freep>
  if (p == SBRK_ERROR)
 ca4:	5afd                	li	s5,-1
 ca6:	a081                	j	ce6 <malloc+0x96>
 ca8:	f04a                	sd	s2,32(sp)
 caa:	e852                	sd	s4,16(sp)
 cac:	e456                	sd	s5,8(sp)
 cae:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 cb0:	00012797          	auipc	a5,0x12
 cb4:	1a078793          	addi	a5,a5,416 # 12e50 <base>
 cb8:	00001717          	auipc	a4,0x1
 cbc:	34f73823          	sd	a5,848(a4) # 2008 <freep>
 cc0:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 cc2:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 cc6:	b7c1                	j	c86 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 cc8:	6398                	ld	a4,0(a5)
 cca:	e118                	sd	a4,0(a0)
 ccc:	a8a9                	j	d26 <malloc+0xd6>
  hp->s.size = nu;
 cce:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 cd2:	0541                	addi	a0,a0,16
 cd4:	efbff0ef          	jal	bce <free>
  return freep;
 cd8:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 cdc:	c12d                	beqz	a0,d3e <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 cde:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 ce0:	4798                	lw	a4,8(a5)
 ce2:	02977263          	bgeu	a4,s1,d06 <malloc+0xb6>
    if (p == freep)
 ce6:	00093703          	ld	a4,0(s2)
 cea:	853e                	mv	a0,a5
 cec:	fef719e3          	bne	a4,a5,cde <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 cf0:	8552                	mv	a0,s4
 cf2:	a17ff0ef          	jal	708 <sbrk>
  if (p == SBRK_ERROR)
 cf6:	fd551ce3          	bne	a0,s5,cce <malloc+0x7e>
        return 0;
 cfa:	4501                	li	a0,0
 cfc:	7902                	ld	s2,32(sp)
 cfe:	6a42                	ld	s4,16(sp)
 d00:	6aa2                	ld	s5,8(sp)
 d02:	6b02                	ld	s6,0(sp)
 d04:	a03d                	j	d32 <malloc+0xe2>
 d06:	7902                	ld	s2,32(sp)
 d08:	6a42                	ld	s4,16(sp)
 d0a:	6aa2                	ld	s5,8(sp)
 d0c:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 d0e:	fae48de3          	beq	s1,a4,cc8 <malloc+0x78>
        p->s.size -= nunits;
 d12:	4137073b          	subw	a4,a4,s3
 d16:	c798                	sw	a4,8(a5)
        p += p->s.size;
 d18:	02071693          	slli	a3,a4,0x20
 d1c:	01c6d713          	srli	a4,a3,0x1c
 d20:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 d22:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 d26:	00001717          	auipc	a4,0x1
 d2a:	2ea73123          	sd	a0,738(a4) # 2008 <freep>
      return (void *)(p + 1);
 d2e:	01078513          	addi	a0,a5,16
  }
}
 d32:	70e2                	ld	ra,56(sp)
 d34:	7442                	ld	s0,48(sp)
 d36:	74a2                	ld	s1,40(sp)
 d38:	69e2                	ld	s3,24(sp)
 d3a:	6121                	addi	sp,sp,64
 d3c:	8082                	ret
 d3e:	7902                	ld	s2,32(sp)
 d40:	6a42                	ld	s4,16(sp)
 d42:	6aa2                	ld	s5,8(sp)
 d44:	6b02                	ld	s6,0(sp)
 d46:	b7f5                	j	d32 <malloc+0xe2>
