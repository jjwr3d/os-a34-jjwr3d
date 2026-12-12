
user/_ls:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <fmtname>:
#include "kernel/fs.h"
#include "kernel/fcntl.h"

char *
fmtname(char *path)
{
   0:	7179                	addi	sp,sp,-48
   2:	f406                	sd	ra,40(sp)
   4:	f022                	sd	s0,32(sp)
   6:	ec26                	sd	s1,24(sp)
   8:	1800                	addi	s0,sp,48
   a:	84aa                	mv	s1,a0
  static char buf[DIRSIZ + 1];
  char *p;

  // Find first character after last slash.
  for (p = path + strlen(path); p >= path && *p != '/'; p--)
   c:	626000ef          	jal	632 <strlen>
  10:	02051793          	slli	a5,a0,0x20
  14:	9381                	srli	a5,a5,0x20
  16:	97a6                	add	a5,a5,s1
  18:	02f00693          	li	a3,47
  1c:	0097e963          	bltu	a5,s1,2e <fmtname+0x2e>
  20:	0007c703          	lbu	a4,0(a5)
  24:	00d70563          	beq	a4,a3,2e <fmtname+0x2e>
  28:	17fd                	addi	a5,a5,-1
  2a:	fe97fbe3          	bgeu	a5,s1,20 <fmtname+0x20>
    ;
  p++;
  2e:	00178493          	addi	s1,a5,1

  // Return blank-padded name.
  if (strlen(p) >= DIRSIZ)
  32:	8526                	mv	a0,s1
  34:	5fe000ef          	jal	632 <strlen>
  38:	2501                	sext.w	a0,a0
  3a:	47b5                	li	a5,13
  3c:	00a7f863          	bgeu	a5,a0,4c <fmtname+0x4c>
    return p;
  memmove(buf, p, strlen(p));
  memset(buf + strlen(p), ' ', DIRSIZ - strlen(p));
  buf[sizeof(buf) - 1] = '\0';
  return buf;
}
  40:	8526                	mv	a0,s1
  42:	70a2                	ld	ra,40(sp)
  44:	7402                	ld	s0,32(sp)
  46:	64e2                	ld	s1,24(sp)
  48:	6145                	addi	sp,sp,48
  4a:	8082                	ret
  4c:	e84a                	sd	s2,16(sp)
  4e:	e44e                	sd	s3,8(sp)
  memmove(buf, p, strlen(p));
  50:	8526                	mv	a0,s1
  52:	5e0000ef          	jal	632 <strlen>
  56:	00002997          	auipc	s3,0x2
  5a:	fba98993          	addi	s3,s3,-70 # 2010 <buf.0>
  5e:	0005061b          	sext.w	a2,a0
  62:	85a6                	mv	a1,s1
  64:	854e                	mv	a0,s3
  66:	72e000ef          	jal	794 <memmove>
  memset(buf + strlen(p), ' ', DIRSIZ - strlen(p));
  6a:	8526                	mv	a0,s1
  6c:	5c6000ef          	jal	632 <strlen>
  70:	0005091b          	sext.w	s2,a0
  74:	8526                	mv	a0,s1
  76:	5bc000ef          	jal	632 <strlen>
  7a:	1902                	slli	s2,s2,0x20
  7c:	02095913          	srli	s2,s2,0x20
  80:	4639                	li	a2,14
  82:	9e09                	subw	a2,a2,a0
  84:	02000593          	li	a1,32
  88:	01298533          	add	a0,s3,s2
  8c:	5d0000ef          	jal	65c <memset>
  buf[sizeof(buf) - 1] = '\0';
  90:	00098723          	sb	zero,14(s3)
  return buf;
  94:	84ce                	mv	s1,s3
  96:	6942                	ld	s2,16(sp)
  98:	69a2                	ld	s3,8(sp)
  9a:	b75d                	j	40 <fmtname+0x40>

000000000000009c <ls>:

