
user/_grind:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <do_rand>:
#include "kernel/riscv.h"

// from FreeBSD.
int
do_rand(unsigned long *ctx)
{
       0:	1141                	addi	sp,sp,-16
       2:	e422                	sd	s0,8(sp)
       4:	0800                	addi	s0,sp,16
   * October 1988, p. 1195.
   */
  long hi, lo, x;

  /* Transform to [1, 0x7ffffffe] range. */
  x = (*ctx % 0x7ffffffe) + 1;
       6:	611c                	ld	a5,0(a0)
       8:	80000737          	lui	a4,0x80000
       c:	ffe74713          	xori	a4,a4,-2
      10:	02e7f7b3          	remu	a5,a5,a4
      14:	0785                	addi	a5,a5,1
  hi = x / 127773;
  lo = x % 127773;
      16:	66fd                	lui	a3,0x1f
      18:	31d68693          	addi	a3,a3,797 # 1f31d <base+0xcad5>
      1c:	02d7e733          	rem	a4,a5,a3
  x = 16807 * lo - 2836 * hi;
      20:	6611                	lui	a2,0x4
      22:	1a760613          	addi	a2,a2,423 # 41a7 <threads+0x1d9f>
      26:	02c70733          	mul	a4,a4,a2
  hi = x / 127773;
      2a:	02d7c7b3          	div	a5,a5,a3
  x = 16807 * lo - 2836 * hi;
      2e:	76fd                	lui	a3,0xfffff
      30:	4ec68693          	addi	a3,a3,1260 # fffffffffffff4ec <base+0xfffffffffffecca4>
      34:	02d787b3          	mul	a5,a5,a3
      38:	97ba                	add	a5,a5,a4
  if (x < 0)
      3a:	0007c963          	bltz	a5,4c <do_rand+0x4c>
    x += 0x7fffffff;
  /* Transform to [0, 0x7ffffffd] range. */
  x--;
      3e:	17fd                	addi	a5,a5,-1
  *ctx = x;
      40:	e11c                	sd	a5,0(a0)
  return (x);
}
      42:	0007851b          	sext.w	a0,a5
      46:	6422                	ld	s0,8(sp)
      48:	0141                	addi	sp,sp,16
      4a:	8082                	ret
    x += 0x7fffffff;
      4c:	80000737          	lui	a4,0x80000
      50:	fff74713          	not	a4,a4
      54:	97ba                	add	a5,a5,a4
      56:	b7e5                	j	3e <do_rand+0x3e>

0000000000000058 <rand>:

unsigned long rand_next = 1;

int
rand(void)
{
      58:	1141                	addi	sp,sp,-16
      5a:	e406                	sd	ra,8(sp)
      5c:	e022                	sd	s0,0(sp)
      5e:	0800                	addi	s0,sp,16
  return (do_rand(&rand_next));
      60:	00002517          	auipc	a0,0x2
      64:	fa050513          	addi	a0,a0,-96 # 2000 <rand_next>
      68:	f99ff0ef          	jal	0 <do_rand>
}
      6c:	60a2                	ld	ra,8(sp)
      6e:	6402                	ld	s0,0(sp)
      70:	0141                	addi	sp,sp,16
      72:	8082                	ret

0000000000000074 <go>:

