
user/_ps:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:
  [3] "runnable",
  [4] "running",
  [5] "zombie"
};

int main(int argc, char *argv[]) {
   0:	81010113          	addi	sp,sp,-2032
   4:	7e113423          	sd	ra,2024(sp)
   8:	7e813023          	sd	s0,2016(sp)
   c:	7c913c23          	sd	s1,2008(sp)
  10:	7d213823          	sd	s2,2000(sp)
  14:	7d313423          	sd	s3,1992(sp)
  18:	7d413023          	sd	s4,1984(sp)
  1c:	7f010413          	addi	s0,sp,2032
  20:	dc010113          	addi	sp,sp,-576
    struct uproc buf[64];
    int count = getprocs(buf, 64);
  24:	757d                	lui	a0,0xfffff
  26:	04000593          	li	a1,64
  2a:	5d050793          	addi	a5,a0,1488 # fffffffffffff5d0 <base+0xfffffffffffed150>
  2e:	00878533          	add	a0,a5,s0
  32:	740000ef          	jal	772 <getprocs>
    if(count < 0) {
  36:	06054363          	bltz	a0,9c <main+0x9c>
  3a:	892a                	mv	s2,a0
        fprintf(2, "ps: failed to fetch process states\n");
        exit(1);
    }

    // Print header using explicit single-tab layouts matching specs
    printf("PID\tPPID\tSTATE\tSIZE\tNAME\n");
  3c:	00001517          	auipc	a0,0x1
  40:	cac50513          	addi	a0,a0,-852 # ce8 <malloc+0x122>
  44:	2cf000ef          	jal	b12 <printf>
    for(int i = 0; i < count; i++) {
  48:	05205763          	blez	s2,96 <main+0x96>
  4c:	74fd                	lui	s1,0xfffff
  4e:	5e848793          	addi	a5,s1,1512 # fffffffffffff5e8 <base+0xfffffffffffed168>
  52:	008784b3          	add	s1,a5,s0
  56:	02800793          	li	a5,40
  5a:	02f90933          	mul	s2,s2,a5
  5e:	9926                	add	s2,s2,s1
        printf("%d\t%d\t%s\t%lu\t%s\n", 
  60:	00002a17          	auipc	s4,0x2
  64:	fa0a0a13          	addi	s4,s4,-96 # 2000 <states>
  68:	00001997          	auipc	s3,0x1
  6c:	ca098993          	addi	s3,s3,-864 # d08 <malloc+0x142>
  70:	ff04a683          	lw	a3,-16(s1)
  74:	068e                	slli	a3,a3,0x3
  76:	96d2                	add	a3,a3,s4
  78:	87a6                	mv	a5,s1
  7a:	ff84b703          	ld	a4,-8(s1)
  7e:	6294                	ld	a3,0(a3)
  80:	fec4a603          	lw	a2,-20(s1)
  84:	fe84a583          	lw	a1,-24(s1)
  88:	854e                	mv	a0,s3
  8a:	289000ef          	jal	b12 <printf>
    for(int i = 0; i < count; i++) {
  8e:	02848493          	addi	s1,s1,40
  92:	fd249fe3          	bne	s1,s2,70 <main+0x70>
               buf[i].ppid, 
               states[buf[i].state], 
               buf[i].sz, 
               buf[i].name);
    }
    exit(0);
  96:	4501                	li	a0,0
  98:	61a000ef          	jal	6b2 <exit>
        fprintf(2, "ps: failed to fetch process states\n");
  9c:	00001597          	auipc	a1,0x1
  a0:	c2458593          	addi	a1,a1,-988 # cc0 <malloc+0xfa>
  a4:	4509                	li	a0,2
  a6:	243000ef          	jal	ae8 <fprintf>
        exit(1);
  aa:	4505                	li	a0,1
  ac:	606000ef          	jal	6b2 <exit>

00000000000000b0 <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
  b0:	1141                	addi	sp,sp,-16
  b2:	e422                	sd	s0,8(sp)
  b4:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
  b6:	00004797          	auipc	a5,0x4
  ba:	0007a923          	sw	zero,18(a5) # 40c8 <threads+0x2088>
  be:	00006797          	auipc	a5,0x6
  c2:	0807a923          	sw	zero,146(a5) # 6150 <threads+0x4110>
  c6:	00008797          	auipc	a5,0x8
  ca:	1007a923          	sw	zero,274(a5) # 81d8 <threads+0x6198>
  ce:	0000a797          	auipc	a5,0xa
  d2:	1807a923          	sw	zero,402(a5) # a260 <threads+0x8220>
  d6:	0000c797          	auipc	a5,0xc
  da:	2007a923          	sw	zero,530(a5) # c2e8 <threads+0xa2a8>
  de:	0000e797          	auipc	a5,0xe
  e2:	2807a923          	sw	zero,658(a5) # e370 <threads+0xc330>
  e6:	00010797          	auipc	a5,0x10
  ea:	3007a923          	sw	zero,786(a5) # 103f8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
  ee:	4785                	li	a5,1
  f0:	00002717          	auipc	a4,0x2
  f4:	f4f72823          	sw	a5,-176(a4) # 2040 <threads>
  current_tid = 0;
  f8:	00002797          	auipc	a5,0x2
  fc:	f207ac23          	sw	zero,-200(a5) # 2030 <current_tid>
}
 100:	6422                	ld	s0,8(sp)
 102:	0141                	addi	sp,sp,16
 104:	8082                	ret

0000000000000106 <thread_self>:

int
thread_self(void)
{
 106:	1141                	addi	sp,sp,-16
 108:	e422                	sd	s0,8(sp)
 10a:	0800                	addi	s0,sp,16
  return current_tid;
}
 10c:	00002517          	auipc	a0,0x2
 110:	f2452503          	lw	a0,-220(a0) # 2030 <current_tid>
 114:	6422                	ld	s0,8(sp)
 116:	0141                	addi	sp,sp,16
 118:	8082                	ret

000000000000011a <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
 11a:	7139                	addi	sp,sp,-64
 11c:	fc06                	sd	ra,56(sp)
 11e:	f822                	sd	s0,48(sp)
 120:	f426                	sd	s1,40(sp)
 122:	f04a                	sd	s2,32(sp)
 124:	ec4e                	sd	s3,24(sp)
 126:	e852                	sd	s4,16(sp)
 128:	e456                	sd	s5,8(sp)
 12a:	e05a                	sd	s6,0(sp)
 12c:	0080                	addi	s0,sp,64
 12e:	8aaa                	mv	s5,a0
 130:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
 132:	00004797          	auipc	a5,0x4
 136:	f9678793          	addi	a5,a5,-106 # 40c8 <threads+0x2088>
 13a:	4485                	li	s1,1
 13c:	6689                	lui	a3,0x2
 13e:	08868693          	addi	a3,a3,136 # 2088 <threads+0x48>
 142:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
 144:	4398                	lw	a4,0(a5)
 146:	c719                	beqz	a4,154 <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
 148:	2485                	addiw	s1,s1,1
 14a:	97b6                	add	a5,a5,a3
 14c:	fec49ce3          	bne	s1,a2,144 <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 150:	54fd                	li	s1,-1
 152:	a0b9                	j	1a0 <thread_create+0x86>
  if (tid < 0) {
 154:	0604c163          	bltz	s1,1b6 <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 158:	6989                	lui	s3,0x2
 15a:	08898993          	addi	s3,s3,136 # 2088 <threads+0x48>
 15e:	03348933          	mul	s2,s1,s3
 162:	00890513          	addi	a0,s2,8
 166:	00002a17          	auipc	s4,0x2
 16a:	edaa0a13          	addi	s4,s4,-294 # 2040 <threads>
 16e:	07000613          	li	a2,112
 172:	4581                	li	a1,0
 174:	9552                	add	a0,a0,s4
 176:	32a000ef          	jal	4a0 <memset>
  t->fn = fn;
 17a:	012a07b3          	add	a5,s4,s2
 17e:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 182:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 186:	994e                	add	s2,s2,s3
 188:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 18a:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 18e:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 192:	00000717          	auipc	a4,0x0
 196:	12070713          	addi	a4,a4,288 # 2b2 <thread_entry>
 19a:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 19c:	4709                	li	a4,2
 19e:	c398                	sw	a4,0(a5)

  return tid;
}
 1a0:	8526                	mv	a0,s1
 1a2:	70e2                	ld	ra,56(sp)
 1a4:	7442                	ld	s0,48(sp)
 1a6:	74a2                	ld	s1,40(sp)
 1a8:	7902                	ld	s2,32(sp)
 1aa:	69e2                	ld	s3,24(sp)
 1ac:	6a42                	ld	s4,16(sp)
 1ae:	6aa2                	ld	s5,8(sp)
 1b0:	6b02                	ld	s6,0(sp)
 1b2:	6121                	addi	sp,sp,64
 1b4:	8082                	ret
    return -1;
 1b6:	54fd                	li	s1,-1
 1b8:	b7e5                	j	1a0 <thread_create+0x86>

00000000000001ba <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 1ba:	00002817          	auipc	a6,0x2
 1be:	e7682803          	lw	a6,-394(a6) # 2030 <current_tid>
 1c2:	0018071b          	addiw	a4,a6,1
 1c6:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 1ca:	00002897          	auipc	a7,0x2
 1ce:	e7688893          	addi	a7,a7,-394 # 2040 <threads>
 1d2:	6609                	lui	a2,0x2
 1d4:	08860613          	addi	a2,a2,136 # 2088 <threads+0x48>
 1d8:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 1da:	41f7569b          	sraiw	a3,a4,0x1f
 1de:	01d6d69b          	srliw	a3,a3,0x1d
 1e2:	00e687bb          	addw	a5,a3,a4
 1e6:	8b9d                	andi	a5,a5,7
 1e8:	9f95                	subw	a5,a5,a3
 1ea:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 1ee:	02c586b3          	mul	a3,a1,a2
 1f2:	96c6                	add	a3,a3,a7
 1f4:	4294                	lw	a3,0(a3)
 1f6:	00a68663          	beq	a3,a0,202 <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 1fa:	2705                	addiw	a4,a4,1
 1fc:	fc671fe3          	bne	a4,t1,1da <thread_yield+0x20>
 200:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 202:	0605ce63          	bltz	a1,27e <thread_yield+0xc4>
{
 206:	1141                	addi	sp,sp,-16
 208:	e406                	sd	ra,8(sp)
 20a:	e022                	sd	s0,0(sp)
 20c:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 20e:	6709                	lui	a4,0x2
 210:	08870713          	addi	a4,a4,136 # 2088 <threads+0x48>
 214:	02e80733          	mul	a4,a6,a4
 218:	00002697          	auipc	a3,0x2
 21c:	e2868693          	addi	a3,a3,-472 # 2040 <threads>
 220:	9736                	add	a4,a4,a3
 222:	4314                	lw	a3,0(a4)
 224:	4705                	li	a4,1
 226:	02e68f63          	beq	a3,a4,264 <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 22a:	00002517          	auipc	a0,0x2
 22e:	e1650513          	addi	a0,a0,-490 # 2040 <threads>
 232:	6709                	lui	a4,0x2
 234:	08870713          	addi	a4,a4,136 # 2088 <threads+0x48>
 238:	02e585b3          	mul	a1,a1,a4
 23c:	00b506b3          	add	a3,a0,a1
 240:	4605                	li	a2,1
 242:	c290                	sw	a2,0(a3)
  current_tid = next;
 244:	00002697          	auipc	a3,0x2
 248:	def6a623          	sw	a5,-532(a3) # 2030 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 24c:	05a1                	addi	a1,a1,8
 24e:	02e80833          	mul	a6,a6,a4
 252:	0821                	addi	a6,a6,8
 254:	95aa                	add	a1,a1,a0
 256:	9542                	add	a0,a0,a6
 258:	15c000ef          	jal	3b4 <thread_switch>
}
 25c:	60a2                	ld	ra,8(sp)
 25e:	6402                	ld	s0,0(sp)
 260:	0141                	addi	sp,sp,16
 262:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 264:	6709                	lui	a4,0x2
 266:	08870713          	addi	a4,a4,136 # 2088 <threads+0x48>
 26a:	02e80733          	mul	a4,a6,a4
 26e:	00002697          	auipc	a3,0x2
 272:	dd268693          	addi	a3,a3,-558 # 2040 <threads>
 276:	9736                	add	a4,a4,a3
 278:	4689                	li	a3,2
 27a:	c314                	sw	a3,0(a4)
 27c:	b77d                	j	22a <thread_yield+0x70>
 27e:	8082                	ret

0000000000000280 <thread_exit>:

void
thread_exit(void)
{
 280:	1141                	addi	sp,sp,-16
 282:	e406                	sd	ra,8(sp)
 284:	e022                	sd	s0,0(sp)
 286:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 288:	00002717          	auipc	a4,0x2
 28c:	da872703          	lw	a4,-600(a4) # 2030 <current_tid>
 290:	6789                	lui	a5,0x2
 292:	08878793          	addi	a5,a5,136 # 2088 <threads+0x48>
 296:	02f70733          	mul	a4,a4,a5
 29a:	00002797          	auipc	a5,0x2
 29e:	da678793          	addi	a5,a5,-602 # 2040 <threads>
 2a2:	97ba                	add	a5,a5,a4
 2a4:	470d                	li	a4,3
 2a6:	c398                	sw	a4,0(a5)
  thread_yield();
 2a8:	f13ff0ef          	jal	1ba <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 2ac:	4501                	li	a0,0
 2ae:	404000ef          	jal	6b2 <exit>

00000000000002b2 <thread_entry>:
{
 2b2:	1141                	addi	sp,sp,-16
 2b4:	e406                	sd	ra,8(sp)
 2b6:	e022                	sd	s0,0(sp)
 2b8:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 2ba:	00002717          	auipc	a4,0x2
 2be:	d7672703          	lw	a4,-650(a4) # 2030 <current_tid>
  t->fn(t->arg);
 2c2:	6789                	lui	a5,0x2
 2c4:	08878793          	addi	a5,a5,136 # 2088 <threads+0x48>
 2c8:	02f70733          	mul	a4,a4,a5
 2cc:	00002797          	auipc	a5,0x2
 2d0:	d7478793          	addi	a5,a5,-652 # 2040 <threads>
 2d4:	97ba                	add	a5,a5,a4
 2d6:	7fb8                	ld	a4,120(a5)
 2d8:	63c8                	ld	a0,128(a5)
 2da:	9702                	jalr	a4
  thread_exit();
 2dc:	fa5ff0ef          	jal	280 <thread_exit>

00000000000002e0 <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 2e0:	479d                	li	a5,7
 2e2:	08a7e363          	bltu	a5,a0,368 <thread_join+0x88>
{
 2e6:	7179                	addi	sp,sp,-48
 2e8:	f406                	sd	ra,40(sp)
 2ea:	f022                	sd	s0,32(sp)
 2ec:	e44e                	sd	s3,8(sp)
 2ee:	1800                	addi	s0,sp,48
 2f0:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 2f2:	00002797          	auipc	a5,0x2
 2f6:	d3e7a783          	lw	a5,-706(a5) # 2030 <current_tid>
 2fa:	06a78963          	beq	a5,a0,36c <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 2fe:	6789                	lui	a5,0x2
 300:	08878793          	addi	a5,a5,136 # 2088 <threads+0x48>
 304:	02f507b3          	mul	a5,a0,a5
 308:	00002717          	auipc	a4,0x2
 30c:	d3870713          	addi	a4,a4,-712 # 2040 <threads>
 310:	97ba                	add	a5,a5,a4
 312:	439c                	lw	a5,0(a5)
 314:	cfb1                	beqz	a5,370 <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 316:	470d                	li	a4,3
 318:	02e78663          	beq	a5,a4,344 <thread_join+0x64>
 31c:	ec26                	sd	s1,24(sp)
 31e:	e84a                	sd	s2,16(sp)
 320:	6789                	lui	a5,0x2
 322:	08878793          	addi	a5,a5,136 # 2088 <threads+0x48>
 326:	02f507b3          	mul	a5,a0,a5
 32a:	00002497          	auipc	s1,0x2
 32e:	d1648493          	addi	s1,s1,-746 # 2040 <threads>
 332:	94be                	add	s1,s1,a5
 334:	490d                	li	s2,3
    thread_yield();
 336:	e85ff0ef          	jal	1ba <thread_yield>
  while (threads[tid].state != T_EXITED) {
 33a:	409c                	lw	a5,0(s1)
 33c:	ff279de3          	bne	a5,s2,336 <thread_join+0x56>
 340:	64e2                	ld	s1,24(sp)
 342:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 344:	6789                	lui	a5,0x2
 346:	08878793          	addi	a5,a5,136 # 2088 <threads+0x48>
 34a:	02f989b3          	mul	s3,s3,a5
 34e:	00002797          	auipc	a5,0x2
 352:	cf278793          	addi	a5,a5,-782 # 2040 <threads>
 356:	97ce                	add	a5,a5,s3
 358:	0007a023          	sw	zero,0(a5)
  return 0;
 35c:	4501                	li	a0,0
}
 35e:	70a2                	ld	ra,40(sp)
 360:	7402                	ld	s0,32(sp)
 362:	69a2                	ld	s3,8(sp)
 364:	6145                	addi	sp,sp,48
 366:	8082                	ret
    return -1;
 368:	557d                	li	a0,-1
}
 36a:	8082                	ret
    return -1;
 36c:	557d                	li	a0,-1
 36e:	bfc5                	j	35e <thread_join+0x7e>
    return -1;
 370:	557d                	li	a0,-1
 372:	b7f5                	j	35e <thread_join+0x7e>

0000000000000374 <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 374:	1101                	addi	sp,sp,-32
 376:	ec06                	sd	ra,24(sp)
 378:	e822                	sd	s0,16(sp)
 37a:	e426                	sd	s1,8(sp)
 37c:	e04a                	sd	s2,0(sp)
 37e:	1000                	addi	s0,sp,32
 380:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 382:	4905                	li	s2,1
 384:	a019                	j	38a <mutex_lock+0x16>
    thread_yield();
 386:	e35ff0ef          	jal	1ba <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 38a:	87ca                	mv	a5,s2
 38c:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 390:	2781                	sext.w	a5,a5
 392:	fbf5                	bnez	a5,386 <mutex_lock+0x12>
  }
}
 394:	60e2                	ld	ra,24(sp)
 396:	6442                	ld	s0,16(sp)
 398:	64a2                	ld	s1,8(sp)
 39a:	6902                	ld	s2,0(sp)
 39c:	6105                	addi	sp,sp,32
 39e:	8082                	ret

00000000000003a0 <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 3a0:	1141                	addi	sp,sp,-16
 3a2:	e422                	sd	s0,8(sp)
 3a4:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 3a6:	0310000f          	fence	rw,w
 3aa:	00052023          	sw	zero,0(a0)
}
 3ae:	6422                	ld	s0,8(sp)
 3b0:	0141                	addi	sp,sp,16
 3b2:	8082                	ret

