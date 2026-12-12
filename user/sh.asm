
user/_sh:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <getcmd>:
  exit(0);
}

int
getcmd(char *buf, int nbuf)
{
       0:	1101                	addi	sp,sp,-32
       2:	ec06                	sd	ra,24(sp)
       4:	e822                	sd	s0,16(sp)
       6:	e426                	sd	s1,8(sp)
       8:	e04a                	sd	s2,0(sp)
       a:	1000                	addi	s0,sp,32
       c:	84aa                	mv	s1,a0
       e:	892e                	mv	s2,a1
  write(2, "$ ", 2);
      10:	4609                	li	a2,2
      12:	00001597          	auipc	a1,0x1
      16:	59e58593          	addi	a1,a1,1438 # 15b0 <malloc+0x100>
      1a:	4509                	li	a0,2
      1c:	7a1000ef          	jal	fbc <write>
  memset(buf, 0, nbuf);
      20:	864a                	mv	a2,s2
      22:	4581                	li	a1,0
      24:	8526                	mv	a0,s1
      26:	565000ef          	jal	d8a <memset>
  gets(buf, nbuf);
      2a:	85ca                	mv	a1,s2
      2c:	8526                	mv	a0,s1
      2e:	5a3000ef          	jal	dd0 <gets>
  if (buf[0] == 0) // EOF
      32:	0004c503          	lbu	a0,0(s1)
      36:	00153513          	seqz	a0,a0
    return -1;
  return 0;
}
      3a:	40a00533          	neg	a0,a0
      3e:	60e2                	ld	ra,24(sp)
      40:	6442                	ld	s0,16(sp)
      42:	64a2                	ld	s1,8(sp)
      44:	6902                	ld	s2,0(sp)
      46:	6105                	addi	sp,sp,32
      48:	8082                	ret

000000000000004a <panic>:
  exit(0);
}

void
panic(char *s)
{
      4a:	1141                	addi	sp,sp,-16
      4c:	e406                	sd	ra,8(sp)
      4e:	e022                	sd	s0,0(sp)
      50:	0800                	addi	s0,sp,16
      52:	862a                	mv	a2,a0
  fprintf(2, "%s\n", s);
      54:	00001597          	auipc	a1,0x1
      58:	56c58593          	addi	a1,a1,1388 # 15c0 <malloc+0x110>
      5c:	4509                	li	a0,2
      5e:	374010ef          	jal	13d2 <fprintf>
  exit(1);
      62:	4505                	li	a0,1
      64:	739000ef          	jal	f9c <exit>

0000000000000068 <fork1>:
}

int
fork1(void)
{
      68:	1141                	addi	sp,sp,-16
      6a:	e406                	sd	ra,8(sp)
      6c:	e022                	sd	s0,0(sp)
      6e:	0800                	addi	s0,sp,16
  int pid;

  pid = fork();
      70:	725000ef          	jal	f94 <fork>
  if (pid == -1)
      74:	57fd                	li	a5,-1
      76:	00f50663          	beq	a0,a5,82 <fork1+0x1a>
    panic("fork");
  return pid;
}
      7a:	60a2                	ld	ra,8(sp)
      7c:	6402                	ld	s0,0(sp)
      7e:	0141                	addi	sp,sp,16
      80:	8082                	ret
    panic("fork");
      82:	00001517          	auipc	a0,0x1
      86:	54650513          	addi	a0,a0,1350 # 15c8 <malloc+0x118>
      8a:	fc1ff0ef          	jal	4a <panic>

