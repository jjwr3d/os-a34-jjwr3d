
user/_wc:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <wc>:

char buf[512];

void
wc(int fd, char *name)
{
   0:	7119                	addi	sp,sp,-128
   2:	fc86                	sd	ra,120(sp)
   4:	f8a2                	sd	s0,112(sp)
   6:	f4a6                	sd	s1,104(sp)
   8:	f0ca                	sd	s2,96(sp)
   a:	ecce                	sd	s3,88(sp)
   c:	e8d2                	sd	s4,80(sp)
   e:	e4d6                	sd	s5,72(sp)
  10:	e0da                	sd	s6,64(sp)
  12:	fc5e                	sd	s7,56(sp)
  14:	f862                	sd	s8,48(sp)
  16:	f466                	sd	s9,40(sp)
  18:	f06a                	sd	s10,32(sp)
  1a:	ec6e                	sd	s11,24(sp)
  1c:	0100                	addi	s0,sp,128
  1e:	f8a43423          	sd	a0,-120(s0)
  22:	f8b43023          	sd	a1,-128(s0)
  int i, n;
  int l, w, c, inword;

  l = w = c = 0;
  inword = 0;
  26:	4901                	li	s2,0
  l = w = c = 0;
  28:	4d01                	li	s10,0
  2a:	4c81                	li	s9,0
  2c:	4c01                	li	s8,0
  while ((n = read(fd, buf, sizeof(buf))) > 0) {
  2e:	00002d97          	auipc	s11,0x2
  32:	fe2d8d93          	addi	s11,s11,-30 # 2010 <buf>
    for (i = 0; i < n; i++) {
      c++;
      if (buf[i] == '\n')
  36:	4aa9                	li	s5,10
        l++;
      if (strchr(" \r\t\n\v", buf[i]))
  38:	00001a17          	auipc	s4,0x1
  3c:	d38a0a13          	addi	s4,s4,-712 # d70 <malloc+0xfe>
        inword = 0;
  40:	4b81                	li	s7,0
  while ((n = read(fd, buf, sizeof(buf))) > 0) {
  42:	a035                	j	6e <wc+0x6e>
      if (strchr(" \r\t\n\v", buf[i]))
  44:	8552                	mv	a0,s4
  46:	528000ef          	jal	56e <strchr>
  4a:	c919                	beqz	a0,60 <wc+0x60>
        inword = 0;
  4c:	895e                	mv	s2,s7
    for (i = 0; i < n; i++) {
  4e:	0485                	addi	s1,s1,1
  50:	01348d63          	beq	s1,s3,6a <wc+0x6a>
      if (buf[i] == '\n')
  54:	0004c583          	lbu	a1,0(s1)
  58:	ff5596e3          	bne	a1,s5,44 <wc+0x44>
        l++;
  5c:	2c05                	addiw	s8,s8,1
  5e:	b7dd                	j	44 <wc+0x44>
      else if (!inword) {
  60:	fe0917e3          	bnez	s2,4e <wc+0x4e>
        w++;
  64:	2c85                	addiw	s9,s9,1
        inword = 1;
  66:	4905                	li	s2,1
  68:	b7dd                	j	4e <wc+0x4e>
  6a:	01ab0d3b          	addw	s10,s6,s10
  while ((n = read(fd, buf, sizeof(buf))) > 0) {
  6e:	20000613          	li	a2,512
  72:	85ee                	mv	a1,s11
  74:	f8843503          	ld	a0,-120(s0)
  78:	6fe000ef          	jal	776 <read>
  7c:	8b2a                	mv	s6,a0
  7e:	00a05963          	blez	a0,90 <wc+0x90>
    for (i = 0; i < n; i++) {
  82:	00002497          	auipc	s1,0x2
  86:	f8e48493          	addi	s1,s1,-114 # 2010 <buf>
  8a:	009509b3          	add	s3,a0,s1
  8e:	b7d9                	j	54 <wc+0x54>
      }
    }
  }
  if (n < 0) {
  90:	02054c63          	bltz	a0,c8 <wc+0xc8>
    printf("wc: read error\n");
    exit(1);
  }
  printf("%d %d %d %s\n", l, w, c, name);
  94:	f8043703          	ld	a4,-128(s0)
  98:	86ea                	mv	a3,s10
  9a:	8666                	mv	a2,s9
  9c:	85e2                	mv	a1,s8
  9e:	00001517          	auipc	a0,0x1
  a2:	cf250513          	addi	a0,a0,-782 # d90 <malloc+0x11e>
  a6:	319000ef          	jal	bbe <printf>
}
  aa:	70e6                	ld	ra,120(sp)
  ac:	7446                	ld	s0,112(sp)
  ae:	74a6                	ld	s1,104(sp)
  b0:	7906                	ld	s2,96(sp)
  b2:	69e6                	ld	s3,88(sp)
  b4:	6a46                	ld	s4,80(sp)
  b6:	6aa6                	ld	s5,72(sp)
  b8:	6b06                	ld	s6,64(sp)
  ba:	7be2                	ld	s7,56(sp)
  bc:	7c42                	ld	s8,48(sp)
  be:	7ca2                	ld	s9,40(sp)
  c0:	7d02                	ld	s10,32(sp)
  c2:	6de2                	ld	s11,24(sp)
  c4:	6109                	addi	sp,sp,128
  c6:	8082                	ret
    printf("wc: read error\n");
  c8:	00001517          	auipc	a0,0x1
  cc:	cb850513          	addi	a0,a0,-840 # d80 <malloc+0x10e>
  d0:	2ef000ef          	jal	bbe <printf>
    exit(1);
  d4:	4505                	li	a0,1
  d6:	688000ef          	jal	75e <exit>

00000000000000da <main>:

int
main(int argc, char *argv[])
{
  da:	7179                	addi	sp,sp,-48
  dc:	f406                	sd	ra,40(sp)
  de:	f022                	sd	s0,32(sp)
  e0:	1800                	addi	s0,sp,48
  int fd, i;

  if (argc <= 1) {
  e2:	4785                	li	a5,1
  e4:	04a7d463          	bge	a5,a0,12c <main+0x52>
  e8:	ec26                	sd	s1,24(sp)
  ea:	e84a                	sd	s2,16(sp)
  ec:	e44e                	sd	s3,8(sp)
  ee:	00858913          	addi	s2,a1,8
  f2:	ffe5099b          	addiw	s3,a0,-2
  f6:	02099793          	slli	a5,s3,0x20
  fa:	01d7d993          	srli	s3,a5,0x1d
  fe:	05c1                	addi	a1,a1,16
 100:	99ae                	add	s3,s3,a1
    wc(0, "");
    exit(0);
  }

  for (i = 1; i < argc; i++) {
    if ((fd = open(argv[i], O_RDONLY)) < 0) {
 102:	4581                	li	a1,0
 104:	00093503          	ld	a0,0(s2)
 108:	696000ef          	jal	79e <open>
 10c:	84aa                	mv	s1,a0
 10e:	02054c63          	bltz	a0,146 <main+0x6c>
      printf("wc: cannot open %s\n", argv[i]);
      exit(1);
    }
    wc(fd, argv[i]);
 112:	00093583          	ld	a1,0(s2)
 116:	eebff0ef          	jal	0 <wc>
    close(fd);
 11a:	8526                	mv	a0,s1
 11c:	66a000ef          	jal	786 <close>
  for (i = 1; i < argc; i++) {
 120:	0921                	addi	s2,s2,8
 122:	ff3910e3          	bne	s2,s3,102 <main+0x28>
  }
  exit(0);
 126:	4501                	li	a0,0
 128:	636000ef          	jal	75e <exit>
 12c:	ec26                	sd	s1,24(sp)
 12e:	e84a                	sd	s2,16(sp)
 130:	e44e                	sd	s3,8(sp)
    wc(0, "");
 132:	00001597          	auipc	a1,0x1
 136:	c4658593          	addi	a1,a1,-954 # d78 <malloc+0x106>
 13a:	4501                	li	a0,0
 13c:	ec5ff0ef          	jal	0 <wc>
    exit(0);
 140:	4501                	li	a0,0
 142:	61c000ef          	jal	75e <exit>
      printf("wc: cannot open %s\n", argv[i]);
 146:	00093583          	ld	a1,0(s2)
 14a:	00001517          	auipc	a0,0x1
 14e:	c5650513          	addi	a0,a0,-938 # da0 <malloc+0x12e>
 152:	26d000ef          	jal	bbe <printf>
      exit(1);
 156:	4505                	li	a0,1
 158:	606000ef          	jal	75e <exit>

000000000000015c <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
 15c:	1141                	addi	sp,sp,-16
 15e:	e422                	sd	s0,8(sp)
 160:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
 162:	00004797          	auipc	a5,0x4
 166:	1207ab23          	sw	zero,310(a5) # 4298 <threads+0x2088>
 16a:	00006797          	auipc	a5,0x6
 16e:	1a07ab23          	sw	zero,438(a5) # 6320 <threads+0x4110>
 172:	00008797          	auipc	a5,0x8
 176:	2207ab23          	sw	zero,566(a5) # 83a8 <threads+0x6198>
 17a:	0000a797          	auipc	a5,0xa
 17e:	2a07ab23          	sw	zero,694(a5) # a430 <threads+0x8220>
 182:	0000c797          	auipc	a5,0xc
 186:	3207ab23          	sw	zero,822(a5) # c4b8 <threads+0xa2a8>
 18a:	0000e797          	auipc	a5,0xe
 18e:	3a07ab23          	sw	zero,950(a5) # e540 <threads+0xc330>
 192:	00010797          	auipc	a5,0x10
 196:	4207ab23          	sw	zero,1078(a5) # 105c8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
 19a:	4785                	li	a5,1
 19c:	00002717          	auipc	a4,0x2
 1a0:	06f72a23          	sw	a5,116(a4) # 2210 <threads>
  current_tid = 0;
 1a4:	00002797          	auipc	a5,0x2
 1a8:	e407ae23          	sw	zero,-420(a5) # 2000 <current_tid>
}
 1ac:	6422                	ld	s0,8(sp)
 1ae:	0141                	addi	sp,sp,16
 1b0:	8082                	ret

00000000000001b2 <thread_self>:

int
thread_self(void)
{
 1b2:	1141                	addi	sp,sp,-16
 1b4:	e422                	sd	s0,8(sp)
 1b6:	0800                	addi	s0,sp,16
  return current_tid;
}
 1b8:	00002517          	auipc	a0,0x2
 1bc:	e4852503          	lw	a0,-440(a0) # 2000 <current_tid>
 1c0:	6422                	ld	s0,8(sp)
 1c2:	0141                	addi	sp,sp,16
 1c4:	8082                	ret

00000000000001c6 <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
 1c6:	7139                	addi	sp,sp,-64
 1c8:	fc06                	sd	ra,56(sp)
 1ca:	f822                	sd	s0,48(sp)
 1cc:	f426                	sd	s1,40(sp)
 1ce:	f04a                	sd	s2,32(sp)
 1d0:	ec4e                	sd	s3,24(sp)
 1d2:	e852                	sd	s4,16(sp)
 1d4:	e456                	sd	s5,8(sp)
 1d6:	e05a                	sd	s6,0(sp)
 1d8:	0080                	addi	s0,sp,64
 1da:	8aaa                	mv	s5,a0
 1dc:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
 1de:	00004797          	auipc	a5,0x4
 1e2:	0ba78793          	addi	a5,a5,186 # 4298 <threads+0x2088>
 1e6:	4485                	li	s1,1
 1e8:	6689                	lui	a3,0x2
 1ea:	08868693          	addi	a3,a3,136 # 2088 <buf+0x78>
 1ee:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
 1f0:	4398                	lw	a4,0(a5)
 1f2:	c719                	beqz	a4,200 <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
 1f4:	2485                	addiw	s1,s1,1
 1f6:	97b6                	add	a5,a5,a3
 1f8:	fec49ce3          	bne	s1,a2,1f0 <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 1fc:	54fd                	li	s1,-1
 1fe:	a0b9                	j	24c <thread_create+0x86>
  if (tid < 0) {
 200:	0604c163          	bltz	s1,262 <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 204:	6989                	lui	s3,0x2
 206:	08898993          	addi	s3,s3,136 # 2088 <buf+0x78>
 20a:	03348933          	mul	s2,s1,s3
 20e:	00890513          	addi	a0,s2,8
 212:	00002a17          	auipc	s4,0x2
 216:	ffea0a13          	addi	s4,s4,-2 # 2210 <threads>
 21a:	07000613          	li	a2,112
 21e:	4581                	li	a1,0
 220:	9552                	add	a0,a0,s4
 222:	32a000ef          	jal	54c <memset>
  t->fn = fn;
 226:	012a07b3          	add	a5,s4,s2
 22a:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 22e:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 232:	994e                	add	s2,s2,s3
 234:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 236:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 23a:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 23e:	00000717          	auipc	a4,0x0
 242:	12070713          	addi	a4,a4,288 # 35e <thread_entry>
 246:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 248:	4709                	li	a4,2
 24a:	c398                	sw	a4,0(a5)

  return tid;
}
 24c:	8526                	mv	a0,s1
 24e:	70e2                	ld	ra,56(sp)
 250:	7442                	ld	s0,48(sp)
 252:	74a2                	ld	s1,40(sp)
 254:	7902                	ld	s2,32(sp)
 256:	69e2                	ld	s3,24(sp)
 258:	6a42                	ld	s4,16(sp)
 25a:	6aa2                	ld	s5,8(sp)
 25c:	6b02                	ld	s6,0(sp)
 25e:	6121                	addi	sp,sp,64
 260:	8082                	ret
    return -1;
 262:	54fd                	li	s1,-1
 264:	b7e5                	j	24c <thread_create+0x86>

0000000000000266 <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 266:	00002817          	auipc	a6,0x2
 26a:	d9a82803          	lw	a6,-614(a6) # 2000 <current_tid>
 26e:	0018071b          	addiw	a4,a6,1
 272:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 276:	00002897          	auipc	a7,0x2
 27a:	f9a88893          	addi	a7,a7,-102 # 2210 <threads>
 27e:	6609                	lui	a2,0x2
 280:	08860613          	addi	a2,a2,136 # 2088 <buf+0x78>
 284:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 286:	41f7569b          	sraiw	a3,a4,0x1f
 28a:	01d6d69b          	srliw	a3,a3,0x1d
 28e:	00e687bb          	addw	a5,a3,a4
 292:	8b9d                	andi	a5,a5,7
 294:	9f95                	subw	a5,a5,a3
 296:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 29a:	02c586b3          	mul	a3,a1,a2
 29e:	96c6                	add	a3,a3,a7
 2a0:	4294                	lw	a3,0(a3)
 2a2:	00a68663          	beq	a3,a0,2ae <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 2a6:	2705                	addiw	a4,a4,1
 2a8:	fc671fe3          	bne	a4,t1,286 <thread_yield+0x20>
 2ac:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 2ae:	0605ce63          	bltz	a1,32a <thread_yield+0xc4>
{
 2b2:	1141                	addi	sp,sp,-16
 2b4:	e406                	sd	ra,8(sp)
 2b6:	e022                	sd	s0,0(sp)
 2b8:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 2ba:	6709                	lui	a4,0x2
 2bc:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 2c0:	02e80733          	mul	a4,a6,a4
 2c4:	00002697          	auipc	a3,0x2
 2c8:	f4c68693          	addi	a3,a3,-180 # 2210 <threads>
 2cc:	9736                	add	a4,a4,a3
 2ce:	4314                	lw	a3,0(a4)
 2d0:	4705                	li	a4,1
 2d2:	02e68f63          	beq	a3,a4,310 <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 2d6:	00002517          	auipc	a0,0x2
 2da:	f3a50513          	addi	a0,a0,-198 # 2210 <threads>
 2de:	6709                	lui	a4,0x2
 2e0:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 2e4:	02e585b3          	mul	a1,a1,a4
 2e8:	00b506b3          	add	a3,a0,a1
 2ec:	4605                	li	a2,1
 2ee:	c290                	sw	a2,0(a3)
  current_tid = next;
 2f0:	00002697          	auipc	a3,0x2
 2f4:	d0f6a823          	sw	a5,-752(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 2f8:	05a1                	addi	a1,a1,8
 2fa:	02e80833          	mul	a6,a6,a4
 2fe:	0821                	addi	a6,a6,8
 300:	95aa                	add	a1,a1,a0
 302:	9542                	add	a0,a0,a6
 304:	15c000ef          	jal	460 <thread_switch>
}
 308:	60a2                	ld	ra,8(sp)
 30a:	6402                	ld	s0,0(sp)
 30c:	0141                	addi	sp,sp,16
 30e:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 310:	6709                	lui	a4,0x2
 312:	08870713          	addi	a4,a4,136 # 2088 <buf+0x78>
 316:	02e80733          	mul	a4,a6,a4
 31a:	00002697          	auipc	a3,0x2
 31e:	ef668693          	addi	a3,a3,-266 # 2210 <threads>
 322:	9736                	add	a4,a4,a3
 324:	4689                	li	a3,2
 326:	c314                	sw	a3,0(a4)
 328:	b77d                	j	2d6 <thread_yield+0x70>
 32a:	8082                	ret

000000000000032c <thread_exit>:

void
thread_exit(void)
{
 32c:	1141                	addi	sp,sp,-16
 32e:	e406                	sd	ra,8(sp)
 330:	e022                	sd	s0,0(sp)
 332:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 334:	00002717          	auipc	a4,0x2
 338:	ccc72703          	lw	a4,-820(a4) # 2000 <current_tid>
 33c:	6789                	lui	a5,0x2
 33e:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 342:	02f70733          	mul	a4,a4,a5
 346:	00002797          	auipc	a5,0x2
 34a:	eca78793          	addi	a5,a5,-310 # 2210 <threads>
 34e:	97ba                	add	a5,a5,a4
 350:	470d                	li	a4,3
 352:	c398                	sw	a4,0(a5)
  thread_yield();
 354:	f13ff0ef          	jal	266 <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 358:	4501                	li	a0,0
 35a:	404000ef          	jal	75e <exit>

000000000000035e <thread_entry>:
{
 35e:	1141                	addi	sp,sp,-16
 360:	e406                	sd	ra,8(sp)
 362:	e022                	sd	s0,0(sp)
 364:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 366:	00002717          	auipc	a4,0x2
 36a:	c9a72703          	lw	a4,-870(a4) # 2000 <current_tid>
  t->fn(t->arg);
 36e:	6789                	lui	a5,0x2
 370:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 374:	02f70733          	mul	a4,a4,a5
 378:	00002797          	auipc	a5,0x2
 37c:	e9878793          	addi	a5,a5,-360 # 2210 <threads>
 380:	97ba                	add	a5,a5,a4
 382:	7fb8                	ld	a4,120(a5)
 384:	63c8                	ld	a0,128(a5)
 386:	9702                	jalr	a4
  thread_exit();
 388:	fa5ff0ef          	jal	32c <thread_exit>

000000000000038c <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 38c:	479d                	li	a5,7
 38e:	08a7e363          	bltu	a5,a0,414 <thread_join+0x88>
{
 392:	7179                	addi	sp,sp,-48
 394:	f406                	sd	ra,40(sp)
 396:	f022                	sd	s0,32(sp)
 398:	e44e                	sd	s3,8(sp)
 39a:	1800                	addi	s0,sp,48
 39c:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 39e:	00002797          	auipc	a5,0x2
 3a2:	c627a783          	lw	a5,-926(a5) # 2000 <current_tid>
 3a6:	06a78963          	beq	a5,a0,418 <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 3aa:	6789                	lui	a5,0x2
 3ac:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 3b0:	02f507b3          	mul	a5,a0,a5
 3b4:	00002717          	auipc	a4,0x2
 3b8:	e5c70713          	addi	a4,a4,-420 # 2210 <threads>
 3bc:	97ba                	add	a5,a5,a4
 3be:	439c                	lw	a5,0(a5)
 3c0:	cfb1                	beqz	a5,41c <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 3c2:	470d                	li	a4,3
 3c4:	02e78663          	beq	a5,a4,3f0 <thread_join+0x64>
 3c8:	ec26                	sd	s1,24(sp)
 3ca:	e84a                	sd	s2,16(sp)
 3cc:	6789                	lui	a5,0x2
 3ce:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 3d2:	02f507b3          	mul	a5,a0,a5
 3d6:	00002497          	auipc	s1,0x2
 3da:	e3a48493          	addi	s1,s1,-454 # 2210 <threads>
 3de:	94be                	add	s1,s1,a5
 3e0:	490d                	li	s2,3
    thread_yield();
 3e2:	e85ff0ef          	jal	266 <thread_yield>
  while (threads[tid].state != T_EXITED) {
 3e6:	409c                	lw	a5,0(s1)
 3e8:	ff279de3          	bne	a5,s2,3e2 <thread_join+0x56>
 3ec:	64e2                	ld	s1,24(sp)
 3ee:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 3f0:	6789                	lui	a5,0x2
 3f2:	08878793          	addi	a5,a5,136 # 2088 <buf+0x78>
 3f6:	02f989b3          	mul	s3,s3,a5
 3fa:	00002797          	auipc	a5,0x2
 3fe:	e1678793          	addi	a5,a5,-490 # 2210 <threads>
 402:	97ce                	add	a5,a5,s3
 404:	0007a023          	sw	zero,0(a5)
  return 0;
 408:	4501                	li	a0,0
}
 40a:	70a2                	ld	ra,40(sp)
 40c:	7402                	ld	s0,32(sp)
 40e:	69a2                	ld	s3,8(sp)
 410:	6145                	addi	sp,sp,48
 412:	8082                	ret
    return -1;
 414:	557d                	li	a0,-1
}
 416:	8082                	ret
    return -1;
 418:	557d                	li	a0,-1
 41a:	bfc5                	j	40a <thread_join+0x7e>
    return -1;
 41c:	557d                	li	a0,-1
 41e:	b7f5                	j	40a <thread_join+0x7e>

0000000000000420 <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 420:	1101                	addi	sp,sp,-32
 422:	ec06                	sd	ra,24(sp)
 424:	e822                	sd	s0,16(sp)
 426:	e426                	sd	s1,8(sp)
 428:	e04a                	sd	s2,0(sp)
 42a:	1000                	addi	s0,sp,32
 42c:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 42e:	4905                	li	s2,1
 430:	a019                	j	436 <mutex_lock+0x16>
    thread_yield();
 432:	e35ff0ef          	jal	266 <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 436:	87ca                	mv	a5,s2
 438:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 43c:	2781                	sext.w	a5,a5
 43e:	fbf5                	bnez	a5,432 <mutex_lock+0x12>
  }
}
 440:	60e2                	ld	ra,24(sp)
 442:	6442                	ld	s0,16(sp)
 444:	64a2                	ld	s1,8(sp)
 446:	6902                	ld	s2,0(sp)
 448:	6105                	addi	sp,sp,32
 44a:	8082                	ret

000000000000044c <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 44c:	1141                	addi	sp,sp,-16
 44e:	e422                	sd	s0,8(sp)
 450:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 452:	0310000f          	fence	rw,w
 456:	00052023          	sw	zero,0(a0)
}
 45a:	6422                	ld	s0,8(sp)
 45c:	0141                	addi	sp,sp,16
 45e:	8082                	ret

0000000000000460 <thread_switch>:
 460:	00153023          	sd	ra,0(a0)
 464:	00253423          	sd	sp,8(a0)
 468:	e900                	sd	s0,16(a0)
 46a:	ed04                	sd	s1,24(a0)
 46c:	03253023          	sd	s2,32(a0)
 470:	03353423          	sd	s3,40(a0)
 474:	03453823          	sd	s4,48(a0)
 478:	03553c23          	sd	s5,56(a0)
 47c:	05653023          	sd	s6,64(a0)
 480:	05753423          	sd	s7,72(a0)
 484:	05853823          	sd	s8,80(a0)
 488:	05953c23          	sd	s9,88(a0)
 48c:	07a53023          	sd	s10,96(a0)
 490:	07b53423          	sd	s11,104(a0)
 494:	0005b083          	ld	ra,0(a1)
 498:	0085b103          	ld	sp,8(a1)
 49c:	6980                	ld	s0,16(a1)
 49e:	6d84                	ld	s1,24(a1)
 4a0:	0205b903          	ld	s2,32(a1)
 4a4:	0285b983          	ld	s3,40(a1)
 4a8:	0305ba03          	ld	s4,48(a1)
 4ac:	0385ba83          	ld	s5,56(a1)
 4b0:	0405bb03          	ld	s6,64(a1)
 4b4:	0485bb83          	ld	s7,72(a1)
 4b8:	0505bc03          	ld	s8,80(a1)
 4bc:	0585bc83          	ld	s9,88(a1)
 4c0:	0605bd03          	ld	s10,96(a1)
 4c4:	0685bd83          	ld	s11,104(a1)
 4c8:	8082                	ret

00000000000004ca <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 4ca:	1141                	addi	sp,sp,-16
 4cc:	e406                	sd	ra,8(sp)
 4ce:	e022                	sd	s0,0(sp)
 4d0:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 4d2:	c09ff0ef          	jal	da <main>
  exit(r);
 4d6:	288000ef          	jal	75e <exit>

00000000000004da <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 4da:	1141                	addi	sp,sp,-16
 4dc:	e422                	sd	s0,8(sp)
 4de:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 4e0:	87aa                	mv	a5,a0
 4e2:	0585                	addi	a1,a1,1
 4e4:	0785                	addi	a5,a5,1
 4e6:	fff5c703          	lbu	a4,-1(a1)
 4ea:	fee78fa3          	sb	a4,-1(a5)
 4ee:	fb75                	bnez	a4,4e2 <strcpy+0x8>
    ;
  return os;
}
 4f0:	6422                	ld	s0,8(sp)
 4f2:	0141                	addi	sp,sp,16
 4f4:	8082                	ret

00000000000004f6 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 4f6:	1141                	addi	sp,sp,-16
 4f8:	e422                	sd	s0,8(sp)
 4fa:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 4fc:	00054783          	lbu	a5,0(a0)
 500:	cb91                	beqz	a5,514 <strcmp+0x1e>
 502:	0005c703          	lbu	a4,0(a1)
 506:	00f71763          	bne	a4,a5,514 <strcmp+0x1e>
    p++, q++;
 50a:	0505                	addi	a0,a0,1
 50c:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 50e:	00054783          	lbu	a5,0(a0)
 512:	fbe5                	bnez	a5,502 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 514:	0005c503          	lbu	a0,0(a1)
}
 518:	40a7853b          	subw	a0,a5,a0
 51c:	6422                	ld	s0,8(sp)
 51e:	0141                	addi	sp,sp,16
 520:	8082                	ret

0000000000000522 <strlen>:

uint
strlen(const char *s)
{
 522:	1141                	addi	sp,sp,-16
 524:	e422                	sd	s0,8(sp)
 526:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 528:	00054783          	lbu	a5,0(a0)
 52c:	cf91                	beqz	a5,548 <strlen+0x26>
 52e:	0505                	addi	a0,a0,1
 530:	87aa                	mv	a5,a0
 532:	86be                	mv	a3,a5
 534:	0785                	addi	a5,a5,1
 536:	fff7c703          	lbu	a4,-1(a5)
 53a:	ff65                	bnez	a4,532 <strlen+0x10>
 53c:	40a6853b          	subw	a0,a3,a0
 540:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 542:	6422                	ld	s0,8(sp)
 544:	0141                	addi	sp,sp,16
 546:	8082                	ret
  for (n = 0; s[n]; n++)
 548:	4501                	li	a0,0
 54a:	bfe5                	j	542 <strlen+0x20>

000000000000054c <memset>:

void *
memset(void *dst, int c, uint n)
{
 54c:	1141                	addi	sp,sp,-16
 54e:	e422                	sd	s0,8(sp)
 550:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 552:	ca19                	beqz	a2,568 <memset+0x1c>
 554:	87aa                	mv	a5,a0
 556:	1602                	slli	a2,a2,0x20
 558:	9201                	srli	a2,a2,0x20
 55a:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 55e:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 562:	0785                	addi	a5,a5,1
 564:	fee79de3          	bne	a5,a4,55e <memset+0x12>
  }
  return dst;
}
 568:	6422                	ld	s0,8(sp)
 56a:	0141                	addi	sp,sp,16
 56c:	8082                	ret

000000000000056e <strchr>:

char *
strchr(const char *s, char c)
{
 56e:	1141                	addi	sp,sp,-16
 570:	e422                	sd	s0,8(sp)
 572:	0800                	addi	s0,sp,16
  for (; *s; s++)
 574:	00054783          	lbu	a5,0(a0)
 578:	cb99                	beqz	a5,58e <strchr+0x20>
    if (*s == c)
 57a:	00f58763          	beq	a1,a5,588 <strchr+0x1a>
  for (; *s; s++)
 57e:	0505                	addi	a0,a0,1
 580:	00054783          	lbu	a5,0(a0)
 584:	fbfd                	bnez	a5,57a <strchr+0xc>
      return (char *)s;
  return 0;
 586:	4501                	li	a0,0
}
 588:	6422                	ld	s0,8(sp)
 58a:	0141                	addi	sp,sp,16
 58c:	8082                	ret
  return 0;
 58e:	4501                	li	a0,0
 590:	bfe5                	j	588 <strchr+0x1a>

0000000000000592 <gets>:

char *
gets(char *buf, int max)
{
 592:	711d                	addi	sp,sp,-96
 594:	ec86                	sd	ra,88(sp)
 596:	e8a2                	sd	s0,80(sp)
 598:	e4a6                	sd	s1,72(sp)
 59a:	e0ca                	sd	s2,64(sp)
 59c:	fc4e                	sd	s3,56(sp)
 59e:	f852                	sd	s4,48(sp)
 5a0:	f456                	sd	s5,40(sp)
 5a2:	f05a                	sd	s6,32(sp)
 5a4:	ec5e                	sd	s7,24(sp)
 5a6:	1080                	addi	s0,sp,96
 5a8:	8baa                	mv	s7,a0
 5aa:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 5ac:	892a                	mv	s2,a0
 5ae:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 5b0:	4aa9                	li	s5,10
 5b2:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 5b4:	89a6                	mv	s3,s1
 5b6:	2485                	addiw	s1,s1,1
 5b8:	0344d663          	bge	s1,s4,5e4 <gets+0x52>
    cc = read(0, &c, 1);
 5bc:	4605                	li	a2,1
 5be:	faf40593          	addi	a1,s0,-81
 5c2:	4501                	li	a0,0
 5c4:	1b2000ef          	jal	776 <read>
    if (cc < 1)
 5c8:	00a05e63          	blez	a0,5e4 <gets+0x52>
    buf[i++] = c;
 5cc:	faf44783          	lbu	a5,-81(s0)
 5d0:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 5d4:	01578763          	beq	a5,s5,5e2 <gets+0x50>
 5d8:	0905                	addi	s2,s2,1
 5da:	fd679de3          	bne	a5,s6,5b4 <gets+0x22>
    buf[i++] = c;
 5de:	89a6                	mv	s3,s1
 5e0:	a011                	j	5e4 <gets+0x52>
 5e2:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 5e4:	99de                	add	s3,s3,s7
 5e6:	00098023          	sb	zero,0(s3)
  return buf;
}
 5ea:	855e                	mv	a0,s7
 5ec:	60e6                	ld	ra,88(sp)
 5ee:	6446                	ld	s0,80(sp)
 5f0:	64a6                	ld	s1,72(sp)
 5f2:	6906                	ld	s2,64(sp)
 5f4:	79e2                	ld	s3,56(sp)
 5f6:	7a42                	ld	s4,48(sp)
 5f8:	7aa2                	ld	s5,40(sp)
 5fa:	7b02                	ld	s6,32(sp)
 5fc:	6be2                	ld	s7,24(sp)
 5fe:	6125                	addi	sp,sp,96
 600:	8082                	ret

0000000000000602 <stat>:

int
stat(const char *n, struct stat *st)
{
 602:	1101                	addi	sp,sp,-32
 604:	ec06                	sd	ra,24(sp)
 606:	e822                	sd	s0,16(sp)
 608:	e04a                	sd	s2,0(sp)
 60a:	1000                	addi	s0,sp,32
 60c:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 60e:	4581                	li	a1,0
 610:	18e000ef          	jal	79e <open>
  if (fd < 0)
 614:	02054263          	bltz	a0,638 <stat+0x36>
 618:	e426                	sd	s1,8(sp)
 61a:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 61c:	85ca                	mv	a1,s2
 61e:	198000ef          	jal	7b6 <fstat>
 622:	892a                	mv	s2,a0
  close(fd);
 624:	8526                	mv	a0,s1
 626:	160000ef          	jal	786 <close>
  return r;
 62a:	64a2                	ld	s1,8(sp)
}
 62c:	854a                	mv	a0,s2
 62e:	60e2                	ld	ra,24(sp)
 630:	6442                	ld	s0,16(sp)
 632:	6902                	ld	s2,0(sp)
 634:	6105                	addi	sp,sp,32
 636:	8082                	ret
    return -1;
 638:	597d                	li	s2,-1
 63a:	bfcd                	j	62c <stat+0x2a>

000000000000063c <atoi>:

int
atoi(const char *s)
{
 63c:	1141                	addi	sp,sp,-16
 63e:	e422                	sd	s0,8(sp)
 640:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 642:	00054683          	lbu	a3,0(a0)
 646:	fd06879b          	addiw	a5,a3,-48
 64a:	0ff7f793          	zext.b	a5,a5
 64e:	4625                	li	a2,9
 650:	02f66863          	bltu	a2,a5,680 <atoi+0x44>
 654:	872a                	mv	a4,a0
  n = 0;
 656:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 658:	0705                	addi	a4,a4,1
 65a:	0025179b          	slliw	a5,a0,0x2
 65e:	9fa9                	addw	a5,a5,a0
 660:	0017979b          	slliw	a5,a5,0x1
 664:	9fb5                	addw	a5,a5,a3
 666:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 66a:	00074683          	lbu	a3,0(a4)
 66e:	fd06879b          	addiw	a5,a3,-48
 672:	0ff7f793          	zext.b	a5,a5
 676:	fef671e3          	bgeu	a2,a5,658 <atoi+0x1c>
  return n;
}
 67a:	6422                	ld	s0,8(sp)
 67c:	0141                	addi	sp,sp,16
 67e:	8082                	ret
  n = 0;
 680:	4501                	li	a0,0
 682:	bfe5                	j	67a <atoi+0x3e>

0000000000000684 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 684:	1141                	addi	sp,sp,-16
 686:	e422                	sd	s0,8(sp)
 688:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 68a:	02b57463          	bgeu	a0,a1,6b2 <memmove+0x2e>
    while (n-- > 0)
 68e:	00c05f63          	blez	a2,6ac <memmove+0x28>
 692:	1602                	slli	a2,a2,0x20
 694:	9201                	srli	a2,a2,0x20
 696:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 69a:	872a                	mv	a4,a0
      *dst++ = *src++;
 69c:	0585                	addi	a1,a1,1
 69e:	0705                	addi	a4,a4,1
 6a0:	fff5c683          	lbu	a3,-1(a1)
 6a4:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 6a8:	fef71ae3          	bne	a4,a5,69c <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 6ac:	6422                	ld	s0,8(sp)
 6ae:	0141                	addi	sp,sp,16
 6b0:	8082                	ret
    dst += n;
 6b2:	00c50733          	add	a4,a0,a2
    src += n;
 6b6:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 6b8:	fec05ae3          	blez	a2,6ac <memmove+0x28>
 6bc:	fff6079b          	addiw	a5,a2,-1
 6c0:	1782                	slli	a5,a5,0x20
 6c2:	9381                	srli	a5,a5,0x20
 6c4:	fff7c793          	not	a5,a5
 6c8:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 6ca:	15fd                	addi	a1,a1,-1
 6cc:	177d                	addi	a4,a4,-1
 6ce:	0005c683          	lbu	a3,0(a1)
 6d2:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 6d6:	fee79ae3          	bne	a5,a4,6ca <memmove+0x46>
 6da:	bfc9                	j	6ac <memmove+0x28>

00000000000006dc <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 6dc:	1141                	addi	sp,sp,-16
 6de:	e422                	sd	s0,8(sp)
 6e0:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 6e2:	ca05                	beqz	a2,712 <memcmp+0x36>
 6e4:	fff6069b          	addiw	a3,a2,-1
 6e8:	1682                	slli	a3,a3,0x20
 6ea:	9281                	srli	a3,a3,0x20
 6ec:	0685                	addi	a3,a3,1
 6ee:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 6f0:	00054783          	lbu	a5,0(a0)
 6f4:	0005c703          	lbu	a4,0(a1)
 6f8:	00e79863          	bne	a5,a4,708 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 6fc:	0505                	addi	a0,a0,1
    p2++;
 6fe:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 700:	fed518e3          	bne	a0,a3,6f0 <memcmp+0x14>
  }
  return 0;
 704:	4501                	li	a0,0
 706:	a019                	j	70c <memcmp+0x30>
      return *p1 - *p2;
 708:	40e7853b          	subw	a0,a5,a4
}
 70c:	6422                	ld	s0,8(sp)
 70e:	0141                	addi	sp,sp,16
 710:	8082                	ret
  return 0;
 712:	4501                	li	a0,0
 714:	bfe5                	j	70c <memcmp+0x30>

0000000000000716 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 716:	1141                	addi	sp,sp,-16
 718:	e406                	sd	ra,8(sp)
 71a:	e022                	sd	s0,0(sp)
 71c:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 71e:	f67ff0ef          	jal	684 <memmove>
}
 722:	60a2                	ld	ra,8(sp)
 724:	6402                	ld	s0,0(sp)
 726:	0141                	addi	sp,sp,16
 728:	8082                	ret