void
ls(char *path)
{
  9c:	d9010113          	addi	sp,sp,-624
  a0:	26113423          	sd	ra,616(sp)
  a4:	26813023          	sd	s0,608(sp)
  a8:	25213823          	sd	s2,592(sp)
  ac:	1c80                	addi	s0,sp,624
  ae:	892a                	mv	s2,a0
  char buf[512], *p;
  int fd;
  struct dirent de;
  struct stat st;

  if ((fd = open(path, O_RDONLY)) < 0) {
  b0:	4581                	li	a1,0
  b2:	7fc000ef          	jal	8ae <open>
  b6:	06054363          	bltz	a0,11c <ls+0x80>
  ba:	24913c23          	sd	s1,600(sp)
  be:	84aa                	mv	s1,a0
    fprintf(2, "ls: cannot open %s\n", path);
    return;
  }

  if (fstat(fd, &st) < 0) {
  c0:	d9840593          	addi	a1,s0,-616
  c4:	003000ef          	jal	8c6 <fstat>
  c8:	06054363          	bltz	a0,12e <ls+0x92>
    fprintf(2, "ls: cannot stat %s\n", path);
    close(fd);
    return;
  }

  switch (st.type) {
  cc:	da041783          	lh	a5,-608(s0)
  d0:	4705                	li	a4,1
  d2:	06e78c63          	beq	a5,a4,14a <ls+0xae>
  d6:	37f9                	addiw	a5,a5,-2
  d8:	17c2                	slli	a5,a5,0x30
  da:	93c1                	srli	a5,a5,0x30
  dc:	02f76263          	bltu	a4,a5,100 <ls+0x64>
  case T_DEVICE:
  case T_FILE:
    printf("%s %d %d %d\n", fmtname(path), st.type, st.ino, (int)st.size);
  e0:	854a                	mv	a0,s2
  e2:	f1fff0ef          	jal	0 <fmtname>
  e6:	85aa                	mv	a1,a0
  e8:	da842703          	lw	a4,-600(s0)
  ec:	d9c42683          	lw	a3,-612(s0)
  f0:	da041603          	lh	a2,-608(s0)
  f4:	00001517          	auipc	a0,0x1
  f8:	dbc50513          	addi	a0,a0,-580 # eb0 <malloc+0x12e>
  fc:	3d3000ef          	jal	cce <printf>
      }
      printf("%s %d %d %d\n", fmtname(buf), st.type, st.ino, (int)st.size);
    }
    break;
  }
  close(fd);
 100:	8526                	mv	a0,s1
 102:	794000ef          	jal	896 <close>
 106:	25813483          	ld	s1,600(sp)
}
 10a:	26813083          	ld	ra,616(sp)
 10e:	26013403          	ld	s0,608(sp)
 112:	25013903          	ld	s2,592(sp)
 116:	27010113          	addi	sp,sp,624
 11a:	8082                	ret
    fprintf(2, "ls: cannot open %s\n", path);
 11c:	864a                	mv	a2,s2
 11e:	00001597          	auipc	a1,0x1
 122:	d6258593          	addi	a1,a1,-670 # e80 <malloc+0xfe>
 126:	4509                	li	a0,2
 128:	37d000ef          	jal	ca4 <fprintf>
    return;
 12c:	bff9                	j	10a <ls+0x6e>
    fprintf(2, "ls: cannot stat %s\n", path);
 12e:	864a                	mv	a2,s2
 130:	00001597          	auipc	a1,0x1
 134:	d6858593          	addi	a1,a1,-664 # e98 <malloc+0x116>
 138:	4509                	li	a0,2
 13a:	36b000ef          	jal	ca4 <fprintf>
    close(fd);
 13e:	8526                	mv	a0,s1
 140:	756000ef          	jal	896 <close>
    return;
 144:	25813483          	ld	s1,600(sp)
 148:	b7c9                	j	10a <ls+0x6e>
    if (strlen(path) + 1 + DIRSIZ + 1 > sizeof buf) {
 14a:	854a                	mv	a0,s2
 14c:	4e6000ef          	jal	632 <strlen>
 150:	2541                	addiw	a0,a0,16
 152:	20000793          	li	a5,512
 156:	00a7f963          	bgeu	a5,a0,168 <ls+0xcc>
      printf("ls: path too long\n");
 15a:	00001517          	auipc	a0,0x1
 15e:	d6650513          	addi	a0,a0,-666 # ec0 <malloc+0x13e>
 162:	36d000ef          	jal	cce <printf>
      break;
 166:	bf69                	j	100 <ls+0x64>
 168:	25313423          	sd	s3,584(sp)
 16c:	25413023          	sd	s4,576(sp)
 170:	23513c23          	sd	s5,568(sp)
    strcpy(buf, path);
 174:	85ca                	mv	a1,s2
 176:	dc040513          	addi	a0,s0,-576
 17a:	470000ef          	jal	5ea <strcpy>
    p = buf + strlen(buf);
 17e:	dc040513          	addi	a0,s0,-576
 182:	4b0000ef          	jal	632 <strlen>
 186:	1502                	slli	a0,a0,0x20
 188:	9101                	srli	a0,a0,0x20
 18a:	dc040793          	addi	a5,s0,-576
 18e:	00a78933          	add	s2,a5,a0
    *p++ = '/';
 192:	00190993          	addi	s3,s2,1
 196:	02f00793          	li	a5,47
 19a:	00f90023          	sb	a5,0(s2)
      printf("%s %d %d %d\n", fmtname(buf), st.type, st.ino, (int)st.size);
 19e:	00001a17          	auipc	s4,0x1
 1a2:	d12a0a13          	addi	s4,s4,-750 # eb0 <malloc+0x12e>
        printf("ls: cannot stat %s\n", buf);
 1a6:	00001a97          	auipc	s5,0x1
 1aa:	cf2a8a93          	addi	s5,s5,-782 # e98 <malloc+0x116>
    while (read(fd, &de, sizeof(de)) == sizeof(de)) {
 1ae:	a031                	j	1ba <ls+0x11e>
        printf("ls: cannot stat %s\n", buf);
 1b0:	dc040593          	addi	a1,s0,-576
 1b4:	8556                	mv	a0,s5
 1b6:	319000ef          	jal	cce <printf>
    while (read(fd, &de, sizeof(de)) == sizeof(de)) {
 1ba:	4641                	li	a2,16
 1bc:	db040593          	addi	a1,s0,-592
 1c0:	8526                	mv	a0,s1
 1c2:	6c4000ef          	jal	886 <read>
 1c6:	47c1                	li	a5,16
 1c8:	04f51463          	bne	a0,a5,210 <ls+0x174>
      if (de.inum == 0)
 1cc:	db045783          	lhu	a5,-592(s0)
 1d0:	d7ed                	beqz	a5,1ba <ls+0x11e>
      memmove(p, de.name, DIRSIZ);
 1d2:	4639                	li	a2,14
 1d4:	db240593          	addi	a1,s0,-590
 1d8:	854e                	mv	a0,s3
 1da:	5ba000ef          	jal	794 <memmove>
      p[DIRSIZ] = 0;
 1de:	000907a3          	sb	zero,15(s2)
      if (stat(buf, &st) < 0) {
 1e2:	d9840593          	addi	a1,s0,-616
 1e6:	dc040513          	addi	a0,s0,-576
 1ea:	528000ef          	jal	712 <stat>
 1ee:	fc0541e3          	bltz	a0,1b0 <ls+0x114>
      printf("%s %d %d %d\n", fmtname(buf), st.type, st.ino, (int)st.size);
 1f2:	dc040513          	addi	a0,s0,-576
 1f6:	e0bff0ef          	jal	0 <fmtname>
 1fa:	85aa                	mv	a1,a0
 1fc:	da842703          	lw	a4,-600(s0)
 200:	d9c42683          	lw	a3,-612(s0)
 204:	da041603          	lh	a2,-608(s0)
 208:	8552                	mv	a0,s4
 20a:	2c5000ef          	jal	cce <printf>
 20e:	b775                	j	1ba <ls+0x11e>
 210:	24813983          	ld	s3,584(sp)
 214:	24013a03          	ld	s4,576(sp)
 218:	23813a83          	ld	s5,568(sp)
 21c:	b5d5                	j	100 <ls+0x64>

000000000000021e <main>:

int
main(int argc, char *argv[])
{
 21e:	1101                	addi	sp,sp,-32
 220:	ec06                	sd	ra,24(sp)
 222:	e822                	sd	s0,16(sp)
 224:	1000                	addi	s0,sp,32
  int i;

  if (argc < 2) {
 226:	4785                	li	a5,1
 228:	02a7d763          	bge	a5,a0,256 <main+0x38>
 22c:	e426                	sd	s1,8(sp)
 22e:	e04a                	sd	s2,0(sp)
 230:	00858493          	addi	s1,a1,8
 234:	ffe5091b          	addiw	s2,a0,-2
 238:	02091793          	slli	a5,s2,0x20
 23c:	01d7d913          	srli	s2,a5,0x1d
 240:	05c1                	addi	a1,a1,16
 242:	992e                	add	s2,s2,a1
    ls(".");
    exit(0);
  }
  for (i = 1; i < argc; i++)
    ls(argv[i]);
 244:	6088                	ld	a0,0(s1)
 246:	e57ff0ef          	jal	9c <ls>
  for (i = 1; i < argc; i++)
 24a:	04a1                	addi	s1,s1,8
 24c:	ff249ce3          	bne	s1,s2,244 <main+0x26>
  exit(0);
 250:	4501                	li	a0,0
 252:	61c000ef          	jal	86e <exit>
 256:	e426                	sd	s1,8(sp)
 258:	e04a                	sd	s2,0(sp)
    ls(".");
 25a:	00001517          	auipc	a0,0x1
 25e:	c7e50513          	addi	a0,a0,-898 # ed8 <malloc+0x156>
 262:	e3bff0ef          	jal	9c <ls>
    exit(0);
 266:	4501                	li	a0,0
 268:	606000ef          	jal	86e <exit>

000000000000026c <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
 26c:	1141                	addi	sp,sp,-16
 26e:	e422                	sd	s0,8(sp)
 270:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
 272:	00004797          	auipc	a5,0x4
 276:	e207ab23          	sw	zero,-458(a5) # 40a8 <threads+0x2088>
 27a:	00006797          	auipc	a5,0x6
 27e:	ea07ab23          	sw	zero,-330(a5) # 6130 <threads+0x4110>
 282:	00008797          	auipc	a5,0x8
 286:	f207ab23          	sw	zero,-202(a5) # 81b8 <threads+0x6198>
 28a:	0000a797          	auipc	a5,0xa
 28e:	fa07ab23          	sw	zero,-74(a5) # a240 <threads+0x8220>
 292:	0000c797          	auipc	a5,0xc
 296:	0207ab23          	sw	zero,54(a5) # c2c8 <threads+0xa2a8>
 29a:	0000e797          	auipc	a5,0xe
 29e:	0a07ab23          	sw	zero,182(a5) # e350 <threads+0xc330>
 2a2:	00010797          	auipc	a5,0x10
 2a6:	1207ab23          	sw	zero,310(a5) # 103d8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
 2aa:	4785                	li	a5,1
 2ac:	00002717          	auipc	a4,0x2
 2b0:	d6f72a23          	sw	a5,-652(a4) # 2020 <threads>
  current_tid = 0;
 2b4:	00002797          	auipc	a5,0x2
 2b8:	d407a623          	sw	zero,-692(a5) # 2000 <current_tid>
}
 2bc:	6422                	ld	s0,8(sp)
 2be:	0141                	addi	sp,sp,16
 2c0:	8082                	ret

00000000000002c2 <thread_self>:

int
thread_self(void)
{
 2c2:	1141                	addi	sp,sp,-16
 2c4:	e422                	sd	s0,8(sp)
 2c6:	0800                	addi	s0,sp,16
  return current_tid;
}
 2c8:	00002517          	auipc	a0,0x2
 2cc:	d3852503          	lw	a0,-712(a0) # 2000 <current_tid>
 2d0:	6422                	ld	s0,8(sp)
 2d2:	0141                	addi	sp,sp,16
 2d4:	8082                	ret

00000000000002d6 <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
 2d6:	7139                	addi	sp,sp,-64
 2d8:	fc06                	sd	ra,56(sp)
 2da:	f822                	sd	s0,48(sp)
 2dc:	f426                	sd	s1,40(sp)
 2de:	f04a                	sd	s2,32(sp)
 2e0:	ec4e                	sd	s3,24(sp)
 2e2:	e852                	sd	s4,16(sp)
 2e4:	e456                	sd	s5,8(sp)
 2e6:	e05a                	sd	s6,0(sp)
 2e8:	0080                	addi	s0,sp,64
 2ea:	8aaa                	mv	s5,a0
 2ec:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
 2ee:	00004797          	auipc	a5,0x4
 2f2:	dba78793          	addi	a5,a5,-582 # 40a8 <threads+0x2088>
 2f6:	4485                	li	s1,1
 2f8:	6689                	lui	a3,0x2
 2fa:	08868693          	addi	a3,a3,136 # 2088 <threads+0x68>
 2fe:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
 300:	4398                	lw	a4,0(a5)
 302:	c719                	beqz	a4,310 <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
 304:	2485                	addiw	s1,s1,1
 306:	97b6                	add	a5,a5,a3
 308:	fec49ce3          	bne	s1,a2,300 <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 30c:	54fd                	li	s1,-1
 30e:	a0b9                	j	35c <thread_create+0x86>
  if (tid < 0) {
 310:	0604c163          	bltz	s1,372 <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 314:	6989                	lui	s3,0x2
 316:	08898993          	addi	s3,s3,136 # 2088 <threads+0x68>
 31a:	03348933          	mul	s2,s1,s3
 31e:	00890513          	addi	a0,s2,8
 322:	00002a17          	auipc	s4,0x2
 326:	cfea0a13          	addi	s4,s4,-770 # 2020 <threads>
 32a:	07000613          	li	a2,112
 32e:	4581                	li	a1,0
 330:	9552                	add	a0,a0,s4
 332:	32a000ef          	jal	65c <memset>
  t->fn = fn;
 336:	012a07b3          	add	a5,s4,s2
 33a:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 33e:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 342:	994e                	add	s2,s2,s3
 344:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 346:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 34a:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 34e:	00000717          	auipc	a4,0x0
 352:	12070713          	addi	a4,a4,288 # 46e <thread_entry>
 356:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 358:	4709                	li	a4,2
 35a:	c398                	sw	a4,0(a5)

  return tid;
}
 35c:	8526                	mv	a0,s1
 35e:	70e2                	ld	ra,56(sp)
 360:	7442                	ld	s0,48(sp)
 362:	74a2                	ld	s1,40(sp)
 364:	7902                	ld	s2,32(sp)
 366:	69e2                	ld	s3,24(sp)
 368:	6a42                	ld	s4,16(sp)
 36a:	6aa2                	ld	s5,8(sp)
 36c:	6b02                	ld	s6,0(sp)
 36e:	6121                	addi	sp,sp,64
 370:	8082                	ret
    return -1;
 372:	54fd                	li	s1,-1
 374:	b7e5                	j	35c <thread_create+0x86>

0000000000000376 <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 376:	00002817          	auipc	a6,0x2
 37a:	c8a82803          	lw	a6,-886(a6) # 2000 <current_tid>
 37e:	0018071b          	addiw	a4,a6,1
 382:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 386:	00002897          	auipc	a7,0x2
 38a:	c9a88893          	addi	a7,a7,-870 # 2020 <threads>
 38e:	6609                	lui	a2,0x2
 390:	08860613          	addi	a2,a2,136 # 2088 <threads+0x68>
 394:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 396:	41f7569b          	sraiw	a3,a4,0x1f
 39a:	01d6d69b          	srliw	a3,a3,0x1d
 39e:	00e687bb          	addw	a5,a3,a4
 3a2:	8b9d                	andi	a5,a5,7
 3a4:	9f95                	subw	a5,a5,a3
 3a6:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 3aa:	02c586b3          	mul	a3,a1,a2
 3ae:	96c6                	add	a3,a3,a7
 3b0:	4294                	lw	a3,0(a3)
 3b2:	00a68663          	beq	a3,a0,3be <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 3b6:	2705                	addiw	a4,a4,1
 3b8:	fc671fe3          	bne	a4,t1,396 <thread_yield+0x20>
 3bc:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 3be:	0605ce63          	bltz	a1,43a <thread_yield+0xc4>
{
 3c2:	1141                	addi	sp,sp,-16
 3c4:	e406                	sd	ra,8(sp)
 3c6:	e022                	sd	s0,0(sp)
 3c8:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 3ca:	6709                	lui	a4,0x2
 3cc:	08870713          	addi	a4,a4,136 # 2088 <threads+0x68>
 3d0:	02e80733          	mul	a4,a6,a4
 3d4:	00002697          	auipc	a3,0x2
 3d8:	c4c68693          	addi	a3,a3,-948 # 2020 <threads>
 3dc:	9736                	add	a4,a4,a3
 3de:	4314                	lw	a3,0(a4)
 3e0:	4705                	li	a4,1
 3e2:	02e68f63          	beq	a3,a4,420 <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 3e6:	00002517          	auipc	a0,0x2
 3ea:	c3a50513          	addi	a0,a0,-966 # 2020 <threads>
 3ee:	6709                	lui	a4,0x2
 3f0:	08870713          	addi	a4,a4,136 # 2088 <threads+0x68>
 3f4:	02e585b3          	mul	a1,a1,a4
 3f8:	00b506b3          	add	a3,a0,a1
 3fc:	4605                	li	a2,1
 3fe:	c290                	sw	a2,0(a3)
  current_tid = next;
 400:	00002697          	auipc	a3,0x2
 404:	c0f6a023          	sw	a5,-1024(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 408:	05a1                	addi	a1,a1,8
 40a:	02e80833          	mul	a6,a6,a4
 40e:	0821                	addi	a6,a6,8
 410:	95aa                	add	a1,a1,a0
 412:	9542                	add	a0,a0,a6
 414:	15c000ef          	jal	570 <thread_switch>
}
 418:	60a2                	ld	ra,8(sp)
 41a:	6402                	ld	s0,0(sp)
 41c:	0141                	addi	sp,sp,16
 41e:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 420:	6709                	lui	a4,0x2
 422:	08870713          	addi	a4,a4,136 # 2088 <threads+0x68>
 426:	02e80733          	mul	a4,a6,a4
 42a:	00002697          	auipc	a3,0x2
 42e:	bf668693          	addi	a3,a3,-1034 # 2020 <threads>
 432:	9736                	add	a4,a4,a3
 434:	4689                	li	a3,2
 436:	c314                	sw	a3,0(a4)
 438:	b77d                	j	3e6 <thread_yield+0x70>
 43a:	8082                	ret

000000000000043c <thread_exit>:

void
thread_exit(void)
{
 43c:	1141                	addi	sp,sp,-16
 43e:	e406                	sd	ra,8(sp)
 440:	e022                	sd	s0,0(sp)
 442:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 444:	00002717          	auipc	a4,0x2
 448:	bbc72703          	lw	a4,-1092(a4) # 2000 <current_tid>
 44c:	6789                	lui	a5,0x2
 44e:	08878793          	addi	a5,a5,136 # 2088 <threads+0x68>
 452:	02f70733          	mul	a4,a4,a5
 456:	00002797          	auipc	a5,0x2
 45a:	bca78793          	addi	a5,a5,-1078 # 2020 <threads>
 45e:	97ba                	add	a5,a5,a4
 460:	470d                	li	a4,3
 462:	c398                	sw	a4,0(a5)
  thread_yield();
 464:	f13ff0ef          	jal	376 <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 468:	4501                	li	a0,0
 46a:	404000ef          	jal	86e <exit>

000000000000046e <thread_entry>:
{
 46e:	1141                	addi	sp,sp,-16
 470:	e406                	sd	ra,8(sp)
 472:	e022                	sd	s0,0(sp)
 474:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 476:	00002717          	auipc	a4,0x2
 47a:	b8a72703          	lw	a4,-1142(a4) # 2000 <current_tid>
  t->fn(t->arg);
 47e:	6789                	lui	a5,0x2
 480:	08878793          	addi	a5,a5,136 # 2088 <threads+0x68>
 484:	02f70733          	mul	a4,a4,a5
 488:	00002797          	auipc	a5,0x2
 48c:	b9878793          	addi	a5,a5,-1128 # 2020 <threads>
 490:	97ba                	add	a5,a5,a4
 492:	7fb8                	ld	a4,120(a5)
 494:	63c8                	ld	a0,128(a5)
 496:	9702                	jalr	a4
  thread_exit();
 498:	fa5ff0ef          	jal	43c <thread_exit>

000000000000049c <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 49c:	479d                	li	a5,7
 49e:	08a7e363          	bltu	a5,a0,524 <thread_join+0x88>
{
 4a2:	7179                	addi	sp,sp,-48
 4a4:	f406                	sd	ra,40(sp)
 4a6:	f022                	sd	s0,32(sp)
 4a8:	e44e                	sd	s3,8(sp)
 4aa:	1800                	addi	s0,sp,48
 4ac:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 4ae:	00002797          	auipc	a5,0x2
 4b2:	b527a783          	lw	a5,-1198(a5) # 2000 <current_tid>
 4b6:	06a78963          	beq	a5,a0,528 <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 4ba:	6789                	lui	a5,0x2
 4bc:	08878793          	addi	a5,a5,136 # 2088 <threads+0x68>
 4c0:	02f507b3          	mul	a5,a0,a5
 4c4:	00002717          	auipc	a4,0x2
 4c8:	b5c70713          	addi	a4,a4,-1188 # 2020 <threads>
 4cc:	97ba                	add	a5,a5,a4
 4ce:	439c                	lw	a5,0(a5)
 4d0:	cfb1                	beqz	a5,52c <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 4d2:	470d                	li	a4,3
 4d4:	02e78663          	beq	a5,a4,500 <thread_join+0x64>
 4d8:	ec26                	sd	s1,24(sp)
 4da:	e84a                	sd	s2,16(sp)
 4dc:	6789                	lui	a5,0x2
 4de:	08878793          	addi	a5,a5,136 # 2088 <threads+0x68>
 4e2:	02f507b3          	mul	a5,a0,a5
 4e6:	00002497          	auipc	s1,0x2
 4ea:	b3a48493          	addi	s1,s1,-1222 # 2020 <threads>
 4ee:	94be                	add	s1,s1,a5
 4f0:	490d                	li	s2,3
    thread_yield();
 4f2:	e85ff0ef          	jal	376 <thread_yield>
  while (threads[tid].state != T_EXITED) {
 4f6:	409c                	lw	a5,0(s1)
 4f8:	ff279de3          	bne	a5,s2,4f2 <thread_join+0x56>
 4fc:	64e2                	ld	s1,24(sp)
 4fe:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 500:	6789                	lui	a5,0x2
 502:	08878793          	addi	a5,a5,136 # 2088 <threads+0x68>
 506:	02f989b3          	mul	s3,s3,a5
 50a:	00002797          	auipc	a5,0x2
 50e:	b1678793          	addi	a5,a5,-1258 # 2020 <threads>
 512:	97ce                	add	a5,a5,s3
 514:	0007a023          	sw	zero,0(a5)
  return 0;
 518:	4501                	li	a0,0
}
 51a:	70a2                	ld	ra,40(sp)
 51c:	7402                	ld	s0,32(sp)
 51e:	69a2                	ld	s3,8(sp)
 520:	6145                	addi	sp,sp,48
 522:	8082                	ret
    return -1;
 524:	557d                	li	a0,-1
}
 526:	8082                	ret
    return -1;
 528:	557d                	li	a0,-1
 52a:	bfc5                	j	51a <thread_join+0x7e>
    return -1;
 52c:	557d                	li	a0,-1
 52e:	b7f5                	j	51a <thread_join+0x7e>

0000000000000530 <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 530:	1101                	addi	sp,sp,-32
 532:	ec06                	sd	ra,24(sp)
 534:	e822                	sd	s0,16(sp)
 536:	e426                	sd	s1,8(sp)
 538:	e04a                	sd	s2,0(sp)
 53a:	1000                	addi	s0,sp,32
 53c:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 53e:	4905                	li	s2,1
 540:	a019                	j	546 <mutex_lock+0x16>
    thread_yield();
 542:	e35ff0ef          	jal	376 <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 546:	87ca                	mv	a5,s2
 548:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 54c:	2781                	sext.w	a5,a5
 54e:	fbf5                	bnez	a5,542 <mutex_lock+0x12>
  }
}
 550:	60e2                	ld	ra,24(sp)
 552:	6442                	ld	s0,16(sp)
 554:	64a2                	ld	s1,8(sp)
 556:	6902                	ld	s2,0(sp)
 558:	6105                	addi	sp,sp,32
 55a:	8082                	ret

000000000000055c <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 55c:	1141                	addi	sp,sp,-16
 55e:	e422                	sd	s0,8(sp)
 560:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 562:	0310000f          	fence	rw,w
 566:	00052023          	sw	zero,0(a0)
}
 56a:	6422                	ld	s0,8(sp)
 56c:	0141                	addi	sp,sp,16
 56e:	8082                	ret

0000000000000570 <thread_switch>:
 570:	00153023          	sd	ra,0(a0)
 574:	00253423          	sd	sp,8(a0)
 578:	e900                	sd	s0,16(a0)
 57a:	ed04                	sd	s1,24(a0)
 57c:	03253023          	sd	s2,32(a0)
 580:	03353423          	sd	s3,40(a0)
 584:	03453823          	sd	s4,48(a0)
 588:	03553c23          	sd	s5,56(a0)
 58c:	05653023          	sd	s6,64(a0)
 590:	05753423          	sd	s7,72(a0)
 594:	05853823          	sd	s8,80(a0)
 598:	05953c23          	sd	s9,88(a0)
 59c:	07a53023          	sd	s10,96(a0)
 5a0:	07b53423          	sd	s11,104(a0)
 5a4:	0005b083          	ld	ra,0(a1)
 5a8:	0085b103          	ld	sp,8(a1)
 5ac:	6980                	ld	s0,16(a1)
 5ae:	6d84                	ld	s1,24(a1)
 5b0:	0205b903          	ld	s2,32(a1)
 5b4:	0285b983          	ld	s3,40(a1)
 5b8:	0305ba03          	ld	s4,48(a1)
 5bc:	0385ba83          	ld	s5,56(a1)
 5c0:	0405bb03          	ld	s6,64(a1)
 5c4:	0485bb83          	ld	s7,72(a1)
 5c8:	0505bc03          	ld	s8,80(a1)
 5cc:	0585bc83          	ld	s9,88(a1)
 5d0:	0605bd03          	ld	s10,96(a1)
 5d4:	0685bd83          	ld	s11,104(a1)
 5d8:	8082                	ret

00000000000005da <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 5da:	1141                	addi	sp,sp,-16
 5dc:	e406                	sd	ra,8(sp)
 5de:	e022                	sd	s0,0(sp)
 5e0:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 5e2:	c3dff0ef          	jal	21e <main>
  exit(r);
 5e6:	288000ef          	jal	86e <exit>

00000000000005ea <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 5ea:	1141                	addi	sp,sp,-16
 5ec:	e422                	sd	s0,8(sp)
 5ee:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 5f0:	87aa                	mv	a5,a0
 5f2:	0585                	addi	a1,a1,1
 5f4:	0785                	addi	a5,a5,1
 5f6:	fff5c703          	lbu	a4,-1(a1)
 5fa:	fee78fa3          	sb	a4,-1(a5)
 5fe:	fb75                	bnez	a4,5f2 <strcpy+0x8>
    ;
  return os;
}
 600:	6422                	ld	s0,8(sp)
 602:	0141                	addi	sp,sp,16
 604:	8082                	ret

0000000000000606 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 606:	1141                	addi	sp,sp,-16
 608:	e422                	sd	s0,8(sp)
 60a:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 60c:	00054783          	lbu	a5,0(a0)
 610:	cb91                	beqz	a5,624 <strcmp+0x1e>
 612:	0005c703          	lbu	a4,0(a1)
 616:	00f71763          	bne	a4,a5,624 <strcmp+0x1e>
    p++, q++;
 61a:	0505                	addi	a0,a0,1
 61c:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 61e:	00054783          	lbu	a5,0(a0)
 622:	fbe5                	bnez	a5,612 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 624:	0005c503          	lbu	a0,0(a1)
}
 628:	40a7853b          	subw	a0,a5,a0
 62c:	6422                	ld	s0,8(sp)
 62e:	0141                	addi	sp,sp,16
 630:	8082                	ret

0000000000000632 <strlen>:

uint
strlen(const char *s)
{
 632:	1141                	addi	sp,sp,-16
 634:	e422                	sd	s0,8(sp)
 636:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 638:	00054783          	lbu	a5,0(a0)
 63c:	cf91                	beqz	a5,658 <strlen+0x26>
 63e:	0505                	addi	a0,a0,1
 640:	87aa                	mv	a5,a0
 642:	86be                	mv	a3,a5
 644:	0785                	addi	a5,a5,1
 646:	fff7c703          	lbu	a4,-1(a5)
 64a:	ff65                	bnez	a4,642 <strlen+0x10>
 64c:	40a6853b          	subw	a0,a3,a0
 650:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 652:	6422                	ld	s0,8(sp)
 654:	0141                	addi	sp,sp,16
 656:	8082                	ret
  for (n = 0; s[n]; n++)
 658:	4501                	li	a0,0
 65a:	bfe5                	j	652 <strlen+0x20>

000000000000065c <memset>:

void *
memset(void *dst, int c, uint n)
{
 65c:	1141                	addi	sp,sp,-16
 65e:	e422                	sd	s0,8(sp)
 660:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 662:	ca19                	beqz	a2,678 <memset+0x1c>
 664:	87aa                	mv	a5,a0
 666:	1602                	slli	a2,a2,0x20
 668:	9201                	srli	a2,a2,0x20
 66a:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 66e:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 672:	0785                	addi	a5,a5,1
 674:	fee79de3          	bne	a5,a4,66e <memset+0x12>
  }
  return dst;
}
 678:	6422                	ld	s0,8(sp)
 67a:	0141                	addi	sp,sp,16
 67c:	8082                	ret

000000000000067e <strchr>:

char *
strchr(const char *s, char c)
{
 67e:	1141                	addi	sp,sp,-16
 680:	e422                	sd	s0,8(sp)
 682:	0800                	addi	s0,sp,16
  for (; *s; s++)
 684:	00054783          	lbu	a5,0(a0)
 688:	cb99                	beqz	a5,69e <strchr+0x20>
    if (*s == c)
 68a:	00f58763          	beq	a1,a5,698 <strchr+0x1a>
  for (; *s; s++)
 68e:	0505                	addi	a0,a0,1
 690:	00054783          	lbu	a5,0(a0)
 694:	fbfd                	bnez	a5,68a <strchr+0xc>
      return (char *)s;
  return 0;
 696:	4501                	li	a0,0
}
 698:	6422                	ld	s0,8(sp)
 69a:	0141                	addi	sp,sp,16
 69c:	8082                	ret
  return 0;
 69e:	4501                	li	a0,0
 6a0:	bfe5                	j	698 <strchr+0x1a>

00000000000006a2 <gets>:

char *
gets(char *buf, int max)
{
 6a2:	711d                	addi	sp,sp,-96
 6a4:	ec86                	sd	ra,88(sp)
 6a6:	e8a2                	sd	s0,80(sp)
 6a8:	e4a6                	sd	s1,72(sp)
 6aa:	e0ca                	sd	s2,64(sp)
 6ac:	fc4e                	sd	s3,56(sp)
 6ae:	f852                	sd	s4,48(sp)
 6b0:	f456                	sd	s5,40(sp)
 6b2:	f05a                	sd	s6,32(sp)
 6b4:	ec5e                	sd	s7,24(sp)
 6b6:	1080                	addi	s0,sp,96
 6b8:	8baa                	mv	s7,a0
 6ba:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 6bc:	892a                	mv	s2,a0
 6be:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 6c0:	4aa9                	li	s5,10
 6c2:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 6c4:	89a6                	mv	s3,s1
 6c6:	2485                	addiw	s1,s1,1
 6c8:	0344d663          	bge	s1,s4,6f4 <gets+0x52>
    cc = read(0, &c, 1);
 6cc:	4605                	li	a2,1
 6ce:	faf40593          	addi	a1,s0,-81
 6d2:	4501                	li	a0,0
 6d4:	1b2000ef          	jal	886 <read>
    if (cc < 1)
 6d8:	00a05e63          	blez	a0,6f4 <gets+0x52>
    buf[i++] = c;
 6dc:	faf44783          	lbu	a5,-81(s0)
 6e0:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 6e4:	01578763          	beq	a5,s5,6f2 <gets+0x50>
 6e8:	0905                	addi	s2,s2,1
 6ea:	fd679de3          	bne	a5,s6,6c4 <gets+0x22>
    buf[i++] = c;
 6ee:	89a6                	mv	s3,s1
 6f0:	a011                	j	6f4 <gets+0x52>
 6f2:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 6f4:	99de                	add	s3,s3,s7
 6f6:	00098023          	sb	zero,0(s3)
  return buf;
}
 6fa:	855e                	mv	a0,s7
 6fc:	60e6                	ld	ra,88(sp)
 6fe:	6446                	ld	s0,80(sp)
 700:	64a6                	ld	s1,72(sp)
 702:	6906                	ld	s2,64(sp)
 704:	79e2                	ld	s3,56(sp)
 706:	7a42                	ld	s4,48(sp)
 708:	7aa2                	ld	s5,40(sp)
 70a:	7b02                	ld	s6,32(sp)
 70c:	6be2                	ld	s7,24(sp)
 70e:	6125                	addi	sp,sp,96
 710:	8082                	ret

0000000000000712 <stat>:

int
stat(const char *n, struct stat *st)
{
 712:	1101                	addi	sp,sp,-32
 714:	ec06                	sd	ra,24(sp)
 716:	e822                	sd	s0,16(sp)
 718:	e04a                	sd	s2,0(sp)
 71a:	1000                	addi	s0,sp,32
 71c:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 71e:	4581                	li	a1,0
 720:	18e000ef          	jal	8ae <open>
  if (fd < 0)
 724:	02054263          	bltz	a0,748 <stat+0x36>
 728:	e426                	sd	s1,8(sp)
 72a:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 72c:	85ca                	mv	a1,s2
 72e:	198000ef          	jal	8c6 <fstat>
 732:	892a                	mv	s2,a0
  close(fd);
 734:	8526                	mv	a0,s1
 736:	160000ef          	jal	896 <close>
  return r;
 73a:	64a2                	ld	s1,8(sp)
}
 73c:	854a                	mv	a0,s2
 73e:	60e2                	ld	ra,24(sp)
 740:	6442                	ld	s0,16(sp)
 742:	6902                	ld	s2,0(sp)
 744:	6105                	addi	sp,sp,32
 746:	8082                	ret
    return -1;
 748:	597d                	li	s2,-1
 74a:	bfcd                	j	73c <stat+0x2a>

000000000000074c <atoi>:

int
atoi(const char *s)
{
 74c:	1141                	addi	sp,sp,-16
 74e:	e422                	sd	s0,8(sp)
 750:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 752:	00054683          	lbu	a3,0(a0)
 756:	fd06879b          	addiw	a5,a3,-48
 75a:	0ff7f793          	zext.b	a5,a5
 75e:	4625                	li	a2,9
 760:	02f66863          	bltu	a2,a5,790 <atoi+0x44>
 764:	872a                	mv	a4,a0
  n = 0;
 766:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 768:	0705                	addi	a4,a4,1
 76a:	0025179b          	slliw	a5,a0,0x2
 76e:	9fa9                	addw	a5,a5,a0
 770:	0017979b          	slliw	a5,a5,0x1
 774:	9fb5                	addw	a5,a5,a3
 776:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 77a:	00074683          	lbu	a3,0(a4)
 77e:	fd06879b          	addiw	a5,a3,-48
 782:	0ff7f793          	zext.b	a5,a5
 786:	fef671e3          	bgeu	a2,a5,768 <atoi+0x1c>
  return n;
}
 78a:	6422                	ld	s0,8(sp)
 78c:	0141                	addi	sp,sp,16
 78e:	8082                	ret
  n = 0;
 790:	4501                	li	a0,0
 792:	bfe5                	j	78a <atoi+0x3e>

0000000000000794 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 794:	1141                	addi	sp,sp,-16
 796:	e422                	sd	s0,8(sp)
 798:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 79a:	02b57463          	bgeu	a0,a1,7c2 <memmove+0x2e>
    while (n-- > 0)
 79e:	00c05f63          	blez	a2,7bc <memmove+0x28>
 7a2:	1602                	slli	a2,a2,0x20
 7a4:	9201                	srli	a2,a2,0x20
 7a6:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 7aa:	872a                	mv	a4,a0
      *dst++ = *src++;
 7ac:	0585                	addi	a1,a1,1
 7ae:	0705                	addi	a4,a4,1
 7b0:	fff5c683          	lbu	a3,-1(a1)
 7b4:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 7b8:	fef71ae3          	bne	a4,a5,7ac <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 7bc:	6422                	ld	s0,8(sp)
 7be:	0141                	addi	sp,sp,16
 7c0:	8082                	ret
    dst += n;
 7c2:	00c50733          	add	a4,a0,a2
    src += n;
 7c6:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 7c8:	fec05ae3          	blez	a2,7bc <memmove+0x28>
 7cc:	fff6079b          	addiw	a5,a2,-1
 7d0:	1782                	slli	a5,a5,0x20
 7d2:	9381                	srli	a5,a5,0x20
 7d4:	fff7c793          	not	a5,a5
 7d8:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 7da:	15fd                	addi	a1,a1,-1
 7dc:	177d                	addi	a4,a4,-1
 7de:	0005c683          	lbu	a3,0(a1)
 7e2:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 7e6:	fee79ae3          	bne	a5,a4,7da <memmove+0x46>
 7ea:	bfc9                	j	7bc <memmove+0x28>

00000000000007ec <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 7ec:	1141                	addi	sp,sp,-16
 7ee:	e422                	sd	s0,8(sp)
 7f0:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 7f2:	ca05                	beqz	a2,822 <memcmp+0x36>
 7f4:	fff6069b          	addiw	a3,a2,-1
 7f8:	1682                	slli	a3,a3,0x20
 7fa:	9281                	srli	a3,a3,0x20
 7fc:	0685                	addi	a3,a3,1
 7fe:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 800:	00054783          	lbu	a5,0(a0)
 804:	0005c703          	lbu	a4,0(a1)
 808:	00e79863          	bne	a5,a4,818 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 80c:	0505                	addi	a0,a0,1
    p2++;
 80e:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 810:	fed518e3          	bne	a0,a3,800 <memcmp+0x14>
  }
  return 0;
 814:	4501                	li	a0,0
 816:	a019                	j	81c <memcmp+0x30>
      return *p1 - *p2;
 818:	40e7853b          	subw	a0,a5,a4
}
 81c:	6422                	ld	s0,8(sp)
 81e:	0141                	addi	sp,sp,16
 820:	8082                	ret
  return 0;
 822:	4501                	li	a0,0
 824:	bfe5                	j	81c <memcmp+0x30>