void
go(int which_child)
{
      74:	7159                	addi	sp,sp,-112
      76:	f486                	sd	ra,104(sp)
      78:	f0a2                	sd	s0,96(sp)
      7a:	eca6                	sd	s1,88(sp)
      7c:	fc56                	sd	s5,56(sp)
      7e:	1880                	addi	s0,sp,112
      80:	84aa                	mv	s1,a0
  int fd = -1;
  static char buf[999];
  char *break0 = sbrk(0);
      82:	4501                	li	a0,0
      84:	629000ef          	jal	eac <sbrk>
      88:	8aaa                	mv	s5,a0
  uint64 iters = 0;

  mkdir("grindir");
      8a:	00001517          	auipc	a0,0x1
      8e:	46650513          	addi	a0,a0,1126 # 14f0 <malloc+0xfc>
      92:	6b7000ef          	jal	f48 <mkdir>
  if (chdir("grindir") != 0) {
      96:	00001517          	auipc	a0,0x1
      9a:	45a50513          	addi	a0,a0,1114 # 14f0 <malloc+0xfc>
      9e:	6b3000ef          	jal	f50 <chdir>
      a2:	cd11                	beqz	a0,be <go+0x4a>
      a4:	e8ca                	sd	s2,80(sp)
      a6:	e4ce                	sd	s3,72(sp)
      a8:	e0d2                	sd	s4,64(sp)
      aa:	f85a                	sd	s6,48(sp)
    printf("grind: chdir grindir failed\n");
      ac:	00001517          	auipc	a0,0x1
      b0:	44c50513          	addi	a0,a0,1100 # 14f8 <malloc+0x104>
      b4:	28c010ef          	jal	1340 <printf>
    exit(1);
      b8:	4505                	li	a0,1
      ba:	627000ef          	jal	ee0 <exit>
      be:	e8ca                	sd	s2,80(sp)
      c0:	e4ce                	sd	s3,72(sp)
      c2:	e0d2                	sd	s4,64(sp)
      c4:	f85a                	sd	s6,48(sp)
  }
  chdir("/");
      c6:	00001517          	auipc	a0,0x1
      ca:	45a50513          	addi	a0,a0,1114 # 1520 <malloc+0x12c>
      ce:	683000ef          	jal	f50 <chdir>
      d2:	00001997          	auipc	s3,0x1
      d6:	45e98993          	addi	s3,s3,1118 # 1530 <malloc+0x13c>
      da:	c489                	beqz	s1,e4 <go+0x70>
      dc:	00001997          	auipc	s3,0x1
      e0:	44c98993          	addi	s3,s3,1100 # 1528 <malloc+0x134>
  uint64 iters = 0;
      e4:	4481                	li	s1,0
  int fd = -1;
      e6:	5a7d                	li	s4,-1
      e8:	00001917          	auipc	s2,0x1
      ec:	71890913          	addi	s2,s2,1816 # 1800 <malloc+0x40c>
      f0:	a819                	j	106 <go+0x92>
    iters++;
    if ((iters % 500) == 0)
      write(1, which_child ? "B" : "A", 1);
    int what = rand() % 23;
    if (what == 1) {
      close(open("grindir/../a", O_CREATE | O_RDWR));
      f2:	20200593          	li	a1,514
      f6:	00001517          	auipc	a0,0x1
      fa:	44250513          	addi	a0,a0,1090 # 1538 <malloc+0x144>
      fe:	623000ef          	jal	f20 <open>
     102:	607000ef          	jal	f08 <close>
    iters++;
     106:	0485                	addi	s1,s1,1
    if ((iters % 500) == 0)
     108:	1f400793          	li	a5,500
     10c:	02f4f7b3          	remu	a5,s1,a5
     110:	e791                	bnez	a5,11c <go+0xa8>
      write(1, which_child ? "B" : "A", 1);
     112:	4605                	li	a2,1
     114:	85ce                	mv	a1,s3
     116:	4505                	li	a0,1
     118:	5e9000ef          	jal	f00 <write>
    int what = rand() % 23;
     11c:	f3dff0ef          	jal	58 <rand>
     120:	47dd                	li	a5,23
     122:	02f5653b          	remw	a0,a0,a5
     126:	0005071b          	sext.w	a4,a0
     12a:	47d9                	li	a5,22
     12c:	fce7ede3          	bltu	a5,a4,106 <go+0x92>
     130:	02051793          	slli	a5,a0,0x20
     134:	01e7d513          	srli	a0,a5,0x1e
     138:	954a                	add	a0,a0,s2
     13a:	411c                	lw	a5,0(a0)
     13c:	97ca                	add	a5,a5,s2
     13e:	8782                	jr	a5
    } else if (what == 2) {
      close(open("grindir/../grindir/../b", O_CREATE | O_RDWR));
     140:	20200593          	li	a1,514
     144:	00001517          	auipc	a0,0x1
     148:	40450513          	addi	a0,a0,1028 # 1548 <malloc+0x154>
     14c:	5d5000ef          	jal	f20 <open>
     150:	5b9000ef          	jal	f08 <close>
     154:	bf4d                	j	106 <go+0x92>
    } else if (what == 3) {
      unlink("grindir/../a");
     156:	00001517          	auipc	a0,0x1
     15a:	3e250513          	addi	a0,a0,994 # 1538 <malloc+0x144>
     15e:	5d3000ef          	jal	f30 <unlink>
     162:	b755                	j	106 <go+0x92>
    } else if (what == 4) {
      if (chdir("grindir") != 0) {
     164:	00001517          	auipc	a0,0x1
     168:	38c50513          	addi	a0,a0,908 # 14f0 <malloc+0xfc>
     16c:	5e5000ef          	jal	f50 <chdir>
     170:	ed11                	bnez	a0,18c <go+0x118>
        printf("grind: chdir grindir failed\n");
        exit(1);
      }
      unlink("../b");
     172:	00001517          	auipc	a0,0x1
     176:	3ee50513          	addi	a0,a0,1006 # 1560 <malloc+0x16c>
     17a:	5b7000ef          	jal	f30 <unlink>
      chdir("/");
     17e:	00001517          	auipc	a0,0x1
     182:	3a250513          	addi	a0,a0,930 # 1520 <malloc+0x12c>
     186:	5cb000ef          	jal	f50 <chdir>
     18a:	bfb5                	j	106 <go+0x92>
        printf("grind: chdir grindir failed\n");
     18c:	00001517          	auipc	a0,0x1
     190:	36c50513          	addi	a0,a0,876 # 14f8 <malloc+0x104>
     194:	1ac010ef          	jal	1340 <printf>
        exit(1);
     198:	4505                	li	a0,1
     19a:	547000ef          	jal	ee0 <exit>
    } else if (what == 5) {
      close(fd);
     19e:	8552                	mv	a0,s4
     1a0:	569000ef          	jal	f08 <close>
      fd = open("/grindir/../a", O_CREATE | O_RDWR);
     1a4:	20200593          	li	a1,514
     1a8:	00001517          	auipc	a0,0x1
     1ac:	3c050513          	addi	a0,a0,960 # 1568 <malloc+0x174>
     1b0:	571000ef          	jal	f20 <open>
     1b4:	8a2a                	mv	s4,a0
     1b6:	bf81                	j	106 <go+0x92>
    } else if (what == 6) {
      close(fd);
     1b8:	8552                	mv	a0,s4
     1ba:	54f000ef          	jal	f08 <close>
      fd = open("/./grindir/./../b", O_CREATE | O_RDWR);
     1be:	20200593          	li	a1,514
     1c2:	00001517          	auipc	a0,0x1
     1c6:	3b650513          	addi	a0,a0,950 # 1578 <malloc+0x184>
     1ca:	557000ef          	jal	f20 <open>
     1ce:	8a2a                	mv	s4,a0
     1d0:	bf1d                	j	106 <go+0x92>
    } else if (what == 7) {
      write(fd, buf, sizeof(buf));
     1d2:	3e700613          	li	a2,999
     1d6:	00002597          	auipc	a1,0x2
     1da:	e4a58593          	addi	a1,a1,-438 # 2020 <buf.0>
     1de:	8552                	mv	a0,s4
     1e0:	521000ef          	jal	f00 <write>
     1e4:	b70d                	j	106 <go+0x92>
    } else if (what == 8) {
      read(fd, buf, sizeof(buf));
     1e6:	3e700613          	li	a2,999
     1ea:	00002597          	auipc	a1,0x2
     1ee:	e3658593          	addi	a1,a1,-458 # 2020 <buf.0>
     1f2:	8552                	mv	a0,s4
     1f4:	505000ef          	jal	ef8 <read>
     1f8:	b739                	j	106 <go+0x92>
    } else if (what == 9) {
      mkdir("grindir/../a");
     1fa:	00001517          	auipc	a0,0x1
     1fe:	33e50513          	addi	a0,a0,830 # 1538 <malloc+0x144>
     202:	547000ef          	jal	f48 <mkdir>
      close(open("a/../a/./a", O_CREATE | O_RDWR));
     206:	20200593          	li	a1,514
     20a:	00001517          	auipc	a0,0x1
     20e:	38650513          	addi	a0,a0,902 # 1590 <malloc+0x19c>
     212:	50f000ef          	jal	f20 <open>
     216:	4f3000ef          	jal	f08 <close>
      unlink("a/a");
     21a:	00001517          	auipc	a0,0x1
     21e:	38650513          	addi	a0,a0,902 # 15a0 <malloc+0x1ac>
     222:	50f000ef          	jal	f30 <unlink>
     226:	b5c5                	j	106 <go+0x92>
    } else if (what == 10) {
      mkdir("/../b");
     228:	00001517          	auipc	a0,0x1
     22c:	38050513          	addi	a0,a0,896 # 15a8 <malloc+0x1b4>
     230:	519000ef          	jal	f48 <mkdir>
      close(open("grindir/../b/b", O_CREATE | O_RDWR));
     234:	20200593          	li	a1,514
     238:	00001517          	auipc	a0,0x1
     23c:	37850513          	addi	a0,a0,888 # 15b0 <malloc+0x1bc>
     240:	4e1000ef          	jal	f20 <open>
     244:	4c5000ef          	jal	f08 <close>
      unlink("b/b");
     248:	00001517          	auipc	a0,0x1
     24c:	37850513          	addi	a0,a0,888 # 15c0 <malloc+0x1cc>
     250:	4e1000ef          	jal	f30 <unlink>
     254:	bd4d                	j	106 <go+0x92>
    } else if (what == 11) {
      unlink("b");
     256:	00001517          	auipc	a0,0x1
     25a:	37250513          	addi	a0,a0,882 # 15c8 <malloc+0x1d4>
     25e:	4d3000ef          	jal	f30 <unlink>
      link("../grindir/./../a", "../b");
     262:	00001597          	auipc	a1,0x1
     266:	2fe58593          	addi	a1,a1,766 # 1560 <malloc+0x16c>
     26a:	00001517          	auipc	a0,0x1
     26e:	36650513          	addi	a0,a0,870 # 15d0 <malloc+0x1dc>
     272:	4cf000ef          	jal	f40 <link>
     276:	bd41                	j	106 <go+0x92>
    } else if (what == 12) {
      unlink("../grindir/../a");
     278:	00001517          	auipc	a0,0x1
     27c:	37050513          	addi	a0,a0,880 # 15e8 <malloc+0x1f4>
     280:	4b1000ef          	jal	f30 <unlink>
      link(".././b", "/grindir/../a");
     284:	00001597          	auipc	a1,0x1
     288:	2e458593          	addi	a1,a1,740 # 1568 <malloc+0x174>
     28c:	00001517          	auipc	a0,0x1
     290:	36c50513          	addi	a0,a0,876 # 15f8 <malloc+0x204>
     294:	4ad000ef          	jal	f40 <link>
     298:	b5bd                	j	106 <go+0x92>
    } else if (what == 13) {
      int pid = fork();
     29a:	43f000ef          	jal	ed8 <fork>
      if (pid == 0) {
     29e:	c519                	beqz	a0,2ac <go+0x238>
        exit(0);
      } else if (pid < 0) {
     2a0:	00054863          	bltz	a0,2b0 <go+0x23c>
        printf("grind: fork failed\n");
        exit(1);
      }
      wait(0);
     2a4:	4501                	li	a0,0
     2a6:	443000ef          	jal	ee8 <wait>
     2aa:	bdb1                	j	106 <go+0x92>
        exit(0);
     2ac:	435000ef          	jal	ee0 <exit>
        printf("grind: fork failed\n");
     2b0:	00001517          	auipc	a0,0x1
     2b4:	35050513          	addi	a0,a0,848 # 1600 <malloc+0x20c>
     2b8:	088010ef          	jal	1340 <printf>
        exit(1);
     2bc:	4505                	li	a0,1
     2be:	423000ef          	jal	ee0 <exit>
    } else if (what == 14) {
      int pid = fork();
     2c2:	417000ef          	jal	ed8 <fork>
      if (pid == 0) {
     2c6:	c519                	beqz	a0,2d4 <go+0x260>
        fork();
        fork();
        exit(0);
      } else if (pid < 0) {
     2c8:	00054d63          	bltz	a0,2e2 <go+0x26e>
        printf("grind: fork failed\n");
        exit(1);
      }
      wait(0);
     2cc:	4501                	li	a0,0
     2ce:	41b000ef          	jal	ee8 <wait>
     2d2:	bd15                	j	106 <go+0x92>
        fork();
     2d4:	405000ef          	jal	ed8 <fork>
        fork();
     2d8:	401000ef          	jal	ed8 <fork>
        exit(0);
     2dc:	4501                	li	a0,0
     2de:	403000ef          	jal	ee0 <exit>
        printf("grind: fork failed\n");
     2e2:	00001517          	auipc	a0,0x1
     2e6:	31e50513          	addi	a0,a0,798 # 1600 <malloc+0x20c>
     2ea:	056010ef          	jal	1340 <printf>
        exit(1);
     2ee:	4505                	li	a0,1
     2f0:	3f1000ef          	jal	ee0 <exit>
    } else if (what == 15) {
      sbrk(6011);
     2f4:	6505                	lui	a0,0x1
     2f6:	77b50513          	addi	a0,a0,1915 # 177b <malloc+0x387>
     2fa:	3b3000ef          	jal	eac <sbrk>
     2fe:	b521                	j	106 <go+0x92>
    } else if (what == 16) {
      if (sbrk(0) > break0)
     300:	4501                	li	a0,0
     302:	3ab000ef          	jal	eac <sbrk>
     306:	e0aaf0e3          	bgeu	s5,a0,106 <go+0x92>
        sbrk(-(sbrk(0) - break0));
     30a:	4501                	li	a0,0
     30c:	3a1000ef          	jal	eac <sbrk>
     310:	40aa853b          	subw	a0,s5,a0
     314:	399000ef          	jal	eac <sbrk>
     318:	b3fd                	j	106 <go+0x92>
    } else if (what == 17) {
      int pid = fork();
     31a:	3bf000ef          	jal	ed8 <fork>
     31e:	8b2a                	mv	s6,a0
      if (pid == 0) {
     320:	c10d                	beqz	a0,342 <go+0x2ce>
        close(open("a", O_CREATE | O_RDWR));
        exit(0);
      } else if (pid < 0) {
     322:	02054d63          	bltz	a0,35c <go+0x2e8>
        printf("grind: fork failed\n");
        exit(1);
      }
      if (chdir("../grindir/..") != 0) {
     326:	00001517          	auipc	a0,0x1
     32a:	2fa50513          	addi	a0,a0,762 # 1620 <malloc+0x22c>
     32e:	423000ef          	jal	f50 <chdir>
     332:	ed15                	bnez	a0,36e <go+0x2fa>
        printf("grind: chdir failed\n");
        exit(1);
      }
      kill(pid);
     334:	855a                	mv	a0,s6
     336:	3db000ef          	jal	f10 <kill>
      wait(0);
     33a:	4501                	li	a0,0
     33c:	3ad000ef          	jal	ee8 <wait>
     340:	b3d9                	j	106 <go+0x92>
        close(open("a", O_CREATE | O_RDWR));
     342:	20200593          	li	a1,514
     346:	00001517          	auipc	a0,0x1
     34a:	2d250513          	addi	a0,a0,722 # 1618 <malloc+0x224>
     34e:	3d3000ef          	jal	f20 <open>
     352:	3b7000ef          	jal	f08 <close>
        exit(0);
     356:	4501                	li	a0,0
     358:	389000ef          	jal	ee0 <exit>
        printf("grind: fork failed\n");
     35c:	00001517          	auipc	a0,0x1
     360:	2a450513          	addi	a0,a0,676 # 1600 <malloc+0x20c>
     364:	7dd000ef          	jal	1340 <printf>
        exit(1);
     368:	4505                	li	a0,1
     36a:	377000ef          	jal	ee0 <exit>
        printf("grind: chdir failed\n");
     36e:	00001517          	auipc	a0,0x1
     372:	2c250513          	addi	a0,a0,706 # 1630 <malloc+0x23c>
     376:	7cb000ef          	jal	1340 <printf>
        exit(1);
     37a:	4505                	li	a0,1
     37c:	365000ef          	jal	ee0 <exit>
    } else if (what == 18) {
      int pid = fork();
     380:	359000ef          	jal	ed8 <fork>
      if (pid == 0) {
     384:	c519                	beqz	a0,392 <go+0x31e>
        kill(getpid());
        exit(0);
      } else if (pid < 0) {
     386:	00054d63          	bltz	a0,3a0 <go+0x32c>
        printf("grind: fork failed\n");
        exit(1);
      }
      wait(0);
     38a:	4501                	li	a0,0
     38c:	35d000ef          	jal	ee8 <wait>
     390:	bb9d                	j	106 <go+0x92>
        kill(getpid());
     392:	3cf000ef          	jal	f60 <getpid>
     396:	37b000ef          	jal	f10 <kill>
        exit(0);
     39a:	4501                	li	a0,0
     39c:	345000ef          	jal	ee0 <exit>
        printf("grind: fork failed\n");
     3a0:	00001517          	auipc	a0,0x1
     3a4:	26050513          	addi	a0,a0,608 # 1600 <malloc+0x20c>
     3a8:	799000ef          	jal	1340 <printf>
        exit(1);
     3ac:	4505                	li	a0,1
     3ae:	333000ef          	jal	ee0 <exit>
    } else if (what == 19) {
      int fds[2];
      if (pipe(fds) < 0) {
     3b2:	fa840513          	addi	a0,s0,-88
     3b6:	33b000ef          	jal	ef0 <pipe>
     3ba:	02054363          	bltz	a0,3e0 <go+0x36c>
        printf("grind: pipe failed\n");
        exit(1);
      }
      int pid = fork();
     3be:	31b000ef          	jal	ed8 <fork>
      if (pid == 0) {
     3c2:	c905                	beqz	a0,3f2 <go+0x37e>
          printf("grind: pipe write failed\n");
        char c;
        if (read(fds[0], &c, 1) != 1)
          printf("grind: pipe read failed\n");
        exit(0);
      } else if (pid < 0) {
     3c4:	08054263          	bltz	a0,448 <go+0x3d4>
        printf("grind: fork failed\n");
        exit(1);
      }
      close(fds[0]);
     3c8:	fa842503          	lw	a0,-88(s0)
     3cc:	33d000ef          	jal	f08 <close>
      close(fds[1]);
     3d0:	fac42503          	lw	a0,-84(s0)
     3d4:	335000ef          	jal	f08 <close>
      wait(0);
     3d8:	4501                	li	a0,0
     3da:	30f000ef          	jal	ee8 <wait>
     3de:	b325                	j	106 <go+0x92>
        printf("grind: pipe failed\n");
     3e0:	00001517          	auipc	a0,0x1
     3e4:	26850513          	addi	a0,a0,616 # 1648 <malloc+0x254>
     3e8:	759000ef          	jal	1340 <printf>
        exit(1);
     3ec:	4505                	li	a0,1
     3ee:	2f3000ef          	jal	ee0 <exit>
        fork();
     3f2:	2e7000ef          	jal	ed8 <fork>
        fork();
     3f6:	2e3000ef          	jal	ed8 <fork>
        if (write(fds[1], "x", 1) != 1)
     3fa:	4605                	li	a2,1
     3fc:	00001597          	auipc	a1,0x1
     400:	26458593          	addi	a1,a1,612 # 1660 <malloc+0x26c>
     404:	fac42503          	lw	a0,-84(s0)
     408:	2f9000ef          	jal	f00 <write>
     40c:	4785                	li	a5,1
     40e:	00f51f63          	bne	a0,a5,42c <go+0x3b8>
        if (read(fds[0], &c, 1) != 1)
     412:	4605                	li	a2,1
     414:	fa040593          	addi	a1,s0,-96
     418:	fa842503          	lw	a0,-88(s0)
     41c:	2dd000ef          	jal	ef8 <read>
     420:	4785                	li	a5,1
     422:	00f51c63          	bne	a0,a5,43a <go+0x3c6>
        exit(0);
     426:	4501                	li	a0,0
     428:	2b9000ef          	jal	ee0 <exit>
          printf("grind: pipe write failed\n");
     42c:	00001517          	auipc	a0,0x1
     430:	23c50513          	addi	a0,a0,572 # 1668 <malloc+0x274>
     434:	70d000ef          	jal	1340 <printf>
     438:	bfe9                	j	412 <go+0x39e>
          printf("grind: pipe read failed\n");
     43a:	00001517          	auipc	a0,0x1
     43e:	24e50513          	addi	a0,a0,590 # 1688 <malloc+0x294>
     442:	6ff000ef          	jal	1340 <printf>
     446:	b7c5                	j	426 <go+0x3b2>
        printf("grind: fork failed\n");
     448:	00001517          	auipc	a0,0x1
     44c:	1b850513          	addi	a0,a0,440 # 1600 <malloc+0x20c>
     450:	6f1000ef          	jal	1340 <printf>
        exit(1);
     454:	4505                	li	a0,1
     456:	28b000ef          	jal	ee0 <exit>
    } else if (what == 20) {
      int pid = fork();
     45a:	27f000ef          	jal	ed8 <fork>
      if (pid == 0) {
     45e:	c519                	beqz	a0,46c <go+0x3f8>
        chdir("a");
        unlink("../a");
        fd = open("x", O_CREATE | O_RDWR);
        unlink("x");
        exit(0);
      } else if (pid < 0) {
     460:	04054f63          	bltz	a0,4be <go+0x44a>
        printf("grind: fork failed\n");
        exit(1);
      }
      wait(0);
     464:	4501                	li	a0,0
     466:	283000ef          	jal	ee8 <wait>
     46a:	b971                	j	106 <go+0x92>
        unlink("a");
     46c:	00001517          	auipc	a0,0x1
     470:	1ac50513          	addi	a0,a0,428 # 1618 <malloc+0x224>
     474:	2bd000ef          	jal	f30 <unlink>
        mkdir("a");
     478:	00001517          	auipc	a0,0x1
     47c:	1a050513          	addi	a0,a0,416 # 1618 <malloc+0x224>
     480:	2c9000ef          	jal	f48 <mkdir>
        chdir("a");
     484:	00001517          	auipc	a0,0x1
     488:	19450513          	addi	a0,a0,404 # 1618 <malloc+0x224>
     48c:	2c5000ef          	jal	f50 <chdir>
        unlink("../a");
     490:	00001517          	auipc	a0,0x1
     494:	21850513          	addi	a0,a0,536 # 16a8 <malloc+0x2b4>
     498:	299000ef          	jal	f30 <unlink>
        fd = open("x", O_CREATE | O_RDWR);
     49c:	20200593          	li	a1,514
     4a0:	00001517          	auipc	a0,0x1
     4a4:	1c050513          	addi	a0,a0,448 # 1660 <malloc+0x26c>
     4a8:	279000ef          	jal	f20 <open>
        unlink("x");
     4ac:	00001517          	auipc	a0,0x1
     4b0:	1b450513          	addi	a0,a0,436 # 1660 <malloc+0x26c>
     4b4:	27d000ef          	jal	f30 <unlink>
        exit(0);
     4b8:	4501                	li	a0,0
     4ba:	227000ef          	jal	ee0 <exit>
        printf("grind: fork failed\n");
     4be:	00001517          	auipc	a0,0x1
     4c2:	14250513          	addi	a0,a0,322 # 1600 <malloc+0x20c>
     4c6:	67b000ef          	jal	1340 <printf>
        exit(1);
     4ca:	4505                	li	a0,1
     4cc:	215000ef          	jal	ee0 <exit>
    } else if (what == 21) {
      unlink("c");
     4d0:	00001517          	auipc	a0,0x1
     4d4:	1e050513          	addi	a0,a0,480 # 16b0 <malloc+0x2bc>
     4d8:	259000ef          	jal	f30 <unlink>
      // should always succeed. check that there are free i-nodes,
      // file descriptors, blocks.
      int fd1 = open("c", O_CREATE | O_RDWR);
     4dc:	20200593          	li	a1,514
     4e0:	00001517          	auipc	a0,0x1
     4e4:	1d050513          	addi	a0,a0,464 # 16b0 <malloc+0x2bc>
     4e8:	239000ef          	jal	f20 <open>
     4ec:	8b2a                	mv	s6,a0
      if (fd1 < 0) {
     4ee:	04054763          	bltz	a0,53c <go+0x4c8>
        printf("grind: create c failed\n");
        exit(1);
      }
      if (write(fd1, "x", 1) != 1) {
     4f2:	4605                	li	a2,1
     4f4:	00001597          	auipc	a1,0x1
     4f8:	16c58593          	addi	a1,a1,364 # 1660 <malloc+0x26c>
     4fc:	205000ef          	jal	f00 <write>
     500:	4785                	li	a5,1
     502:	04f51663          	bne	a0,a5,54e <go+0x4da>
        printf("grind: write c failed\n");
        exit(1);
      }
      struct stat st;
      if (fstat(fd1, &st) != 0) {
     506:	fa840593          	addi	a1,s0,-88
     50a:	855a                	mv	a0,s6
     50c:	22d000ef          	jal	f38 <fstat>
     510:	e921                	bnez	a0,560 <go+0x4ec>
        printf("grind: fstat failed\n");
        exit(1);
      }
      if (st.size != 1) {
     512:	fb843583          	ld	a1,-72(s0)
     516:	4785                	li	a5,1
     518:	04f59d63          	bne	a1,a5,572 <go+0x4fe>
        printf("grind: fstat reports wrong size %d\n", (int)st.size);
        exit(1);
      }
      if (st.ino > 200) {
     51c:	fac42583          	lw	a1,-84(s0)
     520:	0c800793          	li	a5,200
     524:	06b7e163          	bltu	a5,a1,586 <go+0x512>
        printf("grind: fstat reports crazy i-number %d\n", st.ino);
        exit(1);
      }
      close(fd1);
     528:	855a                	mv	a0,s6
     52a:	1df000ef          	jal	f08 <close>
      unlink("c");
     52e:	00001517          	auipc	a0,0x1
     532:	18250513          	addi	a0,a0,386 # 16b0 <malloc+0x2bc>
     536:	1fb000ef          	jal	f30 <unlink>
     53a:	b6f1                	j	106 <go+0x92>
        printf("grind: create c failed\n");
     53c:	00001517          	auipc	a0,0x1
     540:	17c50513          	addi	a0,a0,380 # 16b8 <malloc+0x2c4>
     544:	5fd000ef          	jal	1340 <printf>
        exit(1);
     548:	4505                	li	a0,1
     54a:	197000ef          	jal	ee0 <exit>
        printf("grind: write c failed\n");
     54e:	00001517          	auipc	a0,0x1
     552:	18250513          	addi	a0,a0,386 # 16d0 <malloc+0x2dc>
     556:	5eb000ef          	jal	1340 <printf>
        exit(1);
     55a:	4505                	li	a0,1
     55c:	185000ef          	jal	ee0 <exit>
        printf("grind: fstat failed\n");
     560:	00001517          	auipc	a0,0x1
     564:	18850513          	addi	a0,a0,392 # 16e8 <malloc+0x2f4>
     568:	5d9000ef          	jal	1340 <printf>
        exit(1);
     56c:	4505                	li	a0,1
     56e:	173000ef          	jal	ee0 <exit>
        printf("grind: fstat reports wrong size %d\n", (int)st.size);
     572:	2581                	sext.w	a1,a1
     574:	00001517          	auipc	a0,0x1
     578:	18c50513          	addi	a0,a0,396 # 1700 <malloc+0x30c>
     57c:	5c5000ef          	jal	1340 <printf>
        exit(1);
     580:	4505                	li	a0,1
     582:	15f000ef          	jal	ee0 <exit>
        printf("grind: fstat reports crazy i-number %d\n", st.ino);
     586:	00001517          	auipc	a0,0x1
     58a:	1a250513          	addi	a0,a0,418 # 1728 <malloc+0x334>
     58e:	5b3000ef          	jal	1340 <printf>
        exit(1);
     592:	4505                	li	a0,1
     594:	14d000ef          	jal	ee0 <exit>
    } else if (what == 22) {
      // echo hi | cat
      int aa[2], bb[2];
      if (pipe(aa) < 0) {
     598:	f9840513          	addi	a0,s0,-104
     59c:	155000ef          	jal	ef0 <pipe>
     5a0:	0c054263          	bltz	a0,664 <go+0x5f0>
        fprintf(2, "grind: pipe failed\n");
        exit(1);
      }
      if (pipe(bb) < 0) {
     5a4:	fa040513          	addi	a0,s0,-96
     5a8:	149000ef          	jal	ef0 <pipe>
     5ac:	0c054663          	bltz	a0,678 <go+0x604>
        fprintf(2, "grind: pipe failed\n");
        exit(1);
      }
      int pid1 = fork();
     5b0:	129000ef          	jal	ed8 <fork>
      if (pid1 == 0) {
     5b4:	0c050c63          	beqz	a0,68c <go+0x618>
        close(aa[1]);
        char *args[3] = {"echo", "hi", 0};
        exec("grindir/../echo", args);
        fprintf(2, "grind: echo: not found\n");
        exit(2);
      } else if (pid1 < 0) {
     5b8:	14054e63          	bltz	a0,714 <go+0x6a0>
        fprintf(2, "grind: fork failed\n");
        exit(3);
      }
      int pid2 = fork();
     5bc:	11d000ef          	jal	ed8 <fork>
      if (pid2 == 0) {
     5c0:	16050463          	beqz	a0,728 <go+0x6b4>
        close(bb[1]);
        char *args[2] = {"cat", 0};
        exec("/cat", args);
        fprintf(2, "grind: cat: not found\n");
        exit(6);
      } else if (pid2 < 0) {
     5c4:	20054263          	bltz	a0,7c8 <go+0x754>
        fprintf(2, "grind: fork failed\n");
        exit(7);
      }
      close(aa[0]);
     5c8:	f9842503          	lw	a0,-104(s0)
     5cc:	13d000ef          	jal	f08 <close>
      close(aa[1]);
     5d0:	f9c42503          	lw	a0,-100(s0)
     5d4:	135000ef          	jal	f08 <close>
      close(bb[1]);
     5d8:	fa442503          	lw	a0,-92(s0)
     5dc:	12d000ef          	jal	f08 <close>
      char buf[4] = {0, 0, 0, 0};
     5e0:	f8042823          	sw	zero,-112(s0)
      read(bb[0], buf + 0, 1);
     5e4:	4605                	li	a2,1
     5e6:	f9040593          	addi	a1,s0,-112
     5ea:	fa042503          	lw	a0,-96(s0)
     5ee:	10b000ef          	jal	ef8 <read>
      read(bb[0], buf + 1, 1);
     5f2:	4605                	li	a2,1
     5f4:	f9140593          	addi	a1,s0,-111
     5f8:	fa042503          	lw	a0,-96(s0)
     5fc:	0fd000ef          	jal	ef8 <read>
      read(bb[0], buf + 2, 1);
     600:	4605                	li	a2,1
     602:	f9240593          	addi	a1,s0,-110
     606:	fa042503          	lw	a0,-96(s0)
     60a:	0ef000ef          	jal	ef8 <read>
      close(bb[0]);
     60e:	fa042503          	lw	a0,-96(s0)
     612:	0f7000ef          	jal	f08 <close>
      int st1, st2;
      wait(&st1);
     616:	f9440513          	addi	a0,s0,-108
     61a:	0cf000ef          	jal	ee8 <wait>
      wait(&st2);
     61e:	fa840513          	addi	a0,s0,-88
     622:	0c7000ef          	jal	ee8 <wait>
      if (st1 != 0 || st2 != 0 || strcmp(buf, "hi\n") != 0) {
     626:	f9442783          	lw	a5,-108(s0)
     62a:	fa842703          	lw	a4,-88(s0)
     62e:	8fd9                	or	a5,a5,a4
     630:	eb99                	bnez	a5,646 <go+0x5d2>
     632:	00001597          	auipc	a1,0x1
     636:	19658593          	addi	a1,a1,406 # 17c8 <malloc+0x3d4>
     63a:	f9040513          	addi	a0,s0,-112
     63e:	63a000ef          	jal	c78 <strcmp>
     642:	ac0502e3          	beqz	a0,106 <go+0x92>
        printf("grind: exec pipeline failed %d %d \"%s\"\n", st1, st2, buf);
     646:	f9040693          	addi	a3,s0,-112
     64a:	fa842603          	lw	a2,-88(s0)
     64e:	f9442583          	lw	a1,-108(s0)
     652:	00001517          	auipc	a0,0x1
     656:	17e50513          	addi	a0,a0,382 # 17d0 <malloc+0x3dc>
     65a:	4e7000ef          	jal	1340 <printf>
        exit(1);
     65e:	4505                	li	a0,1
     660:	081000ef          	jal	ee0 <exit>
        fprintf(2, "grind: pipe failed\n");
     664:	00001597          	auipc	a1,0x1
     668:	fe458593          	addi	a1,a1,-28 # 1648 <malloc+0x254>
     66c:	4509                	li	a0,2
     66e:	4a9000ef          	jal	1316 <fprintf>
        exit(1);
     672:	4505                	li	a0,1
     674:	06d000ef          	jal	ee0 <exit>
        fprintf(2, "grind: pipe failed\n");
     678:	00001597          	auipc	a1,0x1
     67c:	fd058593          	addi	a1,a1,-48 # 1648 <malloc+0x254>
     680:	4509                	li	a0,2
     682:	495000ef          	jal	1316 <fprintf>
        exit(1);
     686:	4505                	li	a0,1
     688:	059000ef          	jal	ee0 <exit>
        close(bb[0]);
     68c:	fa042503          	lw	a0,-96(s0)
     690:	079000ef          	jal	f08 <close>
        close(bb[1]);
     694:	fa442503          	lw	a0,-92(s0)
     698:	071000ef          	jal	f08 <close>
        close(aa[0]);
     69c:	f9842503          	lw	a0,-104(s0)
     6a0:	069000ef          	jal	f08 <close>
        close(1);
     6a4:	4505                	li	a0,1
     6a6:	063000ef          	jal	f08 <close>
        if (dup(aa[1]) != 1) {
     6aa:	f9c42503          	lw	a0,-100(s0)
     6ae:	0ab000ef          	jal	f58 <dup>
     6b2:	4785                	li	a5,1
     6b4:	00f50c63          	beq	a0,a5,6cc <go+0x658>
          fprintf(2, "grind: dup failed\n");
     6b8:	00001597          	auipc	a1,0x1
     6bc:	09858593          	addi	a1,a1,152 # 1750 <malloc+0x35c>
     6c0:	4509                	li	a0,2
     6c2:	455000ef          	jal	1316 <fprintf>
          exit(1);
     6c6:	4505                	li	a0,1
     6c8:	019000ef          	jal	ee0 <exit>
        close(aa[1]);
     6cc:	f9c42503          	lw	a0,-100(s0)
     6d0:	039000ef          	jal	f08 <close>
        char *args[3] = {"echo", "hi", 0};
     6d4:	00001797          	auipc	a5,0x1
     6d8:	09478793          	addi	a5,a5,148 # 1768 <malloc+0x374>
     6dc:	faf43423          	sd	a5,-88(s0)
     6e0:	00001797          	auipc	a5,0x1
     6e4:	09078793          	addi	a5,a5,144 # 1770 <malloc+0x37c>
     6e8:	faf43823          	sd	a5,-80(s0)
     6ec:	fa043c23          	sd	zero,-72(s0)
        exec("grindir/../echo", args);
     6f0:	fa840593          	addi	a1,s0,-88
     6f4:	00001517          	auipc	a0,0x1
     6f8:	08450513          	addi	a0,a0,132 # 1778 <malloc+0x384>
     6fc:	01d000ef          	jal	f18 <exec>
        fprintf(2, "grind: echo: not found\n");
     700:	00001597          	auipc	a1,0x1
     704:	08858593          	addi	a1,a1,136 # 1788 <malloc+0x394>
     708:	4509                	li	a0,2
     70a:	40d000ef          	jal	1316 <fprintf>
        exit(2);
     70e:	4509                	li	a0,2
     710:	7d0000ef          	jal	ee0 <exit>
        fprintf(2, "grind: fork failed\n");
     714:	00001597          	auipc	a1,0x1
     718:	eec58593          	addi	a1,a1,-276 # 1600 <malloc+0x20c>
     71c:	4509                	li	a0,2
     71e:	3f9000ef          	jal	1316 <fprintf>
        exit(3);
     722:	450d                	li	a0,3
     724:	7bc000ef          	jal	ee0 <exit>
        close(aa[1]);
     728:	f9c42503          	lw	a0,-100(s0)
     72c:	7dc000ef          	jal	f08 <close>
        close(bb[0]);
     730:	fa042503          	lw	a0,-96(s0)
     734:	7d4000ef          	jal	f08 <close>
        close(0);
     738:	4501                	li	a0,0
     73a:	7ce000ef          	jal	f08 <close>
        if (dup(aa[0]) != 0) {
     73e:	f9842503          	lw	a0,-104(s0)
     742:	017000ef          	jal	f58 <dup>
     746:	c919                	beqz	a0,75c <go+0x6e8>
          fprintf(2, "grind: dup failed\n");
     748:	00001597          	auipc	a1,0x1
     74c:	00858593          	addi	a1,a1,8 # 1750 <malloc+0x35c>
     750:	4509                	li	a0,2
     752:	3c5000ef          	jal	1316 <fprintf>
          exit(4);
     756:	4511                	li	a0,4
     758:	788000ef          	jal	ee0 <exit>
        close(aa[0]);
     75c:	f9842503          	lw	a0,-104(s0)
     760:	7a8000ef          	jal	f08 <close>
        close(1);
     764:	4505                	li	a0,1
     766:	7a2000ef          	jal	f08 <close>
        if (dup(bb[1]) != 1) {
     76a:	fa442503          	lw	a0,-92(s0)
     76e:	7ea000ef          	jal	f58 <dup>
     772:	4785                	li	a5,1
     774:	00f50c63          	beq	a0,a5,78c <go+0x718>
          fprintf(2, "grind: dup failed\n");
     778:	00001597          	auipc	a1,0x1
     77c:	fd858593          	addi	a1,a1,-40 # 1750 <malloc+0x35c>
     780:	4509                	li	a0,2
     782:	395000ef          	jal	1316 <fprintf>
          exit(5);
     786:	4515                	li	a0,5
     788:	758000ef          	jal	ee0 <exit>
        close(bb[1]);
     78c:	fa442503          	lw	a0,-92(s0)
     790:	778000ef          	jal	f08 <close>
        char *args[2] = {"cat", 0};
     794:	00001797          	auipc	a5,0x1
     798:	00c78793          	addi	a5,a5,12 # 17a0 <malloc+0x3ac>
     79c:	faf43423          	sd	a5,-88(s0)
     7a0:	fa043823          	sd	zero,-80(s0)
        exec("/cat", args);
     7a4:	fa840593          	addi	a1,s0,-88
     7a8:	00001517          	auipc	a0,0x1
     7ac:	00050513          	mv	a0,a0
     7b0:	768000ef          	jal	f18 <exec>
        fprintf(2, "grind: cat: not found\n");
     7b4:	00001597          	auipc	a1,0x1
     7b8:	ffc58593          	addi	a1,a1,-4 # 17b0 <malloc+0x3bc>
     7bc:	4509                	li	a0,2
     7be:	359000ef          	jal	1316 <fprintf>
        exit(6);
     7c2:	4519                	li	a0,6
     7c4:	71c000ef          	jal	ee0 <exit>
        fprintf(2, "grind: fork failed\n");
     7c8:	00001597          	auipc	a1,0x1
     7cc:	e3858593          	addi	a1,a1,-456 # 1600 <malloc+0x20c>
     7d0:	4509                	li	a0,2
     7d2:	345000ef          	jal	1316 <fprintf>
        exit(7);
     7d6:	451d                	li	a0,7
     7d8:	708000ef          	jal	ee0 <exit>

00000000000007dc <iter>:
  }
}

void
iter()
{
     7dc:	7179                	addi	sp,sp,-48
     7de:	f406                	sd	ra,40(sp)
     7e0:	f022                	sd	s0,32(sp)
     7e2:	1800                	addi	s0,sp,48
  unlink("a");
     7e4:	00001517          	auipc	a0,0x1
     7e8:	e3450513          	addi	a0,a0,-460 # 1618 <malloc+0x224>
     7ec:	744000ef          	jal	f30 <unlink>
  unlink("b");
     7f0:	00001517          	auipc	a0,0x1
     7f4:	dd850513          	addi	a0,a0,-552 # 15c8 <malloc+0x1d4>
     7f8:	738000ef          	jal	f30 <unlink>

  int pid1 = fork();
     7fc:	6dc000ef          	jal	ed8 <fork>
  if (pid1 < 0) {
     800:	02054163          	bltz	a0,822 <iter+0x46>
     804:	ec26                	sd	s1,24(sp)
     806:	84aa                	mv	s1,a0
    printf("grind: fork failed\n");
    exit(1);
  }
  if (pid1 == 0) {
     808:	e905                	bnez	a0,838 <iter+0x5c>
     80a:	e84a                	sd	s2,16(sp)
    rand_next ^= 31;
     80c:	00001717          	auipc	a4,0x1
     810:	7f470713          	addi	a4,a4,2036 # 2000 <rand_next>
     814:	631c                	ld	a5,0(a4)
     816:	01f7c793          	xori	a5,a5,31
     81a:	e31c                	sd	a5,0(a4)
    go(0);
     81c:	4501                	li	a0,0
     81e:	857ff0ef          	jal	74 <go>
     822:	ec26                	sd	s1,24(sp)
     824:	e84a                	sd	s2,16(sp)
    printf("grind: fork failed\n");
     826:	00001517          	auipc	a0,0x1
     82a:	dda50513          	addi	a0,a0,-550 # 1600 <malloc+0x20c>
     82e:	313000ef          	jal	1340 <printf>
    exit(1);
     832:	4505                	li	a0,1
     834:	6ac000ef          	jal	ee0 <exit>
     838:	e84a                	sd	s2,16(sp)
    exit(0);
  }

  int pid2 = fork();
     83a:	69e000ef          	jal	ed8 <fork>
     83e:	892a                	mv	s2,a0
  if (pid2 < 0) {
     840:	02054063          	bltz	a0,860 <iter+0x84>
    printf("grind: fork failed\n");
    exit(1);
  }
  if (pid2 == 0) {
     844:	e51d                	bnez	a0,872 <iter+0x96>
    rand_next ^= 7177;
     846:	00001697          	auipc	a3,0x1
     84a:	7ba68693          	addi	a3,a3,1978 # 2000 <rand_next>
     84e:	629c                	ld	a5,0(a3)
     850:	6709                	lui	a4,0x2
     852:	c0970713          	addi	a4,a4,-1015 # 1c09 <digits+0x3a9>
     856:	8fb9                	xor	a5,a5,a4
     858:	e29c                	sd	a5,0(a3)
    go(1);
     85a:	4505                	li	a0,1
     85c:	819ff0ef          	jal	74 <go>
    printf("grind: fork failed\n");
     860:	00001517          	auipc	a0,0x1
     864:	da050513          	addi	a0,a0,-608 # 1600 <malloc+0x20c>
     868:	2d9000ef          	jal	1340 <printf>
    exit(1);
     86c:	4505                	li	a0,1
     86e:	672000ef          	jal	ee0 <exit>
    exit(0);
  }

  int st1 = -1;
     872:	57fd                	li	a5,-1
     874:	fcf42e23          	sw	a5,-36(s0)
  wait(&st1);
     878:	fdc40513          	addi	a0,s0,-36
     87c:	66c000ef          	jal	ee8 <wait>
  if (st1 != 0) {
     880:	fdc42783          	lw	a5,-36(s0)
     884:	eb99                	bnez	a5,89a <iter+0xbe>
    kill(pid1);
    kill(pid2);
  }
  int st2 = -1;
     886:	57fd                	li	a5,-1
     888:	fcf42c23          	sw	a5,-40(s0)
  wait(&st2);
     88c:	fd840513          	addi	a0,s0,-40
     890:	658000ef          	jal	ee8 <wait>

  exit(0);
     894:	4501                	li	a0,0
     896:	64a000ef          	jal	ee0 <exit>
    kill(pid1);
     89a:	8526                	mv	a0,s1
     89c:	674000ef          	jal	f10 <kill>
    kill(pid2);
     8a0:	854a                	mv	a0,s2
     8a2:	66e000ef          	jal	f10 <kill>
     8a6:	b7c5                	j	886 <iter+0xaa>

00000000000008a8 <main>:
}

int
main()
{
     8a8:	1101                	addi	sp,sp,-32
     8aa:	ec06                	sd	ra,24(sp)
     8ac:	e822                	sd	s0,16(sp)
     8ae:	e426                	sd	s1,8(sp)
     8b0:	1000                	addi	s0,sp,32
    }
    if (pid > 0) {
      wait(0);
    }
    pause(20);
    rand_next += 1;
     8b2:	00001497          	auipc	s1,0x1
     8b6:	74e48493          	addi	s1,s1,1870 # 2000 <rand_next>
     8ba:	a809                	j	8cc <main+0x24>
      iter();
     8bc:	f21ff0ef          	jal	7dc <iter>
    pause(20);
     8c0:	4551                	li	a0,20
     8c2:	6ae000ef          	jal	f70 <pause>
    rand_next += 1;
     8c6:	609c                	ld	a5,0(s1)
     8c8:	0785                	addi	a5,a5,1
     8ca:	e09c                	sd	a5,0(s1)
    int pid = fork();
     8cc:	60c000ef          	jal	ed8 <fork>
    if (pid == 0) {
     8d0:	d575                	beqz	a0,8bc <main+0x14>
    if (pid > 0) {
     8d2:	fea057e3          	blez	a0,8c0 <main+0x18>
      wait(0);
     8d6:	4501                	li	a0,0
     8d8:	610000ef          	jal	ee8 <wait>
     8dc:	b7d5                	j	8c0 <main+0x18>

00000000000008de <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
     8de:	1141                	addi	sp,sp,-16
     8e0:	e422                	sd	s0,8(sp)
     8e2:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
     8e4:	00004797          	auipc	a5,0x4
     8e8:	ba07a623          	sw	zero,-1108(a5) # 4490 <threads+0x2088>
     8ec:	00006797          	auipc	a5,0x6
     8f0:	c207a623          	sw	zero,-980(a5) # 6518 <threads+0x4110>
     8f4:	00008797          	auipc	a5,0x8
     8f8:	ca07a623          	sw	zero,-852(a5) # 85a0 <threads+0x6198>
     8fc:	0000a797          	auipc	a5,0xa
     900:	d207a623          	sw	zero,-724(a5) # a628 <threads+0x8220>
     904:	0000c797          	auipc	a5,0xc
     908:	da07a623          	sw	zero,-596(a5) # c6b0 <threads+0xa2a8>
     90c:	0000e797          	auipc	a5,0xe
     910:	e207a623          	sw	zero,-468(a5) # e738 <threads+0xc330>
     914:	00010797          	auipc	a5,0x10
     918:	ea07a623          	sw	zero,-340(a5) # 107c0 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
     91c:	4785                	li	a5,1
     91e:	00002717          	auipc	a4,0x2
     922:	aef72523          	sw	a5,-1302(a4) # 2408 <threads>
  current_tid = 0;
     926:	00001797          	auipc	a5,0x1
     92a:	6e07a523          	sw	zero,1770(a5) # 2010 <current_tid>
}
     92e:	6422                	ld	s0,8(sp)
     930:	0141                	addi	sp,sp,16
     932:	8082                	ret

0000000000000934 <thread_self>:

int
thread_self(void)
{
     934:	1141                	addi	sp,sp,-16
     936:	e422                	sd	s0,8(sp)
     938:	0800                	addi	s0,sp,16
  return current_tid;
}
     93a:	00001517          	auipc	a0,0x1
     93e:	6d652503          	lw	a0,1750(a0) # 2010 <current_tid>
     942:	6422                	ld	s0,8(sp)
     944:	0141                	addi	sp,sp,16
     946:	8082                	ret

0000000000000948 <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
     948:	7139                	addi	sp,sp,-64
     94a:	fc06                	sd	ra,56(sp)
     94c:	f822                	sd	s0,48(sp)
     94e:	f426                	sd	s1,40(sp)
     950:	f04a                	sd	s2,32(sp)
     952:	ec4e                	sd	s3,24(sp)
     954:	e852                	sd	s4,16(sp)
     956:	e456                	sd	s5,8(sp)
     958:	e05a                	sd	s6,0(sp)
     95a:	0080                	addi	s0,sp,64
     95c:	8aaa                	mv	s5,a0
     95e:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
     960:	00004797          	auipc	a5,0x4
     964:	b3078793          	addi	a5,a5,-1232 # 4490 <threads+0x2088>
     968:	4485                	li	s1,1
     96a:	6689                	lui	a3,0x2
     96c:	08868693          	addi	a3,a3,136 # 2088 <buf.0+0x68>
     970:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
     972:	4398                	lw	a4,0(a5)
     974:	c719                	beqz	a4,982 <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
     976:	2485                	addiw	s1,s1,1
     978:	97b6                	add	a5,a5,a3
     97a:	fec49ce3          	bne	s1,a2,972 <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
     97e:	54fd                	li	s1,-1
     980:	a0b9                	j	9ce <thread_create+0x86>
  if (tid < 0) {
     982:	0604c163          	bltz	s1,9e4 <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
     986:	6989                	lui	s3,0x2
     988:	08898993          	addi	s3,s3,136 # 2088 <buf.0+0x68>
     98c:	03348933          	mul	s2,s1,s3
     990:	00890513          	addi	a0,s2,8
     994:	00002a17          	auipc	s4,0x2
     998:	a74a0a13          	addi	s4,s4,-1420 # 2408 <threads>
     99c:	07000613          	li	a2,112
     9a0:	4581                	li	a1,0
     9a2:	9552                	add	a0,a0,s4
     9a4:	32a000ef          	jal	cce <memset>
  t->fn = fn;
     9a8:	012a07b3          	add	a5,s4,s2
     9ac:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
     9b0:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
     9b4:	994e                	add	s2,s2,s3
     9b6:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
     9b8:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
     9bc:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
     9c0:	00000717          	auipc	a4,0x0
     9c4:	12070713          	addi	a4,a4,288 # ae0 <thread_entry>
     9c8:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
     9ca:	4709                	li	a4,2
     9cc:	c398                	sw	a4,0(a5)

  return tid;
}
     9ce:	8526                	mv	a0,s1
     9d0:	70e2                	ld	ra,56(sp)
     9d2:	7442                	ld	s0,48(sp)
     9d4:	74a2                	ld	s1,40(sp)
     9d6:	7902                	ld	s2,32(sp)
     9d8:	69e2                	ld	s3,24(sp)
     9da:	6a42                	ld	s4,16(sp)
     9dc:	6aa2                	ld	s5,8(sp)
     9de:	6b02                	ld	s6,0(sp)
     9e0:	6121                	addi	sp,sp,64
     9e2:	8082                	ret
    return -1;
     9e4:	54fd                	li	s1,-1
     9e6:	b7e5                	j	9ce <thread_create+0x86>

00000000000009e8 <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
     9e8:	00001817          	auipc	a6,0x1
     9ec:	62882803          	lw	a6,1576(a6) # 2010 <current_tid>
     9f0:	0018071b          	addiw	a4,a6,1
     9f4:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
     9f8:	00002897          	auipc	a7,0x2
     9fc:	a1088893          	addi	a7,a7,-1520 # 2408 <threads>
     a00:	6609                	lui	a2,0x2
     a02:	08860613          	addi	a2,a2,136 # 2088 <buf.0+0x68>
     a06:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
     a08:	41f7569b          	sraiw	a3,a4,0x1f
     a0c:	01d6d69b          	srliw	a3,a3,0x1d
     a10:	00e687bb          	addw	a5,a3,a4
     a14:	8b9d                	andi	a5,a5,7
     a16:	9f95                	subw	a5,a5,a3
     a18:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
     a1c:	02c586b3          	mul	a3,a1,a2
     a20:	96c6                	add	a3,a3,a7
     a22:	4294                	lw	a3,0(a3)
     a24:	00a68663          	beq	a3,a0,a30 <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
     a28:	2705                	addiw	a4,a4,1
     a2a:	fc671fe3          	bne	a4,t1,a08 <thread_yield+0x20>
     a2e:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
     a30:	0605ce63          	bltz	a1,aac <thread_yield+0xc4>
{
     a34:	1141                	addi	sp,sp,-16
     a36:	e406                	sd	ra,8(sp)
     a38:	e022                	sd	s0,0(sp)
     a3a:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
     a3c:	6709                	lui	a4,0x2
     a3e:	08870713          	addi	a4,a4,136 # 2088 <buf.0+0x68>
     a42:	02e80733          	mul	a4,a6,a4
     a46:	00002697          	auipc	a3,0x2
     a4a:	9c268693          	addi	a3,a3,-1598 # 2408 <threads>
     a4e:	9736                	add	a4,a4,a3
     a50:	4314                	lw	a3,0(a4)
     a52:	4705                	li	a4,1
     a54:	02e68f63          	beq	a3,a4,a92 <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
     a58:	00002517          	auipc	a0,0x2
     a5c:	9b050513          	addi	a0,a0,-1616 # 2408 <threads>
     a60:	6709                	lui	a4,0x2
     a62:	08870713          	addi	a4,a4,136 # 2088 <buf.0+0x68>
     a66:	02e585b3          	mul	a1,a1,a4
     a6a:	00b506b3          	add	a3,a0,a1
     a6e:	4605                	li	a2,1
     a70:	c290                	sw	a2,0(a3)
  current_tid = next;
     a72:	00001697          	auipc	a3,0x1
     a76:	58f6af23          	sw	a5,1438(a3) # 2010 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
     a7a:	05a1                	addi	a1,a1,8
     a7c:	02e80833          	mul	a6,a6,a4
     a80:	0821                	addi	a6,a6,8
     a82:	95aa                	add	a1,a1,a0
     a84:	9542                	add	a0,a0,a6
     a86:	15c000ef          	jal	be2 <thread_switch>
}
     a8a:	60a2                	ld	ra,8(sp)
     a8c:	6402                	ld	s0,0(sp)
     a8e:	0141                	addi	sp,sp,16
     a90:	8082                	ret
    threads[prev].state = T_RUNNABLE;
     a92:	6709                	lui	a4,0x2
     a94:	08870713          	addi	a4,a4,136 # 2088 <buf.0+0x68>
     a98:	02e80733          	mul	a4,a6,a4
     a9c:	00002697          	auipc	a3,0x2
     aa0:	96c68693          	addi	a3,a3,-1684 # 2408 <threads>
     aa4:	9736                	add	a4,a4,a3
     aa6:	4689                	li	a3,2
     aa8:	c314                	sw	a3,0(a4)
     aaa:	b77d                	j	a58 <thread_yield+0x70>
     aac:	8082                	ret

0000000000000aae <thread_exit>:

void
thread_exit(void)
{
     aae:	1141                	addi	sp,sp,-16
     ab0:	e406                	sd	ra,8(sp)
     ab2:	e022                	sd	s0,0(sp)
     ab4:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
     ab6:	00001717          	auipc	a4,0x1
     aba:	55a72703          	lw	a4,1370(a4) # 2010 <current_tid>
     abe:	6789                	lui	a5,0x2
     ac0:	08878793          	addi	a5,a5,136 # 2088 <buf.0+0x68>
     ac4:	02f70733          	mul	a4,a4,a5
     ac8:	00002797          	auipc	a5,0x2
     acc:	94078793          	addi	a5,a5,-1728 # 2408 <threads>
     ad0:	97ba                	add	a5,a5,a4
     ad2:	470d                	li	a4,3
     ad4:	c398                	sw	a4,0(a5)
  thread_yield();
     ad6:	f13ff0ef          	jal	9e8 <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
     ada:	4501                	li	a0,0
     adc:	404000ef          	jal	ee0 <exit>

0000000000000ae0 <thread_entry>:
{
     ae0:	1141                	addi	sp,sp,-16
     ae2:	e406                	sd	ra,8(sp)
     ae4:	e022                	sd	s0,0(sp)
     ae6:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
     ae8:	00001717          	auipc	a4,0x1
     aec:	52872703          	lw	a4,1320(a4) # 2010 <current_tid>
  t->fn(t->arg);
     af0:	6789                	lui	a5,0x2
     af2:	08878793          	addi	a5,a5,136 # 2088 <buf.0+0x68>
     af6:	02f70733          	mul	a4,a4,a5
     afa:	00002797          	auipc	a5,0x2
     afe:	90e78793          	addi	a5,a5,-1778 # 2408 <threads>
     b02:	97ba                	add	a5,a5,a4
     b04:	7fb8                	ld	a4,120(a5)
     b06:	63c8                	ld	a0,128(a5)
     b08:	9702                	jalr	a4
  thread_exit();
     b0a:	fa5ff0ef          	jal	aae <thread_exit>

0000000000000b0e <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
     b0e:	479d                	li	a5,7
     b10:	08a7e363          	bltu	a5,a0,b96 <thread_join+0x88>
{
     b14:	7179                	addi	sp,sp,-48
     b16:	f406                	sd	ra,40(sp)
     b18:	f022                	sd	s0,32(sp)
     b1a:	e44e                	sd	s3,8(sp)
     b1c:	1800                	addi	s0,sp,48
     b1e:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
     b20:	00001797          	auipc	a5,0x1
     b24:	4f07a783          	lw	a5,1264(a5) # 2010 <current_tid>
     b28:	06a78963          	beq	a5,a0,b9a <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
     b2c:	6789                	lui	a5,0x2
     b2e:	08878793          	addi	a5,a5,136 # 2088 <buf.0+0x68>
     b32:	02f507b3          	mul	a5,a0,a5
     b36:	00002717          	auipc	a4,0x2
     b3a:	8d270713          	addi	a4,a4,-1838 # 2408 <threads>
     b3e:	97ba                	add	a5,a5,a4
     b40:	439c                	lw	a5,0(a5)
     b42:	cfb1                	beqz	a5,b9e <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
     b44:	470d                	li	a4,3
     b46:	02e78663          	beq	a5,a4,b72 <thread_join+0x64>
     b4a:	ec26                	sd	s1,24(sp)
     b4c:	e84a                	sd	s2,16(sp)
     b4e:	6789                	lui	a5,0x2
     b50:	08878793          	addi	a5,a5,136 # 2088 <buf.0+0x68>
     b54:	02f507b3          	mul	a5,a0,a5
     b58:	00002497          	auipc	s1,0x2
     b5c:	8b048493          	addi	s1,s1,-1872 # 2408 <threads>
     b60:	94be                	add	s1,s1,a5
     b62:	490d                	li	s2,3
    thread_yield();
     b64:	e85ff0ef          	jal	9e8 <thread_yield>
  while (threads[tid].state != T_EXITED) {
     b68:	409c                	lw	a5,0(s1)
     b6a:	ff279de3          	bne	a5,s2,b64 <thread_join+0x56>
     b6e:	64e2                	ld	s1,24(sp)
     b70:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
     b72:	6789                	lui	a5,0x2
     b74:	08878793          	addi	a5,a5,136 # 2088 <buf.0+0x68>
     b78:	02f989b3          	mul	s3,s3,a5
     b7c:	00002797          	auipc	a5,0x2
     b80:	88c78793          	addi	a5,a5,-1908 # 2408 <threads>
     b84:	97ce                	add	a5,a5,s3
     b86:	0007a023          	sw	zero,0(a5)
  return 0;
     b8a:	4501                	li	a0,0
}
     b8c:	70a2                	ld	ra,40(sp)
     b8e:	7402                	ld	s0,32(sp)
     b90:	69a2                	ld	s3,8(sp)
     b92:	6145                	addi	sp,sp,48
     b94:	8082                	ret
    return -1;
     b96:	557d                	li	a0,-1
}
     b98:	8082                	ret
    return -1;
     b9a:	557d                	li	a0,-1
     b9c:	bfc5                	j	b8c <thread_join+0x7e>
    return -1;
     b9e:	557d                	li	a0,-1
     ba0:	b7f5                	j	b8c <thread_join+0x7e>

0000000000000ba2 <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
     ba2:	1101                	addi	sp,sp,-32
     ba4:	ec06                	sd	ra,24(sp)
     ba6:	e822                	sd	s0,16(sp)
     ba8:	e426                	sd	s1,8(sp)
     baa:	e04a                	sd	s2,0(sp)
     bac:	1000                	addi	s0,sp,32
     bae:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
     bb0:	4905                	li	s2,1
     bb2:	a019                	j	bb8 <mutex_lock+0x16>
    thread_yield();
     bb4:	e35ff0ef          	jal	9e8 <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
     bb8:	87ca                	mv	a5,s2
     bba:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
     bbe:	2781                	sext.w	a5,a5
     bc0:	fbf5                	bnez	a5,bb4 <mutex_lock+0x12>
  }
}
     bc2:	60e2                	ld	ra,24(sp)
     bc4:	6442                	ld	s0,16(sp)
     bc6:	64a2                	ld	s1,8(sp)
     bc8:	6902                	ld	s2,0(sp)
     bca:	6105                	addi	sp,sp,32
     bcc:	8082                	ret

0000000000000bce <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
     bce:	1141                	addi	sp,sp,-16
     bd0:	e422                	sd	s0,8(sp)
     bd2:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
     bd4:	0310000f          	fence	rw,w
     bd8:	00052023          	sw	zero,0(a0)
}
     bdc:	6422                	ld	s0,8(sp)
     bde:	0141                	addi	sp,sp,16
     be0:	8082                	ret

0000000000000be2 <thread_switch>:
     be2:	00153023          	sd	ra,0(a0)
     be6:	00253423          	sd	sp,8(a0)
     bea:	e900                	sd	s0,16(a0)
     bec:	ed04                	sd	s1,24(a0)
     bee:	03253023          	sd	s2,32(a0)
     bf2:	03353423          	sd	s3,40(a0)
     bf6:	03453823          	sd	s4,48(a0)
     bfa:	03553c23          	sd	s5,56(a0)
     bfe:	05653023          	sd	s6,64(a0)
     c02:	05753423          	sd	s7,72(a0)
     c06:	05853823          	sd	s8,80(a0)
     c0a:	05953c23          	sd	s9,88(a0)
     c0e:	07a53023          	sd	s10,96(a0)
     c12:	07b53423          	sd	s11,104(a0)
     c16:	0005b083          	ld	ra,0(a1)
     c1a:	0085b103          	ld	sp,8(a1)
     c1e:	6980                	ld	s0,16(a1)
     c20:	6d84                	ld	s1,24(a1)
     c22:	0205b903          	ld	s2,32(a1)
     c26:	0285b983          	ld	s3,40(a1)
     c2a:	0305ba03          	ld	s4,48(a1)
     c2e:	0385ba83          	ld	s5,56(a1)
     c32:	0405bb03          	ld	s6,64(a1)
     c36:	0485bb83          	ld	s7,72(a1)
     c3a:	0505bc03          	ld	s8,80(a1)
     c3e:	0585bc83          	ld	s9,88(a1)
     c42:	0605bd03          	ld	s10,96(a1)
     c46:	0685bd83          	ld	s11,104(a1)
     c4a:	8082                	ret

0000000000000c4c <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
     c4c:	1141                	addi	sp,sp,-16
     c4e:	e406                	sd	ra,8(sp)
     c50:	e022                	sd	s0,0(sp)
     c52:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
     c54:	c55ff0ef          	jal	8a8 <main>
  exit(r);
     c58:	288000ef          	jal	ee0 <exit>

0000000000000c5c <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
     c5c:	1141                	addi	sp,sp,-16
     c5e:	e422                	sd	s0,8(sp)
     c60:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
     c62:	87aa                	mv	a5,a0
     c64:	0585                	addi	a1,a1,1
     c66:	0785                	addi	a5,a5,1
     c68:	fff5c703          	lbu	a4,-1(a1)
     c6c:	fee78fa3          	sb	a4,-1(a5)
     c70:	fb75                	bnez	a4,c64 <strcpy+0x8>
    ;
  return os;
}
     c72:	6422                	ld	s0,8(sp)
     c74:	0141                	addi	sp,sp,16
     c76:	8082                	ret

0000000000000c78 <strcmp>:

int
strcmp(const char *p, const char *q)
{
     c78:	1141                	addi	sp,sp,-16
     c7a:	e422                	sd	s0,8(sp)
     c7c:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
     c7e:	00054783          	lbu	a5,0(a0)
     c82:	cb91                	beqz	a5,c96 <strcmp+0x1e>
     c84:	0005c703          	lbu	a4,0(a1)
     c88:	00f71763          	bne	a4,a5,c96 <strcmp+0x1e>
    p++, q++;
     c8c:	0505                	addi	a0,a0,1
     c8e:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
     c90:	00054783          	lbu	a5,0(a0)
     c94:	fbe5                	bnez	a5,c84 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
     c96:	0005c503          	lbu	a0,0(a1)
}
     c9a:	40a7853b          	subw	a0,a5,a0
     c9e:	6422                	ld	s0,8(sp)
     ca0:	0141                	addi	sp,sp,16
     ca2:	8082                	ret

0000000000000ca4 <strlen>:

uint
strlen(const char *s)
{
     ca4:	1141                	addi	sp,sp,-16
     ca6:	e422                	sd	s0,8(sp)
     ca8:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
     caa:	00054783          	lbu	a5,0(a0)
     cae:	cf91                	beqz	a5,cca <strlen+0x26>
     cb0:	0505                	addi	a0,a0,1
     cb2:	87aa                	mv	a5,a0
     cb4:	86be                	mv	a3,a5
     cb6:	0785                	addi	a5,a5,1
     cb8:	fff7c703          	lbu	a4,-1(a5)
     cbc:	ff65                	bnez	a4,cb4 <strlen+0x10>
     cbe:	40a6853b          	subw	a0,a3,a0
     cc2:	2505                	addiw	a0,a0,1
    ;
  return n;
}
     cc4:	6422                	ld	s0,8(sp)
     cc6:	0141                	addi	sp,sp,16
     cc8:	8082                	ret
  for (n = 0; s[n]; n++)
     cca:	4501                	li	a0,0
     ccc:	bfe5                	j	cc4 <strlen+0x20>

0000000000000cce <memset>:

void *
memset(void *dst, int c, uint n)
{
     cce:	1141                	addi	sp,sp,-16
     cd0:	e422                	sd	s0,8(sp)
     cd2:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
     cd4:	ca19                	beqz	a2,cea <memset+0x1c>
     cd6:	87aa                	mv	a5,a0
     cd8:	1602                	slli	a2,a2,0x20
     cda:	9201                	srli	a2,a2,0x20
     cdc:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
     ce0:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
     ce4:	0785                	addi	a5,a5,1
     ce6:	fee79de3          	bne	a5,a4,ce0 <memset+0x12>
  }
  return dst;
}
     cea:	6422                	ld	s0,8(sp)
     cec:	0141                	addi	sp,sp,16
     cee:	8082                	ret

0000000000000cf0 <strchr>:

char *
strchr(const char *s, char c)
{
     cf0:	1141                	addi	sp,sp,-16
     cf2:	e422                	sd	s0,8(sp)
     cf4:	0800                	addi	s0,sp,16
  for (; *s; s++)
     cf6:	00054783          	lbu	a5,0(a0)
     cfa:	cb99                	beqz	a5,d10 <strchr+0x20>
    if (*s == c)
     cfc:	00f58763          	beq	a1,a5,d0a <strchr+0x1a>
  for (; *s; s++)
     d00:	0505                	addi	a0,a0,1
     d02:	00054783          	lbu	a5,0(a0)
     d06:	fbfd                	bnez	a5,cfc <strchr+0xc>
      return (char *)s;
  return 0;
     d08:	4501                	li	a0,0
}
     d0a:	6422                	ld	s0,8(sp)
     d0c:	0141                	addi	sp,sp,16
     d0e:	8082                	ret
  return 0;
     d10:	4501                	li	a0,0
     d12:	bfe5                	j	d0a <strchr+0x1a>

0000000000000d14 <gets>:

char *
gets(char *buf, int max)
{
     d14:	711d                	addi	sp,sp,-96
     d16:	ec86                	sd	ra,88(sp)
     d18:	e8a2                	sd	s0,80(sp)
     d1a:	e4a6                	sd	s1,72(sp)
     d1c:	e0ca                	sd	s2,64(sp)
     d1e:	fc4e                	sd	s3,56(sp)
     d20:	f852                	sd	s4,48(sp)
     d22:	f456                	sd	s5,40(sp)
     d24:	f05a                	sd	s6,32(sp)
     d26:	ec5e                	sd	s7,24(sp)
     d28:	1080                	addi	s0,sp,96
     d2a:	8baa                	mv	s7,a0
     d2c:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
     d2e:	892a                	mv	s2,a0
     d30:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
     d32:	4aa9                	li	s5,10
     d34:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
     d36:	89a6                	mv	s3,s1
     d38:	2485                	addiw	s1,s1,1
     d3a:	0344d663          	bge	s1,s4,d66 <gets+0x52>
    cc = read(0, &c, 1);
     d3e:	4605                	li	a2,1
     d40:	faf40593          	addi	a1,s0,-81
     d44:	4501                	li	a0,0
     d46:	1b2000ef          	jal	ef8 <read>
    if (cc < 1)
     d4a:	00a05e63          	blez	a0,d66 <gets+0x52>
    buf[i++] = c;
     d4e:	faf44783          	lbu	a5,-81(s0)
     d52:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
     d56:	01578763          	beq	a5,s5,d64 <gets+0x50>
     d5a:	0905                	addi	s2,s2,1
     d5c:	fd679de3          	bne	a5,s6,d36 <gets+0x22>
    buf[i++] = c;
     d60:	89a6                	mv	s3,s1
     d62:	a011                	j	d66 <gets+0x52>
     d64:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
     d66:	99de                	add	s3,s3,s7
     d68:	00098023          	sb	zero,0(s3)
  return buf;
}
     d6c:	855e                	mv	a0,s7
     d6e:	60e6                	ld	ra,88(sp)
     d70:	6446                	ld	s0,80(sp)
     d72:	64a6                	ld	s1,72(sp)
     d74:	6906                	ld	s2,64(sp)
     d76:	79e2                	ld	s3,56(sp)
     d78:	7a42                	ld	s4,48(sp)
     d7a:	7aa2                	ld	s5,40(sp)
     d7c:	7b02                	ld	s6,32(sp)
     d7e:	6be2                	ld	s7,24(sp)
     d80:	6125                	addi	sp,sp,96
     d82:	8082                	ret

0000000000000d84 <stat>:

int
stat(const char *n, struct stat *st)
{
     d84:	1101                	addi	sp,sp,-32
     d86:	ec06                	sd	ra,24(sp)
     d88:	e822                	sd	s0,16(sp)
     d8a:	e04a                	sd	s2,0(sp)
     d8c:	1000                	addi	s0,sp,32
     d8e:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
     d90:	4581                	li	a1,0
     d92:	18e000ef          	jal	f20 <open>
  if (fd < 0)
     d96:	02054263          	bltz	a0,dba <stat+0x36>
     d9a:	e426                	sd	s1,8(sp)
     d9c:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
     d9e:	85ca                	mv	a1,s2
     da0:	198000ef          	jal	f38 <fstat>
     da4:	892a                	mv	s2,a0
  close(fd);
     da6:	8526                	mv	a0,s1
     da8:	160000ef          	jal	f08 <close>
  return r;
     dac:	64a2                	ld	s1,8(sp)
}
     dae:	854a                	mv	a0,s2
     db0:	60e2                	ld	ra,24(sp)
     db2:	6442                	ld	s0,16(sp)
     db4:	6902                	ld	s2,0(sp)
     db6:	6105                	addi	sp,sp,32
     db8:	8082                	ret
    return -1;
     dba:	597d                	li	s2,-1
     dbc:	bfcd                	j	dae <stat+0x2a>

0000000000000dbe <atoi>:

int
atoi(const char *s)
{
     dbe:	1141                	addi	sp,sp,-16
     dc0:	e422                	sd	s0,8(sp)
     dc2:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
     dc4:	00054683          	lbu	a3,0(a0)
     dc8:	fd06879b          	addiw	a5,a3,-48
     dcc:	0ff7f793          	zext.b	a5,a5
     dd0:	4625                	li	a2,9
     dd2:	02f66863          	bltu	a2,a5,e02 <atoi+0x44>
     dd6:	872a                	mv	a4,a0
  n = 0;
     dd8:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
     dda:	0705                	addi	a4,a4,1
     ddc:	0025179b          	slliw	a5,a0,0x2
     de0:	9fa9                	addw	a5,a5,a0
     de2:	0017979b          	slliw	a5,a5,0x1
     de6:	9fb5                	addw	a5,a5,a3
     de8:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
     dec:	00074683          	lbu	a3,0(a4)
     df0:	fd06879b          	addiw	a5,a3,-48
     df4:	0ff7f793          	zext.b	a5,a5
     df8:	fef671e3          	bgeu	a2,a5,dda <atoi+0x1c>
  return n;
}
     dfc:	6422                	ld	s0,8(sp)
     dfe:	0141                	addi	sp,sp,16
     e00:	8082                	ret
  n = 0;
     e02:	4501                	li	a0,0
     e04:	bfe5                	j	dfc <atoi+0x3e>

0000000000000e06 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
     e06:	1141                	addi	sp,sp,-16
     e08:	e422                	sd	s0,8(sp)
     e0a:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
     e0c:	02b57463          	bgeu	a0,a1,e34 <memmove+0x2e>
    while (n-- > 0)
     e10:	00c05f63          	blez	a2,e2e <memmove+0x28>
     e14:	1602                	slli	a2,a2,0x20
     e16:	9201                	srli	a2,a2,0x20
     e18:	00c507b3          	add	a5,a0,a2
  dst = vdst;
     e1c:	872a                	mv	a4,a0
      *dst++ = *src++;
     e1e:	0585                	addi	a1,a1,1
     e20:	0705                	addi	a4,a4,1
     e22:	fff5c683          	lbu	a3,-1(a1)
     e26:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
     e2a:	fef71ae3          	bne	a4,a5,e1e <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
     e2e:	6422                	ld	s0,8(sp)
     e30:	0141                	addi	sp,sp,16
     e32:	8082                	ret
    dst += n;
     e34:	00c50733          	add	a4,a0,a2
    src += n;
     e38:	95b2                	add	a1,a1,a2
    while (n-- > 0)
     e3a:	fec05ae3          	blez	a2,e2e <memmove+0x28>
     e3e:	fff6079b          	addiw	a5,a2,-1
     e42:	1782                	slli	a5,a5,0x20
     e44:	9381                	srli	a5,a5,0x20
     e46:	fff7c793          	not	a5,a5
     e4a:	97ba                	add	a5,a5,a4
      *--dst = *--src;
     e4c:	15fd                	addi	a1,a1,-1
     e4e:	177d                	addi	a4,a4,-1
     e50:	0005c683          	lbu	a3,0(a1)
     e54:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
     e58:	fee79ae3          	bne	a5,a4,e4c <memmove+0x46>
     e5c:	bfc9                	j	e2e <memmove+0x28>

0000000000000e5e <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
     e5e:	1141                	addi	sp,sp,-16
     e60:	e422                	sd	s0,8(sp)
     e62:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
     e64:	ca05                	beqz	a2,e94 <memcmp+0x36>
     e66:	fff6069b          	addiw	a3,a2,-1
     e6a:	1682                	slli	a3,a3,0x20
     e6c:	9281                	srli	a3,a3,0x20
     e6e:	0685                	addi	a3,a3,1
     e70:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
     e72:	00054783          	lbu	a5,0(a0)
     e76:	0005c703          	lbu	a4,0(a1)
     e7a:	00e79863          	bne	a5,a4,e8a <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
     e7e:	0505                	addi	a0,a0,1
    p2++;
     e80:	0585                	addi	a1,a1,1
  while (n-- > 0) {
     e82:	fed518e3          	bne	a0,a3,e72 <memcmp+0x14>
  }
  return 0;
     e86:	4501                	li	a0,0
     e88:	a019                	j	e8e <memcmp+0x30>
      return *p1 - *p2;
     e8a:	40e7853b          	subw	a0,a5,a4
}
     e8e:	6422                	ld	s0,8(sp)
     e90:	0141                	addi	sp,sp,16
     e92:	8082                	ret
  return 0;
     e94:	4501                	li	a0,0
     e96:	bfe5                	j	e8e <memcmp+0x30>

0000000000000e98 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
     e98:	1141                	addi	sp,sp,-16
     e9a:	e406                	sd	ra,8(sp)
     e9c:	e022                	sd	s0,0(sp)
     e9e:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
     ea0:	f67ff0ef          	jal	e06 <memmove>
}
     ea4:	60a2                	ld	ra,8(sp)
     ea6:	6402                	ld	s0,0(sp)
     ea8:	0141                	addi	sp,sp,16
     eaa:	8082                	ret