000000000000072a <sbrk>:

char *
sbrk(int n)
{
 72a:	1141                	addi	sp,sp,-16
 72c:	e406                	sd	ra,8(sp)
 72e:	e022                	sd	s0,0(sp)
 730:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 732:	4585                	li	a1,1
 734:	0b2000ef          	jal	7e6 <sys_sbrk>
}
 738:	60a2                	ld	ra,8(sp)
 73a:	6402                	ld	s0,0(sp)
 73c:	0141                	addi	sp,sp,16
 73e:	8082                	ret

0000000000000740 <sbrklazy>:

char *
sbrklazy(int n)
{
 740:	1141                	addi	sp,sp,-16
 742:	e406                	sd	ra,8(sp)
 744:	e022                	sd	s0,0(sp)
 746:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 748:	4589                	li	a1,2
 74a:	09c000ef          	jal	7e6 <sys_sbrk>
}
 74e:	60a2                	ld	ra,8(sp)
 750:	6402                	ld	s0,0(sp)
 752:	0141                	addi	sp,sp,16
 754:	8082                	ret

0000000000000756 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 756:	4885                	li	a7,1
 ecall
 758:	00000073          	ecall
 ret
 75c:	8082                	ret

000000000000075e <exit>:
.global exit
exit:
 li a7, SYS_exit
 75e:	4889                	li	a7,2
 ecall
 760:	00000073          	ecall
 ret
 764:	8082                	ret