0000000000000826 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 826:	1141                	addi	sp,sp,-16
 828:	e406                	sd	ra,8(sp)
 82a:	e022                	sd	s0,0(sp)
 82c:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 82e:	f67ff0ef          	jal	794 <memmove>
}
 832:	60a2                	ld	ra,8(sp)
 834:	6402                	ld	s0,0(sp)
 836:	0141                	addi	sp,sp,16
 838:	8082                	ret

000000000000083a <sbrk>:

char *
sbrk(int n)
{
 83a:	1141                	addi	sp,sp,-16
 83c:	e406                	sd	ra,8(sp)
 83e:	e022                	sd	s0,0(sp)
 840:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 842:	4585                	li	a1,1
 844:	0b2000ef          	jal	8f6 <sys_sbrk>
}
 848:	60a2                	ld	ra,8(sp)
 84a:	6402                	ld	s0,0(sp)
 84c:	0141                	addi	sp,sp,16
 84e:	8082                	ret

0000000000000850 <sbrklazy>:

char *
sbrklazy(int n)
{
 850:	1141                	addi	sp,sp,-16
 852:	e406                	sd	ra,8(sp)
 854:	e022                	sd	s0,0(sp)
 856:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 858:	4589                	li	a1,2
 85a:	09c000ef          	jal	8f6 <sys_sbrk>
}
 85e:	60a2                	ld	ra,8(sp)
 860:	6402                	ld	s0,0(sp)
 862:	0141                	addi	sp,sp,16
 864:	8082                	ret