0000000000000eac <sbrk>:

char *
sbrk(int n)
{
     eac:	1141                	addi	sp,sp,-16
     eae:	e406                	sd	ra,8(sp)
     eb0:	e022                	sd	s0,0(sp)
     eb2:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
     eb4:	4585                	li	a1,1
     eb6:	0b2000ef          	jal	f68 <sys_sbrk>
}
     eba:	60a2                	ld	ra,8(sp)
     ebc:	6402                	ld	s0,0(sp)
     ebe:	0141                	addi	sp,sp,16
     ec0:	8082                	ret

0000000000000ec2 <sbrklazy>:

char *
sbrklazy(int n)
{
     ec2:	1141                	addi	sp,sp,-16
     ec4:	e406                	sd	ra,8(sp)
     ec6:	e022                	sd	s0,0(sp)
     ec8:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
     eca:	4589                	li	a1,2
     ecc:	09c000ef          	jal	f68 <sys_sbrk>
}
     ed0:	60a2                	ld	ra,8(sp)
     ed2:	6402                	ld	s0,0(sp)
     ed4:	0141                	addi	sp,sp,16
     ed6:	8082                	ret

0000000000000ed8 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
     ed8:	4885                	li	a7,1
 ecall
     eda:	00000073          	ecall
 ret
     ede:	8082                	ret