0000000000000766 <wait>:
.global wait
wait:
 li a7, SYS_wait
 766:	488d                	li	a7,3
 ecall
 768:	00000073          	ecall
 ret
 76c:	8082                	ret

000000000000076e <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 76e:	4891                	li	a7,4
 ecall
 770:	00000073          	ecall
 ret
 774:	8082                	ret

0000000000000776 <read>:
.global read
read:
 li a7, SYS_read
 776:	4895                	li	a7,5
 ecall
 778:	00000073          	ecall
 ret
 77c:	8082                	ret

000000000000077e <write>:
.global write
write:
 li a7, SYS_write
 77e:	48c1                	li	a7,16
 ecall
 780:	00000073          	ecall
 ret
 784:	8082                	ret

0000000000000786 <close>:
.global close
close:
 li a7, SYS_close
 786:	48d5                	li	a7,21
 ecall
 788:	00000073          	ecall
 ret
 78c:	8082                	ret

000000000000078e <kill>:
.global kill
kill:
 li a7, SYS_kill
 78e:	4899                	li	a7,6
 ecall
 790:	00000073          	ecall
 ret
 794:	8082                	ret

0000000000000796 <exec>:
.global exec
exec:
 li a7, SYS_exec
 796:	489d                	li	a7,7
 ecall
 798:	00000073          	ecall
 ret
 79c:	8082                	ret