0000000000000866 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 866:	4885                	li	a7,1
 ecall
 868:	00000073          	ecall
 ret
 86c:	8082                	ret

000000000000086e <exit>:
.global exit
exit:
 li a7, SYS_exit
 86e:	4889                	li	a7,2
 ecall
 870:	00000073          	ecall
 ret
 874:	8082                	ret

0000000000000876 <wait>:
.global wait
wait:
 li a7, SYS_wait
 876:	488d                	li	a7,3
 ecall
 878:	00000073          	ecall
 ret
 87c:	8082                	ret

000000000000087e <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 87e:	4891                	li	a7,4
 ecall
 880:	00000073          	ecall
 ret
 884:	8082                	ret

0000000000000886 <read>:
.global read
read:
 li a7, SYS_read
 886:	4895                	li	a7,5
 ecall
 888:	00000073          	ecall
 ret
 88c:	8082                	ret

000000000000088e <write>:
.global write
write:
 li a7, SYS_write
 88e:	48c1                	li	a7,16
 ecall
 890:	00000073          	ecall
 ret
 894:	8082                	ret

0000000000000896 <close>:
.global close
close:
 li a7, SYS_close
 896:	48d5                	li	a7,21
 ecall
 898:	00000073          	ecall
 ret
 89c:	8082                	ret