0000000000000ee0 <exit>:
.global exit
exit:
 li a7, SYS_exit
     ee0:	4889                	li	a7,2
 ecall
     ee2:	00000073          	ecall
 ret
     ee6:	8082                	ret

0000000000000ee8 <wait>:
.global wait
wait:
 li a7, SYS_wait
     ee8:	488d                	li	a7,3
 ecall
     eea:	00000073          	ecall
 ret
     eee:	8082                	ret

0000000000000ef0 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
     ef0:	4891                	li	a7,4
 ecall
     ef2:	00000073          	ecall
 ret
     ef6:	8082                	ret

0000000000000ef8 <read>:
.global read
read:
 li a7, SYS_read
     ef8:	4895                	li	a7,5
 ecall
     efa:	00000073          	ecall
 ret
     efe:	8082                	ret

0000000000000f00 <write>:
.global write
write:
 li a7, SYS_write
     f00:	48c1                	li	a7,16
 ecall
     f02:	00000073          	ecall
 ret
     f06:	8082                	ret

0000000000000f08 <close>:
.global close
close:
 li a7, SYS_close
     f08:	48d5                	li	a7,21
 ecall
     f0a:	00000073          	ecall
 ret
     f0e:	8082                	ret

0000000000000f10 <kill>:
.global kill
kill:
 li a7, SYS_kill
     f10:	4899                	li	a7,6
 ecall
     f12:	00000073          	ecall
 ret
     f16:	8082                	ret