000000000000079e <open>:
.global open
open:
 li a7, SYS_open
 79e:	48bd                	li	a7,15
 ecall
 7a0:	00000073          	ecall
 ret
 7a4:	8082                	ret

00000000000007a6 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 7a6:	48c5                	li	a7,17
 ecall
 7a8:	00000073          	ecall
 ret
 7ac:	8082                	ret

00000000000007ae <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 7ae:	48c9                	li	a7,18
 ecall
 7b0:	00000073          	ecall
 ret
 7b4:	8082                	ret

00000000000007b6 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 7b6:	48a1                	li	a7,8
 ecall
 7b8:	00000073          	ecall
 ret
 7bc:	8082                	ret

00000000000007be <link>:
.global link
link:
 li a7, SYS_link
 7be:	48cd                	li	a7,19
 ecall
 7c0:	00000073          	ecall
 ret
 7c4:	8082                	ret

00000000000007c6 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 7c6:	48d1                	li	a7,20
 ecall
 7c8:	00000073          	ecall
 ret
 7cc:	8082                	ret

00000000000007ce <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 7ce:	48a5                	li	a7,9
 ecall
 7d0:	00000073          	ecall
 ret
 7d4:	8082                	ret

00000000000007d6 <dup>:
.global dup
dup:
 li a7, SYS_dup
 7d6:	48a9                	li	a7,10
 ecall
 7d8:	00000073          	ecall
 ret
 7dc:	8082                	ret