000000000000089e <kill>:
.global kill
kill:
 li a7, SYS_kill
 89e:	4899                	li	a7,6
 ecall
 8a0:	00000073          	ecall
 ret
 8a4:	8082                	ret

00000000000008a6 <exec>:
.global exec
exec:
 li a7, SYS_exec
 8a6:	489d                	li	a7,7
 ecall
 8a8:	00000073          	ecall
 ret
 8ac:	8082                	ret

00000000000008ae <open>:
.global open
open:
 li a7, SYS_open
 8ae:	48bd                	li	a7,15
 ecall
 8b0:	00000073          	ecall
 ret
 8b4:	8082                	ret

00000000000008b6 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 8b6:	48c5                	li	a7,17
 ecall
 8b8:	00000073          	ecall
 ret
 8bc:	8082                	ret

00000000000008be <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 8be:	48c9                	li	a7,18
 ecall
 8c0:	00000073          	ecall
 ret
 8c4:	8082                	ret

00000000000008c6 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 8c6:	48a1                	li	a7,8
 ecall
 8c8:	00000073          	ecall
 ret
 8cc:	8082                	ret

00000000000008ce <link>:
.global link
link:
 li a7, SYS_link
 8ce:	48cd                	li	a7,19
 ecall
 8d0:	00000073          	ecall
 ret
 8d4:	8082                	ret