00000000000003b4 <thread_switch>:
 3b4:	00153023          	sd	ra,0(a0)
 3b8:	00253423          	sd	sp,8(a0)
 3bc:	e900                	sd	s0,16(a0)
 3be:	ed04                	sd	s1,24(a0)
 3c0:	03253023          	sd	s2,32(a0)
 3c4:	03353423          	sd	s3,40(a0)
 3c8:	03453823          	sd	s4,48(a0)
 3cc:	03553c23          	sd	s5,56(a0)
 3d0:	05653023          	sd	s6,64(a0)
 3d4:	05753423          	sd	s7,72(a0)
 3d8:	05853823          	sd	s8,80(a0)
 3dc:	05953c23          	sd	s9,88(a0)
 3e0:	07a53023          	sd	s10,96(a0)
 3e4:	07b53423          	sd	s11,104(a0)
 3e8:	0005b083          	ld	ra,0(a1)
 3ec:	0085b103          	ld	sp,8(a1)
 3f0:	6980                	ld	s0,16(a1)
 3f2:	6d84                	ld	s1,24(a1)
 3f4:	0205b903          	ld	s2,32(a1)
 3f8:	0285b983          	ld	s3,40(a1)
 3fc:	0305ba03          	ld	s4,48(a1)
 400:	0385ba83          	ld	s5,56(a1)
 404:	0405bb03          	ld	s6,64(a1)
 408:	0485bb83          	ld	s7,72(a1)
 40c:	0505bc03          	ld	s8,80(a1)
 410:	0585bc83          	ld	s9,88(a1)
 414:	0605bd03          	ld	s10,96(a1)
 418:	0685bd83          	ld	s11,104(a1)
 41c:	8082                	ret