00000000000007de <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 7de:	48ad                	li	a7,11
 ecall
 7e0:	00000073          	ecall
 ret
 7e4:	8082                	ret

00000000000007e6 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 7e6:	48b1                	li	a7,12
 ecall
 7e8:	00000073          	ecall
 ret
 7ec:	8082                	ret

00000000000007ee <pause>:
.global pause
pause:
 li a7, SYS_pause
 7ee:	48b5                	li	a7,13
 ecall
 7f0:	00000073          	ecall
 ret
 7f4:	8082                	ret

00000000000007f6 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 7f6:	48b9                	li	a7,14
 ecall
 7f8:	00000073          	ecall
 ret
 7fc:	8082                	ret

00000000000007fe <sync>:
.global sync
sync:
 li a7, SYS_sync
 7fe:	48d9                	li	a7,22
 ecall
 800:	00000073          	ecall
 ret
 804:	8082                	ret

0000000000000806 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 806:	48e5                	li	a7,25
 ecall
 808:	00000073          	ecall
 ret
 80c:	8082                	ret

000000000000080e <trace>:
.global trace
trace:
 li a7, SYS_trace
 80e:	48f1                	li	a7,28
 ecall
 810:	00000073          	ecall
 ret
 814:	8082                	ret

0000000000000816 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 816:	48e9                	li	a7,26
 ecall
 818:	00000073          	ecall
 ret
 81c:	8082                	ret