0000000000000f18 <exec>:
.global exec
exec:
 li a7, SYS_exec
     f18:	489d                	li	a7,7
 ecall
     f1a:	00000073          	ecall
 ret
     f1e:	8082                	ret

0000000000000f20 <open>:
.global open
open:
 li a7, SYS_open
     f20:	48bd                	li	a7,15
 ecall
     f22:	00000073          	ecall
 ret
     f26:	8082                	ret

0000000000000f28 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
     f28:	48c5                	li	a7,17
 ecall
     f2a:	00000073          	ecall
 ret
     f2e:	8082                	ret

0000000000000f30 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
     f30:	48c9                	li	a7,18
 ecall
     f32:	00000073          	ecall
 ret
     f36:	8082                	ret

0000000000000f38 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
     f38:	48a1                	li	a7,8
 ecall
     f3a:	00000073          	ecall
 ret
     f3e:	8082                	ret

0000000000000f40 <link>:
.global link
link:
 li a7, SYS_link
     f40:	48cd                	li	a7,19
 ecall
     f42:	00000073          	ecall
 ret
     f46:	8082                	ret

0000000000000f48 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
     f48:	48d1                	li	a7,20
 ecall
     f4a:	00000073          	ecall
 ret
     f4e:	8082                	ret

0000000000000f50 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
     f50:	48a5                	li	a7,9
 ecall
     f52:	00000073          	ecall
 ret
     f56:	8082                	ret