000000000000041e <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 41e:	1141                	addi	sp,sp,-16
 420:	e406                	sd	ra,8(sp)
 422:	e022                	sd	s0,0(sp)
 424:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 426:	bdbff0ef          	jal	0 <main>
  exit(r);
 42a:	288000ef          	jal	6b2 <exit>

000000000000042e <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 42e:	1141                	addi	sp,sp,-16
 430:	e422                	sd	s0,8(sp)
 432:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 434:	87aa                	mv	a5,a0
 436:	0585                	addi	a1,a1,1
 438:	0785                	addi	a5,a5,1
 43a:	fff5c703          	lbu	a4,-1(a1)
 43e:	fee78fa3          	sb	a4,-1(a5)
 442:	fb75                	bnez	a4,436 <strcpy+0x8>
    ;
  return os;
}
 444:	6422                	ld	s0,8(sp)
 446:	0141                	addi	sp,sp,16
 448:	8082                	ret

000000000000044a <strcmp>:

int
strcmp(const char *p, const char *q)
{
 44a:	1141                	addi	sp,sp,-16
 44c:	e422                	sd	s0,8(sp)
 44e:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 450:	00054783          	lbu	a5,0(a0)
 454:	cb91                	beqz	a5,468 <strcmp+0x1e>
 456:	0005c703          	lbu	a4,0(a1)
 45a:	00f71763          	bne	a4,a5,468 <strcmp+0x1e>
    p++, q++;
 45e:	0505                	addi	a0,a0,1
 460:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 462:	00054783          	lbu	a5,0(a0)
 466:	fbe5                	bnez	a5,456 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 468:	0005c503          	lbu	a0,0(a1)
}
 46c:	40a7853b          	subw	a0,a5,a0
 470:	6422                	ld	s0,8(sp)
 472:	0141                	addi	sp,sp,16
 474:	8082                	ret

0000000000000476 <strlen>:

uint
strlen(const char *s)
{
 476:	1141                	addi	sp,sp,-16
 478:	e422                	sd	s0,8(sp)
 47a:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 47c:	00054783          	lbu	a5,0(a0)
 480:	cf91                	beqz	a5,49c <strlen+0x26>
 482:	0505                	addi	a0,a0,1
 484:	87aa                	mv	a5,a0
 486:	86be                	mv	a3,a5
 488:	0785                	addi	a5,a5,1
 48a:	fff7c703          	lbu	a4,-1(a5)
 48e:	ff65                	bnez	a4,486 <strlen+0x10>
 490:	40a6853b          	subw	a0,a3,a0
 494:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 496:	6422                	ld	s0,8(sp)
 498:	0141                	addi	sp,sp,16
 49a:	8082                	ret
  for (n = 0; s[n]; n++)
 49c:	4501                	li	a0,0
 49e:	bfe5                	j	496 <strlen+0x20>

00000000000004a0 <memset>:

void *
memset(void *dst, int c, uint n)
{
 4a0:	1141                	addi	sp,sp,-16
 4a2:	e422                	sd	s0,8(sp)
 4a4:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 4a6:	ca19                	beqz	a2,4bc <memset+0x1c>
 4a8:	87aa                	mv	a5,a0
 4aa:	1602                	slli	a2,a2,0x20
 4ac:	9201                	srli	a2,a2,0x20
 4ae:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 4b2:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 4b6:	0785                	addi	a5,a5,1
 4b8:	fee79de3          	bne	a5,a4,4b2 <memset+0x12>
  }
  return dst;
}
 4bc:	6422                	ld	s0,8(sp)
 4be:	0141                	addi	sp,sp,16
 4c0:	8082                	ret

00000000000004c2 <strchr>:

char *
strchr(const char *s, char c)
{
 4c2:	1141                	addi	sp,sp,-16
 4c4:	e422                	sd	s0,8(sp)
 4c6:	0800                	addi	s0,sp,16
  for (; *s; s++)
 4c8:	00054783          	lbu	a5,0(a0)
 4cc:	cb99                	beqz	a5,4e2 <strchr+0x20>
    if (*s == c)
 4ce:	00f58763          	beq	a1,a5,4dc <strchr+0x1a>
  for (; *s; s++)
 4d2:	0505                	addi	a0,a0,1
 4d4:	00054783          	lbu	a5,0(a0)
 4d8:	fbfd                	bnez	a5,4ce <strchr+0xc>
      return (char *)s;
  return 0;
 4da:	4501                	li	a0,0
}
 4dc:	6422                	ld	s0,8(sp)
 4de:	0141                	addi	sp,sp,16
 4e0:	8082                	ret
  return 0;
 4e2:	4501                	li	a0,0
 4e4:	bfe5                	j	4dc <strchr+0x1a>

00000000000004e6 <gets>:

char *
gets(char *buf, int max)
{
 4e6:	711d                	addi	sp,sp,-96
 4e8:	ec86                	sd	ra,88(sp)
 4ea:	e8a2                	sd	s0,80(sp)
 4ec:	e4a6                	sd	s1,72(sp)
 4ee:	e0ca                	sd	s2,64(sp)
 4f0:	fc4e                	sd	s3,56(sp)
 4f2:	f852                	sd	s4,48(sp)
 4f4:	f456                	sd	s5,40(sp)
 4f6:	f05a                	sd	s6,32(sp)
 4f8:	ec5e                	sd	s7,24(sp)
 4fa:	1080                	addi	s0,sp,96
 4fc:	8baa                	mv	s7,a0
 4fe:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 500:	892a                	mv	s2,a0
 502:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 504:	4aa9                	li	s5,10
 506:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 508:	89a6                	mv	s3,s1
 50a:	2485                	addiw	s1,s1,1
 50c:	0344d663          	bge	s1,s4,538 <gets+0x52>
    cc = read(0, &c, 1);
 510:	4605                	li	a2,1
 512:	faf40593          	addi	a1,s0,-81
 516:	4501                	li	a0,0
 518:	1b2000ef          	jal	6ca <read>
    if (cc < 1)
 51c:	00a05e63          	blez	a0,538 <gets+0x52>
    buf[i++] = c;
 520:	faf44783          	lbu	a5,-81(s0)
 524:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 528:	01578763          	beq	a5,s5,536 <gets+0x50>
 52c:	0905                	addi	s2,s2,1
 52e:	fd679de3          	bne	a5,s6,508 <gets+0x22>
    buf[i++] = c;
 532:	89a6                	mv	s3,s1
 534:	a011                	j	538 <gets+0x52>
 536:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 538:	99de                	add	s3,s3,s7
 53a:	00098023          	sb	zero,0(s3)
  return buf;
}
 53e:	855e                	mv	a0,s7
 540:	60e6                	ld	ra,88(sp)
 542:	6446                	ld	s0,80(sp)
 544:	64a6                	ld	s1,72(sp)
 546:	6906                	ld	s2,64(sp)
 548:	79e2                	ld	s3,56(sp)
 54a:	7a42                	ld	s4,48(sp)
 54c:	7aa2                	ld	s5,40(sp)
 54e:	7b02                	ld	s6,32(sp)
 550:	6be2                	ld	s7,24(sp)
 552:	6125                	addi	sp,sp,96
 554:	8082                	ret

0000000000000556 <stat>:

int
stat(const char *n, struct stat *st)
{
 556:	1101                	addi	sp,sp,-32
 558:	ec06                	sd	ra,24(sp)
 55a:	e822                	sd	s0,16(sp)
 55c:	e04a                	sd	s2,0(sp)
 55e:	1000                	addi	s0,sp,32
 560:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 562:	4581                	li	a1,0
 564:	18e000ef          	jal	6f2 <open>
  if (fd < 0)
 568:	02054263          	bltz	a0,58c <stat+0x36>
 56c:	e426                	sd	s1,8(sp)
 56e:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 570:	85ca                	mv	a1,s2
 572:	198000ef          	jal	70a <fstat>
 576:	892a                	mv	s2,a0
  close(fd);
 578:	8526                	mv	a0,s1
 57a:	160000ef          	jal	6da <close>
  return r;
 57e:	64a2                	ld	s1,8(sp)
}
 580:	854a                	mv	a0,s2
 582:	60e2                	ld	ra,24(sp)
 584:	6442                	ld	s0,16(sp)
 586:	6902                	ld	s2,0(sp)
 588:	6105                	addi	sp,sp,32
 58a:	8082                	ret
    return -1;
 58c:	597d                	li	s2,-1
 58e:	bfcd                	j	580 <stat+0x2a>

0000000000000590 <atoi>:

int
atoi(const char *s)
{
 590:	1141                	addi	sp,sp,-16
 592:	e422                	sd	s0,8(sp)
 594:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 596:	00054683          	lbu	a3,0(a0)
 59a:	fd06879b          	addiw	a5,a3,-48
 59e:	0ff7f793          	zext.b	a5,a5
 5a2:	4625                	li	a2,9
 5a4:	02f66863          	bltu	a2,a5,5d4 <atoi+0x44>
 5a8:	872a                	mv	a4,a0
  n = 0;
 5aa:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 5ac:	0705                	addi	a4,a4,1
 5ae:	0025179b          	slliw	a5,a0,0x2
 5b2:	9fa9                	addw	a5,a5,a0
 5b4:	0017979b          	slliw	a5,a5,0x1
 5b8:	9fb5                	addw	a5,a5,a3
 5ba:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 5be:	00074683          	lbu	a3,0(a4)
 5c2:	fd06879b          	addiw	a5,a3,-48
 5c6:	0ff7f793          	zext.b	a5,a5
 5ca:	fef671e3          	bgeu	a2,a5,5ac <atoi+0x1c>
  return n;
}
 5ce:	6422                	ld	s0,8(sp)
 5d0:	0141                	addi	sp,sp,16
 5d2:	8082                	ret
  n = 0;
 5d4:	4501                	li	a0,0
 5d6:	bfe5                	j	5ce <atoi+0x3e>

00000000000005d8 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 5d8:	1141                	addi	sp,sp,-16
 5da:	e422                	sd	s0,8(sp)
 5dc:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 5de:	02b57463          	bgeu	a0,a1,606 <memmove+0x2e>
    while (n-- > 0)
 5e2:	00c05f63          	blez	a2,600 <memmove+0x28>
 5e6:	1602                	slli	a2,a2,0x20
 5e8:	9201                	srli	a2,a2,0x20
 5ea:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 5ee:	872a                	mv	a4,a0
      *dst++ = *src++;
 5f0:	0585                	addi	a1,a1,1
 5f2:	0705                	addi	a4,a4,1
 5f4:	fff5c683          	lbu	a3,-1(a1)
 5f8:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 5fc:	fef71ae3          	bne	a4,a5,5f0 <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 600:	6422                	ld	s0,8(sp)
 602:	0141                	addi	sp,sp,16
 604:	8082                	ret
    dst += n;
 606:	00c50733          	add	a4,a0,a2
    src += n;
 60a:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 60c:	fec05ae3          	blez	a2,600 <memmove+0x28>
 610:	fff6079b          	addiw	a5,a2,-1
 614:	1782                	slli	a5,a5,0x20
 616:	9381                	srli	a5,a5,0x20
 618:	fff7c793          	not	a5,a5
 61c:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 61e:	15fd                	addi	a1,a1,-1
 620:	177d                	addi	a4,a4,-1
 622:	0005c683          	lbu	a3,0(a1)
 626:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 62a:	fee79ae3          	bne	a5,a4,61e <memmove+0x46>
 62e:	bfc9                	j	600 <memmove+0x28>