000000000000081e <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 81e:	48ed                	li	a7,27
 ecall
 820:	00000073          	ecall
 ret
 824:	8082                	ret

0000000000000826 <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 826:	48dd                	li	a7,23
 ecall
 828:	00000073          	ecall
 ret
 82c:	8082                	ret

000000000000082e <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 82e:	48e1                	li	a7,24
 ecall
 830:	00000073          	ecall
 ret
 834:	8082                	ret

0000000000000836 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 836:	1101                	addi	sp,sp,-32
 838:	ec06                	sd	ra,24(sp)
 83a:	e822                	sd	s0,16(sp)
 83c:	1000                	addi	s0,sp,32
 83e:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 842:	4605                	li	a2,1
 844:	fef40593          	addi	a1,s0,-17
 848:	f37ff0ef          	jal	77e <write>
}
 84c:	60e2                	ld	ra,24(sp)
 84e:	6442                	ld	s0,16(sp)
 850:	6105                	addi	sp,sp,32
 852:	8082                	ret

0000000000000854 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 854:	715d                	addi	sp,sp,-80
 856:	e486                	sd	ra,72(sp)
 858:	e0a2                	sd	s0,64(sp)
 85a:	f84a                	sd	s2,48(sp)
 85c:	0880                	addi	s0,sp,80
 85e:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 860:	c299                	beqz	a3,866 <printint+0x12>
 862:	0805c363          	bltz	a1,8e8 <printint+0x94>
  neg = 0;
 866:	4881                	li	a7,0
 868:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 86c:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 86e:	00000517          	auipc	a0,0x0
 872:	55250513          	addi	a0,a0,1362 # dc0 <digits>
 876:	883e                	mv	a6,a5
 878:	2785                	addiw	a5,a5,1
 87a:	02c5f733          	remu	a4,a1,a2
 87e:	972a                	add	a4,a4,a0
 880:	00074703          	lbu	a4,0(a4)
 884:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 888:	872e                	mv	a4,a1
 88a:	02c5d5b3          	divu	a1,a1,a2
 88e:	0685                	addi	a3,a3,1
 890:	fec773e3          	bgeu	a4,a2,876 <printint+0x22>
  if (neg)
 894:	00088b63          	beqz	a7,8aa <printint+0x56>
    buf[i++] = '-';
 898:	fd078793          	addi	a5,a5,-48
 89c:	97a2                	add	a5,a5,s0
 89e:	02d00713          	li	a4,45
 8a2:	fee78423          	sb	a4,-24(a5)
 8a6:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 8aa:	02f05a63          	blez	a5,8de <printint+0x8a>
 8ae:	fc26                	sd	s1,56(sp)
 8b0:	f44e                	sd	s3,40(sp)
 8b2:	fb840713          	addi	a4,s0,-72
 8b6:	00f704b3          	add	s1,a4,a5
 8ba:	fff70993          	addi	s3,a4,-1
 8be:	99be                	add	s3,s3,a5
 8c0:	37fd                	addiw	a5,a5,-1
 8c2:	1782                	slli	a5,a5,0x20
 8c4:	9381                	srli	a5,a5,0x20
 8c6:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 8ca:	fff4c583          	lbu	a1,-1(s1)
 8ce:	854a                	mv	a0,s2
 8d0:	f67ff0ef          	jal	836 <putc>
  while (--i >= 0)
 8d4:	14fd                	addi	s1,s1,-1
 8d6:	ff349ae3          	bne	s1,s3,8ca <printint+0x76>
 8da:	74e2                	ld	s1,56(sp)
 8dc:	79a2                	ld	s3,40(sp)
}
 8de:	60a6                	ld	ra,72(sp)
 8e0:	6406                	ld	s0,64(sp)
 8e2:	7942                	ld	s2,48(sp)
 8e4:	6161                	addi	sp,sp,80
 8e6:	8082                	ret
    x = -xx;
 8e8:	40b005b3          	neg	a1,a1
    neg = 1;
 8ec:	4885                	li	a7,1
    x = -xx;
 8ee:	bfad                	j	868 <printint+0x14>