00000000000008d6 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 8d6:	48d1                	li	a7,20
 ecall
 8d8:	00000073          	ecall
 ret
 8dc:	8082                	ret

00000000000008de <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 8de:	48a5                	li	a7,9
 ecall
 8e0:	00000073          	ecall
 ret
 8e4:	8082                	ret

00000000000008e6 <dup>:
.global dup
dup:
 li a7, SYS_dup
 8e6:	48a9                	li	a7,10
 ecall
 8e8:	00000073          	ecall
 ret
 8ec:	8082                	ret

00000000000008ee <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 8ee:	48ad                	li	a7,11
 ecall
 8f0:	00000073          	ecall
 ret
 8f4:	8082                	ret

00000000000008f6 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 8f6:	48b1                	li	a7,12
 ecall
 8f8:	00000073          	ecall
 ret
 8fc:	8082                	ret

00000000000008fe <pause>:
.global pause
pause:
 li a7, SYS_pause
 8fe:	48b5                	li	a7,13
 ecall
 900:	00000073          	ecall
 ret
 904:	8082                	ret

0000000000000906 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 906:	48b9                	li	a7,14
 ecall
 908:	00000073          	ecall
 ret
 90c:	8082                	ret

000000000000090e <sync>:
.global sync
sync:
 li a7, SYS_sync
 90e:	48d9                	li	a7,22
 ecall
 910:	00000073          	ecall
 ret
 914:	8082                	ret

0000000000000916 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 916:	48e5                	li	a7,25
 ecall
 918:	00000073          	ecall
 ret
 91c:	8082                	ret

000000000000091e <trace>:
.global trace
trace:
 li a7, SYS_trace
 91e:	48f1                	li	a7,28
 ecall
 920:	00000073          	ecall
 ret
 924:	8082                	ret

0000000000000926 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 926:	48e9                	li	a7,26
 ecall
 928:	00000073          	ecall
 ret
 92c:	8082                	ret

000000000000092e <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 92e:	48ed                	li	a7,27
 ecall
 930:	00000073          	ecall
 ret
 934:	8082                	ret

0000000000000936 <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 936:	48dd                	li	a7,23
 ecall
 938:	00000073          	ecall
 ret
 93c:	8082                	ret

000000000000093e <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 93e:	48e1                	li	a7,24
 ecall
 940:	00000073          	ecall
 ret
 944:	8082                	ret

0000000000000946 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 946:	1101                	addi	sp,sp,-32
 948:	ec06                	sd	ra,24(sp)
 94a:	e822                	sd	s0,16(sp)
 94c:	1000                	addi	s0,sp,32
 94e:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 952:	4605                	li	a2,1
 954:	fef40593          	addi	a1,s0,-17
 958:	f37ff0ef          	jal	88e <write>
}
 95c:	60e2                	ld	ra,24(sp)
 95e:	6442                	ld	s0,16(sp)
 960:	6105                	addi	sp,sp,32
 962:	8082                	ret

0000000000000964 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 964:	715d                	addi	sp,sp,-80
 966:	e486                	sd	ra,72(sp)
 968:	e0a2                	sd	s0,64(sp)
 96a:	f84a                	sd	s2,48(sp)
 96c:	0880                	addi	s0,sp,80
 96e:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 970:	c299                	beqz	a3,976 <printint+0x12>
 972:	0805c363          	bltz	a1,9f8 <printint+0x94>
  neg = 0;
 976:	4881                	li	a7,0
 978:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 97c:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 97e:	00000517          	auipc	a0,0x0
 982:	56a50513          	addi	a0,a0,1386 # ee8 <digits>
 986:	883e                	mv	a6,a5
 988:	2785                	addiw	a5,a5,1
 98a:	02c5f733          	remu	a4,a1,a2
 98e:	972a                	add	a4,a4,a0
 990:	00074703          	lbu	a4,0(a4)
 994:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 998:	872e                	mv	a4,a1
 99a:	02c5d5b3          	divu	a1,a1,a2
 99e:	0685                	addi	a3,a3,1
 9a0:	fec773e3          	bgeu	a4,a2,986 <printint+0x22>
  if (neg)
 9a4:	00088b63          	beqz	a7,9ba <printint+0x56>
    buf[i++] = '-';
 9a8:	fd078793          	addi	a5,a5,-48
 9ac:	97a2                	add	a5,a5,s0
 9ae:	02d00713          	li	a4,45
 9b2:	fee78423          	sb	a4,-24(a5)
 9b6:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 9ba:	02f05a63          	blez	a5,9ee <printint+0x8a>
 9be:	fc26                	sd	s1,56(sp)
 9c0:	f44e                	sd	s3,40(sp)
 9c2:	fb840713          	addi	a4,s0,-72
 9c6:	00f704b3          	add	s1,a4,a5
 9ca:	fff70993          	addi	s3,a4,-1
 9ce:	99be                	add	s3,s3,a5
 9d0:	37fd                	addiw	a5,a5,-1
 9d2:	1782                	slli	a5,a5,0x20
 9d4:	9381                	srli	a5,a5,0x20
 9d6:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 9da:	fff4c583          	lbu	a1,-1(s1)
 9de:	854a                	mv	a0,s2
 9e0:	f67ff0ef          	jal	946 <putc>
  while (--i >= 0)
 9e4:	14fd                	addi	s1,s1,-1
 9e6:	ff349ae3          	bne	s1,s3,9da <printint+0x76>
 9ea:	74e2                	ld	s1,56(sp)
 9ec:	79a2                	ld	s3,40(sp)
}
 9ee:	60a6                	ld	ra,72(sp)
 9f0:	6406                	ld	s0,64(sp)
 9f2:	7942                	ld	s2,48(sp)
 9f4:	6161                	addi	sp,sp,80
 9f6:	8082                	ret
    x = -xx;
 9f8:	40b005b3          	neg	a1,a1
    neg = 1;
 9fc:	4885                	li	a7,1
    x = -xx;
 9fe:	bfad                	j	978 <printint+0x14>