0000000000000f58 <dup>:
.global dup
dup:
 li a7, SYS_dup
     f58:	48a9                	li	a7,10
 ecall
     f5a:	00000073          	ecall
 ret
     f5e:	8082                	ret

0000000000000f60 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
     f60:	48ad                	li	a7,11
 ecall
     f62:	00000073          	ecall
 ret
     f66:	8082                	ret

0000000000000f68 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
     f68:	48b1                	li	a7,12
 ecall
     f6a:	00000073          	ecall
 ret
     f6e:	8082                	ret

0000000000000f70 <pause>:
.global pause
pause:
 li a7, SYS_pause
     f70:	48b5                	li	a7,13
 ecall
     f72:	00000073          	ecall
 ret
     f76:	8082                	ret

0000000000000f78 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
     f78:	48b9                	li	a7,14
 ecall
     f7a:	00000073          	ecall
 ret
     f7e:	8082                	ret

0000000000000f80 <sync>:
.global sync
sync:
 li a7, SYS_sync
     f80:	48d9                	li	a7,22
 ecall
     f82:	00000073          	ecall
 ret
     f86:	8082                	ret

0000000000000f88 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
     f88:	48e5                	li	a7,25
 ecall
     f8a:	00000073          	ecall
 ret
     f8e:	8082                	ret