00000000000008f0 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 8f0:	711d                	addi	sp,sp,-96
 8f2:	ec86                	sd	ra,88(sp)
 8f4:	e8a2                	sd	s0,80(sp)
 8f6:	e0ca                	sd	s2,64(sp)
 8f8:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 8fa:	0005c903          	lbu	s2,0(a1)
 8fe:	28090663          	beqz	s2,b8a <vprintf+0x29a>
 902:	e4a6                	sd	s1,72(sp)
 904:	fc4e                	sd	s3,56(sp)
 906:	f852                	sd	s4,48(sp)
 908:	f456                	sd	s5,40(sp)
 90a:	f05a                	sd	s6,32(sp)
 90c:	ec5e                	sd	s7,24(sp)
 90e:	e862                	sd	s8,16(sp)
 910:	e466                	sd	s9,8(sp)
 912:	8b2a                	mv	s6,a0
 914:	8a2e                	mv	s4,a1
 916:	8bb2                	mv	s7,a2
  state = 0;
 918:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 91a:	4481                	li	s1,0
 91c:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 91e:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 922:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 926:	06c00c93          	li	s9,108
 92a:	a005                	j	94a <vprintf+0x5a>
        putc(fd, c0);
 92c:	85ca                	mv	a1,s2
 92e:	855a                	mv	a0,s6
 930:	f07ff0ef          	jal	836 <putc>
 934:	a019                	j	93a <vprintf+0x4a>
    } else if (state == '%') {
 936:	03598263          	beq	s3,s5,95a <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 93a:	2485                	addiw	s1,s1,1
 93c:	8726                	mv	a4,s1
 93e:	009a07b3          	add	a5,s4,s1
 942:	0007c903          	lbu	s2,0(a5)
 946:	22090a63          	beqz	s2,b7a <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 94a:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 94e:	fe0994e3          	bnez	s3,936 <vprintf+0x46>
      if (c0 == '%') {
 952:	fd579de3          	bne	a5,s5,92c <vprintf+0x3c>
        state = '%';
 956:	89be                	mv	s3,a5
 958:	b7cd                	j	93a <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 95a:	00ea06b3          	add	a3,s4,a4
 95e:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 962:	8636                	mv	a2,a3
      if (c1)
 964:	c681                	beqz	a3,96c <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 966:	9752                	add	a4,a4,s4
 968:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 96c:	05878363          	beq	a5,s8,9b2 <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 970:	05978d63          	beq	a5,s9,9ca <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 974:	07500713          	li	a4,117
 978:	0ee78763          	beq	a5,a4,a66 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 97c:	07800713          	li	a4,120
 980:	12e78963          	beq	a5,a4,ab2 <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 984:	07000713          	li	a4,112
 988:	14e78e63          	beq	a5,a4,ae4 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 98c:	06300713          	li	a4,99
 990:	18e78e63          	beq	a5,a4,b2c <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 994:	07300713          	li	a4,115
 998:	1ae78463          	beq	a5,a4,b40 <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 99c:	02500713          	li	a4,37
 9a0:	04e79563          	bne	a5,a4,9ea <vprintf+0xfa>
        putc(fd, '%');
 9a4:	02500593          	li	a1,37
 9a8:	855a                	mv	a0,s6
 9aa:	e8dff0ef          	jal	836 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 9ae:	4981                	li	s3,0
 9b0:	b769                	j	93a <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 9b2:	008b8913          	addi	s2,s7,8
 9b6:	4685                	li	a3,1
 9b8:	4629                	li	a2,10
 9ba:	000ba583          	lw	a1,0(s7)
 9be:	855a                	mv	a0,s6
 9c0:	e95ff0ef          	jal	854 <printint>
 9c4:	8bca                	mv	s7,s2
      state = 0;
 9c6:	4981                	li	s3,0
 9c8:	bf8d                	j	93a <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 9ca:	06400793          	li	a5,100
 9ce:	02f68963          	beq	a3,a5,a00 <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 9d2:	06c00793          	li	a5,108
 9d6:	04f68263          	beq	a3,a5,a1a <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 9da:	07500793          	li	a5,117
 9de:	0af68063          	beq	a3,a5,a7e <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 9e2:	07800793          	li	a5,120
 9e6:	0ef68263          	beq	a3,a5,aca <vprintf+0x1da>
        putc(fd, '%');
 9ea:	02500593          	li	a1,37
 9ee:	855a                	mv	a0,s6
 9f0:	e47ff0ef          	jal	836 <putc>
        putc(fd, c0);
 9f4:	85ca                	mv	a1,s2
 9f6:	855a                	mv	a0,s6
 9f8:	e3fff0ef          	jal	836 <putc>
      state = 0;
 9fc:	4981                	li	s3,0
 9fe:	bf35                	j	93a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 a00:	008b8913          	addi	s2,s7,8
 a04:	4685                	li	a3,1
 a06:	4629                	li	a2,10
 a08:	000bb583          	ld	a1,0(s7)
 a0c:	855a                	mv	a0,s6
 a0e:	e47ff0ef          	jal	854 <printint>
        i += 1;
 a12:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 a14:	8bca                	mv	s7,s2
      state = 0;
 a16:	4981                	li	s3,0
        i += 1;
 a18:	b70d                	j	93a <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 a1a:	06400793          	li	a5,100
 a1e:	02f60763          	beq	a2,a5,a4c <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 a22:	07500793          	li	a5,117
 a26:	06f60963          	beq	a2,a5,a98 <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 a2a:	07800793          	li	a5,120
 a2e:	faf61ee3          	bne	a2,a5,9ea <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 a32:	008b8913          	addi	s2,s7,8
 a36:	4681                	li	a3,0
 a38:	4641                	li	a2,16
 a3a:	000bb583          	ld	a1,0(s7)
 a3e:	855a                	mv	a0,s6
 a40:	e15ff0ef          	jal	854 <printint>
        i += 2;
 a44:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 a46:	8bca                	mv	s7,s2
      state = 0;
 a48:	4981                	li	s3,0
        i += 2;
 a4a:	bdc5                	j	93a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 a4c:	008b8913          	addi	s2,s7,8
 a50:	4685                	li	a3,1
 a52:	4629                	li	a2,10
 a54:	000bb583          	ld	a1,0(s7)
 a58:	855a                	mv	a0,s6
 a5a:	dfbff0ef          	jal	854 <printint>
        i += 2;
 a5e:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 a60:	8bca                	mv	s7,s2
      state = 0;
 a62:	4981                	li	s3,0
        i += 2;
 a64:	bdd9                	j	93a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 a66:	008b8913          	addi	s2,s7,8
 a6a:	4681                	li	a3,0
 a6c:	4629                	li	a2,10
 a6e:	000be583          	lwu	a1,0(s7)
 a72:	855a                	mv	a0,s6
 a74:	de1ff0ef          	jal	854 <printint>
 a78:	8bca                	mv	s7,s2
      state = 0;
 a7a:	4981                	li	s3,0
 a7c:	bd7d                	j	93a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 a7e:	008b8913          	addi	s2,s7,8
 a82:	4681                	li	a3,0
 a84:	4629                	li	a2,10
 a86:	000bb583          	ld	a1,0(s7)
 a8a:	855a                	mv	a0,s6
 a8c:	dc9ff0ef          	jal	854 <printint>
        i += 1;
 a90:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 a92:	8bca                	mv	s7,s2
      state = 0;
 a94:	4981                	li	s3,0
        i += 1;
 a96:	b555                	j	93a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 a98:	008b8913          	addi	s2,s7,8
 a9c:	4681                	li	a3,0
 a9e:	4629                	li	a2,10
 aa0:	000bb583          	ld	a1,0(s7)
 aa4:	855a                	mv	a0,s6
 aa6:	dafff0ef          	jal	854 <printint>
        i += 2;
 aaa:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 aac:	8bca                	mv	s7,s2
      state = 0;
 aae:	4981                	li	s3,0
        i += 2;
 ab0:	b569                	j	93a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 ab2:	008b8913          	addi	s2,s7,8
 ab6:	4681                	li	a3,0
 ab8:	4641                	li	a2,16
 aba:	000be583          	lwu	a1,0(s7)
 abe:	855a                	mv	a0,s6
 ac0:	d95ff0ef          	jal	854 <printint>
 ac4:	8bca                	mv	s7,s2
      state = 0;
 ac6:	4981                	li	s3,0
 ac8:	bd8d                	j	93a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 aca:	008b8913          	addi	s2,s7,8
 ace:	4681                	li	a3,0
 ad0:	4641                	li	a2,16
 ad2:	000bb583          	ld	a1,0(s7)
 ad6:	855a                	mv	a0,s6
 ad8:	d7dff0ef          	jal	854 <printint>
        i += 1;
 adc:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 ade:	8bca                	mv	s7,s2
      state = 0;
 ae0:	4981                	li	s3,0
        i += 1;
 ae2:	bda1                	j	93a <vprintf+0x4a>
 ae4:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 ae6:	008b8d13          	addi	s10,s7,8
 aea:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 aee:	03000593          	li	a1,48
 af2:	855a                	mv	a0,s6
 af4:	d43ff0ef          	jal	836 <putc>
  putc(fd, 'x');
 af8:	07800593          	li	a1,120
 afc:	855a                	mv	a0,s6
 afe:	d39ff0ef          	jal	836 <putc>
 b02:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 b04:	00000b97          	auipc	s7,0x0
 b08:	2bcb8b93          	addi	s7,s7,700 # dc0 <digits>
 b0c:	03c9d793          	srli	a5,s3,0x3c
 b10:	97de                	add	a5,a5,s7
 b12:	0007c583          	lbu	a1,0(a5)
 b16:	855a                	mv	a0,s6
 b18:	d1fff0ef          	jal	836 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 b1c:	0992                	slli	s3,s3,0x4
 b1e:	397d                	addiw	s2,s2,-1
 b20:	fe0916e3          	bnez	s2,b0c <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 b24:	8bea                	mv	s7,s10
      state = 0;
 b26:	4981                	li	s3,0
 b28:	6d02                	ld	s10,0(sp)
 b2a:	bd01                	j	93a <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 b2c:	008b8913          	addi	s2,s7,8
 b30:	000bc583          	lbu	a1,0(s7)
 b34:	855a                	mv	a0,s6
 b36:	d01ff0ef          	jal	836 <putc>
 b3a:	8bca                	mv	s7,s2
      state = 0;
 b3c:	4981                	li	s3,0
 b3e:	bbf5                	j	93a <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 b40:	008b8993          	addi	s3,s7,8
 b44:	000bb903          	ld	s2,0(s7)
 b48:	00090f63          	beqz	s2,b66 <vprintf+0x276>
        for (; *s; s++)
 b4c:	00094583          	lbu	a1,0(s2)
 b50:	c195                	beqz	a1,b74 <vprintf+0x284>
          putc(fd, *s);
 b52:	855a                	mv	a0,s6
 b54:	ce3ff0ef          	jal	836 <putc>
        for (; *s; s++)
 b58:	0905                	addi	s2,s2,1
 b5a:	00094583          	lbu	a1,0(s2)
 b5e:	f9f5                	bnez	a1,b52 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 b60:	8bce                	mv	s7,s3
      state = 0;
 b62:	4981                	li	s3,0
 b64:	bbd9                	j	93a <vprintf+0x4a>
          s = "(null)";
 b66:	00000917          	auipc	s2,0x0
 b6a:	25290913          	addi	s2,s2,594 # db8 <malloc+0x146>
        for (; *s; s++)
 b6e:	02800593          	li	a1,40
 b72:	b7c5                	j	b52 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 b74:	8bce                	mv	s7,s3
      state = 0;
 b76:	4981                	li	s3,0
 b78:	b3c9                	j	93a <vprintf+0x4a>
 b7a:	64a6                	ld	s1,72(sp)
 b7c:	79e2                	ld	s3,56(sp)
 b7e:	7a42                	ld	s4,48(sp)
 b80:	7aa2                	ld	s5,40(sp)
 b82:	7b02                	ld	s6,32(sp)
 b84:	6be2                	ld	s7,24(sp)
 b86:	6c42                	ld	s8,16(sp)
 b88:	6ca2                	ld	s9,8(sp)
    }
  }
}
 b8a:	60e6                	ld	ra,88(sp)
 b8c:	6446                	ld	s0,80(sp)
 b8e:	6906                	ld	s2,64(sp)
 b90:	6125                	addi	sp,sp,96
 b92:	8082                	ret

0000000000000b94 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 b94:	715d                	addi	sp,sp,-80
 b96:	ec06                	sd	ra,24(sp)
 b98:	e822                	sd	s0,16(sp)
 b9a:	1000                	addi	s0,sp,32
 b9c:	e010                	sd	a2,0(s0)
 b9e:	e414                	sd	a3,8(s0)
 ba0:	e818                	sd	a4,16(s0)
 ba2:	ec1c                	sd	a5,24(s0)
 ba4:	03043023          	sd	a6,32(s0)
 ba8:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 bac:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 bb0:	8622                	mv	a2,s0
 bb2:	d3fff0ef          	jal	8f0 <vprintf>
}
 bb6:	60e2                	ld	ra,24(sp)
 bb8:	6442                	ld	s0,16(sp)
 bba:	6161                	addi	sp,sp,80
 bbc:	8082                	ret