0000000000000a00 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 a00:	711d                	addi	sp,sp,-96
 a02:	ec86                	sd	ra,88(sp)
 a04:	e8a2                	sd	s0,80(sp)
 a06:	e0ca                	sd	s2,64(sp)
 a08:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 a0a:	0005c903          	lbu	s2,0(a1)
 a0e:	28090663          	beqz	s2,c9a <vprintf+0x29a>
 a12:	e4a6                	sd	s1,72(sp)
 a14:	fc4e                	sd	s3,56(sp)
 a16:	f852                	sd	s4,48(sp)
 a18:	f456                	sd	s5,40(sp)
 a1a:	f05a                	sd	s6,32(sp)
 a1c:	ec5e                	sd	s7,24(sp)
 a1e:	e862                	sd	s8,16(sp)
 a20:	e466                	sd	s9,8(sp)
 a22:	8b2a                	mv	s6,a0
 a24:	8a2e                	mv	s4,a1
 a26:	8bb2                	mv	s7,a2
  state = 0;
 a28:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 a2a:	4481                	li	s1,0
 a2c:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 a2e:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 a32:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 a36:	06c00c93          	li	s9,108
 a3a:	a005                	j	a5a <vprintf+0x5a>
        putc(fd, c0);
 a3c:	85ca                	mv	a1,s2
 a3e:	855a                	mv	a0,s6
 a40:	f07ff0ef          	jal	946 <putc>
 a44:	a019                	j	a4a <vprintf+0x4a>
    } else if (state == '%') {
 a46:	03598263          	beq	s3,s5,a6a <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 a4a:	2485                	addiw	s1,s1,1
 a4c:	8726                	mv	a4,s1
 a4e:	009a07b3          	add	a5,s4,s1
 a52:	0007c903          	lbu	s2,0(a5)
 a56:	22090a63          	beqz	s2,c8a <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 a5a:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 a5e:	fe0994e3          	bnez	s3,a46 <vprintf+0x46>
      if (c0 == '%') {
 a62:	fd579de3          	bne	a5,s5,a3c <vprintf+0x3c>
        state = '%';
 a66:	89be                	mv	s3,a5
 a68:	b7cd                	j	a4a <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 a6a:	00ea06b3          	add	a3,s4,a4
 a6e:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 a72:	8636                	mv	a2,a3
      if (c1)
 a74:	c681                	beqz	a3,a7c <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 a76:	9752                	add	a4,a4,s4
 a78:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 a7c:	05878363          	beq	a5,s8,ac2 <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 a80:	05978d63          	beq	a5,s9,ada <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 a84:	07500713          	li	a4,117
 a88:	0ee78763          	beq	a5,a4,b76 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 a8c:	07800713          	li	a4,120
 a90:	12e78963          	beq	a5,a4,bc2 <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 a94:	07000713          	li	a4,112
 a98:	14e78e63          	beq	a5,a4,bf4 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 a9c:	06300713          	li	a4,99
 aa0:	18e78e63          	beq	a5,a4,c3c <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 aa4:	07300713          	li	a4,115
 aa8:	1ae78463          	beq	a5,a4,c50 <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 aac:	02500713          	li	a4,37
 ab0:	04e79563          	bne	a5,a4,afa <vprintf+0xfa>
        putc(fd, '%');
 ab4:	02500593          	li	a1,37
 ab8:	855a                	mv	a0,s6
 aba:	e8dff0ef          	jal	946 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 abe:	4981                	li	s3,0
 ac0:	b769                	j	a4a <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 ac2:	008b8913          	addi	s2,s7,8
 ac6:	4685                	li	a3,1
 ac8:	4629                	li	a2,10
 aca:	000ba583          	lw	a1,0(s7)
 ace:	855a                	mv	a0,s6
 ad0:	e95ff0ef          	jal	964 <printint>
 ad4:	8bca                	mv	s7,s2
      state = 0;
 ad6:	4981                	li	s3,0
 ad8:	bf8d                	j	a4a <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 ada:	06400793          	li	a5,100
 ade:	02f68963          	beq	a3,a5,b10 <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 ae2:	06c00793          	li	a5,108
 ae6:	04f68263          	beq	a3,a5,b2a <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 aea:	07500793          	li	a5,117
 aee:	0af68063          	beq	a3,a5,b8e <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 af2:	07800793          	li	a5,120
 af6:	0ef68263          	beq	a3,a5,bda <vprintf+0x1da>
        putc(fd, '%');
 afa:	02500593          	li	a1,37
 afe:	855a                	mv	a0,s6
 b00:	e47ff0ef          	jal	946 <putc>
        putc(fd, c0);
 b04:	85ca                	mv	a1,s2
 b06:	855a                	mv	a0,s6
 b08:	e3fff0ef          	jal	946 <putc>
      state = 0;
 b0c:	4981                	li	s3,0
 b0e:	bf35                	j	a4a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 b10:	008b8913          	addi	s2,s7,8
 b14:	4685                	li	a3,1
 b16:	4629                	li	a2,10
 b18:	000bb583          	ld	a1,0(s7)
 b1c:	855a                	mv	a0,s6
 b1e:	e47ff0ef          	jal	964 <printint>
        i += 1;
 b22:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 b24:	8bca                	mv	s7,s2
      state = 0;
 b26:	4981                	li	s3,0
        i += 1;
 b28:	b70d                	j	a4a <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 b2a:	06400793          	li	a5,100
 b2e:	02f60763          	beq	a2,a5,b5c <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 b32:	07500793          	li	a5,117
 b36:	06f60963          	beq	a2,a5,ba8 <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 b3a:	07800793          	li	a5,120
 b3e:	faf61ee3          	bne	a2,a5,afa <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 b42:	008b8913          	addi	s2,s7,8
 b46:	4681                	li	a3,0
 b48:	4641                	li	a2,16
 b4a:	000bb583          	ld	a1,0(s7)
 b4e:	855a                	mv	a0,s6
 b50:	e15ff0ef          	jal	964 <printint>
        i += 2;
 b54:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 b56:	8bca                	mv	s7,s2
      state = 0;
 b58:	4981                	li	s3,0
        i += 2;
 b5a:	bdc5                	j	a4a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 b5c:	008b8913          	addi	s2,s7,8
 b60:	4685                	li	a3,1
 b62:	4629                	li	a2,10
 b64:	000bb583          	ld	a1,0(s7)
 b68:	855a                	mv	a0,s6
 b6a:	dfbff0ef          	jal	964 <printint>
        i += 2;
 b6e:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 b70:	8bca                	mv	s7,s2
      state = 0;
 b72:	4981                	li	s3,0
        i += 2;
 b74:	bdd9                	j	a4a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 b76:	008b8913          	addi	s2,s7,8
 b7a:	4681                	li	a3,0
 b7c:	4629                	li	a2,10
 b7e:	000be583          	lwu	a1,0(s7)
 b82:	855a                	mv	a0,s6
 b84:	de1ff0ef          	jal	964 <printint>
 b88:	8bca                	mv	s7,s2
      state = 0;
 b8a:	4981                	li	s3,0
 b8c:	bd7d                	j	a4a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 b8e:	008b8913          	addi	s2,s7,8
 b92:	4681                	li	a3,0
 b94:	4629                	li	a2,10
 b96:	000bb583          	ld	a1,0(s7)
 b9a:	855a                	mv	a0,s6
 b9c:	dc9ff0ef          	jal	964 <printint>
        i += 1;
 ba0:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 ba2:	8bca                	mv	s7,s2
      state = 0;
 ba4:	4981                	li	s3,0
        i += 1;
 ba6:	b555                	j	a4a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 ba8:	008b8913          	addi	s2,s7,8
 bac:	4681                	li	a3,0
 bae:	4629                	li	a2,10
 bb0:	000bb583          	ld	a1,0(s7)
 bb4:	855a                	mv	a0,s6
 bb6:	dafff0ef          	jal	964 <printint>
        i += 2;
 bba:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 bbc:	8bca                	mv	s7,s2
      state = 0;
 bbe:	4981                	li	s3,0
        i += 2;
 bc0:	b569                	j	a4a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 bc2:	008b8913          	addi	s2,s7,8
 bc6:	4681                	li	a3,0
 bc8:	4641                	li	a2,16
 bca:	000be583          	lwu	a1,0(s7)
 bce:	855a                	mv	a0,s6
 bd0:	d95ff0ef          	jal	964 <printint>
 bd4:	8bca                	mv	s7,s2
      state = 0;
 bd6:	4981                	li	s3,0
 bd8:	bd8d                	j	a4a <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 bda:	008b8913          	addi	s2,s7,8
 bde:	4681                	li	a3,0
 be0:	4641                	li	a2,16
 be2:	000bb583          	ld	a1,0(s7)
 be6:	855a                	mv	a0,s6
 be8:	d7dff0ef          	jal	964 <printint>
        i += 1;
 bec:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 bee:	8bca                	mv	s7,s2
      state = 0;
 bf0:	4981                	li	s3,0
        i += 1;
 bf2:	bda1                	j	a4a <vprintf+0x4a>
 bf4:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 bf6:	008b8d13          	addi	s10,s7,8
 bfa:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 bfe:	03000593          	li	a1,48
 c02:	855a                	mv	a0,s6
 c04:	d43ff0ef          	jal	946 <putc>
  putc(fd, 'x');
 c08:	07800593          	li	a1,120
 c0c:	855a                	mv	a0,s6
 c0e:	d39ff0ef          	jal	946 <putc>
 c12:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 c14:	00000b97          	auipc	s7,0x0
 c18:	2d4b8b93          	addi	s7,s7,724 # ee8 <digits>
 c1c:	03c9d793          	srli	a5,s3,0x3c
 c20:	97de                	add	a5,a5,s7
 c22:	0007c583          	lbu	a1,0(a5)
 c26:	855a                	mv	a0,s6
 c28:	d1fff0ef          	jal	946 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 c2c:	0992                	slli	s3,s3,0x4
 c2e:	397d                	addiw	s2,s2,-1
 c30:	fe0916e3          	bnez	s2,c1c <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 c34:	8bea                	mv	s7,s10
      state = 0;
 c36:	4981                	li	s3,0
 c38:	6d02                	ld	s10,0(sp)
 c3a:	bd01                	j	a4a <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 c3c:	008b8913          	addi	s2,s7,8
 c40:	000bc583          	lbu	a1,0(s7)
 c44:	855a                	mv	a0,s6
 c46:	d01ff0ef          	jal	946 <putc>
 c4a:	8bca                	mv	s7,s2
      state = 0;
 c4c:	4981                	li	s3,0
 c4e:	bbf5                	j	a4a <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 c50:	008b8993          	addi	s3,s7,8
 c54:	000bb903          	ld	s2,0(s7)
 c58:	00090f63          	beqz	s2,c76 <vprintf+0x276>
        for (; *s; s++)
 c5c:	00094583          	lbu	a1,0(s2)
 c60:	c195                	beqz	a1,c84 <vprintf+0x284>
          putc(fd, *s);
 c62:	855a                	mv	a0,s6
 c64:	ce3ff0ef          	jal	946 <putc>
        for (; *s; s++)
 c68:	0905                	addi	s2,s2,1
 c6a:	00094583          	lbu	a1,0(s2)
 c6e:	f9f5                	bnez	a1,c62 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 c70:	8bce                	mv	s7,s3
      state = 0;
 c72:	4981                	li	s3,0
 c74:	bbd9                	j	a4a <vprintf+0x4a>
          s = "(null)";
 c76:	00000917          	auipc	s2,0x0
 c7a:	26a90913          	addi	s2,s2,618 # ee0 <malloc+0x15e>
        for (; *s; s++)
 c7e:	02800593          	li	a1,40
 c82:	b7c5                	j	c62 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 c84:	8bce                	mv	s7,s3
      state = 0;
 c86:	4981                	li	s3,0
 c88:	b3c9                	j	a4a <vprintf+0x4a>
 c8a:	64a6                	ld	s1,72(sp)
 c8c:	79e2                	ld	s3,56(sp)
 c8e:	7a42                	ld	s4,48(sp)
 c90:	7aa2                	ld	s5,40(sp)
 c92:	7b02                	ld	s6,32(sp)
 c94:	6be2                	ld	s7,24(sp)
 c96:	6c42                	ld	s8,16(sp)
 c98:	6ca2                	ld	s9,8(sp)
    }
  }
}
 c9a:	60e6                	ld	ra,88(sp)
 c9c:	6446                	ld	s0,80(sp)
 c9e:	6906                	ld	s2,64(sp)
 ca0:	6125                	addi	sp,sp,96
 ca2:	8082                	ret