0000000000000f90 <trace>:
.global trace
trace:
 li a7, SYS_trace
     f90:	48f1                	li	a7,28
 ecall
     f92:	00000073          	ecall
 ret
     f96:	8082                	ret

0000000000000f98 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
     f98:	48e9                	li	a7,26
 ecall
     f9a:	00000073          	ecall
 ret
     f9e:	8082                	ret

0000000000000fa0 <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
     fa0:	48ed                	li	a7,27
 ecall
     fa2:	00000073          	ecall
 ret
     fa6:	8082                	ret

0000000000000fa8 <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
     fa8:	48dd                	li	a7,23
 ecall
     faa:	00000073          	ecall
 ret
     fae:	8082                	ret

0000000000000fb0 <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
     fb0:	48e1                	li	a7,24
 ecall
     fb2:	00000073          	ecall
 ret
     fb6:	8082                	ret

0000000000000fb8 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
     fb8:	1101                	addi	sp,sp,-32
     fba:	ec06                	sd	ra,24(sp)
     fbc:	e822                	sd	s0,16(sp)
     fbe:	1000                	addi	s0,sp,32
     fc0:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
     fc4:	4605                	li	a2,1
     fc6:	fef40593          	addi	a1,s0,-17
     fca:	f37ff0ef          	jal	f00 <write>
}
     fce:	60e2                	ld	ra,24(sp)
     fd0:	6442                	ld	s0,16(sp)
     fd2:	6105                	addi	sp,sp,32
     fd4:	8082                	ret

0000000000000fd6 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
     fd6:	715d                	addi	sp,sp,-80
     fd8:	e486                	sd	ra,72(sp)
     fda:	e0a2                	sd	s0,64(sp)
     fdc:	f84a                	sd	s2,48(sp)
     fde:	0880                	addi	s0,sp,80
     fe0:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
     fe2:	c299                	beqz	a3,fe8 <printint+0x12>
     fe4:	0805c363          	bltz	a1,106a <printint+0x94>
  neg = 0;
     fe8:	4881                	li	a7,0
     fea:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
     fee:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
     ff0:	00001517          	auipc	a0,0x1
     ff4:	87050513          	addi	a0,a0,-1936 # 1860 <digits>
     ff8:	883e                	mv	a6,a5
     ffa:	2785                	addiw	a5,a5,1
     ffc:	02c5f733          	remu	a4,a1,a2
    1000:	972a                	add	a4,a4,a0
    1002:	00074703          	lbu	a4,0(a4)
    1006:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
    100a:	872e                	mv	a4,a1
    100c:	02c5d5b3          	divu	a1,a1,a2
    1010:	0685                	addi	a3,a3,1
    1012:	fec773e3          	bgeu	a4,a2,ff8 <printint+0x22>
  if (neg)
    1016:	00088b63          	beqz	a7,102c <printint+0x56>
    buf[i++] = '-';
    101a:	fd078793          	addi	a5,a5,-48
    101e:	97a2                	add	a5,a5,s0
    1020:	02d00713          	li	a4,45
    1024:	fee78423          	sb	a4,-24(a5)
    1028:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
    102c:	02f05a63          	blez	a5,1060 <printint+0x8a>
    1030:	fc26                	sd	s1,56(sp)
    1032:	f44e                	sd	s3,40(sp)
    1034:	fb840713          	addi	a4,s0,-72
    1038:	00f704b3          	add	s1,a4,a5
    103c:	fff70993          	addi	s3,a4,-1
    1040:	99be                	add	s3,s3,a5
    1042:	37fd                	addiw	a5,a5,-1
    1044:	1782                	slli	a5,a5,0x20
    1046:	9381                	srli	a5,a5,0x20
    1048:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
    104c:	fff4c583          	lbu	a1,-1(s1)
    1050:	854a                	mv	a0,s2
    1052:	f67ff0ef          	jal	fb8 <putc>
  while (--i >= 0)
    1056:	14fd                	addi	s1,s1,-1
    1058:	ff349ae3          	bne	s1,s3,104c <printint+0x76>
    105c:	74e2                	ld	s1,56(sp)
    105e:	79a2                	ld	s3,40(sp)
}
    1060:	60a6                	ld	ra,72(sp)
    1062:	6406                	ld	s0,64(sp)
    1064:	7942                	ld	s2,48(sp)
    1066:	6161                	addi	sp,sp,80
    1068:	8082                	ret
    x = -xx;
    106a:	40b005b3          	neg	a1,a1
    neg = 1;
    106e:	4885                	li	a7,1
    x = -xx;
    1070:	bfad                	j	fea <printint+0x14>

0000000000001072 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
    1072:	711d                	addi	sp,sp,-96
    1074:	ec86                	sd	ra,88(sp)
    1076:	e8a2                	sd	s0,80(sp)
    1078:	e0ca                	sd	s2,64(sp)
    107a:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
    107c:	0005c903          	lbu	s2,0(a1)
    1080:	28090663          	beqz	s2,130c <vprintf+0x29a>
    1084:	e4a6                	sd	s1,72(sp)
    1086:	fc4e                	sd	s3,56(sp)
    1088:	f852                	sd	s4,48(sp)
    108a:	f456                	sd	s5,40(sp)
    108c:	f05a                	sd	s6,32(sp)
    108e:	ec5e                	sd	s7,24(sp)
    1090:	e862                	sd	s8,16(sp)
    1092:	e466                	sd	s9,8(sp)
    1094:	8b2a                	mv	s6,a0
    1096:	8a2e                	mv	s4,a1
    1098:	8bb2                	mv	s7,a2
  state = 0;
    109a:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
    109c:	4481                	li	s1,0
    109e:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
    10a0:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
    10a4:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
    10a8:	06c00c93          	li	s9,108
    10ac:	a005                	j	10cc <vprintf+0x5a>
        putc(fd, c0);
    10ae:	85ca                	mv	a1,s2
    10b0:	855a                	mv	a0,s6
    10b2:	f07ff0ef          	jal	fb8 <putc>
    10b6:	a019                	j	10bc <vprintf+0x4a>
    } else if (state == '%') {
    10b8:	03598263          	beq	s3,s5,10dc <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
    10bc:	2485                	addiw	s1,s1,1
    10be:	8726                	mv	a4,s1
    10c0:	009a07b3          	add	a5,s4,s1
    10c4:	0007c903          	lbu	s2,0(a5)
    10c8:	22090a63          	beqz	s2,12fc <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
    10cc:	0009079b          	sext.w	a5,s2
    if (state == 0) {
    10d0:	fe0994e3          	bnez	s3,10b8 <vprintf+0x46>
      if (c0 == '%') {
    10d4:	fd579de3          	bne	a5,s5,10ae <vprintf+0x3c>
        state = '%';
    10d8:	89be                	mv	s3,a5
    10da:	b7cd                	j	10bc <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
    10dc:	00ea06b3          	add	a3,s4,a4
    10e0:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
    10e4:	8636                	mv	a2,a3
      if (c1)
    10e6:	c681                	beqz	a3,10ee <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
    10e8:	9752                	add	a4,a4,s4
    10ea:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
    10ee:	05878363          	beq	a5,s8,1134 <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
    10f2:	05978d63          	beq	a5,s9,114c <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
    10f6:	07500713          	li	a4,117
    10fa:	0ee78763          	beq	a5,a4,11e8 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
    10fe:	07800713          	li	a4,120
    1102:	12e78963          	beq	a5,a4,1234 <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
    1106:	07000713          	li	a4,112
    110a:	14e78e63          	beq	a5,a4,1266 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
    110e:	06300713          	li	a4,99
    1112:	18e78e63          	beq	a5,a4,12ae <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
    1116:	07300713          	li	a4,115
    111a:	1ae78463          	beq	a5,a4,12c2 <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
    111e:	02500713          	li	a4,37
    1122:	04e79563          	bne	a5,a4,116c <vprintf+0xfa>
        putc(fd, '%');
    1126:	02500593          	li	a1,37
    112a:	855a                	mv	a0,s6
    112c:	e8dff0ef          	jal	fb8 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
    1130:	4981                	li	s3,0
    1132:	b769                	j	10bc <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
    1134:	008b8913          	addi	s2,s7,8
    1138:	4685                	li	a3,1
    113a:	4629                	li	a2,10
    113c:	000ba583          	lw	a1,0(s7)
    1140:	855a                	mv	a0,s6
    1142:	e95ff0ef          	jal	fd6 <printint>
    1146:	8bca                	mv	s7,s2
      state = 0;
    1148:	4981                	li	s3,0
    114a:	bf8d                	j	10bc <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
    114c:	06400793          	li	a5,100
    1150:	02f68963          	beq	a3,a5,1182 <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
    1154:	06c00793          	li	a5,108
    1158:	04f68263          	beq	a3,a5,119c <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
    115c:	07500793          	li	a5,117
    1160:	0af68063          	beq	a3,a5,1200 <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
    1164:	07800793          	li	a5,120
    1168:	0ef68263          	beq	a3,a5,124c <vprintf+0x1da>
        putc(fd, '%');
    116c:	02500593          	li	a1,37
    1170:	855a                	mv	a0,s6
    1172:	e47ff0ef          	jal	fb8 <putc>
        putc(fd, c0);
    1176:	85ca                	mv	a1,s2
    1178:	855a                	mv	a0,s6
    117a:	e3fff0ef          	jal	fb8 <putc>
      state = 0;
    117e:	4981                	li	s3,0
    1180:	bf35                	j	10bc <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
    1182:	008b8913          	addi	s2,s7,8
    1186:	4685                	li	a3,1
    1188:	4629                	li	a2,10
    118a:	000bb583          	ld	a1,0(s7)
    118e:	855a                	mv	a0,s6
    1190:	e47ff0ef          	jal	fd6 <printint>
        i += 1;
    1194:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
    1196:	8bca                	mv	s7,s2
      state = 0;
    1198:	4981                	li	s3,0
        i += 1;
    119a:	b70d                	j	10bc <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
    119c:	06400793          	li	a5,100
    11a0:	02f60763          	beq	a2,a5,11ce <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
    11a4:	07500793          	li	a5,117
    11a8:	06f60963          	beq	a2,a5,121a <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
    11ac:	07800793          	li	a5,120
    11b0:	faf61ee3          	bne	a2,a5,116c <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
    11b4:	008b8913          	addi	s2,s7,8
    11b8:	4681                	li	a3,0
    11ba:	4641                	li	a2,16
    11bc:	000bb583          	ld	a1,0(s7)
    11c0:	855a                	mv	a0,s6
    11c2:	e15ff0ef          	jal	fd6 <printint>
        i += 2;
    11c6:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
    11c8:	8bca                	mv	s7,s2
      state = 0;
    11ca:	4981                	li	s3,0
        i += 2;
    11cc:	bdc5                	j	10bc <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
    11ce:	008b8913          	addi	s2,s7,8
    11d2:	4685                	li	a3,1
    11d4:	4629                	li	a2,10
    11d6:	000bb583          	ld	a1,0(s7)
    11da:	855a                	mv	a0,s6
    11dc:	dfbff0ef          	jal	fd6 <printint>
        i += 2;
    11e0:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
    11e2:	8bca                	mv	s7,s2
      state = 0;
    11e4:	4981                	li	s3,0
        i += 2;
    11e6:	bdd9                	j	10bc <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
    11e8:	008b8913          	addi	s2,s7,8
    11ec:	4681                	li	a3,0
    11ee:	4629                	li	a2,10
    11f0:	000be583          	lwu	a1,0(s7)
    11f4:	855a                	mv	a0,s6
    11f6:	de1ff0ef          	jal	fd6 <printint>
    11fa:	8bca                	mv	s7,s2
      state = 0;
    11fc:	4981                	li	s3,0
    11fe:	bd7d                	j	10bc <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
    1200:	008b8913          	addi	s2,s7,8
    1204:	4681                	li	a3,0
    1206:	4629                	li	a2,10
    1208:	000bb583          	ld	a1,0(s7)
    120c:	855a                	mv	a0,s6
    120e:	dc9ff0ef          	jal	fd6 <printint>
        i += 1;
    1212:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
    1214:	8bca                	mv	s7,s2
      state = 0;
    1216:	4981                	li	s3,0
        i += 1;
    1218:	b555                	j	10bc <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
    121a:	008b8913          	addi	s2,s7,8
    121e:	4681                	li	a3,0
    1220:	4629                	li	a2,10
    1222:	000bb583          	ld	a1,0(s7)
    1226:	855a                	mv	a0,s6
    1228:	dafff0ef          	jal	fd6 <printint>
        i += 2;
    122c:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
    122e:	8bca                	mv	s7,s2
      state = 0;
    1230:	4981                	li	s3,0
        i += 2;
    1232:	b569                	j	10bc <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
    1234:	008b8913          	addi	s2,s7,8
    1238:	4681                	li	a3,0
    123a:	4641                	li	a2,16
    123c:	000be583          	lwu	a1,0(s7)
    1240:	855a                	mv	a0,s6
    1242:	d95ff0ef          	jal	fd6 <printint>
    1246:	8bca                	mv	s7,s2
      state = 0;
    1248:	4981                	li	s3,0
    124a:	bd8d                	j	10bc <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
    124c:	008b8913          	addi	s2,s7,8
    1250:	4681                	li	a3,0
    1252:	4641                	li	a2,16
    1254:	000bb583          	ld	a1,0(s7)
    1258:	855a                	mv	a0,s6
    125a:	d7dff0ef          	jal	fd6 <printint>
        i += 1;
    125e:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
    1260:	8bca                	mv	s7,s2
      state = 0;
    1262:	4981                	li	s3,0
        i += 1;
    1264:	bda1                	j	10bc <vprintf+0x4a>
    1266:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
    1268:	008b8d13          	addi	s10,s7,8
    126c:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
    1270:	03000593          	li	a1,48
    1274:	855a                	mv	a0,s6
    1276:	d43ff0ef          	jal	fb8 <putc>
  putc(fd, 'x');
    127a:	07800593          	li	a1,120
    127e:	855a                	mv	a0,s6
    1280:	d39ff0ef          	jal	fb8 <putc>
    1284:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
    1286:	00000b97          	auipc	s7,0x0
    128a:	5dab8b93          	addi	s7,s7,1498 # 1860 <digits>
    128e:	03c9d793          	srli	a5,s3,0x3c
    1292:	97de                	add	a5,a5,s7
    1294:	0007c583          	lbu	a1,0(a5)
    1298:	855a                	mv	a0,s6
    129a:	d1fff0ef          	jal	fb8 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    129e:	0992                	slli	s3,s3,0x4
    12a0:	397d                	addiw	s2,s2,-1
    12a2:	fe0916e3          	bnez	s2,128e <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
    12a6:	8bea                	mv	s7,s10
      state = 0;
    12a8:	4981                	li	s3,0
    12aa:	6d02                	ld	s10,0(sp)
    12ac:	bd01                	j	10bc <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
    12ae:	008b8913          	addi	s2,s7,8
    12b2:	000bc583          	lbu	a1,0(s7)
    12b6:	855a                	mv	a0,s6
    12b8:	d01ff0ef          	jal	fb8 <putc>
    12bc:	8bca                	mv	s7,s2
      state = 0;
    12be:	4981                	li	s3,0
    12c0:	bbf5                	j	10bc <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
    12c2:	008b8993          	addi	s3,s7,8
    12c6:	000bb903          	ld	s2,0(s7)
    12ca:	00090f63          	beqz	s2,12e8 <vprintf+0x276>
        for (; *s; s++)
    12ce:	00094583          	lbu	a1,0(s2)
    12d2:	c195                	beqz	a1,12f6 <vprintf+0x284>
          putc(fd, *s);
    12d4:	855a                	mv	a0,s6
    12d6:	ce3ff0ef          	jal	fb8 <putc>
        for (; *s; s++)
    12da:	0905                	addi	s2,s2,1
    12dc:	00094583          	lbu	a1,0(s2)
    12e0:	f9f5                	bnez	a1,12d4 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
    12e2:	8bce                	mv	s7,s3
      state = 0;
    12e4:	4981                	li	s3,0
    12e6:	bbd9                	j	10bc <vprintf+0x4a>
          s = "(null)";
    12e8:	00000917          	auipc	s2,0x0
    12ec:	51090913          	addi	s2,s2,1296 # 17f8 <malloc+0x404>
        for (; *s; s++)
    12f0:	02800593          	li	a1,40
    12f4:	b7c5                	j	12d4 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
    12f6:	8bce                	mv	s7,s3
      state = 0;
    12f8:	4981                	li	s3,0
    12fa:	b3c9                	j	10bc <vprintf+0x4a>
    12fc:	64a6                	ld	s1,72(sp)
    12fe:	79e2                	ld	s3,56(sp)
    1300:	7a42                	ld	s4,48(sp)
    1302:	7aa2                	ld	s5,40(sp)
    1304:	7b02                	ld	s6,32(sp)
    1306:	6be2                	ld	s7,24(sp)
    1308:	6c42                	ld	s8,16(sp)
    130a:	6ca2                	ld	s9,8(sp)
    }
  }
}
    130c:	60e6                	ld	ra,88(sp)
    130e:	6446                	ld	s0,80(sp)
    1310:	6906                	ld	s2,64(sp)
    1312:	6125                	addi	sp,sp,96
    1314:	8082                	ret