0000000000000bbe <printf>:

void
printf(const char *fmt, ...)
{
 bbe:	711d                	addi	sp,sp,-96
 bc0:	ec06                	sd	ra,24(sp)
 bc2:	e822                	sd	s0,16(sp)
 bc4:	1000                	addi	s0,sp,32
 bc6:	e40c                	sd	a1,8(s0)
 bc8:	e810                	sd	a2,16(s0)
 bca:	ec14                	sd	a3,24(s0)
 bcc:	f018                	sd	a4,32(s0)
 bce:	f41c                	sd	a5,40(s0)
 bd0:	03043823          	sd	a6,48(s0)
 bd4:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 bd8:	00840613          	addi	a2,s0,8
 bdc:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 be0:	85aa                	mv	a1,a0
 be2:	4505                	li	a0,1
 be4:	d0dff0ef          	jal	8f0 <vprintf>
}
 be8:	60e2                	ld	ra,24(sp)
 bea:	6442                	ld	s0,16(sp)
 bec:	6125                	addi	sp,sp,96
 bee:	8082                	ret

0000000000000bf0 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 bf0:	1141                	addi	sp,sp,-16
 bf2:	e422                	sd	s0,8(sp)
 bf4:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 bf6:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 bfa:	00001797          	auipc	a5,0x1
 bfe:	40e7b783          	ld	a5,1038(a5) # 2008 <freep>
 c02:	a02d                	j	c2c <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 c04:	4618                	lw	a4,8(a2)
 c06:	9f2d                	addw	a4,a4,a1
 c08:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 c0c:	6398                	ld	a4,0(a5)
 c0e:	6310                	ld	a2,0(a4)
 c10:	a83d                	j	c4e <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 c12:	ff852703          	lw	a4,-8(a0)
 c16:	9f31                	addw	a4,a4,a2
 c18:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 c1a:	ff053683          	ld	a3,-16(a0)
 c1e:	a091                	j	c62 <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 c20:	6398                	ld	a4,0(a5)
 c22:	00e7e463          	bltu	a5,a4,c2a <free+0x3a>
 c26:	00e6ea63          	bltu	a3,a4,c3a <free+0x4a>
{
 c2a:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 c2c:	fed7fae3          	bgeu	a5,a3,c20 <free+0x30>
 c30:	6398                	ld	a4,0(a5)
 c32:	00e6e463          	bltu	a3,a4,c3a <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 c36:	fee7eae3          	bltu	a5,a4,c2a <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 c3a:	ff852583          	lw	a1,-8(a0)
 c3e:	6390                	ld	a2,0(a5)
 c40:	02059813          	slli	a6,a1,0x20
 c44:	01c85713          	srli	a4,a6,0x1c
 c48:	9736                	add	a4,a4,a3
 c4a:	fae60de3          	beq	a2,a4,c04 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 c4e:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 c52:	4790                	lw	a2,8(a5)
 c54:	02061593          	slli	a1,a2,0x20
 c58:	01c5d713          	srli	a4,a1,0x1c
 c5c:	973e                	add	a4,a4,a5
 c5e:	fae68ae3          	beq	a3,a4,c12 <free+0x22>
    p->s.ptr = bp->s.ptr;
 c62:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 c64:	00001717          	auipc	a4,0x1
 c68:	3af73223          	sd	a5,932(a4) # 2008 <freep>
}
 c6c:	6422                	ld	s0,8(sp)
 c6e:	0141                	addi	sp,sp,16
 c70:	8082                	ret

0000000000000c72 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 c72:	7139                	addi	sp,sp,-64
 c74:	fc06                	sd	ra,56(sp)
 c76:	f822                	sd	s0,48(sp)
 c78:	f426                	sd	s1,40(sp)
 c7a:	ec4e                	sd	s3,24(sp)
 c7c:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 c7e:	02051493          	slli	s1,a0,0x20
 c82:	9081                	srli	s1,s1,0x20
 c84:	04bd                	addi	s1,s1,15
 c86:	8091                	srli	s1,s1,0x4
 c88:	0014899b          	addiw	s3,s1,1
 c8c:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 c8e:	00001517          	auipc	a0,0x1
 c92:	37a53503          	ld	a0,890(a0) # 2008 <freep>
 c96:	c915                	beqz	a0,cca <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 c98:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 c9a:	4798                	lw	a4,8(a5)
 c9c:	08977a63          	bgeu	a4,s1,d30 <malloc+0xbe>
 ca0:	f04a                	sd	s2,32(sp)
 ca2:	e852                	sd	s4,16(sp)
 ca4:	e456                	sd	s5,8(sp)
 ca6:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 ca8:	8a4e                	mv	s4,s3
 caa:	0009871b          	sext.w	a4,s3
 cae:	6685                	lui	a3,0x1
 cb0:	00d77363          	bgeu	a4,a3,cb6 <malloc+0x44>
 cb4:	6a05                	lui	s4,0x1
 cb6:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 cba:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 cbe:	00001917          	auipc	s2,0x1
 cc2:	34a90913          	addi	s2,s2,842 # 2008 <freep>
  if (p == SBRK_ERROR)
 cc6:	5afd                	li	s5,-1
 cc8:	a081                	j	d08 <malloc+0x96>
 cca:	f04a                	sd	s2,32(sp)
 ccc:	e852                	sd	s4,16(sp)
 cce:	e456                	sd	s5,8(sp)
 cd0:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 cd2:	00012797          	auipc	a5,0x12
 cd6:	97e78793          	addi	a5,a5,-1666 # 12650 <base>
 cda:	00001717          	auipc	a4,0x1
 cde:	32f73723          	sd	a5,814(a4) # 2008 <freep>
 ce2:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 ce4:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 ce8:	b7c1                	j	ca8 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 cea:	6398                	ld	a4,0(a5)
 cec:	e118                	sd	a4,0(a0)
 cee:	a8a9                	j	d48 <malloc+0xd6>
  hp->s.size = nu;
 cf0:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 cf4:	0541                	addi	a0,a0,16
 cf6:	efbff0ef          	jal	bf0 <free>
  return freep;
 cfa:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 cfe:	c12d                	beqz	a0,d60 <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 d00:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 d02:	4798                	lw	a4,8(a5)
 d04:	02977263          	bgeu	a4,s1,d28 <malloc+0xb6>
    if (p == freep)
 d08:	00093703          	ld	a4,0(s2)
 d0c:	853e                	mv	a0,a5
 d0e:	fef719e3          	bne	a4,a5,d00 <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 d12:	8552                	mv	a0,s4
 d14:	a17ff0ef          	jal	72a <sbrk>
  if (p == SBRK_ERROR)
 d18:	fd551ce3          	bne	a0,s5,cf0 <malloc+0x7e>
        return 0;
 d1c:	4501                	li	a0,0
 d1e:	7902                	ld	s2,32(sp)
 d20:	6a42                	ld	s4,16(sp)
 d22:	6aa2                	ld	s5,8(sp)
 d24:	6b02                	ld	s6,0(sp)
 d26:	a03d                	j	d54 <malloc+0xe2>
 d28:	7902                	ld	s2,32(sp)
 d2a:	6a42                	ld	s4,16(sp)
 d2c:	6aa2                	ld	s5,8(sp)
 d2e:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 d30:	fae48de3          	beq	s1,a4,cea <malloc+0x78>
        p->s.size -= nunits;
 d34:	4137073b          	subw	a4,a4,s3
 d38:	c798                	sw	a4,8(a5)
        p += p->s.size;
 d3a:	02071693          	slli	a3,a4,0x20
 d3e:	01c6d713          	srli	a4,a3,0x1c
 d42:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 d44:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 d48:	00001717          	auipc	a4,0x1
 d4c:	2ca73023          	sd	a0,704(a4) # 2008 <freep>
      return (void *)(p + 1);
 d50:	01078513          	addi	a0,a5,16
  }
}
 d54:	70e2                	ld	ra,56(sp)
 d56:	7442                	ld	s0,48(sp)
 d58:	74a2                	ld	s1,40(sp)
 d5a:	69e2                	ld	s3,24(sp)
 d5c:	6121                	addi	sp,sp,64
 d5e:	8082                	ret
 d60:	7902                	ld	s2,32(sp)
 d62:	6a42                	ld	s4,16(sp)
 d64:	6aa2                	ld	s5,8(sp)
 d66:	6b02                	ld	s6,0(sp)
 d68:	b7f5                	j	d54 <malloc+0xe2>
