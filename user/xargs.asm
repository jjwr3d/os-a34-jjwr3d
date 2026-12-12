
user/_xargs:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:

#include "kernel/types.h"
#include "kernel/param.h"
#include "user/user.h"

int main(int argc, char *argv[]) {
   0:	96010113          	addi	sp,sp,-1696
   4:	68113c23          	sd	ra,1688(sp)
   8:	68813823          	sd	s0,1680(sp)
   c:	68913423          	sd	s1,1672(sp)
  10:	69213023          	sd	s2,1664(sp)
  14:	67313c23          	sd	s3,1656(sp)
  18:	6a010413          	addi	s0,sp,1696
  1c:	84ae                	mv	s1,a1
    int n_limit = -1;
    int cmd_idx = 1;

    if (argc > 1 && strcmp(argv[1], "-n") == 0) {
  1e:	4785                	li	a5,1
  20:	00a7c963          	blt	a5,a0,32 <main+0x32>
            exit(1);
        }
        cmd_idx = 3;
    }

    char *cmd = argv[cmd_idx];
  24:	659c                	ld	a5,8(a1)
  26:	96f43023          	sd	a5,-1696(s0)
    int n_limit = -1;
  2a:	597d                	li	s2,-1
    char *xargv[MAXARG];
    int base_argc = 0;
  2c:	96043423          	sd	zero,-1688(s0)
  30:	a475                	j	2dc <main+0x2dc>
  32:	89aa                	mv	s3,a0
    if (argc > 1 && strcmp(argv[1], "-n") == 0) {
  34:	00001597          	auipc	a1,0x1
  38:	efc58593          	addi	a1,a1,-260 # f30 <malloc+0xfa>
  3c:	6488                	ld	a0,8(s1)
  3e:	67c000ef          	jal	6ba <strcmp>
  42:	26051163          	bnez	a0,2a4 <main+0x2a4>
        if (argc < 4) {
  46:	478d                	li	a5,3
  48:	0337cc63          	blt	a5,s3,80 <main+0x80>
  4c:	67413823          	sd	s4,1648(sp)
  50:	67513423          	sd	s5,1640(sp)
  54:	67613023          	sd	s6,1632(sp)
  58:	65713c23          	sd	s7,1624(sp)
  5c:	65813823          	sd	s8,1616(sp)
  60:	65913423          	sd	s9,1608(sp)
  64:	65a13023          	sd	s10,1600(sp)
  68:	63b13c23          	sd	s11,1592(sp)
            fprintf(2, "usage: xargs [-n N] cmd [args...]\n");
  6c:	00001597          	auipc	a1,0x1
  70:	ecc58593          	addi	a1,a1,-308 # f38 <malloc+0x102>
  74:	4509                	li	a0,2
  76:	4e3000ef          	jal	d58 <fprintf>
            exit(1);
  7a:	4505                	li	a0,1
  7c:	0a7000ef          	jal	922 <exit>
        n_limit = atoi(argv[2]);
  80:	6888                	ld	a0,16(s1)
  82:	77e000ef          	jal	800 <atoi>
  86:	892a                	mv	s2,a0
        cmd_idx = 3;
  88:	468d                	li	a3,3
        if (n_limit < 1) {
  8a:	20a04f63          	bgtz	a0,2a8 <main+0x2a8>
  8e:	67413823          	sd	s4,1648(sp)
  92:	67513423          	sd	s5,1640(sp)
  96:	67613023          	sd	s6,1632(sp)
  9a:	65713c23          	sd	s7,1624(sp)
  9e:	65813823          	sd	s8,1616(sp)
  a2:	65913423          	sd	s9,1608(sp)
  a6:	65a13023          	sd	s10,1600(sp)
  aa:	63b13c23          	sd	s11,1592(sp)
            fprintf(2, "usage: xargs [-n N] cmd [args...]\n");
  ae:	00001597          	auipc	a1,0x1
  b2:	e8a58593          	addi	a1,a1,-374 # f38 <malloc+0x102>
  b6:	4509                	li	a0,2
  b8:	4a1000ef          	jal	d58 <fprintf>
            exit(1);
  bc:	4505                	li	a0,1
  be:	065000ef          	jal	922 <exit>
        char *last_processed = buf;

        while (*p) {
            // Check if character is a delimiter
            if (*p == ' ' || *p == '\t' || *p == '\n') {
                if (word_start) {
  c2:	ce9d                	beqz	a3,100 <main+0x100>
                    *p = '\0';
  c4:	00048023          	sb	zero,0(s1)
                    words[word_count++] = word_start;
  c8:	0017079b          	addiw	a5,a4,1
  cc:	070e                	slli	a4,a4,0x3
  ce:	f9070713          	addi	a4,a4,-112
  d2:	9722                	add	a4,a4,s0
  d4:	a0d73023          	sd	a3,-1536(a4)
  d8:	873e                	mv	a4,a5
                    word_start = 0;
                }
                
                // Trigger condition
                int should_run = 0;
                if (n_limit == -1 && *p == '\n' && word_count > 0) {
  da:	0b590363          	beq	s2,s5,180 <main+0x180>
                    should_run = 1; // Run once per non-empty line
                } else if (n_limit > 0 && word_count == n_limit) {
  de:	86d2                	mv	a3,s4
  e0:	02e90863          	beq	s2,a4,110 <main+0x110>
                    last_processed = p + 1;
                }
            } else {
                if (!word_start) word_start = p;
            }
            p++;
  e4:	0485                	addi	s1,s1,1
        while (*p) {
  e6:	0004c783          	lbu	a5,0(s1)
  ea:	cfc9                	beqz	a5,184 <main+0x184>
            if (*p == ' ' || *p == '\t' || *p == '\n') {
  ec:	fd378be3          	beq	a5,s3,c2 <main+0xc2>
  f0:	37dd                	addiw	a5,a5,-9
  f2:	0ff7f793          	zext.b	a5,a5
  f6:	fcfb76e3          	bgeu	s6,a5,c2 <main+0xc2>
                if (!word_start) word_start = p;
  fa:	f6ed                	bnez	a3,e4 <main+0xe4>
  fc:	86a6                	mv	a3,s1
  fe:	b7dd                	j	e4 <main+0xe4>
                if (n_limit == -1 && *p == '\n' && word_count > 0) {
 100:	fd591fe3          	bne	s2,s5,de <main+0xde>
 104:	0004c783          	lbu	a5,0(s1)
 108:	fda79ee3          	bne	a5,s10,e4 <main+0xe4>
 10c:	fce05ce3          	blez	a4,e4 <main+0xe4>
 110:	99040613          	addi	a2,s0,-1648
                    words[word_count++] = word_start;
 114:	97843683          	ld	a3,-1672(s0)
 118:	87d2                	mv	a5,s4
                        xargv[curr_argc++] = words[i];
 11a:	620c                	ld	a1,0(a2)
 11c:	e28c                	sd	a1,0(a3)
                    for (int i = 0; i < word_count; i++) {
 11e:	2785                	addiw	a5,a5,1
 120:	0621                	addi	a2,a2,8
 122:	06a1                	addi	a3,a3,8
 124:	fee7cbe3          	blt	a5,a4,11a <main+0x11a>
                    xargv[curr_argc] = 0;
 128:	fff7079b          	addiw	a5,a4,-1
 12c:	00fd87bb          	addw	a5,s11,a5
 130:	078e                	slli	a5,a5,0x3
 132:	f9078793          	addi	a5,a5,-112
 136:	97a2                	add	a5,a5,s0
 138:	f007b023          	sd	zero,-256(a5)
                    int pid = fork();
 13c:	7de000ef          	jal	91a <fork>
                    if (pid == 0) {
 140:	c105                	beqz	a0,160 <main+0x160>
                        wait(&status);
 142:	98c40513          	addi	a0,s0,-1652
 146:	7e4000ef          	jal	92a <wait>
                        if (status != 0) global_status = 1;
 14a:	98c42783          	lw	a5,-1652(s0)
 14e:	c781                	beqz	a5,156 <main+0x156>
 150:	4785                	li	a5,1
 152:	96f43823          	sd	a5,-1680(s0)
                    last_processed = p + 1;
 156:	00148593          	addi	a1,s1,1
 15a:	86d2                	mv	a3,s4
                    word_count = 0;
 15c:	8752                	mv	a4,s4
 15e:	b759                	j	e4 <main+0xe4>
                        exec(cmd, xargv);
 160:	e9040593          	addi	a1,s0,-368
 164:	96043503          	ld	a0,-1696(s0)
 168:	7f2000ef          	jal	95a <exec>
                        fprintf(2, "xargs: exec failed\n");
 16c:	00001597          	auipc	a1,0x1
 170:	df458593          	addi	a1,a1,-524 # f60 <malloc+0x12a>
 174:	4509                	li	a0,2
 176:	3e3000ef          	jal	d58 <fprintf>
                        exit(1);
 17a:	4505                	li	a0,1
 17c:	7a6000ef          	jal	922 <exit>
                if (n_limit == -1 && *p == '\n' && word_count > 0) {
 180:	86d2                	mv	a3,s4
 182:	b78d                	j	e4 <main+0xe4>
        }

        // Shift unprocessed partial chunks back to buffer head
        int processed_bytes = last_processed - buf;
 184:	419587bb          	subw	a5,a1,s9
        if (processed_bytes > 0) {
 188:	04f04463          	bgtz	a5,1d0 <main+0x1d0>
    while ((n = read(0, buf + buf_len, sizeof(buf) - buf_len - 1)) > 0) {
 18c:	018c84b3          	add	s1,s9,s8
 190:	3ff00793          	li	a5,1023
 194:	4187863b          	subw	a2,a5,s8
 198:	85a6                	mv	a1,s1
 19a:	4501                	li	a0,0
 19c:	79e000ef          	jal	93a <read>
 1a0:	02a05f63          	blez	a0,1de <main+0x1de>
        buf_len += n;
 1a4:	00ac0bbb          	addw	s7,s8,a0
 1a8:	000b8c1b          	sext.w	s8,s7
        buf[buf_len] = '\0';
 1ac:	f90c0793          	addi	a5,s8,-112
 1b0:	97a2                	add	a5,a5,s0
 1b2:	b0078023          	sb	zero,-1280(a5)
        while (*p) {
 1b6:	a9044783          	lbu	a5,-1392(s0)
 1ba:	dbe9                	beqz	a5,18c <main+0x18c>
        char *last_processed = buf;
 1bc:	85e6                	mv	a1,s9
        char *word_start = 0;
 1be:	4681                	li	a3,0
        char *p = buf;
 1c0:	84e6                	mv	s1,s9
        int word_count = 0;
 1c2:	4701                	li	a4,0
            if (*p == ' ' || *p == '\t' || *p == '\n') {
 1c4:	02000993          	li	s3,32
                    words[word_count++] = word_start;
 1c8:	4a01                	li	s4,0
                if (n_limit == -1 && *p == '\n' && word_count > 0) {
 1ca:	4d29                	li	s10,10
            if (*p == ' ' || *p == '\t' || *p == '\n') {
 1cc:	4b05                	li	s6,1
 1ce:	bf39                	j	ec <main+0xec>
            memmove(buf, last_processed, buf_len - processed_bytes);
 1d0:	40fb8c3b          	subw	s8,s7,a5
 1d4:	8662                	mv	a2,s8
 1d6:	8566                	mv	a0,s9
 1d8:	670000ef          	jal	848 <memmove>
            buf_len -= processed_bytes;
 1dc:	bf45                	j	18c <main+0x18c>
        }
    }

    // Handle any trailing words if -n N was used and stdin ended without filling a final batch
    if (n_limit > 0 && buf_len > 0) {
 1de:	0b205f63          	blez	s2,29c <main+0x29c>
 1e2:	0b805d63          	blez	s8,29c <main+0x29c>
        char *words[MAXARG];
        int word_count = 0;
        char *p = buf;
        char *word_start = 0;
        while (p < buf + buf_len) {
 1e6:	a9040793          	addi	a5,s0,-1392
 1ea:	0a97f963          	bgeu	a5,s1,29c <main+0x29c>
        char *word_start = 0;
 1ee:	4601                	li	a2,0
        char *p = buf;
 1f0:	873e                	mv	a4,a5
        int word_count = 0;
 1f2:	4681                	li	a3,0
 1f4:	02000513          	li	a0,32
 1f8:	4585                	li	a1,1
 1fa:	1582                	slli	a1,a1,0x20
 1fc:	60158593          	addi	a1,a1,1537
            if (*p == ' ' || *p == '\t' || *p == '\n' || *p == '\0') {
                if (word_start) {
                    *p = '\0';
                    words[word_count++] = word_start;
                    word_start = 0;
 200:	4801                	li	a6,0
 202:	a029                	j	20c <main+0x20c>
                }
            } else {
                if (!word_start) word_start = p;
 204:	ca0d                	beqz	a2,236 <main+0x236>
            }
            p++;
 206:	0705                	addi	a4,a4,1
        while (p < buf + buf_len) {
 208:	02e48963          	beq	s1,a4,23a <main+0x23a>
            if (*p == ' ' || *p == '\t' || *p == '\n' || *p == '\0') {
 20c:	00074783          	lbu	a5,0(a4)
 210:	fef56ae3          	bltu	a0,a5,204 <main+0x204>
 214:	00f5d7b3          	srl	a5,a1,a5
 218:	8b85                	andi	a5,a5,1
 21a:	d7ed                	beqz	a5,204 <main+0x204>
                if (word_start) {
 21c:	d66d                	beqz	a2,206 <main+0x206>
                    *p = '\0';
 21e:	00070023          	sb	zero,0(a4)
                    words[word_count++] = word_start;
 222:	00369793          	slli	a5,a3,0x3
 226:	f9078793          	addi	a5,a5,-112
 22a:	97a2                	add	a5,a5,s0
 22c:	a0c7b023          	sd	a2,-1536(a5)
 230:	2685                	addiw	a3,a3,1
                    word_start = 0;
 232:	8642                	mv	a2,a6
 234:	bfc9                	j	206 <main+0x206>
                if (!word_start) word_start = p;
 236:	863a                	mv	a2,a4
 238:	b7f9                	j	206 <main+0x206>
        }
        if (word_count > 0) {
 23a:	06d05163          	blez	a3,29c <main+0x29c>
 23e:	99040793          	addi	a5,s0,-1648
 242:	00369613          	slli	a2,a3,0x3
 246:	963e                	add	a2,a2,a5
            int curr_argc = base_argc;
            for (int i = 0; i < word_count; i++) {
                xargv[curr_argc++] = words[i];
 248:	6398                	ld	a4,0(a5)
 24a:	97843583          	ld	a1,-1672(s0)
 24e:	e198                	sd	a4,0(a1)
            for (int i = 0; i < word_count; i++) {
 250:	07a1                	addi	a5,a5,8
 252:	00858713          	addi	a4,a1,8
 256:	96e43c23          	sd	a4,-1672(s0)
 25a:	fec797e3          	bne	a5,a2,248 <main+0x248>
            }
            xargv[curr_argc] = 0;
 25e:	96843783          	ld	a5,-1688(s0)
 262:	9fb5                	addw	a5,a5,a3
 264:	078e                	slli	a5,a5,0x3
 266:	f9078793          	addi	a5,a5,-112
 26a:	97a2                	add	a5,a5,s0
 26c:	f007b023          	sd	zero,-256(a5)
            int pid = fork();
 270:	6aa000ef          	jal	91a <fork>
            if (pid == 0) {
 274:	e911                	bnez	a0,288 <main+0x288>
                exec(cmd, xargv);
 276:	e9040593          	addi	a1,s0,-368
 27a:	96043503          	ld	a0,-1696(s0)
 27e:	6dc000ef          	jal	95a <exec>
                exit(1);
 282:	4505                	li	a0,1
 284:	69e000ef          	jal	922 <exit>
            } else {
                int status;
                wait(&status);
 288:	98c40513          	addi	a0,s0,-1652
 28c:	69e000ef          	jal	92a <wait>
                if (status != 0) global_status = 1;
 290:	98c42783          	lw	a5,-1652(s0)
 294:	c781                	beqz	a5,29c <main+0x29c>
 296:	4785                	li	a5,1
 298:	96f43823          	sd	a5,-1680(s0)
            }
        }
    }

    exit(global_status);
 29c:	97043503          	ld	a0,-1680(s0)
 2a0:	682000ef          	jal	922 <exit>
    int cmd_idx = 1;
 2a4:	4685                	li	a3,1
    int n_limit = -1;
 2a6:	597d                	li	s2,-1
    char *cmd = argv[cmd_idx];
 2a8:	00369793          	slli	a5,a3,0x3
 2ac:	00f48733          	add	a4,s1,a5
 2b0:	631c                	ld	a5,0(a4)
 2b2:	96f43023          	sd	a5,-1696(s0)
    for (int i = cmd_idx; i < argc; i++) {
 2b6:	e9040793          	addi	a5,s0,-368
 2ba:	40d989bb          	subw	s3,s3,a3
 2be:	02099693          	slli	a3,s3,0x20
 2c2:	01d6d613          	srli	a2,a3,0x1d
 2c6:	963e                	add	a2,a2,a5
        xargv[base_argc++] = argv[i];
 2c8:	6314                	ld	a3,0(a4)
 2ca:	e394                	sd	a3,0(a5)
    for (int i = cmd_idx; i < argc; i++) {
 2cc:	0721                	addi	a4,a4,8
 2ce:	07a1                	addi	a5,a5,8
 2d0:	fec79ce3          	bne	a5,a2,2c8 <main+0x2c8>
 2d4:	0009879b          	sext.w	a5,s3
 2d8:	96f43423          	sd	a5,-1688(s0)
 2dc:	67413823          	sd	s4,1648(sp)
 2e0:	67513423          	sd	s5,1640(sp)
 2e4:	67613023          	sd	s6,1632(sp)
 2e8:	65713c23          	sd	s7,1624(sp)
 2ec:	65813823          	sd	s8,1616(sp)
 2f0:	65913423          	sd	s9,1608(sp)
 2f4:	65a13023          	sd	s10,1600(sp)
 2f8:	63b13c23          	sd	s11,1592(sp)
 2fc:	96843703          	ld	a4,-1688(s0)
 300:	00371793          	slli	a5,a4,0x3
 304:	e9040693          	addi	a3,s0,-368
 308:	97b6                	add	a5,a5,a3
 30a:	96f43c23          	sd	a5,-1672(s0)
    int global_status = 0;
 30e:	96043823          	sd	zero,-1680(s0)
    int n, buf_len = 0;
 312:	4c01                	li	s8,0
    while ((n = read(0, buf + buf_len, sizeof(buf) - buf_len - 1)) > 0) {
 314:	a9040c93          	addi	s9,s0,-1392
                    xargv[curr_argc] = 0;
 318:	00170d9b          	addiw	s11,a4,1
                if (n_limit == -1 && *p == '\n' && word_count > 0) {
 31c:	5afd                	li	s5,-1
 31e:	b5bd                	j	18c <main+0x18c>

0000000000000320 <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
 320:	1141                	addi	sp,sp,-16
 322:	e422                	sd	s0,8(sp)
 324:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
 326:	00004797          	auipc	a5,0x4
 32a:	d607a923          	sw	zero,-654(a5) # 4098 <threads+0x2088>
 32e:	00006797          	auipc	a5,0x6
 332:	de07a923          	sw	zero,-526(a5) # 6120 <threads+0x4110>
 336:	00008797          	auipc	a5,0x8
 33a:	e607a923          	sw	zero,-398(a5) # 81a8 <threads+0x6198>
 33e:	0000a797          	auipc	a5,0xa
 342:	ee07a923          	sw	zero,-270(a5) # a230 <threads+0x8220>
 346:	0000c797          	auipc	a5,0xc
 34a:	f607a923          	sw	zero,-142(a5) # c2b8 <threads+0xa2a8>
 34e:	0000e797          	auipc	a5,0xe
 352:	fe07a923          	sw	zero,-14(a5) # e340 <threads+0xc330>
 356:	00010797          	auipc	a5,0x10
 35a:	0607a923          	sw	zero,114(a5) # 103c8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
 35e:	4785                	li	a5,1
 360:	00002717          	auipc	a4,0x2
 364:	caf72823          	sw	a5,-848(a4) # 2010 <threads>
  current_tid = 0;
 368:	00002797          	auipc	a5,0x2
 36c:	c807ac23          	sw	zero,-872(a5) # 2000 <current_tid>
}
 370:	6422                	ld	s0,8(sp)
 372:	0141                	addi	sp,sp,16
 374:	8082                	ret

0000000000000376 <thread_self>:

int
thread_self(void)
{
 376:	1141                	addi	sp,sp,-16
 378:	e422                	sd	s0,8(sp)
 37a:	0800                	addi	s0,sp,16
  return current_tid;
}
 37c:	00002517          	auipc	a0,0x2
 380:	c8452503          	lw	a0,-892(a0) # 2000 <current_tid>
 384:	6422                	ld	s0,8(sp)
 386:	0141                	addi	sp,sp,16
 388:	8082                	ret

000000000000038a <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
 38a:	7139                	addi	sp,sp,-64
 38c:	fc06                	sd	ra,56(sp)
 38e:	f822                	sd	s0,48(sp)
 390:	f426                	sd	s1,40(sp)
 392:	f04a                	sd	s2,32(sp)
 394:	ec4e                	sd	s3,24(sp)
 396:	e852                	sd	s4,16(sp)
 398:	e456                	sd	s5,8(sp)
 39a:	e05a                	sd	s6,0(sp)
 39c:	0080                	addi	s0,sp,64
 39e:	8aaa                	mv	s5,a0
 3a0:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
 3a2:	00004797          	auipc	a5,0x4
 3a6:	cf678793          	addi	a5,a5,-778 # 4098 <threads+0x2088>
 3aa:	4485                	li	s1,1
 3ac:	6689                	lui	a3,0x2
 3ae:	08868693          	addi	a3,a3,136 # 2088 <threads+0x78>
 3b2:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
 3b4:	4398                	lw	a4,0(a5)
 3b6:	c719                	beqz	a4,3c4 <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
 3b8:	2485                	addiw	s1,s1,1
 3ba:	97b6                	add	a5,a5,a3
 3bc:	fec49ce3          	bne	s1,a2,3b4 <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 3c0:	54fd                	li	s1,-1
 3c2:	a0b9                	j	410 <thread_create+0x86>
  if (tid < 0) {
 3c4:	0604c163          	bltz	s1,426 <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 3c8:	6989                	lui	s3,0x2
 3ca:	08898993          	addi	s3,s3,136 # 2088 <threads+0x78>
 3ce:	03348933          	mul	s2,s1,s3
 3d2:	00890513          	addi	a0,s2,8
 3d6:	00002a17          	auipc	s4,0x2
 3da:	c3aa0a13          	addi	s4,s4,-966 # 2010 <threads>
 3de:	07000613          	li	a2,112
 3e2:	4581                	li	a1,0
 3e4:	9552                	add	a0,a0,s4
 3e6:	32a000ef          	jal	710 <memset>
  t->fn = fn;
 3ea:	012a07b3          	add	a5,s4,s2
 3ee:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 3f2:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 3f6:	994e                	add	s2,s2,s3
 3f8:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 3fa:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 3fe:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 402:	00000717          	auipc	a4,0x0
 406:	12070713          	addi	a4,a4,288 # 522 <thread_entry>
 40a:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 40c:	4709                	li	a4,2
 40e:	c398                	sw	a4,0(a5)

  return tid;
}
 410:	8526                	mv	a0,s1
 412:	70e2                	ld	ra,56(sp)
 414:	7442                	ld	s0,48(sp)
 416:	74a2                	ld	s1,40(sp)
 418:	7902                	ld	s2,32(sp)
 41a:	69e2                	ld	s3,24(sp)
 41c:	6a42                	ld	s4,16(sp)
 41e:	6aa2                	ld	s5,8(sp)
 420:	6b02                	ld	s6,0(sp)
 422:	6121                	addi	sp,sp,64
 424:	8082                	ret
    return -1;
 426:	54fd                	li	s1,-1
 428:	b7e5                	j	410 <thread_create+0x86>

000000000000042a <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 42a:	00002817          	auipc	a6,0x2
 42e:	bd682803          	lw	a6,-1066(a6) # 2000 <current_tid>
 432:	0018071b          	addiw	a4,a6,1
 436:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 43a:	00002897          	auipc	a7,0x2
 43e:	bd688893          	addi	a7,a7,-1066 # 2010 <threads>
 442:	6609                	lui	a2,0x2
 444:	08860613          	addi	a2,a2,136 # 2088 <threads+0x78>
 448:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 44a:	41f7569b          	sraiw	a3,a4,0x1f
 44e:	01d6d69b          	srliw	a3,a3,0x1d
 452:	00e687bb          	addw	a5,a3,a4
 456:	8b9d                	andi	a5,a5,7
 458:	9f95                	subw	a5,a5,a3
 45a:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 45e:	02c586b3          	mul	a3,a1,a2
 462:	96c6                	add	a3,a3,a7
 464:	4294                	lw	a3,0(a3)
 466:	00a68663          	beq	a3,a0,472 <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 46a:	2705                	addiw	a4,a4,1
 46c:	fc671fe3          	bne	a4,t1,44a <thread_yield+0x20>
 470:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 472:	0605ce63          	bltz	a1,4ee <thread_yield+0xc4>
{
 476:	1141                	addi	sp,sp,-16
 478:	e406                	sd	ra,8(sp)
 47a:	e022                	sd	s0,0(sp)
 47c:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 47e:	6709                	lui	a4,0x2
 480:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 484:	02e80733          	mul	a4,a6,a4
 488:	00002697          	auipc	a3,0x2
 48c:	b8868693          	addi	a3,a3,-1144 # 2010 <threads>
 490:	9736                	add	a4,a4,a3
 492:	4314                	lw	a3,0(a4)
 494:	4705                	li	a4,1
 496:	02e68f63          	beq	a3,a4,4d4 <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 49a:	00002517          	auipc	a0,0x2
 49e:	b7650513          	addi	a0,a0,-1162 # 2010 <threads>
 4a2:	6709                	lui	a4,0x2
 4a4:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 4a8:	02e585b3          	mul	a1,a1,a4
 4ac:	00b506b3          	add	a3,a0,a1
 4b0:	4605                	li	a2,1
 4b2:	c290                	sw	a2,0(a3)
  current_tid = next;
 4b4:	00002697          	auipc	a3,0x2
 4b8:	b4f6a623          	sw	a5,-1204(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 4bc:	05a1                	addi	a1,a1,8
 4be:	02e80833          	mul	a6,a6,a4
 4c2:	0821                	addi	a6,a6,8
 4c4:	95aa                	add	a1,a1,a0
 4c6:	9542                	add	a0,a0,a6
 4c8:	15c000ef          	jal	624 <thread_switch>
}
 4cc:	60a2                	ld	ra,8(sp)
 4ce:	6402                	ld	s0,0(sp)
 4d0:	0141                	addi	sp,sp,16
 4d2:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 4d4:	6709                	lui	a4,0x2
 4d6:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 4da:	02e80733          	mul	a4,a6,a4
 4de:	00002697          	auipc	a3,0x2
 4e2:	b3268693          	addi	a3,a3,-1230 # 2010 <threads>
 4e6:	9736                	add	a4,a4,a3
 4e8:	4689                	li	a3,2
 4ea:	c314                	sw	a3,0(a4)
 4ec:	b77d                	j	49a <thread_yield+0x70>
 4ee:	8082                	ret

00000000000004f0 <thread_exit>:

void
thread_exit(void)
{
 4f0:	1141                	addi	sp,sp,-16
 4f2:	e406                	sd	ra,8(sp)
 4f4:	e022                	sd	s0,0(sp)
 4f6:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 4f8:	00002717          	auipc	a4,0x2
 4fc:	b0872703          	lw	a4,-1272(a4) # 2000 <current_tid>
 500:	6789                	lui	a5,0x2
 502:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 506:	02f70733          	mul	a4,a4,a5
 50a:	00002797          	auipc	a5,0x2
 50e:	b0678793          	addi	a5,a5,-1274 # 2010 <threads>
 512:	97ba                	add	a5,a5,a4
 514:	470d                	li	a4,3
 516:	c398                	sw	a4,0(a5)
  thread_yield();
 518:	f13ff0ef          	jal	42a <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 51c:	4501                	li	a0,0
 51e:	404000ef          	jal	922 <exit>

0000000000000522 <thread_entry>:
{
 522:	1141                	addi	sp,sp,-16
 524:	e406                	sd	ra,8(sp)
 526:	e022                	sd	s0,0(sp)
 528:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 52a:	00002717          	auipc	a4,0x2
 52e:	ad672703          	lw	a4,-1322(a4) # 2000 <current_tid>
  t->fn(t->arg);
 532:	6789                	lui	a5,0x2
 534:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 538:	02f70733          	mul	a4,a4,a5
 53c:	00002797          	auipc	a5,0x2
 540:	ad478793          	addi	a5,a5,-1324 # 2010 <threads>
 544:	97ba                	add	a5,a5,a4
 546:	7fb8                	ld	a4,120(a5)
 548:	63c8                	ld	a0,128(a5)
 54a:	9702                	jalr	a4
  thread_exit();
 54c:	fa5ff0ef          	jal	4f0 <thread_exit>

0000000000000550 <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 550:	479d                	li	a5,7
 552:	08a7e363          	bltu	a5,a0,5d8 <thread_join+0x88>
{
 556:	7179                	addi	sp,sp,-48
 558:	f406                	sd	ra,40(sp)
 55a:	f022                	sd	s0,32(sp)
 55c:	e44e                	sd	s3,8(sp)
 55e:	1800                	addi	s0,sp,48
 560:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 562:	00002797          	auipc	a5,0x2
 566:	a9e7a783          	lw	a5,-1378(a5) # 2000 <current_tid>
 56a:	06a78963          	beq	a5,a0,5dc <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 56e:	6789                	lui	a5,0x2
 570:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 574:	02f507b3          	mul	a5,a0,a5
 578:	00002717          	auipc	a4,0x2
 57c:	a9870713          	addi	a4,a4,-1384 # 2010 <threads>
 580:	97ba                	add	a5,a5,a4
 582:	439c                	lw	a5,0(a5)
 584:	cfb1                	beqz	a5,5e0 <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 586:	470d                	li	a4,3
 588:	02e78663          	beq	a5,a4,5b4 <thread_join+0x64>
 58c:	ec26                	sd	s1,24(sp)
 58e:	e84a                	sd	s2,16(sp)
 590:	6789                	lui	a5,0x2
 592:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 596:	02f507b3          	mul	a5,a0,a5
 59a:	00002497          	auipc	s1,0x2
 59e:	a7648493          	addi	s1,s1,-1418 # 2010 <threads>
 5a2:	94be                	add	s1,s1,a5
 5a4:	490d                	li	s2,3
    thread_yield();
 5a6:	e85ff0ef          	jal	42a <thread_yield>
  while (threads[tid].state != T_EXITED) {
 5aa:	409c                	lw	a5,0(s1)
 5ac:	ff279de3          	bne	a5,s2,5a6 <thread_join+0x56>
 5b0:	64e2                	ld	s1,24(sp)
 5b2:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 5b4:	6789                	lui	a5,0x2
 5b6:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 5ba:	02f989b3          	mul	s3,s3,a5
 5be:	00002797          	auipc	a5,0x2
 5c2:	a5278793          	addi	a5,a5,-1454 # 2010 <threads>
 5c6:	97ce                	add	a5,a5,s3
 5c8:	0007a023          	sw	zero,0(a5)
  return 0;
 5cc:	4501                	li	a0,0
}
 5ce:	70a2                	ld	ra,40(sp)
 5d0:	7402                	ld	s0,32(sp)
 5d2:	69a2                	ld	s3,8(sp)
 5d4:	6145                	addi	sp,sp,48
 5d6:	8082                	ret
    return -1;
 5d8:	557d                	li	a0,-1
}
 5da:	8082                	ret
    return -1;
 5dc:	557d                	li	a0,-1
 5de:	bfc5                	j	5ce <thread_join+0x7e>
    return -1;
 5e0:	557d                	li	a0,-1
 5e2:	b7f5                	j	5ce <thread_join+0x7e>

00000000000005e4 <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 5e4:	1101                	addi	sp,sp,-32
 5e6:	ec06                	sd	ra,24(sp)
 5e8:	e822                	sd	s0,16(sp)
 5ea:	e426                	sd	s1,8(sp)
 5ec:	e04a                	sd	s2,0(sp)
 5ee:	1000                	addi	s0,sp,32
 5f0:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 5f2:	4905                	li	s2,1
 5f4:	a019                	j	5fa <mutex_lock+0x16>
    thread_yield();
 5f6:	e35ff0ef          	jal	42a <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 5fa:	87ca                	mv	a5,s2
 5fc:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 600:	2781                	sext.w	a5,a5
 602:	fbf5                	bnez	a5,5f6 <mutex_lock+0x12>
  }
}
 604:	60e2                	ld	ra,24(sp)
 606:	6442                	ld	s0,16(sp)
 608:	64a2                	ld	s1,8(sp)
 60a:	6902                	ld	s2,0(sp)
 60c:	6105                	addi	sp,sp,32
 60e:	8082                	ret

0000000000000610 <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 610:	1141                	addi	sp,sp,-16
 612:	e422                	sd	s0,8(sp)
 614:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 616:	0310000f          	fence	rw,w
 61a:	00052023          	sw	zero,0(a0)
}
 61e:	6422                	ld	s0,8(sp)
 620:	0141                	addi	sp,sp,16
 622:	8082                	ret

0000000000000624 <thread_switch>:
 624:	00153023          	sd	ra,0(a0)
 628:	00253423          	sd	sp,8(a0)
 62c:	e900                	sd	s0,16(a0)
 62e:	ed04                	sd	s1,24(a0)
 630:	03253023          	sd	s2,32(a0)
 634:	03353423          	sd	s3,40(a0)
 638:	03453823          	sd	s4,48(a0)
 63c:	03553c23          	sd	s5,56(a0)
 640:	05653023          	sd	s6,64(a0)
 644:	05753423          	sd	s7,72(a0)
 648:	05853823          	sd	s8,80(a0)
 64c:	05953c23          	sd	s9,88(a0)
 650:	07a53023          	sd	s10,96(a0)
 654:	07b53423          	sd	s11,104(a0)
 658:	0005b083          	ld	ra,0(a1)
 65c:	0085b103          	ld	sp,8(a1)
 660:	6980                	ld	s0,16(a1)
 662:	6d84                	ld	s1,24(a1)
 664:	0205b903          	ld	s2,32(a1)
 668:	0285b983          	ld	s3,40(a1)
 66c:	0305ba03          	ld	s4,48(a1)
 670:	0385ba83          	ld	s5,56(a1)
 674:	0405bb03          	ld	s6,64(a1)
 678:	0485bb83          	ld	s7,72(a1)
 67c:	0505bc03          	ld	s8,80(a1)
 680:	0585bc83          	ld	s9,88(a1)
 684:	0605bd03          	ld	s10,96(a1)
 688:	0685bd83          	ld	s11,104(a1)
 68c:	8082                	ret

000000000000068e <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 68e:	1141                	addi	sp,sp,-16
 690:	e406                	sd	ra,8(sp)
 692:	e022                	sd	s0,0(sp)
 694:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 696:	96bff0ef          	jal	0 <main>
  exit(r);
 69a:	288000ef          	jal	922 <exit>

000000000000069e <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 69e:	1141                	addi	sp,sp,-16
 6a0:	e422                	sd	s0,8(sp)
 6a2:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 6a4:	87aa                	mv	a5,a0
 6a6:	0585                	addi	a1,a1,1
 6a8:	0785                	addi	a5,a5,1
 6aa:	fff5c703          	lbu	a4,-1(a1)
 6ae:	fee78fa3          	sb	a4,-1(a5)
 6b2:	fb75                	bnez	a4,6a6 <strcpy+0x8>
    ;
  return os;
}
 6b4:	6422                	ld	s0,8(sp)
 6b6:	0141                	addi	sp,sp,16
 6b8:	8082                	ret

00000000000006ba <strcmp>:

int
strcmp(const char *p, const char *q)
{
 6ba:	1141                	addi	sp,sp,-16
 6bc:	e422                	sd	s0,8(sp)
 6be:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 6c0:	00054783          	lbu	a5,0(a0)
 6c4:	cb91                	beqz	a5,6d8 <strcmp+0x1e>
 6c6:	0005c703          	lbu	a4,0(a1)
 6ca:	00f71763          	bne	a4,a5,6d8 <strcmp+0x1e>
    p++, q++;
 6ce:	0505                	addi	a0,a0,1
 6d0:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 6d2:	00054783          	lbu	a5,0(a0)
 6d6:	fbe5                	bnez	a5,6c6 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 6d8:	0005c503          	lbu	a0,0(a1)
}
 6dc:	40a7853b          	subw	a0,a5,a0
 6e0:	6422                	ld	s0,8(sp)
 6e2:	0141                	addi	sp,sp,16
 6e4:	8082                	ret

00000000000006e6 <strlen>:

uint
strlen(const char *s)
{
 6e6:	1141                	addi	sp,sp,-16
 6e8:	e422                	sd	s0,8(sp)
 6ea:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 6ec:	00054783          	lbu	a5,0(a0)
 6f0:	cf91                	beqz	a5,70c <strlen+0x26>
 6f2:	0505                	addi	a0,a0,1
 6f4:	87aa                	mv	a5,a0
 6f6:	86be                	mv	a3,a5
 6f8:	0785                	addi	a5,a5,1
 6fa:	fff7c703          	lbu	a4,-1(a5)
 6fe:	ff65                	bnez	a4,6f6 <strlen+0x10>
 700:	40a6853b          	subw	a0,a3,a0
 704:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 706:	6422                	ld	s0,8(sp)
 708:	0141                	addi	sp,sp,16
 70a:	8082                	ret
  for (n = 0; s[n]; n++)
 70c:	4501                	li	a0,0
 70e:	bfe5                	j	706 <strlen+0x20>

0000000000000710 <memset>:

void *
memset(void *dst, int c, uint n)
{
 710:	1141                	addi	sp,sp,-16
 712:	e422                	sd	s0,8(sp)
 714:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 716:	ca19                	beqz	a2,72c <memset+0x1c>
 718:	87aa                	mv	a5,a0
 71a:	1602                	slli	a2,a2,0x20
 71c:	9201                	srli	a2,a2,0x20
 71e:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 722:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 726:	0785                	addi	a5,a5,1
 728:	fee79de3          	bne	a5,a4,722 <memset+0x12>
  }
  return dst;
}
 72c:	6422                	ld	s0,8(sp)
 72e:	0141                	addi	sp,sp,16
 730:	8082                	ret

0000000000000732 <strchr>:

char *
strchr(const char *s, char c)
{
 732:	1141                	addi	sp,sp,-16
 734:	e422                	sd	s0,8(sp)
 736:	0800                	addi	s0,sp,16
  for (; *s; s++)
 738:	00054783          	lbu	a5,0(a0)
 73c:	cb99                	beqz	a5,752 <strchr+0x20>
    if (*s == c)
 73e:	00f58763          	beq	a1,a5,74c <strchr+0x1a>
  for (; *s; s++)
 742:	0505                	addi	a0,a0,1
 744:	00054783          	lbu	a5,0(a0)
 748:	fbfd                	bnez	a5,73e <strchr+0xc>
      return (char *)s;
  return 0;
 74a:	4501                	li	a0,0
}
 74c:	6422                	ld	s0,8(sp)
 74e:	0141                	addi	sp,sp,16
 750:	8082                	ret
  return 0;
 752:	4501                	li	a0,0
 754:	bfe5                	j	74c <strchr+0x1a>

0000000000000756 <gets>:

char *
gets(char *buf, int max)
{
 756:	711d                	addi	sp,sp,-96
 758:	ec86                	sd	ra,88(sp)
 75a:	e8a2                	sd	s0,80(sp)
 75c:	e4a6                	sd	s1,72(sp)
 75e:	e0ca                	sd	s2,64(sp)
 760:	fc4e                	sd	s3,56(sp)
 762:	f852                	sd	s4,48(sp)
 764:	f456                	sd	s5,40(sp)
 766:	f05a                	sd	s6,32(sp)
 768:	ec5e                	sd	s7,24(sp)
 76a:	1080                	addi	s0,sp,96
 76c:	8baa                	mv	s7,a0
 76e:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 770:	892a                	mv	s2,a0
 772:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 774:	4aa9                	li	s5,10
 776:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 778:	89a6                	mv	s3,s1
 77a:	2485                	addiw	s1,s1,1
 77c:	0344d663          	bge	s1,s4,7a8 <gets+0x52>
    cc = read(0, &c, 1);
 780:	4605                	li	a2,1
 782:	faf40593          	addi	a1,s0,-81
 786:	4501                	li	a0,0
 788:	1b2000ef          	jal	93a <read>
    if (cc < 1)
 78c:	00a05e63          	blez	a0,7a8 <gets+0x52>
    buf[i++] = c;
 790:	faf44783          	lbu	a5,-81(s0)
 794:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 798:	01578763          	beq	a5,s5,7a6 <gets+0x50>
 79c:	0905                	addi	s2,s2,1
 79e:	fd679de3          	bne	a5,s6,778 <gets+0x22>
    buf[i++] = c;
 7a2:	89a6                	mv	s3,s1
 7a4:	a011                	j	7a8 <gets+0x52>
 7a6:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 7a8:	99de                	add	s3,s3,s7
 7aa:	00098023          	sb	zero,0(s3)
  return buf;
}
 7ae:	855e                	mv	a0,s7
 7b0:	60e6                	ld	ra,88(sp)
 7b2:	6446                	ld	s0,80(sp)
 7b4:	64a6                	ld	s1,72(sp)
 7b6:	6906                	ld	s2,64(sp)
 7b8:	79e2                	ld	s3,56(sp)
 7ba:	7a42                	ld	s4,48(sp)
 7bc:	7aa2                	ld	s5,40(sp)
 7be:	7b02                	ld	s6,32(sp)
 7c0:	6be2                	ld	s7,24(sp)
 7c2:	6125                	addi	sp,sp,96
 7c4:	8082                	ret

00000000000007c6 <stat>:

int
stat(const char *n, struct stat *st)
{
 7c6:	1101                	addi	sp,sp,-32
 7c8:	ec06                	sd	ra,24(sp)
 7ca:	e822                	sd	s0,16(sp)
 7cc:	e04a                	sd	s2,0(sp)
 7ce:	1000                	addi	s0,sp,32
 7d0:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 7d2:	4581                	li	a1,0
 7d4:	18e000ef          	jal	962 <open>
  if (fd < 0)
 7d8:	02054263          	bltz	a0,7fc <stat+0x36>
 7dc:	e426                	sd	s1,8(sp)
 7de:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 7e0:	85ca                	mv	a1,s2
 7e2:	198000ef          	jal	97a <fstat>
 7e6:	892a                	mv	s2,a0
  close(fd);
 7e8:	8526                	mv	a0,s1
 7ea:	160000ef          	jal	94a <close>
  return r;
 7ee:	64a2                	ld	s1,8(sp)
}
 7f0:	854a                	mv	a0,s2
 7f2:	60e2                	ld	ra,24(sp)
 7f4:	6442                	ld	s0,16(sp)
 7f6:	6902                	ld	s2,0(sp)
 7f8:	6105                	addi	sp,sp,32
 7fa:	8082                	ret
    return -1;
 7fc:	597d                	li	s2,-1
 7fe:	bfcd                	j	7f0 <stat+0x2a>

0000000000000800 <atoi>:

int
atoi(const char *s)
{
 800:	1141                	addi	sp,sp,-16
 802:	e422                	sd	s0,8(sp)
 804:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 806:	00054683          	lbu	a3,0(a0)
 80a:	fd06879b          	addiw	a5,a3,-48
 80e:	0ff7f793          	zext.b	a5,a5
 812:	4625                	li	a2,9
 814:	02f66863          	bltu	a2,a5,844 <atoi+0x44>
 818:	872a                	mv	a4,a0
  n = 0;
 81a:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 81c:	0705                	addi	a4,a4,1
 81e:	0025179b          	slliw	a5,a0,0x2
 822:	9fa9                	addw	a5,a5,a0
 824:	0017979b          	slliw	a5,a5,0x1
 828:	9fb5                	addw	a5,a5,a3
 82a:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 82e:	00074683          	lbu	a3,0(a4)
 832:	fd06879b          	addiw	a5,a3,-48
 836:	0ff7f793          	zext.b	a5,a5
 83a:	fef671e3          	bgeu	a2,a5,81c <atoi+0x1c>
  return n;
}
 83e:	6422                	ld	s0,8(sp)
 840:	0141                	addi	sp,sp,16
 842:	8082                	ret
  n = 0;
 844:	4501                	li	a0,0
 846:	bfe5                	j	83e <atoi+0x3e>

0000000000000848 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 848:	1141                	addi	sp,sp,-16
 84a:	e422                	sd	s0,8(sp)
 84c:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 84e:	02b57463          	bgeu	a0,a1,876 <memmove+0x2e>
    while (n-- > 0)
 852:	00c05f63          	blez	a2,870 <memmove+0x28>
 856:	1602                	slli	a2,a2,0x20
 858:	9201                	srli	a2,a2,0x20
 85a:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 85e:	872a                	mv	a4,a0
      *dst++ = *src++;
 860:	0585                	addi	a1,a1,1
 862:	0705                	addi	a4,a4,1
 864:	fff5c683          	lbu	a3,-1(a1)
 868:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 86c:	fef71ae3          	bne	a4,a5,860 <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 870:	6422                	ld	s0,8(sp)
 872:	0141                	addi	sp,sp,16
 874:	8082                	ret
    dst += n;
 876:	00c50733          	add	a4,a0,a2
    src += n;
 87a:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 87c:	fec05ae3          	blez	a2,870 <memmove+0x28>
 880:	fff6079b          	addiw	a5,a2,-1
 884:	1782                	slli	a5,a5,0x20
 886:	9381                	srli	a5,a5,0x20
 888:	fff7c793          	not	a5,a5
 88c:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 88e:	15fd                	addi	a1,a1,-1
 890:	177d                	addi	a4,a4,-1
 892:	0005c683          	lbu	a3,0(a1)
 896:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 89a:	fee79ae3          	bne	a5,a4,88e <memmove+0x46>
 89e:	bfc9                	j	870 <memmove+0x28>

00000000000008a0 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 8a0:	1141                	addi	sp,sp,-16
 8a2:	e422                	sd	s0,8(sp)
 8a4:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 8a6:	ca05                	beqz	a2,8d6 <memcmp+0x36>
 8a8:	fff6069b          	addiw	a3,a2,-1
 8ac:	1682                	slli	a3,a3,0x20
 8ae:	9281                	srli	a3,a3,0x20
 8b0:	0685                	addi	a3,a3,1
 8b2:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 8b4:	00054783          	lbu	a5,0(a0)
 8b8:	0005c703          	lbu	a4,0(a1)
 8bc:	00e79863          	bne	a5,a4,8cc <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 8c0:	0505                	addi	a0,a0,1
    p2++;
 8c2:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 8c4:	fed518e3          	bne	a0,a3,8b4 <memcmp+0x14>
  }
  return 0;
 8c8:	4501                	li	a0,0
 8ca:	a019                	j	8d0 <memcmp+0x30>
      return *p1 - *p2;
 8cc:	40e7853b          	subw	a0,a5,a4
}
 8d0:	6422                	ld	s0,8(sp)
 8d2:	0141                	addi	sp,sp,16
 8d4:	8082                	ret
  return 0;
 8d6:	4501                	li	a0,0
 8d8:	bfe5                	j	8d0 <memcmp+0x30>

00000000000008da <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 8da:	1141                	addi	sp,sp,-16
 8dc:	e406                	sd	ra,8(sp)
 8de:	e022                	sd	s0,0(sp)
 8e0:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 8e2:	f67ff0ef          	jal	848 <memmove>
}
 8e6:	60a2                	ld	ra,8(sp)
 8e8:	6402                	ld	s0,0(sp)
 8ea:	0141                	addi	sp,sp,16
 8ec:	8082                	ret

00000000000008ee <sbrk>:

char *
sbrk(int n)
{
 8ee:	1141                	addi	sp,sp,-16
 8f0:	e406                	sd	ra,8(sp)
 8f2:	e022                	sd	s0,0(sp)
 8f4:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 8f6:	4585                	li	a1,1
 8f8:	0b2000ef          	jal	9aa <sys_sbrk>
}
 8fc:	60a2                	ld	ra,8(sp)
 8fe:	6402                	ld	s0,0(sp)
 900:	0141                	addi	sp,sp,16
 902:	8082                	ret

0000000000000904 <sbrklazy>:

char *
sbrklazy(int n)
{
 904:	1141                	addi	sp,sp,-16
 906:	e406                	sd	ra,8(sp)
 908:	e022                	sd	s0,0(sp)
 90a:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 90c:	4589                	li	a1,2
 90e:	09c000ef          	jal	9aa <sys_sbrk>
}
 912:	60a2                	ld	ra,8(sp)
 914:	6402                	ld	s0,0(sp)
 916:	0141                	addi	sp,sp,16
 918:	8082                	ret

000000000000091a <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 91a:	4885                	li	a7,1
 ecall
 91c:	00000073          	ecall
 ret
 920:	8082                	ret

0000000000000922 <exit>:
.global exit
exit:
 li a7, SYS_exit
 922:	4889                	li	a7,2
 ecall
 924:	00000073          	ecall
 ret
 928:	8082                	ret

000000000000092a <wait>:
.global wait
wait:
 li a7, SYS_wait
 92a:	488d                	li	a7,3
 ecall
 92c:	00000073          	ecall
 ret
 930:	8082                	ret

0000000000000932 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 932:	4891                	li	a7,4
 ecall
 934:	00000073          	ecall
 ret
 938:	8082                	ret

000000000000093a <read>:
.global read
read:
 li a7, SYS_read
 93a:	4895                	li	a7,5
 ecall
 93c:	00000073          	ecall
 ret
 940:	8082                	ret

0000000000000942 <write>:
.global write
write:
 li a7, SYS_write
 942:	48c1                	li	a7,16
 ecall
 944:	00000073          	ecall
 ret
 948:	8082                	ret

000000000000094a <close>:
.global close
close:
 li a7, SYS_close
 94a:	48d5                	li	a7,21
 ecall
 94c:	00000073          	ecall
 ret
 950:	8082                	ret

0000000000000952 <kill>:
.global kill
kill:
 li a7, SYS_kill
 952:	4899                	li	a7,6
 ecall
 954:	00000073          	ecall
 ret
 958:	8082                	ret

000000000000095a <exec>:
.global exec
exec:
 li a7, SYS_exec
 95a:	489d                	li	a7,7
 ecall
 95c:	00000073          	ecall
 ret
 960:	8082                	ret

0000000000000962 <open>:
.global open
open:
 li a7, SYS_open
 962:	48bd                	li	a7,15
 ecall
 964:	00000073          	ecall
 ret
 968:	8082                	ret

000000000000096a <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 96a:	48c5                	li	a7,17
 ecall
 96c:	00000073          	ecall
 ret
 970:	8082                	ret

0000000000000972 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 972:	48c9                	li	a7,18
 ecall
 974:	00000073          	ecall
 ret
 978:	8082                	ret

000000000000097a <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 97a:	48a1                	li	a7,8
 ecall
 97c:	00000073          	ecall
 ret
 980:	8082                	ret

0000000000000982 <link>:
.global link
link:
 li a7, SYS_link
 982:	48cd                	li	a7,19
 ecall
 984:	00000073          	ecall
 ret
 988:	8082                	ret

000000000000098a <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 98a:	48d1                	li	a7,20
 ecall
 98c:	00000073          	ecall
 ret
 990:	8082                	ret

0000000000000992 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 992:	48a5                	li	a7,9
 ecall
 994:	00000073          	ecall
 ret
 998:	8082                	ret

000000000000099a <dup>:
.global dup
dup:
 li a7, SYS_dup
 99a:	48a9                	li	a7,10
 ecall
 99c:	00000073          	ecall
 ret
 9a0:	8082                	ret

00000000000009a2 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 9a2:	48ad                	li	a7,11
 ecall
 9a4:	00000073          	ecall
 ret
 9a8:	8082                	ret

00000000000009aa <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 9aa:	48b1                	li	a7,12
 ecall
 9ac:	00000073          	ecall
 ret
 9b0:	8082                	ret

00000000000009b2 <pause>:
.global pause
pause:
 li a7, SYS_pause
 9b2:	48b5                	li	a7,13
 ecall
 9b4:	00000073          	ecall
 ret
 9b8:	8082                	ret

00000000000009ba <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 9ba:	48b9                	li	a7,14
 ecall
 9bc:	00000073          	ecall
 ret
 9c0:	8082                	ret

00000000000009c2 <sync>:
.global sync
sync:
 li a7, SYS_sync
 9c2:	48d9                	li	a7,22
 ecall
 9c4:	00000073          	ecall
 ret
 9c8:	8082                	ret

00000000000009ca <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 9ca:	48e5                	li	a7,25
 ecall
 9cc:	00000073          	ecall
 ret
 9d0:	8082                	ret

00000000000009d2 <trace>:
.global trace
trace:
 li a7, SYS_trace
 9d2:	48f1                	li	a7,28
 ecall
 9d4:	00000073          	ecall
 ret
 9d8:	8082                	ret

00000000000009da <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 9da:	48e9                	li	a7,26
 ecall
 9dc:	00000073          	ecall
 ret
 9e0:	8082                	ret

00000000000009e2 <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 9e2:	48ed                	li	a7,27
 ecall
 9e4:	00000073          	ecall
 ret
 9e8:	8082                	ret

00000000000009ea <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 9ea:	48dd                	li	a7,23
 ecall
 9ec:	00000073          	ecall
 ret
 9f0:	8082                	ret

00000000000009f2 <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 9f2:	48e1                	li	a7,24
 ecall
 9f4:	00000073          	ecall
 ret
 9f8:	8082                	ret

00000000000009fa <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 9fa:	1101                	addi	sp,sp,-32
 9fc:	ec06                	sd	ra,24(sp)
 9fe:	e822                	sd	s0,16(sp)
 a00:	1000                	addi	s0,sp,32
 a02:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 a06:	4605                	li	a2,1
 a08:	fef40593          	addi	a1,s0,-17
 a0c:	f37ff0ef          	jal	942 <write>
}
 a10:	60e2                	ld	ra,24(sp)
 a12:	6442                	ld	s0,16(sp)
 a14:	6105                	addi	sp,sp,32
 a16:	8082                	ret

0000000000000a18 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 a18:	715d                	addi	sp,sp,-80
 a1a:	e486                	sd	ra,72(sp)
 a1c:	e0a2                	sd	s0,64(sp)
 a1e:	f84a                	sd	s2,48(sp)
 a20:	0880                	addi	s0,sp,80
 a22:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 a24:	c299                	beqz	a3,a2a <printint+0x12>
 a26:	0805c363          	bltz	a1,aac <printint+0x94>
  neg = 0;
 a2a:	4881                	li	a7,0
 a2c:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 a30:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 a32:	00000517          	auipc	a0,0x0
 a36:	54e50513          	addi	a0,a0,1358 # f80 <digits>
 a3a:	883e                	mv	a6,a5
 a3c:	2785                	addiw	a5,a5,1
 a3e:	02c5f733          	remu	a4,a1,a2
 a42:	972a                	add	a4,a4,a0
 a44:	00074703          	lbu	a4,0(a4)
 a48:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 a4c:	872e                	mv	a4,a1
 a4e:	02c5d5b3          	divu	a1,a1,a2
 a52:	0685                	addi	a3,a3,1
 a54:	fec773e3          	bgeu	a4,a2,a3a <printint+0x22>
  if (neg)
 a58:	00088b63          	beqz	a7,a6e <printint+0x56>
    buf[i++] = '-';
 a5c:	fd078793          	addi	a5,a5,-48
 a60:	97a2                	add	a5,a5,s0
 a62:	02d00713          	li	a4,45
 a66:	fee78423          	sb	a4,-24(a5)
 a6a:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 a6e:	02f05a63          	blez	a5,aa2 <printint+0x8a>
 a72:	fc26                	sd	s1,56(sp)
 a74:	f44e                	sd	s3,40(sp)
 a76:	fb840713          	addi	a4,s0,-72
 a7a:	00f704b3          	add	s1,a4,a5
 a7e:	fff70993          	addi	s3,a4,-1
 a82:	99be                	add	s3,s3,a5
 a84:	37fd                	addiw	a5,a5,-1
 a86:	1782                	slli	a5,a5,0x20
 a88:	9381                	srli	a5,a5,0x20
 a8a:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 a8e:	fff4c583          	lbu	a1,-1(s1)
 a92:	854a                	mv	a0,s2
 a94:	f67ff0ef          	jal	9fa <putc>
  while (--i >= 0)
 a98:	14fd                	addi	s1,s1,-1
 a9a:	ff349ae3          	bne	s1,s3,a8e <printint+0x76>
 a9e:	74e2                	ld	s1,56(sp)
 aa0:	79a2                	ld	s3,40(sp)
}
 aa2:	60a6                	ld	ra,72(sp)
 aa4:	6406                	ld	s0,64(sp)
 aa6:	7942                	ld	s2,48(sp)
 aa8:	6161                	addi	sp,sp,80
 aaa:	8082                	ret
    x = -xx;
 aac:	40b005b3          	neg	a1,a1
    neg = 1;
 ab0:	4885                	li	a7,1
    x = -xx;
 ab2:	bfad                	j	a2c <printint+0x14>

0000000000000ab4 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 ab4:	711d                	addi	sp,sp,-96
 ab6:	ec86                	sd	ra,88(sp)
 ab8:	e8a2                	sd	s0,80(sp)
 aba:	e0ca                	sd	s2,64(sp)
 abc:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 abe:	0005c903          	lbu	s2,0(a1)
 ac2:	28090663          	beqz	s2,d4e <vprintf+0x29a>
 ac6:	e4a6                	sd	s1,72(sp)
 ac8:	fc4e                	sd	s3,56(sp)
 aca:	f852                	sd	s4,48(sp)
 acc:	f456                	sd	s5,40(sp)
 ace:	f05a                	sd	s6,32(sp)
 ad0:	ec5e                	sd	s7,24(sp)
 ad2:	e862                	sd	s8,16(sp)
 ad4:	e466                	sd	s9,8(sp)
 ad6:	8b2a                	mv	s6,a0
 ad8:	8a2e                	mv	s4,a1
 ada:	8bb2                	mv	s7,a2
  state = 0;
 adc:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 ade:	4481                	li	s1,0
 ae0:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 ae2:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 ae6:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 aea:	06c00c93          	li	s9,108
 aee:	a005                	j	b0e <vprintf+0x5a>
        putc(fd, c0);
 af0:	85ca                	mv	a1,s2
 af2:	855a                	mv	a0,s6
 af4:	f07ff0ef          	jal	9fa <putc>
 af8:	a019                	j	afe <vprintf+0x4a>
    } else if (state == '%') {
 afa:	03598263          	beq	s3,s5,b1e <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 afe:	2485                	addiw	s1,s1,1
 b00:	8726                	mv	a4,s1
 b02:	009a07b3          	add	a5,s4,s1
 b06:	0007c903          	lbu	s2,0(a5)
 b0a:	22090a63          	beqz	s2,d3e <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 b0e:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 b12:	fe0994e3          	bnez	s3,afa <vprintf+0x46>
      if (c0 == '%') {
 b16:	fd579de3          	bne	a5,s5,af0 <vprintf+0x3c>
        state = '%';
 b1a:	89be                	mv	s3,a5
 b1c:	b7cd                	j	afe <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 b1e:	00ea06b3          	add	a3,s4,a4
 b22:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 b26:	8636                	mv	a2,a3
      if (c1)
 b28:	c681                	beqz	a3,b30 <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 b2a:	9752                	add	a4,a4,s4
 b2c:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 b30:	05878363          	beq	a5,s8,b76 <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 b34:	05978d63          	beq	a5,s9,b8e <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 b38:	07500713          	li	a4,117
 b3c:	0ee78763          	beq	a5,a4,c2a <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 b40:	07800713          	li	a4,120
 b44:	12e78963          	beq	a5,a4,c76 <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 b48:	07000713          	li	a4,112
 b4c:	14e78e63          	beq	a5,a4,ca8 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 b50:	06300713          	li	a4,99
 b54:	18e78e63          	beq	a5,a4,cf0 <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 b58:	07300713          	li	a4,115
 b5c:	1ae78463          	beq	a5,a4,d04 <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 b60:	02500713          	li	a4,37
 b64:	04e79563          	bne	a5,a4,bae <vprintf+0xfa>
        putc(fd, '%');
 b68:	02500593          	li	a1,37
 b6c:	855a                	mv	a0,s6
 b6e:	e8dff0ef          	jal	9fa <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 b72:	4981                	li	s3,0
 b74:	b769                	j	afe <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 b76:	008b8913          	addi	s2,s7,8
 b7a:	4685                	li	a3,1
 b7c:	4629                	li	a2,10
 b7e:	000ba583          	lw	a1,0(s7)
 b82:	855a                	mv	a0,s6
 b84:	e95ff0ef          	jal	a18 <printint>
 b88:	8bca                	mv	s7,s2
      state = 0;
 b8a:	4981                	li	s3,0
 b8c:	bf8d                	j	afe <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 b8e:	06400793          	li	a5,100
 b92:	02f68963          	beq	a3,a5,bc4 <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 b96:	06c00793          	li	a5,108
 b9a:	04f68263          	beq	a3,a5,bde <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 b9e:	07500793          	li	a5,117
 ba2:	0af68063          	beq	a3,a5,c42 <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 ba6:	07800793          	li	a5,120
 baa:	0ef68263          	beq	a3,a5,c8e <vprintf+0x1da>
        putc(fd, '%');
 bae:	02500593          	li	a1,37
 bb2:	855a                	mv	a0,s6
 bb4:	e47ff0ef          	jal	9fa <putc>
        putc(fd, c0);
 bb8:	85ca                	mv	a1,s2
 bba:	855a                	mv	a0,s6
 bbc:	e3fff0ef          	jal	9fa <putc>
      state = 0;
 bc0:	4981                	li	s3,0
 bc2:	bf35                	j	afe <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 bc4:	008b8913          	addi	s2,s7,8
 bc8:	4685                	li	a3,1
 bca:	4629                	li	a2,10
 bcc:	000bb583          	ld	a1,0(s7)
 bd0:	855a                	mv	a0,s6
 bd2:	e47ff0ef          	jal	a18 <printint>
        i += 1;
 bd6:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 bd8:	8bca                	mv	s7,s2
      state = 0;
 bda:	4981                	li	s3,0
        i += 1;
 bdc:	b70d                	j	afe <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 bde:	06400793          	li	a5,100
 be2:	02f60763          	beq	a2,a5,c10 <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 be6:	07500793          	li	a5,117
 bea:	06f60963          	beq	a2,a5,c5c <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 bee:	07800793          	li	a5,120
 bf2:	faf61ee3          	bne	a2,a5,bae <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 bf6:	008b8913          	addi	s2,s7,8
 bfa:	4681                	li	a3,0
 bfc:	4641                	li	a2,16
 bfe:	000bb583          	ld	a1,0(s7)
 c02:	855a                	mv	a0,s6
 c04:	e15ff0ef          	jal	a18 <printint>
        i += 2;
 c08:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 c0a:	8bca                	mv	s7,s2
      state = 0;
 c0c:	4981                	li	s3,0
        i += 2;
 c0e:	bdc5                	j	afe <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 c10:	008b8913          	addi	s2,s7,8
 c14:	4685                	li	a3,1
 c16:	4629                	li	a2,10
 c18:	000bb583          	ld	a1,0(s7)
 c1c:	855a                	mv	a0,s6
 c1e:	dfbff0ef          	jal	a18 <printint>
        i += 2;
 c22:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 c24:	8bca                	mv	s7,s2
      state = 0;
 c26:	4981                	li	s3,0
        i += 2;
 c28:	bdd9                	j	afe <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 c2a:	008b8913          	addi	s2,s7,8
 c2e:	4681                	li	a3,0
 c30:	4629                	li	a2,10
 c32:	000be583          	lwu	a1,0(s7)
 c36:	855a                	mv	a0,s6
 c38:	de1ff0ef          	jal	a18 <printint>
 c3c:	8bca                	mv	s7,s2
      state = 0;
 c3e:	4981                	li	s3,0
 c40:	bd7d                	j	afe <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 c42:	008b8913          	addi	s2,s7,8
 c46:	4681                	li	a3,0
 c48:	4629                	li	a2,10
 c4a:	000bb583          	ld	a1,0(s7)
 c4e:	855a                	mv	a0,s6
 c50:	dc9ff0ef          	jal	a18 <printint>
        i += 1;
 c54:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 c56:	8bca                	mv	s7,s2
      state = 0;
 c58:	4981                	li	s3,0
        i += 1;
 c5a:	b555                	j	afe <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 c5c:	008b8913          	addi	s2,s7,8
 c60:	4681                	li	a3,0
 c62:	4629                	li	a2,10
 c64:	000bb583          	ld	a1,0(s7)
 c68:	855a                	mv	a0,s6
 c6a:	dafff0ef          	jal	a18 <printint>
        i += 2;
 c6e:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 c70:	8bca                	mv	s7,s2
      state = 0;
 c72:	4981                	li	s3,0
        i += 2;
 c74:	b569                	j	afe <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 c76:	008b8913          	addi	s2,s7,8
 c7a:	4681                	li	a3,0
 c7c:	4641                	li	a2,16
 c7e:	000be583          	lwu	a1,0(s7)
 c82:	855a                	mv	a0,s6
 c84:	d95ff0ef          	jal	a18 <printint>
 c88:	8bca                	mv	s7,s2
      state = 0;
 c8a:	4981                	li	s3,0
 c8c:	bd8d                	j	afe <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 c8e:	008b8913          	addi	s2,s7,8
 c92:	4681                	li	a3,0
 c94:	4641                	li	a2,16
 c96:	000bb583          	ld	a1,0(s7)
 c9a:	855a                	mv	a0,s6
 c9c:	d7dff0ef          	jal	a18 <printint>
        i += 1;
 ca0:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 ca2:	8bca                	mv	s7,s2
      state = 0;
 ca4:	4981                	li	s3,0
        i += 1;
 ca6:	bda1                	j	afe <vprintf+0x4a>
 ca8:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 caa:	008b8d13          	addi	s10,s7,8
 cae:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 cb2:	03000593          	li	a1,48
 cb6:	855a                	mv	a0,s6
 cb8:	d43ff0ef          	jal	9fa <putc>
  putc(fd, 'x');
 cbc:	07800593          	li	a1,120
 cc0:	855a                	mv	a0,s6
 cc2:	d39ff0ef          	jal	9fa <putc>
 cc6:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 cc8:	00000b97          	auipc	s7,0x0
 ccc:	2b8b8b93          	addi	s7,s7,696 # f80 <digits>
 cd0:	03c9d793          	srli	a5,s3,0x3c
 cd4:	97de                	add	a5,a5,s7
 cd6:	0007c583          	lbu	a1,0(a5)
 cda:	855a                	mv	a0,s6
 cdc:	d1fff0ef          	jal	9fa <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 ce0:	0992                	slli	s3,s3,0x4
 ce2:	397d                	addiw	s2,s2,-1
 ce4:	fe0916e3          	bnez	s2,cd0 <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 ce8:	8bea                	mv	s7,s10
      state = 0;
 cea:	4981                	li	s3,0
 cec:	6d02                	ld	s10,0(sp)
 cee:	bd01                	j	afe <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 cf0:	008b8913          	addi	s2,s7,8
 cf4:	000bc583          	lbu	a1,0(s7)
 cf8:	855a                	mv	a0,s6
 cfa:	d01ff0ef          	jal	9fa <putc>
 cfe:	8bca                	mv	s7,s2
      state = 0;
 d00:	4981                	li	s3,0
 d02:	bbf5                	j	afe <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 d04:	008b8993          	addi	s3,s7,8
 d08:	000bb903          	ld	s2,0(s7)
 d0c:	00090f63          	beqz	s2,d2a <vprintf+0x276>
        for (; *s; s++)
 d10:	00094583          	lbu	a1,0(s2)
 d14:	c195                	beqz	a1,d38 <vprintf+0x284>
          putc(fd, *s);
 d16:	855a                	mv	a0,s6
 d18:	ce3ff0ef          	jal	9fa <putc>
        for (; *s; s++)
 d1c:	0905                	addi	s2,s2,1
 d1e:	00094583          	lbu	a1,0(s2)
 d22:	f9f5                	bnez	a1,d16 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 d24:	8bce                	mv	s7,s3
      state = 0;
 d26:	4981                	li	s3,0
 d28:	bbd9                	j	afe <vprintf+0x4a>
          s = "(null)";
 d2a:	00000917          	auipc	s2,0x0
 d2e:	24e90913          	addi	s2,s2,590 # f78 <malloc+0x142>
        for (; *s; s++)
 d32:	02800593          	li	a1,40
 d36:	b7c5                	j	d16 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 d38:	8bce                	mv	s7,s3
      state = 0;
 d3a:	4981                	li	s3,0
 d3c:	b3c9                	j	afe <vprintf+0x4a>
 d3e:	64a6                	ld	s1,72(sp)
 d40:	79e2                	ld	s3,56(sp)
 d42:	7a42                	ld	s4,48(sp)
 d44:	7aa2                	ld	s5,40(sp)
 d46:	7b02                	ld	s6,32(sp)
 d48:	6be2                	ld	s7,24(sp)
 d4a:	6c42                	ld	s8,16(sp)
 d4c:	6ca2                	ld	s9,8(sp)
    }
  }
}
 d4e:	60e6                	ld	ra,88(sp)
 d50:	6446                	ld	s0,80(sp)
 d52:	6906                	ld	s2,64(sp)
 d54:	6125                	addi	sp,sp,96
 d56:	8082                	ret

0000000000000d58 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 d58:	715d                	addi	sp,sp,-80
 d5a:	ec06                	sd	ra,24(sp)
 d5c:	e822                	sd	s0,16(sp)
 d5e:	1000                	addi	s0,sp,32
 d60:	e010                	sd	a2,0(s0)
 d62:	e414                	sd	a3,8(s0)
 d64:	e818                	sd	a4,16(s0)
 d66:	ec1c                	sd	a5,24(s0)
 d68:	03043023          	sd	a6,32(s0)
 d6c:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 d70:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 d74:	8622                	mv	a2,s0
 d76:	d3fff0ef          	jal	ab4 <vprintf>
}
 d7a:	60e2                	ld	ra,24(sp)
 d7c:	6442                	ld	s0,16(sp)
 d7e:	6161                	addi	sp,sp,80
 d80:	8082                	ret

0000000000000d82 <printf>:

void
printf(const char *fmt, ...)
{
 d82:	711d                	addi	sp,sp,-96
 d84:	ec06                	sd	ra,24(sp)
 d86:	e822                	sd	s0,16(sp)
 d88:	1000                	addi	s0,sp,32
 d8a:	e40c                	sd	a1,8(s0)
 d8c:	e810                	sd	a2,16(s0)
 d8e:	ec14                	sd	a3,24(s0)
 d90:	f018                	sd	a4,32(s0)
 d92:	f41c                	sd	a5,40(s0)
 d94:	03043823          	sd	a6,48(s0)
 d98:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 d9c:	00840613          	addi	a2,s0,8
 da0:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 da4:	85aa                	mv	a1,a0
 da6:	4505                	li	a0,1
 da8:	d0dff0ef          	jal	ab4 <vprintf>
}
 dac:	60e2                	ld	ra,24(sp)
 dae:	6442                	ld	s0,16(sp)
 db0:	6125                	addi	sp,sp,96
 db2:	8082                	ret

0000000000000db4 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 db4:	1141                	addi	sp,sp,-16
 db6:	e422                	sd	s0,8(sp)
 db8:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 dba:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 dbe:	00001797          	auipc	a5,0x1
 dc2:	24a7b783          	ld	a5,586(a5) # 2008 <freep>
 dc6:	a02d                	j	df0 <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 dc8:	4618                	lw	a4,8(a2)
 dca:	9f2d                	addw	a4,a4,a1
 dcc:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 dd0:	6398                	ld	a4,0(a5)
 dd2:	6310                	ld	a2,0(a4)
 dd4:	a83d                	j	e12 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 dd6:	ff852703          	lw	a4,-8(a0)
 dda:	9f31                	addw	a4,a4,a2
 ddc:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 dde:	ff053683          	ld	a3,-16(a0)
 de2:	a091                	j	e26 <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 de4:	6398                	ld	a4,0(a5)
 de6:	00e7e463          	bltu	a5,a4,dee <free+0x3a>
 dea:	00e6ea63          	bltu	a3,a4,dfe <free+0x4a>
{
 dee:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 df0:	fed7fae3          	bgeu	a5,a3,de4 <free+0x30>
 df4:	6398                	ld	a4,0(a5)
 df6:	00e6e463          	bltu	a3,a4,dfe <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 dfa:	fee7eae3          	bltu	a5,a4,dee <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 dfe:	ff852583          	lw	a1,-8(a0)
 e02:	6390                	ld	a2,0(a5)
 e04:	02059813          	slli	a6,a1,0x20
 e08:	01c85713          	srli	a4,a6,0x1c
 e0c:	9736                	add	a4,a4,a3
 e0e:	fae60de3          	beq	a2,a4,dc8 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 e12:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 e16:	4790                	lw	a2,8(a5)
 e18:	02061593          	slli	a1,a2,0x20
 e1c:	01c5d713          	srli	a4,a1,0x1c
 e20:	973e                	add	a4,a4,a5
 e22:	fae68ae3          	beq	a3,a4,dd6 <free+0x22>
    p->s.ptr = bp->s.ptr;
 e26:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 e28:	00001717          	auipc	a4,0x1
 e2c:	1ef73023          	sd	a5,480(a4) # 2008 <freep>
}
 e30:	6422                	ld	s0,8(sp)
 e32:	0141                	addi	sp,sp,16
 e34:	8082                	ret

0000000000000e36 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 e36:	7139                	addi	sp,sp,-64
 e38:	fc06                	sd	ra,56(sp)
 e3a:	f822                	sd	s0,48(sp)
 e3c:	f426                	sd	s1,40(sp)
 e3e:	ec4e                	sd	s3,24(sp)
 e40:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 e42:	02051493          	slli	s1,a0,0x20
 e46:	9081                	srli	s1,s1,0x20
 e48:	04bd                	addi	s1,s1,15
 e4a:	8091                	srli	s1,s1,0x4
 e4c:	0014899b          	addiw	s3,s1,1
 e50:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 e52:	00001517          	auipc	a0,0x1
 e56:	1b653503          	ld	a0,438(a0) # 2008 <freep>
 e5a:	c915                	beqz	a0,e8e <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 e5c:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 e5e:	4798                	lw	a4,8(a5)
 e60:	08977a63          	bgeu	a4,s1,ef4 <malloc+0xbe>
 e64:	f04a                	sd	s2,32(sp)
 e66:	e852                	sd	s4,16(sp)
 e68:	e456                	sd	s5,8(sp)
 e6a:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 e6c:	8a4e                	mv	s4,s3
 e6e:	0009871b          	sext.w	a4,s3
 e72:	6685                	lui	a3,0x1
 e74:	00d77363          	bgeu	a4,a3,e7a <malloc+0x44>
 e78:	6a05                	lui	s4,0x1
 e7a:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 e7e:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 e82:	00001917          	auipc	s2,0x1
 e86:	18690913          	addi	s2,s2,390 # 2008 <freep>
  if (p == SBRK_ERROR)
 e8a:	5afd                	li	s5,-1
 e8c:	a081                	j	ecc <malloc+0x96>
 e8e:	f04a                	sd	s2,32(sp)
 e90:	e852                	sd	s4,16(sp)
 e92:	e456                	sd	s5,8(sp)
 e94:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 e96:	00011797          	auipc	a5,0x11
 e9a:	5ba78793          	addi	a5,a5,1466 # 12450 <base>
 e9e:	00001717          	auipc	a4,0x1
 ea2:	16f73523          	sd	a5,362(a4) # 2008 <freep>
 ea6:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 ea8:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 eac:	b7c1                	j	e6c <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 eae:	6398                	ld	a4,0(a5)
 eb0:	e118                	sd	a4,0(a0)
 eb2:	a8a9                	j	f0c <malloc+0xd6>
  hp->s.size = nu;
 eb4:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 eb8:	0541                	addi	a0,a0,16
 eba:	efbff0ef          	jal	db4 <free>
  return freep;
 ebe:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 ec2:	c12d                	beqz	a0,f24 <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 ec4:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 ec6:	4798                	lw	a4,8(a5)
 ec8:	02977263          	bgeu	a4,s1,eec <malloc+0xb6>
    if (p == freep)
 ecc:	00093703          	ld	a4,0(s2)
 ed0:	853e                	mv	a0,a5
 ed2:	fef719e3          	bne	a4,a5,ec4 <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 ed6:	8552                	mv	a0,s4
 ed8:	a17ff0ef          	jal	8ee <sbrk>
  if (p == SBRK_ERROR)
 edc:	fd551ce3          	bne	a0,s5,eb4 <malloc+0x7e>
        return 0;
 ee0:	4501                	li	a0,0
 ee2:	7902                	ld	s2,32(sp)
 ee4:	6a42                	ld	s4,16(sp)
 ee6:	6aa2                	ld	s5,8(sp)
 ee8:	6b02                	ld	s6,0(sp)
 eea:	a03d                	j	f18 <malloc+0xe2>
 eec:	7902                	ld	s2,32(sp)
 eee:	6a42                	ld	s4,16(sp)
 ef0:	6aa2                	ld	s5,8(sp)
 ef2:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 ef4:	fae48de3          	beq	s1,a4,eae <malloc+0x78>
        p->s.size -= nunits;
 ef8:	4137073b          	subw	a4,a4,s3
 efc:	c798                	sw	a4,8(a5)
        p += p->s.size;
 efe:	02071693          	slli	a3,a4,0x20
 f02:	01c6d713          	srli	a4,a3,0x1c
 f06:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 f08:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 f0c:	00001717          	auipc	a4,0x1
 f10:	0ea73e23          	sd	a0,252(a4) # 2008 <freep>
      return (void *)(p + 1);
 f14:	01078513          	addi	a0,a5,16
  }
}
 f18:	70e2                	ld	ra,56(sp)
 f1a:	7442                	ld	s0,48(sp)
 f1c:	74a2                	ld	s1,40(sp)
 f1e:	69e2                	ld	s3,24(sp)
 f20:	6121                	addi	sp,sp,64
 f22:	8082                	ret
 f24:	7902                	ld	s2,32(sp)
 f26:	6a42                	ld	s4,16(sp)
 f28:	6aa2                	ld	s5,8(sp)
 f2a:	6b02                	ld	s6,0(sp)
 f2c:	b7f5                	j	f18 <malloc+0xe2>