0000000000000630 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 630:	1141                	addi	sp,sp,-16
 632:	e422                	sd	s0,8(sp)
 634:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 636:	ca05                	beqz	a2,666 <memcmp+0x36>
 638:	fff6069b          	addiw	a3,a2,-1
 63c:	1682                	slli	a3,a3,0x20
 63e:	9281                	srli	a3,a3,0x20
 640:	0685                	addi	a3,a3,1
 642:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 644:	00054783          	lbu	a5,0(a0)
 648:	0005c703          	lbu	a4,0(a1)
 64c:	00e79863          	bne	a5,a4,65c <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 650:	0505                	addi	a0,a0,1
    p2++;
 652:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 654:	fed518e3          	bne	a0,a3,644 <memcmp+0x14>
  }
  return 0;
 658:	4501                	li	a0,0
 65a:	a019                	j	660 <memcmp+0x30>
      return *p1 - *p2;
 65c:	40e7853b          	subw	a0,a5,a4
}
 660:	6422                	ld	s0,8(sp)
 662:	0141                	addi	sp,sp,16
 664:	8082                	ret
  return 0;
 666:	4501                	li	a0,0
 668:	bfe5                	j	660 <memcmp+0x30>

000000000000066a <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 66a:	1141                	addi	sp,sp,-16
 66c:	e406                	sd	ra,8(sp)
 66e:	e022                	sd	s0,0(sp)
 670:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 672:	f67ff0ef          	jal	5d8 <memmove>
}
 676:	60a2                	ld	ra,8(sp)
 678:	6402                	ld	s0,0(sp)
 67a:	0141                	addi	sp,sp,16
 67c:	8082                	ret

000000000000067e <sbrk>:

char *
sbrk(int n)
{
 67e:	1141                	addi	sp,sp,-16
 680:	e406                	sd	ra,8(sp)
 682:	e022                	sd	s0,0(sp)
 684:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 686:	4585                	li	a1,1
 688:	0b2000ef          	jal	73a <sys_sbrk>
}
 68c:	60a2                	ld	ra,8(sp)
 68e:	6402                	ld	s0,0(sp)
 690:	0141                	addi	sp,sp,16
 692:	8082                	ret

0000000000000694 <sbrklazy>:

char *
sbrklazy(int n)
{
 694:	1141                	addi	sp,sp,-16
 696:	e406                	sd	ra,8(sp)
 698:	e022                	sd	s0,0(sp)
 69a:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 69c:	4589                	li	a1,2
 69e:	09c000ef          	jal	73a <sys_sbrk>
}
 6a2:	60a2                	ld	ra,8(sp)
 6a4:	6402                	ld	s0,0(sp)
 6a6:	0141                	addi	sp,sp,16
 6a8:	8082                	ret

00000000000006aa <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 6aa:	4885                	li	a7,1
 ecall
 6ac:	00000073          	ecall
 ret
 6b0:	8082                	ret

00000000000006b2 <exit>:
.global exit
exit:
 li a7, SYS_exit
 6b2:	4889                	li	a7,2
 ecall
 6b4:	00000073          	ecall
 ret
 6b8:	8082                	ret

00000000000006ba <wait>:
.global wait
wait:
 li a7, SYS_wait
 6ba:	488d                	li	a7,3
 ecall
 6bc:	00000073          	ecall
 ret
 6c0:	8082                	ret

00000000000006c2 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 6c2:	4891                	li	a7,4
 ecall
 6c4:	00000073          	ecall
 ret
 6c8:	8082                	ret

00000000000006ca <read>:
.global read
read:
 li a7, SYS_read
 6ca:	4895                	li	a7,5
 ecall
 6cc:	00000073          	ecall
 ret
 6d0:	8082                	ret

00000000000006d2 <write>:
.global write
write:
 li a7, SYS_write
 6d2:	48c1                	li	a7,16
 ecall
 6d4:	00000073          	ecall
 ret
 6d8:	8082                	ret

00000000000006da <close>:
.global close
close:
 li a7, SYS_close
 6da:	48d5                	li	a7,21
 ecall
 6dc:	00000073          	ecall
 ret
 6e0:	8082                	ret

00000000000006e2 <kill>:
.global kill
kill:
 li a7, SYS_kill
 6e2:	4899                	li	a7,6
 ecall
 6e4:	00000073          	ecall
 ret
 6e8:	8082                	ret

00000000000006ea <exec>:
.global exec
exec:
 li a7, SYS_exec
 6ea:	489d                	li	a7,7
 ecall
 6ec:	00000073          	ecall
 ret
 6f0:	8082                	ret

00000000000006f2 <open>:
.global open
open:
 li a7, SYS_open
 6f2:	48bd                	li	a7,15
 ecall
 6f4:	00000073          	ecall
 ret
 6f8:	8082                	ret

00000000000006fa <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 6fa:	48c5                	li	a7,17
 ecall
 6fc:	00000073          	ecall
 ret
 700:	8082                	ret

0000000000000702 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 702:	48c9                	li	a7,18
 ecall
 704:	00000073          	ecall
 ret
 708:	8082                	ret

000000000000070a <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 70a:	48a1                	li	a7,8
 ecall
 70c:	00000073          	ecall
 ret
 710:	8082                	ret

0000000000000712 <link>:
.global link
link:
 li a7, SYS_link
 712:	48cd                	li	a7,19
 ecall
 714:	00000073          	ecall
 ret
 718:	8082                	ret

000000000000071a <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 71a:	48d1                	li	a7,20
 ecall
 71c:	00000073          	ecall
 ret
 720:	8082                	ret

0000000000000722 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 722:	48a5                	li	a7,9
 ecall
 724:	00000073          	ecall
 ret
 728:	8082                	ret

000000000000072a <dup>:
.global dup
dup:
 li a7, SYS_dup
 72a:	48a9                	li	a7,10
 ecall
 72c:	00000073          	ecall
 ret
 730:	8082                	ret

0000000000000732 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 732:	48ad                	li	a7,11
 ecall
 734:	00000073          	ecall
 ret
 738:	8082                	ret

000000000000073a <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 73a:	48b1                	li	a7,12
 ecall
 73c:	00000073          	ecall
 ret
 740:	8082                	ret

0000000000000742 <pause>:
.global pause
pause:
 li a7, SYS_pause
 742:	48b5                	li	a7,13
 ecall
 744:	00000073          	ecall
 ret
 748:	8082                	ret

000000000000074a <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 74a:	48b9                	li	a7,14
 ecall
 74c:	00000073          	ecall
 ret
 750:	8082                	ret

0000000000000752 <sync>:
.global sync
sync:
 li a7, SYS_sync
 752:	48d9                	li	a7,22
 ecall
 754:	00000073          	ecall
 ret
 758:	8082                	ret

000000000000075a <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 75a:	48e5                	li	a7,25
 ecall
 75c:	00000073          	ecall
 ret
 760:	8082                	ret

0000000000000762 <trace>:
.global trace
trace:
 li a7, SYS_trace
 762:	48f1                	li	a7,28
 ecall
 764:	00000073          	ecall
 ret
 768:	8082                	ret

000000000000076a <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 76a:	48e9                	li	a7,26
 ecall
 76c:	00000073          	ecall
 ret
 770:	8082                	ret

0000000000000772 <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 772:	48ed                	li	a7,27
 ecall
 774:	00000073          	ecall
 ret
 778:	8082                	ret

000000000000077a <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 77a:	48dd                	li	a7,23
 ecall
 77c:	00000073          	ecall
 ret
 780:	8082                	ret

0000000000000782 <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 782:	48e1                	li	a7,24
 ecall
 784:	00000073          	ecall
 ret
 788:	8082                	ret

000000000000078a <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 78a:	1101                	addi	sp,sp,-32
 78c:	ec06                	sd	ra,24(sp)
 78e:	e822                	sd	s0,16(sp)
 790:	1000                	addi	s0,sp,32
 792:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 796:	4605                	li	a2,1
 798:	fef40593          	addi	a1,s0,-17
 79c:	f37ff0ef          	jal	6d2 <write>
}
 7a0:	60e2                	ld	ra,24(sp)
 7a2:	6442                	ld	s0,16(sp)
 7a4:	6105                	addi	sp,sp,32
 7a6:	8082                	ret