000000000000008e <runcmd>:
{
      8e:	7179                	addi	sp,sp,-48
      90:	f406                	sd	ra,40(sp)
      92:	f022                	sd	s0,32(sp)
      94:	1800                	addi	s0,sp,48
  if (cmd == 0)
      96:	c115                	beqz	a0,ba <runcmd+0x2c>
      98:	ec26                	sd	s1,24(sp)
      9a:	84aa                	mv	s1,a0
  switch (cmd->type) {
      9c:	4118                	lw	a4,0(a0)
      9e:	4795                	li	a5,5
      a0:	02e7e163          	bltu	a5,a4,c2 <runcmd+0x34>
      a4:	00056783          	lwu	a5,0(a0)
      a8:	078a                	slli	a5,a5,0x2
      aa:	00001717          	auipc	a4,0x1
      ae:	61e70713          	addi	a4,a4,1566 # 16c8 <malloc+0x218>
      b2:	97ba                	add	a5,a5,a4
      b4:	439c                	lw	a5,0(a5)
      b6:	97ba                	add	a5,a5,a4
      b8:	8782                	jr	a5
      ba:	ec26                	sd	s1,24(sp)
    exit(1);
      bc:	4505                	li	a0,1
      be:	6df000ef          	jal	f9c <exit>
    panic("runcmd");
      c2:	00001517          	auipc	a0,0x1
      c6:	50e50513          	addi	a0,a0,1294 # 15d0 <malloc+0x120>
      ca:	f81ff0ef          	jal	4a <panic>
    if (ecmd->argv[0] == 0)
      ce:	6508                	ld	a0,8(a0)
      d0:	c105                	beqz	a0,f0 <runcmd+0x62>
    exec(ecmd->argv[0], ecmd->argv);
      d2:	00848593          	addi	a1,s1,8
      d6:	6ff000ef          	jal	fd4 <exec>
    fprintf(2, "exec %s failed\n", ecmd->argv[0]);
      da:	6490                	ld	a2,8(s1)
      dc:	00001597          	auipc	a1,0x1
      e0:	4fc58593          	addi	a1,a1,1276 # 15d8 <malloc+0x128>
      e4:	4509                	li	a0,2
      e6:	2ec010ef          	jal	13d2 <fprintf>
  exit(0);
      ea:	4501                	li	a0,0
      ec:	6b1000ef          	jal	f9c <exit>
      exit(1);
      f0:	4505                	li	a0,1
      f2:	6ab000ef          	jal	f9c <exit>
    close(rcmd->fd);
      f6:	5148                	lw	a0,36(a0)
      f8:	6cd000ef          	jal	fc4 <close>
    if (open(rcmd->file, rcmd->mode) < 0) {
      fc:	508c                	lw	a1,32(s1)
      fe:	6888                	ld	a0,16(s1)
     100:	6dd000ef          	jal	fdc <open>
     104:	00054563          	bltz	a0,10e <runcmd+0x80>
    runcmd(rcmd->cmd);
     108:	6488                	ld	a0,8(s1)
     10a:	f85ff0ef          	jal	8e <runcmd>
      fprintf(2, "open %s failed\n", rcmd->file);
     10e:	6890                	ld	a2,16(s1)
     110:	00001597          	auipc	a1,0x1
     114:	4d858593          	addi	a1,a1,1240 # 15e8 <malloc+0x138>
     118:	4509                	li	a0,2
     11a:	2b8010ef          	jal	13d2 <fprintf>
      exit(1);
     11e:	4505                	li	a0,1
     120:	67d000ef          	jal	f9c <exit>
    if (fork1() == 0)
     124:	f45ff0ef          	jal	68 <fork1>
     128:	e501                	bnez	a0,130 <runcmd+0xa2>
      runcmd(lcmd->left);
     12a:	6488                	ld	a0,8(s1)
     12c:	f63ff0ef          	jal	8e <runcmd>
    wait(0);
     130:	4501                	li	a0,0
     132:	673000ef          	jal	fa4 <wait>
    runcmd(lcmd->right);
     136:	6888                	ld	a0,16(s1)
     138:	f57ff0ef          	jal	8e <runcmd>
    if (pipe(p) < 0)
     13c:	fd840513          	addi	a0,s0,-40
     140:	66d000ef          	jal	fac <pipe>
     144:	02054763          	bltz	a0,172 <runcmd+0xe4>
    if (fork1() == 0) {
     148:	f21ff0ef          	jal	68 <fork1>
     14c:	e90d                	bnez	a0,17e <runcmd+0xf0>
      close(1);
     14e:	4505                	li	a0,1
     150:	675000ef          	jal	fc4 <close>
      dup(p[1]);
     154:	fdc42503          	lw	a0,-36(s0)
     158:	6bd000ef          	jal	1014 <dup>
      close(p[0]);
     15c:	fd842503          	lw	a0,-40(s0)
     160:	665000ef          	jal	fc4 <close>
      close(p[1]);
     164:	fdc42503          	lw	a0,-36(s0)
     168:	65d000ef          	jal	fc4 <close>
      runcmd(pcmd->left);
     16c:	6488                	ld	a0,8(s1)
     16e:	f21ff0ef          	jal	8e <runcmd>
      panic("pipe");
     172:	00001517          	auipc	a0,0x1
     176:	48650513          	addi	a0,a0,1158 # 15f8 <malloc+0x148>
     17a:	ed1ff0ef          	jal	4a <panic>
    if (fork1() == 0) {
     17e:	eebff0ef          	jal	68 <fork1>
     182:	e115                	bnez	a0,1a6 <runcmd+0x118>
      close(0);
     184:	641000ef          	jal	fc4 <close>
      dup(p[0]);
     188:	fd842503          	lw	a0,-40(s0)
     18c:	689000ef          	jal	1014 <dup>
      close(p[0]);
     190:	fd842503          	lw	a0,-40(s0)
     194:	631000ef          	jal	fc4 <close>
      close(p[1]);
     198:	fdc42503          	lw	a0,-36(s0)
     19c:	629000ef          	jal	fc4 <close>
      runcmd(pcmd->right);
     1a0:	6888                	ld	a0,16(s1)
     1a2:	eedff0ef          	jal	8e <runcmd>
    close(p[0]);
     1a6:	fd842503          	lw	a0,-40(s0)
     1aa:	61b000ef          	jal	fc4 <close>
    close(p[1]);
     1ae:	fdc42503          	lw	a0,-36(s0)
     1b2:	613000ef          	jal	fc4 <close>
    wait(0);
     1b6:	4501                	li	a0,0
     1b8:	5ed000ef          	jal	fa4 <wait>
    wait(0);
     1bc:	4501                	li	a0,0
     1be:	5e7000ef          	jal	fa4 <wait>
    break;
     1c2:	b725                	j	ea <runcmd+0x5c>
    if (fork1() == 0)
     1c4:	ea5ff0ef          	jal	68 <fork1>
     1c8:	f20511e3          	bnez	a0,ea <runcmd+0x5c>
      runcmd(bcmd->cmd);
     1cc:	6488                	ld	a0,8(s1)
     1ce:	ec1ff0ef          	jal	8e <runcmd>

00000000000001d2 <execcmd>:
//PAGEBREAK!
// Constructors

struct cmd *
execcmd(void)
{
     1d2:	1101                	addi	sp,sp,-32
     1d4:	ec06                	sd	ra,24(sp)
     1d6:	e822                	sd	s0,16(sp)
     1d8:	e426                	sd	s1,8(sp)
     1da:	1000                	addi	s0,sp,32
  struct execcmd *cmd;

  cmd = malloc(sizeof(*cmd));
     1dc:	0a800513          	li	a0,168
     1e0:	2d0010ef          	jal	14b0 <malloc>
     1e4:	84aa                	mv	s1,a0
  memset(cmd, 0, sizeof(*cmd));
     1e6:	0a800613          	li	a2,168
     1ea:	4581                	li	a1,0
     1ec:	39f000ef          	jal	d8a <memset>
  cmd->type = EXEC;
     1f0:	4785                	li	a5,1
     1f2:	c09c                	sw	a5,0(s1)
  return (struct cmd *)cmd;
}
     1f4:	8526                	mv	a0,s1
     1f6:	60e2                	ld	ra,24(sp)
     1f8:	6442                	ld	s0,16(sp)
     1fa:	64a2                	ld	s1,8(sp)
     1fc:	6105                	addi	sp,sp,32
     1fe:	8082                	ret

0000000000000200 <redircmd>:

struct cmd *
redircmd(struct cmd *subcmd, char *file, char *efile, int mode, int fd)
{
     200:	7139                	addi	sp,sp,-64
     202:	fc06                	sd	ra,56(sp)
     204:	f822                	sd	s0,48(sp)
     206:	f426                	sd	s1,40(sp)
     208:	f04a                	sd	s2,32(sp)
     20a:	ec4e                	sd	s3,24(sp)
     20c:	e852                	sd	s4,16(sp)
     20e:	e456                	sd	s5,8(sp)
     210:	e05a                	sd	s6,0(sp)
     212:	0080                	addi	s0,sp,64
     214:	8b2a                	mv	s6,a0
     216:	8aae                	mv	s5,a1
     218:	8a32                	mv	s4,a2
     21a:	89b6                	mv	s3,a3
     21c:	893a                	mv	s2,a4
  struct redircmd *cmd;

  cmd = malloc(sizeof(*cmd));
     21e:	02800513          	li	a0,40
     222:	28e010ef          	jal	14b0 <malloc>
     226:	84aa                	mv	s1,a0
  memset(cmd, 0, sizeof(*cmd));
     228:	02800613          	li	a2,40
     22c:	4581                	li	a1,0
     22e:	35d000ef          	jal	d8a <memset>
  cmd->type = REDIR;
     232:	4789                	li	a5,2
     234:	c09c                	sw	a5,0(s1)
  cmd->cmd = subcmd;
     236:	0164b423          	sd	s6,8(s1)
  cmd->file = file;
     23a:	0154b823          	sd	s5,16(s1)
  cmd->efile = efile;
     23e:	0144bc23          	sd	s4,24(s1)
  cmd->mode = mode;
     242:	0334a023          	sw	s3,32(s1)
  cmd->fd = fd;
     246:	0324a223          	sw	s2,36(s1)
  return (struct cmd *)cmd;
}
     24a:	8526                	mv	a0,s1
     24c:	70e2                	ld	ra,56(sp)
     24e:	7442                	ld	s0,48(sp)
     250:	74a2                	ld	s1,40(sp)
     252:	7902                	ld	s2,32(sp)
     254:	69e2                	ld	s3,24(sp)
     256:	6a42                	ld	s4,16(sp)
     258:	6aa2                	ld	s5,8(sp)
     25a:	6b02                	ld	s6,0(sp)
     25c:	6121                	addi	sp,sp,64
     25e:	8082                	ret

0000000000000260 <pipecmd>:

struct cmd *
pipecmd(struct cmd *left, struct cmd *right)
{
     260:	7179                	addi	sp,sp,-48
     262:	f406                	sd	ra,40(sp)
     264:	f022                	sd	s0,32(sp)
     266:	ec26                	sd	s1,24(sp)
     268:	e84a                	sd	s2,16(sp)
     26a:	e44e                	sd	s3,8(sp)
     26c:	1800                	addi	s0,sp,48
     26e:	89aa                	mv	s3,a0
     270:	892e                	mv	s2,a1
  struct pipecmd *cmd;

  cmd = malloc(sizeof(*cmd));
     272:	4561                	li	a0,24
     274:	23c010ef          	jal	14b0 <malloc>
     278:	84aa                	mv	s1,a0
  memset(cmd, 0, sizeof(*cmd));
     27a:	4661                	li	a2,24
     27c:	4581                	li	a1,0
     27e:	30d000ef          	jal	d8a <memset>
  cmd->type = PIPE;
     282:	478d                	li	a5,3
     284:	c09c                	sw	a5,0(s1)
  cmd->left = left;
     286:	0134b423          	sd	s3,8(s1)
  cmd->right = right;
     28a:	0124b823          	sd	s2,16(s1)
  return (struct cmd *)cmd;
}
     28e:	8526                	mv	a0,s1
     290:	70a2                	ld	ra,40(sp)
     292:	7402                	ld	s0,32(sp)
     294:	64e2                	ld	s1,24(sp)
     296:	6942                	ld	s2,16(sp)
     298:	69a2                	ld	s3,8(sp)
     29a:	6145                	addi	sp,sp,48
     29c:	8082                	ret

000000000000029e <listcmd>:

struct cmd *
listcmd(struct cmd *left, struct cmd *right)
{
     29e:	7179                	addi	sp,sp,-48
     2a0:	f406                	sd	ra,40(sp)
     2a2:	f022                	sd	s0,32(sp)
     2a4:	ec26                	sd	s1,24(sp)
     2a6:	e84a                	sd	s2,16(sp)
     2a8:	e44e                	sd	s3,8(sp)
     2aa:	1800                	addi	s0,sp,48
     2ac:	89aa                	mv	s3,a0
     2ae:	892e                	mv	s2,a1
  struct listcmd *cmd;

  cmd = malloc(sizeof(*cmd));
     2b0:	4561                	li	a0,24
     2b2:	1fe010ef          	jal	14b0 <malloc>
     2b6:	84aa                	mv	s1,a0
  memset(cmd, 0, sizeof(*cmd));
     2b8:	4661                	li	a2,24
     2ba:	4581                	li	a1,0
     2bc:	2cf000ef          	jal	d8a <memset>
  cmd->type = LIST;
     2c0:	4791                	li	a5,4
     2c2:	c09c                	sw	a5,0(s1)
  cmd->left = left;
     2c4:	0134b423          	sd	s3,8(s1)
  cmd->right = right;
     2c8:	0124b823          	sd	s2,16(s1)
  return (struct cmd *)cmd;
}
     2cc:	8526                	mv	a0,s1
     2ce:	70a2                	ld	ra,40(sp)
     2d0:	7402                	ld	s0,32(sp)
     2d2:	64e2                	ld	s1,24(sp)
     2d4:	6942                	ld	s2,16(sp)
     2d6:	69a2                	ld	s3,8(sp)
     2d8:	6145                	addi	sp,sp,48
     2da:	8082                	ret

00000000000002dc <backcmd>:

struct cmd *
backcmd(struct cmd *subcmd)
{
     2dc:	1101                	addi	sp,sp,-32
     2de:	ec06                	sd	ra,24(sp)
     2e0:	e822                	sd	s0,16(sp)
     2e2:	e426                	sd	s1,8(sp)
     2e4:	e04a                	sd	s2,0(sp)
     2e6:	1000                	addi	s0,sp,32
     2e8:	892a                	mv	s2,a0
  struct backcmd *cmd;

  cmd = malloc(sizeof(*cmd));
     2ea:	4541                	li	a0,16
     2ec:	1c4010ef          	jal	14b0 <malloc>
     2f0:	84aa                	mv	s1,a0
  memset(cmd, 0, sizeof(*cmd));
     2f2:	4641                	li	a2,16
     2f4:	4581                	li	a1,0
     2f6:	295000ef          	jal	d8a <memset>
  cmd->type = BACK;
     2fa:	4795                	li	a5,5
     2fc:	c09c                	sw	a5,0(s1)
  cmd->cmd = subcmd;
     2fe:	0124b423          	sd	s2,8(s1)
  return (struct cmd *)cmd;
}
     302:	8526                	mv	a0,s1
     304:	60e2                	ld	ra,24(sp)
     306:	6442                	ld	s0,16(sp)
     308:	64a2                	ld	s1,8(sp)
     30a:	6902                	ld	s2,0(sp)
     30c:	6105                	addi	sp,sp,32
     30e:	8082                	ret

0000000000000310 <gettoken>:
char whitespace[] = " \t\r\n\v";
char symbols[] = "<|>&;()";

int
gettoken(char **ps, char *es, char **q, char **eq)
{
     310:	7139                	addi	sp,sp,-64
     312:	fc06                	sd	ra,56(sp)
     314:	f822                	sd	s0,48(sp)
     316:	f426                	sd	s1,40(sp)
     318:	f04a                	sd	s2,32(sp)
     31a:	ec4e                	sd	s3,24(sp)
     31c:	e852                	sd	s4,16(sp)
     31e:	e456                	sd	s5,8(sp)
     320:	e05a                	sd	s6,0(sp)
     322:	0080                	addi	s0,sp,64
     324:	8a2a                	mv	s4,a0
     326:	892e                	mv	s2,a1
     328:	8ab2                	mv	s5,a2
     32a:	8b36                	mv	s6,a3
  char *s;
  int ret;

  s = *ps;
     32c:	6104                	ld	s1,0(a0)
  while (s < es && strchr(whitespace, *s))
     32e:	00003997          	auipc	s3,0x3
     332:	cda98993          	addi	s3,s3,-806 # 3008 <whitespace>
     336:	00b4fc63          	bgeu	s1,a1,34e <gettoken+0x3e>
     33a:	0004c583          	lbu	a1,0(s1)
     33e:	854e                	mv	a0,s3
     340:	26d000ef          	jal	dac <strchr>
     344:	c509                	beqz	a0,34e <gettoken+0x3e>
    s++;
     346:	0485                	addi	s1,s1,1
  while (s < es && strchr(whitespace, *s))
     348:	fe9919e3          	bne	s2,s1,33a <gettoken+0x2a>
     34c:	84ca                	mv	s1,s2
  if (q)
     34e:	000a8463          	beqz	s5,356 <gettoken+0x46>
    *q = s;
     352:	009ab023          	sd	s1,0(s5)
  ret = *s;
     356:	0004c783          	lbu	a5,0(s1)
     35a:	00078a9b          	sext.w	s5,a5
  switch (*s) {
     35e:	03c00713          	li	a4,60
     362:	06f76463          	bltu	a4,a5,3ca <gettoken+0xba>
     366:	03a00713          	li	a4,58
     36a:	00f76e63          	bltu	a4,a5,386 <gettoken+0x76>
     36e:	cf89                	beqz	a5,388 <gettoken+0x78>
     370:	02600713          	li	a4,38
     374:	00e78963          	beq	a5,a4,386 <gettoken+0x76>
     378:	fd87879b          	addiw	a5,a5,-40
     37c:	0ff7f793          	zext.b	a5,a5
     380:	4705                	li	a4,1
     382:	06f76b63          	bltu	a4,a5,3f8 <gettoken+0xe8>
  case '(':
  case ')':
  case ';':
  case '&':
  case '<':
    s++;
     386:	0485                	addi	s1,s1,1
    ret = 'a';
    while (s < es && !strchr(whitespace, *s) && !strchr(symbols, *s))
      s++;
    break;
  }
  if (eq)
     388:	000b0463          	beqz	s6,390 <gettoken+0x80>
    *eq = s;
     38c:	009b3023          	sd	s1,0(s6)

  while (s < es && strchr(whitespace, *s))
     390:	00003997          	auipc	s3,0x3
     394:	c7898993          	addi	s3,s3,-904 # 3008 <whitespace>
     398:	0124fc63          	bgeu	s1,s2,3b0 <gettoken+0xa0>
     39c:	0004c583          	lbu	a1,0(s1)
     3a0:	854e                	mv	a0,s3
     3a2:	20b000ef          	jal	dac <strchr>
     3a6:	c509                	beqz	a0,3b0 <gettoken+0xa0>
    s++;
     3a8:	0485                	addi	s1,s1,1
  while (s < es && strchr(whitespace, *s))
     3aa:	fe9919e3          	bne	s2,s1,39c <gettoken+0x8c>
     3ae:	84ca                	mv	s1,s2
  *ps = s;
     3b0:	009a3023          	sd	s1,0(s4)
  return ret;
}
     3b4:	8556                	mv	a0,s5
     3b6:	70e2                	ld	ra,56(sp)
     3b8:	7442                	ld	s0,48(sp)
     3ba:	74a2                	ld	s1,40(sp)
     3bc:	7902                	ld	s2,32(sp)
     3be:	69e2                	ld	s3,24(sp)
     3c0:	6a42                	ld	s4,16(sp)
     3c2:	6aa2                	ld	s5,8(sp)
     3c4:	6b02                	ld	s6,0(sp)
     3c6:	6121                	addi	sp,sp,64
     3c8:	8082                	ret
  switch (*s) {
     3ca:	03e00713          	li	a4,62
     3ce:	02e79163          	bne	a5,a4,3f0 <gettoken+0xe0>
    s++;
     3d2:	00148693          	addi	a3,s1,1
    if (*s == '>') {
     3d6:	0014c703          	lbu	a4,1(s1)
     3da:	03e00793          	li	a5,62
      s++;
     3de:	0489                	addi	s1,s1,2
      ret = '+';
     3e0:	02b00a93          	li	s5,43
    if (*s == '>') {
     3e4:	faf702e3          	beq	a4,a5,388 <gettoken+0x78>
    s++;
     3e8:	84b6                	mv	s1,a3
  ret = *s;
     3ea:	03e00a93          	li	s5,62
     3ee:	bf69                	j	388 <gettoken+0x78>
  switch (*s) {
     3f0:	07c00713          	li	a4,124
     3f4:	f8e789e3          	beq	a5,a4,386 <gettoken+0x76>
    while (s < es && !strchr(whitespace, *s) && !strchr(symbols, *s))
     3f8:	00003997          	auipc	s3,0x3
     3fc:	c1098993          	addi	s3,s3,-1008 # 3008 <whitespace>
     400:	00003a97          	auipc	s5,0x3
     404:	c00a8a93          	addi	s5,s5,-1024 # 3000 <symbols>
     408:	0324fd63          	bgeu	s1,s2,442 <gettoken+0x132>
     40c:	0004c583          	lbu	a1,0(s1)
     410:	854e                	mv	a0,s3
     412:	19b000ef          	jal	dac <strchr>
     416:	e11d                	bnez	a0,43c <gettoken+0x12c>
     418:	0004c583          	lbu	a1,0(s1)
     41c:	8556                	mv	a0,s5
     41e:	18f000ef          	jal	dac <strchr>
     422:	e911                	bnez	a0,436 <gettoken+0x126>
      s++;
     424:	0485                	addi	s1,s1,1
    while (s < es && !strchr(whitespace, *s) && !strchr(symbols, *s))
     426:	fe9913e3          	bne	s2,s1,40c <gettoken+0xfc>
  if (eq)
     42a:	84ca                	mv	s1,s2
    ret = 'a';
     42c:	06100a93          	li	s5,97
  if (eq)
     430:	f40b1ee3          	bnez	s6,38c <gettoken+0x7c>
     434:	bfb5                	j	3b0 <gettoken+0xa0>
    ret = 'a';
     436:	06100a93          	li	s5,97
     43a:	b7b9                	j	388 <gettoken+0x78>
     43c:	06100a93          	li	s5,97
     440:	b7a1                	j	388 <gettoken+0x78>
     442:	06100a93          	li	s5,97
  if (eq)
     446:	f40b13e3          	bnez	s6,38c <gettoken+0x7c>
     44a:	b79d                	j	3b0 <gettoken+0xa0>

000000000000044c <peek>:

int
peek(char **ps, char *es, char *toks)
{
     44c:	7139                	addi	sp,sp,-64
     44e:	fc06                	sd	ra,56(sp)
     450:	f822                	sd	s0,48(sp)
     452:	f426                	sd	s1,40(sp)
     454:	f04a                	sd	s2,32(sp)
     456:	ec4e                	sd	s3,24(sp)
     458:	e852                	sd	s4,16(sp)
     45a:	e456                	sd	s5,8(sp)
     45c:	0080                	addi	s0,sp,64
     45e:	8a2a                	mv	s4,a0
     460:	892e                	mv	s2,a1
     462:	8ab2                	mv	s5,a2
  char *s;

  s = *ps;
     464:	6104                	ld	s1,0(a0)
  while (s < es && strchr(whitespace, *s))
     466:	00003997          	auipc	s3,0x3
     46a:	ba298993          	addi	s3,s3,-1118 # 3008 <whitespace>
     46e:	00b4fc63          	bgeu	s1,a1,486 <peek+0x3a>
     472:	0004c583          	lbu	a1,0(s1)
     476:	854e                	mv	a0,s3
     478:	135000ef          	jal	dac <strchr>
     47c:	c509                	beqz	a0,486 <peek+0x3a>
    s++;
     47e:	0485                	addi	s1,s1,1
  while (s < es && strchr(whitespace, *s))
     480:	fe9919e3          	bne	s2,s1,472 <peek+0x26>
     484:	84ca                	mv	s1,s2
  *ps = s;
     486:	009a3023          	sd	s1,0(s4)
  return *s && strchr(toks, *s);
     48a:	0004c583          	lbu	a1,0(s1)
     48e:	4501                	li	a0,0
     490:	e991                	bnez	a1,4a4 <peek+0x58>
}
     492:	70e2                	ld	ra,56(sp)
     494:	7442                	ld	s0,48(sp)
     496:	74a2                	ld	s1,40(sp)
     498:	7902                	ld	s2,32(sp)
     49a:	69e2                	ld	s3,24(sp)
     49c:	6a42                	ld	s4,16(sp)
     49e:	6aa2                	ld	s5,8(sp)
     4a0:	6121                	addi	sp,sp,64
     4a2:	8082                	ret
  return *s && strchr(toks, *s);
     4a4:	8556                	mv	a0,s5
     4a6:	107000ef          	jal	dac <strchr>
     4aa:	00a03533          	snez	a0,a0
     4ae:	b7d5                	j	492 <peek+0x46>

00000000000004b0 <parseredirs>:
  return cmd;
}

struct cmd *
parseredirs(struct cmd *cmd, char **ps, char *es)
{
     4b0:	711d                	addi	sp,sp,-96
     4b2:	ec86                	sd	ra,88(sp)
     4b4:	e8a2                	sd	s0,80(sp)
     4b6:	e4a6                	sd	s1,72(sp)
     4b8:	e0ca                	sd	s2,64(sp)
     4ba:	fc4e                	sd	s3,56(sp)
     4bc:	f852                	sd	s4,48(sp)
     4be:	f456                	sd	s5,40(sp)
     4c0:	f05a                	sd	s6,32(sp)
     4c2:	ec5e                	sd	s7,24(sp)
     4c4:	1080                	addi	s0,sp,96
     4c6:	8a2a                	mv	s4,a0
     4c8:	89ae                	mv	s3,a1
     4ca:	8932                	mv	s2,a2
  int tok;
  char *q, *eq;

  while (peek(ps, es, "<>")) {
     4cc:	00001a97          	auipc	s5,0x1
     4d0:	154a8a93          	addi	s5,s5,340 # 1620 <malloc+0x170>
    tok = gettoken(ps, es, 0, 0);
    if (gettoken(ps, es, &q, &eq) != 'a')
     4d4:	06100b13          	li	s6,97
      panic("missing file for redirection");
    switch (tok) {
     4d8:	03c00b93          	li	s7,60
  while (peek(ps, es, "<>")) {
     4dc:	a00d                	j	4fe <parseredirs+0x4e>
      panic("missing file for redirection");
     4de:	00001517          	auipc	a0,0x1
     4e2:	12250513          	addi	a0,a0,290 # 1600 <malloc+0x150>
     4e6:	b65ff0ef          	jal	4a <panic>
    case '<':
      cmd = redircmd(cmd, q, eq, O_RDONLY, 0);
     4ea:	4701                	li	a4,0
     4ec:	4681                	li	a3,0
     4ee:	fa043603          	ld	a2,-96(s0)
     4f2:	fa843583          	ld	a1,-88(s0)
     4f6:	8552                	mv	a0,s4
     4f8:	d09ff0ef          	jal	200 <redircmd>
     4fc:	8a2a                	mv	s4,a0
  while (peek(ps, es, "<>")) {
     4fe:	8656                	mv	a2,s5
     500:	85ca                	mv	a1,s2
     502:	854e                	mv	a0,s3
     504:	f49ff0ef          	jal	44c <peek>
     508:	c525                	beqz	a0,570 <parseredirs+0xc0>
    tok = gettoken(ps, es, 0, 0);
     50a:	4681                	li	a3,0
     50c:	4601                	li	a2,0
     50e:	85ca                	mv	a1,s2
     510:	854e                	mv	a0,s3
     512:	dffff0ef          	jal	310 <gettoken>
     516:	84aa                	mv	s1,a0
    if (gettoken(ps, es, &q, &eq) != 'a')
     518:	fa040693          	addi	a3,s0,-96
     51c:	fa840613          	addi	a2,s0,-88
     520:	85ca                	mv	a1,s2
     522:	854e                	mv	a0,s3
     524:	dedff0ef          	jal	310 <gettoken>
     528:	fb651be3          	bne	a0,s6,4de <parseredirs+0x2e>
    switch (tok) {
     52c:	fb748fe3          	beq	s1,s7,4ea <parseredirs+0x3a>
     530:	03e00793          	li	a5,62
     534:	02f48263          	beq	s1,a5,558 <parseredirs+0xa8>
     538:	02b00793          	li	a5,43
     53c:	fcf491e3          	bne	s1,a5,4fe <parseredirs+0x4e>
      break;
    case '>':
      cmd = redircmd(cmd, q, eq, O_WRONLY | O_CREATE | O_TRUNC, 1);
      break;
    case '+': // >>
      cmd = redircmd(cmd, q, eq, O_WRONLY | O_CREATE, 1);
     540:	4705                	li	a4,1
     542:	20100693          	li	a3,513
     546:	fa043603          	ld	a2,-96(s0)
     54a:	fa843583          	ld	a1,-88(s0)
     54e:	8552                	mv	a0,s4
     550:	cb1ff0ef          	jal	200 <redircmd>
     554:	8a2a                	mv	s4,a0
      break;
     556:	b765                	j	4fe <parseredirs+0x4e>
      cmd = redircmd(cmd, q, eq, O_WRONLY | O_CREATE | O_TRUNC, 1);
     558:	4705                	li	a4,1
     55a:	60100693          	li	a3,1537
     55e:	fa043603          	ld	a2,-96(s0)
     562:	fa843583          	ld	a1,-88(s0)
     566:	8552                	mv	a0,s4
     568:	c99ff0ef          	jal	200 <redircmd>
     56c:	8a2a                	mv	s4,a0
      break;
     56e:	bf41                	j	4fe <parseredirs+0x4e>
    }
  }
  return cmd;
}
     570:	8552                	mv	a0,s4
     572:	60e6                	ld	ra,88(sp)
     574:	6446                	ld	s0,80(sp)
     576:	64a6                	ld	s1,72(sp)
     578:	6906                	ld	s2,64(sp)
     57a:	79e2                	ld	s3,56(sp)
     57c:	7a42                	ld	s4,48(sp)
     57e:	7aa2                	ld	s5,40(sp)
     580:	7b02                	ld	s6,32(sp)
     582:	6be2                	ld	s7,24(sp)
     584:	6125                	addi	sp,sp,96
     586:	8082                	ret

0000000000000588 <parseexec>:
  return cmd;
}

struct cmd *
parseexec(char **ps, char *es)
{
     588:	7159                	addi	sp,sp,-112
     58a:	f486                	sd	ra,104(sp)
     58c:	f0a2                	sd	s0,96(sp)
     58e:	eca6                	sd	s1,88(sp)
     590:	e0d2                	sd	s4,64(sp)
     592:	fc56                	sd	s5,56(sp)
     594:	1880                	addi	s0,sp,112
     596:	8a2a                	mv	s4,a0
     598:	8aae                	mv	s5,a1
  char *q, *eq;
  int tok, argc;
  struct execcmd *cmd;
  struct cmd *ret;

  if (peek(ps, es, "("))
     59a:	00001617          	auipc	a2,0x1
     59e:	08e60613          	addi	a2,a2,142 # 1628 <malloc+0x178>
     5a2:	eabff0ef          	jal	44c <peek>
     5a6:	e915                	bnez	a0,5da <parseexec+0x52>
     5a8:	e8ca                	sd	s2,80(sp)
     5aa:	e4ce                	sd	s3,72(sp)
     5ac:	f85a                	sd	s6,48(sp)
     5ae:	f45e                	sd	s7,40(sp)
     5b0:	f062                	sd	s8,32(sp)
     5b2:	ec66                	sd	s9,24(sp)
     5b4:	89aa                	mv	s3,a0
    return parseblock(ps, es);

  ret = execcmd();
     5b6:	c1dff0ef          	jal	1d2 <execcmd>
     5ba:	8c2a                	mv	s8,a0
  cmd = (struct execcmd *)ret;

  argc = 0;
  ret = parseredirs(ret, ps, es);
     5bc:	8656                	mv	a2,s5
     5be:	85d2                	mv	a1,s4
     5c0:	ef1ff0ef          	jal	4b0 <parseredirs>
     5c4:	84aa                	mv	s1,a0
  while (!peek(ps, es, "|)&;")) {
     5c6:	008c0913          	addi	s2,s8,8
     5ca:	00001b17          	auipc	s6,0x1
     5ce:	07eb0b13          	addi	s6,s6,126 # 1648 <malloc+0x198>
    if ((tok = gettoken(ps, es, &q, &eq)) == 0)
      break;
    if (tok != 'a')
     5d2:	06100c93          	li	s9,97
      panic("syntax");
    cmd->argv[argc] = q;
    cmd->eargv[argc] = eq;
    argc++;
    if (argc >= MAXARGS)
     5d6:	4ba9                	li	s7,10
  while (!peek(ps, es, "|)&;")) {
     5d8:	a815                	j	60c <parseexec+0x84>
    return parseblock(ps, es);
     5da:	85d6                	mv	a1,s5
     5dc:	8552                	mv	a0,s4
     5de:	170000ef          	jal	74e <parseblock>
     5e2:	84aa                	mv	s1,a0
    ret = parseredirs(ret, ps, es);
  }
  cmd->argv[argc] = 0;
  cmd->eargv[argc] = 0;
  return ret;
}
     5e4:	8526                	mv	a0,s1
     5e6:	70a6                	ld	ra,104(sp)
     5e8:	7406                	ld	s0,96(sp)
     5ea:	64e6                	ld	s1,88(sp)
     5ec:	6a06                	ld	s4,64(sp)
     5ee:	7ae2                	ld	s5,56(sp)
     5f0:	6165                	addi	sp,sp,112
     5f2:	8082                	ret
      panic("syntax");
     5f4:	00001517          	auipc	a0,0x1
     5f8:	03c50513          	addi	a0,a0,60 # 1630 <malloc+0x180>
     5fc:	a4fff0ef          	jal	4a <panic>
    ret = parseredirs(ret, ps, es);
     600:	8656                	mv	a2,s5
     602:	85d2                	mv	a1,s4
     604:	8526                	mv	a0,s1
     606:	eabff0ef          	jal	4b0 <parseredirs>
     60a:	84aa                	mv	s1,a0
  while (!peek(ps, es, "|)&;")) {
     60c:	865a                	mv	a2,s6
     60e:	85d6                	mv	a1,s5
     610:	8552                	mv	a0,s4
     612:	e3bff0ef          	jal	44c <peek>
     616:	ed15                	bnez	a0,652 <parseexec+0xca>
    if ((tok = gettoken(ps, es, &q, &eq)) == 0)
     618:	f9040693          	addi	a3,s0,-112
     61c:	f9840613          	addi	a2,s0,-104
     620:	85d6                	mv	a1,s5
     622:	8552                	mv	a0,s4
     624:	cedff0ef          	jal	310 <gettoken>
     628:	c50d                	beqz	a0,652 <parseexec+0xca>
    if (tok != 'a')
     62a:	fd9515e3          	bne	a0,s9,5f4 <parseexec+0x6c>
    cmd->argv[argc] = q;
     62e:	f9843783          	ld	a5,-104(s0)
     632:	00f93023          	sd	a5,0(s2)
    cmd->eargv[argc] = eq;
     636:	f9043783          	ld	a5,-112(s0)
     63a:	04f93823          	sd	a5,80(s2)
    argc++;
     63e:	2985                	addiw	s3,s3,1
    if (argc >= MAXARGS)
     640:	0921                	addi	s2,s2,8
     642:	fb799fe3          	bne	s3,s7,600 <parseexec+0x78>
      panic("too many args");
     646:	00001517          	auipc	a0,0x1
     64a:	ff250513          	addi	a0,a0,-14 # 1638 <malloc+0x188>
     64e:	9fdff0ef          	jal	4a <panic>
  cmd->argv[argc] = 0;
     652:	098e                	slli	s3,s3,0x3
     654:	9c4e                	add	s8,s8,s3
     656:	000c3423          	sd	zero,8(s8)
  cmd->eargv[argc] = 0;
     65a:	040c3c23          	sd	zero,88(s8)
     65e:	6946                	ld	s2,80(sp)
     660:	69a6                	ld	s3,72(sp)
     662:	7b42                	ld	s6,48(sp)
     664:	7ba2                	ld	s7,40(sp)
     666:	7c02                	ld	s8,32(sp)
     668:	6ce2                	ld	s9,24(sp)
  return ret;
     66a:	bfad                	j	5e4 <parseexec+0x5c>

000000000000066c <parsepipe>:
{
     66c:	7179                	addi	sp,sp,-48
     66e:	f406                	sd	ra,40(sp)
     670:	f022                	sd	s0,32(sp)
     672:	ec26                	sd	s1,24(sp)
     674:	e84a                	sd	s2,16(sp)
     676:	e44e                	sd	s3,8(sp)
     678:	1800                	addi	s0,sp,48
     67a:	892a                	mv	s2,a0
     67c:	89ae                	mv	s3,a1
  cmd = parseexec(ps, es);
     67e:	f0bff0ef          	jal	588 <parseexec>
     682:	84aa                	mv	s1,a0
  if (peek(ps, es, "|")) {
     684:	00001617          	auipc	a2,0x1
     688:	fcc60613          	addi	a2,a2,-52 # 1650 <malloc+0x1a0>
     68c:	85ce                	mv	a1,s3
     68e:	854a                	mv	a0,s2
     690:	dbdff0ef          	jal	44c <peek>
     694:	e909                	bnez	a0,6a6 <parsepipe+0x3a>
}
     696:	8526                	mv	a0,s1
     698:	70a2                	ld	ra,40(sp)
     69a:	7402                	ld	s0,32(sp)
     69c:	64e2                	ld	s1,24(sp)
     69e:	6942                	ld	s2,16(sp)
     6a0:	69a2                	ld	s3,8(sp)
     6a2:	6145                	addi	sp,sp,48
     6a4:	8082                	ret
    gettoken(ps, es, 0, 0);
     6a6:	4681                	li	a3,0
     6a8:	4601                	li	a2,0
     6aa:	85ce                	mv	a1,s3
     6ac:	854a                	mv	a0,s2
     6ae:	c63ff0ef          	jal	310 <gettoken>
    cmd = pipecmd(cmd, parsepipe(ps, es));
     6b2:	85ce                	mv	a1,s3
     6b4:	854a                	mv	a0,s2
     6b6:	fb7ff0ef          	jal	66c <parsepipe>
     6ba:	85aa                	mv	a1,a0
     6bc:	8526                	mv	a0,s1
     6be:	ba3ff0ef          	jal	260 <pipecmd>
     6c2:	84aa                	mv	s1,a0
  return cmd;
     6c4:	bfc9                	j	696 <parsepipe+0x2a>

00000000000006c6 <parseline>:
{
     6c6:	7179                	addi	sp,sp,-48
     6c8:	f406                	sd	ra,40(sp)
     6ca:	f022                	sd	s0,32(sp)
     6cc:	ec26                	sd	s1,24(sp)
     6ce:	e84a                	sd	s2,16(sp)
     6d0:	e44e                	sd	s3,8(sp)
     6d2:	e052                	sd	s4,0(sp)
     6d4:	1800                	addi	s0,sp,48
     6d6:	892a                	mv	s2,a0
     6d8:	89ae                	mv	s3,a1
  cmd = parsepipe(ps, es);
     6da:	f93ff0ef          	jal	66c <parsepipe>
     6de:	84aa                	mv	s1,a0
  while (peek(ps, es, "&")) {
     6e0:	00001a17          	auipc	s4,0x1
     6e4:	f78a0a13          	addi	s4,s4,-136 # 1658 <malloc+0x1a8>
     6e8:	a819                	j	6fe <parseline+0x38>
    gettoken(ps, es, 0, 0);
     6ea:	4681                	li	a3,0
     6ec:	4601                	li	a2,0
     6ee:	85ce                	mv	a1,s3
     6f0:	854a                	mv	a0,s2
     6f2:	c1fff0ef          	jal	310 <gettoken>
    cmd = backcmd(cmd);
     6f6:	8526                	mv	a0,s1
     6f8:	be5ff0ef          	jal	2dc <backcmd>
     6fc:	84aa                	mv	s1,a0
  while (peek(ps, es, "&")) {
     6fe:	8652                	mv	a2,s4
     700:	85ce                	mv	a1,s3
     702:	854a                	mv	a0,s2
     704:	d49ff0ef          	jal	44c <peek>
     708:	f16d                	bnez	a0,6ea <parseline+0x24>
  if (peek(ps, es, ";")) {
     70a:	00001617          	auipc	a2,0x1
     70e:	f5660613          	addi	a2,a2,-170 # 1660 <malloc+0x1b0>
     712:	85ce                	mv	a1,s3
     714:	854a                	mv	a0,s2
     716:	d37ff0ef          	jal	44c <peek>
     71a:	e911                	bnez	a0,72e <parseline+0x68>
}
     71c:	8526                	mv	a0,s1
     71e:	70a2                	ld	ra,40(sp)
     720:	7402                	ld	s0,32(sp)
     722:	64e2                	ld	s1,24(sp)
     724:	6942                	ld	s2,16(sp)
     726:	69a2                	ld	s3,8(sp)
     728:	6a02                	ld	s4,0(sp)
     72a:	6145                	addi	sp,sp,48
     72c:	8082                	ret
    gettoken(ps, es, 0, 0);
     72e:	4681                	li	a3,0
     730:	4601                	li	a2,0
     732:	85ce                	mv	a1,s3
     734:	854a                	mv	a0,s2
     736:	bdbff0ef          	jal	310 <gettoken>
    cmd = listcmd(cmd, parseline(ps, es));
     73a:	85ce                	mv	a1,s3
     73c:	854a                	mv	a0,s2
     73e:	f89ff0ef          	jal	6c6 <parseline>
     742:	85aa                	mv	a1,a0
     744:	8526                	mv	a0,s1
     746:	b59ff0ef          	jal	29e <listcmd>
     74a:	84aa                	mv	s1,a0
  return cmd;
     74c:	bfc1                	j	71c <parseline+0x56>

000000000000074e <parseblock>:
{
     74e:	7179                	addi	sp,sp,-48
     750:	f406                	sd	ra,40(sp)
     752:	f022                	sd	s0,32(sp)
     754:	ec26                	sd	s1,24(sp)
     756:	e84a                	sd	s2,16(sp)
     758:	e44e                	sd	s3,8(sp)
     75a:	1800                	addi	s0,sp,48
     75c:	84aa                	mv	s1,a0
     75e:	892e                	mv	s2,a1
  if (!peek(ps, es, "("))
     760:	00001617          	auipc	a2,0x1
     764:	ec860613          	addi	a2,a2,-312 # 1628 <malloc+0x178>
     768:	ce5ff0ef          	jal	44c <peek>
     76c:	c539                	beqz	a0,7ba <parseblock+0x6c>
  gettoken(ps, es, 0, 0);
     76e:	4681                	li	a3,0
     770:	4601                	li	a2,0
     772:	85ca                	mv	a1,s2
     774:	8526                	mv	a0,s1
     776:	b9bff0ef          	jal	310 <gettoken>
  cmd = parseline(ps, es);
     77a:	85ca                	mv	a1,s2
     77c:	8526                	mv	a0,s1
     77e:	f49ff0ef          	jal	6c6 <parseline>
     782:	89aa                	mv	s3,a0
  if (!peek(ps, es, ")"))
     784:	00001617          	auipc	a2,0x1
     788:	ef460613          	addi	a2,a2,-268 # 1678 <malloc+0x1c8>
     78c:	85ca                	mv	a1,s2
     78e:	8526                	mv	a0,s1
     790:	cbdff0ef          	jal	44c <peek>
     794:	c90d                	beqz	a0,7c6 <parseblock+0x78>
  gettoken(ps, es, 0, 0);
     796:	4681                	li	a3,0
     798:	4601                	li	a2,0
     79a:	85ca                	mv	a1,s2
     79c:	8526                	mv	a0,s1
     79e:	b73ff0ef          	jal	310 <gettoken>
  cmd = parseredirs(cmd, ps, es);
     7a2:	864a                	mv	a2,s2
     7a4:	85a6                	mv	a1,s1
     7a6:	854e                	mv	a0,s3
     7a8:	d09ff0ef          	jal	4b0 <parseredirs>
}
     7ac:	70a2                	ld	ra,40(sp)
     7ae:	7402                	ld	s0,32(sp)
     7b0:	64e2                	ld	s1,24(sp)
     7b2:	6942                	ld	s2,16(sp)
     7b4:	69a2                	ld	s3,8(sp)
     7b6:	6145                	addi	sp,sp,48
     7b8:	8082                	ret
    panic("parseblock");
     7ba:	00001517          	auipc	a0,0x1
     7be:	eae50513          	addi	a0,a0,-338 # 1668 <malloc+0x1b8>
     7c2:	889ff0ef          	jal	4a <panic>
    panic("syntax - missing )");
     7c6:	00001517          	auipc	a0,0x1
     7ca:	eba50513          	addi	a0,a0,-326 # 1680 <malloc+0x1d0>
     7ce:	87dff0ef          	jal	4a <panic>

00000000000007d2 <nulterminate>:

// NUL-terminate all the counted strings.
struct cmd *
nulterminate(struct cmd *cmd)
{
     7d2:	1101                	addi	sp,sp,-32
     7d4:	ec06                	sd	ra,24(sp)
     7d6:	e822                	sd	s0,16(sp)
     7d8:	e426                	sd	s1,8(sp)
     7da:	1000                	addi	s0,sp,32
     7dc:	84aa                	mv	s1,a0
  struct execcmd *ecmd;
  struct listcmd *lcmd;
  struct pipecmd *pcmd;
  struct redircmd *rcmd;

  if (cmd == 0)
     7de:	c131                	beqz	a0,822 <nulterminate+0x50>
    return 0;

  switch (cmd->type) {
     7e0:	4118                	lw	a4,0(a0)
     7e2:	4795                	li	a5,5
     7e4:	02e7ef63          	bltu	a5,a4,822 <nulterminate+0x50>
     7e8:	00056783          	lwu	a5,0(a0)
     7ec:	078a                	slli	a5,a5,0x2
     7ee:	00001717          	auipc	a4,0x1
     7f2:	ef270713          	addi	a4,a4,-270 # 16e0 <malloc+0x230>
     7f6:	97ba                	add	a5,a5,a4
     7f8:	439c                	lw	a5,0(a5)
     7fa:	97ba                	add	a5,a5,a4
     7fc:	8782                	jr	a5
  case EXEC:
    ecmd = (struct execcmd *)cmd;
    for (i = 0; ecmd->argv[i]; i++)
     7fe:	651c                	ld	a5,8(a0)
     800:	c38d                	beqz	a5,822 <nulterminate+0x50>
     802:	01050793          	addi	a5,a0,16
      *ecmd->eargv[i] = 0;
     806:	67b8                	ld	a4,72(a5)
     808:	00070023          	sb	zero,0(a4)
    for (i = 0; ecmd->argv[i]; i++)
     80c:	07a1                	addi	a5,a5,8
     80e:	ff87b703          	ld	a4,-8(a5)
     812:	fb75                	bnez	a4,806 <nulterminate+0x34>
     814:	a039                	j	822 <nulterminate+0x50>
    break;

  case REDIR:
    rcmd = (struct redircmd *)cmd;
    nulterminate(rcmd->cmd);
     816:	6508                	ld	a0,8(a0)
     818:	fbbff0ef          	jal	7d2 <nulterminate>
    *rcmd->efile = 0;
     81c:	6c9c                	ld	a5,24(s1)
     81e:	00078023          	sb	zero,0(a5)
    bcmd = (struct backcmd *)cmd;
    nulterminate(bcmd->cmd);
    break;
  }
  return cmd;
}
     822:	8526                	mv	a0,s1
     824:	60e2                	ld	ra,24(sp)
     826:	6442                	ld	s0,16(sp)
     828:	64a2                	ld	s1,8(sp)
     82a:	6105                	addi	sp,sp,32
     82c:	8082                	ret
    nulterminate(pcmd->left);
     82e:	6508                	ld	a0,8(a0)
     830:	fa3ff0ef          	jal	7d2 <nulterminate>
    nulterminate(pcmd->right);
     834:	6888                	ld	a0,16(s1)
     836:	f9dff0ef          	jal	7d2 <nulterminate>
    break;
     83a:	b7e5                	j	822 <nulterminate+0x50>
    nulterminate(lcmd->left);
     83c:	6508                	ld	a0,8(a0)
     83e:	f95ff0ef          	jal	7d2 <nulterminate>
    nulterminate(lcmd->right);
     842:	6888                	ld	a0,16(s1)
     844:	f8fff0ef          	jal	7d2 <nulterminate>
    break;
     848:	bfe9                	j	822 <nulterminate+0x50>
    nulterminate(bcmd->cmd);
     84a:	6508                	ld	a0,8(a0)
     84c:	f87ff0ef          	jal	7d2 <nulterminate>
    break;
     850:	bfc9                	j	822 <nulterminate+0x50>

0000000000000852 <parsecmd>:
{
     852:	7179                	addi	sp,sp,-48
     854:	f406                	sd	ra,40(sp)
     856:	f022                	sd	s0,32(sp)
     858:	ec26                	sd	s1,24(sp)
     85a:	e84a                	sd	s2,16(sp)
     85c:	1800                	addi	s0,sp,48
     85e:	fca43c23          	sd	a0,-40(s0)
  es = s + strlen(s);
     862:	84aa                	mv	s1,a0
     864:	4fc000ef          	jal	d60 <strlen>
     868:	1502                	slli	a0,a0,0x20
     86a:	9101                	srli	a0,a0,0x20
     86c:	94aa                	add	s1,s1,a0
  cmd = parseline(&s, es);
     86e:	85a6                	mv	a1,s1
     870:	fd840513          	addi	a0,s0,-40
     874:	e53ff0ef          	jal	6c6 <parseline>
     878:	892a                	mv	s2,a0
  peek(&s, es, "");
     87a:	00001617          	auipc	a2,0x1
     87e:	d3e60613          	addi	a2,a2,-706 # 15b8 <malloc+0x108>
     882:	85a6                	mv	a1,s1
     884:	fd840513          	addi	a0,s0,-40
     888:	bc5ff0ef          	jal	44c <peek>
  if (s != es) {
     88c:	fd843603          	ld	a2,-40(s0)
     890:	00961c63          	bne	a2,s1,8a8 <parsecmd+0x56>
  nulterminate(cmd);
     894:	854a                	mv	a0,s2
     896:	f3dff0ef          	jal	7d2 <nulterminate>
}
     89a:	854a                	mv	a0,s2
     89c:	70a2                	ld	ra,40(sp)
     89e:	7402                	ld	s0,32(sp)
     8a0:	64e2                	ld	s1,24(sp)
     8a2:	6942                	ld	s2,16(sp)
     8a4:	6145                	addi	sp,sp,48
     8a6:	8082                	ret
    fprintf(2, "leftovers: %s\n", s);
     8a8:	00001597          	auipc	a1,0x1
     8ac:	df058593          	addi	a1,a1,-528 # 1698 <malloc+0x1e8>
     8b0:	4509                	li	a0,2
     8b2:	321000ef          	jal	13d2 <fprintf>
    panic("syntax");
     8b6:	00001517          	auipc	a0,0x1
     8ba:	d7a50513          	addi	a0,a0,-646 # 1630 <malloc+0x180>
     8be:	f8cff0ef          	jal	4a <panic>

00000000000008c2 <main>:
{
     8c2:	7139                	addi	sp,sp,-64
     8c4:	fc06                	sd	ra,56(sp)
     8c6:	f822                	sd	s0,48(sp)
     8c8:	f426                	sd	s1,40(sp)
     8ca:	f04a                	sd	s2,32(sp)
     8cc:	ec4e                	sd	s3,24(sp)
     8ce:	e852                	sd	s4,16(sp)
     8d0:	e456                	sd	s5,8(sp)
     8d2:	e05a                	sd	s6,0(sp)
     8d4:	0080                	addi	s0,sp,64
  while ((fd = open("console", O_RDWR)) >= 0) {
     8d6:	00001497          	auipc	s1,0x1
     8da:	dd248493          	addi	s1,s1,-558 # 16a8 <malloc+0x1f8>
     8de:	4589                	li	a1,2
     8e0:	8526                	mv	a0,s1
     8e2:	6fa000ef          	jal	fdc <open>
     8e6:	00054763          	bltz	a0,8f4 <main+0x32>
    if (fd >= 3) {
     8ea:	4789                	li	a5,2
     8ec:	fea7d9e3          	bge	a5,a0,8de <main+0x1c>
      close(fd);
     8f0:	6d4000ef          	jal	fc4 <close>
  while (getcmd(buf, sizeof(buf)) >= 0) {
     8f4:	00002a17          	auipc	s4,0x2
     8f8:	72ca0a13          	addi	s4,s4,1836 # 3020 <buf.0>
    while (*cmd == ' ' || *cmd == '\t')
     8fc:	02000913          	li	s2,32
     900:	49a5                	li	s3,9
    if (*cmd == '\n') // is a blank command
     902:	4aa9                	li	s5,10
    if (cmd[0] == 'c' && cmd[1] == 'd' && cmd[2] == ' ') {
     904:	06300b13          	li	s6,99
     908:	a805                	j	938 <main+0x76>
      cmd++;
     90a:	0485                	addi	s1,s1,1
    while (*cmd == ' ' || *cmd == '\t')
     90c:	0004c783          	lbu	a5,0(s1)
     910:	ff278de3          	beq	a5,s2,90a <main+0x48>
     914:	ff378be3          	beq	a5,s3,90a <main+0x48>
    if (*cmd == '\n') // is a blank command
     918:	03578063          	beq	a5,s5,938 <main+0x76>
    if (cmd[0] == 'c' && cmd[1] == 'd' && cmd[2] == ' ') {
     91c:	01679863          	bne	a5,s6,92c <main+0x6a>
     920:	0014c703          	lbu	a4,1(s1)
     924:	06400793          	li	a5,100
     928:	02f70463          	beq	a4,a5,950 <main+0x8e>
      if (fork1() == 0)
     92c:	f3cff0ef          	jal	68 <fork1>
     930:	cd29                	beqz	a0,98a <main+0xc8>
      wait(0);
     932:	4501                	li	a0,0
     934:	670000ef          	jal	fa4 <wait>
  while (getcmd(buf, sizeof(buf)) >= 0) {
     938:	06400593          	li	a1,100
     93c:	8552                	mv	a0,s4
     93e:	ec2ff0ef          	jal	0 <getcmd>
     942:	04054963          	bltz	a0,994 <main+0xd2>
    char *cmd = buf;
     946:	00002497          	auipc	s1,0x2
     94a:	6da48493          	addi	s1,s1,1754 # 3020 <buf.0>
     94e:	bf7d                	j	90c <main+0x4a>
    if (cmd[0] == 'c' && cmd[1] == 'd' && cmd[2] == ' ') {
     950:	0024c783          	lbu	a5,2(s1)
     954:	fd279ce3          	bne	a5,s2,92c <main+0x6a>
      cmd[strlen(cmd) - 1] = 0; // chop \n
     958:	8526                	mv	a0,s1
     95a:	406000ef          	jal	d60 <strlen>
     95e:	fff5079b          	addiw	a5,a0,-1
     962:	1782                	slli	a5,a5,0x20
     964:	9381                	srli	a5,a5,0x20
     966:	97a6                	add	a5,a5,s1
     968:	00078023          	sb	zero,0(a5)
      if (chdir(cmd + 3) < 0)
     96c:	048d                	addi	s1,s1,3
     96e:	8526                	mv	a0,s1
     970:	69c000ef          	jal	100c <chdir>
     974:	fc0552e3          	bgez	a0,938 <main+0x76>
        fprintf(2, "cannot cd %s\n", cmd + 3);
     978:	8626                	mv	a2,s1
     97a:	00001597          	auipc	a1,0x1
     97e:	d3658593          	addi	a1,a1,-714 # 16b0 <malloc+0x200>
     982:	4509                	li	a0,2
     984:	24f000ef          	jal	13d2 <fprintf>
     988:	bf45                	j	938 <main+0x76>
        runcmd(parsecmd(cmd));
     98a:	8526                	mv	a0,s1
     98c:	ec7ff0ef          	jal	852 <parsecmd>
     990:	efeff0ef          	jal	8e <runcmd>
  exit(0);
     994:	4501                	li	a0,0
     996:	606000ef          	jal	f9c <exit>

000000000000099a <thread_init>:
  thread_exit();
}

void
thread_init(void)
{
     99a:	1141                	addi	sp,sp,-16
     99c:	e422                	sd	s0,8(sp)
     99e:	0800                	addi	s0,sp,16
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
     9a0:	00004797          	auipc	a5,0x4
     9a4:	7607a823          	sw	zero,1904(a5) # 5110 <threads+0x2088>
     9a8:	00006797          	auipc	a5,0x6
     9ac:	7e07a823          	sw	zero,2032(a5) # 7198 <threads+0x4110>
     9b0:	00009797          	auipc	a5,0x9
     9b4:	8607a823          	sw	zero,-1936(a5) # 9220 <threads+0x6198>
     9b8:	0000b797          	auipc	a5,0xb
     9bc:	8e07a823          	sw	zero,-1808(a5) # b2a8 <threads+0x8220>
     9c0:	0000d797          	auipc	a5,0xd
     9c4:	9607a823          	sw	zero,-1680(a5) # d330 <threads+0xa2a8>
     9c8:	0000f797          	auipc	a5,0xf
     9cc:	9e07a823          	sw	zero,-1552(a5) # f3b8 <threads+0xc330>
     9d0:	00011797          	auipc	a5,0x11
     9d4:	a607a823          	sw	zero,-1424(a5) # 11440 <threads+0xe3b8>
  }
  threads[0].state = T_RUNNING;
     9d8:	4785                	li	a5,1
     9da:	00002717          	auipc	a4,0x2
     9de:	6af72723          	sw	a5,1710(a4) # 3088 <threads>
  current_tid = 0;
     9e2:	00002797          	auipc	a5,0x2
     9e6:	6207a723          	sw	zero,1582(a5) # 3010 <current_tid>
}
     9ea:	6422                	ld	s0,8(sp)
     9ec:	0141                	addi	sp,sp,16
     9ee:	8082                	ret

00000000000009f0 <thread_self>:

int
thread_self(void)
{
     9f0:	1141                	addi	sp,sp,-16
     9f2:	e422                	sd	s0,8(sp)
     9f4:	0800                	addi	s0,sp,16
  return current_tid;
}
     9f6:	00002517          	auipc	a0,0x2
     9fa:	61a52503          	lw	a0,1562(a0) # 3010 <current_tid>
     9fe:	6422                	ld	s0,8(sp)
     a00:	0141                	addi	sp,sp,16
     a02:	8082                	ret

0000000000000a04 <thread_create>:

int
thread_create(void (*fn)(void *), void *arg)
{
     a04:	7139                	addi	sp,sp,-64
     a06:	fc06                	sd	ra,56(sp)
     a08:	f822                	sd	s0,48(sp)
     a0a:	f426                	sd	s1,40(sp)
     a0c:	f04a                	sd	s2,32(sp)
     a0e:	ec4e                	sd	s3,24(sp)
     a10:	e852                	sd	s4,16(sp)
     a12:	e456                	sd	s5,8(sp)
     a14:	e05a                	sd	s6,0(sp)
     a16:	0080                	addi	s0,sp,64
     a18:	8aaa                	mv	s5,a0
     a1a:	8b2e                	mv	s6,a1
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
     a1c:	00004797          	auipc	a5,0x4
     a20:	6f478793          	addi	a5,a5,1780 # 5110 <threads+0x2088>
     a24:	4485                	li	s1,1
     a26:	6689                	lui	a3,0x2
     a28:	08868693          	addi	a3,a3,136 # 2088 <digits+0x990>
     a2c:	4621                	li	a2,8
    if (threads[i].state == T_FREE) {
     a2e:	4398                	lw	a4,0(a5)
     a30:	c719                	beqz	a4,a3e <thread_create+0x3a>
  for (int i = 1; i < MAX_THREAD; i++) {
     a32:	2485                	addiw	s1,s1,1
     a34:	97b6                	add	a5,a5,a3
     a36:	fec49ce3          	bne	s1,a2,a2e <thread_create+0x2a>
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
     a3a:	54fd                	li	s1,-1
     a3c:	a0b9                	j	a8a <thread_create+0x86>
  if (tid < 0) {
     a3e:	0604c163          	bltz	s1,aa0 <thread_create+0x9c>
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
     a42:	6989                	lui	s3,0x2
     a44:	08898993          	addi	s3,s3,136 # 2088 <digits+0x990>
     a48:	03348933          	mul	s2,s1,s3
     a4c:	00890513          	addi	a0,s2,8
     a50:	00002a17          	auipc	s4,0x2
     a54:	638a0a13          	addi	s4,s4,1592 # 3088 <threads>
     a58:	07000613          	li	a2,112
     a5c:	4581                	li	a1,0
     a5e:	9552                	add	a0,a0,s4
     a60:	32a000ef          	jal	d8a <memset>
  t->fn = fn;
     a64:	012a07b3          	add	a5,s4,s2
     a68:	0757bc23          	sd	s5,120(a5)
  t->arg = arg;
     a6c:	0967b023          	sd	s6,128(a5)

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
     a70:	994e                	add	s2,s2,s3
     a72:	9952                	add	s2,s2,s4
  sp &= ~0xFUL;
     a74:	ff097913          	andi	s2,s2,-16

  t->ctx.sp = sp;
     a78:	0127b823          	sd	s2,16(a5)
  t->ctx.ra = (uint64)thread_entry;
     a7c:	00000717          	auipc	a4,0x0
     a80:	12070713          	addi	a4,a4,288 # b9c <thread_entry>
     a84:	e798                	sd	a4,8(a5)
  t->state = T_RUNNABLE;
     a86:	4709                	li	a4,2
     a88:	c398                	sw	a4,0(a5)

  return tid;
}
     a8a:	8526                	mv	a0,s1
     a8c:	70e2                	ld	ra,56(sp)
     a8e:	7442                	ld	s0,48(sp)
     a90:	74a2                	ld	s1,40(sp)
     a92:	7902                	ld	s2,32(sp)
     a94:	69e2                	ld	s3,24(sp)
     a96:	6a42                	ld	s4,16(sp)
     a98:	6aa2                	ld	s5,8(sp)
     a9a:	6b02                	ld	s6,0(sp)
     a9c:	6121                	addi	sp,sp,64
     a9e:	8082                	ret
    return -1;
     aa0:	54fd                	li	s1,-1
     aa2:	b7e5                	j	a8a <thread_create+0x86>

0000000000000aa4 <thread_yield>:
void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
     aa4:	00002817          	auipc	a6,0x2
     aa8:	56c82803          	lw	a6,1388(a6) # 3010 <current_tid>
     aac:	0018071b          	addiw	a4,a6,1
     ab0:	0088031b          	addiw	t1,a6,8
    if (threads[cand].state == T_RUNNABLE) {
     ab4:	00002897          	auipc	a7,0x2
     ab8:	5d488893          	addi	a7,a7,1492 # 3088 <threads>
     abc:	6609                	lui	a2,0x2
     abe:	08860613          	addi	a2,a2,136 # 2088 <digits+0x990>
     ac2:	4509                	li	a0,2
    int cand = (current_tid + i) % MAX_THREAD;
     ac4:	41f7569b          	sraiw	a3,a4,0x1f
     ac8:	01d6d69b          	srliw	a3,a3,0x1d
     acc:	00e687bb          	addw	a5,a3,a4
     ad0:	8b9d                	andi	a5,a5,7
     ad2:	9f95                	subw	a5,a5,a3
     ad4:	0007859b          	sext.w	a1,a5
    if (threads[cand].state == T_RUNNABLE) {
     ad8:	02c586b3          	mul	a3,a1,a2
     adc:	96c6                	add	a3,a3,a7
     ade:	4294                	lw	a3,0(a3)
     ae0:	00a68663          	beq	a3,a0,aec <thread_yield+0x48>
  for (int i = 1; i < MAX_THREAD; i++) {
     ae4:	2705                	addiw	a4,a4,1
     ae6:	fc671fe3          	bne	a4,t1,ac4 <thread_yield+0x20>
     aea:	8082                	ret
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
     aec:	0605ce63          	bltz	a1,b68 <thread_yield+0xc4>
{
     af0:	1141                	addi	sp,sp,-16
     af2:	e406                	sd	ra,8(sp)
     af4:	e022                	sd	s0,0(sp)
     af6:	0800                	addi	s0,sp,16
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
     af8:	6709                	lui	a4,0x2
     afa:	08870713          	addi	a4,a4,136 # 2088 <digits+0x990>
     afe:	02e80733          	mul	a4,a6,a4
     b02:	00002697          	auipc	a3,0x2
     b06:	58668693          	addi	a3,a3,1414 # 3088 <threads>
     b0a:	9736                	add	a4,a4,a3
     b0c:	4314                	lw	a3,0(a4)
     b0e:	4705                	li	a4,1
     b10:	02e68f63          	beq	a3,a4,b4e <thread_yield+0xaa>
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
     b14:	00002517          	auipc	a0,0x2
     b18:	57450513          	addi	a0,a0,1396 # 3088 <threads>
     b1c:	6709                	lui	a4,0x2
     b1e:	08870713          	addi	a4,a4,136 # 2088 <digits+0x990>
     b22:	02e585b3          	mul	a1,a1,a4
     b26:	00b506b3          	add	a3,a0,a1
     b2a:	4605                	li	a2,1
     b2c:	c290                	sw	a2,0(a3)
  current_tid = next;
     b2e:	00002697          	auipc	a3,0x2
     b32:	4ef6a123          	sw	a5,1250(a3) # 3010 <current_tid>

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
     b36:	05a1                	addi	a1,a1,8
     b38:	02e80833          	mul	a6,a6,a4
     b3c:	0821                	addi	a6,a6,8
     b3e:	95aa                	add	a1,a1,a0
     b40:	9542                	add	a0,a0,a6
     b42:	15c000ef          	jal	c9e <thread_switch>
}
     b46:	60a2                	ld	ra,8(sp)
     b48:	6402                	ld	s0,0(sp)
     b4a:	0141                	addi	sp,sp,16
     b4c:	8082                	ret
    threads[prev].state = T_RUNNABLE;
     b4e:	6709                	lui	a4,0x2
     b50:	08870713          	addi	a4,a4,136 # 2088 <digits+0x990>
     b54:	02e80733          	mul	a4,a6,a4
     b58:	00002697          	auipc	a3,0x2
     b5c:	53068693          	addi	a3,a3,1328 # 3088 <threads>
     b60:	9736                	add	a4,a4,a3
     b62:	4689                	li	a3,2
     b64:	c314                	sw	a3,0(a4)
     b66:	b77d                	j	b14 <thread_yield+0x70>
     b68:	8082                	ret

0000000000000b6a <thread_exit>:

void
thread_exit(void)
{
     b6a:	1141                	addi	sp,sp,-16
     b6c:	e406                	sd	ra,8(sp)
     b6e:	e022                	sd	s0,0(sp)
     b70:	0800                	addi	s0,sp,16
  threads[current_tid].state = T_EXITED;
     b72:	00002717          	auipc	a4,0x2
     b76:	49e72703          	lw	a4,1182(a4) # 3010 <current_tid>
     b7a:	6789                	lui	a5,0x2
     b7c:	08878793          	addi	a5,a5,136 # 2088 <digits+0x990>
     b80:	02f70733          	mul	a4,a4,a5
     b84:	00002797          	auipc	a5,0x2
     b88:	50478793          	addi	a5,a5,1284 # 3088 <threads>
     b8c:	97ba                	add	a5,a5,a4
     b8e:	470d                	li	a4,3
     b90:	c398                	sw	a4,0(a5)
  thread_yield();
     b92:	f13ff0ef          	jal	aa4 <thread_yield>

  // If no runnable threads remain, terminate process
  exit(0);
     b96:	4501                	li	a0,0
     b98:	404000ef          	jal	f9c <exit>

0000000000000b9c <thread_entry>:
{
     b9c:	1141                	addi	sp,sp,-16
     b9e:	e406                	sd	ra,8(sp)
     ba0:	e022                	sd	s0,0(sp)
     ba2:	0800                	addi	s0,sp,16
  struct thread *t = &threads[current_tid];
     ba4:	00002717          	auipc	a4,0x2
     ba8:	46c72703          	lw	a4,1132(a4) # 3010 <current_tid>
  t->fn(t->arg);
     bac:	6789                	lui	a5,0x2
     bae:	08878793          	addi	a5,a5,136 # 2088 <digits+0x990>
     bb2:	02f70733          	mul	a4,a4,a5
     bb6:	00002797          	auipc	a5,0x2
     bba:	4d278793          	addi	a5,a5,1234 # 3088 <threads>
     bbe:	97ba                	add	a5,a5,a4
     bc0:	7fb8                	ld	a4,120(a5)
     bc2:	63c8                	ld	a0,128(a5)
     bc4:	9702                	jalr	a4
  thread_exit();
     bc6:	fa5ff0ef          	jal	b6a <thread_exit>

0000000000000bca <thread_join>:
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
     bca:	479d                	li	a5,7
     bcc:	08a7e363          	bltu	a5,a0,c52 <thread_join+0x88>
{
     bd0:	7179                	addi	sp,sp,-48
     bd2:	f406                	sd	ra,40(sp)
     bd4:	f022                	sd	s0,32(sp)
     bd6:	e44e                	sd	s3,8(sp)
     bd8:	1800                	addi	s0,sp,48
     bda:	89aa                	mv	s3,a0
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
     bdc:	00002797          	auipc	a5,0x2
     be0:	4347a783          	lw	a5,1076(a5) # 3010 <current_tid>
     be4:	06a78963          	beq	a5,a0,c56 <thread_join+0x8c>
    return -1;
  }
  if (threads[tid].state == T_FREE) {
     be8:	6789                	lui	a5,0x2
     bea:	08878793          	addi	a5,a5,136 # 2088 <digits+0x990>
     bee:	02f507b3          	mul	a5,a0,a5
     bf2:	00002717          	auipc	a4,0x2
     bf6:	49670713          	addi	a4,a4,1174 # 3088 <threads>
     bfa:	97ba                	add	a5,a5,a4
     bfc:	439c                	lw	a5,0(a5)
     bfe:	cfb1                	beqz	a5,c5a <thread_join+0x90>
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
     c00:	470d                	li	a4,3
     c02:	02e78663          	beq	a5,a4,c2e <thread_join+0x64>
     c06:	ec26                	sd	s1,24(sp)
     c08:	e84a                	sd	s2,16(sp)
     c0a:	6789                	lui	a5,0x2
     c0c:	08878793          	addi	a5,a5,136 # 2088 <digits+0x990>
     c10:	02f507b3          	mul	a5,a0,a5
     c14:	00002497          	auipc	s1,0x2
     c18:	47448493          	addi	s1,s1,1140 # 3088 <threads>
     c1c:	94be                	add	s1,s1,a5
     c1e:	490d                	li	s2,3
    thread_yield();
     c20:	e85ff0ef          	jal	aa4 <thread_yield>
  while (threads[tid].state != T_EXITED) {
     c24:	409c                	lw	a5,0(s1)
     c26:	ff279de3          	bne	a5,s2,c20 <thread_join+0x56>
     c2a:	64e2                	ld	s1,24(sp)
     c2c:	6942                	ld	s2,16(sp)
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
     c2e:	6789                	lui	a5,0x2
     c30:	08878793          	addi	a5,a5,136 # 2088 <digits+0x990>
     c34:	02f989b3          	mul	s3,s3,a5
     c38:	00002797          	auipc	a5,0x2
     c3c:	45078793          	addi	a5,a5,1104 # 3088 <threads>
     c40:	97ce                	add	a5,a5,s3
     c42:	0007a023          	sw	zero,0(a5)
  return 0;
     c46:	4501                	li	a0,0
}
     c48:	70a2                	ld	ra,40(sp)
     c4a:	7402                	ld	s0,32(sp)
     c4c:	69a2                	ld	s3,8(sp)
     c4e:	6145                	addi	sp,sp,48
     c50:	8082                	ret
    return -1;
     c52:	557d                	li	a0,-1
}
     c54:	8082                	ret
    return -1;
     c56:	557d                	li	a0,-1
     c58:	bfc5                	j	c48 <thread_join+0x7e>
    return -1;
     c5a:	557d                	li	a0,-1
     c5c:	b7f5                	j	c48 <thread_join+0x7e>

0000000000000c5e <mutex_lock>:

void
mutex_lock(struct mutex *m)
{
     c5e:	1101                	addi	sp,sp,-32
     c60:	ec06                	sd	ra,24(sp)
     c62:	e822                	sd	s0,16(sp)
     c64:	e426                	sd	s1,8(sp)
     c66:	e04a                	sd	s2,0(sp)
     c68:	1000                	addi	s0,sp,32
     c6a:	84aa                	mv	s1,a0
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
     c6c:	4905                	li	s2,1
     c6e:	a019                	j	c74 <mutex_lock+0x16>
    thread_yield();
     c70:	e35ff0ef          	jal	aa4 <thread_yield>
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
     c74:	87ca                	mv	a5,s2
     c76:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
     c7a:	2781                	sext.w	a5,a5
     c7c:	fbf5                	bnez	a5,c70 <mutex_lock+0x12>
  }
}
     c7e:	60e2                	ld	ra,24(sp)
     c80:	6442                	ld	s0,16(sp)
     c82:	64a2                	ld	s1,8(sp)
     c84:	6902                	ld	s2,0(sp)
     c86:	6105                	addi	sp,sp,32
     c88:	8082                	ret

0000000000000c8a <mutex_unlock>:

void
mutex_unlock(struct mutex *m)
{
     c8a:	1141                	addi	sp,sp,-16
     c8c:	e422                	sd	s0,8(sp)
     c8e:	0800                	addi	s0,sp,16
  __sync_lock_release(&m->locked);
     c90:	0310000f          	fence	rw,w
     c94:	00052023          	sw	zero,0(a0)
}
     c98:	6422                	ld	s0,8(sp)
     c9a:	0141                	addi	sp,sp,16
     c9c:	8082                	ret

0000000000000c9e <thread_switch>:
     c9e:	00153023          	sd	ra,0(a0)
     ca2:	00253423          	sd	sp,8(a0)
     ca6:	e900                	sd	s0,16(a0)
     ca8:	ed04                	sd	s1,24(a0)
     caa:	03253023          	sd	s2,32(a0)
     cae:	03353423          	sd	s3,40(a0)
     cb2:	03453823          	sd	s4,48(a0)
     cb6:	03553c23          	sd	s5,56(a0)
     cba:	05653023          	sd	s6,64(a0)
     cbe:	05753423          	sd	s7,72(a0)
     cc2:	05853823          	sd	s8,80(a0)
     cc6:	05953c23          	sd	s9,88(a0)
     cca:	07a53023          	sd	s10,96(a0)
     cce:	07b53423          	sd	s11,104(a0)
     cd2:	0005b083          	ld	ra,0(a1)
     cd6:	0085b103          	ld	sp,8(a1)
     cda:	6980                	ld	s0,16(a1)
     cdc:	6d84                	ld	s1,24(a1)
     cde:	0205b903          	ld	s2,32(a1)
     ce2:	0285b983          	ld	s3,40(a1)
     ce6:	0305ba03          	ld	s4,48(a1)
     cea:	0385ba83          	ld	s5,56(a1)
     cee:	0405bb03          	ld	s6,64(a1)
     cf2:	0485bb83          	ld	s7,72(a1)
     cf6:	0505bc03          	ld	s8,80(a1)
     cfa:	0585bc83          	ld	s9,88(a1)
     cfe:	0605bd03          	ld	s10,96(a1)
     d02:	0685bd83          	ld	s11,104(a1)
     d06:	8082                	ret

0000000000000d08 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
     d08:	1141                	addi	sp,sp,-16
     d0a:	e406                	sd	ra,8(sp)
     d0c:	e022                	sd	s0,0(sp)
     d0e:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
     d10:	bb3ff0ef          	jal	8c2 <main>
  exit(r);
     d14:	288000ef          	jal	f9c <exit>

0000000000000d18 <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
     d18:	1141                	addi	sp,sp,-16
     d1a:	e422                	sd	s0,8(sp)
     d1c:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
     d1e:	87aa                	mv	a5,a0
     d20:	0585                	addi	a1,a1,1
     d22:	0785                	addi	a5,a5,1
     d24:	fff5c703          	lbu	a4,-1(a1)
     d28:	fee78fa3          	sb	a4,-1(a5)
     d2c:	fb75                	bnez	a4,d20 <strcpy+0x8>
    ;
  return os;
}
     d2e:	6422                	ld	s0,8(sp)
     d30:	0141                	addi	sp,sp,16
     d32:	8082                	ret

0000000000000d34 <strcmp>:

int
strcmp(const char *p, const char *q)
{
     d34:	1141                	addi	sp,sp,-16
     d36:	e422                	sd	s0,8(sp)
     d38:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
     d3a:	00054783          	lbu	a5,0(a0)
     d3e:	cb91                	beqz	a5,d52 <strcmp+0x1e>
     d40:	0005c703          	lbu	a4,0(a1)
     d44:	00f71763          	bne	a4,a5,d52 <strcmp+0x1e>
    p++, q++;
     d48:	0505                	addi	a0,a0,1
     d4a:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
     d4c:	00054783          	lbu	a5,0(a0)
     d50:	fbe5                	bnez	a5,d40 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
     d52:	0005c503          	lbu	a0,0(a1)
}
     d56:	40a7853b          	subw	a0,a5,a0
     d5a:	6422                	ld	s0,8(sp)
     d5c:	0141                	addi	sp,sp,16
     d5e:	8082                	ret

0000000000000d60 <strlen>:

uint
strlen(const char *s)
{
     d60:	1141                	addi	sp,sp,-16
     d62:	e422                	sd	s0,8(sp)
     d64:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
     d66:	00054783          	lbu	a5,0(a0)
     d6a:	cf91                	beqz	a5,d86 <strlen+0x26>
     d6c:	0505                	addi	a0,a0,1
     d6e:	87aa                	mv	a5,a0
     d70:	86be                	mv	a3,a5
     d72:	0785                	addi	a5,a5,1
     d74:	fff7c703          	lbu	a4,-1(a5)
     d78:	ff65                	bnez	a4,d70 <strlen+0x10>
     d7a:	40a6853b          	subw	a0,a3,a0
     d7e:	2505                	addiw	a0,a0,1
    ;
  return n;
}
     d80:	6422                	ld	s0,8(sp)
     d82:	0141                	addi	sp,sp,16
     d84:	8082                	ret
  for (n = 0; s[n]; n++)
     d86:	4501                	li	a0,0
     d88:	bfe5                	j	d80 <strlen+0x20>

0000000000000d8a <memset>:

void *
memset(void *dst, int c, uint n)
{
     d8a:	1141                	addi	sp,sp,-16
     d8c:	e422                	sd	s0,8(sp)
     d8e:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
     d90:	ca19                	beqz	a2,da6 <memset+0x1c>
     d92:	87aa                	mv	a5,a0
     d94:	1602                	slli	a2,a2,0x20
     d96:	9201                	srli	a2,a2,0x20
     d98:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
     d9c:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
     da0:	0785                	addi	a5,a5,1
     da2:	fee79de3          	bne	a5,a4,d9c <memset+0x12>
  }
  return dst;
}
     da6:	6422                	ld	s0,8(sp)
     da8:	0141                	addi	sp,sp,16
     daa:	8082                	ret

0000000000000dac <strchr>:

char *
strchr(const char *s, char c)
{
     dac:	1141                	addi	sp,sp,-16
     dae:	e422                	sd	s0,8(sp)
     db0:	0800                	addi	s0,sp,16
  for (; *s; s++)
     db2:	00054783          	lbu	a5,0(a0)
     db6:	cb99                	beqz	a5,dcc <strchr+0x20>
    if (*s == c)
     db8:	00f58763          	beq	a1,a5,dc6 <strchr+0x1a>
  for (; *s; s++)
     dbc:	0505                	addi	a0,a0,1
     dbe:	00054783          	lbu	a5,0(a0)
     dc2:	fbfd                	bnez	a5,db8 <strchr+0xc>
      return (char *)s;
  return 0;
     dc4:	4501                	li	a0,0
}
     dc6:	6422                	ld	s0,8(sp)
     dc8:	0141                	addi	sp,sp,16
     dca:	8082                	ret
  return 0;
     dcc:	4501                	li	a0,0
     dce:	bfe5                	j	dc6 <strchr+0x1a>

0000000000000dd0 <gets>:

char *
gets(char *buf, int max)
{
     dd0:	711d                	addi	sp,sp,-96
     dd2:	ec86                	sd	ra,88(sp)
     dd4:	e8a2                	sd	s0,80(sp)
     dd6:	e4a6                	sd	s1,72(sp)
     dd8:	e0ca                	sd	s2,64(sp)
     dda:	fc4e                	sd	s3,56(sp)
     ddc:	f852                	sd	s4,48(sp)
     dde:	f456                	sd	s5,40(sp)
     de0:	f05a                	sd	s6,32(sp)
     de2:	ec5e                	sd	s7,24(sp)
     de4:	1080                	addi	s0,sp,96
     de6:	8baa                	mv	s7,a0
     de8:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
     dea:	892a                	mv	s2,a0
     dec:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if (cc < 1)
      break;
    buf[i++] = c;
    if (c == '\n' || c == '\r')
     dee:	4aa9                	li	s5,10
     df0:	4b35                	li	s6,13
  for (i = 0; i + 1 < max;) {
     df2:	89a6                	mv	s3,s1
     df4:	2485                	addiw	s1,s1,1
     df6:	0344d663          	bge	s1,s4,e22 <gets+0x52>
    cc = read(0, &c, 1);
     dfa:	4605                	li	a2,1
     dfc:	faf40593          	addi	a1,s0,-81
     e00:	4501                	li	a0,0
     e02:	1b2000ef          	jal	fb4 <read>
    if (cc < 1)
     e06:	00a05e63          	blez	a0,e22 <gets+0x52>
    buf[i++] = c;
     e0a:	faf44783          	lbu	a5,-81(s0)
     e0e:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
     e12:	01578763          	beq	a5,s5,e20 <gets+0x50>
     e16:	0905                	addi	s2,s2,1
     e18:	fd679de3          	bne	a5,s6,df2 <gets+0x22>
    buf[i++] = c;
     e1c:	89a6                	mv	s3,s1
     e1e:	a011                	j	e22 <gets+0x52>
     e20:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
     e22:	99de                	add	s3,s3,s7
     e24:	00098023          	sb	zero,0(s3)
  return buf;
}
     e28:	855e                	mv	a0,s7
     e2a:	60e6                	ld	ra,88(sp)
     e2c:	6446                	ld	s0,80(sp)
     e2e:	64a6                	ld	s1,72(sp)
     e30:	6906                	ld	s2,64(sp)
     e32:	79e2                	ld	s3,56(sp)
     e34:	7a42                	ld	s4,48(sp)
     e36:	7aa2                	ld	s5,40(sp)
     e38:	7b02                	ld	s6,32(sp)
     e3a:	6be2                	ld	s7,24(sp)
     e3c:	6125                	addi	sp,sp,96
     e3e:	8082                	ret

0000000000000e40 <stat>:

int
stat(const char *n, struct stat *st)
{
     e40:	1101                	addi	sp,sp,-32
     e42:	ec06                	sd	ra,24(sp)
     e44:	e822                	sd	s0,16(sp)
     e46:	e04a                	sd	s2,0(sp)
     e48:	1000                	addi	s0,sp,32
     e4a:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
     e4c:	4581                	li	a1,0
     e4e:	18e000ef          	jal	fdc <open>
  if (fd < 0)
     e52:	02054263          	bltz	a0,e76 <stat+0x36>
     e56:	e426                	sd	s1,8(sp)
     e58:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
     e5a:	85ca                	mv	a1,s2
     e5c:	198000ef          	jal	ff4 <fstat>
     e60:	892a                	mv	s2,a0
  close(fd);
     e62:	8526                	mv	a0,s1
     e64:	160000ef          	jal	fc4 <close>
  return r;
     e68:	64a2                	ld	s1,8(sp)
}
     e6a:	854a                	mv	a0,s2
     e6c:	60e2                	ld	ra,24(sp)
     e6e:	6442                	ld	s0,16(sp)
     e70:	6902                	ld	s2,0(sp)
     e72:	6105                	addi	sp,sp,32
     e74:	8082                	ret
    return -1;
     e76:	597d                	li	s2,-1
     e78:	bfcd                	j	e6a <stat+0x2a>

0000000000000e7a <atoi>:

int
atoi(const char *s)
{
     e7a:	1141                	addi	sp,sp,-16
     e7c:	e422                	sd	s0,8(sp)
     e7e:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
     e80:	00054683          	lbu	a3,0(a0)
     e84:	fd06879b          	addiw	a5,a3,-48
     e88:	0ff7f793          	zext.b	a5,a5
     e8c:	4625                	li	a2,9
     e8e:	02f66863          	bltu	a2,a5,ebe <atoi+0x44>
     e92:	872a                	mv	a4,a0
  n = 0;
     e94:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
     e96:	0705                	addi	a4,a4,1
     e98:	0025179b          	slliw	a5,a0,0x2
     e9c:	9fa9                	addw	a5,a5,a0
     e9e:	0017979b          	slliw	a5,a5,0x1
     ea2:	9fb5                	addw	a5,a5,a3
     ea4:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
     ea8:	00074683          	lbu	a3,0(a4)
     eac:	fd06879b          	addiw	a5,a3,-48
     eb0:	0ff7f793          	zext.b	a5,a5
     eb4:	fef671e3          	bgeu	a2,a5,e96 <atoi+0x1c>
  return n;
}
     eb8:	6422                	ld	s0,8(sp)
     eba:	0141                	addi	sp,sp,16
     ebc:	8082                	ret
  n = 0;
     ebe:	4501                	li	a0,0
     ec0:	bfe5                	j	eb8 <atoi+0x3e>

0000000000000ec2 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
     ec2:	1141                	addi	sp,sp,-16
     ec4:	e422                	sd	s0,8(sp)
     ec6:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
     ec8:	02b57463          	bgeu	a0,a1,ef0 <memmove+0x2e>
    while (n-- > 0)
     ecc:	00c05f63          	blez	a2,eea <memmove+0x28>
     ed0:	1602                	slli	a2,a2,0x20
     ed2:	9201                	srli	a2,a2,0x20
     ed4:	00c507b3          	add	a5,a0,a2
  dst = vdst;
     ed8:	872a                	mv	a4,a0
      *dst++ = *src++;
     eda:	0585                	addi	a1,a1,1
     edc:	0705                	addi	a4,a4,1
     ede:	fff5c683          	lbu	a3,-1(a1)
     ee2:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
     ee6:	fef71ae3          	bne	a4,a5,eda <memmove+0x18>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
     eea:	6422                	ld	s0,8(sp)
     eec:	0141                	addi	sp,sp,16
     eee:	8082                	ret
    dst += n;
     ef0:	00c50733          	add	a4,a0,a2
    src += n;
     ef4:	95b2                	add	a1,a1,a2
    while (n-- > 0)
     ef6:	fec05ae3          	blez	a2,eea <memmove+0x28>
     efa:	fff6079b          	addiw	a5,a2,-1
     efe:	1782                	slli	a5,a5,0x20
     f00:	9381                	srli	a5,a5,0x20
     f02:	fff7c793          	not	a5,a5
     f06:	97ba                	add	a5,a5,a4
      *--dst = *--src;
     f08:	15fd                	addi	a1,a1,-1
     f0a:	177d                	addi	a4,a4,-1
     f0c:	0005c683          	lbu	a3,0(a1)
     f10:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
     f14:	fee79ae3          	bne	a5,a4,f08 <memmove+0x46>
     f18:	bfc9                	j	eea <memmove+0x28>

0000000000000f1a <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
     f1a:	1141                	addi	sp,sp,-16
     f1c:	e422                	sd	s0,8(sp)
     f1e:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
     f20:	ca05                	beqz	a2,f50 <memcmp+0x36>
     f22:	fff6069b          	addiw	a3,a2,-1
     f26:	1682                	slli	a3,a3,0x20
     f28:	9281                	srli	a3,a3,0x20
     f2a:	0685                	addi	a3,a3,1
     f2c:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
     f2e:	00054783          	lbu	a5,0(a0)
     f32:	0005c703          	lbu	a4,0(a1)
     f36:	00e79863          	bne	a5,a4,f46 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
     f3a:	0505                	addi	a0,a0,1
    p2++;
     f3c:	0585                	addi	a1,a1,1
  while (n-- > 0) {
     f3e:	fed518e3          	bne	a0,a3,f2e <memcmp+0x14>
  }
  return 0;
     f42:	4501                	li	a0,0
     f44:	a019                	j	f4a <memcmp+0x30>
      return *p1 - *p2;
     f46:	40e7853b          	subw	a0,a5,a4
}
     f4a:	6422                	ld	s0,8(sp)
     f4c:	0141                	addi	sp,sp,16
     f4e:	8082                	ret
  return 0;
     f50:	4501                	li	a0,0
     f52:	bfe5                	j	f4a <memcmp+0x30>

0000000000000f54 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
     f54:	1141                	addi	sp,sp,-16
     f56:	e406                	sd	ra,8(sp)
     f58:	e022                	sd	s0,0(sp)
     f5a:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
     f5c:	f67ff0ef          	jal	ec2 <memmove>
}
     f60:	60a2                	ld	ra,8(sp)
     f62:	6402                	ld	s0,0(sp)
     f64:	0141                	addi	sp,sp,16
     f66:	8082                	ret

0000000000000f68 <sbrk>:

char *
sbrk(int n)
{
     f68:	1141                	addi	sp,sp,-16
     f6a:	e406                	sd	ra,8(sp)
     f6c:	e022                	sd	s0,0(sp)
     f6e:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
     f70:	4585                	li	a1,1
     f72:	0b2000ef          	jal	1024 <sys_sbrk>
}
     f76:	60a2                	ld	ra,8(sp)
     f78:	6402                	ld	s0,0(sp)
     f7a:	0141                	addi	sp,sp,16
     f7c:	8082                	ret

0000000000000f7e <sbrklazy>:

char *
sbrklazy(int n)
{
     f7e:	1141                	addi	sp,sp,-16
     f80:	e406                	sd	ra,8(sp)
     f82:	e022                	sd	s0,0(sp)
     f84:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
     f86:	4589                	li	a1,2
     f88:	09c000ef          	jal	1024 <sys_sbrk>
}
     f8c:	60a2                	ld	ra,8(sp)
     f8e:	6402                	ld	s0,0(sp)
     f90:	0141                	addi	sp,sp,16
     f92:	8082                	ret

0000000000000f94 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
     f94:	4885                	li	a7,1
 ecall
     f96:	00000073          	ecall
 ret
     f9a:	8082                	ret

0000000000000f9c <exit>:
.global exit
exit:
 li a7, SYS_exit
     f9c:	4889                	li	a7,2
 ecall
     f9e:	00000073          	ecall
 ret
     fa2:	8082                	ret

0000000000000fa4 <wait>:
.global wait
wait:
 li a7, SYS_wait
     fa4:	488d                	li	a7,3
 ecall
     fa6:	00000073          	ecall
 ret
     faa:	8082                	ret

0000000000000fac <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
     fac:	4891                	li	a7,4
 ecall
     fae:	00000073          	ecall
 ret
     fb2:	8082                	ret

0000000000000fb4 <read>:
.global read
read:
 li a7, SYS_read
     fb4:	4895                	li	a7,5
 ecall
     fb6:	00000073          	ecall
 ret
     fba:	8082                	ret

0000000000000fbc <write>:
.global write
write:
 li a7, SYS_write
     fbc:	48c1                	li	a7,16
 ecall
     fbe:	00000073          	ecall
 ret
     fc2:	8082                	ret

0000000000000fc4 <close>:
.global close
close:
 li a7, SYS_close
     fc4:	48d5                	li	a7,21
 ecall
     fc6:	00000073          	ecall
 ret
     fca:	8082                	ret

0000000000000fcc <kill>:
.global kill
kill:
 li a7, SYS_kill
     fcc:	4899                	li	a7,6
 ecall
     fce:	00000073          	ecall
 ret
     fd2:	8082                	ret

0000000000000fd4 <exec>:
.global exec
exec:
 li a7, SYS_exec
     fd4:	489d                	li	a7,7
 ecall
     fd6:	00000073          	ecall
 ret
     fda:	8082                	ret

0000000000000fdc <open>:
.global open
open:
 li a7, SYS_open
     fdc:	48bd                	li	a7,15
 ecall
     fde:	00000073          	ecall
 ret
     fe2:	8082                	ret

0000000000000fe4 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
     fe4:	48c5                	li	a7,17
 ecall
     fe6:	00000073          	ecall
 ret
     fea:	8082                	ret

0000000000000fec <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
     fec:	48c9                	li	a7,18
 ecall
     fee:	00000073          	ecall
 ret
     ff2:	8082                	ret

0000000000000ff4 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
     ff4:	48a1                	li	a7,8
 ecall
     ff6:	00000073          	ecall
 ret
     ffa:	8082                	ret

0000000000000ffc <link>:
.global link
link:
 li a7, SYS_link
     ffc:	48cd                	li	a7,19
 ecall
     ffe:	00000073          	ecall
 ret
    1002:	8082                	ret

0000000000001004 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
    1004:	48d1                	li	a7,20
 ecall
    1006:	00000073          	ecall
 ret
    100a:	8082                	ret

000000000000100c <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
    100c:	48a5                	li	a7,9
 ecall
    100e:	00000073          	ecall
 ret
    1012:	8082                	ret

0000000000001014 <dup>:
.global dup
dup:
 li a7, SYS_dup
    1014:	48a9                	li	a7,10
 ecall
    1016:	00000073          	ecall
 ret
    101a:	8082                	ret

000000000000101c <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
    101c:	48ad                	li	a7,11
 ecall
    101e:	00000073          	ecall
 ret
    1022:	8082                	ret

0000000000001024 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
    1024:	48b1                	li	a7,12
 ecall
    1026:	00000073          	ecall
 ret
    102a:	8082                	ret

000000000000102c <pause>:
.global pause
pause:
 li a7, SYS_pause
    102c:	48b5                	li	a7,13
 ecall
    102e:	00000073          	ecall
 ret
    1032:	8082                	ret

0000000000001034 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
    1034:	48b9                	li	a7,14
 ecall
    1036:	00000073          	ecall
 ret
    103a:	8082                	ret

000000000000103c <sync>:
.global sync
sync:
 li a7, SYS_sync
    103c:	48d9                	li	a7,22
 ecall
    103e:	00000073          	ecall
 ret
    1042:	8082                	ret

0000000000001044 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
    1044:	48e5                	li	a7,25
 ecall
    1046:	00000073          	ecall
 ret
    104a:	8082                	ret

000000000000104c <trace>:
.global trace
trace:
 li a7, SYS_trace
    104c:	48f1                	li	a7,28
 ecall
    104e:	00000073          	ecall
 ret
    1052:	8082                	ret

0000000000001054 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
    1054:	48e9                	li	a7,26
 ecall
    1056:	00000073          	ecall
 ret
    105a:	8082                	ret

000000000000105c <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
    105c:	48ed                	li	a7,27
 ecall
    105e:	00000073          	ecall
 ret
    1062:	8082                	ret

0000000000001064 <vmprint>:
.global vmprint
vmprint:
 li a7, SYS_vmprint
    1064:	48dd                	li	a7,23
 ecall
    1066:	00000073          	ecall
 ret
    106a:	8082                	ret

000000000000106c <vmstat>:
.global vmstat
vmstat:
 li a7, SYS_vmstat
    106c:	48e1                	li	a7,24
 ecall
    106e:	00000073          	ecall
 ret
    1072:	8082                	ret

0000000000001074 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
    1074:	1101                	addi	sp,sp,-32
    1076:	ec06                	sd	ra,24(sp)
    1078:	e822                	sd	s0,16(sp)
    107a:	1000                	addi	s0,sp,32
    107c:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
    1080:	4605                	li	a2,1
    1082:	fef40593          	addi	a1,s0,-17
    1086:	f37ff0ef          	jal	fbc <write>
}
    108a:	60e2                	ld	ra,24(sp)
    108c:	6442                	ld	s0,16(sp)
    108e:	6105                	addi	sp,sp,32
    1090:	8082                	ret

0000000000001092 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
    1092:	715d                	addi	sp,sp,-80
    1094:	e486                	sd	ra,72(sp)
    1096:	e0a2                	sd	s0,64(sp)
    1098:	f84a                	sd	s2,48(sp)
    109a:	0880                	addi	s0,sp,80
    109c:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
    109e:	c299                	beqz	a3,10a4 <printint+0x12>
    10a0:	0805c363          	bltz	a1,1126 <printint+0x94>
  neg = 0;
    10a4:	4881                	li	a7,0
    10a6:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
    10aa:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
    10ac:	00000517          	auipc	a0,0x0
    10b0:	64c50513          	addi	a0,a0,1612 # 16f8 <digits>
    10b4:	883e                	mv	a6,a5
    10b6:	2785                	addiw	a5,a5,1
    10b8:	02c5f733          	remu	a4,a1,a2
    10bc:	972a                	add	a4,a4,a0
    10be:	00074703          	lbu	a4,0(a4)
    10c2:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
    10c6:	872e                	mv	a4,a1
    10c8:	02c5d5b3          	divu	a1,a1,a2
    10cc:	0685                	addi	a3,a3,1
    10ce:	fec773e3          	bgeu	a4,a2,10b4 <printint+0x22>
  if (neg)
    10d2:	00088b63          	beqz	a7,10e8 <printint+0x56>
    buf[i++] = '-';
    10d6:	fd078793          	addi	a5,a5,-48
    10da:	97a2                	add	a5,a5,s0
    10dc:	02d00713          	li	a4,45
    10e0:	fee78423          	sb	a4,-24(a5)
    10e4:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
    10e8:	02f05a63          	blez	a5,111c <printint+0x8a>
    10ec:	fc26                	sd	s1,56(sp)
    10ee:	f44e                	sd	s3,40(sp)
    10f0:	fb840713          	addi	a4,s0,-72
    10f4:	00f704b3          	add	s1,a4,a5
    10f8:	fff70993          	addi	s3,a4,-1
    10fc:	99be                	add	s3,s3,a5
    10fe:	37fd                	addiw	a5,a5,-1
    1100:	1782                	slli	a5,a5,0x20
    1102:	9381                	srli	a5,a5,0x20
    1104:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
    1108:	fff4c583          	lbu	a1,-1(s1)
    110c:	854a                	mv	a0,s2
    110e:	f67ff0ef          	jal	1074 <putc>
  while (--i >= 0)
    1112:	14fd                	addi	s1,s1,-1
    1114:	ff349ae3          	bne	s1,s3,1108 <printint+0x76>
    1118:	74e2                	ld	s1,56(sp)
    111a:	79a2                	ld	s3,40(sp)
}
    111c:	60a6                	ld	ra,72(sp)
    111e:	6406                	ld	s0,64(sp)
    1120:	7942                	ld	s2,48(sp)
    1122:	6161                	addi	sp,sp,80
    1124:	8082                	ret
    x = -xx;
    1126:	40b005b3          	neg	a1,a1
    neg = 1;
    112a:	4885                	li	a7,1
    x = -xx;
    112c:	bfad                	j	10a6 <printint+0x14>

000000000000112e <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
    112e:	711d                	addi	sp,sp,-96
    1130:	ec86                	sd	ra,88(sp)
    1132:	e8a2                	sd	s0,80(sp)
    1134:	e0ca                	sd	s2,64(sp)
    1136:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
    1138:	0005c903          	lbu	s2,0(a1)
    113c:	28090663          	beqz	s2,13c8 <vprintf+0x29a>
    1140:	e4a6                	sd	s1,72(sp)
    1142:	fc4e                	sd	s3,56(sp)
    1144:	f852                	sd	s4,48(sp)
    1146:	f456                	sd	s5,40(sp)
    1148:	f05a                	sd	s6,32(sp)
    114a:	ec5e                	sd	s7,24(sp)
    114c:	e862                	sd	s8,16(sp)
    114e:	e466                	sd	s9,8(sp)
    1150:	8b2a                	mv	s6,a0
    1152:	8a2e                	mv	s4,a1
    1154:	8bb2                	mv	s7,a2
  state = 0;
    1156:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
    1158:	4481                	li	s1,0
    115a:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
    115c:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
    1160:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
    1164:	06c00c93          	li	s9,108
    1168:	a005                	j	1188 <vprintf+0x5a>
        putc(fd, c0);
    116a:	85ca                	mv	a1,s2
    116c:	855a                	mv	a0,s6
    116e:	f07ff0ef          	jal	1074 <putc>
    1172:	a019                	j	1178 <vprintf+0x4a>
    } else if (state == '%') {
    1174:	03598263          	beq	s3,s5,1198 <vprintf+0x6a>
  for (i = 0; fmt[i]; i++) {
    1178:	2485                	addiw	s1,s1,1
    117a:	8726                	mv	a4,s1
    117c:	009a07b3          	add	a5,s4,s1
    1180:	0007c903          	lbu	s2,0(a5)
    1184:	22090a63          	beqz	s2,13b8 <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
    1188:	0009079b          	sext.w	a5,s2
    if (state == 0) {
    118c:	fe0994e3          	bnez	s3,1174 <vprintf+0x46>
      if (c0 == '%') {
    1190:	fd579de3          	bne	a5,s5,116a <vprintf+0x3c>
        state = '%';
    1194:	89be                	mv	s3,a5
    1196:	b7cd                	j	1178 <vprintf+0x4a>
        c1 = fmt[i + 1] & 0xff;
    1198:	00ea06b3          	add	a3,s4,a4
    119c:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
    11a0:	8636                	mv	a2,a3
      if (c1)
    11a2:	c681                	beqz	a3,11aa <vprintf+0x7c>
        c2 = fmt[i + 2] & 0xff;
    11a4:	9752                	add	a4,a4,s4
    11a6:	00274603          	lbu	a2,2(a4)
      if (c0 == 'd') {
    11aa:	05878363          	beq	a5,s8,11f0 <vprintf+0xc2>
      } else if (c0 == 'l' && c1 == 'd') {
    11ae:	05978d63          	beq	a5,s9,1208 <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
    11b2:	07500713          	li	a4,117
    11b6:	0ee78763          	beq	a5,a4,12a4 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
    11ba:	07800713          	li	a4,120
    11be:	12e78963          	beq	a5,a4,12f0 <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
    11c2:	07000713          	li	a4,112
    11c6:	14e78e63          	beq	a5,a4,1322 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
    11ca:	06300713          	li	a4,99
    11ce:	18e78e63          	beq	a5,a4,136a <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
    11d2:	07300713          	li	a4,115
    11d6:	1ae78463          	beq	a5,a4,137e <vprintf+0x250>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
    11da:	02500713          	li	a4,37
    11de:	04e79563          	bne	a5,a4,1228 <vprintf+0xfa>
        putc(fd, '%');
    11e2:	02500593          	li	a1,37
    11e6:	855a                	mv	a0,s6
    11e8:	e8dff0ef          	jal	1074 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
    11ec:	4981                	li	s3,0
    11ee:	b769                	j	1178 <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
    11f0:	008b8913          	addi	s2,s7,8
    11f4:	4685                	li	a3,1
    11f6:	4629                	li	a2,10
    11f8:	000ba583          	lw	a1,0(s7)
    11fc:	855a                	mv	a0,s6
    11fe:	e95ff0ef          	jal	1092 <printint>
    1202:	8bca                	mv	s7,s2
      state = 0;
    1204:	4981                	li	s3,0
    1206:	bf8d                	j	1178 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'd') {
    1208:	06400793          	li	a5,100
    120c:	02f68963          	beq	a3,a5,123e <vprintf+0x110>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
    1210:	06c00793          	li	a5,108
    1214:	04f68263          	beq	a3,a5,1258 <vprintf+0x12a>
      } else if (c0 == 'l' && c1 == 'u') {
    1218:	07500793          	li	a5,117
    121c:	0af68063          	beq	a3,a5,12bc <vprintf+0x18e>
      } else if (c0 == 'l' && c1 == 'x') {
    1220:	07800793          	li	a5,120
    1224:	0ef68263          	beq	a3,a5,1308 <vprintf+0x1da>
        putc(fd, '%');
    1228:	02500593          	li	a1,37
    122c:	855a                	mv	a0,s6
    122e:	e47ff0ef          	jal	1074 <putc>
        putc(fd, c0);
    1232:	85ca                	mv	a1,s2
    1234:	855a                	mv	a0,s6
    1236:	e3fff0ef          	jal	1074 <putc>
      state = 0;
    123a:	4981                	li	s3,0
    123c:	bf35                	j	1178 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
    123e:	008b8913          	addi	s2,s7,8
    1242:	4685                	li	a3,1
    1244:	4629                	li	a2,10
    1246:	000bb583          	ld	a1,0(s7)
    124a:	855a                	mv	a0,s6
    124c:	e47ff0ef          	jal	1092 <printint>
        i += 1;
    1250:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
    1252:	8bca                	mv	s7,s2
      state = 0;
    1254:	4981                	li	s3,0
        i += 1;
    1256:	b70d                	j	1178 <vprintf+0x4a>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
    1258:	06400793          	li	a5,100
    125c:	02f60763          	beq	a2,a5,128a <vprintf+0x15c>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
    1260:	07500793          	li	a5,117
    1264:	06f60963          	beq	a2,a5,12d6 <vprintf+0x1a8>
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
    1268:	07800793          	li	a5,120
    126c:	faf61ee3          	bne	a2,a5,1228 <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
    1270:	008b8913          	addi	s2,s7,8
    1274:	4681                	li	a3,0
    1276:	4641                	li	a2,16
    1278:	000bb583          	ld	a1,0(s7)
    127c:	855a                	mv	a0,s6
    127e:	e15ff0ef          	jal	1092 <printint>
        i += 2;
    1282:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
    1284:	8bca                	mv	s7,s2
      state = 0;
    1286:	4981                	li	s3,0
        i += 2;
    1288:	bdc5                	j	1178 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
    128a:	008b8913          	addi	s2,s7,8
    128e:	4685                	li	a3,1
    1290:	4629                	li	a2,10
    1292:	000bb583          	ld	a1,0(s7)
    1296:	855a                	mv	a0,s6
    1298:	dfbff0ef          	jal	1092 <printint>
        i += 2;
    129c:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
    129e:	8bca                	mv	s7,s2
      state = 0;
    12a0:	4981                	li	s3,0
        i += 2;
    12a2:	bdd9                	j	1178 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
    12a4:	008b8913          	addi	s2,s7,8
    12a8:	4681                	li	a3,0
    12aa:	4629                	li	a2,10
    12ac:	000be583          	lwu	a1,0(s7)
    12b0:	855a                	mv	a0,s6
    12b2:	de1ff0ef          	jal	1092 <printint>
    12b6:	8bca                	mv	s7,s2
      state = 0;
    12b8:	4981                	li	s3,0
    12ba:	bd7d                	j	1178 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
    12bc:	008b8913          	addi	s2,s7,8
    12c0:	4681                	li	a3,0
    12c2:	4629                	li	a2,10
    12c4:	000bb583          	ld	a1,0(s7)
    12c8:	855a                	mv	a0,s6
    12ca:	dc9ff0ef          	jal	1092 <printint>
        i += 1;
    12ce:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
    12d0:	8bca                	mv	s7,s2
      state = 0;
    12d2:	4981                	li	s3,0
        i += 1;
    12d4:	b555                	j	1178 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
    12d6:	008b8913          	addi	s2,s7,8
    12da:	4681                	li	a3,0
    12dc:	4629                	li	a2,10
    12de:	000bb583          	ld	a1,0(s7)
    12e2:	855a                	mv	a0,s6
    12e4:	dafff0ef          	jal	1092 <printint>
        i += 2;
    12e8:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
    12ea:	8bca                	mv	s7,s2
      state = 0;
    12ec:	4981                	li	s3,0
        i += 2;
    12ee:	b569                	j	1178 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
    12f0:	008b8913          	addi	s2,s7,8
    12f4:	4681                	li	a3,0
    12f6:	4641                	li	a2,16
    12f8:	000be583          	lwu	a1,0(s7)
    12fc:	855a                	mv	a0,s6
    12fe:	d95ff0ef          	jal	1092 <printint>
    1302:	8bca                	mv	s7,s2
      state = 0;
    1304:	4981                	li	s3,0
    1306:	bd8d                	j	1178 <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
    1308:	008b8913          	addi	s2,s7,8
    130c:	4681                	li	a3,0
    130e:	4641                	li	a2,16
    1310:	000bb583          	ld	a1,0(s7)
    1314:	855a                	mv	a0,s6
    1316:	d7dff0ef          	jal	1092 <printint>
        i += 1;
    131a:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
    131c:	8bca                	mv	s7,s2
      state = 0;
    131e:	4981                	li	s3,0
        i += 1;
    1320:	bda1                	j	1178 <vprintf+0x4a>
    1322:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
    1324:	008b8d13          	addi	s10,s7,8
    1328:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
    132c:	03000593          	li	a1,48
    1330:	855a                	mv	a0,s6
    1332:	d43ff0ef          	jal	1074 <putc>
  putc(fd, 'x');
    1336:	07800593          	li	a1,120
    133a:	855a                	mv	a0,s6
    133c:	d39ff0ef          	jal	1074 <putc>
    1340:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
    1342:	00000b97          	auipc	s7,0x0
    1346:	3b6b8b93          	addi	s7,s7,950 # 16f8 <digits>
    134a:	03c9d793          	srli	a5,s3,0x3c
    134e:	97de                	add	a5,a5,s7
    1350:	0007c583          	lbu	a1,0(a5)
    1354:	855a                	mv	a0,s6
    1356:	d1fff0ef          	jal	1074 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    135a:	0992                	slli	s3,s3,0x4
    135c:	397d                	addiw	s2,s2,-1
    135e:	fe0916e3          	bnez	s2,134a <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
    1362:	8bea                	mv	s7,s10
      state = 0;
    1364:	4981                	li	s3,0
    1366:	6d02                	ld	s10,0(sp)
    1368:	bd01                	j	1178 <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
    136a:	008b8913          	addi	s2,s7,8
    136e:	000bc583          	lbu	a1,0(s7)
    1372:	855a                	mv	a0,s6
    1374:	d01ff0ef          	jal	1074 <putc>
    1378:	8bca                	mv	s7,s2
      state = 0;
    137a:	4981                	li	s3,0
    137c:	bbf5                	j	1178 <vprintf+0x4a>
        if ((s = va_arg(ap, char *)) == 0)
    137e:	008b8993          	addi	s3,s7,8
    1382:	000bb903          	ld	s2,0(s7)
    1386:	00090f63          	beqz	s2,13a4 <vprintf+0x276>
        for (; *s; s++)
    138a:	00094583          	lbu	a1,0(s2)
    138e:	c195                	beqz	a1,13b2 <vprintf+0x284>
          putc(fd, *s);
    1390:	855a                	mv	a0,s6
    1392:	ce3ff0ef          	jal	1074 <putc>
        for (; *s; s++)
    1396:	0905                	addi	s2,s2,1
    1398:	00094583          	lbu	a1,0(s2)
    139c:	f9f5                	bnez	a1,1390 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
    139e:	8bce                	mv	s7,s3
      state = 0;
    13a0:	4981                	li	s3,0
    13a2:	bbd9                	j	1178 <vprintf+0x4a>
          s = "(null)";
    13a4:	00000917          	auipc	s2,0x0
    13a8:	31c90913          	addi	s2,s2,796 # 16c0 <malloc+0x210>
        for (; *s; s++)
    13ac:	02800593          	li	a1,40
    13b0:	b7c5                	j	1390 <vprintf+0x262>
        if ((s = va_arg(ap, char *)) == 0)
    13b2:	8bce                	mv	s7,s3
      state = 0;
    13b4:	4981                	li	s3,0
    13b6:	b3c9                	j	1178 <vprintf+0x4a>
    13b8:	64a6                	ld	s1,72(sp)
    13ba:	79e2                	ld	s3,56(sp)
    13bc:	7a42                	ld	s4,48(sp)
    13be:	7aa2                	ld	s5,40(sp)
    13c0:	7b02                	ld	s6,32(sp)
    13c2:	6be2                	ld	s7,24(sp)
    13c4:	6c42                	ld	s8,16(sp)
    13c6:	6ca2                	ld	s9,8(sp)
    }
  }
}
    13c8:	60e6                	ld	ra,88(sp)
    13ca:	6446                	ld	s0,80(sp)
    13cc:	6906                	ld	s2,64(sp)
    13ce:	6125                	addi	sp,sp,96
    13d0:	8082                	ret

00000000000013d2 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
    13d2:	715d                	addi	sp,sp,-80
    13d4:	ec06                	sd	ra,24(sp)
    13d6:	e822                	sd	s0,16(sp)
    13d8:	1000                	addi	s0,sp,32
    13da:	e010                	sd	a2,0(s0)
    13dc:	e414                	sd	a3,8(s0)
    13de:	e818                	sd	a4,16(s0)
    13e0:	ec1c                	sd	a5,24(s0)
    13e2:	03043023          	sd	a6,32(s0)
    13e6:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
    13ea:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
    13ee:	8622                	mv	a2,s0
    13f0:	d3fff0ef          	jal	112e <vprintf>
}
    13f4:	60e2                	ld	ra,24(sp)
    13f6:	6442                	ld	s0,16(sp)
    13f8:	6161                	addi	sp,sp,80
    13fa:	8082                	ret

00000000000013fc <printf>:

void
printf(const char *fmt, ...)
{
    13fc:	711d                	addi	sp,sp,-96
    13fe:	ec06                	sd	ra,24(sp)
    1400:	e822                	sd	s0,16(sp)
    1402:	1000                	addi	s0,sp,32
    1404:	e40c                	sd	a1,8(s0)
    1406:	e810                	sd	a2,16(s0)
    1408:	ec14                	sd	a3,24(s0)
    140a:	f018                	sd	a4,32(s0)
    140c:	f41c                	sd	a5,40(s0)
    140e:	03043823          	sd	a6,48(s0)
    1412:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
    1416:	00840613          	addi	a2,s0,8
    141a:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
    141e:	85aa                	mv	a1,a0
    1420:	4505                	li	a0,1
    1422:	d0dff0ef          	jal	112e <vprintf>
}
    1426:	60e2                	ld	ra,24(sp)
    1428:	6442                	ld	s0,16(sp)
    142a:	6125                	addi	sp,sp,96
    142c:	8082                	ret

000000000000142e <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
    142e:	1141                	addi	sp,sp,-16
    1430:	e422                	sd	s0,8(sp)
    1432:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
    1434:	ff050693          	addi	a3,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    1438:	00002797          	auipc	a5,0x2
    143c:	be07b783          	ld	a5,-1056(a5) # 3018 <freep>
    1440:	a02d                	j	146a <free+0x3c>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    bp->s.size += p->s.ptr->s.size;
    1442:	4618                	lw	a4,8(a2)
    1444:	9f2d                	addw	a4,a4,a1
    1446:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
    144a:	6398                	ld	a4,0(a5)
    144c:	6310                	ld	a2,0(a4)
    144e:	a83d                	j	148c <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    p->s.size += bp->s.size;
    1450:	ff852703          	lw	a4,-8(a0)
    1454:	9f31                	addw	a4,a4,a2
    1456:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
    1458:	ff053683          	ld	a3,-16(a0)
    145c:	a091                	j	14a0 <free+0x72>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    145e:	6398                	ld	a4,0(a5)
    1460:	00e7e463          	bltu	a5,a4,1468 <free+0x3a>
    1464:	00e6ea63          	bltu	a3,a4,1478 <free+0x4a>
{
    1468:	87ba                	mv	a5,a4
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    146a:	fed7fae3          	bgeu	a5,a3,145e <free+0x30>
    146e:	6398                	ld	a4,0(a5)
    1470:	00e6e463          	bltu	a3,a4,1478 <free+0x4a>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    1474:	fee7eae3          	bltu	a5,a4,1468 <free+0x3a>
  if (bp + bp->s.size == p->s.ptr) {
    1478:	ff852583          	lw	a1,-8(a0)
    147c:	6390                	ld	a2,0(a5)
    147e:	02059813          	slli	a6,a1,0x20
    1482:	01c85713          	srli	a4,a6,0x1c
    1486:	9736                	add	a4,a4,a3
    1488:	fae60de3          	beq	a2,a4,1442 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
    148c:	fec53823          	sd	a2,-16(a0)
  if (p + p->s.size == bp) {
    1490:	4790                	lw	a2,8(a5)
    1492:	02061593          	slli	a1,a2,0x20
    1496:	01c5d713          	srli	a4,a1,0x1c
    149a:	973e                	add	a4,a4,a5
    149c:	fae68ae3          	beq	a3,a4,1450 <free+0x22>
    p->s.ptr = bp->s.ptr;
    14a0:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
    14a2:	00002717          	auipc	a4,0x2
    14a6:	b6f73b23          	sd	a5,-1162(a4) # 3018 <freep>
}
    14aa:	6422                	ld	s0,8(sp)
    14ac:	0141                	addi	sp,sp,16
    14ae:	8082                	ret

00000000000014b0 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
    14b0:	7139                	addi	sp,sp,-64
    14b2:	fc06                	sd	ra,56(sp)
    14b4:	f822                	sd	s0,48(sp)
    14b6:	f426                	sd	s1,40(sp)
    14b8:	ec4e                	sd	s3,24(sp)
    14ba:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
    14bc:	02051493          	slli	s1,a0,0x20
    14c0:	9081                	srli	s1,s1,0x20
    14c2:	04bd                	addi	s1,s1,15
    14c4:	8091                	srli	s1,s1,0x4
    14c6:	0014899b          	addiw	s3,s1,1
    14ca:	0485                	addi	s1,s1,1
  if ((prevp = freep) == 0) {
    14cc:	00002517          	auipc	a0,0x2
    14d0:	b4c53503          	ld	a0,-1204(a0) # 3018 <freep>
    14d4:	c915                	beqz	a0,1508 <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
    14d6:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
    14d8:	4798                	lw	a4,8(a5)
    14da:	08977a63          	bgeu	a4,s1,156e <malloc+0xbe>
    14de:	f04a                	sd	s2,32(sp)
    14e0:	e852                	sd	s4,16(sp)
    14e2:	e456                	sd	s5,8(sp)
    14e4:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
    14e6:	8a4e                	mv	s4,s3
    14e8:	0009871b          	sext.w	a4,s3
    14ec:	6685                	lui	a3,0x1
    14ee:	00d77363          	bgeu	a4,a3,14f4 <malloc+0x44>
    14f2:	6a05                	lui	s4,0x1
    14f4:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
    14f8:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
    14fc:	00002917          	auipc	s2,0x2
    1500:	b1c90913          	addi	s2,s2,-1252 # 3018 <freep>
  if (p == SBRK_ERROR)
    1504:	5afd                	li	s5,-1
    1506:	a081                	j	1546 <malloc+0x96>
    1508:	f04a                	sd	s2,32(sp)
    150a:	e852                	sd	s4,16(sp)
    150c:	e456                	sd	s5,8(sp)
    150e:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
    1510:	00012797          	auipc	a5,0x12
    1514:	fb878793          	addi	a5,a5,-72 # 134c8 <base>
    1518:	00002717          	auipc	a4,0x2
    151c:	b0f73023          	sd	a5,-1280(a4) # 3018 <freep>
    1520:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
    1522:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
    1526:	b7c1                	j	14e6 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
    1528:	6398                	ld	a4,0(a5)
    152a:	e118                	sd	a4,0(a0)
    152c:	a8a9                	j	1586 <malloc+0xd6>
  hp->s.size = nu;
    152e:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
    1532:	0541                	addi	a0,a0,16
    1534:	efbff0ef          	jal	142e <free>
  return freep;
    1538:	00093503          	ld	a0,0(s2)
      if ((p = morecore(nunits)) == 0)
    153c:	c12d                	beqz	a0,159e <malloc+0xee>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
    153e:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
    1540:	4798                	lw	a4,8(a5)
    1542:	02977263          	bgeu	a4,s1,1566 <malloc+0xb6>
    if (p == freep)
    1546:	00093703          	ld	a4,0(s2)
    154a:	853e                	mv	a0,a5
    154c:	fef719e3          	bne	a4,a5,153e <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
    1550:	8552                	mv	a0,s4
    1552:	a17ff0ef          	jal	f68 <sbrk>
  if (p == SBRK_ERROR)
    1556:	fd551ce3          	bne	a0,s5,152e <malloc+0x7e>
        return 0;
    155a:	4501                	li	a0,0
    155c:	7902                	ld	s2,32(sp)
    155e:	6a42                	ld	s4,16(sp)
    1560:	6aa2                	ld	s5,8(sp)
    1562:	6b02                	ld	s6,0(sp)
    1564:	a03d                	j	1592 <malloc+0xe2>
    1566:	7902                	ld	s2,32(sp)
    1568:	6a42                	ld	s4,16(sp)
    156a:	6aa2                	ld	s5,8(sp)
    156c:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
    156e:	fae48de3          	beq	s1,a4,1528 <malloc+0x78>
        p->s.size -= nunits;
    1572:	4137073b          	subw	a4,a4,s3
    1576:	c798                	sw	a4,8(a5)
        p += p->s.size;
    1578:	02071693          	slli	a3,a4,0x20
    157c:	01c6d713          	srli	a4,a3,0x1c
    1580:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
    1582:	0137a423          	sw	s3,8(a5)
      freep = prevp;
    1586:	00002717          	auipc	a4,0x2
    158a:	a8a73923          	sd	a0,-1390(a4) # 3018 <freep>
      return (void *)(p + 1);
    158e:	01078513          	addi	a0,a5,16
  }
}
    1592:	70e2                	ld	ra,56(sp)
    1594:	7442                	ld	s0,48(sp)
    1596:	74a2                	ld	s1,40(sp)
    1598:	69e2                	ld	s3,24(sp)
    159a:	6121                	addi	sp,sp,64
    159c:	8082                	ret
    159e:	7902                	ld	s2,32(sp)
    15a0:	6a42                	ld	s4,16(sp)
    15a2:	6aa2                	ld	s5,8(sp)
    15a4:	6b02                	ld	s6,0(sp)
    15a6:	b7f5                	j	1592 <malloc+0xe2>
