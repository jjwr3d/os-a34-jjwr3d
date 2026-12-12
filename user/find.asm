
user/_find:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <match>:
#include "kernel/stat.h"
#include "user/user.h"
#include "kernel/fs.h"

// Recursive wildcard matcher matching instructions
int match(char *pattern, char *str) {
   0:	1101                	addi	sp,sp,-32
   2:	ec06                	sd	ra,24(sp)
   4:	e822                	sd	s0,16(sp)
   6:	e04a                	sd	s2,0(sp)
   8:	1000                	addi	s0,sp,32
   a:	892e                	mv	s2,a1
    if (*pattern == '\0' && *str == '\0') return 1;
   c:	00054783          	lbu	a5,0(a0)
  10:	eb91                	bnez	a5,24 <match+0x24>
  12:	0005c503          	lbu	a0,0(a1)
  16:	00153513          	seqz	a0,a0
        if (*str != '\0' && match(pattern, str + 1)) return 1;
        return 0;
    }
    if (*pattern == *str) return match(pattern + 1, str + 1);
    return 0;
}
  1a:	60e2                	ld	ra,24(sp)
  1c:	6442                	ld	s0,16(sp)
  1e:	6902                	ld	s2,0(sp)
  20:	6105                	addi	sp,sp,32
  22:	8082                	ret
  24:	e426                	sd	s1,8(sp)
  26:	84aa                	mv	s1,a0
    if (*pattern == '*') {
  28:	02a00713          	li	a4,42
  2c:	00e78963          	beq	a5,a4,3e <match+0x3e>
    if (*pattern == *str) return match(pattern + 1, str + 1);
  30:	0005c703          	lbu	a4,0(a1)
    return 0;
  34:	4501                	li	a0,0
    if (*pattern == *str) return match(pattern + 1, str + 1);
  36:	02f70663          	beq	a4,a5,62 <match+0x62>
  3a:	64a2                	ld	s1,8(sp)
  3c:	bff9                	j	1a <match+0x1a>
        if (match(pattern + 1, str)) return 1;
  3e:	0505                	addi	a0,a0,1
  40:	fc1ff0ef          	jal	0 <match>
  44:	e515                	bnez	a0,70 <match+0x70>
        if (*str != '\0' && match(pattern, str + 1)) return 1;
  46:	00094783          	lbu	a5,0(s2)
  4a:	e399                	bnez	a5,50 <match+0x50>
  4c:	64a2                	ld	s1,8(sp)
  4e:	b7f1                	j	1a <match+0x1a>
  50:	00190593          	addi	a1,s2,1
  54:	8526                	mv	a0,s1
  56:	fabff0ef          	jal	0 <match>
  5a:	00a03533          	snez	a0,a0
  5e:	64a2                	ld	s1,8(sp)
  60:	bf6d                	j	1a <match+0x1a>
    if (*pattern == *str) return match(pattern + 1, str + 1);
  62:	0585                	addi	a1,a1,1
  64:	00148513          	addi	a0,s1,1
  68:	f99ff0ef          	jal	0 <match>
  6c:	64a2                	ld	s1,8(sp)
  6e:	b775                	j	1a <match+0x1a>
        if (match(pattern + 1, str)) return 1;
  70:	4505                	li	a0,1
  72:	64a2                	ld	s1,8(sp)
  74:	b75d                	j	1a <match+0x1a>

0000000000000076 <find>:

void find(char *path, char *pattern, char type_filter) {
  76:	d9010113          	addi	sp,sp,-624
  7a:	26113423          	sd	ra,616(sp)
  7e:	26813023          	sd	s0,608(sp)
  82:	25213823          	sd	s2,592(sp)
  86:	25313423          	sd	s3,584(sp)
  8a:	25413023          	sd	s4,576(sp)
  8e:	1c80                	addi	s0,sp,624
  90:	892a                	mv	s2,a0
  92:	8a2e                	mv	s4,a1
  94:	89b2                	mv	s3,a2
    char buf[512], *p;
    int fd;
    struct dirent de;
    struct stat st;

    if ((fd = open(path, 0)) < 0) {
  96:	4581                	li	a1,0
  98:	0c1000ef          	jal	958 <open>
  9c:	04054263          	bltz	a0,e0 <find+0x6a>
  a0:	24913c23          	sd	s1,600(sp)
  a4:	84aa                	mv	s1,a0
        fprintf(2, "find: cannot open %s\n", path);
        exit(1);
    }

    if (fstat(fd, &st) < 0) {
  a6:	d9840593          	addi	a1,s0,-616
  aa:	0c7000ef          	jal	970 <fstat>
  ae:	04054a63          	bltz	a0,102 <find+0x8c>
        fprintf(2, "find: cannot stat %s\n", path);
        close(fd);
        exit(1);
    }

    if (st.type != T_DIR) {
  b2:	da041703          	lh	a4,-608(s0)
  b6:	4785                	li	a5,1
  b8:	06f70763          	beq	a4,a5,126 <find+0xb0>
        close(fd);
  bc:	8526                	mv	a0,s1
  be:	083000ef          	jal	940 <close>
        return;
  c2:	25813483          	ld	s1,600(sp)
        if (st.type == T_DIR) {
            find(buf, pattern, type_filter);
        }
    }
    close(fd);
}
  c6:	26813083          	ld	ra,616(sp)
  ca:	26013403          	ld	s0,608(sp)
  ce:	25013903          	ld	s2,592(sp)
  d2:	24813983          	ld	s3,584(sp)
  d6:	24013a03          	ld	s4,576(sp)
  da:	27010113          	addi	sp,sp,624
  de:	8082                	ret
  e0:	24913c23          	sd	s1,600(sp)
  e4:	23513c23          	sd	s5,568(sp)
  e8:	23613823          	sd	s6,560(sp)
        fprintf(2, "find: cannot open %s\n", path);
  ec:	864a                	mv	a2,s2
  ee:	00001597          	auipc	a1,0x1
  f2:	e4258593          	addi	a1,a1,-446 # f30 <malloc+0x104>
  f6:	4509                	li	a0,2
  f8:	457000ef          	jal	d4e <fprintf>
        exit(1);
  fc:	4505                	li	a0,1
  fe:	01b000ef          	jal	918 <exit>
 102:	23513c23          	sd	s5,568(sp)
 106:	23613823          	sd	s6,560(sp)
        fprintf(2, "find: cannot stat %s\n", path);
 10a:	864a                	mv	a2,s2
 10c:	00001597          	auipc	a1,0x1
 110:	e3c58593          	addi	a1,a1,-452 # f48 <malloc+0x11c>
 114:	4509                	li	a0,2
 116:	439000ef          	jal	d4e <fprintf>
        close(fd);
 11a:	8526                	mv	a0,s1
 11c:	025000ef          	jal	940 <close>
        exit(1);
 120:	4505                	li	a0,1
 122:	7f6000ef          	jal	918 <exit>
    if (strlen(path) + 1 + DIRSIZ + 1 > sizeof buf) {
 126:	854a                	mv	a0,s2
 128:	5b4000ef          	jal	6dc <strlen>
 12c:	2541                	addiw	a0,a0,16
 12e:	20000793          	li	a5,512
 132:	0aa7ee63          	bltu	a5,a0,1ee <find+0x178>
 136:	23513c23          	sd	s5,568(sp)
 13a:	23613823          	sd	s6,560(sp)
    strcpy(buf, path);
 13e:	85ca                	mv	a1,s2
 140:	dc040513          	addi	a0,s0,-576
 144:	550000ef          	jal	694 <strcpy>
    p = buf + strlen(buf);
 148:	dc040513          	addi	a0,s0,-576
 14c:	590000ef          	jal	6dc <strlen>
 150:	1502                	slli	a0,a0,0x20
 152:	9101                	srli	a0,a0,0x20
 154:	dc040793          	addi	a5,s0,-576
 158:	00a78933          	add	s2,a5,a0
    *p++ = '/';
 15c:	00190b13          	addi	s6,s2,1
 160:	02f00793          	li	a5,47
 164:	00f90023          	sb	a5,0(s2)
        if (strcmp(de.name, ".") == 0 || strcmp(de.name, "..") == 0) continue;
 168:	00001a97          	auipc	s5,0x1
 16c:	df8a8a93          	addi	s5,s5,-520 # f60 <malloc+0x134>
    while (read(fd, &de, sizeof(de)) == sizeof(de)) {
 170:	4641                	li	a2,16
 172:	db040593          	addi	a1,s0,-592
 176:	8526                	mv	a0,s1
 178:	7b8000ef          	jal	930 <read>
 17c:	47c1                	li	a5,16
 17e:	0af51163          	bne	a0,a5,220 <find+0x1aa>
        if (de.inum == 0) continue;
 182:	db045783          	lhu	a5,-592(s0)
 186:	d7ed                	beqz	a5,170 <find+0xfa>
        if (strcmp(de.name, ".") == 0 || strcmp(de.name, "..") == 0) continue;
 188:	85d6                	mv	a1,s5
 18a:	db240513          	addi	a0,s0,-590
 18e:	522000ef          	jal	6b0 <strcmp>
 192:	dd79                	beqz	a0,170 <find+0xfa>
 194:	00001597          	auipc	a1,0x1
 198:	dd458593          	addi	a1,a1,-556 # f68 <malloc+0x13c>
 19c:	db240513          	addi	a0,s0,-590
 1a0:	510000ef          	jal	6b0 <strcmp>
 1a4:	d571                	beqz	a0,170 <find+0xfa>
        memmove(p, de.name, DIRSIZ);
 1a6:	4639                	li	a2,14
 1a8:	db240593          	addi	a1,s0,-590
 1ac:	855a                	mv	a0,s6
 1ae:	690000ef          	jal	83e <memmove>
        p[DIRSIZ] = 0;
 1b2:	000907a3          	sb	zero,15(s2)
        if (stat(buf, &st) < 0) continue;
 1b6:	d9840593          	addi	a1,s0,-616
 1ba:	dc040513          	addi	a0,s0,-576
 1be:	5fe000ef          	jal	7bc <stat>
 1c2:	fa0547e3          	bltz	a0,170 <find+0xfa>
        int name_matches = match(pattern, de.name);
 1c6:	db240593          	addi	a1,s0,-590
 1ca:	8552                	mv	a0,s4
 1cc:	e35ff0ef          	jal	0 <match>
        if (type_filter == 'f' && (st.type != T_FILE && st.type != T_DEVICE)) type_matches = 0;
 1d0:	06600793          	li	a5,102
 1d4:	02f98163          	beq	s3,a5,1f6 <find+0x180>
        if (type_filter == 'd' && st.type != T_DIR) type_matches = 0;
 1d8:	06400793          	li	a5,100
 1dc:	04f99a63          	bne	s3,a5,230 <find+0x1ba>
 1e0:	da041703          	lh	a4,-608(s0)
 1e4:	4785                	li	a5,1
 1e6:	f8f715e3          	bne	a4,a5,170 <find+0xfa>
        if (name_matches && type_matches) {
 1ea:	c505                	beqz	a0,212 <find+0x19c>
 1ec:	a099                	j	232 <find+0x1bc>
        close(fd);
 1ee:	8526                	mv	a0,s1
 1f0:	750000ef          	jal	940 <close>
        return;
 1f4:	b5f9                	j	c2 <find+0x4c>
        if (name_matches && type_matches) {
 1f6:	c909                	beqz	a0,208 <find+0x192>
        if (type_filter == 'f' && (st.type != T_FILE && st.type != T_DEVICE)) type_matches = 0;
 1f8:	da045783          	lhu	a5,-608(s0)
 1fc:	37f9                	addiw	a5,a5,-2
        if (name_matches && type_matches) {
 1fe:	17c2                	slli	a5,a5,0x30
 200:	93c1                	srli	a5,a5,0x30
 202:	4705                	li	a4,1
 204:	02f77763          	bgeu	a4,a5,232 <find+0x1bc>
        if (st.type == T_DIR) {
 208:	da041703          	lh	a4,-608(s0)
 20c:	4785                	li	a5,1
 20e:	f6f711e3          	bne	a4,a5,170 <find+0xfa>
            find(buf, pattern, type_filter);
 212:	864e                	mv	a2,s3
 214:	85d2                	mv	a1,s4
 216:	dc040513          	addi	a0,s0,-576
 21a:	e5dff0ef          	jal	76 <find>
 21e:	bf89                	j	170 <find+0xfa>
    close(fd);
 220:	8526                	mv	a0,s1
 222:	71e000ef          	jal	940 <close>
 226:	23813a83          	ld	s5,568(sp)
 22a:	23013b03          	ld	s6,560(sp)
 22e:	bd51                	j	c2 <find+0x4c>
        if (name_matches && type_matches) {
 230:	dd61                	beqz	a0,208 <find+0x192>
            printf("%s\n", buf);
 232:	dc040593          	addi	a1,s0,-576
 236:	00001517          	auipc	a0,0x1
 23a:	d3a50513          	addi	a0,a0,-710 # f70 <malloc+0x144>
 23e:	33b000ef          	jal	d78 <printf>
 242:	b7d9                	j	208 <find+0x192>

0000000000000244 <main>:

int main(int argc, char *argv[]) {
 244:	711d                	addi	sp,sp,-96
 246:	ec86                	sd	ra,88(sp)
 248:	e8a2                	sd	s0,80(sp)
 24a:	1080                	addi	s0,sp,96
    if (argc < 3) {
 24c:	4789                	li	a5,2
 24e:	04a7d263          	bge	a5,a0,292 <main+0x4e>
 252:	e4a6                	sd	s1,72(sp)
 254:	e0ca                	sd	s2,64(sp)
 256:	fc4e                	sd	s3,56(sp)
 258:	f852                	sd	s4,48(sp)
 25a:	f456                	sd	s5,40(sp)
 25c:	f05a                	sd	s6,32(sp)
 25e:	ec5e                	sd	s7,24(sp)
 260:	e862                	sd	s8,16(sp)
 262:	e466                	sd	s9,8(sp)
 264:	e06a                	sd	s10,0(sp)
 266:	89aa                	mv	s3,a0
 268:	8a2e                	mv	s4,a1
        fprintf(2, "usage: find <dir> <pattern> [-type f|d]\n");
        exit(1);
    }

    char *dir = argv[1];
 26a:	0085bc03          	ld	s8,8(a1)
    char *pattern = argv[2];
 26e:	0105bc83          	ld	s9,16(a1)
    char type_filter = 0; // 0 means no filter

    for (int i = 3; i < argc; i++) {
 272:	478d                	li	a5,3
 274:	08a7df63          	bge	a5,a0,312 <main+0xce>
 278:	448d                	li	s1,3
    char type_filter = 0; // 0 means no filter
 27a:	4b01                	li	s6,0
        if (strcmp(argv[i], "-type") == 0 && i + 1 < argc) {
 27c:	00001a97          	auipc	s5,0x1
 280:	d2ca8a93          	addi	s5,s5,-724 # fa8 <malloc+0x17c>
            if (strcmp(argv[i+1], "f") == 0) type_filter = 'f';
 284:	00001b97          	auipc	s7,0x1
 288:	d2cb8b93          	addi	s7,s7,-724 # fb0 <malloc+0x184>
 28c:	06600d13          	li	s10,102
 290:	a089                	j	2d2 <main+0x8e>
 292:	e4a6                	sd	s1,72(sp)
 294:	e0ca                	sd	s2,64(sp)
 296:	fc4e                	sd	s3,56(sp)
 298:	f852                	sd	s4,48(sp)
 29a:	f456                	sd	s5,40(sp)
 29c:	f05a                	sd	s6,32(sp)
 29e:	ec5e                	sd	s7,24(sp)
 2a0:	e862                	sd	s8,16(sp)
 2a2:	e466                	sd	s9,8(sp)
 2a4:	e06a                	sd	s10,0(sp)
        fprintf(2, "usage: find <dir> <pattern> [-type f|d]\n");
 2a6:	00001597          	auipc	a1,0x1
 2aa:	cd258593          	addi	a1,a1,-814 # f78 <malloc+0x14c>
 2ae:	4509                	li	a0,2
 2b0:	29f000ef          	jal	d4e <fprintf>
        exit(1);
 2b4:	4505                	li	a0,1
 2b6:	662000ef          	jal	918 <exit>
            if (strcmp(argv[i+1], "f") == 0) type_filter = 'f';
 2ba:	0921                	addi	s2,s2,8
 2bc:	9952                	add	s2,s2,s4
 2be:	85de                	mv	a1,s7
 2c0:	00093503          	ld	a0,0(s2)
 2c4:	3ec000ef          	jal	6b0 <strcmp>
 2c8:	e90d                	bnez	a0,2fa <main+0xb6>
 2ca:	8b6a                	mv	s6,s10
    for (int i = 3; i < argc; i++) {
 2cc:	2485                	addiw	s1,s1,1
 2ce:	0134de63          	bge	s1,s3,2ea <main+0xa6>
        if (strcmp(argv[i], "-type") == 0 && i + 1 < argc) {
 2d2:	00349913          	slli	s2,s1,0x3
 2d6:	012a07b3          	add	a5,s4,s2
 2da:	85d6                	mv	a1,s5
 2dc:	6388                	ld	a0,0(a5)
 2de:	3d2000ef          	jal	6b0 <strcmp>
 2e2:	f56d                	bnez	a0,2cc <main+0x88>
 2e4:	2485                	addiw	s1,s1,1
 2e6:	fd34cae3          	blt	s1,s3,2ba <main+0x76>
            else if (strcmp(argv[i+1], "d") == 0) type_filter = 'd';
            i++;
        }
    }

    find(dir, pattern, type_filter);
 2ea:	865a                	mv	a2,s6
 2ec:	85e6                	mv	a1,s9
 2ee:	8562                	mv	a0,s8
 2f0:	d87ff0ef          	jal	76 <find>
    exit(0);
 2f4:	4501                	li	a0,0
 2f6:	622000ef          	jal	918 <exit>
            else if (strcmp(argv[i+1], "d") == 0) type_filter = 'd';
 2fa:	00001597          	auipc	a1,0x1
 2fe:	cbe58593          	addi	a1,a1,-834 # fb8 <malloc+0x18c>
 302:	00093503          	ld	a0,0(s2)
 306:	3aa000ef          	jal	6b0 <strcmp>
 30a:	f169                	bnez	a0,2cc <main+0x88>
 30c:	06400b13          	li	s6,100
 310:	bf75                	j	2cc <main+0x88>
    char type_filter = 0; // 0 means no filter
 312:	4b01                	li	s6,0
 314:	bfd9                	j	2ea <main+0xa6>

0000000000000316 <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
 316:	1141                	addi	sp,sp,-16
 318:	e422                	sd	s0,8(sp)
 31a:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
 31c:	00004797          	auipc	a5,0x4
 320:	d607ae23          	sw	zero,-644(a5) # 4098 <threads+0x2088>
 324:	00006797          	auipc	a5,0x6
 328:	de07ae23          	sw	zero,-516(a5) # 6120 <threads+0x4110>
 32c:	00008797          	auipc	a5,0x8
 330:	e607ae23          	sw	zero,-388(a5) # 81a8 <threads+0x6198>
 334:	0000a797          	auipc	a5,0xa
 338:	ee07ae23          	sw	zero,-260(a5) # a230 <threads+0x8220>
 33c:	0000c797          	auipc	a5,0xc
 340:	f607ae23          	sw	zero,-132(a5) # c2b8 <threads+0xa2a8>
 344:	0000e797          	auipc	a5,0xe
 348:	fe07ae23          	sw	zero,-4(a5) # e340 <threads+0xc330>
 34c:	00010797          	auipc	a5,0x10
 350:	0607ae23          	sw	zero,124(a5) # 103c8 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
 354:	4785                	li	a5,1
 356:	00002717          	auipc	a4,0x2
 35a:	caf72d23          	sw	a5,-838(a4) # 2010 <threads>
  current_tid = 0;
 35e:	00002797          	auipc	a5,0x2
 362:	ca07a123          	sw	zero,-862(a5) # 2000 <current_tid>
}
 366:	6422                	ld	s0,8(sp)
 368:	0141                	addi	sp,sp,16
 36a:	8082                	ret

000000000000036c <thread_self>:

int
thread_self(void)
{
 36c:	1141                	addi	sp,sp,-16
 36e:	e422                	sd	s0,8(sp)
 370:	0800                	addi	s0,sp,16
  return current_tid;
}
 372:	00002517          	auipc	a0,0x2
 376:	c8e52503          	lw	a0,-882(a0) # 2000 <current_tid>
 37a:	6422                	ld	s0,8(sp)
 37c:	0141                	addi	sp,sp,16
 37e:	8082                	ret

0000000000000380 <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
 380:	7139                	addi	sp,sp,-64
 382:	fc06                	sd	ra,56(sp)
 384:	f822                	sd	s0,48(sp)
 386:	f426                	sd	s1,40(sp)
 388:	f04a                	sd	s2,32(sp)
 38a:	ec4e                	sd	s3,24(sp)
 38c:	e852                	sd	s4,16(sp)
 38e:	e456                	sd	s5,8(sp)
 390:	e05a                	sd	s6,0(sp)
 392:	0080                	addi	s0,sp,64
 394:	8aaa                	mv	s5,a0
 396:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
 398:	00004797          	auipc	a5,0x4
 39c:	d0078793          	addi	a5,a5,-768 # 4098 <threads+0x2088>
 3a0:	4485                	li	s1,1
 3a2:	6689                	lui	a3,0x2
 3a4:	08868693          	addi	a3,a3,136 # 2088 <threads+0x78>
 3a8:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
 3aa:	4398                	lw	a4,0(a5)
 3ac:	c719                	beqz	a4,3ba <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
 3ae:	2485                	addiw	s1,s1,1
 3b0:	97b6                	add	a5,a5,a3
 3b2:	fec49ce3          	bne	s1,a2,3aa <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
 3b6:	54fd                	li	s1,-1
 3b8:	a0b9                	j	406 <thread_create+0x86>
  if (tid < 0) {
 3ba:	0604c163          	bltz	s1,41c <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
 3be:	6989                	lui	s3,0x2
 3c0:	08898993          	addi	s3,s3,136 # 2088 <threads+0x78>
 3c4:	03348933          	mul	s2,s1,s3
 3c8:	00890513          	addi	a0,s2,8
 3cc:	00002a17          	auipc	s4,0x2
 3d0:	c44a0a13          	addi	s4,s4,-956 # 2010 <threads>
 3d4:	07000613          	li	a2,112
 3d8:	4581                	li	a1,0
 3da:	9552                	add	a0,a0,s4
 3dc:	32a000ef          	jal	706 <memset>
  t->fn = fn;
 3e0:	012a07b3          	add	a5,s4,s2
 3e4:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
 3e8:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
 3ec:	994e                	add	s2,s2,s3
 3ee:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
 3f0:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
 3f4:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
 3f8:	00000717          	auipc	a4,0x0
 3fc:	12070713          	addi	a4,a4,288 # 518 <thread_entry>
 400:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
 402:	4709                	li	a4,2
 404:	c398                	sw	a4,0(a5)

  return tid;
}
 406:	8526                	mv	a0,s1
 408:	70e2                	ld	ra,56(sp)
 40a:	7442                	ld	s0,48(sp)
 40c:	74a2                	ld	s1,40(sp)
 40e:	7902                	ld	s2,32(sp)
 410:	69e2                	ld	s3,24(sp)
 412:	6a42                	ld	s4,16(sp)
 414:	6aa2                	ld	s5,8(sp)
 416:	6b02                	ld	s6,0(sp)
 418:	6121                	addi	sp,sp,64
 41a:	8082                	ret
    return -1;
 41c:	54fd                	li	s1,-1
 41e:	b7e5                	j	406 <thread_create+0x86>

0000000000000420 <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
 420:	00002817          	auipc	a6,0x2
 424:	be082803          	lw	a6,-1056(a6) # 2000 <current_tid>
 428:	0018071b          	addiw	a4,a6,1
 42c:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
 430:	00002897          	auipc	a7,0x2
 434:	be088893          	addi	a7,a7,-1056 # 2010 <threads>
 438:	6609                	lui	a2,0x2
 43a:	08860613          	addi	a2,a2,136 # 2088 <threads+0x78>
 43e:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
 440:	41f7569b          	sraiw	a3,a4,0x1f
 444:	01d6d69b          	srliw	a3,a3,0x1d
 448:	00e687bb          	addw	a5,a3,a4
 44c:	8b9d                	andi	a5,a5,7
 44e:	9f95                	subw	a5,a5,a3
 450:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
 454:	02c586b3          	mul	a3,a1,a2
 458:	96c6                	add	a3,a3,a7
 45a:	4294                	lw	a3,0(a3)
 45c:	00a68663          	beq	a3,a0,468 <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
 460:	2705                	addiw	a4,a4,1
 462:	fc671fe3          	bne	a4,t1,440 <thread_yield+0x20>
 466:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
 468:	0605ce63          	bltz	a1,4e4 <thread_yield+0xc4>
{
 46c:	1141                	addi	sp,sp,-16
 46e:	e406                	sd	ra,8(sp)
 470:	e022                	sd	s0,0(sp)
 472:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
 474:	6709                	lui	a4,0x2
 476:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 47a:	02e80733          	mul	a4,a6,a4
 47e:	00002697          	auipc	a3,0x2
 482:	b9268693          	addi	a3,a3,-1134 # 2010 <threads>
 486:	9736                	add	a4,a4,a3
 488:	4314                	lw	a3,0(a4)
 48a:	4705                	li	a4,1
 48c:	02e68f63          	beq	a3,a4,4ca <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
 490:	00002517          	auipc	a0,0x2
 494:	b8050513          	addi	a0,a0,-1152 # 2010 <threads>
 498:	6709                	lui	a4,0x2
 49a:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 49e:	02e585b3          	mul	a1,a1,a4
 4a2:	00b506b3          	add	a3,a0,a1
 4a6:	4605                	li	a2,1
 4a8:	c290                	sw	a2,0(a3)
  current_tid = next;
 4aa:	00002697          	auipc	a3,0x2
 4ae:	b4f6ab23          	sw	a5,-1194(a3) # 2000 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
 4b2:	05a1                	addi	a1,a1,8
 4b4:	02e80833          	mul	a6,a6,a4
 4b8:	0821                	addi	a6,a6,8
 4ba:	95aa                	add	a1,a1,a0
 4bc:	9542                	add	a0,a0,a6
 4be:	15c000ef          	jal	61a <thread_switch>
}
 4c2:	60a2                	ld	ra,8(sp)
 4c4:	6402                	ld	s0,0(sp)
 4c6:	0141                	addi	sp,sp,16
 4c8:	8082                	ret
    threads[prev].state = T_RUNNABLE;
 4ca:	6709                	lui	a4,0x2
 4cc:	08870713          	addi	a4,a4,136 # 2088 <threads+0x78>
 4d0:	02e80733          	mul	a4,a6,a4
 4d4:	00002697          	auipc	a3,0x2
 4d8:	b3c68693          	addi	a3,a3,-1220 # 2010 <threads>
 4dc:	9736                	add	a4,a4,a3
 4de:	4689                	li	a3,2
 4e0:	c314                	sw	a3,0(a4)
 4e2:	b77d                	j	490 <thread_yield+0x70>
 4e4:	8082                	ret

00000000000004e6 <thread_exit>:

void
thread_exit(void)
{
 4e6:	1141                	addi	sp,sp,-16
 4e8:	e406                	sd	ra,8(sp)
 4ea:	e022                	sd	s0,0(sp)
 4ec:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
 4ee:	00002717          	auipc	a4,0x2
 4f2:	b1272703          	lw	a4,-1262(a4) # 2000 <current_tid>
 4f6:	6789                	lui	a5,0x2
 4f8:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 4fc:	02f70733          	mul	a4,a4,a5
 500:	00002797          	auipc	a5,0x2
 504:	b1078793          	addi	a5,a5,-1264 # 2010 <threads>
 508:	97ba                	add	a5,a5,a4
 50a:	470d                	li	a4,3
 50c:	c398                	sw	a4,0(a5)
  thread_yield();
 50e:	f13ff0ef          	jal	420 <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
 512:	4501                	li	a0,0
 514:	404000ef          	jal	918 <exit>

0000000000000518 <thread_entry>:
{
 518:	1141                	addi	sp,sp,-16
 51a:	e406                	sd	ra,8(sp)
 51c:	e022                	sd	s0,0(sp)
 51e:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
 520:	00002717          	auipc	a4,0x2
 524:	ae072703          	lw	a4,-1312(a4) # 2000 <current_tid>
  t->fn(t->arg);
 528:	6789                	lui	a5,0x2
 52a:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 52e:	02f70733          	mul	a4,a4,a5
 532:	00002797          	auipc	a5,0x2
 536:	ade78793          	addi	a5,a5,-1314 # 2010 <threads>
 53a:	97ba                	add	a5,a5,a4
 53c:	7fb8                	ld	a4,120(a5)
 53e:	63c8                	ld	a0,128(a5)
 540:	9702                	jalr	a4
  thread_exit();
 542:	fa5ff0ef          	jal	4e6 <thread_exit>

0000000000000546 <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 546:	479d                	li	a5,7
 548:	08a7e363          	bltu	a5,a0,5ce <thread_join+0x88>
{
 54c:	7179                	addi	sp,sp,-48
 54e:	f406                	sd	ra,40(sp)
 550:	f022                	sd	s0,32(sp)
 552:	e44e                	sd	s3,8(sp)
 554:	1800                	addi	s0,sp,48
 556:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
 558:	00002797          	auipc	a5,0x2
 55c:	aa87a783          	lw	a5,-1368(a5) # 2000 <current_tid>
 560:	06a78963          	beq	a5,a0,5d2 <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
 564:	6789                	lui	a5,0x2
 566:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 56a:	02f507b3          	mul	a5,a0,a5
 56e:	00002717          	auipc	a4,0x2
 572:	aa270713          	addi	a4,a4,-1374 # 2010 <threads>
 576:	97ba                	add	a5,a5,a4
 578:	439c                	lw	a5,0(a5)
 57a:	cfb1                	beqz	a5,5d6 <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
 57c:	470d                	li	a4,3
 57e:	02e78663          	beq	a5,a4,5aa <thread_join+0x64>
 582:	ec26                	sd	s1,24(sp)
 584:	e84a                	sd	s2,16(sp)
 586:	6789                	lui	a5,0x2
 588:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 58c:	02f507b3          	mul	a5,a0,a5
 590:	00002497          	auipc	s1,0x2
 594:	a8048493          	addi	s1,s1,-1408 # 2010 <threads>
 598:	94be                	add	s1,s1,a5
 59a:	490d                	li	s2,3
    thread_yield();
 59c:	e85ff0ef          	jal	420 <thread_yield>
  while (threads[tid].state != T_EXITED) {
 5a0:	409c                	lw	a5,0(s1)
 5a2:	ff279de3          	bne	a5,s2,59c <thread_join+0x56>
 5a6:	64e2                	ld	s1,24(sp)
 5a8:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
 5aa:	6789                	lui	a5,0x2
 5ac:	08878793          	addi	a5,a5,136 # 2088 <threads+0x78>
 5b0:	02f989b3          	mul	s3,s3,a5
 5b4:	00002797          	auipc	a5,0x2
 5b8:	a5c78793          	addi	a5,a5,-1444 # 2010 <threads>
 5bc:	97ce                	add	a5,a5,s3
 5be:	0007a023          	sw	zero,0(a5)
  return 0;
 5c2:	4501                	li	a0,0
}
 5c4:	70a2                	ld	ra,40(sp)
 5c6:	7402                	ld	s0,32(sp)
 5c8:	69a2                	ld	s3,8(sp)
 5ca:	6145                	addi	sp,sp,48
 5cc:	8082                	ret
    return -1;
 5ce:	557d                	li	a0,-1
}
 5d0:	8082                	ret
    return -1;
 5d2:	557d                	li	a0,-1
 5d4:	bfc5                	j	5c4 <thread_join+0x7e>
    return -1;
 5d6:	557d                	li	a0,-1
 5d8:	b7f5                	j	5c4 <thread_join+0x7e>

00000000000005da <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
 5da:	1101                	addi	sp,sp,-32
 5dc:	ec06                	sd	ra,24(sp)
 5de:	e822                	sd	s0,16(sp)
 5e0:	e426                	sd	s1,8(sp)
 5e2:	e04a                	sd	s2,0(sp)
 5e4:	1000                	addi	s0,sp,32
 5e6:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 5e8:	4905                	li	s2,1
 5ea:	a019                	j	5f0 <mutex_lock+0x16>
    thread_yield();
 5ec:	e35ff0ef          	jal	420 <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
 5f0:	87ca                	mv	a5,s2
 5f2:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
 5f6:	2781                	sext.w	a5,a5
 5f8:	fbf5                	bnez	a5,5ec <mutex_lock+0x12>
  }
}
 5fa:	60e2                	ld	ra,24(sp)
 5fc:	6442                	ld	s0,16(sp)
 5fe:	64a2                	ld	s1,8(sp)
 600:	6902                	ld	s2,0(sp)
 602:	6105                	addi	sp,sp,32
 604:	8082                	ret

0000000000000606 <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
 606:	1141                	addi	sp,sp,-16
 608:	e422                	sd	s0,8(sp)
 60a:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
 60c:	0310000f          	fence	rw,w
 610:	00052023          	sw	zero,0(a0)
}
 614:	6422                	ld	s0,8(sp)
 616:	0141                	addi	sp,sp,16
 618:	8082                	ret

000000000000061a <thread_switch>:
 61a:	00153023          	sd	ra,0(a0)
 61e:	00253423          	sd	sp,8(a0)
 622:	e900                	sd	s0,16(a0)
 624:	ed04                	sd	s1,24(a0)
 626:	03253023          	sd	s2,32(a0)
 62a:	03353423          	sd	s3,40(a0)
 62e:	03453823          	sd	s4,48(a0)
 632:	03553c23          	sd	s5,56(a0)
 636:	05653023          	sd	s6,64(a0)
 63a:	05753423          	sd	s7,72(a0)
 63e:	05853823          	sd	s8,80(a0)
 642:	05953c23          	sd	s9,88(a0)
 646:	07a53023          	sd	s10,96(a0)
 64a:	07b53423          	sd	s11,104(a0)
 64e:	0005b083          	ld	ra,0(a1)
 652:	0085b103          	ld	sp,8(a1)
 656:	6980                	ld	s0,16(a1)
 658:	6d84                	ld	s1,24(a1)
 65a:	0205b903          	ld	s2,32(a1)
 65e:	0285b983          	ld	s3,40(a1)
 662:	0305ba03          	ld	s4,48(a1)
 666:	0385ba83          	ld	s5,56(a1)
 66a:	0405bb03          	ld	s6,64(a1)
 66e:	0485bb83          	ld	s7,72(a1)
 672:	0505bc03          	ld	s8,80(a1)
 676:	0585bc83          	ld	s9,88(a1)
 67a:	0605bd03          	ld	s10,96(a1)
 67e:	0685bd83          	ld	s11,104(a1)
 682:	8082                	ret

0000000000000684 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 684:	1141                	addi	sp,sp,-16
 686:	e406                	sd	ra,8(sp)
 688:	e022                	sd	s0,0(sp)
 68a:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 68c:	bb9ff0ef          	jal	244 <main>
  exit(r);
 690:	288000ef          	jal	918 <exit>

0000000000000694 <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 694:	1141                	addi	sp,sp,-16
 696:	e422                	sd	s0,8(sp)
 698:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 69a:	87aa                	mv	a5,a0
 69c:	0585                	addi	a1,a1,1
 69e:	0785                	addi	a5,a5,1
 6a0:	fff5c703          	lbu	a4,-1(a1)
 6a4:	fee78fa3          	sb	a4,-1(a5)
 6a8:	fb75                	bnez	a4,69c <strcpy+0x8>
    ;
  return os;
}
 6aa:	6422                	ld	s0,8(sp)
 6ac:	0141                	addi	sp,sp,16
 6ae:	8082                	ret

00000000000006b0 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 6b0:	1141                	addi	sp,sp,-16
 6b2:	e422                	sd	s0,8(sp)
 6b4:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 6b6:	00054783          	lbu	a5,0(a0)
 6ba:	cb91                	beqz	a5,6ce <strcmp+0x1e>
 6bc:	0005c703          	lbu	a4,0(a1)
 6c0:	00f71763          	bne	a4,a5,6ce <strcmp+0x1e>
    p++, q++;
 6c4:	0505                	addi	a0,a0,1
 6c6:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 6c8:	00054783          	lbu	a5,0(a0)
 6cc:	fbe5                	bnez	a5,6bc <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 6ce:	0005c503          	lbu	a0,0(a1)
}
 6d2:	40a7853b          	subw	a0,a5,a0
 6d6:	6422                	ld	s0,8(sp)
 6d8:	0141                	addi	sp,sp,16
 6da:	8082                	ret

00000000000006dc <strlen>:

uint
strlen(const char *s)
{
 6dc:	1141                	addi	sp,sp,-16
 6de:	e422                	sd	s0,8(sp)
 6e0:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 6e2:	00054783          	lbu	a5,0(a0)
 6e6:	cf91                	beqz	a5,702 <strlen+0x26>
 6e8:	0505                	addi	a0,a0,1
 6ea:	87aa                	mv	a5,a0
 6ec:	86be                	mv	a3,a5
 6ee:	0785                	addi	a5,a5,1
 6f0:	fff7c703          	lbu	a4,-1(a5)
 6f4:	ff65                	bnez	a4,6ec <strlen+0x10>
 6f6:	40a6853b          	subw	a0,a3,a0
 6fa:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 6fc:	6422                	ld	s0,8(sp)
 6fe:	0141                	addi	sp,sp,16
 700:	8082                	ret
  for (n = 0; s[n]; n++)
 702:	4501                	li	a0,0
 704:	bfe5                	j	6fc <strlen+0x20>

0000000000000706 <memset>:

void *
memset(void *dst, int c, uint n)
{
 706:	1141                	addi	sp,sp,-16
 708:	e422                	sd	s0,8(sp)
 70a:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 70c:	ca19                	beqz	a2,722 <memset+0x1c>
 70e:	87aa                	mv	a5,a0
 710:	1602                	slli	a2,a2,0x20
 712:	9201                	srli	a2,a2,0x20
 714:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 718:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 71c:	0785                	addi	a5,a5,1
 71e:	fee79de3          	bne	a5,a4,718 <memset+0x12>
  }
  return dst;
}
 722:	6422                	ld	s0,8(sp)
 724:	0141                	addi	sp,sp,16
 726:	8082                	ret

0000000000000728 <strchr>:

char *
strchr(const char *s, char c)
{
 728:	1141                	addi	sp,sp,-16
 72a:	e422                	sd	s0,8(sp)
 72c:	0800                	addi	s0,sp,16
  for (; *s; s++)
 72e:	00054783          	lbu	a5,0(a0)
 732:	cb99                	beqz	a5,748 <strchr+0x20>
    if (*s == c)
 734:	00f58763          	beq	a1,a5,742 <strchr+0x1a>
  for (; *s; s++)
 738:	0505                	addi	a0,a0,1
 73a:	00054783          	lbu	a5,0(a0)
 73e:	fbfd                	bnez	a5,734 <strchr+0xc>
      return (char *)s;
  return 0;
 740:	4501                	li	a0,0
}
 742:	6422                	ld	s0,8(sp)
 744:	0141                	addi	sp,sp,16
 746:	8082                	ret
  return 0;
 748:	4501                	li	a0,0
 74a:	bfe5                	j	742 <strchr+0x1a>

000000000000074c <gets>:

char *
gets(char *buf, int max)
{
 74c:	711d                	addi	sp,sp,-96
 74e:	ec86                	sd	ra,88(sp)
 750:	e8a2                	sd	s0,80(sp)
 752:	e4a6                	sd	s1,72(sp)
 754:	e0ca                	sd	s2,64(sp)
 756:	fc4e                	sd	s3,56(sp)
 758:	f852                	sd	s4,48(sp)
 75a:	f456                	sd	s5,40(sp)
 75c:	f05a                	sd	s6,32(sp)
 75e:	ec5e                	sd	s7,24(sp)
 760:	1080                	addi	s0,sp,96
 762:	8baa                	mv	s7,a0
 764:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 766:	892a                	mv	s2,a0
 768:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
 76a:	4aa9                	li	s5,10
 76c:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
 76e:	89a6                	mv	s3,s1
 770:	2485                	addiw	s1,s1,1
 772:	0344d663          	bge	s1,s4,79e <gets+0x52>
    cc = read(0, &c, 1);
 776:	4605                	li	a2,1
 778:	faf40593          	addi	a1,s0,-81
 77c:	4501                	li	a0,0
 77e:	1b2000ef          	jal	930 <read>
    if (cc < 1)
 782:	00a05e63          	blez	a0,79e <gets+0x52>
    buf[i++] = c;
 786:	faf44783          	lbu	a5,-81(s0)
 78a:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 78e:	01578763          	beq	a5,s5,79c <gets+0x50>
 792:	0905                	addi	s2,s2,1
 794:	fd679de3          	bne	a5,s6,76e <gets+0x22>
    buf[i++] = c;
 798:	89a6                	mv	s3,s1
 79a:	a011                	j	79e <gets+0x52>
 79c:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 79e:	99de                	add	s3,s3,s7
 7a0:	00098023          	sb	zero,0(s3)
  return buf;
}
 7a4:	855e                	mv	a0,s7
 7a6:	60e6                	ld	ra,88(sp)
 7a8:	6446                	ld	s0,80(sp)
 7aa:	64a6                	ld	s1,72(sp)
 7ac:	6906                	ld	s2,64(sp)
 7ae:	79e2                	ld	s3,56(sp)
 7b0:	7a42                	ld	s4,48(sp)
 7b2:	7aa2                	ld	s5,40(sp)
 7b4:	7b02                	ld	s6,32(sp)
 7b6:	6be2                	ld	s7,24(sp)
 7b8:	6125                	addi	sp,sp,96
 7ba:	8082                	ret

00000000000007bc <stat>:

int
stat(const char *n, struct stat *st)
{
 7bc:	1101                	addi	sp,sp,-32
 7be:	ec06                	sd	ra,24(sp)
 7c0:	e822                	sd	s0,16(sp)
 7c2:	e04a                	sd	s2,0(sp)
 7c4:	1000                	addi	s0,sp,32
 7c6:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 7c8:	4581                	li	a1,0
 7ca:	18e000ef          	jal	958 <open>
  if (fd < 0)
 7ce:	02054263          	bltz	a0,7f2 <stat+0x36>
 7d2:	e426                	sd	s1,8(sp)
 7d4:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 7d6:	85ca                	mv	a1,s2
 7d8:	198000ef          	jal	970 <fstat>
 7dc:	892a                	mv	s2,a0
  close(fd);
 7de:	8526                	mv	a0,s1
 7e0:	160000ef          	jal	940 <close>
  return r;
 7e4:	64a2                	ld	s1,8(sp)
}
 7e6:	854a                	mv	a0,s2
 7e8:	60e2                	ld	ra,24(sp)
 7ea:	6442                	ld	s0,16(sp)
 7ec:	6902                	ld	s2,0(sp)
 7ee:	6105                	addi	sp,sp,32
 7f0:	8082                	ret
    return -1;
 7f2:	597d                	li	s2,-1
 7f4:	bfcd                	j	7e6 <stat+0x2a>

00000000000007f6 <atoi>:

int
atoi(const char *s)
{
 7f6:	1141                	addi	sp,sp,-16
 7f8:	e422                	sd	s0,8(sp)
 7fa:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 7fc:	00054683          	lbu	a3,0(a0)
 800:	fd06879b          	addiw	a5,a3,-48
 804:	0ff7f793          	zext.b	a5,a5
 808:	4625                	li	a2,9
 80a:	02f66863          	bltu	a2,a5,83a <atoi+0x44>
 80e:	872a                	mv	a4,a0
  n = 0;
 810:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 812:	0705                	addi	a4,a4,1
 814:	0025179b          	slliw	a5,a0,0x2
 818:	9fa9                	addw	a5,a5,a0
 81a:	0017979b          	slliw	a5,a5,0x1
 81e:	9fb5                	addw	a5,a5,a3
 820:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 824:	00074683          	lbu	a3,0(a4)
 828:	fd06879b          	addiw	a5,a3,-48
 82c:	0ff7f793          	zext.b	a5,a5
 830:	fef671e3          	bgeu	a2,a5,812 <atoi+0x1c>
  return n;
}
 834:	6422                	ld	s0,8(sp)
 836:	0141                	addi	sp,sp,16
 838:	8082                	ret
  n = 0;
 83a:	4501                	li	a0,0
 83c:	bfe5                	j	834 <atoi+0x3e>

000000000000083e <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 83e:	1141                	addi	sp,sp,-16
 840:	e422                	sd	s0,8(sp)
 842:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 844:	02b57463          	bgeu	a0,a1,86c <memmove+0x2e>
    while (n-- > 0)
 848:	00c05f63          	blez	a2,866 <memmove+0x28>
 84c:	1602                	slli	a2,a2,0x20
 84e:	9201                	srli	a2,a2,0x20
 850:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 854:	872a                	mv	a4,a0
      *dst++ = *src++;
 856:	0585                	addi	a1,a1,1
 858:	0705                	addi	a4,a4,1
 85a:	fff5c683          	lbu	a3,-1(a1)
 85e:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 862:	fef71ae3          	bne	a4,a5,856 <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 866:	6422                	ld	s0,8(sp)
 868:	0141                	addi	sp,sp,16
 86a:	8082                	ret
    dst += n;
 86c:	00c50733          	add	a4,a0,a2
    src += n;
 870:	95b2                	add	a1,a1,a2
    while (n-- > 0)
 872:	fec05ae3          	blez	a2,866 <memmove+0x28>
 876:	fff6079b          	addiw	a5,a2,-1
 87a:	1782                	slli	a5,a5,0x20
 87c:	9381                	srli	a5,a5,0x20
 87e:	fff7c793          	not	a5,a5
 882:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 884:	15fd                	addi	a1,a1,-1
 886:	177d                	addi	a4,a4,-1
 888:	0005c683          	lbu	a3,0(a1)
 88c:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 890:	fee79ae3          	bne	a5,a4,884 <memmove+0x46>
 894:	bfc9                	j	866 <memmove+0x28>

0000000000000896 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 896:	1141                	addi	sp,sp,-16
 898:	e422                	sd	s0,8(sp)
 89a:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 89c:	ca05                	beqz	a2,8cc <memcmp+0x36>
 89e:	fff6069b          	addiw	a3,a2,-1
 8a2:	1682                	slli	a3,a3,0x20
 8a4:	9281                	srli	a3,a3,0x20
 8a6:	0685                	addi	a3,a3,1
 8a8:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 8aa:	00054783          	lbu	a5,0(a0)
 8ae:	0005c703          	lbu	a4,0(a1)
 8b2:	00e79863          	bne	a5,a4,8c2 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 8b6:	0505                	addi	a0,a0,1
    p2++;
 8b8:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 8ba:	fed518e3          	bne	a0,a3,8aa <memcmp+0x14>
  }
  return 0;
 8be:	4501                	li	a0,0
 8c0:	a019                	j	8c6 <memcmp+0x30>
      return *p1 - *p2;
 8c2:	40e7853b          	subw	a0,a5,a4
}
 8c6:	6422                	ld	s0,8(sp)
 8c8:	0141                	addi	sp,sp,16
 8ca:	8082                	ret
  return 0;
 8cc:	4501                	li	a0,0
 8ce:	bfe5                	j	8c6 <memcmp+0x30>

00000000000008d0 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 8d0:	1141                	addi	sp,sp,-16
 8d2:	e406                	sd	ra,8(sp)
 8d4:	e022                	sd	s0,0(sp)
 8d6:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 8d8:	f67ff0ef          	jal	83e <memmove>
}
 8dc:	60a2                	ld	ra,8(sp)
 8de:	6402                	ld	s0,0(sp)
 8e0:	0141                	addi	sp,sp,16
 8e2:	8082                	ret

00000000000008e4 <sbrk>:

char *
sbrk(int n)
{
 8e4:	1141                	addi	sp,sp,-16
 8e6:	e406                	sd	ra,8(sp)
 8e8:	e022                	sd	s0,0(sp)
 8ea:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 8ec:	4585                	li	a1,1
 8ee:	0b2000ef          	jal	9a0 <sys_sbrk>
}
 8f2:	60a2                	ld	ra,8(sp)
 8f4:	6402                	ld	s0,0(sp)
 8f6:	0141                	addi	sp,sp,16
 8f8:	8082                	ret

00000000000008fa <sbrklazy>:

char *
sbrklazy(int n)
{
 8fa:	1141                	addi	sp,sp,-16
 8fc:	e406                	sd	ra,8(sp)
 8fe:	e022                	sd	s0,0(sp)
 900:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 902:	4589                	li	a1,2
 904:	09c000ef          	jal	9a0 <sys_sbrk>
}
 908:	60a2                	ld	ra,8(sp)
 90a:	6402                	ld	s0,0(sp)
 90c:	0141                	addi	sp,sp,16
 90e:	8082                	ret

0000000000000910 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 910:	4885                	li	a7,1
 ecall
 912:	00000073          	ecall
 ret
 916:	8082                	ret

0000000000000918 <exit>:
.global exit
exit:
 li a7, SYS_exit
 918:	4889                	li	a7,2
 ecall
 91a:	00000073          	ecall
 ret
 91e:	8082                	ret

0000000000000920 <wait>:
.global wait
wait:
 li a7, SYS_wait
 920:	488d                	li	a7,3
 ecall
 922:	00000073          	ecall
 ret
 926:	8082                	ret

0000000000000928 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 928:	4891                	li	a7,4
 ecall
 92a:	00000073          	ecall
 ret
 92e:	8082                	ret

0000000000000930 <read>:
.global read
read:
 li a7, SYS_read
 930:	4895                	li	a7,5
 ecall
 932:	00000073          	ecall
 ret
 936:	8082                	ret

0000000000000938 <write>:
.global write
write:
 li a7, SYS_write
 938:	48c1                	li	a7,16
 ecall
 93a:	00000073          	ecall
 ret
 93e:	8082                	ret

0000000000000940 <close>:
.global close
close:
 li a7, SYS_close
 940:	48d5                	li	a7,21
 ecall
 942:	00000073          	ecall
 ret
 946:	8082                	ret

0000000000000948 <kill>:
.global kill
kill:
 li a7, SYS_kill
 948:	4899                	li	a7,6
 ecall
 94a:	00000073          	ecall
 ret
 94e:	8082                	ret

0000000000000950 <exec>:
.global exec
exec:
 li a7, SYS_exec
 950:	489d                	li	a7,7
 ecall
 952:	00000073          	ecall
 ret
 956:	8082                	ret

0000000000000958 <open>:
.global open
open:
 li a7, SYS_open
 958:	48bd                	li	a7,15
 ecall
 95a:	00000073          	ecall
 ret
 95e:	8082                	ret

0000000000000960 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 960:	48c5                	li	a7,17
 ecall
 962:	00000073          	ecall
 ret
 966:	8082                	ret

0000000000000968 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 968:	48c9                	li	a7,18
 ecall
 96a:	00000073          	ecall
 ret
 96e:	8082                	ret

0000000000000970 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 970:	48a1                	li	a7,8
 ecall
 972:	00000073          	ecall
 ret
 976:	8082                	ret

0000000000000978 <link>:
.global link
link:
 li a7, SYS_link
 978:	48cd                	li	a7,19
 ecall
 97a:	00000073          	ecall
 ret
 97e:	8082                	ret

0000000000000980 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 980:	48d1                	li	a7,20
 ecall
 982:	00000073          	ecall
 ret
 986:	8082                	ret

0000000000000988 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 988:	48a5                	li	a7,9
 ecall
 98a:	00000073          	ecall
 ret
 98e:	8082                	ret

0000000000000990 <dup>:
.global dup
dup:
 li a7, SYS_dup
 990:	48a9                	li	a7,10
 ecall
 992:	00000073          	ecall
 ret
 996:	8082                	ret

0000000000000998 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 998:	48ad                	li	a7,11
 ecall
 99a:	00000073          	ecall
 ret
 99e:	8082                	ret

00000000000009a0 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 9a0:	48b1                	li	a7,12
 ecall
 9a2:	00000073          	ecall
 ret
 9a6:	8082                	ret

00000000000009a8 <pause>:
.global pause
pause:
 li a7, SYS_pause
 9a8:	48b5                	li	a7,13
 ecall
 9aa:	00000073          	ecall
 ret
 9ae:	8082                	ret

00000000000009b0 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 9b0:	48b9                	li	a7,14
 ecall
 9b2:	00000073          	ecall
 ret
 9b6:	8082                	ret

00000000000009b8 <sync>:
.global sync
sync:
 li a7, SYS_sync
 9b8:	48d9                	li	a7,22
 ecall
 9ba:	00000073          	ecall
 ret
 9be:	8082                	ret

00000000000009c0 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 9c0:	48e5                	li	a7,25
 ecall
 9c2:	00000073          	ecall
 ret
 9c6:	8082                	ret

00000000000009c8 <trace>:
.global trace
trace:
 li a7, SYS_trace
 9c8:	48f1                	li	a7,28
 ecall
 9ca:	00000073          	ecall
 ret
 9ce:	8082                	ret

00000000000009d0 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 9d0:	48e9                	li	a7,26
 ecall
 9d2:	00000073          	ecall
 ret
 9d6:	8082                	ret

00000000000009d8 <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 9d8:	48ed                	li	a7,27
 ecall
 9da:	00000073          	ecall
 ret
 9de:	8082                	ret

00000000000009e0 <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
 9e0:	48dd                	li	a7,23
 ecall
 9e2:	00000073          	ecall
 ret
 9e6:	8082                	ret

00000000000009e8 <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
 9e8:	48e1                	li	a7,24
 ecall
 9ea:	00000073          	ecall
 ret
 9ee:	8082                	ret

00000000000009f0 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 9f0:	1101                	addi	sp,sp,-32
 9f2:	ec06                	sd	ra,24(sp)
 9f4:	e822                	sd	s0,16(sp)
 9f6:	1000                	addi	s0,sp,32
 9f8:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 9fc:	4605                	li	a2,1
 9fe:	fef40593          	addi	a1,s0,-17
 a02:	f37ff0ef          	jal	938 <write>
}
 a06:	60e2                	ld	ra,24(sp)
 a08:	6442                	ld	s0,16(sp)
 a0a:	6105                	addi	sp,sp,32
 a0c:	8082                	ret

0000000000000a0e <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 a0e:	715d                	addi	sp,sp,-80
 a10:	e486                	sd	ra,72(sp)
 a12:	e0a2                	sd	s0,64(sp)
 a14:	f84a                	sd	s2,48(sp)
 a16:	0880                	addi	s0,sp,80
 a18:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 a1a:	c299                	beqz	a3,a20 <printint+0x12>
 a1c:	0805c363          	bltz	a1,aa2 <printint+0x94>
  neg = 0;
 a20:	4881                	li	a7,0
 a22:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 a26:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
 a28:	00000517          	auipc	a0,0x0
 a2c:	5a050513          	addi	a0,a0,1440 # fc8 <digits>
 a30:	883e                	mv	a6,a5
 a32:	2785                	addiw	a5,a5,1
 a34:	02c5f733          	remu	a4,a1,a2
 a38:	972a                	add	a4,a4,a0
 a3a:	00074703          	lbu	a4,0(a4)
 a3e:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
 a42:	872e                	mv	a4,a1
 a44:	02c5d5b3          	divu	a1,a1,a2
 a48:	0685                	addi	a3,a3,1
 a4a:	fec773e3          	bgeu	a4,a2,a30 <printint+0x22>
  if (neg)
 a4e:	00088b63          	beqz	a7,a64 <printint+0x56>
    buf[i++] = '-';
 a52:	fd078793          	addi	a5,a5,-48
 a56:	97a2                	add	a5,a5,s0
 a58:	02d00713          	li	a4,45
 a5c:	fee78423          	sb	a4,-24(a5)
 a60:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
 a64:	02f05a63          	blez	a5,a98 <printint+0x8a>
 a68:	fc26                	sd	s1,56(sp)
 a6a:	f44e                	sd	s3,40(sp)
 a6c:	fb840713          	addi	a4,s0,-72
 a70:	00f704b3          	add	s1,a4,a5
 a74:	fff70993          	addi	s3,a4,-1
 a78:	99be                	add	s3,s3,a5
 a7a:	37fd                	addiw	a5,a5,-1
 a7c:	1782                	slli	a5,a5,0x20
 a7e:	9381                	srli	a5,a5,0x20
 a80:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 a84:	fff4c583          	lbu	a1,-1(s1)
 a88:	854a                	mv	a0,s2
 a8a:	f67ff0ef          	jal	9f0 <putc>
  while (--i >= 0)
 a8e:	14fd                	addi	s1,s1,-1
 a90:	ff349ae3          	bne	s1,s3,a84 <printint+0x76>
 a94:	74e2                	ld	s1,56(sp)
 a96:	79a2                	ld	s3,40(sp)
}
 a98:	60a6                	ld	ra,72(sp)
 a9a:	6406                	ld	s0,64(sp)
 a9c:	7942                	ld	s2,48(sp)
 a9e:	6161                	addi	sp,sp,80
 aa0:	8082                	ret
    x = -xx;
 aa2:	40b005b3          	neg	a1,a1
    neg = 1;
 aa6:	4885                	li	a7,1
    x = -xx;
 aa8:	bfad                	j	a22 <printint+0x14>

0000000000000aaa <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 aaa:	711d                	addi	sp,sp,-96
 aac:	ec86                	sd	ra,88(sp)
 aae:	e8a2                	sd	s0,80(sp)
 ab0:	e0ca                	sd	s2,64(sp)
 ab2:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 ab4:	0005c903          	lbu	s2,0(a1)
 ab8:	28090663          	beqz	s2,d44 <vprintf+0x29a>
 abc:	e4a6                	sd	s1,72(sp)
 abe:	fc4e                	sd	s3,56(sp)
 ac0:	f852                	sd	s4,48(sp)
 ac2:	f456                	sd	s5,40(sp)
 ac4:	f05a                	sd	s6,32(sp)
 ac6:	ec5e                	sd	s7,24(sp)
 ac8:	e862                	sd	s8,16(sp)
 aca:	e466                	sd	s9,8(sp)
 acc:	8b2a                	mv	s6,a0
 ace:	8a2e                	mv	s4,a1
 ad0:	8bb2                	mv	s7,a2
  state = 0;
 ad2:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 ad4:	4481                	li	s1,0
 ad6:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 ad8:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 adc:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 ae0:	06c00c93          	li	s9,108
 ae4:	a005                	j	b04 <vprintf+0x5a>
        putc(fd, c0);
 ae6:	85ca                	mv	a1,s2
 ae8:	855a                	mv	a0,s6
 aea:	f07ff0ef          	jal	9f0 <putc>
 aee:	a019                	j	af4 <vprintf+0x4a>
    } else if (state == '%') {
 af0:	03598263          	beq	s3,s5,b14 <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
 af4:	2485                	addiw	s1,s1,1
 af6:	8726                	mv	a4,s1
 af8:	009a07b3          	add	a5,s4,s1
 afc:	0007c903          	lbu	s2,0(a5)
 b00:	22090a63          	beqz	s2,d34 <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 b04:	0009079b          	sext.w	a5,s2
    if (state == 0) {
 b08:	fe0994e3          	bnez	s3,af0 <vprintf+0x46>
      if (c0 == '%') {
 b0c:	fd579de3          	bne	a5,s5,ae6 <vprintf+0x3c>
        state = '%';
 b10:	89be                	mv	s3,a5
 b12:	b7cd                	j	af4 <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
 b14:	00ea06b3          	add	a3,s4,a4
 b18:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 b1c:	8636                	mv	a2,a3
      if (c1)
 b1e:	c681                	beqz	a3,b26 <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
 b20:	9752                	add	a4,a4,s4
 b22:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
 b26:	05878363          	beq	a5,s8,b6c <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
 b2a:	05978d63          	beq	a5,s9,b84 <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 b2e:	07500713          	li	a4,117
 b32:	0ee78763          	beq	a5,a4,c20 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 b36:	07800713          	li	a4,120
 b3a:	12e78963          	beq	a5,a4,c6c <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 b3e:	07000713          	li	a4,112
 b42:	14e78e63          	beq	a5,a4,c9e <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 b46:	06300713          	li	a4,99
 b4a:	18e78e63          	beq	a5,a4,ce6 <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 b4e:	07300713          	li	a4,115
 b52:	1ae78463          	beq	a5,a4,cfa <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 b56:	02500713          	li	a4,37
 b5a:	04e79563          	bne	a5,a4,ba4 <vprintf+0xfa>
        putc(fd, '%');
 b5e:	02500593          	li	a1,37
 b62:	855a                	mv	a0,s6
 b64:	e8dff0ef          	jal	9f0 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 b68:	4981                	li	s3,0
 b6a:	b769                	j	af4 <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 b6c:	008b8913          	addi	s2,s7,8
 b70:	4685                	li	a3,1
 b72:	4629                	li	a2,10
 b74:	000ba583          	lw	a1,0(s7)
 b78:	855a                	mv	a0,s6
 b7a:	e95ff0ef          	jal	a0e <printint>
 b7e:	8bca                	mv	s7,s2
      state = 0;
 b80:	4981                	li	s3,0
 b82:	bf8d                	j	af4 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
 b84:	06400793          	li	a5,100
 b88:	02f68963          	beq	a3,a5,bba <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 b8c:	06c00793          	li	a5,108
 b90:	04f68263          	beq	a3,a5,bd4 <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
 b94:	07500793          	li	a5,117
 b98:	0af68063          	beq	a3,a5,c38 <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
 b9c:	07800793          	li	a5,120
 ba0:	0ef68263          	beq	a3,a5,c84 <vprintf+0x1da>
        putc(fd, '%');
 ba4:	02500593          	li	a1,37
 ba8:	855a                	mv	a0,s6
 baa:	e47ff0ef          	jal	9f0 <putc>
        putc(fd, c0);
 bae:	85ca                	mv	a1,s2
 bb0:	855a                	mv	a0,s6
 bb2:	e3fff0ef          	jal	9f0 <putc>
      state = 0;
 bb6:	4981                	li	s3,0
 bb8:	bf35                	j	af4 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 bba:	008b8913          	addi	s2,s7,8
 bbe:	4685                	li	a3,1
 bc0:	4629                	li	a2,10
 bc2:	000bb583          	ld	a1,0(s7)
 bc6:	855a                	mv	a0,s6
 bc8:	e47ff0ef          	jal	a0e <printint>
        i += 1;
 bcc:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 bce:	8bca                	mv	s7,s2
      state = 0;
 bd0:	4981                	li	s3,0
        i += 1;
 bd2:	b70d                	j	af4 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 bd4:	06400793          	li	a5,100
 bd8:	02f60763          	beq	a2,a5,c06 <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 bdc:	07500793          	li	a5,117
 be0:	06f60963          	beq	a2,a5,c52 <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 be4:	07800793          	li	a5,120
 be8:	faf61ee3          	bne	a2,a5,ba4 <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 bec:	008b8913          	addi	s2,s7,8
 bf0:	4681                	li	a3,0
 bf2:	4641                	li	a2,16
 bf4:	000bb583          	ld	a1,0(s7)
 bf8:	855a                	mv	a0,s6
 bfa:	e15ff0ef          	jal	a0e <printint>
        i += 2;
 bfe:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 c00:	8bca                	mv	s7,s2
      state = 0;
 c02:	4981                	li	s3,0
        i += 2;
 c04:	bdc5                	j	af4 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 c06:	008b8913          	addi	s2,s7,8
 c0a:	4685                	li	a3,1
 c0c:	4629                	li	a2,10
 c0e:	000bb583          	ld	a1,0(s7)
 c12:	855a                	mv	a0,s6
 c14:	dfbff0ef          	jal	a0e <printint>
        i += 2;
 c18:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 c1a:	8bca                	mv	s7,s2
      state = 0;
 c1c:	4981                	li	s3,0
        i += 2;
 c1e:	bdd9                	j	af4 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 c20:	008b8913          	addi	s2,s7,8
 c24:	4681                	li	a3,0
 c26:	4629                	li	a2,10
 c28:	000be583          	lwu	a1,0(s7)
 c2c:	855a                	mv	a0,s6
 c2e:	de1ff0ef          	jal	a0e <printint>
 c32:	8bca                	mv	s7,s2
      state = 0;
 c34:	4981                	li	s3,0
 c36:	bd7d                	j	af4 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 c38:	008b8913          	addi	s2,s7,8
 c3c:	4681                	li	a3,0
 c3e:	4629                	li	a2,10
 c40:	000bb583          	ld	a1,0(s7)
 c44:	855a                	mv	a0,s6
 c46:	dc9ff0ef          	jal	a0e <printint>
        i += 1;
 c4a:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 c4c:	8bca                	mv	s7,s2
      state = 0;
 c4e:	4981                	li	s3,0
        i += 1;
 c50:	b555                	j	af4 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 c52:	008b8913          	addi	s2,s7,8
 c56:	4681                	li	a3,0
 c58:	4629                	li	a2,10
 c5a:	000bb583          	ld	a1,0(s7)
 c5e:	855a                	mv	a0,s6
 c60:	dafff0ef          	jal	a0e <printint>
        i += 2;
 c64:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 c66:	8bca                	mv	s7,s2
      state = 0;
 c68:	4981                	li	s3,0
        i += 2;
 c6a:	b569                	j	af4 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 c6c:	008b8913          	addi	s2,s7,8
 c70:	4681                	li	a3,0
 c72:	4641                	li	a2,16
 c74:	000be583          	lwu	a1,0(s7)
 c78:	855a                	mv	a0,s6
 c7a:	d95ff0ef          	jal	a0e <printint>
 c7e:	8bca                	mv	s7,s2
      state = 0;
 c80:	4981                	li	s3,0
 c82:	bd8d                	j	af4 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 c84:	008b8913          	addi	s2,s7,8
 c88:	4681                	li	a3,0
 c8a:	4641                	li	a2,16
 c8c:	000bb583          	ld	a1,0(s7)
 c90:	855a                	mv	a0,s6
 c92:	d7dff0ef          	jal	a0e <printint>
        i += 1;
 c96:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 c98:	8bca                	mv	s7,s2
      state = 0;
 c9a:	4981                	li	s3,0
        i += 1;
 c9c:	bda1                	j	af4 <vprintf+0x4a>
 c9e:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 ca0:	008b8d13          	addi	s10,s7,8
 ca4:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 ca8:	03000593          	li	a1,48
 cac:	855a                	mv	a0,s6
 cae:	d43ff0ef          	jal	9f0 <putc>
  putc(fd, 'x');
 cb2:	07800593          	li	a1,120
 cb6:	855a                	mv	a0,s6
 cb8:	d39ff0ef          	jal	9f0 <putc>
 cbc:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 cbe:	00000b97          	auipc	s7,0x0
 cc2:	30ab8b93          	addi	s7,s7,778 # fc8 <digits>
 cc6:	03c9d793          	srli	a5,s3,0x3c
 cca:	97de                	add	a5,a5,s7
 ccc:	0007c583          	lbu	a1,0(a5)
 cd0:	855a                	mv	a0,s6
 cd2:	d1fff0ef          	jal	9f0 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 cd6:	0992                	slli	s3,s3,0x4
 cd8:	397d                	addiw	s2,s2,-1
 cda:	fe0916e3          	bnez	s2,cc6 <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 cde:	8bea                	mv	s7,s10
      state = 0;
 ce0:	4981                	li	s3,0
 ce2:	6d02                	ld	s10,0(sp)
 ce4:	bd01                	j	af4 <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 ce6:	008b8913          	addi	s2,s7,8
 cea:	000bc583          	lbu	a1,0(s7)
 cee:	855a                	mv	a0,s6
 cf0:	d01ff0ef          	jal	9f0 <putc>
 cf4:	8bca                	mv	s7,s2
      state = 0;
 cf6:	4981                	li	s3,0
 cf8:	bbf5                	j	af4 <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
 cfa:	008b8993          	addi	s3,s7,8
 cfe:	000bb903          	ld	s2,0(s7)
 d02:	00090f63          	beqz	s2,d20 <vprintf+0x276>
        for (; *s; s++)
 d06:	00094583          	lbu	a1,0(s2)
 d0a:	c195                	beqz	a1,d2e <vprintf+0x284>
          putc(fd, *s);
 d0c:	855a                	mv	a0,s6
 d0e:	ce3ff0ef          	jal	9f0 <putc>
        for (; *s; s++)
 d12:	0905                	addi	s2,s2,1
 d14:	00094583          	lbu	a1,0(s2)
 d18:	f9f5                	bnez	a1,d0c <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 d1a:	8bce                	mv	s7,s3
      state = 0;
 d1c:	4981                	li	s3,0
 d1e:	bbd9                	j	af4 <vprintf+0x4a>
          s = "(null)";
 d20:	00000917          	auipc	s2,0x0
 d24:	2a090913          	addi	s2,s2,672 # fc0 <malloc+0x194>
        for (; *s; s++)
 d28:	02800593          	li	a1,40
 d2c:	b7c5                	j	d0c <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
 d2e:	8bce                	mv	s7,s3
      state = 0;
 d30:	4981                	li	s3,0
 d32:	b3c9                	j	af4 <vprintf+0x4a>
 d34:	64a6                	ld	s1,72(sp)
 d36:	79e2                	ld	s3,56(sp)
 d38:	7a42                	ld	s4,48(sp)
 d3a:	7aa2                	ld	s5,40(sp)
 d3c:	7b02                	ld	s6,32(sp)
 d3e:	6be2                	ld	s7,24(sp)
 d40:	6c42                	ld	s8,16(sp)
 d42:	6ca2                	ld	s9,8(sp)
    }
  }
}
 d44:	60e6                	ld	ra,88(sp)
 d46:	6446                	ld	s0,80(sp)
 d48:	6906                	ld	s2,64(sp)
 d4a:	6125                	addi	sp,sp,96
 d4c:	8082                	ret

0000000000000d4e <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 d4e:	715d                	addi	sp,sp,-80
 d50:	ec06                	sd	ra,24(sp)
 d52:	e822                	sd	s0,16(sp)
 d54:	1000                	addi	s0,sp,32
 d56:	e010                	sd	a2,0(s0)
 d58:	e414                	sd	a3,8(s0)
 d5a:	e818                	sd	a4,16(s0)
 d5c:	ec1c                	sd	a5,24(s0)
 d5e:	03043023          	sd	a6,32(s0)
 d62:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 d66:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 d6a:	8622                	mv	a2,s0
 d6c:	d3fff0ef          	jal	aaa <vprintf>
}
 d70:	60e2                	ld	ra,24(sp)
 d72:	6442                	ld	s0,16(sp)
 d74:	6161                	addi	sp,sp,80
 d76:	8082                	ret