0000000000001316 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
    1316:	715d                	addi	sp,sp,-80
    1318:	ec06                	sd	ra,24(sp)
    131a:	e822                	sd	s0,16(sp)
    131c:	1000                	addi	s0,sp,32
    131e:	e010                	sd	a2,0(s0)
    1320:	e414                	sd	a3,8(s0)
    1322:	e818                	sd	a4,16(s0)
    1324:	ec1c                	sd	a5,24(s0)
    1326:	03043023          	sd	a6,32(s0)
    132a:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
    132e:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
    1332:	8622                	mv	a2,s0
    1334:	d3fff0ef          	jal	1072 <vprintf>
}
    1338:	60e2                	ld	ra,24(sp)
    133a:	6442                	ld	s0,16(sp)
    133c:	6161                	addi	sp,sp,80
    133e:	8082                	ret

0000000000001340 <printf>:

void
printf(const char *fmt, ...)
{
    1340:	711d                	addi	sp,sp,-96
    1342:	ec06                	sd	ra,24(sp)
    1344:	e822                	sd	s0,16(sp)
    1346:	1000                	addi	s0,sp,32
    1348:	e40c                	sd	a1,8(s0)
    134a:	e810                	sd	a2,16(s0)
    134c:	ec14                	sd	a3,24(s0)
    134e:	f018                	sd	a4,32(s0)
    1350:	f41c                	sd	a5,40(s0)
    1352:	03043823          	sd	a6,48(s0)
    1356:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
    135a:	00840613          	addi	a2,s0,8
    135e:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
    1362:	85aa                	mv	a1,a0
    1364:	4505                	li	a0,1
    1366:	d0dff0ef          	jal	1072 <vprintf>
}
    136a:	60e2                	ld	ra,24(sp)
    136c:	6442                	ld	s0,16(sp)
    136e:	6125                	addi	sp,sp,96
    1370:	8082                	ret

0000000000001372 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
    1372:	1141                	addi	sp,sp,-16
    1374:	e422                	sd	s0,8(sp)
    1376:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
    1378:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    137c:	00001797          	auipc	a5,0x1
    1380:	c9c7b783          	ld	a5,-868(a5) # 2018 <freep>
    1384:	a02d                	j	13ae <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
    1386:	4618                	lw	a4,8(a2)
    1388:	9f2d                	addw	a4,a4,a1
    138a:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
    138e:	6398                	ld	a4,0(a5)
    1390:	6310                	ld	a2,0(a4)
    1392:	a83d                	j	13d0 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
    1394:	ff852703          	lw	a4,-8(a0)
    1398:	9f31                	addw	a4,a4,a2
    139a:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
    139c:	ff053683          	ld	a3,-16(a0)
    13a0:	a091                	j	13e4 <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    13a2:	6398                	ld	a4,0(a5)
    13a4:	00e7e463          	bltu	a5,a4,13ac <free+0x3a>
    13a8:	00e6ea63          	bltu	a3,a4,13bc <free+0x4a>
{
    13ac:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    13ae:	fed7fae3          	bgeu	a5,a3,13a2 <free+0x30>
    13b2:	6398                	ld	a4,0(a5)
    13b4:	00e6e463          	bltu	a3,a4,13bc <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    13b8:	fee7eae3          	bltu	a5,a4,13ac <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
    13bc:	ff852583          	lw	a1,-8(a0)
    13c0:	6390                	ld	a2,0(a5)
    13c2:	02059813          	slli	a6,a1,0x20
    13c6:	01c85713          	srli	a4,a6,0x1c
    13ca:	9736                	add	a4,a4,a3
    13cc:	fae60de3          	beq	a2,a4,1386 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
    13d0:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
    13d4:	4790                	lw	a2,8(a5)
    13d6:	02061593          	slli	a1,a2,0x20
    13da:	01c5d713          	srli	a4,a1,0x1c
    13de:	973e                	add	a4,a4,a5
    13e0:	fae68ae3          	beq	a3,a4,1394 <free+0x22>
    p->s.ptr = bp->s.ptr;
    13e4:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
    13e6:	00001717          	auipc	a4,0x1
    13ea:	c2f73923          	sd	a5,-974(a4) # 2018 <freep>
}
    13ee:	6422                	ld	s0,8(sp)
    13f0:	0141                	addi	sp,sp,16
    13f2:	8082                	ret

00000000000013f4 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
    13f4:	7139                	addi	sp,sp,-64
    13f6:	fc06                	sd	ra,56(sp)
    13f8:	f822                	sd	s0,48(sp)
    13fa:	f426                	sd	s1,40(sp)
    13fc:	ec4e                	sd	s3,24(sp)
    13fe:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
    1400:	02051493          	slli	s1,a0,0x20
    1404:	9081                	srli	s1,s1,0x20
    1406:	04bd                	addi	s1,s1,15
    1408:	8091                	srli	s1,s1,0x4
    140a:	0014899b          	addiw	s3,s1,1
    140e:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
    1410:	00001517          	auipc	a0,0x1
    1414:	c0853503          	ld	a0,-1016(a0) # 2018 <freep>
    1418:	c915                	beqz	a0,144c <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
    141a:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
    141c:	4798                	lw	a4,8(a5)
    141e:	08977a63          	bgeu	a4,s1,14b2 <malloc+0xbe>
    1422:	f04a                	sd	s2,32(sp)
    1424:	e852                	sd	s4,16(sp)
    1426:	e456                	sd	s5,8(sp)
    1428:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
    142a:	8a4e                	mv	s4,s3
    142c:	0009871b          	sext.w	a4,s3
    1430:	6685                	lui	a3,0x1
    1432:	00d77363          	bgeu	a4,a3,1438 <malloc+0x44>
    1436:	6a05                	lui	s4,0x1
    1438:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
    143c:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
    1440:	00001917          	auipc	s2,0x1
    1444:	bd890913          	addi	s2,s2,-1064 # 2018 <freep>
  if (p == SBRK_ERROR)
    1448:	5afd                	li	s5,-1
    144a:	a081                	j	148a <malloc+0x96>
    144c:	f04a                	sd	s2,32(sp)
    144e:	e852                	sd	s4,16(sp)
    1450:	e456                	sd	s5,8(sp)
    1452:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
    1454:	00011797          	auipc	a5,0x11
    1458:	3f478793          	addi	a5,a5,1012 # 12848 <base>
    145c:	00001717          	auipc	a4,0x1
    1460:	baf73e23          	sd	a5,-1092(a4) # 2018 <freep>
    1464:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
    1466:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
    146a:	b7c1                	j	142a <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
    146c:	6398                	ld	a4,0(a5)
    146e:	e118                	sd	a4,0(a0)
    1470:	a8a9                	j	14ca <malloc+0xd6>
  hp->s.size = nu;
    1472:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
    1476:	0541                	addi	a0,a0,16
    1478:	efbff0ef          	jal	1372 <free>
  return freep;
    147c:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
    1480:	c12d                	beqz	a0,14e2 <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
    1482:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
    1484:	4798                	lw	a4,8(a5)
    1486:	02977263          	bgeu	a4,s1,14aa <malloc+0xb6>
    if (p == freep)
    148a:	00093703          	ld	a4,0(s2)
    148e:	853e                	mv	a0,a5
    1490:	fef719e3          	bne	a4,a5,1482 <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
    1494:	8552                	mv	a0,s4
    1496:	a17ff0ef          	jal	eac <sbrk>
  if (p == SBRK_ERROR)
    149a:	fd551ce3          	bne	a0,s5,1472 <malloc+0x7e>
        return 0;
    149e:	4501                	li	a0,0
    14a0:	7902                	ld	s2,32(sp)
    14a2:	6a42                	ld	s4,16(sp)
    14a4:	6aa2                	ld	s5,8(sp)
    14a6:	6b02                	ld	s6,0(sp)
    14a8:	a03d                	j	14d6 <malloc+0xe2>
    14aa:	7902                	ld	s2,32(sp)
    14ac:	6a42                	ld	s4,16(sp)
    14ae:	6aa2                	ld	s5,8(sp)
    14b0:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
    14b2:	fae48de3          	beq	s1,a4,146c <malloc+0x78>
        p->s.size -= nunits;
    14b6:	4137073b          	subw	a4,a4,s3
    14ba:	c798                	sw	a4,8(a5)
        p += p->s.size;
    14bc:	02071693          	slli	a3,a4,0x20
    14c0:	01c6d713          	srli	a4,a3,0x1c
    14c4:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
    14c6:	0137a423          	sw	s3,8(a5)
      freep = prevp;
    14ca:	00001717          	auipc	a4,0x1
    14ce:	b4a73723          	sd	a0,-1202(a4) # 2018 <freep>
      return (void *)(p + 1);
    14d2:	01078513          	addi	a0,a5,16
  }
}
    14d6:	70e2                	ld	ra,56(sp)
    14d8:	7442                	ld	s0,48(sp)
    14da:	74a2                	ld	s1,40(sp)
    14dc:	69e2                	ld	s3,24(sp)
    14de:	6121                	addi	sp,sp,64
    14e0:	8082                	ret
    14e2:	7902                	ld	s2,32(sp)
    14e4:	6a42                	ld	s4,16(sp)
    14e6:	6aa2                	ld	s5,8(sp)
    14e8:	6b02                	ld	s6,0(sp)
    14ea:	b7f5                	j	14d6 <malloc+0xe2>