00000000000007a8 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 7a8:	715d                	addi	sp,sp,-80
 7aa:	e486                	sd	ra,72(sp)
 7ac:	e0a2                	sd	s0,64(sp)
 7ae:	f84a                	sd	s2,48(sp)
 7b0:	0880                	addi	s0,sp,80
 7b2:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 7b4:	c299                	beqz	a3,7ba <printint+0x12>
 7b6:	0805c363          	bltz	a1,83c <printint+0x94>
  neg = 0;
 7ba:	4881                	li	a7,0
 7bc:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 7c0:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 7c2:	00000517          	auipc	a0,0x0
 7c6:	5a650513          	addi	a0,a0,1446 # d68 <digits>
 7ca:	883e                	mv	a6,a5
 7cc:	2785                	addiw	a5,a5,1
 7ce:	02c5f733          	remu	a4,a1,a2
 7d2:	972a                	add	a4,a4,a0
 7d4:	00074703          	lbu	a4,0(a4)
 7d8:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 7dc:	872e                	mv	a4,a1
 7de:	02c5d5b3          	divu	a1,a1,a2
 7e2:	0685                	addi	a3,a3,1
 7e4:	fec773e3          	bgeu	a4,a2,7ca <printint+0x22>
  if (neg)
 7e8:	00088b63          	beqz	a7,7fe <printint+0x56>
    buf[i++] = '-';
 7ec:	fd078793          	addi	a5,a5,-48
 7f0:	97a2                	add	a5,a5,s0
 7f2:	02d00713          	li	a4,45
 7f6:	fee78423          	sb	a4,-24(a5)
 7fa:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 7fe:	02f05a63          	blez	a5,832 <printint+0x8a>
 802:	fc26                	sd	s1,56(sp)
 804:	f44e                	sd	s3,40(sp)
 806:	fb840713          	addi	a4,s0,-72
 80a:	00f704b3          	add	s1,a4,a5
 80e:	fff70993          	addi	s3,a4,-1
 812:	99be                	add	s3,s3,a5
 814:	37fd                	addiw	a5,a5,-1
 816:	1782                	slli	a5,a5,0x20
 818:	9381                	srli	a5,a5,0x20
 81a:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 81e:	fff4c583          	lbu	a1,-1(s1)
 822:	854a                	mv	a0,s2
 824:	f67ff0ef          	jal	78a <putc>
  while (--i >= 0)
 828:	14fd                	addi	s1,s1,-1
 82a:	ff349ae3          	bne	s1,s3,81e <printint+0x76>
 82e:	74e2                	ld	s1,56(sp)
 830:	79a2                	ld	s3,40(sp)
}
 832:	60a6                	ld	ra,72(sp)
 834:	6406                	ld	s0,64(sp)
 836:	7942                	ld	s2,48(sp)
 838:	6161                	addi	sp,sp,80
 83a:	8082                	ret
    x = -xx;
 83c:	40b005b3          	neg	a1,a1
    neg = 1;
 840:	4885                	li	a7,1
    x = -xx;
 842:	bfad                	j	7bc <printint+0x14>