0000000000000d78 <printf>:

void
printf(const char *fmt, ...)
{
 d78:	711d                	addi	sp,sp,-96
 d7a:	ec06                	sd	ra,24(sp)
 d7c:	e822                	sd	s0,16(sp)
 d7e:	1000                	addi	s0,sp,32
 d80:	e40c                	sd	a1,8(s0)
 d82:	e810                	sd	a2,16(s0)
 d84:	ec14                	sd	a3,24(s0)
 d86:	f018                	sd	a4,32(s0)
 d88:	f41c                	sd	a5,40(s0)
 d8a:	03043823          	sd	a6,48(s0)
 d8e:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 d92:	00840613          	addi	a2,s0,8
 d96:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 d9a:	85aa                	mv	a1,a0
 d9c:	4505                	li	a0,1
 d9e:	d0dff0ef          	jal	aaa <vprintf>
}
 da2:	60e2                	ld	ra,24(sp)
 da4:	6442                	ld	s0,16(sp)
 da6:	6125                	addi	sp,sp,96
 da8:	8082                	ret

0000000000000daa <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 daa:	1141                	addi	sp,sp,-16
 dac:	e422                	sd	s0,8(sp)
 dae:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 db0:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 db4:	00001797          	auipc	a5,0x1
 db8:	2547b783          	ld	a5,596(a5) # 2008 <freep>
 dbc:	a02d                	j	de6 <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
 dbe:	4618                	lw	a4,8(a2)
 dc0:	9f2d                	addw	a4,a4,a1
 dc2:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 dc6:	6398                	ld	a4,0(a5)
 dc8:	6310                	ld	a2,0(a4)
 dca:	a83d                	j	e08 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
 dcc:	ff852703          	lw	a4,-8(a0)
 dd0:	9f31                	addw	a4,a4,a2
 dd2:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 dd4:	ff053683          	ld	a3,-16(a0)
 dd8:	a091                	j	e1c <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 dda:	6398                	ld	a4,0(a5)
 ddc:	00e7e463          	bltu	a5,a4,de4 <free+0x3a>
 de0:	00e6ea63          	bltu	a3,a4,df4 <free+0x4a>
{
 de4:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 de6:	fed7fae3          	bgeu	a5,a3,dda <free+0x30>
 dea:	6398                	ld	a4,0(a5)
 dec:	00e6e463          	bltu	a3,a4,df4 <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 df0:	fee7eae3          	bltu	a5,a4,de4 <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
 df4:	ff852583          	lw	a1,-8(a0)
 df8:	6390                	ld	a2,0(a5)
 dfa:	02059813          	slli	a6,a1,0x20
 dfe:	01c85713          	srli	a4,a6,0x1c
 e02:	9736                	add	a4,a4,a3
 e04:	fae60de3          	beq	a2,a4,dbe <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 e08:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
 e0c:	4790                	lw	a2,8(a5)
 e0e:	02061593          	slli	a1,a2,0x20
 e12:	01c5d713          	srli	a4,a1,0x1c
 e16:	973e                	add	a4,a4,a5
 e18:	fae68ae3          	beq	a3,a4,dcc <free+0x22>
    p->s.ptr = bp->s.ptr;
 e1c:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 e1e:	00001717          	auipc	a4,0x1
 e22:	1ef73523          	sd	a5,490(a4) # 2008 <freep>
}
 e26:	6422                	ld	s0,8(sp)
 e28:	0141                	addi	sp,sp,16
 e2a:	8082                	ret