0000000000000ca4 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 ca4:	715d                	addi	sp,sp,-80
 ca6:	ec06                	sd	ra,24(sp)
 ca8:	e822                	sd	s0,16(sp)
 caa:	1000                	addi	s0,sp,32
 cac:	e010                	sd	a2,0(s0)
 cae:	e414                	sd	a3,8(s0)
 cb0:	e818                	sd	a4,16(s0)
 cb2:	ec1c                	sd	a5,24(s0)
 cb4:	03043023          	sd	a6,32(s0)
 cb8:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 cbc:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 cc0:	8622                	mv	a2,s0
 cc2:	d3fff0ef          	jal	a00 <vprintf>
}
 cc6:	60e2                	ld	ra,24(sp)
 cc8:	6442                	ld	s0,16(sp)
 cca:	6161                	addi	sp,sp,80
 ccc:	8082                	ret

0000000000000cce <printf>:

void
printf(const char *fmt, ...)
{
 cce:	711d                	addi	sp,sp,-96
 cd0:	ec06                	sd	ra,24(sp)
 cd2:	e822                	sd	s0,16(sp)
 cd4:	1000                	addi	s0,sp,32
 cd6:	e40c                	sd	a1,8(s0)
 cd8:	e810                	sd	a2,16(s0)
 cda:	ec14                	sd	a3,24(s0)
 cdc:	f018                	sd	a4,32(s0)
 cde:	f41c                	sd	a5,40(s0)
 ce0:	03043823          	sd	a6,48(s0)
 ce4:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 ce8:	00840613          	addi	a2,s0,8
 cec:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 cf0:	85aa                	mv	a1,a0
 cf2:	4505                	li	a0,1
 cf4:	d0dff0ef          	jal	a00 <vprintf>
}
 cf8:	60e2                	ld	ra,24(sp)
 cfa:	6442                	ld	s0,16(sp)
 cfc:	6125                	addi	sp,sp,96
 cfe:	8082                	ret

0000000000000d00 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 d00:	1141                	addi	sp,sp,-16
 d02:	e422                	sd	s0,8(sp)
 d04:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 d06:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 d0a:	00001797          	auipc	a5,0x1
 d0e:	2fe7b783          	ld	a5,766(a5) # 2008 <freep>
 d12:	a02d                	j	d3c <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 d14:	4618                	lw	a4,8(a2)
 d16:	9f2d                	addw	a4,a4,a1
 d18:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 d1c:	6398                	ld	a4,0(a5)
 d1e:	6310                	ld	a2,0(a4)
 d20:	a83d                	j	d5e <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 d22:	ff852703          	lw	a4,-8(a0)
 d26:	9f31                	addw	a4,a4,a2
 d28:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 d2a:	ff053683          	ld	a3,-16(a0)
 d2e:	a091                	j	d72 <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 d30:	6398                	ld	a4,0(a5)
 d32:	00e7e463          	bltu	a5,a4,d3a <free+0x3a>
 d36:	00e6ea63          	bltu	a3,a4,d4a <free+0x4a>
{
 d3a:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 d3c:	fed7fae3          	bgeu	a5,a3,d30 <free+0x30>
 d40:	6398                	ld	a4,0(a5)
 d42:	00e6e463          	bltu	a3,a4,d4a <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 d46:	fee7eae3          	bltu	a5,a4,d3a <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 d4a:	ff852583          	lw	a1,-8(a0)
 d4e:	6390                	ld	a2,0(a5)
 d50:	02059813          	slli	a6,a1,0x20
 d54:	01c85713          	srli	a4,a6,0x1c
 d58:	9736                	add	a4,a4,a3
 d5a:	fae60de3          	beq	a2,a4,d14 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 d5e:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 d62:	4790                	lw	a2,8(a5)
 d64:	02061593          	slli	a1,a2,0x20
 d68:	01c5d713          	srli	a4,a1,0x1c
 d6c:	973e                	add	a4,a4,a5
 d6e:	fae68ae3          	beq	a3,a4,d22 <free+0x22>
    p->s.ptr = bp->s.ptr;
 d72:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 d74:	00001717          	auipc	a4,0x1
 d78:	28f73a23          	sd	a5,660(a4) # 2008 <freep>
}
 d7c:	6422                	ld	s0,8(sp)
 d7e:	0141                	addi	sp,sp,16
 d80:	8082                	ret

0000000000000d82 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 d82:	7139                	addi	sp,sp,-64
 d84:	fc06                	sd	ra,56(sp)
 d86:	f822                	sd	s0,48(sp)
 d88:	f426                	sd	s1,40(sp)
 d8a:	ec4e                	sd	s3,24(sp)
 d8c:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 d8e:	02051493          	slli	s1,a0,0x20
 d92:	9081                	srli	s1,s1,0x20
 d94:	04bd                	addi	s1,s1,15
 d96:	8091                	srli	s1,s1,0x4
 d98:	0014899b          	addiw	s3,s1,1
 d9c:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 d9e:	00001517          	auipc	a0,0x1
 da2:	26a53503          	ld	a0,618(a0) # 2008 <freep>
 da6:	c915                	beqz	a0,dda <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 da8:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 daa:	4798                	lw	a4,8(a5)
 dac:	08977a63          	bgeu	a4,s1,e40 <malloc+0xbe>
 db0:	f04a                	sd	s2,32(sp)
 db2:	e852                	sd	s4,16(sp)
 db4:	e456                	sd	s5,8(sp)
 db6:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 db8:	8a4e                	mv	s4,s3
 dba:	0009871b          	sext.w	a4,s3
 dbe:	6685                	lui	a3,0x1
 dc0:	00d77363          	bgeu	a4,a3,dc6 <malloc+0x44>
 dc4:	6a05                	lui	s4,0x1
 dc6:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 dca:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 dce:	00001917          	auipc	s2,0x1
 dd2:	23a90913          	addi	s2,s2,570 # 2008 <freep>
  if (p == SBRK_ERROR)
 dd6:	5afd                	li	s5,-1
 dd8:	a081                	j	e18 <malloc+0x96>
 dda:	f04a                	sd	s2,32(sp)
 ddc:	e852                	sd	s4,16(sp)
 dde:	e456                	sd	s5,8(sp)
 de0:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 de2:	00011797          	auipc	a5,0x11
 de6:	67e78793          	addi	a5,a5,1662 # 12460 <base>
 dea:	00001717          	auipc	a4,0x1
 dee:	20f73f23          	sd	a5,542(a4) # 2008 <freep>
 df2:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 df4:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 df8:	b7c1                	j	db8 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 dfa:	6398                	ld	a4,0(a5)
 dfc:	e118                	sd	a4,0(a0)
 dfe:	a8a9                	j	e58 <malloc+0xd6>
  hp->s.size = nu;
 e00:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 e04:	0541                	addi	a0,a0,16
 e06:	efbff0ef          	jal	d00 <free>
  return freep;
 e0a:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 e0e:	c12d                	beqz	a0,e70 <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 e10:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 e12:	4798                	lw	a4,8(a5)
 e14:	02977263          	bgeu	a4,s1,e38 <malloc+0xb6>
    if (p == freep)
 e18:	00093703          	ld	a4,0(s2)
 e1c:	853e                	mv	a0,a5
 e1e:	fef719e3          	bne	a4,a5,e10 <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 e22:	8552                	mv	a0,s4
 e24:	a17ff0ef          	jal	83a <sbrk>
  if (p == SBRK_ERROR)
 e28:	fd551ce3          	bne	a0,s5,e00 <malloc+0x7e>
        return 0;
 e2c:	4501                	li	a0,0
 e2e:	7902                	ld	s2,32(sp)
 e30:	6a42                	ld	s4,16(sp)
 e32:	6aa2                	ld	s5,8(sp)
 e34:	6b02                	ld	s6,0(sp)
 e36:	a03d                	j	e64 <malloc+0xe2>
 e38:	7902                	ld	s2,32(sp)
 e3a:	6a42                	ld	s4,16(sp)
 e3c:	6aa2                	ld	s5,8(sp)
 e3e:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 e40:	fae48de3          	beq	s1,a4,dfa <malloc+0x78>
        p->s.size -= nunits;
 e44:	4137073b          	subw	a4,a4,s3
 e48:	c798                	sw	a4,8(a5)
        p += p->s.size;
 e4a:	02071693          	slli	a3,a4,0x20
 e4e:	01c6d713          	srli	a4,a3,0x1c
 e52:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 e54:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 e58:	00001717          	auipc	a4,0x1
 e5c:	1aa73823          	sd	a0,432(a4) # 2008 <freep>
      return (void *)(p + 1);
 e60:	01078513          	addi	a0,a5,16
  }
}
 e64:	70e2                	ld	ra,56(sp)
 e66:	7442                	ld	s0,48(sp)
 e68:	74a2                	ld	s1,40(sp)
 e6a:	69e2                	ld	s3,24(sp)
 e6c:	6121                	addi	sp,sp,64
 e6e:	8082                	ret
 e70:	7902                	ld	s2,32(sp)
 e72:	6a42                	ld	s4,16(sp)
 e74:	6aa2                	ld	s5,8(sp)
 e76:	6b02                	ld	s6,0(sp)
 e78:	b7f5                	j	e64 <malloc+0xe2>