0000000000000844 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 844:	711d                	addi	sp,sp,-96
 846:	ec86                	sd	ra,88(sp)
 848:	e8a2                	sd	s0,80(sp)
 84a:	e0ca                	sd	s2,64(sp)
 84c:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 84e:	0005c903          	lbu	s2,0(a1)
 852:	28090663          	beqz	s2,ade <vprintf+0x29a>
 856:	e4a6                	sd	s1,72(sp)
 858:	fc4e                	sd	s3,56(sp)
 85a:	f852                	sd	s4,48(sp)
 85c:	f456                	sd	s5,40(sp)
 85e:	f05a                	sd	s6,32(sp)
 860:	ec5e                	sd	s7,24(sp)
 862:	e862                	sd	s8,16(sp)
 864:	e466                	sd	s9,8(sp)
 866:	8b2a                	mv	s6,a0
 868:	8a2e                	mv	s4,a1
 86a:	8bb2                	mv	s7,a2
  state = 0;
 86c:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 86e:	4481                	li	s1,0
 870:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 872:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 876:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 87a:	06c00c93          	li	s9,108
 87e:	a005                	j	89e <vprintf+0x5a>
        putc(fd, c0);
 880:	85ca                	mv	a1,s2
 882:	855a                	mv	a0,s6
 884:	f07ff0ef          	jal	78a <putc>
 888:	a019                	j	88e <vprintf+0x4a>
    } else if (state == '%') {
 88a:	03598263          	beq	s3,s5,8ae <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 88e:	2485                	addiw	s1,s1,1
 890:	8726                	mv	a4,s1
 892:	009a07b3          	add	a5,s4,s1
 896:	0007c903          	lbu	s2,0(a5)
 89a:	22090a63          	beqz	s2,ace <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 89e:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 8a2:	fe0994e3          	bnez	s3,88a <vprintf+0x46>
      if (c0 == '%') {
 8a6:	fd579de3          	bne	a5,s5,880 <vprintf+0x3c>
        state = '%';
 8aa:	89be                	mv	s3,a5
 8ac:	b7cd                	j	88e <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 8ae:	00ea06b3          	add	a3,s4,a4
 8b2:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 8b6:	8636                	mv	a2,a3
      if (c1)
 8b8:	c681                	beqz	a3,8c0 <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 8ba:	9752                	add	a4,a4,s4
 8bc:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 8c0:	05878363          	beq	a5,s8,906 <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 8c4:	05978d63          	beq	a5,s9,91e <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 8c8:	07500713          	li	a4,117
 8cc:	0ee78763          	beq	a5,a4,9ba <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 8d0:	07800713          	li	a4,120
 8d4:	12e78963          	beq	a5,a4,a06 <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 8d8:	07000713          	li	a4,112
 8dc:	14e78e63          	beq	a5,a4,a38 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 8e0:	06300713          	li	a4,99
 8e4:	18e78e63          	beq	a5,a4,a80 <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 8e8:	07300713          	li	a4,115
 8ec:	1ae78463          	beq	a5,a4,a94 <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 8f0:	02500713          	li	a4,37
 8f4:	04e79563          	bne	a5,a4,93e <vprintf+0xfa>
        putc(fd, '%');
 8f8:	02500593          	li	a1,37
 8fc:	855a                	mv	a0,s6
 8fe:	e8dff0ef          	jal	78a <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 902:	4981                	li	s3,0
 904:	b769                	j	88e <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 906:	008b8913          	addi	s2,s7,8
 90a:	4685                	li	a3,1
 90c:	4629                	li	a2,10
 90e:	000ba583          	lw	a1,0(s7)
 912:	855a                	mv	a0,s6
 914:	e95ff0ef          	jal	7a8 <printint>
 918:	8bca                	mv	s7,s2
      state = 0;
 91a:	4981                	li	s3,0
 91c:	bf8d                	j	88e <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 91e:	06400793          	li	a5,100
 922:	02f68963          	beq	a3,a5,954 <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 926:	06c00793          	li	a5,108
 92a:	04f68263          	beq	a3,a5,96e <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 92e:	07500793          	li	a5,117
 932:	0af68063          	beq	a3,a5,9d2 <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 936:	07800793          	li	a5,120
 93a:	0ef68263          	beq	a3,a5,a1e <vprintf+0x1da>
        putc(fd, '%');
 93e:	02500593          	li	a1,37
 942:	855a                	mv	a0,s6
 944:	e47ff0ef          	jal	78a <putc>
        putc(fd, c0);
 948:	85ca                	mv	a1,s2
 94a:	855a                	mv	a0,s6
 94c:	e3fff0ef          	jal	78a <putc>
      state = 0;
 950:	4981                	li	s3,0
 952:	bf35                	j	88e <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 954:	008b8913          	addi	s2,s7,8
 958:	4685                	li	a3,1
 95a:	4629                	li	a2,10
 95c:	000bb583          	ld	a1,0(s7)
 960:	855a                	mv	a0,s6
 962:	e47ff0ef          	jal	7a8 <printint>
        i += 1;
 966:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 968:	8bca                	mv	s7,s2
      state = 0;
 96a:	4981                	li	s3,0
        i += 1;
 96c:	b70d                	j	88e <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 96e:	06400793          	li	a5,100
 972:	02f60763          	beq	a2,a5,9a0 <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 976:	07500793          	li	a5,117
 97a:	06f60963          	beq	a2,a5,9ec <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 97e:	07800793          	li	a5,120
 982:	faf61ee3          	bne	a2,a5,93e <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 986:	008b8913          	addi	s2,s7,8
 98a:	4681                	li	a3,0
 98c:	4641                	li	a2,16
 98e:	000bb583          	ld	a1,0(s7)
 992:	855a                	mv	a0,s6
 994:	e15ff0ef          	jal	7a8 <printint>
        i += 2;
 998:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 99a:	8bca                	mv	s7,s2
      state = 0;
 99c:	4981                	li	s3,0
        i += 2;
 99e:	bdc5                	j	88e <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 9a0:	008b8913          	addi	s2,s7,8
 9a4:	4685                	li	a3,1
 9a6:	4629                	li	a2,10
 9a8:	000bb583          	ld	a1,0(s7)
 9ac:	855a                	mv	a0,s6
 9ae:	dfbff0ef          	jal	7a8 <printint>
        i += 2;
 9b2:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 9b4:	8bca                	mv	s7,s2
      state = 0;
 9b6:	4981                	li	s3,0
        i += 2;
 9b8:	bdd9                	j	88e <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 9ba:	008b8913          	addi	s2,s7,8
 9be:	4681                	li	a3,0
 9c0:	4629                	li	a2,10
 9c2:	000be583          	lwu	a1,0(s7)
 9c6:	855a                	mv	a0,s6
 9c8:	de1ff0ef          	jal	7a8 <printint>
 9cc:	8bca                	mv	s7,s2
      state = 0;
 9ce:	4981                	li	s3,0
 9d0:	bd7d                	j	88e <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 9d2:	008b8913          	addi	s2,s7,8
 9d6:	4681                	li	a3,0
 9d8:	4629                	li	a2,10
 9da:	000bb583          	ld	a1,0(s7)
 9de:	855a                	mv	a0,s6
 9e0:	dc9ff0ef          	jal	7a8 <printint>
        i += 1;
 9e4:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 9e6:	8bca                	mv	s7,s2
      state = 0;
 9e8:	4981                	li	s3,0
        i += 1;
 9ea:	b555                	j	88e <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 9ec:	008b8913          	addi	s2,s7,8
 9f0:	4681                	li	a3,0
 9f2:	4629                	li	a2,10
 9f4:	000bb583          	ld	a1,0(s7)
 9f8:	855a                	mv	a0,s6
 9fa:	dafff0ef          	jal	7a8 <printint>
        i += 2;
 9fe:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 a00:	8bca                	mv	s7,s2
      state = 0;
 a02:	4981                	li	s3,0
        i += 2;
 a04:	b569                	j	88e <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 a06:	008b8913          	addi	s2,s7,8
 a0a:	4681                	li	a3,0
 a0c:	4641                	li	a2,16
 a0e:	000be583          	lwu	a1,0(s7)
 a12:	855a                	mv	a0,s6
 a14:	d95ff0ef          	jal	7a8 <printint>
 a18:	8bca                	mv	s7,s2
      state = 0;
 a1a:	4981                	li	s3,0
 a1c:	bd8d                	j	88e <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 a1e:	008b8913          	addi	s2,s7,8
 a22:	4681                	li	a3,0
 a24:	4641                	li	a2,16
 a26:	000bb583          	ld	a1,0(s7)
 a2a:	855a                	mv	a0,s6
 a2c:	d7dff0ef          	jal	7a8 <printint>
        i += 1;
 a30:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 a32:	8bca                	mv	s7,s2
      state = 0;
 a34:	4981                	li	s3,0
        i += 1;
 a36:	bda1                	j	88e <vprintf+0x4a>
 a38:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 a3a:	008b8d13          	addi	s10,s7,8
 a3e:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 a42:	03000593          	li	a1,48
 a46:	855a                	mv	a0,s6
 a48:	d43ff0ef          	jal	78a <putc>
  putc(fd, 'x');
 a4c:	07800593          	li	a1,120
 a50:	855a                	mv	a0,s6
 a52:	d39ff0ef          	jal	78a <putc>
 a56:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 a58:	00000b97          	auipc	s7,0x0
 a5c:	310b8b93          	addi	s7,s7,784 # d68 <digits>
 a60:	03c9d793          	srli	a5,s3,0x3c
 a64:	97de                	add	a5,a5,s7
 a66:	0007c583          	lbu	a1,0(a5)
 a6a:	855a                	mv	a0,s6
 a6c:	d1fff0ef          	jal	78a <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 a70:	0992                	slli	s3,s3,0x4
 a72:	397d                	addiw	s2,s2,-1
 a74:	fe0916e3          	bnez	s2,a60 <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 a78:	8bea                	mv	s7,s10
      state = 0;
 a7a:	4981                	li	s3,0
 a7c:	6d02                	ld	s10,0(sp)
 a7e:	bd01                	j	88e <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 a80:	008b8913          	addi	s2,s7,8
 a84:	000bc583          	lbu	a1,0(s7)
 a88:	855a                	mv	a0,s6
 a8a:	d01ff0ef          	jal	78a <putc>
 a8e:	8bca                	mv	s7,s2
      state = 0;
 a90:	4981                	li	s3,0
 a92:	bbf5                	j	88e <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 a94:	008b8993          	addi	s3,s7,8
 a98:	000bb903          	ld	s2,0(s7)
 a9c:	00090f63          	beqz	s2,aba <vprintf+0x276>
        for (; *s; s++)
 aa0:	00094583          	lbu	a1,0(s2)
 aa4:	c195                	beqz	a1,ac8 <vprintf+0x284>
          putc(fd, *s);
 aa6:	855a                	mv	a0,s6
 aa8:	ce3ff0ef          	jal	78a <putc>
        for (; *s; s++)
 aac:	0905                	addi	s2,s2,1
 aae:	00094583          	lbu	a1,0(s2)
 ab2:	f9f5                	bnez	a1,aa6 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 ab4:	8bce                	mv	s7,s3
      state = 0;
 ab6:	4981                	li	s3,0
 ab8:	bbd9                	j	88e <vprintf+0x4a>
          s = "(null)";
 aba:	00000917          	auipc	s2,0x0
 abe:	2a690913          	addi	s2,s2,678 # d60 <malloc+0x19a>
        for (; *s; s++)
 ac2:	02800593          	li	a1,40
 ac6:	b7c5                	j	aa6 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 ac8:	8bce                	mv	s7,s3
      state = 0;
 aca:	4981                	li	s3,0
 acc:	b3c9                	j	88e <vprintf+0x4a>
 ace:	64a6                	ld	s1,72(sp)
 ad0:	79e2                	ld	s3,56(sp)
 ad2:	7a42                	ld	s4,48(sp)
 ad4:	7aa2                	ld	s5,40(sp)
 ad6:	7b02                	ld	s6,32(sp)
 ad8:	6be2                	ld	s7,24(sp)
 ada:	6c42                	ld	s8,16(sp)
 adc:	6ca2                	ld	s9,8(sp)
    }
  }
}
 ade:	60e6                	ld	ra,88(sp)
 ae0:	6446                	ld	s0,80(sp)
 ae2:	6906                	ld	s2,64(sp)
 ae4:	6125                	addi	sp,sp,96
 ae6:	8082                	ret

0000000000000ae8 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 ae8:	715d                	addi	sp,sp,-80
 aea:	ec06                	sd	ra,24(sp)
 aec:	e822                	sd	s0,16(sp)
 aee:	1000                	addi	s0,sp,32
 af0:	e010                	sd	a2,0(s0)
 af2:	e414                	sd	a3,8(s0)
 af4:	e818                	sd	a4,16(s0)
 af6:	ec1c                	sd	a5,24(s0)
 af8:	03043023          	sd	a6,32(s0)
 afc:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 b00:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 b04:	8622                	mv	a2,s0
 b06:	d3fff0ef          	jal	844 <vprintf>
}
 b0a:	60e2                	ld	ra,24(sp)
 b0c:	6442                	ld	s0,16(sp)
 b0e:	6161                	addi	sp,sp,80
 b10:	8082                	ret

0000000000000b12 <printf>:

void
printf(const char *fmt, ...)
{
 b12:	711d                	addi	sp,sp,-96
 b14:	ec06                	sd	ra,24(sp)
 b16:	e822                	sd	s0,16(sp)
 b18:	1000                	addi	s0,sp,32
 b1a:	e40c                	sd	a1,8(s0)
 b1c:	e810                	sd	a2,16(s0)
 b1e:	ec14                	sd	a3,24(s0)
 b20:	f018                	sd	a4,32(s0)
 b22:	f41c                	sd	a5,40(s0)
 b24:	03043823          	sd	a6,48(s0)
 b28:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 b2c:	00840613          	addi	a2,s0,8
 b30:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 b34:	85aa                	mv	a1,a0
 b36:	4505                	li	a0,1
 b38:	d0dff0ef          	jal	844 <vprintf>
}
 b3c:	60e2                	ld	ra,24(sp)
 b3e:	6442                	ld	s0,16(sp)
 b40:	6125                	addi	sp,sp,96
 b42:	8082                	ret

0000000000000b44 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 b44:	1141                	addi	sp,sp,-16
 b46:	e422                	sd	s0,8(sp)
 b48:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 b4a:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b4e:	00001797          	auipc	a5,0x1
 b52:	4ea7b783          	ld	a5,1258(a5) # 2038 <freep>
 b56:	a02d                	j	b80 <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 b58:	4618                	lw	a4,8(a2)
 b5a:	9f2d                	addw	a4,a4,a1
 b5c:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 b60:	6398                	ld	a4,0(a5)
 b62:	6310                	ld	a2,0(a4)
 b64:	a83d                	j	ba2 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 b66:	ff852703          	lw	a4,-8(a0)
 b6a:	9f31                	addw	a4,a4,a2
 b6c:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 b6e:	ff053683          	ld	a3,-16(a0)
 b72:	a091                	j	bb6 <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b74:	6398                	ld	a4,0(a5)
 b76:	00e7e463          	bltu	a5,a4,b7e <free+0x3a>
 b7a:	00e6ea63          	bltu	a3,a4,b8e <free+0x4a>
{
 b7e:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b80:	fed7fae3          	bgeu	a5,a3,b74 <free+0x30>
 b84:	6398                	ld	a4,0(a5)
 b86:	00e6e463          	bltu	a3,a4,b8e <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b8a:	fee7eae3          	bltu	a5,a4,b7e <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 b8e:	ff852583          	lw	a1,-8(a0)
 b92:	6390                	ld	a2,0(a5)
 b94:	02059813          	slli	a6,a1,0x20
 b98:	01c85713          	srli	a4,a6,0x1c
 b9c:	9736                	add	a4,a4,a3
 b9e:	fae60de3          	beq	a2,a4,b58 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 ba2:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 ba6:	4790                	lw	a2,8(a5)
 ba8:	02061593          	slli	a1,a2,0x20
 bac:	01c5d713          	srli	a4,a1,0x1c
 bb0:	973e                	add	a4,a4,a5
 bb2:	fae68ae3          	beq	a3,a4,b66 <free+0x22>
    p->s.ptr = bp->s.ptr;
 bb6:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 bb8:	00001717          	auipc	a4,0x1
 bbc:	48f73023          	sd	a5,1152(a4) # 2038 <freep>
}
 bc0:	6422                	ld	s0,8(sp)
 bc2:	0141                	addi	sp,sp,16
 bc4:	8082                	ret

0000000000000bc6 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 bc6:	7139                	addi	sp,sp,-64
 bc8:	fc06                	sd	ra,56(sp)
 bca:	f822                	sd	s0,48(sp)
 bcc:	f426                	sd	s1,40(sp)
 bce:	ec4e                	sd	s3,24(sp)
 bd0:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 bd2:	02051493          	slli	s1,a0,0x20
 bd6:	9081                	srli	s1,s1,0x20
 bd8:	04bd                	addi	s1,s1,15
 bda:	8091                	srli	s1,s1,0x4
 bdc:	0014899b          	addiw	s3,s1,1
 be0:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 be2:	00001517          	auipc	a0,0x1
 be6:	45653503          	ld	a0,1110(a0) # 2038 <freep>
 bea:	c915                	beqz	a0,c1e <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 bec:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 bee:	4798                	lw	a4,8(a5)
 bf0:	08977a63          	bgeu	a4,s1,c84 <malloc+0xbe>
 bf4:	f04a                	sd	s2,32(sp)
 bf6:	e852                	sd	s4,16(sp)
 bf8:	e456                	sd	s5,8(sp)
 bfa:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 bfc:	8a4e                	mv	s4,s3
 bfe:	0009871b          	sext.w	a4,s3
 c02:	6685                	lui	a3,0x1
 c04:	00d77363          	bgeu	a4,a3,c0a <malloc+0x44>
 c08:	6a05                	lui	s4,0x1
 c0a:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 c0e:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 c12:	00001917          	auipc	s2,0x1
 c16:	42690913          	addi	s2,s2,1062 # 2038 <freep>
  if (p == SBRK_ERROR)
 c1a:	5afd                	li	s5,-1
 c1c:	a081                	j	c5c <malloc+0x96>
 c1e:	f04a                	sd	s2,32(sp)
 c20:	e852                	sd	s4,16(sp)
 c22:	e456                	sd	s5,8(sp)
 c24:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 c26:	00012797          	auipc	a5,0x12
 c2a:	85a78793          	addi	a5,a5,-1958 # 12480 <base>
 c2e:	00001717          	auipc	a4,0x1
 c32:	40f73523          	sd	a5,1034(a4) # 2038 <freep>
 c36:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 c38:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 c3c:	b7c1                	j	bfc <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 c3e:	6398                	ld	a4,0(a5)
 c40:	e118                	sd	a4,0(a0)
 c42:	a8a9                	j	c9c <malloc+0xd6>
  hp->s.size = nu;
 c44:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 c48:	0541                	addi	a0,a0,16
 c4a:	efbff0ef          	jal	b44 <free>
  return freep;
 c4e:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 c52:	c12d                	beqz	a0,cb4 <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 c54:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 c56:	4798                	lw	a4,8(a5)
 c58:	02977263          	bgeu	a4,s1,c7c <malloc+0xb6>
    if (p == freep)
 c5c:	00093703          	ld	a4,0(s2)
 c60:	853e                	mv	a0,a5
 c62:	fef719e3          	bne	a4,a5,c54 <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 c66:	8552                	mv	a0,s4
 c68:	a17ff0ef          	jal	67e <sbrk>
  if (p == SBRK_ERROR)
 c6c:	fd551ce3          	bne	a0,s5,c44 <malloc+0x7e>
        return 0;
 c70:	4501                	li	a0,0
 c72:	7902                	ld	s2,32(sp)
 c74:	6a42                	ld	s4,16(sp)
 c76:	6aa2                	ld	s5,8(sp)
 c78:	6b02                	ld	s6,0(sp)
 c7a:	a03d                	j	ca8 <malloc+0xe2>
 c7c:	7902                	ld	s2,32(sp)
 c7e:	6a42                	ld	s4,16(sp)
 c80:	6aa2                	ld	s5,8(sp)
 c82:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 c84:	fae48de3          	beq	s1,a4,c3e <malloc+0x78>
        p->s.size -= nunits;
 c88:	4137073b          	subw	a4,a4,s3
 c8c:	c798                	sw	a4,8(a5)
        p += p->s.size;
 c8e:	02071693          	slli	a3,a4,0x20
 c92:	01c6d713          	srli	a4,a3,0x1c
 c96:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 c98:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 c9c:	00001717          	auipc	a4,0x1
 ca0:	38a73e23          	sd	a0,924(a4) # 2038 <freep>
      return (void *)(p + 1);
 ca4:	01078513          	addi	a0,a5,16
  }
}
 ca8:	70e2                	ld	ra,56(sp)
 caa:	7442                	ld	s0,48(sp)
 cac:	74a2                	ld	s1,40(sp)
 cae:	69e2                	ld	s3,24(sp)
 cb0:	6121                	addi	sp,sp,64
 cb2:	8082                	ret
 cb4:	7902                	ld	s2,32(sp)
 cb6:	6a42                	ld	s4,16(sp)
 cb8:	6aa2                	ld	s5,8(sp)
 cba:	6b02                	ld	s6,0(sp)
 cbc:	b7f5                	j	ca8 <malloc+0xe2>