0000000000000e2c <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 e2c:	7139                	addi	sp,sp,-64
 e2e:	fc06                	sd	ra,56(sp)
 e30:	f822                	sd	s0,48(sp)
 e32:	f426                	sd	s1,40(sp)
 e34:	ec4e                	sd	s3,24(sp)
 e36:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 e38:	02051493          	slli	s1,a0,0x20
 e3c:	9081                	srli	s1,s1,0x20
 e3e:	04bd                	addi	s1,s1,15
 e40:	8091                	srli	s1,s1,0x4
 e42:	0014899b          	addiw	s3,s1,1
 e46:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
 e48:	00001517          	auipc	a0,0x1
 e4c:	1c053503          	ld	a0,448(a0) # 2008 <freep>
 e50:	c915                	beqz	a0,e84 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 e52:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 e54:	4798                	lw	a4,8(a5)
 e56:	08977a63          	bgeu	a4,s1,eea <malloc+0xbe>
 e5a:	f04a                	sd	s2,32(sp)
 e5c:	e852                	sd	s4,16(sp)
 e5e:	e456                	sd	s5,8(sp)
 e60:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 e62:	8a4e                	mv	s4,s3
 e64:	0009871b          	sext.w	a4,s3
 e68:	6685                	lui	a3,0x1
 e6a:	00d77363          	bgeu	a4,a3,e70 <malloc+0x44>
 e6e:	6a05                	lui	s4,0x1
 e70:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 e74:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 e78:	00001917          	auipc	s2,0x1
 e7c:	19090913          	addi	s2,s2,400 # 2008 <freep>
  if (p == SBRK_ERROR)
 e80:	5afd                	li	s5,-1
 e82:	a081                	j	ec2 <malloc+0x96>
 e84:	f04a                	sd	s2,32(sp)
 e86:	e852                	sd	s4,16(sp)
 e88:	e456                	sd	s5,8(sp)
 e8a:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 e8c:	00011797          	auipc	a5,0x11
 e90:	5c478793          	addi	a5,a5,1476 # 12450 <base>
 e94:	00001717          	auipc	a4,0x1
 e98:	16f73a23          	sd	a5,372(a4) # 2008 <freep>
 e9c:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 e9e:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 ea2:	b7c1                	j	e62 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 ea4:	6398                	ld	a4,0(a5)
 ea6:	e118                	sd	a4,0(a0)
 ea8:	a8a9                	j	f02 <malloc+0xd6>
  hp->s.size = nu;
 eaa:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 eae:	0541                	addi	a0,a0,16
 eb0:	efbff0ef          	jal	daa <free>
  return freep;
 eb4:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
 eb8:	c12d                	beqz	a0,f1a <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 eba:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 ebc:	4798                	lw	a4,8(a5)
 ebe:	02977263          	bgeu	a4,s1,ee2 <malloc+0xb6>
    if (p == freep)
 ec2:	00093703          	ld	a4,0(s2)
 ec6:	853e                	mv	a0,a5
 ec8:	fef719e3          	bne	a4,a5,eba <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 ecc:	8552                	mv	a0,s4
 ece:	a17ff0ef          	jal	8e4 <sbrk>
  if (p == SBRK_ERROR)
 ed2:	fd551ce3          	bne	a0,s5,eaa <malloc+0x7e>
        return 0;
 ed6:	4501                	li	a0,0
 ed8:	7902                	ld	s2,32(sp)
 eda:	6a42                	ld	s4,16(sp)
 edc:	6aa2                	ld	s5,8(sp)
 ede:	6b02                	ld	s6,0(sp)
 ee0:	a03d                	j	f0e <malloc+0xe2>
 ee2:	7902                	ld	s2,32(sp)
 ee4:	6a42                	ld	s4,16(sp)
 ee6:	6aa2                	ld	s5,8(sp)
 ee8:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 eea:	fae48de3          	beq	s1,a4,ea4 <malloc+0x78>
        p->s.size -= nunits;
 eee:	4137073b          	subw	a4,a4,s3
 ef2:	c798                	sw	a4,8(a5)
        p += p->s.size;
 ef4:	02071693          	slli	a3,a4,0x20
 ef8:	01c6d713          	srli	a4,a3,0x1c
 efc:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 efe:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 f02:	00001717          	auipc	a4,0x1
 f06:	10a73323          	sd	a0,262(a4) # 2008 <freep>
      return (void *)(p + 1);
 f0a:	01078513          	addi	a0,a5,16
  }
}
 f0e:	70e2                	ld	ra,56(sp)
 f10:	7442                	ld	s0,48(sp)
 f12:	74a2                	ld	s1,40(sp)
 f14:	69e2                	ld	s3,24(sp)
 f16:	6121                	addi	sp,sp,64
 f18:	8082                	ret
 f1a:	7902                	ld	s2,32(sp)
 f1c:	6a42                	ld	s4,16(sp)
 f1e:	6aa2                	ld	s5,8(sp)
 f20:	6b02                	ld	s6,0(sp)
 f22:	b7f5                	j	f0e <malloc+0xe2>
