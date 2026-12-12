
kernel/kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
_entry:
        # set up a stack for C.
        # stack0 is declared in start.c,
        # with a 4096-byte stack per CPU.
        # sp = stack0 + ((hartid + 1) * 4096)
        la sp, stack0
    80000000:	0000c117          	auipc	sp,0xc
    80000004:	94813103          	ld	sp,-1720(sp) # 8000b948 <_GLOBAL_OFFSET_TABLE_+0x8>
        li a0, 1024*4
    80000008:	6505                	lui	a0,0x1
        csrr a1, mhartid
    8000000a:	f14025f3          	csrr	a1,mhartid
        addi a1, a1, 1
    8000000e:	0585                	addi	a1,a1,1
        mul a0, a0, a1
    80000010:	02b50533          	mul	a0,a0,a1
        add sp, sp, a0
    80000014:	912a                	add	sp,sp,a0
        # jump to start() in start.c
        call start
    80000016:	03e000ef          	jal	80000054 <start>

000000008000001a <spin>:
spin:
        j spin
    8000001a:	a001                	j	8000001a <spin>

000000008000001c <timerinit>:
}

// ask each hart to generate timer interrupts.
void
timerinit()
{
    8000001c:	1141                	addi	sp,sp,-16
    8000001e:	e422                	sd	s0,8(sp)
    80000020:	0800                	addi	s0,sp,16
static inline uint64
r_menvcfg()
{
  uint64 x;
  // asm volatile("csrr %0, menvcfg" : "=r" (x) );
  asm volatile("csrr %0, 0x30a" : "=r"(x));
    80000022:	30a027f3          	csrr	a5,0x30a
  // enable the sstc extension (i.e. stimecmp).
  w_menvcfg(r_menvcfg() | MENVCFG_STCE);
    80000026:	577d                	li	a4,-1
    80000028:	177e                	slli	a4,a4,0x3f
    8000002a:	8fd9                	or	a5,a5,a4

static inline void
w_menvcfg(uint64 x)
{
  // asm volatile("csrw menvcfg, %0" : : "r" (x));
  asm volatile("csrw 0x30a, %0" : : "r"(x));
    8000002c:	30a79073          	csrw	0x30a,a5

static inline uint64
r_mcounteren()
{
  uint64 x;
  asm volatile("csrr %0, mcounteren" : "=r"(x));
    80000030:	306027f3          	csrr	a5,mcounteren

  // allow supervisor to use stimecmp and time.
  w_mcounteren(r_mcounteren() | 2);
    80000034:	0027e793          	ori	a5,a5,2
  asm volatile("csrw mcounteren, %0" : : "r"(x));
    80000038:	30679073          	csrw	mcounteren,a5
// machine-mode cycle counter
static inline uint64
r_time()
{
  uint64 x;
  asm volatile("csrr %0, time" : "=r"(x));
    8000003c:	c01027f3          	rdtime	a5

  // ask for the very first timer interrupt.
  w_stimecmp(r_time() + 1000000);
    80000040:	000f4737          	lui	a4,0xf4
    80000044:	24070713          	addi	a4,a4,576 # f4240 <_entry-0x7ff0bdc0>
    80000048:	97ba                	add	a5,a5,a4
  asm volatile("csrw 0x14d, %0" : : "r"(x));
    8000004a:	14d79073          	csrw	stimecmp,a5
}
    8000004e:	6422                	ld	s0,8(sp)
    80000050:	0141                	addi	sp,sp,16
    80000052:	8082                	ret

0000000080000054 <start>:
{
    80000054:	1141                	addi	sp,sp,-16
    80000056:	e406                	sd	ra,8(sp)
    80000058:	e022                	sd	s0,0(sp)
    8000005a:	0800                	addi	s0,sp,16
  asm volatile("csrr %0, mstatus" : "=r"(x));
    8000005c:	300027f3          	csrr	a5,mstatus
  x &= ~MSTATUS_MPP_MASK;
    80000060:	7779                	lui	a4,0xffffe
    80000062:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7ffd953f>
    80000066:	8ff9                	and	a5,a5,a4
  x |= MSTATUS_MPP_S;
    80000068:	6705                	lui	a4,0x1
    8000006a:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    8000006e:	8fd9                	or	a5,a5,a4
  asm volatile("csrw mstatus, %0" : : "r"(x));
    80000070:	30079073          	csrw	mstatus,a5
  asm volatile("csrw mepc, %0" : : "r"(x));
    80000074:	00001797          	auipc	a5,0x1
    80000078:	dbc78793          	addi	a5,a5,-580 # 80000e30 <main>
    8000007c:	34179073          	csrw	mepc,a5
  asm volatile("csrw satp, %0" : : "r"(x));
    80000080:	4781                	li	a5,0
    80000082:	18079073          	csrw	satp,a5
  asm volatile("csrw medeleg, %0" : : "r"(x));
    80000086:	67c1                	lui	a5,0x10
    80000088:	17fd                	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    8000008a:	30279073          	csrw	medeleg,a5
  asm volatile("csrw mideleg, %0" : : "r"(x));
    8000008e:	30379073          	csrw	mideleg,a5
  asm volatile("csrr %0, sie" : "=r"(x));
    80000092:	104027f3          	csrr	a5,sie
  w_sie(r_sie() | SIE_SEIE | SIE_STIE);
    80000096:	2207e793          	ori	a5,a5,544
  asm volatile("csrw sie, %0" : : "r"(x));
    8000009a:	10479073          	csrw	sie,a5
  asm volatile("csrw pmpaddr0, %0" : : "r"(x));
    8000009e:	57fd                	li	a5,-1
    800000a0:	83a9                	srli	a5,a5,0xa
    800000a2:	3b079073          	csrw	pmpaddr0,a5
  asm volatile("csrw pmpcfg0, %0" : : "r"(x));
    800000a6:	47bd                	li	a5,15
    800000a8:	3a079073          	csrw	pmpcfg0,a5
  asm volatile("csrr %0, 0x30a" : "=r"(x));
    800000ac:	30a027f3          	csrr	a5,0x30a
  w_menvcfg(r_menvcfg() | MENVCFG_ADUE);
    800000b0:	4705                	li	a4,1
    800000b2:	1776                	slli	a4,a4,0x3d
    800000b4:	8fd9                	or	a5,a5,a4
  asm volatile("csrw 0x30a, %0" : : "r"(x));
    800000b6:	30a79073          	csrw	0x30a,a5
  timerinit();
    800000ba:	f63ff0ef          	jal	8000001c <timerinit>
  asm volatile("csrr %0, mhartid" : "=r"(x));
    800000be:	f14027f3          	csrr	a5,mhartid
  w_tp(id);
    800000c2:	2781                	sext.w	a5,a5
}

static inline void
w_tp(uint64 x)
{
  asm volatile("mv tp, %0" : : "r"(x));
    800000c4:	823e                	mv	tp,a5
  asm volatile("mret");
    800000c6:	30200073          	mret
}
    800000ca:	60a2                	ld	ra,8(sp)
    800000cc:	6402                	ld	s0,0(sp)
    800000ce:	0141                	addi	sp,sp,16
    800000d0:	8082                	ret

00000000800000d2 <consolewrite>:
// user write() system calls to the console go here.
// uses sleep() and UART interrupts.
//
int
consolewrite(int user_src, uint64 src, int n)
{
    800000d2:	7119                	addi	sp,sp,-128
    800000d4:	fc86                	sd	ra,120(sp)
    800000d6:	f8a2                	sd	s0,112(sp)
    800000d8:	f4a6                	sd	s1,104(sp)
    800000da:	0100                	addi	s0,sp,128
  char buf[32]; // move batches from user space to uart.
  int i = 0;

  while (i < n) {
    800000dc:	06c05a63          	blez	a2,80000150 <consolewrite+0x7e>
    800000e0:	f0ca                	sd	s2,96(sp)
    800000e2:	ecce                	sd	s3,88(sp)
    800000e4:	e8d2                	sd	s4,80(sp)
    800000e6:	e4d6                	sd	s5,72(sp)
    800000e8:	e0da                	sd	s6,64(sp)
    800000ea:	fc5e                	sd	s7,56(sp)
    800000ec:	f862                	sd	s8,48(sp)
    800000ee:	f466                	sd	s9,40(sp)
    800000f0:	8aaa                	mv	s5,a0
    800000f2:	8b2e                	mv	s6,a1
    800000f4:	8a32                	mv	s4,a2
  int i = 0;
    800000f6:	4481                	li	s1,0
    int nn = sizeof(buf);
    if (nn > n - i)
    800000f8:	02000c13          	li	s8,32
    800000fc:	02000c93          	li	s9,32
      nn = n - i;
    if (either_copyin(buf, user_src, src + i, nn) == -1)
    80000100:	5bfd                	li	s7,-1
    80000102:	a035                	j	8000012e <consolewrite+0x5c>
    if (nn > n - i)
    80000104:	0009099b          	sext.w	s3,s2
    if (either_copyin(buf, user_src, src + i, nn) == -1)
    80000108:	86ce                	mv	a3,s3
    8000010a:	01648633          	add	a2,s1,s6
    8000010e:	85d6                	mv	a1,s5
    80000110:	f8040513          	addi	a0,s0,-128
    80000114:	674020ef          	jal	80002788 <either_copyin>
    80000118:	03750e63          	beq	a0,s7,80000154 <consolewrite+0x82>
      break;
    uartwrite(buf, nn);
    8000011c:	85ce                	mv	a1,s3
    8000011e:	f8040513          	addi	a0,s0,-128
    80000122:	786000ef          	jal	800008a8 <uartwrite>
    i += nn;
    80000126:	009904bb          	addw	s1,s2,s1
  while (i < n) {
    8000012a:	0144da63          	bge	s1,s4,8000013e <consolewrite+0x6c>
    if (nn > n - i)
    8000012e:	409a093b          	subw	s2,s4,s1
    80000132:	0009079b          	sext.w	a5,s2
    80000136:	fcfc57e3          	bge	s8,a5,80000104 <consolewrite+0x32>
    8000013a:	8966                	mv	s2,s9
    8000013c:	b7e1                	j	80000104 <consolewrite+0x32>
    8000013e:	7906                	ld	s2,96(sp)
    80000140:	69e6                	ld	s3,88(sp)
    80000142:	6a46                	ld	s4,80(sp)
    80000144:	6aa6                	ld	s5,72(sp)
    80000146:	6b06                	ld	s6,64(sp)
    80000148:	7be2                	ld	s7,56(sp)
    8000014a:	7c42                	ld	s8,48(sp)
    8000014c:	7ca2                	ld	s9,40(sp)
    8000014e:	a819                	j	80000164 <consolewrite+0x92>
  int i = 0;
    80000150:	4481                	li	s1,0
    80000152:	a809                	j	80000164 <consolewrite+0x92>
    80000154:	7906                	ld	s2,96(sp)
    80000156:	69e6                	ld	s3,88(sp)
    80000158:	6a46                	ld	s4,80(sp)
    8000015a:	6aa6                	ld	s5,72(sp)
    8000015c:	6b06                	ld	s6,64(sp)
    8000015e:	7be2                	ld	s7,56(sp)
    80000160:	7c42                	ld	s8,48(sp)
    80000162:	7ca2                	ld	s9,40(sp)
  }

  return i;
}
    80000164:	8526                	mv	a0,s1
    80000166:	70e6                	ld	ra,120(sp)
    80000168:	7446                	ld	s0,112(sp)
    8000016a:	74a6                	ld	s1,104(sp)
    8000016c:	6109                	addi	sp,sp,128
    8000016e:	8082                	ret

0000000080000170 <consoleread>:
// user_dst indicates whether dst is a user
// or kernel address.
//
int
consoleread(int user_dst, uint64 dst, int n)
{
    80000170:	711d                	addi	sp,sp,-96
    80000172:	ec86                	sd	ra,88(sp)
    80000174:	e8a2                	sd	s0,80(sp)
    80000176:	e4a6                	sd	s1,72(sp)
    80000178:	e0ca                	sd	s2,64(sp)
    8000017a:	fc4e                	sd	s3,56(sp)
    8000017c:	f852                	sd	s4,48(sp)
    8000017e:	f456                	sd	s5,40(sp)
    80000180:	f05a                	sd	s6,32(sp)
    80000182:	1080                	addi	s0,sp,96
    80000184:	8aaa                	mv	s5,a0
    80000186:	8a2e                	mv	s4,a1
    80000188:	89b2                	mv	s3,a2
  uint target;
  int c;
  char cbuf;

  target = n;
    8000018a:	00060b1b          	sext.w	s6,a2
  acquire(&cons.lock);
    8000018e:	00014517          	auipc	a0,0x14
    80000192:	80250513          	addi	a0,a0,-2046 # 80013990 <cons>
    80000196:	23d000ef          	jal	80000bd2 <acquire>
  while (n > 0) {
    // wait until interrupt handler has put some
    // input into cons.buffer.
    while (cons.r == cons.w) {
    8000019a:	00013497          	auipc	s1,0x13
    8000019e:	7f648493          	addi	s1,s1,2038 # 80013990 <cons>
      if (killed(myproc())) {
        release(&cons.lock);
        return -1;
      }
      sleep_prepare(&cons.r);
    800001a2:	00014917          	auipc	s2,0x14
    800001a6:	88690913          	addi	s2,s2,-1914 # 80013a28 <cons+0x98>
  while (n > 0) {
    800001aa:	0d305463          	blez	s3,80000272 <consoleread+0x102>
    while (cons.r == cons.w) {
    800001ae:	0984a783          	lw	a5,152(s1)
    800001b2:	09c4a703          	lw	a4,156(s1)
    800001b6:	0af71963          	bne	a4,a5,80000268 <consoleread+0xf8>
      if (killed(myproc())) {
    800001ba:	353010ef          	jal	80001d0c <myproc>
    800001be:	444020ef          	jal	80002602 <killed>
    800001c2:	e925                	bnez	a0,80000232 <consoleread+0xc2>
      sleep_prepare(&cons.r);
    800001c4:	854a                	mv	a0,s2
    800001c6:	1e2020ef          	jal	800023a8 <sleep_prepare>
      release(&cons.lock);
    800001ca:	8526                	mv	a0,s1
    800001cc:	293000ef          	jal	80000c5e <release>
      sleep();
    800001d0:	214020ef          	jal	800023e4 <sleep>
      acquire(&cons.lock);
    800001d4:	8526                	mv	a0,s1
    800001d6:	1fd000ef          	jal	80000bd2 <acquire>
    while (cons.r == cons.w) {
    800001da:	0984a783          	lw	a5,152(s1)
    800001de:	09c4a703          	lw	a4,156(s1)
    800001e2:	fcf70ce3          	beq	a4,a5,800001ba <consoleread+0x4a>
    800001e6:	ec5e                	sd	s7,24(sp)
    }

    c = cons.buf[cons.r++ % INPUT_BUF_SIZE];
    800001e8:	00013717          	auipc	a4,0x13
    800001ec:	7a870713          	addi	a4,a4,1960 # 80013990 <cons>
    800001f0:	0017869b          	addiw	a3,a5,1
    800001f4:	08d72c23          	sw	a3,152(a4)
    800001f8:	07f7f693          	andi	a3,a5,127
    800001fc:	9736                	add	a4,a4,a3
    800001fe:	01874703          	lbu	a4,24(a4)
    80000202:	00070b9b          	sext.w	s7,a4

    if (c == C('D')) { // end-of-file
    80000206:	4691                	li	a3,4
    80000208:	04db8663          	beq	s7,a3,80000254 <consoleread+0xe4>
      }
      break;
    }

    // copy the input byte to the user-space buffer.
    cbuf = c;
    8000020c:	fae407a3          	sb	a4,-81(s0)
    if (either_copyout(user_dst, dst, &cbuf, 1) == -1)
    80000210:	4685                	li	a3,1
    80000212:	faf40613          	addi	a2,s0,-81
    80000216:	85d2                	mv	a1,s4
    80000218:	8556                	mv	a0,s5
    8000021a:	522020ef          	jal	8000273c <either_copyout>
    8000021e:	57fd                	li	a5,-1
    80000220:	04f50863          	beq	a0,a5,80000270 <consoleread+0x100>
      break;

    dst++;
    80000224:	0a05                	addi	s4,s4,1
    --n;
    80000226:	39fd                	addiw	s3,s3,-1

    if (c == '\n') {
    80000228:	47a9                	li	a5,10
    8000022a:	04fb8d63          	beq	s7,a5,80000284 <consoleread+0x114>
    8000022e:	6be2                	ld	s7,24(sp)
    80000230:	bfad                	j	800001aa <consoleread+0x3a>
        release(&cons.lock);
    80000232:	00013517          	auipc	a0,0x13
    80000236:	75e50513          	addi	a0,a0,1886 # 80013990 <cons>
    8000023a:	225000ef          	jal	80000c5e <release>
        return -1;
    8000023e:	557d                	li	a0,-1
    }
  }
  release(&cons.lock);

  return target - n;
}
    80000240:	60e6                	ld	ra,88(sp)
    80000242:	6446                	ld	s0,80(sp)
    80000244:	64a6                	ld	s1,72(sp)
    80000246:	6906                	ld	s2,64(sp)
    80000248:	79e2                	ld	s3,56(sp)
    8000024a:	7a42                	ld	s4,48(sp)
    8000024c:	7aa2                	ld	s5,40(sp)
    8000024e:	7b02                	ld	s6,32(sp)
    80000250:	6125                	addi	sp,sp,96
    80000252:	8082                	ret
      if (n < target) {
    80000254:	0009871b          	sext.w	a4,s3
    80000258:	01677a63          	bgeu	a4,s6,8000026c <consoleread+0xfc>
        cons.r--;
    8000025c:	00013717          	auipc	a4,0x13
    80000260:	7cf72623          	sw	a5,1996(a4) # 80013a28 <cons+0x98>
    80000264:	6be2                	ld	s7,24(sp)
    80000266:	a031                	j	80000272 <consoleread+0x102>
    80000268:	ec5e                	sd	s7,24(sp)
    8000026a:	bfbd                	j	800001e8 <consoleread+0x78>
    8000026c:	6be2                	ld	s7,24(sp)
    8000026e:	a011                	j	80000272 <consoleread+0x102>
    80000270:	6be2                	ld	s7,24(sp)
  release(&cons.lock);
    80000272:	00013517          	auipc	a0,0x13
    80000276:	71e50513          	addi	a0,a0,1822 # 80013990 <cons>
    8000027a:	1e5000ef          	jal	80000c5e <release>
  return target - n;
    8000027e:	413b053b          	subw	a0,s6,s3
    80000282:	bf7d                	j	80000240 <consoleread+0xd0>
    80000284:	6be2                	ld	s7,24(sp)
    80000286:	b7f5                	j	80000272 <consoleread+0x102>

0000000080000288 <consputc>:
{
    80000288:	1141                	addi	sp,sp,-16
    8000028a:	e406                	sd	ra,8(sp)
    8000028c:	e022                	sd	s0,0(sp)
    8000028e:	0800                	addi	s0,sp,16
  if (c == BACKSPACE) {
    80000290:	10000793          	li	a5,256
    80000294:	00f50863          	beq	a0,a5,800002a4 <consputc+0x1c>
    uartputc_sync(c);
    80000298:	696000ef          	jal	8000092e <uartputc_sync>
}
    8000029c:	60a2                	ld	ra,8(sp)
    8000029e:	6402                	ld	s0,0(sp)
    800002a0:	0141                	addi	sp,sp,16
    800002a2:	8082                	ret
    uartputc_sync('\b');
    800002a4:	4521                	li	a0,8
    800002a6:	688000ef          	jal	8000092e <uartputc_sync>
    uartputc_sync(' ');
    800002aa:	02000513          	li	a0,32
    800002ae:	680000ef          	jal	8000092e <uartputc_sync>
    uartputc_sync('\b');
    800002b2:	4521                	li	a0,8
    800002b4:	67a000ef          	jal	8000092e <uartputc_sync>
    800002b8:	b7d5                	j	8000029c <consputc+0x14>

00000000800002ba <consoleintr>:
// do erase/kill processing, append to cons.buf,
// wake up consoleread() if a whole line has arrived.
//
void
consoleintr(int c)
{
    800002ba:	1101                	addi	sp,sp,-32
    800002bc:	ec06                	sd	ra,24(sp)
    800002be:	e822                	sd	s0,16(sp)
    800002c0:	e426                	sd	s1,8(sp)
    800002c2:	1000                	addi	s0,sp,32
    800002c4:	84aa                	mv	s1,a0
  acquire(&cons.lock);
    800002c6:	00013517          	auipc	a0,0x13
    800002ca:	6ca50513          	addi	a0,a0,1738 # 80013990 <cons>
    800002ce:	105000ef          	jal	80000bd2 <acquire>

  switch (c) {
    800002d2:	47d5                	li	a5,21
    800002d4:	08f48f63          	beq	s1,a5,80000372 <consoleintr+0xb8>
    800002d8:	0297c563          	blt	a5,s1,80000302 <consoleintr+0x48>
    800002dc:	47a1                	li	a5,8
    800002de:	0ef48463          	beq	s1,a5,800003c6 <consoleintr+0x10c>
    800002e2:	47c1                	li	a5,16
    800002e4:	10f49563          	bne	s1,a5,800003ee <consoleintr+0x134>
  case C('P'): // Print process list.
    procdump();
    800002e8:	4ec020ef          	jal	800027d4 <procdump>
      }
    }
    break;
  }

  release(&cons.lock);
    800002ec:	00013517          	auipc	a0,0x13
    800002f0:	6a450513          	addi	a0,a0,1700 # 80013990 <cons>
    800002f4:	16b000ef          	jal	80000c5e <release>
}
    800002f8:	60e2                	ld	ra,24(sp)
    800002fa:	6442                	ld	s0,16(sp)
    800002fc:	64a2                	ld	s1,8(sp)
    800002fe:	6105                	addi	sp,sp,32
    80000300:	8082                	ret
  switch (c) {
    80000302:	07f00793          	li	a5,127
    80000306:	0cf48063          	beq	s1,a5,800003c6 <consoleintr+0x10c>
    if (c != 0 && cons.e - cons.r < INPUT_BUF_SIZE) {
    8000030a:	00013717          	auipc	a4,0x13
    8000030e:	68670713          	addi	a4,a4,1670 # 80013990 <cons>
    80000312:	0a072783          	lw	a5,160(a4)
    80000316:	09872703          	lw	a4,152(a4)
    8000031a:	9f99                	subw	a5,a5,a4
    8000031c:	07f00713          	li	a4,127
    80000320:	fcf766e3          	bltu	a4,a5,800002ec <consoleintr+0x32>
      c = (c == '\r') ? '\n' : c;
    80000324:	47b5                	li	a5,13
    80000326:	0cf48763          	beq	s1,a5,800003f4 <consoleintr+0x13a>
      consputc(c);
    8000032a:	8526                	mv	a0,s1
    8000032c:	f5dff0ef          	jal	80000288 <consputc>
      cons.buf[cons.e++ % INPUT_BUF_SIZE] = c;
    80000330:	00013797          	auipc	a5,0x13
    80000334:	66078793          	addi	a5,a5,1632 # 80013990 <cons>
    80000338:	0a07a683          	lw	a3,160(a5)
    8000033c:	0016871b          	addiw	a4,a3,1
    80000340:	0007061b          	sext.w	a2,a4
    80000344:	0ae7a023          	sw	a4,160(a5)
    80000348:	07f6f693          	andi	a3,a3,127
    8000034c:	97b6                	add	a5,a5,a3
    8000034e:	00978c23          	sb	s1,24(a5)
      if (c == '\n' || c == C('D') || cons.e - cons.r == INPUT_BUF_SIZE) {
    80000352:	47a9                	li	a5,10
    80000354:	0cf48563          	beq	s1,a5,8000041e <consoleintr+0x164>
    80000358:	4791                	li	a5,4
    8000035a:	0cf48263          	beq	s1,a5,8000041e <consoleintr+0x164>
    8000035e:	00013797          	auipc	a5,0x13
    80000362:	6ca7a783          	lw	a5,1738(a5) # 80013a28 <cons+0x98>
    80000366:	9f1d                	subw	a4,a4,a5
    80000368:	08000793          	li	a5,128
    8000036c:	f8f710e3          	bne	a4,a5,800002ec <consoleintr+0x32>
    80000370:	a07d                	j	8000041e <consoleintr+0x164>
    80000372:	e04a                	sd	s2,0(sp)
    while (cons.e != cons.w &&
    80000374:	00013717          	auipc	a4,0x13
    80000378:	61c70713          	addi	a4,a4,1564 # 80013990 <cons>
    8000037c:	0a072783          	lw	a5,160(a4)
    80000380:	09c72703          	lw	a4,156(a4)
           cons.buf[(cons.e - 1) % INPUT_BUF_SIZE] != '\n') {
    80000384:	00013497          	auipc	s1,0x13
    80000388:	60c48493          	addi	s1,s1,1548 # 80013990 <cons>
    while (cons.e != cons.w &&
    8000038c:	4929                	li	s2,10
    8000038e:	02f70863          	beq	a4,a5,800003be <consoleintr+0x104>
           cons.buf[(cons.e - 1) % INPUT_BUF_SIZE] != '\n') {
    80000392:	37fd                	addiw	a5,a5,-1
    80000394:	07f7f713          	andi	a4,a5,127
    80000398:	9726                	add	a4,a4,s1
    while (cons.e != cons.w &&
    8000039a:	01874703          	lbu	a4,24(a4)
    8000039e:	03270263          	beq	a4,s2,800003c2 <consoleintr+0x108>
      cons.e--;
    800003a2:	0af4a023          	sw	a5,160(s1)
      consputc(BACKSPACE);
    800003a6:	10000513          	li	a0,256
    800003aa:	edfff0ef          	jal	80000288 <consputc>
    while (cons.e != cons.w &&
    800003ae:	0a04a783          	lw	a5,160(s1)
    800003b2:	09c4a703          	lw	a4,156(s1)
    800003b6:	fcf71ee3          	bne	a4,a5,80000392 <consoleintr+0xd8>
    800003ba:	6902                	ld	s2,0(sp)
    800003bc:	bf05                	j	800002ec <consoleintr+0x32>
    800003be:	6902                	ld	s2,0(sp)
    800003c0:	b735                	j	800002ec <consoleintr+0x32>
    800003c2:	6902                	ld	s2,0(sp)
    800003c4:	b725                	j	800002ec <consoleintr+0x32>
    if (cons.e != cons.w) {
    800003c6:	00013717          	auipc	a4,0x13
    800003ca:	5ca70713          	addi	a4,a4,1482 # 80013990 <cons>
    800003ce:	0a072783          	lw	a5,160(a4)
    800003d2:	09c72703          	lw	a4,156(a4)
    800003d6:	f0f70be3          	beq	a4,a5,800002ec <consoleintr+0x32>
      cons.e--;
    800003da:	37fd                	addiw	a5,a5,-1
    800003dc:	00013717          	auipc	a4,0x13
    800003e0:	64f72a23          	sw	a5,1620(a4) # 80013a30 <cons+0xa0>
      consputc(BACKSPACE);
    800003e4:	10000513          	li	a0,256
    800003e8:	ea1ff0ef          	jal	80000288 <consputc>
    800003ec:	b701                	j	800002ec <consoleintr+0x32>
    if (c != 0 && cons.e - cons.r < INPUT_BUF_SIZE) {
    800003ee:	ee048fe3          	beqz	s1,800002ec <consoleintr+0x32>
    800003f2:	bf21                	j	8000030a <consoleintr+0x50>
      consputc(c);
    800003f4:	4529                	li	a0,10
    800003f6:	e93ff0ef          	jal	80000288 <consputc>
      cons.buf[cons.e++ % INPUT_BUF_SIZE] = c;
    800003fa:	00013797          	auipc	a5,0x13
    800003fe:	59678793          	addi	a5,a5,1430 # 80013990 <cons>
    80000402:	0a07a703          	lw	a4,160(a5)
    80000406:	0017069b          	addiw	a3,a4,1
    8000040a:	0006861b          	sext.w	a2,a3
    8000040e:	0ad7a023          	sw	a3,160(a5)
    80000412:	07f77713          	andi	a4,a4,127
    80000416:	97ba                	add	a5,a5,a4
    80000418:	4729                	li	a4,10
    8000041a:	00e78c23          	sb	a4,24(a5)
        cons.w = cons.e;
    8000041e:	00013797          	auipc	a5,0x13
    80000422:	60c7a723          	sw	a2,1550(a5) # 80013a2c <cons+0x9c>
        wakeup(&cons.r);
    80000426:	00013517          	auipc	a0,0x13
    8000042a:	60250513          	addi	a0,a0,1538 # 80013a28 <cons+0x98>
    8000042e:	7e7010ef          	jal	80002414 <wakeup>
    80000432:	bd6d                	j	800002ec <consoleintr+0x32>

0000000080000434 <consoleinit>:

void
consoleinit(void)
{
    80000434:	1141                	addi	sp,sp,-16
    80000436:	e406                	sd	ra,8(sp)
    80000438:	e022                	sd	s0,0(sp)
    8000043a:	0800                	addi	s0,sp,16
  initlock(&cons.lock, "cons");
    8000043c:	00008597          	auipc	a1,0x8
    80000440:	bc458593          	addi	a1,a1,-1084 # 80008000 <etext>
    80000444:	00013517          	auipc	a0,0x13
    80000448:	54c50513          	addi	a0,a0,1356 # 80013990 <cons>
    8000044c:	710000ef          	jal	80000b5c <initlock>

  uartinit();
    80000450:	400000ef          	jal	80000850 <uartinit>

  // connect read and write system calls
  // to consoleread and consolewrite.
  devsw[CONSOLE].read = consoleread;
    80000454:	00024797          	auipc	a5,0x24
    80000458:	cd478793          	addi	a5,a5,-812 # 80024128 <devsw>
    8000045c:	00000717          	auipc	a4,0x0
    80000460:	d1470713          	addi	a4,a4,-748 # 80000170 <consoleread>
    80000464:	eb98                	sd	a4,16(a5)
  devsw[CONSOLE].write = consolewrite;
    80000466:	00000717          	auipc	a4,0x0
    8000046a:	c6c70713          	addi	a4,a4,-916 # 800000d2 <consolewrite>
    8000046e:	ef98                	sd	a4,24(a5)
}
    80000470:	60a2                	ld	ra,8(sp)
    80000472:	6402                	ld	s0,0(sp)
    80000474:	0141                	addi	sp,sp,16
    80000476:	8082                	ret

0000000080000478 <printint>:

static char digits[] = "0123456789abcdef";

static void
printint(long long xx, int base, int sign)
{
    80000478:	7139                	addi	sp,sp,-64
    8000047a:	fc06                	sd	ra,56(sp)
    8000047c:	f822                	sd	s0,48(sp)
    8000047e:	0080                	addi	s0,sp,64
  char buf[20];
  int i;
  unsigned long long x;

  if (sign && (sign = (xx < 0)))
    80000480:	c219                	beqz	a2,80000486 <printint+0xe>
    80000482:	08054063          	bltz	a0,80000502 <printint+0x8a>
    x = -xx;
  else
    x = xx;
    80000486:	4881                	li	a7,0
    80000488:	fc840693          	addi	a3,s0,-56

  i = 0;
    8000048c:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
    8000048e:	00008617          	auipc	a2,0x8
    80000492:	40a60613          	addi	a2,a2,1034 # 80008898 <digits>
    80000496:	883e                	mv	a6,a5
    80000498:	2785                	addiw	a5,a5,1
    8000049a:	02b57733          	remu	a4,a0,a1
    8000049e:	9732                	add	a4,a4,a2
    800004a0:	00074703          	lbu	a4,0(a4)
    800004a4:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
    800004a8:	872a                	mv	a4,a0
    800004aa:	02b55533          	divu	a0,a0,a1
    800004ae:	0685                	addi	a3,a3,1
    800004b0:	feb773e3          	bgeu	a4,a1,80000496 <printint+0x1e>

  if (sign)
    800004b4:	00088a63          	beqz	a7,800004c8 <printint+0x50>
    buf[i++] = '-';
    800004b8:	1781                	addi	a5,a5,-32
    800004ba:	97a2                	add	a5,a5,s0
    800004bc:	02d00713          	li	a4,45
    800004c0:	fee78423          	sb	a4,-24(a5)
    800004c4:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
    800004c8:	02f05963          	blez	a5,800004fa <printint+0x82>
    800004cc:	f426                	sd	s1,40(sp)
    800004ce:	f04a                	sd	s2,32(sp)
    800004d0:	fc840713          	addi	a4,s0,-56
    800004d4:	00f704b3          	add	s1,a4,a5
    800004d8:	fff70913          	addi	s2,a4,-1
    800004dc:	993e                	add	s2,s2,a5
    800004de:	37fd                	addiw	a5,a5,-1
    800004e0:	1782                	slli	a5,a5,0x20
    800004e2:	9381                	srli	a5,a5,0x20
    800004e4:	40f90933          	sub	s2,s2,a5
    consputc(buf[i]);
    800004e8:	fff4c503          	lbu	a0,-1(s1)
    800004ec:	d9dff0ef          	jal	80000288 <consputc>
  while (--i >= 0)
    800004f0:	14fd                	addi	s1,s1,-1
    800004f2:	ff249be3          	bne	s1,s2,800004e8 <printint+0x70>
    800004f6:	74a2                	ld	s1,40(sp)
    800004f8:	7902                	ld	s2,32(sp)
}
    800004fa:	70e2                	ld	ra,56(sp)
    800004fc:	7442                	ld	s0,48(sp)
    800004fe:	6121                	addi	sp,sp,64
    80000500:	8082                	ret
    x = -xx;
    80000502:	40a00533          	neg	a0,a0
  if (sign && (sign = (xx < 0)))
    80000506:	4885                	li	a7,1
    x = -xx;
    80000508:	b741                	j	80000488 <printint+0x10>

000000008000050a <printk>:
}

// Print to the console.
int
printk(char *fmt, ...)
{
    8000050a:	7131                	addi	sp,sp,-192
    8000050c:	fc86                	sd	ra,120(sp)
    8000050e:	f8a2                	sd	s0,112(sp)
    80000510:	e8d2                	sd	s4,80(sp)
    80000512:	0100                	addi	s0,sp,128
    80000514:	8a2a                	mv	s4,a0
    80000516:	e40c                	sd	a1,8(s0)
    80000518:	e810                	sd	a2,16(s0)
    8000051a:	ec14                	sd	a3,24(s0)
    8000051c:	f018                	sd	a4,32(s0)
    8000051e:	f41c                	sd	a5,40(s0)
    80000520:	03043823          	sd	a6,48(s0)
    80000524:	03143c23          	sd	a7,56(s0)
  va_list ap;
  int i, cx, c0, c1, c2;
  char *s;

  if (panicking == 0)
    80000528:	0000b797          	auipc	a5,0xb
    8000052c:	43c7a783          	lw	a5,1084(a5) # 8000b964 <panicking>
    80000530:	c3a1                	beqz	a5,80000570 <printk+0x66>
    acquire(&pr.lock);

  va_start(ap, fmt);
    80000532:	00840793          	addi	a5,s0,8
    80000536:	f8f43423          	sd	a5,-120(s0)
  for (i = 0; (cx = fmt[i] & 0xff) != 0; i++) {
    8000053a:	000a4503          	lbu	a0,0(s4)
    8000053e:	28050763          	beqz	a0,800007cc <printk+0x2c2>
    80000542:	f4a6                	sd	s1,104(sp)
    80000544:	f0ca                	sd	s2,96(sp)
    80000546:	ecce                	sd	s3,88(sp)
    80000548:	e4d6                	sd	s5,72(sp)
    8000054a:	e0da                	sd	s6,64(sp)
    8000054c:	f862                	sd	s8,48(sp)
    8000054e:	f466                	sd	s9,40(sp)
    80000550:	f06a                	sd	s10,32(sp)
    80000552:	ec6e                	sd	s11,24(sp)
    80000554:	4981                	li	s3,0
    if (cx != '%') {
    80000556:	02500a93          	li	s5,37
    c1 = c2 = 0;
    if (c0)
      c1 = fmt[i + 1] & 0xff;
    if (c1)
      c2 = fmt[i + 2] & 0xff;
    if (c0 == 'd') {
    8000055a:	06400b13          	li	s6,100
      printint(va_arg(ap, int), 10, 1);
    } else if (c0 == 'l' && c1 == 'd') {
    8000055e:	06c00c13          	li	s8,108
      printint(va_arg(ap, uint64), 10, 1);
      i += 1;
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
      printint(va_arg(ap, uint64), 10, 1);
      i += 2;
    } else if (c0 == 'u') {
    80000562:	07500c93          	li	s9,117
      printint(va_arg(ap, uint64), 10, 0);
      i += 1;
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
      printint(va_arg(ap, uint64), 10, 0);
      i += 2;
    } else if (c0 == 'x') {
    80000566:	07800d13          	li	s10,120
      printint(va_arg(ap, uint64), 16, 0);
      i += 1;
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
      printint(va_arg(ap, uint64), 16, 0);
      i += 2;
    } else if (c0 == 'p') {
    8000056a:	07000d93          	li	s11,112
    8000056e:	a01d                	j	80000594 <printk+0x8a>
    acquire(&pr.lock);
    80000570:	00013517          	auipc	a0,0x13
    80000574:	4c850513          	addi	a0,a0,1224 # 80013a38 <pr>
    80000578:	65a000ef          	jal	80000bd2 <acquire>
    8000057c:	bf5d                	j	80000532 <printk+0x28>
      consputc(cx);
    8000057e:	d0bff0ef          	jal	80000288 <consputc>
      continue;
    80000582:	84ce                	mv	s1,s3
  for (i = 0; (cx = fmt[i] & 0xff) != 0; i++) {
    80000584:	0014899b          	addiw	s3,s1,1
    80000588:	013a07b3          	add	a5,s4,s3
    8000058c:	0007c503          	lbu	a0,0(a5)
    80000590:	20050b63          	beqz	a0,800007a6 <printk+0x29c>
    if (cx != '%') {
    80000594:	ff5515e3          	bne	a0,s5,8000057e <printk+0x74>
    i++;
    80000598:	0019849b          	addiw	s1,s3,1
    c0 = fmt[i + 0] & 0xff;
    8000059c:	009a07b3          	add	a5,s4,s1
    800005a0:	0007c903          	lbu	s2,0(a5)
    if (c0)
    800005a4:	20090b63          	beqz	s2,800007ba <printk+0x2b0>
      c1 = fmt[i + 1] & 0xff;
    800005a8:	0017c783          	lbu	a5,1(a5)
    c1 = c2 = 0;
    800005ac:	86be                	mv	a3,a5
    if (c1)
    800005ae:	c789                	beqz	a5,800005b8 <printk+0xae>
      c2 = fmt[i + 2] & 0xff;
    800005b0:	009a0733          	add	a4,s4,s1
    800005b4:	00274683          	lbu	a3,2(a4)
    if (c0 == 'd') {
    800005b8:	03690963          	beq	s2,s6,800005ea <printk+0xe0>
    } else if (c0 == 'l' && c1 == 'd') {
    800005bc:	05890363          	beq	s2,s8,80000602 <printk+0xf8>
    } else if (c0 == 'u') {
    800005c0:	0d990663          	beq	s2,s9,8000068c <printk+0x182>
    } else if (c0 == 'x') {
    800005c4:	11a90d63          	beq	s2,s10,800006de <printk+0x1d4>
    } else if (c0 == 'p') {
    800005c8:	15b90663          	beq	s2,s11,80000714 <printk+0x20a>
      printptr(va_arg(ap, uint64));
    } else if (c0 == 'c') {
    800005cc:	06300793          	li	a5,99
    800005d0:	18f90563          	beq	s2,a5,8000075a <printk+0x250>
      consputc(va_arg(ap, uint));
    } else if (c0 == 's') {
    800005d4:	07300793          	li	a5,115
    800005d8:	18f90b63          	beq	s2,a5,8000076e <printk+0x264>
      if ((s = va_arg(ap, char *)) == 0)
        s = "(null)";
      for (; *s; s++)
        consputc(*s);
    } else if (c0 == '%') {
    800005dc:	03591b63          	bne	s2,s5,80000612 <printk+0x108>
      consputc('%');
    800005e0:	02500513          	li	a0,37
    800005e4:	ca5ff0ef          	jal	80000288 <consputc>
    800005e8:	bf71                	j	80000584 <printk+0x7a>
      printint(va_arg(ap, int), 10, 1);
    800005ea:	f8843783          	ld	a5,-120(s0)
    800005ee:	00878713          	addi	a4,a5,8
    800005f2:	f8e43423          	sd	a4,-120(s0)
    800005f6:	4605                	li	a2,1
    800005f8:	45a9                	li	a1,10
    800005fa:	4388                	lw	a0,0(a5)
    800005fc:	e7dff0ef          	jal	80000478 <printint>
    80000600:	b751                	j	80000584 <printk+0x7a>
    } else if (c0 == 'l' && c1 == 'd') {
    80000602:	01678f63          	beq	a5,s6,80000620 <printk+0x116>
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
    80000606:	03878b63          	beq	a5,s8,8000063c <printk+0x132>
    } else if (c0 == 'l' && c1 == 'u') {
    8000060a:	09978e63          	beq	a5,s9,800006a6 <printk+0x19c>
    } else if (c0 == 'l' && c1 == 'x') {
    8000060e:	0fa78563          	beq	a5,s10,800006f8 <printk+0x1ee>
    } else if (c0 == 0) {
      break;
    } else {
      // Print unknown % sequence to draw attention.
      consputc('%');
    80000612:	8556                	mv	a0,s5
    80000614:	c75ff0ef          	jal	80000288 <consputc>
      consputc(c0);
    80000618:	854a                	mv	a0,s2
    8000061a:	c6fff0ef          	jal	80000288 <consputc>
    8000061e:	b79d                	j	80000584 <printk+0x7a>
      printint(va_arg(ap, uint64), 10, 1);
    80000620:	f8843783          	ld	a5,-120(s0)
    80000624:	00878713          	addi	a4,a5,8
    80000628:	f8e43423          	sd	a4,-120(s0)
    8000062c:	4605                	li	a2,1
    8000062e:	45a9                	li	a1,10
    80000630:	6388                	ld	a0,0(a5)
    80000632:	e47ff0ef          	jal	80000478 <printint>
      i += 1;
    80000636:	0029849b          	addiw	s1,s3,2
    8000063a:	b7a9                	j	80000584 <printk+0x7a>
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
    8000063c:	06400793          	li	a5,100
    80000640:	02f68863          	beq	a3,a5,80000670 <printk+0x166>
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
    80000644:	07500793          	li	a5,117
    80000648:	06f68d63          	beq	a3,a5,800006c2 <printk+0x1b8>
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
    8000064c:	07800793          	li	a5,120
    80000650:	fcf691e3          	bne	a3,a5,80000612 <printk+0x108>
      printint(va_arg(ap, uint64), 16, 0);
    80000654:	f8843783          	ld	a5,-120(s0)
    80000658:	00878713          	addi	a4,a5,8
    8000065c:	f8e43423          	sd	a4,-120(s0)
    80000660:	4601                	li	a2,0
    80000662:	45c1                	li	a1,16
    80000664:	6388                	ld	a0,0(a5)
    80000666:	e13ff0ef          	jal	80000478 <printint>
      i += 2;
    8000066a:	0039849b          	addiw	s1,s3,3
    8000066e:	bf19                	j	80000584 <printk+0x7a>
      printint(va_arg(ap, uint64), 10, 1);
    80000670:	f8843783          	ld	a5,-120(s0)
    80000674:	00878713          	addi	a4,a5,8
    80000678:	f8e43423          	sd	a4,-120(s0)
    8000067c:	4605                	li	a2,1
    8000067e:	45a9                	li	a1,10
    80000680:	6388                	ld	a0,0(a5)
    80000682:	df7ff0ef          	jal	80000478 <printint>
      i += 2;
    80000686:	0039849b          	addiw	s1,s3,3
    8000068a:	bded                	j	80000584 <printk+0x7a>
      printint(va_arg(ap, uint32), 10, 0);
    8000068c:	f8843783          	ld	a5,-120(s0)
    80000690:	00878713          	addi	a4,a5,8
    80000694:	f8e43423          	sd	a4,-120(s0)
    80000698:	4601                	li	a2,0
    8000069a:	45a9                	li	a1,10
    8000069c:	0007e503          	lwu	a0,0(a5)
    800006a0:	dd9ff0ef          	jal	80000478 <printint>
    800006a4:	b5c5                	j	80000584 <printk+0x7a>
      printint(va_arg(ap, uint64), 10, 0);
    800006a6:	f8843783          	ld	a5,-120(s0)
    800006aa:	00878713          	addi	a4,a5,8
    800006ae:	f8e43423          	sd	a4,-120(s0)
    800006b2:	4601                	li	a2,0
    800006b4:	45a9                	li	a1,10
    800006b6:	6388                	ld	a0,0(a5)
    800006b8:	dc1ff0ef          	jal	80000478 <printint>
      i += 1;
    800006bc:	0029849b          	addiw	s1,s3,2
    800006c0:	b5d1                	j	80000584 <printk+0x7a>
      printint(va_arg(ap, uint64), 10, 0);
    800006c2:	f8843783          	ld	a5,-120(s0)
    800006c6:	00878713          	addi	a4,a5,8
    800006ca:	f8e43423          	sd	a4,-120(s0)
    800006ce:	4601                	li	a2,0
    800006d0:	45a9                	li	a1,10
    800006d2:	6388                	ld	a0,0(a5)
    800006d4:	da5ff0ef          	jal	80000478 <printint>
      i += 2;
    800006d8:	0039849b          	addiw	s1,s3,3
    800006dc:	b565                	j	80000584 <printk+0x7a>
      printint(va_arg(ap, uint32), 16, 0);
    800006de:	f8843783          	ld	a5,-120(s0)
    800006e2:	00878713          	addi	a4,a5,8
    800006e6:	f8e43423          	sd	a4,-120(s0)
    800006ea:	4601                	li	a2,0
    800006ec:	45c1                	li	a1,16
    800006ee:	0007e503          	lwu	a0,0(a5)
    800006f2:	d87ff0ef          	jal	80000478 <printint>
    800006f6:	b579                	j	80000584 <printk+0x7a>
      printint(va_arg(ap, uint64), 16, 0);
    800006f8:	f8843783          	ld	a5,-120(s0)
    800006fc:	00878713          	addi	a4,a5,8
    80000700:	f8e43423          	sd	a4,-120(s0)
    80000704:	4601                	li	a2,0
    80000706:	45c1                	li	a1,16
    80000708:	6388                	ld	a0,0(a5)
    8000070a:	d6fff0ef          	jal	80000478 <printint>
      i += 1;
    8000070e:	0029849b          	addiw	s1,s3,2
    80000712:	bd8d                	j	80000584 <printk+0x7a>
    80000714:	fc5e                	sd	s7,56(sp)
      printptr(va_arg(ap, uint64));
    80000716:	f8843783          	ld	a5,-120(s0)
    8000071a:	00878713          	addi	a4,a5,8
    8000071e:	f8e43423          	sd	a4,-120(s0)
    80000722:	0007b983          	ld	s3,0(a5)
  consputc('0');
    80000726:	03000513          	li	a0,48
    8000072a:	b5fff0ef          	jal	80000288 <consputc>
  consputc('x');
    8000072e:	07800513          	li	a0,120
    80000732:	b57ff0ef          	jal	80000288 <consputc>
    80000736:	4941                	li	s2,16
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    80000738:	00008b97          	auipc	s7,0x8
    8000073c:	160b8b93          	addi	s7,s7,352 # 80008898 <digits>
    80000740:	03c9d793          	srli	a5,s3,0x3c
    80000744:	97de                	add	a5,a5,s7
    80000746:	0007c503          	lbu	a0,0(a5)
    8000074a:	b3fff0ef          	jal	80000288 <consputc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    8000074e:	0992                	slli	s3,s3,0x4
    80000750:	397d                	addiw	s2,s2,-1
    80000752:	fe0917e3          	bnez	s2,80000740 <printk+0x236>
    80000756:	7be2                	ld	s7,56(sp)
    80000758:	b535                	j	80000584 <printk+0x7a>
      consputc(va_arg(ap, uint));
    8000075a:	f8843783          	ld	a5,-120(s0)
    8000075e:	00878713          	addi	a4,a5,8
    80000762:	f8e43423          	sd	a4,-120(s0)
    80000766:	4388                	lw	a0,0(a5)
    80000768:	b21ff0ef          	jal	80000288 <consputc>
    8000076c:	bd21                	j	80000584 <printk+0x7a>
      if ((s = va_arg(ap, char *)) == 0)
    8000076e:	f8843783          	ld	a5,-120(s0)
    80000772:	00878713          	addi	a4,a5,8
    80000776:	f8e43423          	sd	a4,-120(s0)
    8000077a:	0007b903          	ld	s2,0(a5)
    8000077e:	00090d63          	beqz	s2,80000798 <printk+0x28e>
      for (; *s; s++)
    80000782:	00094503          	lbu	a0,0(s2)
    80000786:	de050fe3          	beqz	a0,80000584 <printk+0x7a>
        consputc(*s);
    8000078a:	affff0ef          	jal	80000288 <consputc>
      for (; *s; s++)
    8000078e:	0905                	addi	s2,s2,1
    80000790:	00094503          	lbu	a0,0(s2)
    80000794:	f97d                	bnez	a0,8000078a <printk+0x280>
    80000796:	b3fd                	j	80000584 <printk+0x7a>
        s = "(null)";
    80000798:	00008917          	auipc	s2,0x8
    8000079c:	87090913          	addi	s2,s2,-1936 # 80008008 <etext+0x8>
      for (; *s; s++)
    800007a0:	02800513          	li	a0,40
    800007a4:	b7dd                	j	8000078a <printk+0x280>
    800007a6:	74a6                	ld	s1,104(sp)
    800007a8:	7906                	ld	s2,96(sp)
    800007aa:	69e6                	ld	s3,88(sp)
    800007ac:	6aa6                	ld	s5,72(sp)
    800007ae:	6b06                	ld	s6,64(sp)
    800007b0:	7c42                	ld	s8,48(sp)
    800007b2:	7ca2                	ld	s9,40(sp)
    800007b4:	7d02                	ld	s10,32(sp)
    800007b6:	6de2                	ld	s11,24(sp)
    800007b8:	a811                	j	800007cc <printk+0x2c2>
    800007ba:	74a6                	ld	s1,104(sp)
    800007bc:	7906                	ld	s2,96(sp)
    800007be:	69e6                	ld	s3,88(sp)
    800007c0:	6aa6                	ld	s5,72(sp)
    800007c2:	6b06                	ld	s6,64(sp)
    800007c4:	7c42                	ld	s8,48(sp)
    800007c6:	7ca2                	ld	s9,40(sp)
    800007c8:	7d02                	ld	s10,32(sp)
    800007ca:	6de2                	ld	s11,24(sp)
    }
  }
  va_end(ap);

  if (panicking == 0)
    800007cc:	0000b797          	auipc	a5,0xb
    800007d0:	1987a783          	lw	a5,408(a5) # 8000b964 <panicking>
    800007d4:	c799                	beqz	a5,800007e2 <printk+0x2d8>
    release(&pr.lock);

  return 0;
}
    800007d6:	4501                	li	a0,0
    800007d8:	70e6                	ld	ra,120(sp)
    800007da:	7446                	ld	s0,112(sp)
    800007dc:	6a46                	ld	s4,80(sp)
    800007de:	6129                	addi	sp,sp,192
    800007e0:	8082                	ret
    release(&pr.lock);
    800007e2:	00013517          	auipc	a0,0x13
    800007e6:	25650513          	addi	a0,a0,598 # 80013a38 <pr>
    800007ea:	474000ef          	jal	80000c5e <release>
  return 0;
    800007ee:	b7e5                	j	800007d6 <printk+0x2cc>

00000000800007f0 <panic>:

void
panic(char *s)
{
    800007f0:	1101                	addi	sp,sp,-32
    800007f2:	ec06                	sd	ra,24(sp)
    800007f4:	e822                	sd	s0,16(sp)
    800007f6:	e426                	sd	s1,8(sp)
    800007f8:	e04a                	sd	s2,0(sp)
    800007fa:	1000                	addi	s0,sp,32
    800007fc:	84aa                	mv	s1,a0
  panicking = 1;
    800007fe:	4905                	li	s2,1
    80000800:	0000b797          	auipc	a5,0xb
    80000804:	1727a223          	sw	s2,356(a5) # 8000b964 <panicking>
  printk("panic: ");
    80000808:	00008517          	auipc	a0,0x8
    8000080c:	80850513          	addi	a0,a0,-2040 # 80008010 <etext+0x10>
    80000810:	cfbff0ef          	jal	8000050a <printk>
  printk("%s\n", s);
    80000814:	85a6                	mv	a1,s1
    80000816:	00008517          	auipc	a0,0x8
    8000081a:	80250513          	addi	a0,a0,-2046 # 80008018 <etext+0x18>
    8000081e:	cedff0ef          	jal	8000050a <printk>
  panicked = 1; // freeze uart output from other CPUs
    80000822:	0000b797          	auipc	a5,0xb
    80000826:	1327af23          	sw	s2,318(a5) # 8000b960 <panicked>
  for (;;)
    8000082a:	a001                	j	8000082a <panic+0x3a>

000000008000082c <printkinit>:
    ;
}

void
printkinit(void)
{
    8000082c:	1141                	addi	sp,sp,-16
    8000082e:	e406                	sd	ra,8(sp)
    80000830:	e022                	sd	s0,0(sp)
    80000832:	0800                	addi	s0,sp,16
  initlock(&pr.lock, "pr");
    80000834:	00007597          	auipc	a1,0x7
    80000838:	7ec58593          	addi	a1,a1,2028 # 80008020 <etext+0x20>
    8000083c:	00013517          	auipc	a0,0x13
    80000840:	1fc50513          	addi	a0,a0,508 # 80013a38 <pr>
    80000844:	318000ef          	jal	80000b5c <initlock>
}
    80000848:	60a2                	ld	ra,8(sp)
    8000084a:	6402                	ld	s0,0(sp)
    8000084c:	0141                	addi	sp,sp,16
    8000084e:	8082                	ret

0000000080000850 <uartinit>:
extern volatile int panicking; // from printk.c
extern volatile int panicked;  // from printk.c

void
uartinit(void)
{
    80000850:	1141                	addi	sp,sp,-16
    80000852:	e406                	sd	ra,8(sp)
    80000854:	e022                	sd	s0,0(sp)
    80000856:	0800                	addi	s0,sp,16
  // disable interrupts.
  WriteReg(IER, 0x00);
    80000858:	100007b7          	lui	a5,0x10000
    8000085c:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>

  // special mode to set baud rate.
  WriteReg(LCR, LCR_BAUD_LATCH);
    80000860:	10000737          	lui	a4,0x10000
    80000864:	f8000693          	li	a3,-128
    80000868:	00d701a3          	sb	a3,3(a4) # 10000003 <_entry-0x6ffffffd>

  // LSB for baud rate of 38.4K.
  WriteReg(0, 0x03);
    8000086c:	468d                	li	a3,3
    8000086e:	10000637          	lui	a2,0x10000
    80000872:	00d60023          	sb	a3,0(a2) # 10000000 <_entry-0x70000000>

  // MSB for baud rate of 38.4K.
  WriteReg(1, 0x00);
    80000876:	000780a3          	sb	zero,1(a5)

  // leave set-baud mode,
  // and set word length to 8 bits, no parity.
  WriteReg(LCR, LCR_EIGHT_BITS);
    8000087a:	00d701a3          	sb	a3,3(a4)

  // reset and enable FIFOs.
  WriteReg(FCR, FCR_FIFO_ENABLE | FCR_FIFO_CLEAR);
    8000087e:	10000737          	lui	a4,0x10000
    80000882:	461d                	li	a2,7
    80000884:	00c70123          	sb	a2,2(a4) # 10000002 <_entry-0x6ffffffe>

  // enable transmit and receive interrupts.
  WriteReg(IER, IER_TX_ENABLE | IER_RX_ENABLE);
    80000888:	00d780a3          	sb	a3,1(a5)

  initsleeplock(&tx_lock, "uart");
    8000088c:	00007597          	auipc	a1,0x7
    80000890:	79c58593          	addi	a1,a1,1948 # 80008028 <etext+0x28>
    80000894:	00013517          	auipc	a0,0x13
    80000898:	1bc50513          	addi	a0,a0,444 # 80013a50 <tx_lock>
    8000089c:	1b4040ef          	jal	80004a50 <initsleeplock>
}
    800008a0:	60a2                	ld	ra,8(sp)
    800008a2:	6402                	ld	s0,0(sp)
    800008a4:	0141                	addi	sp,sp,16
    800008a6:	8082                	ret

00000000800008a8 <uartwrite>:
// transmit buf[] to the uart. it blocks if the
// uart is busy, so it cannot be called from
// interrupts, only from write() system calls.
void
uartwrite(char buf[], int n)
{
    800008a8:	7139                	addi	sp,sp,-64
    800008aa:	fc06                	sd	ra,56(sp)
    800008ac:	f822                	sd	s0,48(sp)
    800008ae:	f04a                	sd	s2,32(sp)
    800008b0:	e456                	sd	s5,8(sp)
    800008b2:	0080                	addi	s0,sp,64
    800008b4:	8aaa                	mv	s5,a0
    800008b6:	892e                	mv	s2,a1
  acquiresleep(&tx_lock);
    800008b8:	00013517          	auipc	a0,0x13
    800008bc:	19850513          	addi	a0,a0,408 # 80013a50 <tx_lock>
    800008c0:	1c6040ef          	jal	80004a86 <acquiresleep>

  int i = 0;
  while (i < n) {
    800008c4:	05205963          	blez	s2,80000916 <uartwrite+0x6e>
    800008c8:	f426                	sd	s1,40(sp)
    800008ca:	ec4e                	sd	s3,24(sp)
    800008cc:	e852                	sd	s4,16(sp)
    800008ce:	e05a                	sd	s6,0(sp)
  int i = 0;
    800008d0:	4481                	li	s1,0
    sleep_prepare(&tx_chan);
    800008d2:	0000ba17          	auipc	s4,0xb
    800008d6:	096a0a13          	addi	s4,s4,150 # 8000b968 <tx_chan>
    if (ReadReg(LSR) & LSR_TX_IDLE) {
    800008da:	100009b7          	lui	s3,0x10000
    800008de:	0995                	addi	s3,s3,5 # 10000005 <_entry-0x6ffffffb>
      WriteReg(THR, buf[i]);
    800008e0:	10000b37          	lui	s6,0x10000
    800008e4:	a811                	j	800008f8 <uartwrite+0x50>
    800008e6:	009a87b3          	add	a5,s5,s1
    800008ea:	0007c783          	lbu	a5,0(a5)
    800008ee:	00fb0023          	sb	a5,0(s6) # 10000000 <_entry-0x70000000>
      i += 1;
    800008f2:	2485                	addiw	s1,s1,1
  while (i < n) {
    800008f4:	0124dd63          	bge	s1,s2,8000090e <uartwrite+0x66>
    sleep_prepare(&tx_chan);
    800008f8:	8552                	mv	a0,s4
    800008fa:	2af010ef          	jal	800023a8 <sleep_prepare>
    if (ReadReg(LSR) & LSR_TX_IDLE) {
    800008fe:	0009c783          	lbu	a5,0(s3)
    80000902:	0207f793          	andi	a5,a5,32
    80000906:	f3e5                	bnez	a5,800008e6 <uartwrite+0x3e>
    } else {
      sleep();
    80000908:	2dd010ef          	jal	800023e4 <sleep>
    8000090c:	b7e5                	j	800008f4 <uartwrite+0x4c>
    8000090e:	74a2                	ld	s1,40(sp)
    80000910:	69e2                	ld	s3,24(sp)
    80000912:	6a42                	ld	s4,16(sp)
    80000914:	6b02                	ld	s6,0(sp)
    }
  }

  releasesleep(&tx_lock);
    80000916:	00013517          	auipc	a0,0x13
    8000091a:	13a50513          	addi	a0,a0,314 # 80013a50 <tx_lock>
    8000091e:	1bc040ef          	jal	80004ada <releasesleep>
}
    80000922:	70e2                	ld	ra,56(sp)
    80000924:	7442                	ld	s0,48(sp)
    80000926:	7902                	ld	s2,32(sp)
    80000928:	6aa2                	ld	s5,8(sp)
    8000092a:	6121                	addi	sp,sp,64
    8000092c:	8082                	ret

000000008000092e <uartputc_sync>:
// interrupts, for use by kernel printk() and
// to echo characters. it spins waiting for the uart's
// output register to be empty.
void
uartputc_sync(int c)
{
    8000092e:	1101                	addi	sp,sp,-32
    80000930:	ec06                	sd	ra,24(sp)
    80000932:	e822                	sd	s0,16(sp)
    80000934:	e426                	sd	s1,8(sp)
    80000936:	1000                	addi	s0,sp,32
    80000938:	84aa                	mv	s1,a0
  if (panicking == 0)
    8000093a:	0000b797          	auipc	a5,0xb
    8000093e:	02a7a783          	lw	a5,42(a5) # 8000b964 <panicking>
    80000942:	cf95                	beqz	a5,8000097e <uartputc_sync+0x50>
    push_off();

  if (panicked) {
    80000944:	0000b797          	auipc	a5,0xb
    80000948:	01c7a783          	lw	a5,28(a5) # 8000b960 <panicked>
    8000094c:	ef85                	bnez	a5,80000984 <uartputc_sync+0x56>
    for (;;)
      ;
  }

  // wait for UART to set Transmit Holding Empty in LSR.
  while ((ReadReg(LSR) & LSR_TX_IDLE) == 0)
    8000094e:	10000737          	lui	a4,0x10000
    80000952:	0715                	addi	a4,a4,5 # 10000005 <_entry-0x6ffffffb>
    80000954:	00074783          	lbu	a5,0(a4)
    80000958:	0207f793          	andi	a5,a5,32
    8000095c:	dfe5                	beqz	a5,80000954 <uartputc_sync+0x26>
    ;
  WriteReg(THR, c);
    8000095e:	0ff4f513          	zext.b	a0,s1
    80000962:	100007b7          	lui	a5,0x10000
    80000966:	00a78023          	sb	a0,0(a5) # 10000000 <_entry-0x70000000>

  if (panicking == 0)
    8000096a:	0000b797          	auipc	a5,0xb
    8000096e:	ffa7a783          	lw	a5,-6(a5) # 8000b964 <panicking>
    80000972:	cb91                	beqz	a5,80000986 <uartputc_sync+0x58>
    pop_off();
}
    80000974:	60e2                	ld	ra,24(sp)
    80000976:	6442                	ld	s0,16(sp)
    80000978:	64a2                	ld	s1,8(sp)
    8000097a:	6105                	addi	sp,sp,32
    8000097c:	8082                	ret
    push_off();
    8000097e:	21e000ef          	jal	80000b9c <push_off>
    80000982:	b7c9                	j	80000944 <uartputc_sync+0x16>
    for (;;)
    80000984:	a001                	j	80000984 <uartputc_sync+0x56>
    pop_off();
    80000986:	28c000ef          	jal	80000c12 <pop_off>
}
    8000098a:	b7ed                	j	80000974 <uartputc_sync+0x46>

000000008000098c <uartintr>:
// handle a uart interrupt, raised because input has
// arrived, or the uart is ready for more output, or
// both. called from devintr().
void
uartintr(void)
{
    8000098c:	1101                	addi	sp,sp,-32
    8000098e:	ec06                	sd	ra,24(sp)
    80000990:	e822                	sd	s0,16(sp)
    80000992:	e426                	sd	s1,8(sp)
    80000994:	e04a                	sd	s2,0(sp)
    80000996:	1000                	addi	s0,sp,32
  ReadReg(ISR); // acknowledge the interrupt
    80000998:	100007b7          	lui	a5,0x10000
    8000099c:	0789                	addi	a5,a5,2 # 10000002 <_entry-0x6ffffffe>
    8000099e:	0007c783          	lbu	a5,0(a5)

  if (ReadReg(LSR) & LSR_TX_IDLE) {
    800009a2:	100007b7          	lui	a5,0x10000
    800009a6:	0795                	addi	a5,a5,5 # 10000005 <_entry-0x6ffffffb>
    800009a8:	0007c783          	lbu	a5,0(a5)
    800009ac:	0207f793          	andi	a5,a5,32
    800009b0:	ef99                	bnez	a5,800009ce <uartintr+0x42>
  if (ReadReg(LSR) & LSR_RX_READY) {
    800009b2:	100004b7          	lui	s1,0x10000
    800009b6:	0495                	addi	s1,s1,5 # 10000005 <_entry-0x6ffffffb>
    return ReadReg(RHR);
    800009b8:	10000937          	lui	s2,0x10000
  if (ReadReg(LSR) & LSR_RX_READY) {
    800009bc:	0004c783          	lbu	a5,0(s1)
    800009c0:	8b85                	andi	a5,a5,1
    800009c2:	cf89                	beqz	a5,800009dc <uartintr+0x50>
    return ReadReg(RHR);
    800009c4:	00094503          	lbu	a0,0(s2) # 10000000 <_entry-0x70000000>
  // read and process incoming characters, if any.
  while (1) {
    int c = uartgetc();
    if (c == -1)
      break;
    consoleintr(c);
    800009c8:	8f3ff0ef          	jal	800002ba <consoleintr>
  while (1) {
    800009cc:	bfc5                	j	800009bc <uartintr+0x30>
    wakeup(&tx_chan);
    800009ce:	0000b517          	auipc	a0,0xb
    800009d2:	f9a50513          	addi	a0,a0,-102 # 8000b968 <tx_chan>
    800009d6:	23f010ef          	jal	80002414 <wakeup>
    800009da:	bfe1                	j	800009b2 <uartintr+0x26>
  }
}
    800009dc:	60e2                	ld	ra,24(sp)
    800009de:	6442                	ld	s0,16(sp)
    800009e0:	64a2                	ld	s1,8(sp)
    800009e2:	6902                	ld	s2,0(sp)
    800009e4:	6105                	addi	sp,sp,32
    800009e6:	8082                	ret

00000000800009e8 <kfree>:
// which normally should have been returned by a
// call to kalloc().  (The exception is when
// initializing the allocator; see kinit above.)
void
kfree(void *pa)
{
    800009e8:	1101                	addi	sp,sp,-32
    800009ea:	ec06                	sd	ra,24(sp)
    800009ec:	e822                	sd	s0,16(sp)
    800009ee:	e426                	sd	s1,8(sp)
    800009f0:	e04a                	sd	s2,0(sp)
    800009f2:	1000                	addi	s0,sp,32
  struct run *r;

  if (((uint64)pa % PGSIZE) != 0 || (char *)pa < end || (uint64)pa >= PHYSTOP)
    800009f4:	03451793          	slli	a5,a0,0x34
    800009f8:	e7a9                	bnez	a5,80000a42 <kfree+0x5a>
    800009fa:	84aa                	mv	s1,a0
    800009fc:	00025797          	auipc	a5,0x25
    80000a00:	8c478793          	addi	a5,a5,-1852 # 800252c0 <end>
    80000a04:	02f56f63          	bltu	a0,a5,80000a42 <kfree+0x5a>
    80000a08:	47c5                	li	a5,17
    80000a0a:	07ee                	slli	a5,a5,0x1b
    80000a0c:	02f57b63          	bgeu	a0,a5,80000a42 <kfree+0x5a>
    panic("kfree");

  // Fill with junk to catch dangling refs.
  memset(pa, 1, PGSIZE);
    80000a10:	6605                	lui	a2,0x1
    80000a12:	4585                	li	a1,1
    80000a14:	282000ef          	jal	80000c96 <memset>

  r = (struct run *)pa;

  acquire(&kmem.lock);
    80000a18:	00013917          	auipc	s2,0x13
    80000a1c:	06890913          	addi	s2,s2,104 # 80013a80 <kmem>
    80000a20:	854a                	mv	a0,s2
    80000a22:	1b0000ef          	jal	80000bd2 <acquire>
  r->next = kmem.freelist;
    80000a26:	01893783          	ld	a5,24(s2)
    80000a2a:	e09c                	sd	a5,0(s1)
  kmem.freelist = r;
    80000a2c:	00993c23          	sd	s1,24(s2)
  release(&kmem.lock);
    80000a30:	854a                	mv	a0,s2
    80000a32:	22c000ef          	jal	80000c5e <release>
}
    80000a36:	60e2                	ld	ra,24(sp)
    80000a38:	6442                	ld	s0,16(sp)
    80000a3a:	64a2                	ld	s1,8(sp)
    80000a3c:	6902                	ld	s2,0(sp)
    80000a3e:	6105                	addi	sp,sp,32
    80000a40:	8082                	ret
    panic("kfree");
    80000a42:	00007517          	auipc	a0,0x7
    80000a46:	5ee50513          	addi	a0,a0,1518 # 80008030 <etext+0x30>
    80000a4a:	da7ff0ef          	jal	800007f0 <panic>

0000000080000a4e <freerange>:
{
    80000a4e:	7179                	addi	sp,sp,-48
    80000a50:	f406                	sd	ra,40(sp)
    80000a52:	f022                	sd	s0,32(sp)
    80000a54:	ec26                	sd	s1,24(sp)
    80000a56:	1800                	addi	s0,sp,48
  p = (char *)PGROUNDUP((uint64)pa_start);
    80000a58:	6785                	lui	a5,0x1
    80000a5a:	fff78713          	addi	a4,a5,-1 # fff <_entry-0x7ffff001>
    80000a5e:	00e504b3          	add	s1,a0,a4
    80000a62:	777d                	lui	a4,0xfffff
    80000a64:	8cf9                	and	s1,s1,a4
  for (; p + PGSIZE <= (char *)pa_end; p += PGSIZE)
    80000a66:	94be                	add	s1,s1,a5
    80000a68:	0295e263          	bltu	a1,s1,80000a8c <freerange+0x3e>
    80000a6c:	e84a                	sd	s2,16(sp)
    80000a6e:	e44e                	sd	s3,8(sp)
    80000a70:	e052                	sd	s4,0(sp)
    80000a72:	892e                	mv	s2,a1
    kfree(p);
    80000a74:	7a7d                	lui	s4,0xfffff
  for (; p + PGSIZE <= (char *)pa_end; p += PGSIZE)
    80000a76:	6985                	lui	s3,0x1
    kfree(p);
    80000a78:	01448533          	add	a0,s1,s4
    80000a7c:	f6dff0ef          	jal	800009e8 <kfree>
  for (; p + PGSIZE <= (char *)pa_end; p += PGSIZE)
    80000a80:	94ce                	add	s1,s1,s3
    80000a82:	fe997be3          	bgeu	s2,s1,80000a78 <freerange+0x2a>
    80000a86:	6942                	ld	s2,16(sp)
    80000a88:	69a2                	ld	s3,8(sp)
    80000a8a:	6a02                	ld	s4,0(sp)
}
    80000a8c:	70a2                	ld	ra,40(sp)
    80000a8e:	7402                	ld	s0,32(sp)
    80000a90:	64e2                	ld	s1,24(sp)
    80000a92:	6145                	addi	sp,sp,48
    80000a94:	8082                	ret

0000000080000a96 <kinit>:
{
    80000a96:	1141                	addi	sp,sp,-16
    80000a98:	e406                	sd	ra,8(sp)
    80000a9a:	e022                	sd	s0,0(sp)
    80000a9c:	0800                	addi	s0,sp,16
  initlock(&kmem.lock, "kmem");
    80000a9e:	00007597          	auipc	a1,0x7
    80000aa2:	59a58593          	addi	a1,a1,1434 # 80008038 <etext+0x38>
    80000aa6:	00013517          	auipc	a0,0x13
    80000aaa:	fda50513          	addi	a0,a0,-38 # 80013a80 <kmem>
    80000aae:	0ae000ef          	jal	80000b5c <initlock>
  freerange(end, (void *)PHYSTOP);
    80000ab2:	45c5                	li	a1,17
    80000ab4:	05ee                	slli	a1,a1,0x1b
    80000ab6:	00025517          	auipc	a0,0x25
    80000aba:	80a50513          	addi	a0,a0,-2038 # 800252c0 <end>
    80000abe:	f91ff0ef          	jal	80000a4e <freerange>
}
    80000ac2:	60a2                	ld	ra,8(sp)
    80000ac4:	6402                	ld	s0,0(sp)
    80000ac6:	0141                	addi	sp,sp,16
    80000ac8:	8082                	ret

0000000080000aca <kalloc>:
// Allocate one 4096-byte page of physical memory.
// Returns a pointer that the kernel can use.
// Returns 0 if the memory cannot be allocated.
void *
kalloc(void)
{
    80000aca:	1101                	addi	sp,sp,-32
    80000acc:	ec06                	sd	ra,24(sp)
    80000ace:	e822                	sd	s0,16(sp)
    80000ad0:	e426                	sd	s1,8(sp)
    80000ad2:	1000                	addi	s0,sp,32
  struct run *r;

  acquire(&kmem.lock);
    80000ad4:	00013497          	auipc	s1,0x13
    80000ad8:	fac48493          	addi	s1,s1,-84 # 80013a80 <kmem>
    80000adc:	8526                	mv	a0,s1
    80000ade:	0f4000ef          	jal	80000bd2 <acquire>
  r = kmem.freelist;
    80000ae2:	6c84                	ld	s1,24(s1)
  if (r)
    80000ae4:	c485                	beqz	s1,80000b0c <kalloc+0x42>
    kmem.freelist = r->next;
    80000ae6:	609c                	ld	a5,0(s1)
    80000ae8:	00013517          	auipc	a0,0x13
    80000aec:	f9850513          	addi	a0,a0,-104 # 80013a80 <kmem>
    80000af0:	ed1c                	sd	a5,24(a0)
  release(&kmem.lock);
    80000af2:	16c000ef          	jal	80000c5e <release>

  if (r)
    memset((char *)r, 5, PGSIZE); // fill with junk
    80000af6:	6605                	lui	a2,0x1
    80000af8:	4595                	li	a1,5
    80000afa:	8526                	mv	a0,s1
    80000afc:	19a000ef          	jal	80000c96 <memset>
  return (void *)r;
}
    80000b00:	8526                	mv	a0,s1
    80000b02:	60e2                	ld	ra,24(sp)
    80000b04:	6442                	ld	s0,16(sp)
    80000b06:	64a2                	ld	s1,8(sp)
    80000b08:	6105                	addi	sp,sp,32
    80000b0a:	8082                	ret
  release(&kmem.lock);
    80000b0c:	00013517          	auipc	a0,0x13
    80000b10:	f7450513          	addi	a0,a0,-140 # 80013a80 <kmem>
    80000b14:	14a000ef          	jal	80000c5e <release>
  if (r)
    80000b18:	b7e5                	j	80000b00 <kalloc+0x36>

0000000080000b1a <count_free_mem>:

uint64
count_free_mem(void)
{
    80000b1a:	1101                	addi	sp,sp,-32
    80000b1c:	ec06                	sd	ra,24(sp)
    80000b1e:	e822                	sd	s0,16(sp)
    80000b20:	e426                	sd	s1,8(sp)
    80000b22:	1000                	addi	s0,sp,32
  struct run *r;
  uint64 free_pages = 0;

  acquire(&kmem.lock);
    80000b24:	00013497          	auipc	s1,0x13
    80000b28:	f5c48493          	addi	s1,s1,-164 # 80013a80 <kmem>
    80000b2c:	8526                	mv	a0,s1
    80000b2e:	0a4000ef          	jal	80000bd2 <acquire>
  r = kmem.freelist;
    80000b32:	6c9c                	ld	a5,24(s1)
  while(r){
    80000b34:	c395                	beqz	a5,80000b58 <count_free_mem+0x3e>
  uint64 free_pages = 0;
    80000b36:	4481                	li	s1,0
    free_pages++;
    80000b38:	0485                	addi	s1,s1,1
    r = r->next;
    80000b3a:	639c                	ld	a5,0(a5)
  while(r){
    80000b3c:	fff5                	bnez	a5,80000b38 <count_free_mem+0x1e>
  }
  release(&kmem.lock);
    80000b3e:	00013517          	auipc	a0,0x13
    80000b42:	f4250513          	addi	a0,a0,-190 # 80013a80 <kmem>
    80000b46:	118000ef          	jal	80000c5e <release>

  // Each page is 4096 bytes
  return free_pages * 4096; 
}
    80000b4a:	00c49513          	slli	a0,s1,0xc
    80000b4e:	60e2                	ld	ra,24(sp)
    80000b50:	6442                	ld	s0,16(sp)
    80000b52:	64a2                	ld	s1,8(sp)
    80000b54:	6105                	addi	sp,sp,32
    80000b56:	8082                	ret
  uint64 free_pages = 0;
    80000b58:	4481                	li	s1,0
    80000b5a:	b7d5                	j	80000b3e <count_free_mem+0x24>

0000000080000b5c <initlock>:
#include "proc.h"
#include "defs.h"

void
initlock(struct spinlock *lk, char *name)
{
    80000b5c:	1141                	addi	sp,sp,-16
    80000b5e:	e422                	sd	s0,8(sp)
    80000b60:	0800                	addi	s0,sp,16
  lk->name = name;
    80000b62:	e50c                	sd	a1,8(a0)
  lk->locked = 0;
    80000b64:	00052023          	sw	zero,0(a0)
  lk->cpu = 0;
    80000b68:	00053823          	sd	zero,16(a0)
}
    80000b6c:	6422                	ld	s0,8(sp)
    80000b6e:	0141                	addi	sp,sp,16
    80000b70:	8082                	ret

0000000080000b72 <holding>:
// Interrupts must be off.
int
holding(struct spinlock *lk)
{
  int r;
  r = (lk->locked && lk->cpu == mycpu());
    80000b72:	411c                	lw	a5,0(a0)
    80000b74:	e399                	bnez	a5,80000b7a <holding+0x8>
    80000b76:	4501                	li	a0,0
  return r;
}
    80000b78:	8082                	ret
{
    80000b7a:	1101                	addi	sp,sp,-32
    80000b7c:	ec06                	sd	ra,24(sp)
    80000b7e:	e822                	sd	s0,16(sp)
    80000b80:	e426                	sd	s1,8(sp)
    80000b82:	1000                	addi	s0,sp,32
  r = (lk->locked && lk->cpu == mycpu());
    80000b84:	6904                	ld	s1,16(a0)
    80000b86:	16a010ef          	jal	80001cf0 <mycpu>
    80000b8a:	40a48533          	sub	a0,s1,a0
    80000b8e:	00153513          	seqz	a0,a0
}
    80000b92:	60e2                	ld	ra,24(sp)
    80000b94:	6442                	ld	s0,16(sp)
    80000b96:	64a2                	ld	s1,8(sp)
    80000b98:	6105                	addi	sp,sp,32
    80000b9a:	8082                	ret

0000000080000b9c <push_off>:
// it takes two pop_off()s to undo two push_off()s.  Also, if interrupts
// are initially off, then push_off, pop_off leaves them off.

void
push_off(void)
{
    80000b9c:	1101                	addi	sp,sp,-32
    80000b9e:	ec06                	sd	ra,24(sp)
    80000ba0:	e822                	sd	s0,16(sp)
    80000ba2:	e426                	sd	s1,8(sp)
    80000ba4:	1000                	addi	s0,sp,32
  __asm__ __volatile__("csrrc %0, sstatus, %1" : "=r"(x) : "rK"(x) : "memory");
    80000ba6:	100174f3          	csrrci	s1,sstatus,2
  // disable interrupts to prevent an involuntary context
  // switch while using mycpu().
  uint64 flags = rc_sstatus(SSTATUS_SIE);
  int old = !!(flags & SSTATUS_SIE);

  if (mycpu()->noff == 0)
    80000baa:	146010ef          	jal	80001cf0 <mycpu>
    80000bae:	5d3c                	lw	a5,120(a0)
    80000bb0:	cb99                	beqz	a5,80000bc6 <push_off+0x2a>
    mycpu()->intena = old;
  mycpu()->noff += 1;
    80000bb2:	13e010ef          	jal	80001cf0 <mycpu>
    80000bb6:	5d3c                	lw	a5,120(a0)
    80000bb8:	2785                	addiw	a5,a5,1
    80000bba:	dd3c                	sw	a5,120(a0)
}
    80000bbc:	60e2                	ld	ra,24(sp)
    80000bbe:	6442                	ld	s0,16(sp)
    80000bc0:	64a2                	ld	s1,8(sp)
    80000bc2:	6105                	addi	sp,sp,32
    80000bc4:	8082                	ret
    mycpu()->intena = old;
    80000bc6:	12a010ef          	jal	80001cf0 <mycpu>
  int old = !!(flags & SSTATUS_SIE);
    80000bca:	8085                	srli	s1,s1,0x1
    80000bcc:	8885                	andi	s1,s1,1
    mycpu()->intena = old;
    80000bce:	dd64                	sw	s1,124(a0)
    80000bd0:	b7cd                	j	80000bb2 <push_off+0x16>

0000000080000bd2 <acquire>:
{
    80000bd2:	1101                	addi	sp,sp,-32
    80000bd4:	ec06                	sd	ra,24(sp)
    80000bd6:	e822                	sd	s0,16(sp)
    80000bd8:	e426                	sd	s1,8(sp)
    80000bda:	1000                	addi	s0,sp,32
    80000bdc:	84aa                	mv	s1,a0
  push_off(); // disable interrupts to avoid deadlock.
    80000bde:	fbfff0ef          	jal	80000b9c <push_off>
  if (holding(lk))
    80000be2:	8526                	mv	a0,s1
    80000be4:	f8fff0ef          	jal	80000b72 <holding>
  while (__atomic_exchange_n(&lk->locked, 1, __ATOMIC_ACQUIRE) != 0)
    80000be8:	4705                	li	a4,1
  if (holding(lk))
    80000bea:	ed11                	bnez	a0,80000c06 <acquire+0x34>
  while (__atomic_exchange_n(&lk->locked, 1, __ATOMIC_ACQUIRE) != 0)
    80000bec:	87ba                	mv	a5,a4
    80000bee:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80000bf2:	2781                	sext.w	a5,a5
    80000bf4:	ffe5                	bnez	a5,80000bec <acquire+0x1a>
  lk->cpu = mycpu();
    80000bf6:	0fa010ef          	jal	80001cf0 <mycpu>
    80000bfa:	e888                	sd	a0,16(s1)
}
    80000bfc:	60e2                	ld	ra,24(sp)
    80000bfe:	6442                	ld	s0,16(sp)
    80000c00:	64a2                	ld	s1,8(sp)
    80000c02:	6105                	addi	sp,sp,32
    80000c04:	8082                	ret
    panic("acquire");
    80000c06:	00007517          	auipc	a0,0x7
    80000c0a:	43a50513          	addi	a0,a0,1082 # 80008040 <etext+0x40>
    80000c0e:	be3ff0ef          	jal	800007f0 <panic>

0000000080000c12 <pop_off>:

void
pop_off(void)
{
    80000c12:	1141                	addi	sp,sp,-16
    80000c14:	e406                	sd	ra,8(sp)
    80000c16:	e022                	sd	s0,0(sp)
    80000c18:	0800                	addi	s0,sp,16
  struct cpu *c = mycpu();
    80000c1a:	0d6010ef          	jal	80001cf0 <mycpu>
  asm volatile("csrr %0, sstatus" : "=r"(x));
    80000c1e:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80000c22:	8b89                	andi	a5,a5,2
  if (intr_get())
    80000c24:	e38d                	bnez	a5,80000c46 <pop_off+0x34>
    panic("pop_off - interruptible");
  if (c->noff < 1)
    80000c26:	5d3c                	lw	a5,120(a0)
    80000c28:	02f05563          	blez	a5,80000c52 <pop_off+0x40>
    panic("pop_off");
  c->noff -= 1;
    80000c2c:	37fd                	addiw	a5,a5,-1
    80000c2e:	0007871b          	sext.w	a4,a5
    80000c32:	dd3c                	sw	a5,120(a0)
  if (c->noff == 0 && c->intena)
    80000c34:	e709                	bnez	a4,80000c3e <pop_off+0x2c>
    80000c36:	5d7c                	lw	a5,124(a0)
    80000c38:	c399                	beqz	a5,80000c3e <pop_off+0x2c>
  __asm__ __volatile__("csrs sstatus, %0" ::"rK"(x) : "memory");
    80000c3a:	10016073          	csrsi	sstatus,2
    intr_on();
}
    80000c3e:	60a2                	ld	ra,8(sp)
    80000c40:	6402                	ld	s0,0(sp)
    80000c42:	0141                	addi	sp,sp,16
    80000c44:	8082                	ret
    panic("pop_off - interruptible");
    80000c46:	00007517          	auipc	a0,0x7
    80000c4a:	40250513          	addi	a0,a0,1026 # 80008048 <etext+0x48>
    80000c4e:	ba3ff0ef          	jal	800007f0 <panic>
    panic("pop_off");
    80000c52:	00007517          	auipc	a0,0x7
    80000c56:	40e50513          	addi	a0,a0,1038 # 80008060 <etext+0x60>
    80000c5a:	b97ff0ef          	jal	800007f0 <panic>

0000000080000c5e <release>:
{
    80000c5e:	1101                	addi	sp,sp,-32
    80000c60:	ec06                	sd	ra,24(sp)
    80000c62:	e822                	sd	s0,16(sp)
    80000c64:	e426                	sd	s1,8(sp)
    80000c66:	1000                	addi	s0,sp,32
    80000c68:	84aa                	mv	s1,a0
  if (!holding(lk))
    80000c6a:	f09ff0ef          	jal	80000b72 <holding>
    80000c6e:	cd11                	beqz	a0,80000c8a <release+0x2c>
  lk->cpu = 0;
    80000c70:	0004b823          	sd	zero,16(s1)
  __atomic_store_n(&lk->locked, 0, __ATOMIC_RELEASE);
    80000c74:	0310000f          	fence	rw,w
    80000c78:	0004a023          	sw	zero,0(s1)
  pop_off();
    80000c7c:	f97ff0ef          	jal	80000c12 <pop_off>
}
    80000c80:	60e2                	ld	ra,24(sp)
    80000c82:	6442                	ld	s0,16(sp)
    80000c84:	64a2                	ld	s1,8(sp)
    80000c86:	6105                	addi	sp,sp,32
    80000c88:	8082                	ret
    panic("release");
    80000c8a:	00007517          	auipc	a0,0x7
    80000c8e:	3de50513          	addi	a0,a0,990 # 80008068 <etext+0x68>
    80000c92:	b5fff0ef          	jal	800007f0 <panic>

0000000080000c96 <memset>:
#include "types.h"

void *
memset(void *dst, int c, uint n)
{
    80000c96:	1141                	addi	sp,sp,-16
    80000c98:	e422                	sd	s0,8(sp)
    80000c9a:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
    80000c9c:	ca19                	beqz	a2,80000cb2 <memset+0x1c>
    80000c9e:	87aa                	mv	a5,a0
    80000ca0:	1602                	slli	a2,a2,0x20
    80000ca2:	9201                	srli	a2,a2,0x20
    80000ca4:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
    80000ca8:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
    80000cac:	0785                	addi	a5,a5,1
    80000cae:	fee79de3          	bne	a5,a4,80000ca8 <memset+0x12>
  }
  return dst;
}
    80000cb2:	6422                	ld	s0,8(sp)
    80000cb4:	0141                	addi	sp,sp,16
    80000cb6:	8082                	ret

0000000080000cb8 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint n)
{
    80000cb8:	1141                	addi	sp,sp,-16
    80000cba:	e422                	sd	s0,8(sp)
    80000cbc:	0800                	addi	s0,sp,16
  const uchar *s1, *s2;

  s1 = v1;
  s2 = v2;
  while (n-- > 0) {
    80000cbe:	ca05                	beqz	a2,80000cee <memcmp+0x36>
    80000cc0:	fff6069b          	addiw	a3,a2,-1 # fff <_entry-0x7ffff001>
    80000cc4:	1682                	slli	a3,a3,0x20
    80000cc6:	9281                	srli	a3,a3,0x20
    80000cc8:	0685                	addi	a3,a3,1
    80000cca:	96aa                	add	a3,a3,a0
    if (*s1 != *s2)
    80000ccc:	00054783          	lbu	a5,0(a0)
    80000cd0:	0005c703          	lbu	a4,0(a1)
    80000cd4:	00e79863          	bne	a5,a4,80000ce4 <memcmp+0x2c>
      return *s1 - *s2;
    s1++, s2++;
    80000cd8:	0505                	addi	a0,a0,1
    80000cda:	0585                	addi	a1,a1,1
  while (n-- > 0) {
    80000cdc:	fed518e3          	bne	a0,a3,80000ccc <memcmp+0x14>
  }

  return 0;
    80000ce0:	4501                	li	a0,0
    80000ce2:	a019                	j	80000ce8 <memcmp+0x30>
      return *s1 - *s2;
    80000ce4:	40e7853b          	subw	a0,a5,a4
}
    80000ce8:	6422                	ld	s0,8(sp)
    80000cea:	0141                	addi	sp,sp,16
    80000cec:	8082                	ret
  return 0;
    80000cee:	4501                	li	a0,0
    80000cf0:	bfe5                	j	80000ce8 <memcmp+0x30>

0000000080000cf2 <memmove>:

void *
memmove(void *dst, const void *src, uint n)
{
    80000cf2:	1141                	addi	sp,sp,-16
    80000cf4:	e422                	sd	s0,8(sp)
    80000cf6:	0800                	addi	s0,sp,16
  const char *s;
  char *d;

  if (n == 0)
    80000cf8:	c205                	beqz	a2,80000d18 <memmove+0x26>
    return dst;

  s = src;
  d = dst;
  if (s < d && s + n > d) {
    80000cfa:	02a5e263          	bltu	a1,a0,80000d1e <memmove+0x2c>
    s += n;
    d += n;
    while (n-- > 0)
      *--d = *--s;
  } else
    while (n-- > 0)
    80000cfe:	1602                	slli	a2,a2,0x20
    80000d00:	9201                	srli	a2,a2,0x20
    80000d02:	00c587b3          	add	a5,a1,a2
{
    80000d06:	872a                	mv	a4,a0
      *d++ = *s++;
    80000d08:	0585                	addi	a1,a1,1
    80000d0a:	0705                	addi	a4,a4,1 # fffffffffffff001 <end+0xffffffff7ffd9d41>
    80000d0c:	fff5c683          	lbu	a3,-1(a1)
    80000d10:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
    80000d14:	feb79ae3          	bne	a5,a1,80000d08 <memmove+0x16>

  return dst;
}
    80000d18:	6422                	ld	s0,8(sp)
    80000d1a:	0141                	addi	sp,sp,16
    80000d1c:	8082                	ret
  if (s < d && s + n > d) {
    80000d1e:	02061693          	slli	a3,a2,0x20
    80000d22:	9281                	srli	a3,a3,0x20
    80000d24:	00d58733          	add	a4,a1,a3
    80000d28:	fce57be3          	bgeu	a0,a4,80000cfe <memmove+0xc>
    d += n;
    80000d2c:	96aa                	add	a3,a3,a0
    while (n-- > 0)
    80000d2e:	fff6079b          	addiw	a5,a2,-1
    80000d32:	1782                	slli	a5,a5,0x20
    80000d34:	9381                	srli	a5,a5,0x20
    80000d36:	fff7c793          	not	a5,a5
    80000d3a:	97ba                	add	a5,a5,a4
      *--d = *--s;
    80000d3c:	177d                	addi	a4,a4,-1
    80000d3e:	16fd                	addi	a3,a3,-1
    80000d40:	00074603          	lbu	a2,0(a4)
    80000d44:	00c68023          	sb	a2,0(a3)
    while (n-- > 0)
    80000d48:	fef71ae3          	bne	a4,a5,80000d3c <memmove+0x4a>
    80000d4c:	b7f1                	j	80000d18 <memmove+0x26>

0000000080000d4e <memcpy>:

// memcpy exists to placate GCC.  Use memmove.
void *
memcpy(void *dst, const void *src, uint n)
{
    80000d4e:	1141                	addi	sp,sp,-16
    80000d50:	e406                	sd	ra,8(sp)
    80000d52:	e022                	sd	s0,0(sp)
    80000d54:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
    80000d56:	f9dff0ef          	jal	80000cf2 <memmove>
}
    80000d5a:	60a2                	ld	ra,8(sp)
    80000d5c:	6402                	ld	s0,0(sp)
    80000d5e:	0141                	addi	sp,sp,16
    80000d60:	8082                	ret

0000000080000d62 <strncmp>:

int
strncmp(const char *p, const char *q, uint n)
{
    80000d62:	1141                	addi	sp,sp,-16
    80000d64:	e422                	sd	s0,8(sp)
    80000d66:	0800                	addi	s0,sp,16
  while (n > 0 && *p && *p == *q)
    80000d68:	ce11                	beqz	a2,80000d84 <strncmp+0x22>
    80000d6a:	00054783          	lbu	a5,0(a0)
    80000d6e:	cf89                	beqz	a5,80000d88 <strncmp+0x26>
    80000d70:	0005c703          	lbu	a4,0(a1)
    80000d74:	00f71a63          	bne	a4,a5,80000d88 <strncmp+0x26>
    n--, p++, q++;
    80000d78:	367d                	addiw	a2,a2,-1
    80000d7a:	0505                	addi	a0,a0,1
    80000d7c:	0585                	addi	a1,a1,1
  while (n > 0 && *p && *p == *q)
    80000d7e:	f675                	bnez	a2,80000d6a <strncmp+0x8>
  if (n == 0)
    return 0;
    80000d80:	4501                	li	a0,0
    80000d82:	a801                	j	80000d92 <strncmp+0x30>
    80000d84:	4501                	li	a0,0
    80000d86:	a031                	j	80000d92 <strncmp+0x30>
  return (uchar)*p - (uchar)*q;
    80000d88:	00054503          	lbu	a0,0(a0)
    80000d8c:	0005c783          	lbu	a5,0(a1)
    80000d90:	9d1d                	subw	a0,a0,a5
}
    80000d92:	6422                	ld	s0,8(sp)
    80000d94:	0141                	addi	sp,sp,16
    80000d96:	8082                	ret

0000000080000d98 <strncpy>:

char *
strncpy(char *s, const char *t, int n)
{
    80000d98:	1141                	addi	sp,sp,-16
    80000d9a:	e422                	sd	s0,8(sp)
    80000d9c:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while (n-- > 0 && (*s++ = *t++) != 0)
    80000d9e:	87aa                	mv	a5,a0
    80000da0:	86b2                	mv	a3,a2
    80000da2:	367d                	addiw	a2,a2,-1
    80000da4:	02d05563          	blez	a3,80000dce <strncpy+0x36>
    80000da8:	0785                	addi	a5,a5,1
    80000daa:	0005c703          	lbu	a4,0(a1)
    80000dae:	fee78fa3          	sb	a4,-1(a5)
    80000db2:	0585                	addi	a1,a1,1
    80000db4:	f775                	bnez	a4,80000da0 <strncpy+0x8>
    ;
  while (n-- > 0)
    80000db6:	873e                	mv	a4,a5
    80000db8:	9fb5                	addw	a5,a5,a3
    80000dba:	37fd                	addiw	a5,a5,-1
    80000dbc:	00c05963          	blez	a2,80000dce <strncpy+0x36>
    *s++ = 0;
    80000dc0:	0705                	addi	a4,a4,1
    80000dc2:	fe070fa3          	sb	zero,-1(a4)
  while (n-- > 0)
    80000dc6:	40e786bb          	subw	a3,a5,a4
    80000dca:	fed04be3          	bgtz	a3,80000dc0 <strncpy+0x28>
  return os;
}
    80000dce:	6422                	ld	s0,8(sp)
    80000dd0:	0141                	addi	sp,sp,16
    80000dd2:	8082                	ret

0000000080000dd4 <safestrcpy>:

// Like strncpy but guaranteed to NUL-terminate.
char *
safestrcpy(char *s, const char *t, int n)
{
    80000dd4:	1141                	addi	sp,sp,-16
    80000dd6:	e422                	sd	s0,8(sp)
    80000dd8:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  if (n <= 0)
    80000dda:	02c05363          	blez	a2,80000e00 <safestrcpy+0x2c>
    80000dde:	fff6069b          	addiw	a3,a2,-1
    80000de2:	1682                	slli	a3,a3,0x20
    80000de4:	9281                	srli	a3,a3,0x20
    80000de6:	96ae                	add	a3,a3,a1
    80000de8:	87aa                	mv	a5,a0
    return os;
  while (--n > 0 && (*s++ = *t++) != 0)
    80000dea:	00d58963          	beq	a1,a3,80000dfc <safestrcpy+0x28>
    80000dee:	0585                	addi	a1,a1,1
    80000df0:	0785                	addi	a5,a5,1
    80000df2:	fff5c703          	lbu	a4,-1(a1)
    80000df6:	fee78fa3          	sb	a4,-1(a5)
    80000dfa:	fb65                	bnez	a4,80000dea <safestrcpy+0x16>
    ;
  *s = 0;
    80000dfc:	00078023          	sb	zero,0(a5)
  return os;
}
    80000e00:	6422                	ld	s0,8(sp)
    80000e02:	0141                	addi	sp,sp,16
    80000e04:	8082                	ret

0000000080000e06 <strlen>:

int
strlen(const char *s)
{
    80000e06:	1141                	addi	sp,sp,-16
    80000e08:	e422                	sd	s0,8(sp)
    80000e0a:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
    80000e0c:	00054783          	lbu	a5,0(a0)
    80000e10:	cf91                	beqz	a5,80000e2c <strlen+0x26>
    80000e12:	0505                	addi	a0,a0,1
    80000e14:	87aa                	mv	a5,a0
    80000e16:	86be                	mv	a3,a5
    80000e18:	0785                	addi	a5,a5,1
    80000e1a:	fff7c703          	lbu	a4,-1(a5)
    80000e1e:	ff65                	bnez	a4,80000e16 <strlen+0x10>
    80000e20:	40a6853b          	subw	a0,a3,a0
    80000e24:	2505                	addiw	a0,a0,1
    ;
  return n;
}
    80000e26:	6422                	ld	s0,8(sp)
    80000e28:	0141                	addi	sp,sp,16
    80000e2a:	8082                	ret
  for (n = 0; s[n]; n++)
    80000e2c:	4501                	li	a0,0
    80000e2e:	bfe5                	j	80000e26 <strlen+0x20>

0000000080000e30 <main>:
volatile static int started = 0;

// start() jumps here in supervisor mode on all CPUs.
void
main()
{
    80000e30:	1141                	addi	sp,sp,-16
    80000e32:	e406                	sd	ra,8(sp)
    80000e34:	e022                	sd	s0,0(sp)
    80000e36:	0800                	addi	s0,sp,16
  if (cpuid() == 0) {
    80000e38:	6a9000ef          	jal	80001ce0 <cpuid>
    virtio_disk_init(); // emulated hard disk
    userinit();         // first user process

    __atomic_store_n(&started, 1, __ATOMIC_RELEASE);
  } else {
    while (__atomic_load_n(&started, __ATOMIC_ACQUIRE) == 0)
    80000e3c:	0000b717          	auipc	a4,0xb
    80000e40:	b3070713          	addi	a4,a4,-1232 # 8000b96c <started>
  if (cpuid() == 0) {
    80000e44:	c51d                	beqz	a0,80000e72 <main+0x42>
    while (__atomic_load_n(&started, __ATOMIC_ACQUIRE) == 0)
    80000e46:	431c                	lw	a5,0(a4)
    80000e48:	0230000f          	fence	r,rw
    80000e4c:	2781                	sext.w	a5,a5
    80000e4e:	dfe5                	beqz	a5,80000e46 <main+0x16>
      ;

    printk("hart %d starting\n", cpuid());
    80000e50:	691000ef          	jal	80001ce0 <cpuid>
    80000e54:	85aa                	mv	a1,a0
    80000e56:	00007517          	auipc	a0,0x7
    80000e5a:	23250513          	addi	a0,a0,562 # 80008088 <etext+0x88>
    80000e5e:	eacff0ef          	jal	8000050a <printk>
    kvminithart();  // turn on paging
    80000e62:	3dc000ef          	jal	8000123e <kvminithart>
    trapinithart(); // install kernel trap vector
    80000e66:	5e5010ef          	jal	80002c4a <trapinithart>
    plicinithart(); // ask PLIC for device interrupts
    80000e6a:	2ce050ef          	jal	80006138 <plicinithart>
  }

  scheduler();
    80000e6e:	330010ef          	jal	8000219e <scheduler>
    consoleinit();
    80000e72:	dc2ff0ef          	jal	80000434 <consoleinit>
    printkinit();
    80000e76:	9b7ff0ef          	jal	8000082c <printkinit>
    printk("\n");
    80000e7a:	00007517          	auipc	a0,0x7
    80000e7e:	21e50513          	addi	a0,a0,542 # 80008098 <etext+0x98>
    80000e82:	e88ff0ef          	jal	8000050a <printk>
    printk("xv6 kernel is booting\n");
    80000e86:	00007517          	auipc	a0,0x7
    80000e8a:	1ea50513          	addi	a0,a0,490 # 80008070 <etext+0x70>
    80000e8e:	e7cff0ef          	jal	8000050a <printk>
    printk("\n");
    80000e92:	00007517          	auipc	a0,0x7
    80000e96:	20650513          	addi	a0,a0,518 # 80008098 <etext+0x98>
    80000e9a:	e70ff0ef          	jal	8000050a <printk>
    kinit();            // physical page allocator
    80000e9e:	bf9ff0ef          	jal	80000a96 <kinit>
    kvminit();          // create kernel page table
    80000ea2:	626000ef          	jal	800014c8 <kvminit>
    kvminithart();      // turn on paging
    80000ea6:	398000ef          	jal	8000123e <kvminithart>
    procinit();         // process table
    80000eaa:	581000ef          	jal	80001c2a <procinit>
    trapinit();         // trap vectors
    80000eae:	579010ef          	jal	80002c26 <trapinit>
    trapinithart();     // install kernel trap vector
    80000eb2:	599010ef          	jal	80002c4a <trapinithart>
    plicinit();         // set up interrupt controller
    80000eb6:	268050ef          	jal	8000611e <plicinit>
    plicinithart();     // ask PLIC for device interrupts
    80000eba:	27e050ef          	jal	80006138 <plicinithart>
    binit();            // buffer cache
    80000ebe:	720020ef          	jal	800035de <binit>
    iinit();            // inode table
    80000ec2:	4a7020ef          	jal	80003b68 <iinit>
    fileinit();         // file table
    80000ec6:	497030ef          	jal	80004b5c <fileinit>
    virtio_disk_init(); // emulated hard disk
    80000eca:	35e050ef          	jal	80006228 <virtio_disk_init>
    userinit();         // first user process
    80000ece:	11c010ef          	jal	80001fea <userinit>
    __atomic_store_n(&started, 1, __ATOMIC_RELEASE);
    80000ed2:	0000b797          	auipc	a5,0xb
    80000ed6:	a9a78793          	addi	a5,a5,-1382 # 8000b96c <started>
    80000eda:	4705                	li	a4,1
    80000edc:	0310000f          	fence	rw,w
    80000ee0:	c398                	sw	a4,0(a5)
    80000ee2:	b771                	j	80000e6e <main+0x3e>

0000000080000ee4 <has_user_entries>:


// Returns 1 if subtree contains at least one valid entry below MAXVA - 2*PGSIZE
static int
has_user_entries(pagetable_t pt, int level, uint64 va_base)
{
    80000ee4:	715d                	addi	sp,sp,-80
    80000ee6:	e486                	sd	ra,72(sp)
    80000ee8:	e0a2                	sd	s0,64(sp)
    80000eea:	fc26                	sd	s1,56(sp)
    80000eec:	f84a                	sd	s2,48(sp)
    80000eee:	f44e                	sd	s3,40(sp)
    80000ef0:	f052                	sd	s4,32(sp)
    80000ef2:	ec56                	sd	s5,24(sp)
    80000ef4:	e85a                	sd	s6,16(sp)
    80000ef6:	e45e                	sd	s7,8(sp)
    80000ef8:	e062                	sd	s8,0(sp)
    80000efa:	0880                	addi	s0,sp,80
    80000efc:	8bae                	mv	s7,a1
    80000efe:	8b32                	mv	s6,a2
  int shift = 12 + (2 - level) * 9;
    80000f00:	4789                	li	a5,2
    80000f02:	9f8d                	subw	a5,a5,a1
    80000f04:	00379a9b          	slliw	s5,a5,0x3
    80000f08:	00fa8abb          	addw	s5,s5,a5
    80000f0c:	2ab1                	addiw	s5,s5,12
  for (int i = 0; i < 512; i++) {
    80000f0e:	892a                	mv	s2,a0
  int shift = 12 + (2 - level) * 9;
    80000f10:	4481                	li	s1,0
    pte_t pte = pt[i];
    if (pte & PTE_V) {
      uint64 va = va_base | ((uint64)i << shift);
      if (va >= MAXVA - 2 * PGSIZE)
    80000f12:	fdfffa37          	lui	s4,0xfdfff
    80000f16:	0a3a                	slli	s4,s4,0xe
    80000f18:	01aa5a13          	srli	s4,s4,0x1a
        continue;
      if (pte & (PTE_R | PTE_W | PTE_X))
        return 1;
      if (level < 2 && has_user_entries((pagetable_t)PTE2PA(pte), level + 1, va))
    80000f1c:	4c05                	li	s8,1
  for (int i = 0; i < 512; i++) {
    80000f1e:	20000993          	li	s3,512
    80000f22:	a029                	j	80000f2c <has_user_entries+0x48>
    80000f24:	0485                	addi	s1,s1,1
    80000f26:	0921                	addi	s2,s2,8
    80000f28:	03348b63          	beq	s1,s3,80000f5e <has_user_entries+0x7a>
    pte_t pte = pt[i];
    80000f2c:	00093503          	ld	a0,0(s2)
    if (pte & PTE_V) {
    80000f30:	00157793          	andi	a5,a0,1
    80000f34:	dbe5                	beqz	a5,80000f24 <has_user_entries+0x40>
      uint64 va = va_base | ((uint64)i << shift);
    80000f36:	01549633          	sll	a2,s1,s5
    80000f3a:	01666633          	or	a2,a2,s6
      if (va >= MAXVA - 2 * PGSIZE)
    80000f3e:	feca63e3          	bltu	s4,a2,80000f24 <has_user_entries+0x40>
      if (pte & (PTE_R | PTE_W | PTE_X))
    80000f42:	00e57793          	andi	a5,a0,14
    80000f46:	ef91                	bnez	a5,80000f62 <has_user_entries+0x7e>
      if (level < 2 && has_user_entries((pagetable_t)PTE2PA(pte), level + 1, va))
    80000f48:	fd7c4ee3          	blt	s8,s7,80000f24 <has_user_entries+0x40>
    80000f4c:	8129                	srli	a0,a0,0xa
    80000f4e:	001b859b          	addiw	a1,s7,1
    80000f52:	0532                	slli	a0,a0,0xc
    80000f54:	f91ff0ef          	jal	80000ee4 <has_user_entries>
    80000f58:	d571                	beqz	a0,80000f24 <has_user_entries+0x40>
        return 1;
    80000f5a:	4505                	li	a0,1
    80000f5c:	a021                	j	80000f64 <has_user_entries+0x80>
    }
  }
  return 0;
    80000f5e:	4501                	li	a0,0
    80000f60:	a011                	j	80000f64 <has_user_entries+0x80>
        return 1;
    80000f62:	4505                	li	a0,1
}
    80000f64:	60a6                	ld	ra,72(sp)
    80000f66:	6406                	ld	s0,64(sp)
    80000f68:	74e2                	ld	s1,56(sp)
    80000f6a:	7942                	ld	s2,48(sp)
    80000f6c:	79a2                	ld	s3,40(sp)
    80000f6e:	7a02                	ld	s4,32(sp)
    80000f70:	6ae2                	ld	s5,24(sp)
    80000f72:	6b42                	ld	s6,16(sp)
    80000f74:	6ba2                	ld	s7,8(sp)
    80000f76:	6c02                	ld	s8,0(sp)
    80000f78:	6161                	addi	sp,sp,80
    80000f7a:	8082                	ret

0000000080000f7c <count_pt_pages>:


// Helper to count all page-table pages (including root)
static uint64
count_pt_pages(pagetable_t pt, int level)
{
    80000f7c:	7139                	addi	sp,sp,-64
    80000f7e:	fc06                	sd	ra,56(sp)
    80000f80:	f822                	sd	s0,48(sp)
    80000f82:	e456                	sd	s5,8(sp)
    80000f84:	0080                	addi	s0,sp,64
  uint64 count = 1; // Count this page-table page
  if (level < 2) {
    80000f86:	4785                	li	a5,1
  uint64 count = 1; // Count this page-table page
    80000f88:	4a85                	li	s5,1
  if (level < 2) {
    80000f8a:	00b7d863          	bge	a5,a1,80000f9a <count_pt_pages+0x1e>
        count += count_pt_pages((pagetable_t)PTE2PA(pte), level + 1);
      }
    }
  }
  return count;
}
    80000f8e:	8556                	mv	a0,s5
    80000f90:	70e2                	ld	ra,56(sp)
    80000f92:	7442                	ld	s0,48(sp)
    80000f94:	6aa2                	ld	s5,8(sp)
    80000f96:	6121                	addi	sp,sp,64
    80000f98:	8082                	ret
    80000f9a:	f426                	sd	s1,40(sp)
    80000f9c:	f04a                	sd	s2,32(sp)
    80000f9e:	ec4e                	sd	s3,24(sp)
    80000fa0:	e852                	sd	s4,16(sp)
    80000fa2:	84aa                	mv	s1,a0
    80000fa4:	6785                	lui	a5,0x1
    80000fa6:	00f50933          	add	s2,a0,a5
  uint64 count = 1; // Count this page-table page
    80000faa:	4a85                	li	s5,1
      if ((pte & PTE_V) && !(pte & (PTE_R | PTE_W | PTE_X))) {
    80000fac:	4985                	li	s3,1
        count += count_pt_pages((pagetable_t)PTE2PA(pte), level + 1);
    80000fae:	00158a1b          	addiw	s4,a1,1
    80000fb2:	a021                	j	80000fba <count_pt_pages+0x3e>
    for (int i = 0; i < 512; i++) {
    80000fb4:	04a1                	addi	s1,s1,8
    80000fb6:	01248e63          	beq	s1,s2,80000fd2 <count_pt_pages+0x56>
      pte_t pte = pt[i];
    80000fba:	6088                	ld	a0,0(s1)
      if ((pte & PTE_V) && !(pte & (PTE_R | PTE_W | PTE_X))) {
    80000fbc:	00f57793          	andi	a5,a0,15
    80000fc0:	ff379ae3          	bne	a5,s3,80000fb4 <count_pt_pages+0x38>
        count += count_pt_pages((pagetable_t)PTE2PA(pte), level + 1);
    80000fc4:	8129                	srli	a0,a0,0xa
    80000fc6:	85d2                	mv	a1,s4
    80000fc8:	0532                	slli	a0,a0,0xc
    80000fca:	fb3ff0ef          	jal	80000f7c <count_pt_pages>
    80000fce:	9aaa                	add	s5,s5,a0
    80000fd0:	b7d5                	j	80000fb4 <count_pt_pages+0x38>
    80000fd2:	74a2                	ld	s1,40(sp)
    80000fd4:	7902                	ld	s2,32(sp)
    80000fd6:	69e2                	ld	s3,24(sp)
    80000fd8:	6a42                	ld	s4,16(sp)
    80000fda:	bf55                	j	80000f8e <count_pt_pages+0x12>

0000000080000fdc <print_hex16>:
{
    80000fdc:	7179                	addi	sp,sp,-48
    80000fde:	f406                	sd	ra,40(sp)
    80000fe0:	f022                	sd	s0,32(sp)
    80000fe2:	1800                	addi	s0,sp,48
  for (int i = 15; i >= 0; i--) {
    80000fe4:	fe740793          	addi	a5,s0,-25
    80000fe8:	fd840613          	addi	a2,s0,-40
    buf[i] = digits[val & 0xf];
    80000fec:	00008697          	auipc	a3,0x8
    80000ff0:	8c468693          	addi	a3,a3,-1852 # 800088b0 <digits.0>
    80000ff4:	00f57713          	andi	a4,a0,15
    80000ff8:	9736                	add	a4,a4,a3
    80000ffa:	00074703          	lbu	a4,0(a4)
    80000ffe:	00e78023          	sb	a4,0(a5) # 1000 <_entry-0x7ffff000>
    val >>= 4;
    80001002:	8111                	srli	a0,a0,0x4
  for (int i = 15; i >= 0; i--) {
    80001004:	873e                	mv	a4,a5
    80001006:	17fd                	addi	a5,a5,-1
    80001008:	fec716e3          	bne	a4,a2,80000ff4 <print_hex16+0x18>
  buf[16] = '\0';
    8000100c:	fe040423          	sb	zero,-24(s0)
  printk("0x%s", buf);
    80001010:	fd840593          	addi	a1,s0,-40
    80001014:	00007517          	auipc	a0,0x7
    80001018:	08c50513          	addi	a0,a0,140 # 800080a0 <etext+0xa0>
    8000101c:	ceeff0ef          	jal	8000050a <printk>
}
    80001020:	70a2                	ld	ra,40(sp)
    80001022:	7402                	ld	s0,32(sp)
    80001024:	6145                	addi	sp,sp,48
    80001026:	8082                	ret

0000000080001028 <vmprint_walk>:
{
    80001028:	7135                	addi	sp,sp,-160
    8000102a:	ed06                	sd	ra,152(sp)
    8000102c:	e922                	sd	s0,144(sp)
    8000102e:	e526                	sd	s1,136(sp)
    80001030:	e14a                	sd	s2,128(sp)
    80001032:	fcce                	sd	s3,120(sp)
    80001034:	f8d2                	sd	s4,112(sp)
    80001036:	f4d6                	sd	s5,104(sp)
    80001038:	f0da                	sd	s6,96(sp)
    8000103a:	ecde                	sd	s7,88(sp)
    8000103c:	e8e2                	sd	s8,80(sp)
    8000103e:	e4e6                	sd	s9,72(sp)
    80001040:	e0ea                	sd	s10,64(sp)
    80001042:	fc6e                	sd	s11,56(sp)
    80001044:	1100                	addi	s0,sp,160
    80001046:	8a2e                	mv	s4,a1
    80001048:	f6c43823          	sd	a2,-144(s0)
  int shift = 12 + (2 - level) * 9;
    8000104c:	4789                	li	a5,2
    8000104e:	9f8d                	subw	a5,a5,a1
    80001050:	0037971b          	slliw	a4,a5,0x3
    80001054:	9fb9                	addw	a5,a5,a4
    80001056:	27b1                	addiw	a5,a5,12
    80001058:	f6f43c23          	sd	a5,-136(s0)
  for (int i = 0; i < 512; i++) {
    8000105c:	8aaa                	mv	s5,a0
  int shift = 12 + (2 - level) * 9;
    8000105e:	4981                	li	s3,0
      if (va >= MAXVA - 2 * PGSIZE) {
    80001060:	fdfffd37          	lui	s10,0xfdfff
    80001064:	0d3a                	slli	s10,s10,0xe
    80001066:	01ad5d13          	srli	s10,s10,0x1a
        printk("| ");
    8000106a:	00007b97          	auipc	s7,0x7
    8000106e:	03eb8b93          	addi	s7,s7,62 # 800080a8 <etext+0xa8>
      if (!is_leaf && !has_user_entries((pagetable_t)PTE2PA(pte), level + 1, va)) {
    80001072:	0015879b          	addiw	a5,a1,1
    80001076:	f6f43423          	sd	a5,-152(s0)
    8000107a:	aa29                	j	80001194 <vmprint_walk+0x16c>
        printk("\n");
    8000107c:	00007517          	auipc	a0,0x7
    80001080:	01c50513          	addi	a0,a0,28 # 80008098 <etext+0x98>
    80001084:	c86ff0ef          	jal	8000050a <printk>
        if (level < 2) {
    80001088:	4785                	li	a5,1
    8000108a:	0f47cf63          	blt	a5,s4,80001188 <vmprint_walk+0x160>
          vmprint_walk((pagetable_t)pa, level + 1, va);
    8000108e:	865a                	mv	a2,s6
    80001090:	001a059b          	addiw	a1,s4,1 # fffffffffdfff001 <end+0xffffffff7dfd9d41>
    80001094:	8562                	mv	a0,s8
    80001096:	f93ff0ef          	jal	80001028 <vmprint_walk>
    8000109a:	a0fd                	j	80001188 <vmprint_walk+0x160>
      printk("%d va=", i);
    8000109c:	85ee                	mv	a1,s11
    8000109e:	00007517          	auipc	a0,0x7
    800010a2:	01250513          	addi	a0,a0,18 # 800080b0 <etext+0xb0>
    800010a6:	c64ff0ef          	jal	8000050a <printk>
      print_hex16(va);
    800010aa:	855a                	mv	a0,s6
    800010ac:	f31ff0ef          	jal	80000fdc <print_hex16>
      printk(" pte=");
    800010b0:	00007517          	auipc	a0,0x7
    800010b4:	00850513          	addi	a0,a0,8 # 800080b8 <etext+0xb8>
    800010b8:	c52ff0ef          	jal	8000050a <printk>
      print_hex16(pte);
    800010bc:	854a                	mv	a0,s2
    800010be:	f1fff0ef          	jal	80000fdc <print_hex16>
      printk(" pa=");
    800010c2:	00007517          	auipc	a0,0x7
    800010c6:	ffe50513          	addi	a0,a0,-2 # 800080c0 <etext+0xc0>
    800010ca:	c40ff0ef          	jal	8000050a <printk>
      print_hex16(pa);
    800010ce:	8562                	mv	a0,s8
    800010d0:	f0dff0ef          	jal	80000fdc <print_hex16>
      if (is_leaf) {
    800010d4:	a899                	j	8000112a <vmprint_walk+0x102>
      uint64 pa = PTE2PA(pte);
    800010d6:	00a95c13          	srli	s8,s2,0xa
    800010da:	0c32                	slli	s8,s8,0xc
      for (int l = 0; l <= level; l++) {
    800010dc:	fc0a40e3          	bltz	s4,8000109c <vmprint_walk+0x74>
    800010e0:	4481                	li	s1,0
        printk("| ");
    800010e2:	855e                	mv	a0,s7
    800010e4:	c26ff0ef          	jal	8000050a <printk>
      for (int l = 0; l <= level; l++) {
    800010e8:	2485                	addiw	s1,s1,1
    800010ea:	fe9a5ce3          	bge	s4,s1,800010e2 <vmprint_walk+0xba>
      printk("%d va=", i);
    800010ee:	85ee                	mv	a1,s11
    800010f0:	00007517          	auipc	a0,0x7
    800010f4:	fc050513          	addi	a0,a0,-64 # 800080b0 <etext+0xb0>
    800010f8:	c12ff0ef          	jal	8000050a <printk>
      print_hex16(va);
    800010fc:	855a                	mv	a0,s6
    800010fe:	edfff0ef          	jal	80000fdc <print_hex16>
      printk(" pte=");
    80001102:	00007517          	auipc	a0,0x7
    80001106:	fb650513          	addi	a0,a0,-74 # 800080b8 <etext+0xb8>
    8000110a:	c00ff0ef          	jal	8000050a <printk>
      print_hex16(pte);
    8000110e:	854a                	mv	a0,s2
    80001110:	ecdff0ef          	jal	80000fdc <print_hex16>
      printk(" pa=");
    80001114:	00007517          	auipc	a0,0x7
    80001118:	fac50513          	addi	a0,a0,-84 # 800080c0 <etext+0xc0>
    8000111c:	beeff0ef          	jal	8000050a <printk>
      print_hex16(pa);
    80001120:	8562                	mv	a0,s8
    80001122:	ebbff0ef          	jal	80000fdc <print_hex16>
      if (is_leaf) {
    80001126:	f40c8be3          	beqz	s9,8000107c <vmprint_walk+0x54>
        flags[0] = (pte & PTE_R) ? 'R' : '-';
    8000112a:	00297793          	andi	a5,s2,2
    8000112e:	02d00713          	li	a4,45
    80001132:	c399                	beqz	a5,80001138 <vmprint_walk+0x110>
    80001134:	05200713          	li	a4,82
    80001138:	f8e40423          	sb	a4,-120(s0)
        flags[1] = (pte & PTE_W) ? 'W' : '-';
    8000113c:	00497793          	andi	a5,s2,4
    80001140:	02d00713          	li	a4,45
    80001144:	c399                	beqz	a5,8000114a <vmprint_walk+0x122>
    80001146:	05700713          	li	a4,87
    8000114a:	f8e404a3          	sb	a4,-119(s0)
        flags[2] = (pte & PTE_X) ? 'X' : '-';
    8000114e:	00897793          	andi	a5,s2,8
    80001152:	02d00713          	li	a4,45
    80001156:	c399                	beqz	a5,8000115c <vmprint_walk+0x134>
    80001158:	05800713          	li	a4,88
    8000115c:	f8e40523          	sb	a4,-118(s0)
        flags[3] = (pte & PTE_U) ? 'U' : '-';
    80001160:	01097913          	andi	s2,s2,16
    80001164:	02d00793          	li	a5,45
    80001168:	00090463          	beqz	s2,80001170 <vmprint_walk+0x148>
    8000116c:	05500793          	li	a5,85
    80001170:	f8f405a3          	sb	a5,-117(s0)
        flags[4] = '\0';
    80001174:	f8040623          	sb	zero,-116(s0)
        printk(" %s\n", flags);
    80001178:	f8840593          	addi	a1,s0,-120
    8000117c:	00007517          	auipc	a0,0x7
    80001180:	f4c50513          	addi	a0,a0,-180 # 800080c8 <etext+0xc8>
    80001184:	b86ff0ef          	jal	8000050a <printk>
  for (int i = 0; i < 512; i++) {
    80001188:	0985                	addi	s3,s3,1 # 1001 <_entry-0x7fffefff>
    8000118a:	0aa1                	addi	s5,s5,8
    8000118c:	20000793          	li	a5,512
    80001190:	08f98863          	beq	s3,a5,80001220 <vmprint_walk+0x1f8>
    pte_t pte = pt[i];
    80001194:	000ab903          	ld	s2,0(s5)
    if (pte & PTE_V) {
    80001198:	00197793          	andi	a5,s2,1
    8000119c:	d7f5                	beqz	a5,80001188 <vmprint_walk+0x160>
      uint64 va = va_base | ((uint64)i << shift);
    8000119e:	f7843783          	ld	a5,-136(s0)
    800011a2:	00f99b33          	sll	s6,s3,a5
    800011a6:	f7043783          	ld	a5,-144(s0)
    800011aa:	00fb6b33          	or	s6,s6,a5
      if (va >= MAXVA - 2 * PGSIZE) {
    800011ae:	076d6963          	bltu	s10,s6,80001220 <vmprint_walk+0x1f8>
    800011b2:	00098d9b          	sext.w	s11,s3
      int is_leaf = (pte & (PTE_R | PTE_W | PTE_X)) != 0;
    800011b6:	00e97c93          	andi	s9,s2,14
      if (!is_leaf && !has_user_entries((pagetable_t)PTE2PA(pte), level + 1, va)) {
    800011ba:	f00c9ee3          	bnez	s9,800010d6 <vmprint_walk+0xae>
    800011be:	00a95513          	srli	a0,s2,0xa
    800011c2:	865a                	mv	a2,s6
    800011c4:	f6843583          	ld	a1,-152(s0)
    800011c8:	0532                	slli	a0,a0,0xc
    800011ca:	d1bff0ef          	jal	80000ee4 <has_user_entries>
    800011ce:	dd4d                	beqz	a0,80001188 <vmprint_walk+0x160>
      uint64 pa = PTE2PA(pte);
    800011d0:	00a95c13          	srli	s8,s2,0xa
    800011d4:	0c32                	slli	s8,s8,0xc
      for (int l = 0; l <= level; l++) {
    800011d6:	f00a55e3          	bgez	s4,800010e0 <vmprint_walk+0xb8>
      printk("%d va=", i);
    800011da:	85ee                	mv	a1,s11
    800011dc:	00007517          	auipc	a0,0x7
    800011e0:	ed450513          	addi	a0,a0,-300 # 800080b0 <etext+0xb0>
    800011e4:	b26ff0ef          	jal	8000050a <printk>
      print_hex16(va);
    800011e8:	855a                	mv	a0,s6
    800011ea:	df3ff0ef          	jal	80000fdc <print_hex16>
      printk(" pte=");
    800011ee:	00007517          	auipc	a0,0x7
    800011f2:	eca50513          	addi	a0,a0,-310 # 800080b8 <etext+0xb8>
    800011f6:	b14ff0ef          	jal	8000050a <printk>
      print_hex16(pte);
    800011fa:	854a                	mv	a0,s2
    800011fc:	de1ff0ef          	jal	80000fdc <print_hex16>
      printk(" pa=");
    80001200:	00007517          	auipc	a0,0x7
    80001204:	ec050513          	addi	a0,a0,-320 # 800080c0 <etext+0xc0>
    80001208:	b02ff0ef          	jal	8000050a <printk>
      print_hex16(pa);
    8000120c:	8562                	mv	a0,s8
    8000120e:	dcfff0ef          	jal	80000fdc <print_hex16>
        printk("\n");
    80001212:	00007517          	auipc	a0,0x7
    80001216:	e8650513          	addi	a0,a0,-378 # 80008098 <etext+0x98>
    8000121a:	af0ff0ef          	jal	8000050a <printk>
        if (level < 2) {
    8000121e:	bd85                	j	8000108e <vmprint_walk+0x66>
}
    80001220:	60ea                	ld	ra,152(sp)
    80001222:	644a                	ld	s0,144(sp)
    80001224:	64aa                	ld	s1,136(sp)
    80001226:	690a                	ld	s2,128(sp)
    80001228:	79e6                	ld	s3,120(sp)
    8000122a:	7a46                	ld	s4,112(sp)
    8000122c:	7aa6                	ld	s5,104(sp)
    8000122e:	7b06                	ld	s6,96(sp)
    80001230:	6be6                	ld	s7,88(sp)
    80001232:	6c46                	ld	s8,80(sp)
    80001234:	6ca6                	ld	s9,72(sp)
    80001236:	6d06                	ld	s10,64(sp)
    80001238:	7de2                	ld	s11,56(sp)
    8000123a:	610d                	addi	sp,sp,160
    8000123c:	8082                	ret

000000008000123e <kvminithart>:
{
    8000123e:	1141                	addi	sp,sp,-16
    80001240:	e422                	sd	s0,8(sp)
    80001242:	0800                	addi	s0,sp,16
// flush the TLB.
static inline void
sfence_vma()
{
  // the zero, zero means flush all TLB entries.
  asm volatile("sfence.vma zero, zero" ::: "memory");
    80001244:	12000073          	sfence.vma
  w_satp(MAKE_SATP(kernel_pagetable));
    80001248:	0000a797          	auipc	a5,0xa
    8000124c:	7287b783          	ld	a5,1832(a5) # 8000b970 <kernel_pagetable>
    80001250:	83b1                	srli	a5,a5,0xc
    80001252:	577d                	li	a4,-1
    80001254:	177e                	slli	a4,a4,0x3f
    80001256:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r"(x));
    80001258:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma zero, zero" ::: "memory");
    8000125c:	12000073          	sfence.vma
}
    80001260:	6422                	ld	s0,8(sp)
    80001262:	0141                	addi	sp,sp,16
    80001264:	8082                	ret

0000000080001266 <walk>:
{
    80001266:	7139                	addi	sp,sp,-64
    80001268:	fc06                	sd	ra,56(sp)
    8000126a:	f822                	sd	s0,48(sp)
    8000126c:	f426                	sd	s1,40(sp)
    8000126e:	f04a                	sd	s2,32(sp)
    80001270:	ec4e                	sd	s3,24(sp)
    80001272:	e852                	sd	s4,16(sp)
    80001274:	e456                	sd	s5,8(sp)
    80001276:	e05a                	sd	s6,0(sp)
    80001278:	0080                	addi	s0,sp,64
    8000127a:	84aa                	mv	s1,a0
    8000127c:	89ae                	mv	s3,a1
    8000127e:	8ab2                	mv	s5,a2
  if (va >= MAXVA)
    80001280:	57fd                	li	a5,-1
    80001282:	83e9                	srli	a5,a5,0x1a
    80001284:	4a79                	li	s4,30
  for (int level = 2; level > 0; level--) {
    80001286:	4b31                	li	s6,12
  if (va >= MAXVA)
    80001288:	02b7fc63          	bgeu	a5,a1,800012c0 <walk+0x5a>
    panic("walk");
    8000128c:	00007517          	auipc	a0,0x7
    80001290:	e4450513          	addi	a0,a0,-444 # 800080d0 <etext+0xd0>
    80001294:	d5cff0ef          	jal	800007f0 <panic>
      if (!alloc || (pagetable = (pde_t *)kalloc()) == 0)
    80001298:	060a8263          	beqz	s5,800012fc <walk+0x96>
    8000129c:	82fff0ef          	jal	80000aca <kalloc>
    800012a0:	84aa                	mv	s1,a0
    800012a2:	c139                	beqz	a0,800012e8 <walk+0x82>
      memset(pagetable, 0, PGSIZE);
    800012a4:	6605                	lui	a2,0x1
    800012a6:	4581                	li	a1,0
    800012a8:	9efff0ef          	jal	80000c96 <memset>
      *pte = PA2PTE(pagetable) | PTE_V;
    800012ac:	00c4d793          	srli	a5,s1,0xc
    800012b0:	07aa                	slli	a5,a5,0xa
    800012b2:	0017e793          	ori	a5,a5,1
    800012b6:	00f93023          	sd	a5,0(s2)
  for (int level = 2; level > 0; level--) {
    800012ba:	3a5d                	addiw	s4,s4,-9
    800012bc:	036a0063          	beq	s4,s6,800012dc <walk+0x76>
    pte_t *pte = &pagetable[PX(level, va)];
    800012c0:	0149d933          	srl	s2,s3,s4
    800012c4:	1ff97913          	andi	s2,s2,511
    800012c8:	090e                	slli	s2,s2,0x3
    800012ca:	9926                	add	s2,s2,s1
    if (*pte & PTE_V) {
    800012cc:	00093483          	ld	s1,0(s2)
    800012d0:	0014f793          	andi	a5,s1,1
    800012d4:	d3f1                	beqz	a5,80001298 <walk+0x32>
      pagetable = (pagetable_t)PTE2PA(*pte);
    800012d6:	80a9                	srli	s1,s1,0xa
    800012d8:	04b2                	slli	s1,s1,0xc
    800012da:	b7c5                	j	800012ba <walk+0x54>
  return &pagetable[PX(0, va)];
    800012dc:	00c9d513          	srli	a0,s3,0xc
    800012e0:	1ff57513          	andi	a0,a0,511
    800012e4:	050e                	slli	a0,a0,0x3
    800012e6:	9526                	add	a0,a0,s1
}
    800012e8:	70e2                	ld	ra,56(sp)
    800012ea:	7442                	ld	s0,48(sp)
    800012ec:	74a2                	ld	s1,40(sp)
    800012ee:	7902                	ld	s2,32(sp)
    800012f0:	69e2                	ld	s3,24(sp)
    800012f2:	6a42                	ld	s4,16(sp)
    800012f4:	6aa2                	ld	s5,8(sp)
    800012f6:	6b02                	ld	s6,0(sp)
    800012f8:	6121                	addi	sp,sp,64
    800012fa:	8082                	ret
        return 0;
    800012fc:	4501                	li	a0,0
    800012fe:	b7ed                	j	800012e8 <walk+0x82>

0000000080001300 <walkaddr>:
  if (va >= MAXVA)
    80001300:	57fd                	li	a5,-1
    80001302:	83e9                	srli	a5,a5,0x1a
    80001304:	00b7f463          	bgeu	a5,a1,8000130c <walkaddr+0xc>
    return 0;
    80001308:	4501                	li	a0,0
}
    8000130a:	8082                	ret
{
    8000130c:	1141                	addi	sp,sp,-16
    8000130e:	e406                	sd	ra,8(sp)
    80001310:	e022                	sd	s0,0(sp)
    80001312:	0800                	addi	s0,sp,16
  pte = walk(pagetable, va, 0);
    80001314:	4601                	li	a2,0
    80001316:	f51ff0ef          	jal	80001266 <walk>
  if (pte == 0)
    8000131a:	c105                	beqz	a0,8000133a <walkaddr+0x3a>
  if ((*pte & PTE_V) == 0)
    8000131c:	611c                	ld	a5,0(a0)
  if ((*pte & PTE_U) == 0)
    8000131e:	0117f693          	andi	a3,a5,17
    80001322:	4745                	li	a4,17
    return 0;
    80001324:	4501                	li	a0,0
  if ((*pte & PTE_U) == 0)
    80001326:	00e68663          	beq	a3,a4,80001332 <walkaddr+0x32>
}
    8000132a:	60a2                	ld	ra,8(sp)
    8000132c:	6402                	ld	s0,0(sp)
    8000132e:	0141                	addi	sp,sp,16
    80001330:	8082                	ret
  pa = PTE2PA(*pte);
    80001332:	83a9                	srli	a5,a5,0xa
    80001334:	00c79513          	slli	a0,a5,0xc
  return pa;
    80001338:	bfcd                	j	8000132a <walkaddr+0x2a>
    return 0;
    8000133a:	4501                	li	a0,0
    8000133c:	b7fd                	j	8000132a <walkaddr+0x2a>

000000008000133e <mappages>:
{
    8000133e:	715d                	addi	sp,sp,-80
    80001340:	e486                	sd	ra,72(sp)
    80001342:	e0a2                	sd	s0,64(sp)
    80001344:	fc26                	sd	s1,56(sp)
    80001346:	f84a                	sd	s2,48(sp)
    80001348:	f44e                	sd	s3,40(sp)
    8000134a:	f052                	sd	s4,32(sp)
    8000134c:	ec56                	sd	s5,24(sp)
    8000134e:	e85a                	sd	s6,16(sp)
    80001350:	e45e                	sd	s7,8(sp)
    80001352:	0880                	addi	s0,sp,80
  if ((va % PGSIZE) != 0)
    80001354:	03459793          	slli	a5,a1,0x34
    80001358:	e7a9                	bnez	a5,800013a2 <mappages+0x64>
    8000135a:	8aaa                	mv	s5,a0
    8000135c:	8b3a                	mv	s6,a4
  if ((size % PGSIZE) != 0)
    8000135e:	03461793          	slli	a5,a2,0x34
    80001362:	e7b1                	bnez	a5,800013ae <mappages+0x70>
  if (size == 0)
    80001364:	ca39                	beqz	a2,800013ba <mappages+0x7c>
  last = va + size - PGSIZE;
    80001366:	77fd                	lui	a5,0xfffff
    80001368:	963e                	add	a2,a2,a5
    8000136a:	00b609b3          	add	s3,a2,a1
  a = va;
    8000136e:	892e                	mv	s2,a1
    80001370:	40b68a33          	sub	s4,a3,a1
    a += PGSIZE;
    80001374:	6b85                	lui	s7,0x1
    80001376:	014904b3          	add	s1,s2,s4
    if ((pte = walk(pagetable, a, 1)) == 0)
    8000137a:	4605                	li	a2,1
    8000137c:	85ca                	mv	a1,s2
    8000137e:	8556                	mv	a0,s5
    80001380:	ee7ff0ef          	jal	80001266 <walk>
    80001384:	c539                	beqz	a0,800013d2 <mappages+0x94>
    if (*pte & PTE_V)
    80001386:	611c                	ld	a5,0(a0)
    80001388:	8b85                	andi	a5,a5,1
    8000138a:	ef95                	bnez	a5,800013c6 <mappages+0x88>
    *pte = PA2PTE(pa) | perm | PTE_V;
    8000138c:	80b1                	srli	s1,s1,0xc
    8000138e:	04aa                	slli	s1,s1,0xa
    80001390:	0164e4b3          	or	s1,s1,s6
    80001394:	0014e493          	ori	s1,s1,1
    80001398:	e104                	sd	s1,0(a0)
    if (a == last)
    8000139a:	05390863          	beq	s2,s3,800013ea <mappages+0xac>
    a += PGSIZE;
    8000139e:	995e                	add	s2,s2,s7
    if ((pte = walk(pagetable, a, 1)) == 0)
    800013a0:	bfd9                	j	80001376 <mappages+0x38>
    panic("mappages: va not aligned");
    800013a2:	00007517          	auipc	a0,0x7
    800013a6:	d3650513          	addi	a0,a0,-714 # 800080d8 <etext+0xd8>
    800013aa:	c46ff0ef          	jal	800007f0 <panic>
    panic("mappages: size not aligned");
    800013ae:	00007517          	auipc	a0,0x7
    800013b2:	d4a50513          	addi	a0,a0,-694 # 800080f8 <etext+0xf8>
    800013b6:	c3aff0ef          	jal	800007f0 <panic>
    panic("mappages: size");
    800013ba:	00007517          	auipc	a0,0x7
    800013be:	d5e50513          	addi	a0,a0,-674 # 80008118 <etext+0x118>
    800013c2:	c2eff0ef          	jal	800007f0 <panic>
      panic("mappages: remap");
    800013c6:	00007517          	auipc	a0,0x7
    800013ca:	d6250513          	addi	a0,a0,-670 # 80008128 <etext+0x128>
    800013ce:	c22ff0ef          	jal	800007f0 <panic>
      return -1;
    800013d2:	557d                	li	a0,-1
}
    800013d4:	60a6                	ld	ra,72(sp)
    800013d6:	6406                	ld	s0,64(sp)
    800013d8:	74e2                	ld	s1,56(sp)
    800013da:	7942                	ld	s2,48(sp)
    800013dc:	79a2                	ld	s3,40(sp)
    800013de:	7a02                	ld	s4,32(sp)
    800013e0:	6ae2                	ld	s5,24(sp)
    800013e2:	6b42                	ld	s6,16(sp)
    800013e4:	6ba2                	ld	s7,8(sp)
    800013e6:	6161                	addi	sp,sp,80
    800013e8:	8082                	ret
  return 0;
    800013ea:	4501                	li	a0,0
    800013ec:	b7e5                	j	800013d4 <mappages+0x96>

00000000800013ee <kvmmap>:
{
    800013ee:	1141                	addi	sp,sp,-16
    800013f0:	e406                	sd	ra,8(sp)
    800013f2:	e022                	sd	s0,0(sp)
    800013f4:	0800                	addi	s0,sp,16
    800013f6:	87b6                	mv	a5,a3
  if (mappages(kpgtbl, va, sz, pa, perm) != 0)
    800013f8:	86b2                	mv	a3,a2
    800013fa:	863e                	mv	a2,a5
    800013fc:	f43ff0ef          	jal	8000133e <mappages>
    80001400:	e509                	bnez	a0,8000140a <kvmmap+0x1c>
}
    80001402:	60a2                	ld	ra,8(sp)
    80001404:	6402                	ld	s0,0(sp)
    80001406:	0141                	addi	sp,sp,16
    80001408:	8082                	ret
    panic("kvmmap");
    8000140a:	00007517          	auipc	a0,0x7
    8000140e:	d2e50513          	addi	a0,a0,-722 # 80008138 <etext+0x138>
    80001412:	bdeff0ef          	jal	800007f0 <panic>

0000000080001416 <kvmmake>:
{
    80001416:	1101                	addi	sp,sp,-32
    80001418:	ec06                	sd	ra,24(sp)
    8000141a:	e822                	sd	s0,16(sp)
    8000141c:	e426                	sd	s1,8(sp)
    8000141e:	e04a                	sd	s2,0(sp)
    80001420:	1000                	addi	s0,sp,32
  kpgtbl = (pagetable_t)kalloc();
    80001422:	ea8ff0ef          	jal	80000aca <kalloc>
    80001426:	84aa                	mv	s1,a0
  memset(kpgtbl, 0, PGSIZE);
    80001428:	6605                	lui	a2,0x1
    8000142a:	4581                	li	a1,0
    8000142c:	86bff0ef          	jal	80000c96 <memset>
  kvmmap(kpgtbl, UART0, UART0, PGSIZE, PTE_R | PTE_W);
    80001430:	4719                	li	a4,6
    80001432:	6685                	lui	a3,0x1
    80001434:	10000637          	lui	a2,0x10000
    80001438:	100005b7          	lui	a1,0x10000
    8000143c:	8526                	mv	a0,s1
    8000143e:	fb1ff0ef          	jal	800013ee <kvmmap>
  kvmmap(kpgtbl, VIRTIO0, VIRTIO0, PGSIZE, PTE_R | PTE_W);
    80001442:	4719                	li	a4,6
    80001444:	6685                	lui	a3,0x1
    80001446:	10001637          	lui	a2,0x10001
    8000144a:	100015b7          	lui	a1,0x10001
    8000144e:	8526                	mv	a0,s1
    80001450:	f9fff0ef          	jal	800013ee <kvmmap>
  kvmmap(kpgtbl, PLIC, PLIC, 0x4000000, PTE_R | PTE_W);
    80001454:	4719                	li	a4,6
    80001456:	040006b7          	lui	a3,0x4000
    8000145a:	0c000637          	lui	a2,0xc000
    8000145e:	0c0005b7          	lui	a1,0xc000
    80001462:	8526                	mv	a0,s1
    80001464:	f8bff0ef          	jal	800013ee <kvmmap>
  kvmmap(kpgtbl, KERNBASE, KERNBASE, (uint64)etext - KERNBASE, PTE_R | PTE_X);
    80001468:	00007917          	auipc	s2,0x7
    8000146c:	b9890913          	addi	s2,s2,-1128 # 80008000 <etext>
    80001470:	4729                	li	a4,10
    80001472:	80007697          	auipc	a3,0x80007
    80001476:	b8e68693          	addi	a3,a3,-1138 # 8000 <_entry-0x7fff8000>
    8000147a:	4605                	li	a2,1
    8000147c:	067e                	slli	a2,a2,0x1f
    8000147e:	85b2                	mv	a1,a2
    80001480:	8526                	mv	a0,s1
    80001482:	f6dff0ef          	jal	800013ee <kvmmap>
  kvmmap(kpgtbl, (uint64)etext, (uint64)etext, PHYSTOP - (uint64)etext,
    80001486:	46c5                	li	a3,17
    80001488:	06ee                	slli	a3,a3,0x1b
    8000148a:	4719                	li	a4,6
    8000148c:	412686b3          	sub	a3,a3,s2
    80001490:	864a                	mv	a2,s2
    80001492:	85ca                	mv	a1,s2
    80001494:	8526                	mv	a0,s1
    80001496:	f59ff0ef          	jal	800013ee <kvmmap>
  kvmmap(kpgtbl, TRAMPOLINE, (uint64)trampoline, PGSIZE, PTE_R | PTE_X);
    8000149a:	4729                	li	a4,10
    8000149c:	6685                	lui	a3,0x1
    8000149e:	00006617          	auipc	a2,0x6
    800014a2:	b6260613          	addi	a2,a2,-1182 # 80007000 <_trampoline>
    800014a6:	040005b7          	lui	a1,0x4000
    800014aa:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c000001>
    800014ac:	05b2                	slli	a1,a1,0xc
    800014ae:	8526                	mv	a0,s1
    800014b0:	f3fff0ef          	jal	800013ee <kvmmap>
  proc_mapstacks(kpgtbl);
    800014b4:	8526                	mv	a0,s1
    800014b6:	6dc000ef          	jal	80001b92 <proc_mapstacks>
}
    800014ba:	8526                	mv	a0,s1
    800014bc:	60e2                	ld	ra,24(sp)
    800014be:	6442                	ld	s0,16(sp)
    800014c0:	64a2                	ld	s1,8(sp)
    800014c2:	6902                	ld	s2,0(sp)
    800014c4:	6105                	addi	sp,sp,32
    800014c6:	8082                	ret

00000000800014c8 <kvminit>:
{
    800014c8:	1141                	addi	sp,sp,-16
    800014ca:	e406                	sd	ra,8(sp)
    800014cc:	e022                	sd	s0,0(sp)
    800014ce:	0800                	addi	s0,sp,16
  kernel_pagetable = kvmmake();
    800014d0:	f47ff0ef          	jal	80001416 <kvmmake>
    800014d4:	0000a797          	auipc	a5,0xa
    800014d8:	48a7be23          	sd	a0,1180(a5) # 8000b970 <kernel_pagetable>
}
    800014dc:	60a2                	ld	ra,8(sp)
    800014de:	6402                	ld	s0,0(sp)
    800014e0:	0141                	addi	sp,sp,16
    800014e2:	8082                	ret

00000000800014e4 <uvmcreate>:
{
    800014e4:	1101                	addi	sp,sp,-32
    800014e6:	ec06                	sd	ra,24(sp)
    800014e8:	e822                	sd	s0,16(sp)
    800014ea:	e426                	sd	s1,8(sp)
    800014ec:	1000                	addi	s0,sp,32
  pagetable = (pagetable_t)kalloc();
    800014ee:	ddcff0ef          	jal	80000aca <kalloc>
    800014f2:	84aa                	mv	s1,a0
  if (pagetable == 0)
    800014f4:	c509                	beqz	a0,800014fe <uvmcreate+0x1a>
  memset(pagetable, 0, PGSIZE);
    800014f6:	6605                	lui	a2,0x1
    800014f8:	4581                	li	a1,0
    800014fa:	f9cff0ef          	jal	80000c96 <memset>
}
    800014fe:	8526                	mv	a0,s1
    80001500:	60e2                	ld	ra,24(sp)
    80001502:	6442                	ld	s0,16(sp)
    80001504:	64a2                	ld	s1,8(sp)
    80001506:	6105                	addi	sp,sp,32
    80001508:	8082                	ret

000000008000150a <uvmunmap>:
{
    8000150a:	7139                	addi	sp,sp,-64
    8000150c:	fc06                	sd	ra,56(sp)
    8000150e:	f822                	sd	s0,48(sp)
    80001510:	0080                	addi	s0,sp,64
  if ((va % PGSIZE) != 0)
    80001512:	03459793          	slli	a5,a1,0x34
    80001516:	e38d                	bnez	a5,80001538 <uvmunmap+0x2e>
    80001518:	f04a                	sd	s2,32(sp)
    8000151a:	ec4e                	sd	s3,24(sp)
    8000151c:	e852                	sd	s4,16(sp)
    8000151e:	e456                	sd	s5,8(sp)
    80001520:	e05a                	sd	s6,0(sp)
    80001522:	8a2a                	mv	s4,a0
    80001524:	892e                	mv	s2,a1
    80001526:	8ab6                	mv	s5,a3
  for (a = va; a < va + npages * PGSIZE; a += PGSIZE) {
    80001528:	0632                	slli	a2,a2,0xc
    8000152a:	00b609b3          	add	s3,a2,a1
    8000152e:	6b05                	lui	s6,0x1
    80001530:	0535f963          	bgeu	a1,s3,80001582 <uvmunmap+0x78>
    80001534:	f426                	sd	s1,40(sp)
    80001536:	a015                	j	8000155a <uvmunmap+0x50>
    80001538:	f426                	sd	s1,40(sp)
    8000153a:	f04a                	sd	s2,32(sp)
    8000153c:	ec4e                	sd	s3,24(sp)
    8000153e:	e852                	sd	s4,16(sp)
    80001540:	e456                	sd	s5,8(sp)
    80001542:	e05a                	sd	s6,0(sp)
    panic("uvmunmap: not aligned");
    80001544:	00007517          	auipc	a0,0x7
    80001548:	bfc50513          	addi	a0,a0,-1028 # 80008140 <etext+0x140>
    8000154c:	aa4ff0ef          	jal	800007f0 <panic>
    *pte = 0;
    80001550:	0004b023          	sd	zero,0(s1)
  for (a = va; a < va + npages * PGSIZE; a += PGSIZE) {
    80001554:	995a                	add	s2,s2,s6
    80001556:	03397563          	bgeu	s2,s3,80001580 <uvmunmap+0x76>
    if ((pte = walk(pagetable, a, 0)) == 0) // leaf page table entry allocated?
    8000155a:	4601                	li	a2,0
    8000155c:	85ca                	mv	a1,s2
    8000155e:	8552                	mv	a0,s4
    80001560:	d07ff0ef          	jal	80001266 <walk>
    80001564:	84aa                	mv	s1,a0
    80001566:	d57d                	beqz	a0,80001554 <uvmunmap+0x4a>
    if ((*pte & PTE_V) == 0) // has physical page been allocated?
    80001568:	611c                	ld	a5,0(a0)
    8000156a:	0017f713          	andi	a4,a5,1
    8000156e:	d37d                	beqz	a4,80001554 <uvmunmap+0x4a>
    if (do_free) {
    80001570:	fe0a80e3          	beqz	s5,80001550 <uvmunmap+0x46>
      uint64 pa = PTE2PA(*pte);
    80001574:	83a9                	srli	a5,a5,0xa
      kfree((void *)pa);
    80001576:	00c79513          	slli	a0,a5,0xc
    8000157a:	c6eff0ef          	jal	800009e8 <kfree>
    8000157e:	bfc9                	j	80001550 <uvmunmap+0x46>
    80001580:	74a2                	ld	s1,40(sp)
    80001582:	7902                	ld	s2,32(sp)
    80001584:	69e2                	ld	s3,24(sp)
    80001586:	6a42                	ld	s4,16(sp)
    80001588:	6aa2                	ld	s5,8(sp)
    8000158a:	6b02                	ld	s6,0(sp)
}
    8000158c:	70e2                	ld	ra,56(sp)
    8000158e:	7442                	ld	s0,48(sp)
    80001590:	6121                	addi	sp,sp,64
    80001592:	8082                	ret

0000000080001594 <uvmdealloc>:
{
    80001594:	1101                	addi	sp,sp,-32
    80001596:	ec06                	sd	ra,24(sp)
    80001598:	e822                	sd	s0,16(sp)
    8000159a:	e426                	sd	s1,8(sp)
    8000159c:	1000                	addi	s0,sp,32
    return oldsz;
    8000159e:	84ae                	mv	s1,a1
  if (newsz >= oldsz)
    800015a0:	00b67d63          	bgeu	a2,a1,800015ba <uvmdealloc+0x26>
    800015a4:	84b2                	mv	s1,a2
  if (PGROUNDUP(newsz) < PGROUNDUP(oldsz)) {
    800015a6:	6785                	lui	a5,0x1
    800015a8:	17fd                	addi	a5,a5,-1 # fff <_entry-0x7ffff001>
    800015aa:	00f60733          	add	a4,a2,a5
    800015ae:	76fd                	lui	a3,0xfffff
    800015b0:	8f75                	and	a4,a4,a3
    800015b2:	97ae                	add	a5,a5,a1
    800015b4:	8ff5                	and	a5,a5,a3
    800015b6:	00f76863          	bltu	a4,a5,800015c6 <uvmdealloc+0x32>
}
    800015ba:	8526                	mv	a0,s1
    800015bc:	60e2                	ld	ra,24(sp)
    800015be:	6442                	ld	s0,16(sp)
    800015c0:	64a2                	ld	s1,8(sp)
    800015c2:	6105                	addi	sp,sp,32
    800015c4:	8082                	ret
    int npages = (PGROUNDUP(oldsz) - PGROUNDUP(newsz)) / PGSIZE;
    800015c6:	8f99                	sub	a5,a5,a4
    800015c8:	83b1                	srli	a5,a5,0xc
    uvmunmap(pagetable, PGROUNDUP(newsz), npages, 1);
    800015ca:	4685                	li	a3,1
    800015cc:	0007861b          	sext.w	a2,a5
    800015d0:	85ba                	mv	a1,a4
    800015d2:	f39ff0ef          	jal	8000150a <uvmunmap>
    800015d6:	b7d5                	j	800015ba <uvmdealloc+0x26>

00000000800015d8 <uvmalloc>:
  if (newsz < oldsz)
    800015d8:	08b66f63          	bltu	a2,a1,80001676 <uvmalloc+0x9e>
{
    800015dc:	7139                	addi	sp,sp,-64
    800015de:	fc06                	sd	ra,56(sp)
    800015e0:	f822                	sd	s0,48(sp)
    800015e2:	ec4e                	sd	s3,24(sp)
    800015e4:	e852                	sd	s4,16(sp)
    800015e6:	e456                	sd	s5,8(sp)
    800015e8:	0080                	addi	s0,sp,64
    800015ea:	8aaa                	mv	s5,a0
    800015ec:	8a32                	mv	s4,a2
  oldsz = PGROUNDUP(oldsz);
    800015ee:	6785                	lui	a5,0x1
    800015f0:	17fd                	addi	a5,a5,-1 # fff <_entry-0x7ffff001>
    800015f2:	95be                	add	a1,a1,a5
    800015f4:	77fd                	lui	a5,0xfffff
    800015f6:	00f5f9b3          	and	s3,a1,a5
  for (a = oldsz; a < newsz; a += PGSIZE) {
    800015fa:	08c9f063          	bgeu	s3,a2,8000167a <uvmalloc+0xa2>
    800015fe:	f426                	sd	s1,40(sp)
    80001600:	f04a                	sd	s2,32(sp)
    80001602:	e05a                	sd	s6,0(sp)
    80001604:	894e                	mv	s2,s3
    if (mappages(pagetable, a, PGSIZE, (uint64)mem, PTE_R | PTE_U | xperm) !=
    80001606:	0126eb13          	ori	s6,a3,18
    mem = kalloc();
    8000160a:	cc0ff0ef          	jal	80000aca <kalloc>
    8000160e:	84aa                	mv	s1,a0
    if (mem == 0) {
    80001610:	c515                	beqz	a0,8000163c <uvmalloc+0x64>
    memset(mem, 0, PGSIZE);
    80001612:	6605                	lui	a2,0x1
    80001614:	4581                	li	a1,0
    80001616:	e80ff0ef          	jal	80000c96 <memset>
    if (mappages(pagetable, a, PGSIZE, (uint64)mem, PTE_R | PTE_U | xperm) !=
    8000161a:	875a                	mv	a4,s6
    8000161c:	86a6                	mv	a3,s1
    8000161e:	6605                	lui	a2,0x1
    80001620:	85ca                	mv	a1,s2
    80001622:	8556                	mv	a0,s5
    80001624:	d1bff0ef          	jal	8000133e <mappages>
    80001628:	e915                	bnez	a0,8000165c <uvmalloc+0x84>
  for (a = oldsz; a < newsz; a += PGSIZE) {
    8000162a:	6785                	lui	a5,0x1
    8000162c:	993e                	add	s2,s2,a5
    8000162e:	fd496ee3          	bltu	s2,s4,8000160a <uvmalloc+0x32>
  return newsz;
    80001632:	8552                	mv	a0,s4
    80001634:	74a2                	ld	s1,40(sp)
    80001636:	7902                	ld	s2,32(sp)
    80001638:	6b02                	ld	s6,0(sp)
    8000163a:	a811                	j	8000164e <uvmalloc+0x76>
      uvmdealloc(pagetable, a, oldsz);
    8000163c:	864e                	mv	a2,s3
    8000163e:	85ca                	mv	a1,s2
    80001640:	8556                	mv	a0,s5
    80001642:	f53ff0ef          	jal	80001594 <uvmdealloc>
      return 0;
    80001646:	4501                	li	a0,0
    80001648:	74a2                	ld	s1,40(sp)
    8000164a:	7902                	ld	s2,32(sp)
    8000164c:	6b02                	ld	s6,0(sp)
}
    8000164e:	70e2                	ld	ra,56(sp)
    80001650:	7442                	ld	s0,48(sp)
    80001652:	69e2                	ld	s3,24(sp)
    80001654:	6a42                	ld	s4,16(sp)
    80001656:	6aa2                	ld	s5,8(sp)
    80001658:	6121                	addi	sp,sp,64
    8000165a:	8082                	ret
      kfree(mem);
    8000165c:	8526                	mv	a0,s1
    8000165e:	b8aff0ef          	jal	800009e8 <kfree>
      uvmdealloc(pagetable, a, oldsz);
    80001662:	864e                	mv	a2,s3
    80001664:	85ca                	mv	a1,s2
    80001666:	8556                	mv	a0,s5
    80001668:	f2dff0ef          	jal	80001594 <uvmdealloc>
      return 0;
    8000166c:	4501                	li	a0,0
    8000166e:	74a2                	ld	s1,40(sp)
    80001670:	7902                	ld	s2,32(sp)
    80001672:	6b02                	ld	s6,0(sp)
    80001674:	bfe9                	j	8000164e <uvmalloc+0x76>
    return oldsz;
    80001676:	852e                	mv	a0,a1
}
    80001678:	8082                	ret
  return newsz;
    8000167a:	8532                	mv	a0,a2
    8000167c:	bfc9                	j	8000164e <uvmalloc+0x76>

000000008000167e <freewalk>:
{
    8000167e:	7179                	addi	sp,sp,-48
    80001680:	f406                	sd	ra,40(sp)
    80001682:	f022                	sd	s0,32(sp)
    80001684:	ec26                	sd	s1,24(sp)
    80001686:	e84a                	sd	s2,16(sp)
    80001688:	e44e                	sd	s3,8(sp)
    8000168a:	e052                	sd	s4,0(sp)
    8000168c:	1800                	addi	s0,sp,48
    8000168e:	8a2a                	mv	s4,a0
  for (int i = 0; i < 512; i++) {
    80001690:	84aa                	mv	s1,a0
    80001692:	6905                	lui	s2,0x1
    80001694:	992a                	add	s2,s2,a0
    if ((pte & PTE_V) && (pte & (PTE_R | PTE_W | PTE_X)) == 0) {
    80001696:	4985                	li	s3,1
    80001698:	a819                	j	800016ae <freewalk+0x30>
      uint64 child = PTE2PA(pte);
    8000169a:	83a9                	srli	a5,a5,0xa
      freewalk((pagetable_t)child);
    8000169c:	00c79513          	slli	a0,a5,0xc
    800016a0:	fdfff0ef          	jal	8000167e <freewalk>
      pagetable[i] = 0;
    800016a4:	0004b023          	sd	zero,0(s1)
  for (int i = 0; i < 512; i++) {
    800016a8:	04a1                	addi	s1,s1,8
    800016aa:	01248f63          	beq	s1,s2,800016c8 <freewalk+0x4a>
    pte_t pte = pagetable[i];
    800016ae:	609c                	ld	a5,0(s1)
    if ((pte & PTE_V) && (pte & (PTE_R | PTE_W | PTE_X)) == 0) {
    800016b0:	00f7f713          	andi	a4,a5,15
    800016b4:	ff3703e3          	beq	a4,s3,8000169a <freewalk+0x1c>
    } else if (pte & PTE_V) {
    800016b8:	8b85                	andi	a5,a5,1
    800016ba:	d7fd                	beqz	a5,800016a8 <freewalk+0x2a>
      panic("freewalk: leaf");
    800016bc:	00007517          	auipc	a0,0x7
    800016c0:	a9c50513          	addi	a0,a0,-1380 # 80008158 <etext+0x158>
    800016c4:	92cff0ef          	jal	800007f0 <panic>
  kfree((void *)pagetable);
    800016c8:	8552                	mv	a0,s4
    800016ca:	b1eff0ef          	jal	800009e8 <kfree>
}
    800016ce:	70a2                	ld	ra,40(sp)
    800016d0:	7402                	ld	s0,32(sp)
    800016d2:	64e2                	ld	s1,24(sp)
    800016d4:	6942                	ld	s2,16(sp)
    800016d6:	69a2                	ld	s3,8(sp)
    800016d8:	6a02                	ld	s4,0(sp)
    800016da:	6145                	addi	sp,sp,48
    800016dc:	8082                	ret

00000000800016de <uvmfree>:
{
    800016de:	1101                	addi	sp,sp,-32
    800016e0:	ec06                	sd	ra,24(sp)
    800016e2:	e822                	sd	s0,16(sp)
    800016e4:	e426                	sd	s1,8(sp)
    800016e6:	1000                	addi	s0,sp,32
    800016e8:	84aa                	mv	s1,a0
  if (sz > 0)
    800016ea:	e989                	bnez	a1,800016fc <uvmfree+0x1e>
  freewalk(pagetable);
    800016ec:	8526                	mv	a0,s1
    800016ee:	f91ff0ef          	jal	8000167e <freewalk>
}
    800016f2:	60e2                	ld	ra,24(sp)
    800016f4:	6442                	ld	s0,16(sp)
    800016f6:	64a2                	ld	s1,8(sp)
    800016f8:	6105                	addi	sp,sp,32
    800016fa:	8082                	ret
    uvmunmap(pagetable, 0, PGROUNDUP(sz) / PGSIZE, 1);
    800016fc:	6785                	lui	a5,0x1
    800016fe:	17fd                	addi	a5,a5,-1 # fff <_entry-0x7ffff001>
    80001700:	95be                	add	a1,a1,a5
    80001702:	4685                	li	a3,1
    80001704:	00c5d613          	srli	a2,a1,0xc
    80001708:	4581                	li	a1,0
    8000170a:	e01ff0ef          	jal	8000150a <uvmunmap>
    8000170e:	bff9                	j	800016ec <uvmfree+0xe>

0000000080001710 <uvmcopy>:
  for (i = 0; i < sz; i += PGSIZE) {
    80001710:	ce49                	beqz	a2,800017aa <uvmcopy+0x9a>
{
    80001712:	715d                	addi	sp,sp,-80
    80001714:	e486                	sd	ra,72(sp)
    80001716:	e0a2                	sd	s0,64(sp)
    80001718:	fc26                	sd	s1,56(sp)
    8000171a:	f84a                	sd	s2,48(sp)
    8000171c:	f44e                	sd	s3,40(sp)
    8000171e:	f052                	sd	s4,32(sp)
    80001720:	ec56                	sd	s5,24(sp)
    80001722:	e85a                	sd	s6,16(sp)
    80001724:	e45e                	sd	s7,8(sp)
    80001726:	0880                	addi	s0,sp,80
    80001728:	8aaa                	mv	s5,a0
    8000172a:	8b2e                	mv	s6,a1
    8000172c:	8a32                	mv	s4,a2
  for (i = 0; i < sz; i += PGSIZE) {
    8000172e:	4481                	li	s1,0
    80001730:	a029                	j	8000173a <uvmcopy+0x2a>
    80001732:	6785                	lui	a5,0x1
    80001734:	94be                	add	s1,s1,a5
    80001736:	0544fe63          	bgeu	s1,s4,80001792 <uvmcopy+0x82>
    if ((pte = walk(old, i, 0)) == 0)
    8000173a:	4601                	li	a2,0
    8000173c:	85a6                	mv	a1,s1
    8000173e:	8556                	mv	a0,s5
    80001740:	b27ff0ef          	jal	80001266 <walk>
    80001744:	d57d                	beqz	a0,80001732 <uvmcopy+0x22>
    if ((*pte & PTE_V) == 0)
    80001746:	6118                	ld	a4,0(a0)
    80001748:	00177793          	andi	a5,a4,1
    8000174c:	d3fd                	beqz	a5,80001732 <uvmcopy+0x22>
    pa = PTE2PA(*pte);
    8000174e:	00a75593          	srli	a1,a4,0xa
    80001752:	00c59b93          	slli	s7,a1,0xc
    flags = PTE_FLAGS(*pte);
    80001756:	3ff77913          	andi	s2,a4,1023
    if ((mem = kalloc()) == 0)
    8000175a:	b70ff0ef          	jal	80000aca <kalloc>
    8000175e:	89aa                	mv	s3,a0
    80001760:	c105                	beqz	a0,80001780 <uvmcopy+0x70>
    memmove(mem, (char *)pa, PGSIZE);
    80001762:	6605                	lui	a2,0x1
    80001764:	85de                	mv	a1,s7
    80001766:	d8cff0ef          	jal	80000cf2 <memmove>
    if (mappages(new, i, PGSIZE, (uint64)mem, flags) != 0) {
    8000176a:	874a                	mv	a4,s2
    8000176c:	86ce                	mv	a3,s3
    8000176e:	6605                	lui	a2,0x1
    80001770:	85a6                	mv	a1,s1
    80001772:	855a                	mv	a0,s6
    80001774:	bcbff0ef          	jal	8000133e <mappages>
    80001778:	dd4d                	beqz	a0,80001732 <uvmcopy+0x22>
      kfree(mem);
    8000177a:	854e                	mv	a0,s3
    8000177c:	a6cff0ef          	jal	800009e8 <kfree>
  uvmunmap(new, 0, i / PGSIZE, 1);
    80001780:	4685                	li	a3,1
    80001782:	00c4d613          	srli	a2,s1,0xc
    80001786:	4581                	li	a1,0
    80001788:	855a                	mv	a0,s6
    8000178a:	d81ff0ef          	jal	8000150a <uvmunmap>
  return -1;
    8000178e:	557d                	li	a0,-1
    80001790:	a011                	j	80001794 <uvmcopy+0x84>
  return 0;
    80001792:	4501                	li	a0,0
}
    80001794:	60a6                	ld	ra,72(sp)
    80001796:	6406                	ld	s0,64(sp)
    80001798:	74e2                	ld	s1,56(sp)
    8000179a:	7942                	ld	s2,48(sp)
    8000179c:	79a2                	ld	s3,40(sp)
    8000179e:	7a02                	ld	s4,32(sp)
    800017a0:	6ae2                	ld	s5,24(sp)
    800017a2:	6b42                	ld	s6,16(sp)
    800017a4:	6ba2                	ld	s7,8(sp)
    800017a6:	6161                	addi	sp,sp,80
    800017a8:	8082                	ret
  return 0;
    800017aa:	4501                	li	a0,0
}
    800017ac:	8082                	ret

00000000800017ae <uvmclear>:
{
    800017ae:	1141                	addi	sp,sp,-16
    800017b0:	e406                	sd	ra,8(sp)
    800017b2:	e022                	sd	s0,0(sp)
    800017b4:	0800                	addi	s0,sp,16
  pte = walk(pagetable, va, 0);
    800017b6:	4601                	li	a2,0
    800017b8:	aafff0ef          	jal	80001266 <walk>
  if (pte == 0)
    800017bc:	c901                	beqz	a0,800017cc <uvmclear+0x1e>
  *pte &= ~PTE_U;
    800017be:	611c                	ld	a5,0(a0)
    800017c0:	9bbd                	andi	a5,a5,-17
    800017c2:	e11c                	sd	a5,0(a0)
}
    800017c4:	60a2                	ld	ra,8(sp)
    800017c6:	6402                	ld	s0,0(sp)
    800017c8:	0141                	addi	sp,sp,16
    800017ca:	8082                	ret
    panic("uvmclear");
    800017cc:	00007517          	auipc	a0,0x7
    800017d0:	99c50513          	addi	a0,a0,-1636 # 80008168 <etext+0x168>
    800017d4:	81cff0ef          	jal	800007f0 <panic>

00000000800017d8 <ismapped>:
{
    800017d8:	1141                	addi	sp,sp,-16
    800017da:	e406                	sd	ra,8(sp)
    800017dc:	e022                	sd	s0,0(sp)
    800017de:	0800                	addi	s0,sp,16
  pte_t *pte = walk(pagetable, va, 0);
    800017e0:	4601                	li	a2,0
    800017e2:	a85ff0ef          	jal	80001266 <walk>
  if (pte == 0) {
    800017e6:	c519                	beqz	a0,800017f4 <ismapped+0x1c>
  if (*pte & PTE_V) {
    800017e8:	6108                	ld	a0,0(a0)
    800017ea:	8905                	andi	a0,a0,1
}
    800017ec:	60a2                	ld	ra,8(sp)
    800017ee:	6402                	ld	s0,0(sp)
    800017f0:	0141                	addi	sp,sp,16
    800017f2:	8082                	ret
    return 0;
    800017f4:	4501                	li	a0,0
    800017f6:	bfdd                	j	800017ec <ismapped+0x14>

00000000800017f8 <vmfault>:
{
    800017f8:	7179                	addi	sp,sp,-48
    800017fa:	f406                	sd	ra,40(sp)
    800017fc:	f022                	sd	s0,32(sp)
    800017fe:	e44e                	sd	s3,8(sp)
    80001800:	1800                	addi	s0,sp,48
    return 0;
    80001802:	4981                	li	s3,0
  if (va >= psz)
    80001804:	00b66863          	bltu	a2,a1,80001814 <vmfault+0x1c>
}
    80001808:	854e                	mv	a0,s3
    8000180a:	70a2                	ld	ra,40(sp)
    8000180c:	7402                	ld	s0,32(sp)
    8000180e:	69a2                	ld	s3,8(sp)
    80001810:	6145                	addi	sp,sp,48
    80001812:	8082                	ret
    80001814:	ec26                	sd	s1,24(sp)
    80001816:	e84a                	sd	s2,16(sp)
    80001818:	892a                	mv	s2,a0
  va = PGROUNDDOWN(va);
    8000181a:	77fd                	lui	a5,0xfffff
    8000181c:	00f674b3          	and	s1,a2,a5
  if (ismapped(pagetable, va)) {
    80001820:	85a6                	mv	a1,s1
    80001822:	fb7ff0ef          	jal	800017d8 <ismapped>
    return 0;
    80001826:	4981                	li	s3,0
  if (ismapped(pagetable, va)) {
    80001828:	c501                	beqz	a0,80001830 <vmfault+0x38>
    8000182a:	64e2                	ld	s1,24(sp)
    8000182c:	6942                	ld	s2,16(sp)
    8000182e:	bfe9                	j	80001808 <vmfault+0x10>
    80001830:	e052                	sd	s4,0(sp)
  mem = (uint64)kalloc();
    80001832:	a98ff0ef          	jal	80000aca <kalloc>
    80001836:	8a2a                	mv	s4,a0
  if (mem == 0)
    80001838:	c915                	beqz	a0,8000186c <vmfault+0x74>
  mem = (uint64)kalloc();
    8000183a:	89aa                	mv	s3,a0
  memset((void *)mem, 0, PGSIZE);
    8000183c:	6605                	lui	a2,0x1
    8000183e:	4581                	li	a1,0
    80001840:	c56ff0ef          	jal	80000c96 <memset>
  if (mappages(pagetable, va, PGSIZE, mem, PTE_W | PTE_U | PTE_R) != 0) {
    80001844:	4759                	li	a4,22
    80001846:	86d2                	mv	a3,s4
    80001848:	6605                	lui	a2,0x1
    8000184a:	85a6                	mv	a1,s1
    8000184c:	854a                	mv	a0,s2
    8000184e:	af1ff0ef          	jal	8000133e <mappages>
    80001852:	e509                	bnez	a0,8000185c <vmfault+0x64>
    80001854:	64e2                	ld	s1,24(sp)
    80001856:	6942                	ld	s2,16(sp)
    80001858:	6a02                	ld	s4,0(sp)
    8000185a:	b77d                	j	80001808 <vmfault+0x10>
    kfree((void *)mem);
    8000185c:	8552                	mv	a0,s4
    8000185e:	98aff0ef          	jal	800009e8 <kfree>
    return 0;
    80001862:	4981                	li	s3,0
    80001864:	64e2                	ld	s1,24(sp)
    80001866:	6942                	ld	s2,16(sp)
    80001868:	6a02                	ld	s4,0(sp)
    8000186a:	bf79                	j	80001808 <vmfault+0x10>
    8000186c:	64e2                	ld	s1,24(sp)
    8000186e:	6942                	ld	s2,16(sp)
    80001870:	6a02                	ld	s4,0(sp)
    80001872:	bf59                	j	80001808 <vmfault+0x10>

0000000080001874 <copyout>:
  while (len > 0) {
    80001874:	c745                	beqz	a4,8000191c <copyout+0xa8>
{
    80001876:	7159                	addi	sp,sp,-112
    80001878:	f486                	sd	ra,104(sp)
    8000187a:	f0a2                	sd	s0,96(sp)
    8000187c:	eca6                	sd	s1,88(sp)
    8000187e:	e0d2                	sd	s4,64(sp)
    80001880:	f85a                	sd	s6,48(sp)
    80001882:	f45e                	sd	s7,40(sp)
    80001884:	f062                	sd	s8,32(sp)
    80001886:	e46e                	sd	s11,8(sp)
    80001888:	1880                	addi	s0,sp,112
    8000188a:	8c2a                	mv	s8,a0
    8000188c:	8dae                	mv	s11,a1
    8000188e:	8b32                	mv	s6,a2
    80001890:	8bb6                	mv	s7,a3
    80001892:	8a3a                	mv	s4,a4
    va0 = PGROUNDDOWN(dstva);
    80001894:	74fd                	lui	s1,0xfffff
    80001896:	8cf1                	and	s1,s1,a2
    if (va0 >= MAXVA)
    80001898:	57fd                	li	a5,-1
    8000189a:	83e9                	srli	a5,a5,0x1a
    8000189c:	0897e263          	bltu	a5,s1,80001920 <copyout+0xac>
    800018a0:	e8ca                	sd	s2,80(sp)
    800018a2:	e4ce                	sd	s3,72(sp)
    800018a4:	fc56                	sd	s5,56(sp)
    800018a6:	ec66                	sd	s9,24(sp)
    800018a8:	e86a                	sd	s10,16(sp)
    800018aa:	6d05                	lui	s10,0x1
    800018ac:	8cbe                	mv	s9,a5
    800018ae:	a015                	j	800018d2 <copyout+0x5e>
    memmove((void *)(pa0 + (dstva - va0)), src, n);
    800018b0:	409b0533          	sub	a0,s6,s1
    800018b4:	0009861b          	sext.w	a2,s3
    800018b8:	85de                	mv	a1,s7
    800018ba:	954a                	add	a0,a0,s2
    800018bc:	c36ff0ef          	jal	80000cf2 <memmove>
    len -= n;
    800018c0:	413a0a33          	sub	s4,s4,s3
    src += n;
    800018c4:	9bce                	add	s7,s7,s3
  while (len > 0) {
    800018c6:	040a0463          	beqz	s4,8000190e <copyout+0x9a>
    if (va0 >= MAXVA)
    800018ca:	055ced63          	bltu	s9,s5,80001924 <copyout+0xb0>
    800018ce:	84d6                	mv	s1,s5
    800018d0:	8b56                	mv	s6,s5
    pa0 = walkaddr(pagetable, va0);
    800018d2:	85a6                	mv	a1,s1
    800018d4:	8562                	mv	a0,s8
    800018d6:	a2bff0ef          	jal	80001300 <walkaddr>
    800018da:	892a                	mv	s2,a0
    if (pa0 == 0) {
    800018dc:	e909                	bnez	a0,800018ee <copyout+0x7a>
      if ((pa0 = vmfault(pagetable, psz, va0, 0)) == 0) {
    800018de:	4681                	li	a3,0
    800018e0:	8626                	mv	a2,s1
    800018e2:	85ee                	mv	a1,s11
    800018e4:	8562                	mv	a0,s8
    800018e6:	f13ff0ef          	jal	800017f8 <vmfault>
    800018ea:	892a                	mv	s2,a0
    800018ec:	c139                	beqz	a0,80001932 <copyout+0xbe>
    pte = walk(pagetable, va0, 0);
    800018ee:	4601                	li	a2,0
    800018f0:	85a6                	mv	a1,s1
    800018f2:	8562                	mv	a0,s8
    800018f4:	973ff0ef          	jal	80001266 <walk>
    if ((*pte & PTE_W) == 0)
    800018f8:	611c                	ld	a5,0(a0)
    800018fa:	8b91                	andi	a5,a5,4
    800018fc:	c3b1                	beqz	a5,80001940 <copyout+0xcc>
    n = PGSIZE - (dstva - va0);
    800018fe:	01a48ab3          	add	s5,s1,s10
    80001902:	416a89b3          	sub	s3,s5,s6
    if (n > len)
    80001906:	fb3a75e3          	bgeu	s4,s3,800018b0 <copyout+0x3c>
    8000190a:	89d2                	mv	s3,s4
    8000190c:	b755                	j	800018b0 <copyout+0x3c>
  return 0;
    8000190e:	4501                	li	a0,0
    80001910:	6946                	ld	s2,80(sp)
    80001912:	69a6                	ld	s3,72(sp)
    80001914:	7ae2                	ld	s5,56(sp)
    80001916:	6ce2                	ld	s9,24(sp)
    80001918:	6d42                	ld	s10,16(sp)
    8000191a:	a80d                	j	8000194c <copyout+0xd8>
    8000191c:	4501                	li	a0,0
}
    8000191e:	8082                	ret
      return -1;
    80001920:	557d                	li	a0,-1
    80001922:	a02d                	j	8000194c <copyout+0xd8>
    80001924:	557d                	li	a0,-1
    80001926:	6946                	ld	s2,80(sp)
    80001928:	69a6                	ld	s3,72(sp)
    8000192a:	7ae2                	ld	s5,56(sp)
    8000192c:	6ce2                	ld	s9,24(sp)
    8000192e:	6d42                	ld	s10,16(sp)
    80001930:	a831                	j	8000194c <copyout+0xd8>
        return -1;
    80001932:	557d                	li	a0,-1
    80001934:	6946                	ld	s2,80(sp)
    80001936:	69a6                	ld	s3,72(sp)
    80001938:	7ae2                	ld	s5,56(sp)
    8000193a:	6ce2                	ld	s9,24(sp)
    8000193c:	6d42                	ld	s10,16(sp)
    8000193e:	a039                	j	8000194c <copyout+0xd8>
      return -1;
    80001940:	557d                	li	a0,-1
    80001942:	6946                	ld	s2,80(sp)
    80001944:	69a6                	ld	s3,72(sp)
    80001946:	7ae2                	ld	s5,56(sp)
    80001948:	6ce2                	ld	s9,24(sp)
    8000194a:	6d42                	ld	s10,16(sp)
}
    8000194c:	70a6                	ld	ra,104(sp)
    8000194e:	7406                	ld	s0,96(sp)
    80001950:	64e6                	ld	s1,88(sp)
    80001952:	6a06                	ld	s4,64(sp)
    80001954:	7b42                	ld	s6,48(sp)
    80001956:	7ba2                	ld	s7,40(sp)
    80001958:	7c02                	ld	s8,32(sp)
    8000195a:	6da2                	ld	s11,8(sp)
    8000195c:	6165                	addi	sp,sp,112
    8000195e:	8082                	ret

0000000080001960 <copyin>:
  while (len > 0) {
    80001960:	cb49                	beqz	a4,800019f2 <copyin+0x92>
{
    80001962:	711d                	addi	sp,sp,-96
    80001964:	ec86                	sd	ra,88(sp)
    80001966:	e8a2                	sd	s0,80(sp)
    80001968:	e4a6                	sd	s1,72(sp)
    8000196a:	e0ca                	sd	s2,64(sp)
    8000196c:	fc4e                	sd	s3,56(sp)
    8000196e:	f852                	sd	s4,48(sp)
    80001970:	f456                	sd	s5,40(sp)
    80001972:	f05a                	sd	s6,32(sp)
    80001974:	ec5e                	sd	s7,24(sp)
    80001976:	e862                	sd	s8,16(sp)
    80001978:	e466                	sd	s9,8(sp)
    8000197a:	1080                	addi	s0,sp,96
    8000197c:	8baa                	mv	s7,a0
    8000197e:	8cae                	mv	s9,a1
    80001980:	8ab2                	mv	s5,a2
    80001982:	8936                	mv	s2,a3
    80001984:	8a3a                	mv	s4,a4
    va0 = PGROUNDDOWN(srcva);
    80001986:	7c7d                	lui	s8,0xfffff
    n = PGSIZE - (srcva - va0);
    80001988:	6b05                	lui	s6,0x1
    8000198a:	a035                	j	800019b6 <copyin+0x56>
    8000198c:	412984b3          	sub	s1,s3,s2
    80001990:	94da                	add	s1,s1,s6
    if (n > len)
    80001992:	009a7363          	bgeu	s4,s1,80001998 <copyin+0x38>
    80001996:	84d2                	mv	s1,s4
    memmove(dst, (void *)(pa0 + (srcva - va0)), n);
    80001998:	413905b3          	sub	a1,s2,s3
    8000199c:	0004861b          	sext.w	a2,s1
    800019a0:	95aa                	add	a1,a1,a0
    800019a2:	8556                	mv	a0,s5
    800019a4:	b4eff0ef          	jal	80000cf2 <memmove>
    len -= n;
    800019a8:	409a0a33          	sub	s4,s4,s1
    dst += n;
    800019ac:	9aa6                	add	s5,s5,s1
    srcva = va0 + PGSIZE;
    800019ae:	01698933          	add	s2,s3,s6
  while (len > 0) {
    800019b2:	020a0263          	beqz	s4,800019d6 <copyin+0x76>
    va0 = PGROUNDDOWN(srcva);
    800019b6:	018979b3          	and	s3,s2,s8
    pa0 = walkaddr(pagetable, va0);
    800019ba:	85ce                	mv	a1,s3
    800019bc:	855e                	mv	a0,s7
    800019be:	943ff0ef          	jal	80001300 <walkaddr>
    if (pa0 == 0) {
    800019c2:	f569                	bnez	a0,8000198c <copyin+0x2c>
      if ((pa0 = vmfault(pagetable, psz, va0, 1)) == 0) {
    800019c4:	4685                	li	a3,1
    800019c6:	864e                	mv	a2,s3
    800019c8:	85e6                	mv	a1,s9
    800019ca:	855e                	mv	a0,s7
    800019cc:	e2dff0ef          	jal	800017f8 <vmfault>
    800019d0:	fd55                	bnez	a0,8000198c <copyin+0x2c>
        return -1;
    800019d2:	557d                	li	a0,-1
    800019d4:	a011                	j	800019d8 <copyin+0x78>
  return 0;
    800019d6:	4501                	li	a0,0
}
    800019d8:	60e6                	ld	ra,88(sp)
    800019da:	6446                	ld	s0,80(sp)
    800019dc:	64a6                	ld	s1,72(sp)
    800019de:	6906                	ld	s2,64(sp)
    800019e0:	79e2                	ld	s3,56(sp)
    800019e2:	7a42                	ld	s4,48(sp)
    800019e4:	7aa2                	ld	s5,40(sp)
    800019e6:	7b02                	ld	s6,32(sp)
    800019e8:	6be2                	ld	s7,24(sp)
    800019ea:	6c42                	ld	s8,16(sp)
    800019ec:	6ca2                	ld	s9,8(sp)
    800019ee:	6125                	addi	sp,sp,96
    800019f0:	8082                	ret
  return 0;
    800019f2:	4501                	li	a0,0
}
    800019f4:	8082                	ret

00000000800019f6 <copyinstr>:
  while (got_null == 0 && max > 0) {
    800019f6:	c371                	beqz	a4,80001aba <copyinstr+0xc4>
{
    800019f8:	715d                	addi	sp,sp,-80
    800019fa:	e486                	sd	ra,72(sp)
    800019fc:	e0a2                	sd	s0,64(sp)
    800019fe:	fc26                	sd	s1,56(sp)
    80001a00:	f84a                	sd	s2,48(sp)
    80001a02:	f44e                	sd	s3,40(sp)
    80001a04:	f052                	sd	s4,32(sp)
    80001a06:	ec56                	sd	s5,24(sp)
    80001a08:	e85a                	sd	s6,16(sp)
    80001a0a:	e45e                	sd	s7,8(sp)
    80001a0c:	e062                	sd	s8,0(sp)
    80001a0e:	0880                	addi	s0,sp,80
    80001a10:	8a2a                	mv	s4,a0
    80001a12:	8b2e                	mv	s6,a1
    80001a14:	8bb2                	mv	s7,a2
    80001a16:	8c36                	mv	s8,a3
    80001a18:	893a                	mv	s2,a4
    va0 = PGROUNDDOWN(srcva);
    80001a1a:	7afd                	lui	s5,0xfffff
    n = PGSIZE - (srcva - va0);
    80001a1c:	6985                	lui	s3,0x1
    80001a1e:	a0b1                	j	80001a6a <copyinstr+0x74>
      if ((pa0 = vmfault(pagetable, psz, va0, 1)) == 0) {
    80001a20:	4685                	li	a3,1
    80001a22:	8626                	mv	a2,s1
    80001a24:	85da                	mv	a1,s6
    80001a26:	8552                	mv	a0,s4
    80001a28:	dd1ff0ef          	jal	800017f8 <vmfault>
    80001a2c:	e531                	bnez	a0,80001a78 <copyinstr+0x82>
        return -1;
    80001a2e:	557d                	li	a0,-1
    80001a30:	a039                	j	80001a3e <copyinstr+0x48>
        *dst = '\0';
    80001a32:	00078023          	sb	zero,0(a5) # fffffffffffff000 <end+0xffffffff7ffd9d40>
    80001a36:	4785                	li	a5,1
  if (got_null) {
    80001a38:	37fd                	addiw	a5,a5,-1
    80001a3a:	0007851b          	sext.w	a0,a5
}
    80001a3e:	60a6                	ld	ra,72(sp)
    80001a40:	6406                	ld	s0,64(sp)
    80001a42:	74e2                	ld	s1,56(sp)
    80001a44:	7942                	ld	s2,48(sp)
    80001a46:	79a2                	ld	s3,40(sp)
    80001a48:	7a02                	ld	s4,32(sp)
    80001a4a:	6ae2                	ld	s5,24(sp)
    80001a4c:	6b42                	ld	s6,16(sp)
    80001a4e:	6ba2                	ld	s7,8(sp)
    80001a50:	6c02                	ld	s8,0(sp)
    80001a52:	6161                	addi	sp,sp,80
    80001a54:	8082                	ret
    80001a56:	fff90713          	addi	a4,s2,-1 # fff <_entry-0x7ffff001>
    80001a5a:	972a                	add	a4,a4,a0
      --max;
    80001a5c:	40b70933          	sub	s2,a4,a1
    srcva = va0 + PGSIZE;
    80001a60:	01348c33          	add	s8,s1,s3
  while (got_null == 0 && max > 0) {
    80001a64:	04e58563          	beq	a1,a4,80001aae <copyinstr+0xb8>
{
    80001a68:	8bbe                	mv	s7,a5
    va0 = PGROUNDDOWN(srcva);
    80001a6a:	015c74b3          	and	s1,s8,s5
    pa0 = walkaddr(pagetable, va0);
    80001a6e:	85a6                	mv	a1,s1
    80001a70:	8552                	mv	a0,s4
    80001a72:	88fff0ef          	jal	80001300 <walkaddr>
    if (pa0 == 0) {
    80001a76:	d54d                	beqz	a0,80001a20 <copyinstr+0x2a>
    n = PGSIZE - (srcva - va0);
    80001a78:	41848633          	sub	a2,s1,s8
    80001a7c:	964e                	add	a2,a2,s3
    if (n > max)
    80001a7e:	00c97363          	bgeu	s2,a2,80001a84 <copyinstr+0x8e>
    80001a82:	864a                	mv	a2,s2
    char *p = (char *)(pa0 + (srcva - va0));
    80001a84:	409c0c33          	sub	s8,s8,s1
    80001a88:	9c2a                	add	s8,s8,a0
    while (n > 0) {
    80001a8a:	c605                	beqz	a2,80001ab2 <copyinstr+0xbc>
    80001a8c:	87de                	mv	a5,s7
    80001a8e:	855e                	mv	a0,s7
      if (*p == '\0') {
    80001a90:	417c0733          	sub	a4,s8,s7
    while (n > 0) {
    80001a94:	965e                	add	a2,a2,s7
    80001a96:	85be                	mv	a1,a5
      if (*p == '\0') {
    80001a98:	00f706b3          	add	a3,a4,a5
    80001a9c:	0006c683          	lbu	a3,0(a3) # fffffffffffff000 <end+0xffffffff7ffd9d40>
    80001aa0:	dac9                	beqz	a3,80001a32 <copyinstr+0x3c>
        *dst = *p;
    80001aa2:	00d78023          	sb	a3,0(a5)
      dst++;
    80001aa6:	0785                	addi	a5,a5,1
    while (n > 0) {
    80001aa8:	fec797e3          	bne	a5,a2,80001a96 <copyinstr+0xa0>
    80001aac:	b76d                	j	80001a56 <copyinstr+0x60>
    80001aae:	4781                	li	a5,0
    80001ab0:	b761                	j	80001a38 <copyinstr+0x42>
    srcva = va0 + PGSIZE;
    80001ab2:	6c05                	lui	s8,0x1
    80001ab4:	9c26                	add	s8,s8,s1
    80001ab6:	87de                	mv	a5,s7
    80001ab8:	bf45                	j	80001a68 <copyinstr+0x72>
  int got_null = 0;
    80001aba:	4781                	li	a5,0
  if (got_null) {
    80001abc:	37fd                	addiw	a5,a5,-1
    80001abe:	0007851b          	sext.w	a0,a5
}
    80001ac2:	8082                	ret

0000000080001ac4 <vmprint>:
{
    80001ac4:	1101                	addi	sp,sp,-32
    80001ac6:	ec06                	sd	ra,24(sp)
    80001ac8:	e822                	sd	s0,16(sp)
    80001aca:	e426                	sd	s1,8(sp)
    80001acc:	1000                	addi	s0,sp,32
    80001ace:	84aa                	mv	s1,a0
  printk("root ");
    80001ad0:	00006517          	auipc	a0,0x6
    80001ad4:	6a850513          	addi	a0,a0,1704 # 80008178 <etext+0x178>
    80001ad8:	a33fe0ef          	jal	8000050a <printk>
  print_hex16((uint64)pt);
    80001adc:	8526                	mv	a0,s1
    80001ade:	cfeff0ef          	jal	80000fdc <print_hex16>
  printk("\n");
    80001ae2:	00006517          	auipc	a0,0x6
    80001ae6:	5b650513          	addi	a0,a0,1462 # 80008098 <etext+0x98>
    80001aea:	a21fe0ef          	jal	8000050a <printk>
  vmprint_walk(pt, 0, 0);
    80001aee:	4601                	li	a2,0
    80001af0:	4581                	li	a1,0
    80001af2:	8526                	mv	a0,s1
    80001af4:	d34ff0ef          	jal	80001028 <vmprint_walk>
}
    80001af8:	60e2                	ld	ra,24(sp)
    80001afa:	6442                	ld	s0,16(sp)
    80001afc:	64a2                	ld	s1,8(sp)
    80001afe:	6105                	addi	sp,sp,32
    80001b00:	8082                	ret

0000000080001b02 <vmstat_collect>:

void
vmstat_collect(pagetable_t pt, uint64 sz, struct vmstat *st)
{
    80001b02:	715d                	addi	sp,sp,-80
    80001b04:	e486                	sd	ra,72(sp)
    80001b06:	e0a2                	sd	s0,64(sp)
    80001b08:	f84a                	sd	s2,48(sp)
    80001b0a:	f44e                	sd	s3,40(sp)
    80001b0c:	f052                	sd	s4,32(sp)
    80001b0e:	ec56                	sd	s5,24(sp)
    80001b10:	e85a                	sd	s6,16(sp)
    80001b12:	0880                	addi	s0,sp,80
    80001b14:	89aa                	mv	s3,a0
    80001b16:	8ab2                	mv	s5,a2
  st->sz = sz;
    80001b18:	e20c                	sd	a1,0(a2)
  uint64 total_user_pages = PGROUNDUP(sz) / PGSIZE;
    80001b1a:	6785                	lui	a5,0x1
    80001b1c:	fff78713          	addi	a4,a5,-1 # fff <_entry-0x7ffff001>
    80001b20:	95ba                	add	a1,a1,a4
    80001b22:	00c5db13          	srli	s6,a1,0xc
  uint64 resident = 0;

  // Walk user virtual addresses below sz to count mapped user pages
  for (uint64 va = 0; va < PGROUNDUP(sz); va += PGSIZE) {
    80001b26:	7a7d                	lui	s4,0xfffff
    80001b28:	0145fa33          	and	s4,a1,s4
    80001b2c:	06f5e163          	bltu	a1,a5,80001b8e <vmstat_collect+0x8c>
    80001b30:	fc26                	sd	s1,56(sp)
    80001b32:	e45e                	sd	s7,8(sp)
    80001b34:	4481                	li	s1,0
  uint64 resident = 0;
    80001b36:	4901                	li	s2,0
  for (uint64 va = 0; va < PGROUNDUP(sz); va += PGSIZE) {
    80001b38:	6b85                	lui	s7,0x1
    80001b3a:	a039                	j	80001b48 <vmstat_collect+0x46>
    pte_t *pte = walk(pt, va, 0);
    if (pte != 0 && (*pte & PTE_V)) {
    80001b3c:	611c                	ld	a5,0(a0)
      resident++;
    80001b3e:	8b85                	andi	a5,a5,1
    80001b40:	993e                	add	s2,s2,a5
  for (uint64 va = 0; va < PGROUNDUP(sz); va += PGSIZE) {
    80001b42:	94de                	add	s1,s1,s7
    80001b44:	0144f963          	bgeu	s1,s4,80001b56 <vmstat_collect+0x54>
    pte_t *pte = walk(pt, va, 0);
    80001b48:	4601                	li	a2,0
    80001b4a:	85a6                	mv	a1,s1
    80001b4c:	854e                	mv	a0,s3
    80001b4e:	f18ff0ef          	jal	80001266 <walk>
    if (pte != 0 && (*pte & PTE_V)) {
    80001b52:	f56d                	bnez	a0,80001b3c <vmstat_collect+0x3a>
    80001b54:	b7fd                	j	80001b42 <vmstat_collect+0x40>
    80001b56:	74e2                	ld	s1,56(sp)
    80001b58:	6ba2                	ld	s7,8(sp)
    }
  }


  st->resident = resident;
    80001b5a:	012ab423          	sd	s2,8(s5) # fffffffffffff008 <end+0xffffffff7ffd9d48>
  st->lazy = total_user_pages - resident;
    80001b5e:	412b0b33          	sub	s6,s6,s2
    80001b62:	016ab823          	sd	s6,16(s5)
  st->ptpages = count_pt_pages(pt, 0);
    80001b66:	4581                	li	a1,0
    80001b68:	854e                	mv	a0,s3
    80001b6a:	c12ff0ef          	jal	80000f7c <count_pt_pages>
    80001b6e:	00aabc23          	sd	a0,24(s5)
  st->freepages = count_free_mem() / PGSIZE; // count_free_mem holds kmem.lock!
    80001b72:	fa9fe0ef          	jal	80000b1a <count_free_mem>
    80001b76:	8131                	srli	a0,a0,0xc
    80001b78:	02aab023          	sd	a0,32(s5)
}
    80001b7c:	60a6                	ld	ra,72(sp)
    80001b7e:	6406                	ld	s0,64(sp)
    80001b80:	7942                	ld	s2,48(sp)
    80001b82:	79a2                	ld	s3,40(sp)
    80001b84:	7a02                	ld	s4,32(sp)
    80001b86:	6ae2                	ld	s5,24(sp)
    80001b88:	6b42                	ld	s6,16(sp)
    80001b8a:	6161                	addi	sp,sp,80
    80001b8c:	8082                	ret
  uint64 resident = 0;
    80001b8e:	4901                	li	s2,0
    80001b90:	b7e9                	j	80001b5a <vmstat_collect+0x58>

0000000080001b92 <proc_mapstacks>:
// Allocate a page for each process's kernel stack.
// Map it high in memory, followed by an invalid
// guard page.
void
proc_mapstacks(pagetable_t kpgtbl)
{
    80001b92:	7139                	addi	sp,sp,-64
    80001b94:	fc06                	sd	ra,56(sp)
    80001b96:	f822                	sd	s0,48(sp)
    80001b98:	f426                	sd	s1,40(sp)
    80001b9a:	f04a                	sd	s2,32(sp)
    80001b9c:	ec4e                	sd	s3,24(sp)
    80001b9e:	e852                	sd	s4,16(sp)
    80001ba0:	e456                	sd	s5,8(sp)
    80001ba2:	e05a                	sd	s6,0(sp)
    80001ba4:	0080                	addi	s0,sp,64
    80001ba6:	8a2a                	mv	s4,a0
  struct proc *p;

  for (p = proc; p < &proc[NPROC]; p++) {
    80001ba8:	00012497          	auipc	s1,0x12
    80001bac:	33848493          	addi	s1,s1,824 # 80013ee0 <proc>
    char *pa = kalloc();
    if (pa == 0)
      panic("kalloc");
    uint64 va = KSTACK((int)(p - proc));
    80001bb0:	8b26                	mv	s6,s1
    80001bb2:	faaab937          	lui	s2,0xfaaab
    80001bb6:	aab90913          	addi	s2,s2,-1365 # fffffffffaaaaaab <end+0xffffffff7aa857eb>
    80001bba:	0932                	slli	s2,s2,0xc
    80001bbc:	aab90913          	addi	s2,s2,-1365
    80001bc0:	0932                	slli	s2,s2,0xc
    80001bc2:	aab90913          	addi	s2,s2,-1365
    80001bc6:	0932                	slli	s2,s2,0xc
    80001bc8:	aab90913          	addi	s2,s2,-1365
    80001bcc:	040009b7          	lui	s3,0x4000
    80001bd0:	19fd                	addi	s3,s3,-1 # 3ffffff <_entry-0x7c000001>
    80001bd2:	09b2                	slli	s3,s3,0xc
  for (p = proc; p < &proc[NPROC]; p++) {
    80001bd4:	00018a97          	auipc	s5,0x18
    80001bd8:	30ca8a93          	addi	s5,s5,780 # 80019ee0 <tickslock>
    char *pa = kalloc();
    80001bdc:	eeffe0ef          	jal	80000aca <kalloc>
    80001be0:	862a                	mv	a2,a0
    if (pa == 0)
    80001be2:	cd15                	beqz	a0,80001c1e <proc_mapstacks+0x8c>
    uint64 va = KSTACK((int)(p - proc));
    80001be4:	416485b3          	sub	a1,s1,s6
    80001be8:	859d                	srai	a1,a1,0x7
    80001bea:	032585b3          	mul	a1,a1,s2
    80001bee:	2585                	addiw	a1,a1,1
    80001bf0:	00d5959b          	slliw	a1,a1,0xd
    kvmmap(kpgtbl, va, (uint64)pa, PGSIZE, PTE_R | PTE_W);
    80001bf4:	4719                	li	a4,6
    80001bf6:	6685                	lui	a3,0x1
    80001bf8:	40b985b3          	sub	a1,s3,a1
    80001bfc:	8552                	mv	a0,s4
    80001bfe:	ff0ff0ef          	jal	800013ee <kvmmap>
  for (p = proc; p < &proc[NPROC]; p++) {
    80001c02:	18048493          	addi	s1,s1,384
    80001c06:	fd549be3          	bne	s1,s5,80001bdc <proc_mapstacks+0x4a>
  }
}
    80001c0a:	70e2                	ld	ra,56(sp)
    80001c0c:	7442                	ld	s0,48(sp)
    80001c0e:	74a2                	ld	s1,40(sp)
    80001c10:	7902                	ld	s2,32(sp)
    80001c12:	69e2                	ld	s3,24(sp)
    80001c14:	6a42                	ld	s4,16(sp)
    80001c16:	6aa2                	ld	s5,8(sp)
    80001c18:	6b02                	ld	s6,0(sp)
    80001c1a:	6121                	addi	sp,sp,64
    80001c1c:	8082                	ret
      panic("kalloc");
    80001c1e:	00006517          	auipc	a0,0x6
    80001c22:	56250513          	addi	a0,a0,1378 # 80008180 <etext+0x180>
    80001c26:	bcbfe0ef          	jal	800007f0 <panic>

0000000080001c2a <procinit>:

// initialize the proc table.
void
procinit(void)
{
    80001c2a:	7139                	addi	sp,sp,-64
    80001c2c:	fc06                	sd	ra,56(sp)
    80001c2e:	f822                	sd	s0,48(sp)
    80001c30:	f426                	sd	s1,40(sp)
    80001c32:	f04a                	sd	s2,32(sp)
    80001c34:	ec4e                	sd	s3,24(sp)
    80001c36:	e852                	sd	s4,16(sp)
    80001c38:	e456                	sd	s5,8(sp)
    80001c3a:	e05a                	sd	s6,0(sp)
    80001c3c:	0080                	addi	s0,sp,64
  struct proc *p;

  initlock(&pid_lock, "nextpid");
    80001c3e:	00006597          	auipc	a1,0x6
    80001c42:	54a58593          	addi	a1,a1,1354 # 80008188 <etext+0x188>
    80001c46:	00012517          	auipc	a0,0x12
    80001c4a:	e5a50513          	addi	a0,a0,-422 # 80013aa0 <pid_lock>
    80001c4e:	f0ffe0ef          	jal	80000b5c <initlock>
  initlock(&wait_lock, "wait_lock");
    80001c52:	00006597          	auipc	a1,0x6
    80001c56:	53e58593          	addi	a1,a1,1342 # 80008190 <etext+0x190>
    80001c5a:	00012517          	auipc	a0,0x12
    80001c5e:	e5e50513          	addi	a0,a0,-418 # 80013ab8 <wait_lock>
    80001c62:	efbfe0ef          	jal	80000b5c <initlock>
  //initlock(&mlfq_lock, "mlfq_lock");
  for (p = proc; p < &proc[NPROC]; p++) {
    80001c66:	00012497          	auipc	s1,0x12
    80001c6a:	27a48493          	addi	s1,s1,634 # 80013ee0 <proc>
    initlock(&p->lock, "proc");
    80001c6e:	00006b17          	auipc	s6,0x6
    80001c72:	532b0b13          	addi	s6,s6,1330 # 800081a0 <etext+0x1a0>
    p->state = UNUSED;
    p->kstack = KSTACK((int)(p - proc));
    80001c76:	8aa6                	mv	s5,s1
    80001c78:	faaab937          	lui	s2,0xfaaab
    80001c7c:	aab90913          	addi	s2,s2,-1365 # fffffffffaaaaaab <end+0xffffffff7aa857eb>
    80001c80:	0932                	slli	s2,s2,0xc
    80001c82:	aab90913          	addi	s2,s2,-1365
    80001c86:	0932                	slli	s2,s2,0xc
    80001c88:	aab90913          	addi	s2,s2,-1365
    80001c8c:	0932                	slli	s2,s2,0xc
    80001c8e:	aab90913          	addi	s2,s2,-1365
    80001c92:	040009b7          	lui	s3,0x4000
    80001c96:	19fd                	addi	s3,s3,-1 # 3ffffff <_entry-0x7c000001>
    80001c98:	09b2                	slli	s3,s3,0xc
  for (p = proc; p < &proc[NPROC]; p++) {
    80001c9a:	00018a17          	auipc	s4,0x18
    80001c9e:	246a0a13          	addi	s4,s4,582 # 80019ee0 <tickslock>
    initlock(&p->lock, "proc");
    80001ca2:	85da                	mv	a1,s6
    80001ca4:	8526                	mv	a0,s1
    80001ca6:	eb7fe0ef          	jal	80000b5c <initlock>
    p->state = UNUSED;
    80001caa:	0004ac23          	sw	zero,24(s1)
    p->kstack = KSTACK((int)(p - proc));
    80001cae:	415487b3          	sub	a5,s1,s5
    80001cb2:	879d                	srai	a5,a5,0x7
    80001cb4:	032787b3          	mul	a5,a5,s2
    80001cb8:	2785                	addiw	a5,a5,1
    80001cba:	00d7979b          	slliw	a5,a5,0xd
    80001cbe:	40f987b3          	sub	a5,s3,a5
    80001cc2:	e0bc                	sd	a5,64(s1)
  for (p = proc; p < &proc[NPROC]; p++) {
    80001cc4:	18048493          	addi	s1,s1,384
    80001cc8:	fd449de3          	bne	s1,s4,80001ca2 <procinit+0x78>
  }
}
    80001ccc:	70e2                	ld	ra,56(sp)
    80001cce:	7442                	ld	s0,48(sp)
    80001cd0:	74a2                	ld	s1,40(sp)
    80001cd2:	7902                	ld	s2,32(sp)
    80001cd4:	69e2                	ld	s3,24(sp)
    80001cd6:	6a42                	ld	s4,16(sp)
    80001cd8:	6aa2                	ld	s5,8(sp)
    80001cda:	6b02                	ld	s6,0(sp)
    80001cdc:	6121                	addi	sp,sp,64
    80001cde:	8082                	ret

0000000080001ce0 <cpuid>:
// Must be called with interrupts disabled,
// to prevent race with process being moved
// to a different CPU.
int
cpuid()
{
    80001ce0:	1141                	addi	sp,sp,-16
    80001ce2:	e422                	sd	s0,8(sp)
    80001ce4:	0800                	addi	s0,sp,16
  asm volatile("mv %0, tp" : "=r"(x));
    80001ce6:	8512                	mv	a0,tp
  int id = r_tp();
  return id;
}
    80001ce8:	2501                	sext.w	a0,a0
    80001cea:	6422                	ld	s0,8(sp)
    80001cec:	0141                	addi	sp,sp,16
    80001cee:	8082                	ret

0000000080001cf0 <mycpu>:

// Return this CPU's cpu struct.
// Interrupts must be disabled.
struct cpu *
mycpu(void)
{
    80001cf0:	1141                	addi	sp,sp,-16
    80001cf2:	e422                	sd	s0,8(sp)
    80001cf4:	0800                	addi	s0,sp,16
    80001cf6:	8792                	mv	a5,tp
  int id = cpuid();
  struct cpu *c = &cpus[id];
    80001cf8:	2781                	sext.w	a5,a5
    80001cfa:	079e                	slli	a5,a5,0x7
  return c;
}
    80001cfc:	00012517          	auipc	a0,0x12
    80001d00:	dd450513          	addi	a0,a0,-556 # 80013ad0 <cpus>
    80001d04:	953e                	add	a0,a0,a5
    80001d06:	6422                	ld	s0,8(sp)
    80001d08:	0141                	addi	sp,sp,16
    80001d0a:	8082                	ret

0000000080001d0c <myproc>:

// Return the current struct proc *, or zero if none.
struct proc *
myproc(void)
{
    80001d0c:	1101                	addi	sp,sp,-32
    80001d0e:	ec06                	sd	ra,24(sp)
    80001d10:	e822                	sd	s0,16(sp)
    80001d12:	e426                	sd	s1,8(sp)
    80001d14:	1000                	addi	s0,sp,32
  push_off();
    80001d16:	e87fe0ef          	jal	80000b9c <push_off>
    80001d1a:	8792                	mv	a5,tp
  struct cpu *c = mycpu();
  struct proc *p = c->proc;
    80001d1c:	2781                	sext.w	a5,a5
    80001d1e:	079e                	slli	a5,a5,0x7
    80001d20:	00012717          	auipc	a4,0x12
    80001d24:	d8070713          	addi	a4,a4,-640 # 80013aa0 <pid_lock>
    80001d28:	97ba                	add	a5,a5,a4
    80001d2a:	7b84                	ld	s1,48(a5)
  pop_off();
    80001d2c:	ee7fe0ef          	jal	80000c12 <pop_off>
  return p;
}
    80001d30:	8526                	mv	a0,s1
    80001d32:	60e2                	ld	ra,24(sp)
    80001d34:	6442                	ld	s0,16(sp)
    80001d36:	64a2                	ld	s1,8(sp)
    80001d38:	6105                	addi	sp,sp,32
    80001d3a:	8082                	ret

0000000080001d3c <forkret>:

// A fork child's very first scheduling by scheduler()
// will swtch to forkret.
void
forkret(void)
{
    80001d3c:	7179                	addi	sp,sp,-48
    80001d3e:	f406                	sd	ra,40(sp)
    80001d40:	f022                	sd	s0,32(sp)
    80001d42:	ec26                	sd	s1,24(sp)
    80001d44:	1800                	addi	s0,sp,48
  extern char userret[];
  static int first = 1;
  struct proc *p = myproc();
    80001d46:	fc7ff0ef          	jal	80001d0c <myproc>
    80001d4a:	84aa                	mv	s1,a0

  // Still holding p->lock from scheduler.
  release(&p->lock);
    80001d4c:	f13fe0ef          	jal	80000c5e <release>

  if (first) {
    80001d50:	0000a797          	auipc	a5,0xa
    80001d54:	be07a783          	lw	a5,-1056(a5) # 8000b930 <first.1>
    80001d58:	cb9d                	beqz	a5,80001d8e <forkret+0x52>
    first = 0;
    80001d5a:	0000a797          	auipc	a5,0xa
    80001d5e:	bc07ab23          	sw	zero,-1066(a5) # 8000b930 <first.1>

    // File system initialization must be run in the context of a
    // regular process (e.g., because it calls sleep), and thus cannot
    // be run from main().
    fsinit(ROOTDEV);
    80001d62:	4505                	li	a0,1
    80001d64:	308020ef          	jal	8000406c <fsinit>

    // We can invoke kexec() now that file system is initialized.
    // Put the return value (argc) of kexec into a0.
    p->trapframe->a0 = kexec("/init", (char *[]){"/init", 0});
    80001d68:	00006517          	auipc	a0,0x6
    80001d6c:	44050513          	addi	a0,a0,1088 # 800081a8 <etext+0x1a8>
    80001d70:	fca43823          	sd	a0,-48(s0)
    80001d74:	fc043c23          	sd	zero,-40(s0)
    80001d78:	fd040593          	addi	a1,s0,-48
    80001d7c:	548030ef          	jal	800052c4 <kexec>
    80001d80:	6cbc                	ld	a5,88(s1)
    80001d82:	fba8                	sd	a0,112(a5)
    if (p->trapframe->a0 == -1) {
    80001d84:	6cbc                	ld	a5,88(s1)
    80001d86:	7bb8                	ld	a4,112(a5)
    80001d88:	57fd                	li	a5,-1
    80001d8a:	02f70d63          	beq	a4,a5,80001dc4 <forkret+0x88>
      panic("exec");
    }
  }

  // return to user space, mimicing usertrap()'s return.
  prepare_return();
    80001d8e:	6d5000ef          	jal	80002c62 <prepare_return>
  uint64 satp = MAKE_SATP(p->pagetable);
    80001d92:	68a8                	ld	a0,80(s1)
    80001d94:	8131                	srli	a0,a0,0xc
  uint64 trampoline_userret = TRAMPOLINE + (userret - trampoline);
    80001d96:	04000737          	lui	a4,0x4000
    80001d9a:	177d                	addi	a4,a4,-1 # 3ffffff <_entry-0x7c000001>
    80001d9c:	0732                	slli	a4,a4,0xc
    80001d9e:	00005797          	auipc	a5,0x5
    80001da2:	2fe78793          	addi	a5,a5,766 # 8000709c <userret>
    80001da6:	00005697          	auipc	a3,0x5
    80001daa:	25a68693          	addi	a3,a3,602 # 80007000 <_trampoline>
    80001dae:	8f95                	sub	a5,a5,a3
    80001db0:	97ba                	add	a5,a5,a4
  ((void (*)(uint64))trampoline_userret)(satp);
    80001db2:	577d                	li	a4,-1
    80001db4:	177e                	slli	a4,a4,0x3f
    80001db6:	8d59                	or	a0,a0,a4
    80001db8:	9782                	jalr	a5
}
    80001dba:	70a2                	ld	ra,40(sp)
    80001dbc:	7402                	ld	s0,32(sp)
    80001dbe:	64e2                	ld	s1,24(sp)
    80001dc0:	6145                	addi	sp,sp,48
    80001dc2:	8082                	ret
      panic("exec");
    80001dc4:	00006517          	auipc	a0,0x6
    80001dc8:	3ec50513          	addi	a0,a0,1004 # 800081b0 <etext+0x1b0>
    80001dcc:	a25fe0ef          	jal	800007f0 <panic>

0000000080001dd0 <allocpid>:
{
    80001dd0:	1101                	addi	sp,sp,-32
    80001dd2:	ec06                	sd	ra,24(sp)
    80001dd4:	e822                	sd	s0,16(sp)
    80001dd6:	e426                	sd	s1,8(sp)
    80001dd8:	e04a                	sd	s2,0(sp)
    80001dda:	1000                	addi	s0,sp,32
  acquire(&pid_lock);
    80001ddc:	00012917          	auipc	s2,0x12
    80001de0:	cc490913          	addi	s2,s2,-828 # 80013aa0 <pid_lock>
    80001de4:	854a                	mv	a0,s2
    80001de6:	dedfe0ef          	jal	80000bd2 <acquire>
  pid = nextpid;
    80001dea:	0000a797          	auipc	a5,0xa
    80001dee:	b4a78793          	addi	a5,a5,-1206 # 8000b934 <nextpid>
    80001df2:	4384                	lw	s1,0(a5)
  nextpid = nextpid + 1;
    80001df4:	0014871b          	addiw	a4,s1,1
    80001df8:	c398                	sw	a4,0(a5)
  release(&pid_lock);
    80001dfa:	854a                	mv	a0,s2
    80001dfc:	e63fe0ef          	jal	80000c5e <release>
}
    80001e00:	8526                	mv	a0,s1
    80001e02:	60e2                	ld	ra,24(sp)
    80001e04:	6442                	ld	s0,16(sp)
    80001e06:	64a2                	ld	s1,8(sp)
    80001e08:	6902                	ld	s2,0(sp)
    80001e0a:	6105                	addi	sp,sp,32
    80001e0c:	8082                	ret

0000000080001e0e <proc_pagetable>:
{
    80001e0e:	1101                	addi	sp,sp,-32
    80001e10:	ec06                	sd	ra,24(sp)
    80001e12:	e822                	sd	s0,16(sp)
    80001e14:	e426                	sd	s1,8(sp)
    80001e16:	e04a                	sd	s2,0(sp)
    80001e18:	1000                	addi	s0,sp,32
    80001e1a:	892a                	mv	s2,a0
  pagetable = uvmcreate();
    80001e1c:	ec8ff0ef          	jal	800014e4 <uvmcreate>
    80001e20:	84aa                	mv	s1,a0
  if (pagetable == 0)
    80001e22:	cd05                	beqz	a0,80001e5a <proc_pagetable+0x4c>
  if (mappages(pagetable, TRAMPOLINE, PGSIZE, (uint64)trampoline,
    80001e24:	4729                	li	a4,10
    80001e26:	00005697          	auipc	a3,0x5
    80001e2a:	1da68693          	addi	a3,a3,474 # 80007000 <_trampoline>
    80001e2e:	6605                	lui	a2,0x1
    80001e30:	040005b7          	lui	a1,0x4000
    80001e34:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c000001>
    80001e36:	05b2                	slli	a1,a1,0xc
    80001e38:	d06ff0ef          	jal	8000133e <mappages>
    80001e3c:	02054663          	bltz	a0,80001e68 <proc_pagetable+0x5a>
  if (mappages(pagetable, TRAPFRAME, PGSIZE, (uint64)(p->trapframe),
    80001e40:	4719                	li	a4,6
    80001e42:	05893683          	ld	a3,88(s2)
    80001e46:	6605                	lui	a2,0x1
    80001e48:	020005b7          	lui	a1,0x2000
    80001e4c:	15fd                	addi	a1,a1,-1 # 1ffffff <_entry-0x7e000001>
    80001e4e:	05b6                	slli	a1,a1,0xd
    80001e50:	8526                	mv	a0,s1
    80001e52:	cecff0ef          	jal	8000133e <mappages>
    80001e56:	00054f63          	bltz	a0,80001e74 <proc_pagetable+0x66>
}
    80001e5a:	8526                	mv	a0,s1
    80001e5c:	60e2                	ld	ra,24(sp)
    80001e5e:	6442                	ld	s0,16(sp)
    80001e60:	64a2                	ld	s1,8(sp)
    80001e62:	6902                	ld	s2,0(sp)
    80001e64:	6105                	addi	sp,sp,32
    80001e66:	8082                	ret
    uvmfree(pagetable, 0);
    80001e68:	4581                	li	a1,0
    80001e6a:	8526                	mv	a0,s1
    80001e6c:	873ff0ef          	jal	800016de <uvmfree>
    return 0;
    80001e70:	4481                	li	s1,0
    80001e72:	b7e5                	j	80001e5a <proc_pagetable+0x4c>
    uvmunmap(pagetable, TRAMPOLINE, 1, 0);
    80001e74:	4681                	li	a3,0
    80001e76:	4605                	li	a2,1
    80001e78:	040005b7          	lui	a1,0x4000
    80001e7c:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c000001>
    80001e7e:	05b2                	slli	a1,a1,0xc
    80001e80:	8526                	mv	a0,s1
    80001e82:	e88ff0ef          	jal	8000150a <uvmunmap>
    uvmfree(pagetable, 0);
    80001e86:	4581                	li	a1,0
    80001e88:	8526                	mv	a0,s1
    80001e8a:	855ff0ef          	jal	800016de <uvmfree>
    return 0;
    80001e8e:	4481                	li	s1,0
    80001e90:	b7e9                	j	80001e5a <proc_pagetable+0x4c>

0000000080001e92 <proc_freepagetable>:
{
    80001e92:	1101                	addi	sp,sp,-32
    80001e94:	ec06                	sd	ra,24(sp)
    80001e96:	e822                	sd	s0,16(sp)
    80001e98:	e426                	sd	s1,8(sp)
    80001e9a:	e04a                	sd	s2,0(sp)
    80001e9c:	1000                	addi	s0,sp,32
    80001e9e:	84aa                	mv	s1,a0
    80001ea0:	892e                	mv	s2,a1
  uvmunmap(pagetable, TRAMPOLINE, 1, 0);
    80001ea2:	4681                	li	a3,0
    80001ea4:	4605                	li	a2,1
    80001ea6:	040005b7          	lui	a1,0x4000
    80001eaa:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c000001>
    80001eac:	05b2                	slli	a1,a1,0xc
    80001eae:	e5cff0ef          	jal	8000150a <uvmunmap>
  uvmunmap(pagetable, TRAPFRAME, 1, 0);
    80001eb2:	4681                	li	a3,0
    80001eb4:	4605                	li	a2,1
    80001eb6:	020005b7          	lui	a1,0x2000
    80001eba:	15fd                	addi	a1,a1,-1 # 1ffffff <_entry-0x7e000001>
    80001ebc:	05b6                	slli	a1,a1,0xd
    80001ebe:	8526                	mv	a0,s1
    80001ec0:	e4aff0ef          	jal	8000150a <uvmunmap>
  uvmfree(pagetable, sz);
    80001ec4:	85ca                	mv	a1,s2
    80001ec6:	8526                	mv	a0,s1
    80001ec8:	817ff0ef          	jal	800016de <uvmfree>
}
    80001ecc:	60e2                	ld	ra,24(sp)
    80001ece:	6442                	ld	s0,16(sp)
    80001ed0:	64a2                	ld	s1,8(sp)
    80001ed2:	6902                	ld	s2,0(sp)
    80001ed4:	6105                	addi	sp,sp,32
    80001ed6:	8082                	ret

0000000080001ed8 <freeproc>:
{
    80001ed8:	1101                	addi	sp,sp,-32
    80001eda:	ec06                	sd	ra,24(sp)
    80001edc:	e822                	sd	s0,16(sp)
    80001ede:	e426                	sd	s1,8(sp)
    80001ee0:	1000                	addi	s0,sp,32
    80001ee2:	84aa                	mv	s1,a0
  if (p->trapframe)
    80001ee4:	6d28                	ld	a0,88(a0)
    80001ee6:	c119                	beqz	a0,80001eec <freeproc+0x14>
    kfree((void *)p->trapframe);
    80001ee8:	b01fe0ef          	jal	800009e8 <kfree>
  p->trapframe = 0;
    80001eec:	0404bc23          	sd	zero,88(s1)
  if (p->pagetable)
    80001ef0:	68a8                	ld	a0,80(s1)
    80001ef2:	c501                	beqz	a0,80001efa <freeproc+0x22>
    proc_freepagetable(p->pagetable, p->sz);
    80001ef4:	64ac                	ld	a1,72(s1)
    80001ef6:	f9dff0ef          	jal	80001e92 <proc_freepagetable>
  p->pagetable = 0;
    80001efa:	0404b823          	sd	zero,80(s1)
  p->sz = 0;
    80001efe:	0404b423          	sd	zero,72(s1)
  p->pid = 0;
    80001f02:	0204a823          	sw	zero,48(s1)
  p->name[0] = 0;
    80001f06:	16048823          	sb	zero,368(s1)
  p->chan = 0;
    80001f0a:	0204b023          	sd	zero,32(s1)
  p->killed = 0;
    80001f0e:	0204a423          	sw	zero,40(s1)
  p->xstate = 0;
    80001f12:	0204a623          	sw	zero,44(s1)
  p->state = UNUSED;
    80001f16:	0004ac23          	sw	zero,24(s1)
}
    80001f1a:	60e2                	ld	ra,24(sp)
    80001f1c:	6442                	ld	s0,16(sp)
    80001f1e:	64a2                	ld	s1,8(sp)
    80001f20:	6105                	addi	sp,sp,32
    80001f22:	8082                	ret

0000000080001f24 <allocproc>:
{
    80001f24:	1101                	addi	sp,sp,-32
    80001f26:	ec06                	sd	ra,24(sp)
    80001f28:	e822                	sd	s0,16(sp)
    80001f2a:	e426                	sd	s1,8(sp)
    80001f2c:	e04a                	sd	s2,0(sp)
    80001f2e:	1000                	addi	s0,sp,32
  for (p = proc; p < &proc[NPROC]; p++) {
    80001f30:	00012497          	auipc	s1,0x12
    80001f34:	fb048493          	addi	s1,s1,-80 # 80013ee0 <proc>
    80001f38:	00018917          	auipc	s2,0x18
    80001f3c:	fa890913          	addi	s2,s2,-88 # 80019ee0 <tickslock>
    acquire(&p->lock);
    80001f40:	8526                	mv	a0,s1
    80001f42:	c91fe0ef          	jal	80000bd2 <acquire>
    if (p->state == UNUSED) {
    80001f46:	4c9c                	lw	a5,24(s1)
    80001f48:	cb91                	beqz	a5,80001f5c <allocproc+0x38>
      release(&p->lock);
    80001f4a:	8526                	mv	a0,s1
    80001f4c:	d13fe0ef          	jal	80000c5e <release>
  for (p = proc; p < &proc[NPROC]; p++) {
    80001f50:	18048493          	addi	s1,s1,384
    80001f54:	ff2496e3          	bne	s1,s2,80001f40 <allocproc+0x1c>
  return 0;
    80001f58:	4481                	li	s1,0
    80001f5a:	a08d                	j	80001fbc <allocproc+0x98>
  p->pid = allocpid();
    80001f5c:	e75ff0ef          	jal	80001dd0 <allocpid>
    80001f60:	d888                	sw	a0,48(s1)
  p->state = USED;
    80001f62:	4785                	li	a5,1
    80001f64:	cc9c                	sw	a5,24(s1)
  p->trace_mask = 0;
    80001f66:	1404ac23          	sw	zero,344(s1)
  p->level = 0;
    80001f6a:	1404ae23          	sw	zero,348(s1)
  p->ticks_used = 0;
    80001f6e:	1604a023          	sw	zero,352(s1)
  p->runticks = 0;
    80001f72:	1604a223          	sw	zero,356(s1)
  p->nsched = 0;
    80001f76:	1604a423          	sw	zero,360(s1)
  p->ctime = ticks;
    80001f7a:	0000a797          	auipc	a5,0xa
    80001f7e:	a067a783          	lw	a5,-1530(a5) # 8000b980 <ticks>
    80001f82:	16f4a623          	sw	a5,364(s1)
  if ((p->trapframe = (struct trapframe *)kalloc()) == 0) {
    80001f86:	b45fe0ef          	jal	80000aca <kalloc>
    80001f8a:	892a                	mv	s2,a0
    80001f8c:	eca8                	sd	a0,88(s1)
    80001f8e:	cd15                	beqz	a0,80001fca <allocproc+0xa6>
  p->pagetable = proc_pagetable(p);
    80001f90:	8526                	mv	a0,s1
    80001f92:	e7dff0ef          	jal	80001e0e <proc_pagetable>
    80001f96:	892a                	mv	s2,a0
    80001f98:	e8a8                	sd	a0,80(s1)
  if (p->pagetable == 0) {
    80001f9a:	c121                	beqz	a0,80001fda <allocproc+0xb6>
  memset(&p->context, 0, sizeof(p->context));
    80001f9c:	07000613          	li	a2,112
    80001fa0:	4581                	li	a1,0
    80001fa2:	06048513          	addi	a0,s1,96
    80001fa6:	cf1fe0ef          	jal	80000c96 <memset>
  p->context.ra = (uint64)forkret;
    80001faa:	00000797          	auipc	a5,0x0
    80001fae:	d9278793          	addi	a5,a5,-622 # 80001d3c <forkret>
    80001fb2:	f0bc                	sd	a5,96(s1)
  p->context.sp = p->kstack + PGSIZE;
    80001fb4:	60bc                	ld	a5,64(s1)
    80001fb6:	6705                	lui	a4,0x1
    80001fb8:	97ba                	add	a5,a5,a4
    80001fba:	f4bc                	sd	a5,104(s1)
}
    80001fbc:	8526                	mv	a0,s1
    80001fbe:	60e2                	ld	ra,24(sp)
    80001fc0:	6442                	ld	s0,16(sp)
    80001fc2:	64a2                	ld	s1,8(sp)
    80001fc4:	6902                	ld	s2,0(sp)
    80001fc6:	6105                	addi	sp,sp,32
    80001fc8:	8082                	ret
    freeproc(p);
    80001fca:	8526                	mv	a0,s1
    80001fcc:	f0dff0ef          	jal	80001ed8 <freeproc>
    release(&p->lock);
    80001fd0:	8526                	mv	a0,s1
    80001fd2:	c8dfe0ef          	jal	80000c5e <release>
    return 0;
    80001fd6:	84ca                	mv	s1,s2
    80001fd8:	b7d5                	j	80001fbc <allocproc+0x98>
    freeproc(p);
    80001fda:	8526                	mv	a0,s1
    80001fdc:	efdff0ef          	jal	80001ed8 <freeproc>
    release(&p->lock);
    80001fe0:	8526                	mv	a0,s1
    80001fe2:	c7dfe0ef          	jal	80000c5e <release>
    return 0;
    80001fe6:	84ca                	mv	s1,s2
    80001fe8:	bfd1                	j	80001fbc <allocproc+0x98>

0000000080001fea <userinit>:
{
    80001fea:	1101                	addi	sp,sp,-32
    80001fec:	ec06                	sd	ra,24(sp)
    80001fee:	e822                	sd	s0,16(sp)
    80001ff0:	e426                	sd	s1,8(sp)
    80001ff2:	1000                	addi	s0,sp,32
  p = allocproc();
    80001ff4:	f31ff0ef          	jal	80001f24 <allocproc>
    80001ff8:	84aa                	mv	s1,a0
  initproc = p;
    80001ffa:	0000a797          	auipc	a5,0xa
    80001ffe:	96a7bf23          	sd	a0,-1666(a5) # 8000b978 <initproc>
  p->cwd = namei("/");
    80002002:	00006517          	auipc	a0,0x6
    80002006:	1b650513          	addi	a0,a0,438 # 800081b8 <etext+0x1b8>
    8000200a:	59a020ef          	jal	800045a4 <namei>
    8000200e:	14a4b823          	sd	a0,336(s1)
  p->state = RUNNABLE;
    80002012:	478d                	li	a5,3
    80002014:	cc9c                	sw	a5,24(s1)
  release(&p->lock);
    80002016:	8526                	mv	a0,s1
    80002018:	c47fe0ef          	jal	80000c5e <release>
}
    8000201c:	60e2                	ld	ra,24(sp)
    8000201e:	6442                	ld	s0,16(sp)
    80002020:	64a2                	ld	s1,8(sp)
    80002022:	6105                	addi	sp,sp,32
    80002024:	8082                	ret

0000000080002026 <growproc>:
{
    80002026:	1101                	addi	sp,sp,-32
    80002028:	ec06                	sd	ra,24(sp)
    8000202a:	e822                	sd	s0,16(sp)
    8000202c:	e426                	sd	s1,8(sp)
    8000202e:	e04a                	sd	s2,0(sp)
    80002030:	1000                	addi	s0,sp,32
    80002032:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80002034:	cd9ff0ef          	jal	80001d0c <myproc>
    80002038:	892a                	mv	s2,a0
  sz = p->sz;
    8000203a:	652c                	ld	a1,72(a0)
  if (n > 0) {
    8000203c:	02905963          	blez	s1,8000206e <growproc+0x48>
    if (sz + n > TRAPFRAME) {
    80002040:	00b48633          	add	a2,s1,a1
    80002044:	020007b7          	lui	a5,0x2000
    80002048:	17fd                	addi	a5,a5,-1 # 1ffffff <_entry-0x7e000001>
    8000204a:	07b6                	slli	a5,a5,0xd
    8000204c:	02c7ea63          	bltu	a5,a2,80002080 <growproc+0x5a>
    if ((sz = uvmalloc(p->pagetable, sz, sz + n, PTE_W)) == 0) {
    80002050:	4691                	li	a3,4
    80002052:	6928                	ld	a0,80(a0)
    80002054:	d84ff0ef          	jal	800015d8 <uvmalloc>
    80002058:	85aa                	mv	a1,a0
    8000205a:	c50d                	beqz	a0,80002084 <growproc+0x5e>
  p->sz = sz;
    8000205c:	04b93423          	sd	a1,72(s2)
  return 0;
    80002060:	4501                	li	a0,0
}
    80002062:	60e2                	ld	ra,24(sp)
    80002064:	6442                	ld	s0,16(sp)
    80002066:	64a2                	ld	s1,8(sp)
    80002068:	6902                	ld	s2,0(sp)
    8000206a:	6105                	addi	sp,sp,32
    8000206c:	8082                	ret
  } else if (n < 0) {
    8000206e:	fe04d7e3          	bgez	s1,8000205c <growproc+0x36>
    sz = uvmdealloc(p->pagetable, sz, sz + n);
    80002072:	00b48633          	add	a2,s1,a1
    80002076:	6928                	ld	a0,80(a0)
    80002078:	d1cff0ef          	jal	80001594 <uvmdealloc>
    8000207c:	85aa                	mv	a1,a0
    8000207e:	bff9                	j	8000205c <growproc+0x36>
      return -1;
    80002080:	557d                	li	a0,-1
    80002082:	b7c5                	j	80002062 <growproc+0x3c>
      return -1;
    80002084:	557d                	li	a0,-1
    80002086:	bff1                	j	80002062 <growproc+0x3c>

0000000080002088 <kfork>:
{
    80002088:	7139                	addi	sp,sp,-64
    8000208a:	fc06                	sd	ra,56(sp)
    8000208c:	f822                	sd	s0,48(sp)
    8000208e:	f04a                	sd	s2,32(sp)
    80002090:	e456                	sd	s5,8(sp)
    80002092:	0080                	addi	s0,sp,64
  struct proc *p = myproc();
    80002094:	c79ff0ef          	jal	80001d0c <myproc>
    80002098:	8aaa                	mv	s5,a0
  if ((np = allocproc()) == 0) {
    8000209a:	e8bff0ef          	jal	80001f24 <allocproc>
    8000209e:	0e050e63          	beqz	a0,8000219a <kfork+0x112>
    800020a2:	ec4e                	sd	s3,24(sp)
    800020a4:	89aa                	mv	s3,a0
  if (uvmcopy(p->pagetable, np->pagetable, p->sz) < 0) {
    800020a6:	048ab603          	ld	a2,72(s5)
    800020aa:	692c                	ld	a1,80(a0)
    800020ac:	050ab503          	ld	a0,80(s5)
    800020b0:	e60ff0ef          	jal	80001710 <uvmcopy>
    800020b4:	04054e63          	bltz	a0,80002110 <kfork+0x88>
    800020b8:	f426                	sd	s1,40(sp)
    800020ba:	e852                	sd	s4,16(sp)
  np->sz = p->sz;
    800020bc:	048ab783          	ld	a5,72(s5)
    800020c0:	04f9b423          	sd	a5,72(s3)
  np->trace_mask = p->trace_mask; //inherit tracking
    800020c4:	158aa783          	lw	a5,344(s5)
    800020c8:	14f9ac23          	sw	a5,344(s3)
  *(np->trapframe) = *(p->trapframe);
    800020cc:	058ab683          	ld	a3,88(s5)
    800020d0:	87b6                	mv	a5,a3
    800020d2:	0589b703          	ld	a4,88(s3)
    800020d6:	12068693          	addi	a3,a3,288
    800020da:	0007b803          	ld	a6,0(a5)
    800020de:	6788                	ld	a0,8(a5)
    800020e0:	6b8c                	ld	a1,16(a5)
    800020e2:	6f90                	ld	a2,24(a5)
    800020e4:	01073023          	sd	a6,0(a4) # 1000 <_entry-0x7ffff000>
    800020e8:	e708                	sd	a0,8(a4)
    800020ea:	eb0c                	sd	a1,16(a4)
    800020ec:	ef10                	sd	a2,24(a4)
    800020ee:	02078793          	addi	a5,a5,32
    800020f2:	02070713          	addi	a4,a4,32
    800020f6:	fed792e3          	bne	a5,a3,800020da <kfork+0x52>
  np->trapframe->a0 = 0;
    800020fa:	0589b783          	ld	a5,88(s3)
    800020fe:	0607b823          	sd	zero,112(a5)
  for (i = 0; i < NOFILE; i++)
    80002102:	0d0a8493          	addi	s1,s5,208
    80002106:	0d098913          	addi	s2,s3,208
    8000210a:	150a8a13          	addi	s4,s5,336
    8000210e:	a831                	j	8000212a <kfork+0xa2>
    freeproc(np);
    80002110:	854e                	mv	a0,s3
    80002112:	dc7ff0ef          	jal	80001ed8 <freeproc>
    release(&np->lock);
    80002116:	854e                	mv	a0,s3
    80002118:	b47fe0ef          	jal	80000c5e <release>
    return -1;
    8000211c:	597d                	li	s2,-1
    8000211e:	69e2                	ld	s3,24(sp)
    80002120:	a0b5                	j	8000218c <kfork+0x104>
  for (i = 0; i < NOFILE; i++)
    80002122:	04a1                	addi	s1,s1,8
    80002124:	0921                	addi	s2,s2,8
    80002126:	01448963          	beq	s1,s4,80002138 <kfork+0xb0>
    if (p->ofile[i])
    8000212a:	6088                	ld	a0,0(s1)
    8000212c:	d97d                	beqz	a0,80002122 <kfork+0x9a>
      np->ofile[i] = filedup(p->ofile[i]);
    8000212e:	2b1020ef          	jal	80004bde <filedup>
    80002132:	00a93023          	sd	a0,0(s2)
    80002136:	b7f5                	j	80002122 <kfork+0x9a>
  np->cwd = idup(p->cwd);
    80002138:	150ab503          	ld	a0,336(s5)
    8000213c:	3bf010ef          	jal	80003cfa <idup>
    80002140:	14a9b823          	sd	a0,336(s3)
  safestrcpy(np->name, p->name, sizeof(p->name));
    80002144:	4641                	li	a2,16
    80002146:	170a8593          	addi	a1,s5,368
    8000214a:	17098513          	addi	a0,s3,368
    8000214e:	c87fe0ef          	jal	80000dd4 <safestrcpy>
  pid = np->pid;
    80002152:	0309a903          	lw	s2,48(s3)
  release(&np->lock);
    80002156:	854e                	mv	a0,s3
    80002158:	b07fe0ef          	jal	80000c5e <release>
  acquire(&wait_lock);
    8000215c:	00012497          	auipc	s1,0x12
    80002160:	95c48493          	addi	s1,s1,-1700 # 80013ab8 <wait_lock>
    80002164:	8526                	mv	a0,s1
    80002166:	a6dfe0ef          	jal	80000bd2 <acquire>
  np->parent = p;
    8000216a:	0359bc23          	sd	s5,56(s3)
  release(&wait_lock);
    8000216e:	8526                	mv	a0,s1
    80002170:	aeffe0ef          	jal	80000c5e <release>
  acquire(&np->lock);
    80002174:	854e                	mv	a0,s3
    80002176:	a5dfe0ef          	jal	80000bd2 <acquire>
  np->state = RUNNABLE;
    8000217a:	478d                	li	a5,3
    8000217c:	00f9ac23          	sw	a5,24(s3)
  release(&np->lock);
    80002180:	854e                	mv	a0,s3
    80002182:	addfe0ef          	jal	80000c5e <release>
  return pid;
    80002186:	74a2                	ld	s1,40(sp)
    80002188:	69e2                	ld	s3,24(sp)
    8000218a:	6a42                	ld	s4,16(sp)
}
    8000218c:	854a                	mv	a0,s2
    8000218e:	70e2                	ld	ra,56(sp)
    80002190:	7442                	ld	s0,48(sp)
    80002192:	7902                	ld	s2,32(sp)
    80002194:	6aa2                	ld	s5,8(sp)
    80002196:	6121                	addi	sp,sp,64
    80002198:	8082                	ret
    return -1;
    8000219a:	597d                	li	s2,-1
    8000219c:	bfc5                	j	8000218c <kfork+0x104>

000000008000219e <scheduler>:
{
    8000219e:	7119                	addi	sp,sp,-128
    800021a0:	fc86                	sd	ra,120(sp)
    800021a2:	f8a2                	sd	s0,112(sp)
    800021a4:	f4a6                	sd	s1,104(sp)
    800021a6:	f0ca                	sd	s2,96(sp)
    800021a8:	ecce                	sd	s3,88(sp)
    800021aa:	e8d2                	sd	s4,80(sp)
    800021ac:	e4d6                	sd	s5,72(sp)
    800021ae:	e0da                	sd	s6,64(sp)
    800021b0:	fc5e                	sd	s7,56(sp)
    800021b2:	f862                	sd	s8,48(sp)
    800021b4:	f466                	sd	s9,40(sp)
    800021b6:	f06a                	sd	s10,32(sp)
    800021b8:	ec6e                	sd	s11,24(sp)
    800021ba:	0100                	addi	s0,sp,128
    800021bc:	8792                	mv	a5,tp
  int id = r_tp();
    800021be:	2781                	sext.w	a5,a5
  c->proc = 0;
    800021c0:	00779693          	slli	a3,a5,0x7
    800021c4:	00012717          	auipc	a4,0x12
    800021c8:	8dc70713          	addi	a4,a4,-1828 # 80013aa0 <pid_lock>
    800021cc:	9736                	add	a4,a4,a3
    800021ce:	02073823          	sd	zero,48(a4)
          swtch(&c->context, &p->context);
    800021d2:	00012717          	auipc	a4,0x12
    800021d6:	90670713          	addi	a4,a4,-1786 # 80013ad8 <cpus+0x8>
    800021da:	9736                	add	a4,a4,a3
    800021dc:	f8e43423          	sd	a4,-120(s0)
        p = &proc[idx];
    800021e0:	00012b17          	auipc	s6,0x12
    800021e4:	d00b0b13          	addi	s6,s6,-768 # 80013ee0 <proc>
        if (p->state == RUNNABLE && p->level == lvl) {
    800021e8:	4c0d                	li	s8,3
          mlfq_cursor[lvl] = (idx + 1) % NPROC;
    800021ea:	00012d97          	auipc	s11,0x12
    800021ee:	8b6d8d93          	addi	s11,s11,-1866 # 80013aa0 <pid_lock>
          c->proc = p;
    800021f2:	00dd87b3          	add	a5,s11,a3
    800021f6:	f8f43023          	sd	a5,-128(s0)
    800021fa:	a871                	j	80002296 <scheduler+0xf8>
        release(&p->lock);
    800021fc:	8556                	mv	a0,s5
    800021fe:	a61fe0ef          	jal	80000c5e <release>
      for (int i = 0; i < NPROC; i++) {
    80002202:	2985                	addiw	s3,s3,1
    80002204:	0b798763          	beq	s3,s7,800022b2 <scheduler+0x114>
        int idx = (start + i) % NPROC;
    80002208:	41f9d79b          	sraiw	a5,s3,0x1f
    8000220c:	01a7d79b          	srliw	a5,a5,0x1a
    80002210:	013784bb          	addw	s1,a5,s3
    80002214:	03f4f493          	andi	s1,s1,63
    80002218:	9c9d                	subw	s1,s1,a5
    8000221a:	00048a1b          	sext.w	s4,s1
        p = &proc[idx];
    8000221e:	001a1913          	slli	s2,s4,0x1
    80002222:	9952                	add	s2,s2,s4
    80002224:	091e                	slli	s2,s2,0x7
    80002226:	012b0ab3          	add	s5,s6,s2
        acquire(&p->lock);
    8000222a:	8556                	mv	a0,s5
    8000222c:	9a7fe0ef          	jal	80000bd2 <acquire>
        if (p->state == RUNNABLE && p->level == lvl) {
    80002230:	018aa783          	lw	a5,24(s5)
    80002234:	fd8794e3          	bne	a5,s8,800021fc <scheduler+0x5e>
    80002238:	15caa783          	lw	a5,348(s5)
    8000223c:	fd9790e3          	bne	a5,s9,800021fc <scheduler+0x5e>
          mlfq_cursor[lvl] = (idx + 1) % NPROC;
    80002240:	0c8a                	slli	s9,s9,0x2
    80002242:	9cee                	add	s9,s9,s11
    80002244:	2485                	addiw	s1,s1,1
    80002246:	41f4d71b          	sraiw	a4,s1,0x1f
    8000224a:	01a7571b          	srliw	a4,a4,0x1a
    8000224e:	9cb9                	addw	s1,s1,a4
    80002250:	03f4f793          	andi	a5,s1,63
    80002254:	9f99                	subw	a5,a5,a4
    80002256:	42fca823          	sw	a5,1072(s9)
          p->state = RUNNING;
    8000225a:	4691                	li	a3,4
    8000225c:	00daac23          	sw	a3,24(s5)
          p->nsched++;
    80002260:	168aa783          	lw	a5,360(s5)
    80002264:	2785                	addiw	a5,a5,1
    80002266:	16faa423          	sw	a5,360(s5)
          c->proc = p;
    8000226a:	f8043483          	ld	s1,-128(s0)
    8000226e:	0354b823          	sd	s5,48(s1)
          swtch(&c->context, &p->context);
    80002272:	06090593          	addi	a1,s2,96
    80002276:	95da                	add	a1,a1,s6
    80002278:	f8843503          	ld	a0,-120(s0)
    8000227c:	141000ef          	jal	80002bbc <swtch>
    80002280:	8792                	mv	a5,tp
          mycpu()->intena = 0;
    80002282:	2781                	sext.w	a5,a5
    80002284:	079e                	slli	a5,a5,0x7
    80002286:	97ee                	add	a5,a5,s11
    80002288:	0a07a623          	sw	zero,172(a5)
          c->proc = 0;
    8000228c:	0204b823          	sd	zero,48(s1)
          release(&p->lock);
    80002290:	8556                	mv	a0,s5
    80002292:	9cdfe0ef          	jal	80000c5e <release>
  __asm__ __volatile__("csrs sstatus, %0" ::"rK"(x) : "memory");
    80002296:	10016073          	csrsi	sstatus,2
  __asm__ __volatile__("csrc sstatus, %0" ::"rK"(x) : "memory");
    8000229a:	10017073          	csrci	sstatus,2
    for (int lvl = 0; lvl < 4; lvl++) {
    8000229e:	00012d17          	auipc	s10,0x12
    800022a2:	c32d0d13          	addi	s10,s10,-974 # 80013ed0 <mlfq_cursor>
    800022a6:	4c81                	li	s9,0
      for (int i = 0; i < NPROC; i++) {
    800022a8:	000d2983          	lw	s3,0(s10)
    800022ac:	04098b9b          	addiw	s7,s3,64
    800022b0:	bfa1                	j	80002208 <scheduler+0x6a>
    for (int lvl = 0; lvl < 4; lvl++) {
    800022b2:	2c85                	addiw	s9,s9,1
    800022b4:	0d11                	addi	s10,s10,4
    800022b6:	4791                	li	a5,4
    800022b8:	fefc98e3          	bne	s9,a5,800022a8 <scheduler+0x10a>
    { asm volatile("wfi"); }
    800022bc:	10500073          	wfi
    800022c0:	bfd9                	j	80002296 <scheduler+0xf8>

00000000800022c2 <sched>:
{
    800022c2:	7179                	addi	sp,sp,-48
    800022c4:	f406                	sd	ra,40(sp)
    800022c6:	f022                	sd	s0,32(sp)
    800022c8:	ec26                	sd	s1,24(sp)
    800022ca:	e84a                	sd	s2,16(sp)
    800022cc:	e44e                	sd	s3,8(sp)
    800022ce:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    800022d0:	a3dff0ef          	jal	80001d0c <myproc>
    800022d4:	84aa                	mv	s1,a0
  if (!holding(&p->lock))
    800022d6:	89dfe0ef          	jal	80000b72 <holding>
    800022da:	c92d                	beqz	a0,8000234c <sched+0x8a>
  asm volatile("mv %0, tp" : "=r"(x));
    800022dc:	8792                	mv	a5,tp
  if (mycpu()->noff != 1)
    800022de:	2781                	sext.w	a5,a5
    800022e0:	079e                	slli	a5,a5,0x7
    800022e2:	00011717          	auipc	a4,0x11
    800022e6:	7be70713          	addi	a4,a4,1982 # 80013aa0 <pid_lock>
    800022ea:	97ba                	add	a5,a5,a4
    800022ec:	0a87a703          	lw	a4,168(a5)
    800022f0:	4785                	li	a5,1
    800022f2:	06f71363          	bne	a4,a5,80002358 <sched+0x96>
  if (p->state == RUNNING)
    800022f6:	4c98                	lw	a4,24(s1)
    800022f8:	4791                	li	a5,4
    800022fa:	06f70563          	beq	a4,a5,80002364 <sched+0xa2>
  asm volatile("csrr %0, sstatus" : "=r"(x));
    800022fe:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80002302:	8b89                	andi	a5,a5,2
  if (intr_get())
    80002304:	e7b5                	bnez	a5,80002370 <sched+0xae>
  asm volatile("mv %0, tp" : "=r"(x));
    80002306:	8792                	mv	a5,tp
  intena = mycpu()->intena;
    80002308:	00011917          	auipc	s2,0x11
    8000230c:	79890913          	addi	s2,s2,1944 # 80013aa0 <pid_lock>
    80002310:	2781                	sext.w	a5,a5
    80002312:	079e                	slli	a5,a5,0x7
    80002314:	97ca                	add	a5,a5,s2
    80002316:	0ac7a983          	lw	s3,172(a5)
    8000231a:	8792                	mv	a5,tp
  swtch(&p->context, &mycpu()->context);
    8000231c:	2781                	sext.w	a5,a5
    8000231e:	079e                	slli	a5,a5,0x7
    80002320:	00011597          	auipc	a1,0x11
    80002324:	7b858593          	addi	a1,a1,1976 # 80013ad8 <cpus+0x8>
    80002328:	95be                	add	a1,a1,a5
    8000232a:	06048513          	addi	a0,s1,96
    8000232e:	08f000ef          	jal	80002bbc <swtch>
    80002332:	8792                	mv	a5,tp
  mycpu()->intena = intena;
    80002334:	2781                	sext.w	a5,a5
    80002336:	079e                	slli	a5,a5,0x7
    80002338:	993e                	add	s2,s2,a5
    8000233a:	0b392623          	sw	s3,172(s2)
}
    8000233e:	70a2                	ld	ra,40(sp)
    80002340:	7402                	ld	s0,32(sp)
    80002342:	64e2                	ld	s1,24(sp)
    80002344:	6942                	ld	s2,16(sp)
    80002346:	69a2                	ld	s3,8(sp)
    80002348:	6145                	addi	sp,sp,48
    8000234a:	8082                	ret
    panic("sched p->lock");
    8000234c:	00006517          	auipc	a0,0x6
    80002350:	e7450513          	addi	a0,a0,-396 # 800081c0 <etext+0x1c0>
    80002354:	c9cfe0ef          	jal	800007f0 <panic>
    panic("sched locks");
    80002358:	00006517          	auipc	a0,0x6
    8000235c:	e7850513          	addi	a0,a0,-392 # 800081d0 <etext+0x1d0>
    80002360:	c90fe0ef          	jal	800007f0 <panic>
    panic("sched RUNNING");
    80002364:	00006517          	auipc	a0,0x6
    80002368:	e7c50513          	addi	a0,a0,-388 # 800081e0 <etext+0x1e0>
    8000236c:	c84fe0ef          	jal	800007f0 <panic>
    panic("sched interruptible");
    80002370:	00006517          	auipc	a0,0x6
    80002374:	e8050513          	addi	a0,a0,-384 # 800081f0 <etext+0x1f0>
    80002378:	c78fe0ef          	jal	800007f0 <panic>

000000008000237c <yield>:
{
    8000237c:	1101                	addi	sp,sp,-32
    8000237e:	ec06                	sd	ra,24(sp)
    80002380:	e822                	sd	s0,16(sp)
    80002382:	e426                	sd	s1,8(sp)
    80002384:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    80002386:	987ff0ef          	jal	80001d0c <myproc>
    8000238a:	84aa                	mv	s1,a0
  acquire(&p->lock);
    8000238c:	847fe0ef          	jal	80000bd2 <acquire>
  p->state = RUNNABLE;
    80002390:	478d                	li	a5,3
    80002392:	cc9c                	sw	a5,24(s1)
  sched();
    80002394:	f2fff0ef          	jal	800022c2 <sched>
  release(&p->lock);
    80002398:	8526                	mv	a0,s1
    8000239a:	8c5fe0ef          	jal	80000c5e <release>
}
    8000239e:	60e2                	ld	ra,24(sp)
    800023a0:	6442                	ld	s0,16(sp)
    800023a2:	64a2                	ld	s1,8(sp)
    800023a4:	6105                	addi	sp,sp,32
    800023a6:	8082                	ret

00000000800023a8 <sleep_prepare>:

// Register current process as waiting for wakeups on chan.
void
sleep_prepare(void *chan)
{
    800023a8:	1101                	addi	sp,sp,-32
    800023aa:	ec06                	sd	ra,24(sp)
    800023ac:	e822                	sd	s0,16(sp)
    800023ae:	e426                	sd	s1,8(sp)
    800023b0:	e04a                	sd	s2,0(sp)
    800023b2:	1000                	addi	s0,sp,32
    800023b4:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    800023b6:	957ff0ef          	jal	80001d0c <myproc>
    800023ba:	892a                	mv	s2,a0

  acquire(&p->lock);
    800023bc:	817fe0ef          	jal	80000bd2 <acquire>
  if (chan == 0)
    800023c0:	cc81                	beqz	s1,800023d8 <sleep_prepare+0x30>
    panic("sleep_prepare: zero chan");
  p->chan = chan;
    800023c2:	02993023          	sd	s1,32(s2)
  release(&p->lock);
    800023c6:	854a                	mv	a0,s2
    800023c8:	897fe0ef          	jal	80000c5e <release>
}
    800023cc:	60e2                	ld	ra,24(sp)
    800023ce:	6442                	ld	s0,16(sp)
    800023d0:	64a2                	ld	s1,8(sp)
    800023d2:	6902                	ld	s2,0(sp)
    800023d4:	6105                	addi	sp,sp,32
    800023d6:	8082                	ret
    panic("sleep_prepare: zero chan");
    800023d8:	00006517          	auipc	a0,0x6
    800023dc:	e3050513          	addi	a0,a0,-464 # 80008208 <etext+0x208>
    800023e0:	c10fe0ef          	jal	800007f0 <panic>

00000000800023e4 <sleep>:
// Put the thread to sleep.  Assumes sleep_prepare() was called before.
// If the channel registered by sleep_prepare() has been woken up in
// the meantime, do not go to sleep, and instead return immediately.
void
sleep(void)
{
    800023e4:	1101                	addi	sp,sp,-32
    800023e6:	ec06                	sd	ra,24(sp)
    800023e8:	e822                	sd	s0,16(sp)
    800023ea:	e426                	sd	s1,8(sp)
    800023ec:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    800023ee:	91fff0ef          	jal	80001d0c <myproc>
    800023f2:	84aa                	mv	s1,a0

  acquire(&p->lock);
    800023f4:	fdefe0ef          	jal	80000bd2 <acquire>
  if (p->chan != 0) {
    800023f8:	709c                	ld	a5,32(s1)
    800023fa:	c789                	beqz	a5,80002404 <sleep+0x20>
    p->state = SLEEPING;
    800023fc:	4789                	li	a5,2
    800023fe:	cc9c                	sw	a5,24(s1)
    sched();
    80002400:	ec3ff0ef          	jal	800022c2 <sched>
  }
  release(&p->lock);
    80002404:	8526                	mv	a0,s1
    80002406:	859fe0ef          	jal	80000c5e <release>
}
    8000240a:	60e2                	ld	ra,24(sp)
    8000240c:	6442                	ld	s0,16(sp)
    8000240e:	64a2                	ld	s1,8(sp)
    80002410:	6105                	addi	sp,sp,32
    80002412:	8082                	ret

0000000080002414 <wakeup>:

// Wake up all processes sleeping on channel chan.
void
wakeup(void *chan)
{
    80002414:	7139                	addi	sp,sp,-64
    80002416:	fc06                	sd	ra,56(sp)
    80002418:	f822                	sd	s0,48(sp)
    8000241a:	f426                	sd	s1,40(sp)
    8000241c:	f04a                	sd	s2,32(sp)
    8000241e:	ec4e                	sd	s3,24(sp)
    80002420:	e852                	sd	s4,16(sp)
    80002422:	e456                	sd	s5,8(sp)
    80002424:	0080                	addi	s0,sp,64
    80002426:	892a                	mv	s2,a0
  struct proc *p;

  for (p = proc; p < &proc[NPROC]; p++) {
    80002428:	00012497          	auipc	s1,0x12
    8000242c:	ab848493          	addi	s1,s1,-1352 # 80013ee0 <proc>
      // signal that the wakeup happened by clearing p->chan.
      p->chan = 0;

      // If this waiting process has gotten so far as to actually
      // go to sleep, also set it back to RUNNING.
      if (p->state == SLEEPING) {
    80002430:	4a09                	li	s4,2
        p->state = RUNNABLE;
    80002432:	4a8d                	li	s5,3
  for (p = proc; p < &proc[NPROC]; p++) {
    80002434:	00018997          	auipc	s3,0x18
    80002438:	aac98993          	addi	s3,s3,-1364 # 80019ee0 <tickslock>
    8000243c:	a801                	j	8000244c <wakeup+0x38>
      }
    }
    release(&p->lock);
    8000243e:	8526                	mv	a0,s1
    80002440:	81ffe0ef          	jal	80000c5e <release>
  for (p = proc; p < &proc[NPROC]; p++) {
    80002444:	18048493          	addi	s1,s1,384
    80002448:	03348063          	beq	s1,s3,80002468 <wakeup+0x54>
    acquire(&p->lock);
    8000244c:	8526                	mv	a0,s1
    8000244e:	f84fe0ef          	jal	80000bd2 <acquire>
    if (p->chan == chan) {
    80002452:	709c                	ld	a5,32(s1)
    80002454:	ff2795e3          	bne	a5,s2,8000243e <wakeup+0x2a>
      p->chan = 0;
    80002458:	0204b023          	sd	zero,32(s1)
      if (p->state == SLEEPING) {
    8000245c:	4c9c                	lw	a5,24(s1)
    8000245e:	ff4790e3          	bne	a5,s4,8000243e <wakeup+0x2a>
        p->state = RUNNABLE;
    80002462:	0154ac23          	sw	s5,24(s1)
    80002466:	bfe1                	j	8000243e <wakeup+0x2a>
  }
}
    80002468:	70e2                	ld	ra,56(sp)
    8000246a:	7442                	ld	s0,48(sp)
    8000246c:	74a2                	ld	s1,40(sp)
    8000246e:	7902                	ld	s2,32(sp)
    80002470:	69e2                	ld	s3,24(sp)
    80002472:	6a42                	ld	s4,16(sp)
    80002474:	6aa2                	ld	s5,8(sp)
    80002476:	6121                	addi	sp,sp,64
    80002478:	8082                	ret

000000008000247a <reparent>:
{
    8000247a:	7179                	addi	sp,sp,-48
    8000247c:	f406                	sd	ra,40(sp)
    8000247e:	f022                	sd	s0,32(sp)
    80002480:	ec26                	sd	s1,24(sp)
    80002482:	e84a                	sd	s2,16(sp)
    80002484:	e44e                	sd	s3,8(sp)
    80002486:	e052                	sd	s4,0(sp)
    80002488:	1800                	addi	s0,sp,48
    8000248a:	892a                	mv	s2,a0
  for (pp = proc; pp < &proc[NPROC]; pp++) {
    8000248c:	00012497          	auipc	s1,0x12
    80002490:	a5448493          	addi	s1,s1,-1452 # 80013ee0 <proc>
      pp->parent = initproc;
    80002494:	00009a17          	auipc	s4,0x9
    80002498:	4e4a0a13          	addi	s4,s4,1252 # 8000b978 <initproc>
  for (pp = proc; pp < &proc[NPROC]; pp++) {
    8000249c:	00018997          	auipc	s3,0x18
    800024a0:	a4498993          	addi	s3,s3,-1468 # 80019ee0 <tickslock>
    800024a4:	a029                	j	800024ae <reparent+0x34>
    800024a6:	18048493          	addi	s1,s1,384
    800024aa:	01348b63          	beq	s1,s3,800024c0 <reparent+0x46>
    if (pp->parent == p) {
    800024ae:	7c9c                	ld	a5,56(s1)
    800024b0:	ff279be3          	bne	a5,s2,800024a6 <reparent+0x2c>
      pp->parent = initproc;
    800024b4:	000a3503          	ld	a0,0(s4)
    800024b8:	fc88                	sd	a0,56(s1)
      wakeup(initproc);
    800024ba:	f5bff0ef          	jal	80002414 <wakeup>
    800024be:	b7e5                	j	800024a6 <reparent+0x2c>
}
    800024c0:	70a2                	ld	ra,40(sp)
    800024c2:	7402                	ld	s0,32(sp)
    800024c4:	64e2                	ld	s1,24(sp)
    800024c6:	6942                	ld	s2,16(sp)
    800024c8:	69a2                	ld	s3,8(sp)
    800024ca:	6a02                	ld	s4,0(sp)
    800024cc:	6145                	addi	sp,sp,48
    800024ce:	8082                	ret

00000000800024d0 <kexit>:
{
    800024d0:	7179                	addi	sp,sp,-48
    800024d2:	f406                	sd	ra,40(sp)
    800024d4:	f022                	sd	s0,32(sp)
    800024d6:	ec26                	sd	s1,24(sp)
    800024d8:	e84a                	sd	s2,16(sp)
    800024da:	e44e                	sd	s3,8(sp)
    800024dc:	e052                	sd	s4,0(sp)
    800024de:	1800                	addi	s0,sp,48
    800024e0:	8a2a                	mv	s4,a0
  struct proc *p = myproc();
    800024e2:	82bff0ef          	jal	80001d0c <myproc>
    800024e6:	89aa                	mv	s3,a0
  if (p == initproc)
    800024e8:	00009797          	auipc	a5,0x9
    800024ec:	4907b783          	ld	a5,1168(a5) # 8000b978 <initproc>
    800024f0:	0d050493          	addi	s1,a0,208
    800024f4:	15050913          	addi	s2,a0,336
    800024f8:	00a79f63          	bne	a5,a0,80002516 <kexit+0x46>
    panic("init exiting");
    800024fc:	00006517          	auipc	a0,0x6
    80002500:	d2c50513          	addi	a0,a0,-724 # 80008228 <etext+0x228>
    80002504:	aecfe0ef          	jal	800007f0 <panic>
      fileclose(f);
    80002508:	71c020ef          	jal	80004c24 <fileclose>
      p->ofile[fd] = 0;
    8000250c:	0004b023          	sd	zero,0(s1)
  for (int fd = 0; fd < NOFILE; fd++) {
    80002510:	04a1                	addi	s1,s1,8
    80002512:	01248563          	beq	s1,s2,8000251c <kexit+0x4c>
    if (p->ofile[fd]) {
    80002516:	6088                	ld	a0,0(s1)
    80002518:	f965                	bnez	a0,80002508 <kexit+0x38>
    8000251a:	bfdd                	j	80002510 <kexit+0x40>
  begin_op();
    8000251c:	25c020ef          	jal	80004778 <begin_op>
  iput(p->cwd);
    80002520:	1509b503          	ld	a0,336(s3)
    80002524:	18f010ef          	jal	80003eb2 <iput>
  end_op();
    80002528:	2d6020ef          	jal	800047fe <end_op>
  p->cwd = 0;
    8000252c:	1409b823          	sd	zero,336(s3)
  acquire(&wait_lock);
    80002530:	00011497          	auipc	s1,0x11
    80002534:	58848493          	addi	s1,s1,1416 # 80013ab8 <wait_lock>
    80002538:	8526                	mv	a0,s1
    8000253a:	e98fe0ef          	jal	80000bd2 <acquire>
  reparent(p);
    8000253e:	854e                	mv	a0,s3
    80002540:	f3bff0ef          	jal	8000247a <reparent>
  wakeup(p->parent);
    80002544:	0389b503          	ld	a0,56(s3)
    80002548:	ecdff0ef          	jal	80002414 <wakeup>
  acquire(&p->lock);
    8000254c:	854e                	mv	a0,s3
    8000254e:	e84fe0ef          	jal	80000bd2 <acquire>
  p->xstate = status;
    80002552:	0349a623          	sw	s4,44(s3)
  p->state = ZOMBIE;
    80002556:	4795                	li	a5,5
    80002558:	00f9ac23          	sw	a5,24(s3)
  release(&wait_lock);
    8000255c:	8526                	mv	a0,s1
    8000255e:	f00fe0ef          	jal	80000c5e <release>
  sched();
    80002562:	d61ff0ef          	jal	800022c2 <sched>
  panic("zombie exit");
    80002566:	00006517          	auipc	a0,0x6
    8000256a:	cd250513          	addi	a0,a0,-814 # 80008238 <etext+0x238>
    8000256e:	a82fe0ef          	jal	800007f0 <panic>

0000000080002572 <kkill>:
int
kkill(int pid)
{
  struct proc *p;

  if (pid == 0)
    80002572:	c525                	beqz	a0,800025da <kkill+0x68>
{
    80002574:	7179                	addi	sp,sp,-48
    80002576:	f406                	sd	ra,40(sp)
    80002578:	f022                	sd	s0,32(sp)
    8000257a:	ec26                	sd	s1,24(sp)
    8000257c:	e84a                	sd	s2,16(sp)
    8000257e:	e44e                	sd	s3,8(sp)
    80002580:	1800                	addi	s0,sp,48
    80002582:	892a                	mv	s2,a0
    return -1;

  for (p = proc; p < &proc[NPROC]; p++) {
    80002584:	00012497          	auipc	s1,0x12
    80002588:	95c48493          	addi	s1,s1,-1700 # 80013ee0 <proc>
    8000258c:	00018997          	auipc	s3,0x18
    80002590:	95498993          	addi	s3,s3,-1708 # 80019ee0 <tickslock>
    acquire(&p->lock);
    80002594:	8526                	mv	a0,s1
    80002596:	e3cfe0ef          	jal	80000bd2 <acquire>
    if (p->pid == pid) {
    8000259a:	589c                	lw	a5,48(s1)
    8000259c:	01278b63          	beq	a5,s2,800025b2 <kkill+0x40>
        p->state = RUNNABLE;
      }
      release(&p->lock);
      return 0;
    }
    release(&p->lock);
    800025a0:	8526                	mv	a0,s1
    800025a2:	ebcfe0ef          	jal	80000c5e <release>
  for (p = proc; p < &proc[NPROC]; p++) {
    800025a6:	18048493          	addi	s1,s1,384
    800025aa:	ff3495e3          	bne	s1,s3,80002594 <kkill+0x22>
  }
  return -1;
    800025ae:	557d                	li	a0,-1
    800025b0:	a819                	j	800025c6 <kkill+0x54>
      p->killed = 1;
    800025b2:	4785                	li	a5,1
    800025b4:	d49c                	sw	a5,40(s1)
      if (p->state == SLEEPING) {
    800025b6:	4c98                	lw	a4,24(s1)
    800025b8:	4789                	li	a5,2
    800025ba:	00f70d63          	beq	a4,a5,800025d4 <kkill+0x62>
      release(&p->lock);
    800025be:	8526                	mv	a0,s1
    800025c0:	e9efe0ef          	jal	80000c5e <release>
      return 0;
    800025c4:	4501                	li	a0,0
}
    800025c6:	70a2                	ld	ra,40(sp)
    800025c8:	7402                	ld	s0,32(sp)
    800025ca:	64e2                	ld	s1,24(sp)
    800025cc:	6942                	ld	s2,16(sp)
    800025ce:	69a2                	ld	s3,8(sp)
    800025d0:	6145                	addi	sp,sp,48
    800025d2:	8082                	ret
        p->state = RUNNABLE;
    800025d4:	478d                	li	a5,3
    800025d6:	cc9c                	sw	a5,24(s1)
    800025d8:	b7dd                	j	800025be <kkill+0x4c>
    return -1;
    800025da:	557d                	li	a0,-1
}
    800025dc:	8082                	ret

00000000800025de <setkilled>:

void
setkilled(struct proc *p)
{
    800025de:	1101                	addi	sp,sp,-32
    800025e0:	ec06                	sd	ra,24(sp)
    800025e2:	e822                	sd	s0,16(sp)
    800025e4:	e426                	sd	s1,8(sp)
    800025e6:	1000                	addi	s0,sp,32
    800025e8:	84aa                	mv	s1,a0
  acquire(&p->lock);
    800025ea:	de8fe0ef          	jal	80000bd2 <acquire>
  p->killed = 1;
    800025ee:	4785                	li	a5,1
    800025f0:	d49c                	sw	a5,40(s1)
  release(&p->lock);
    800025f2:	8526                	mv	a0,s1
    800025f4:	e6afe0ef          	jal	80000c5e <release>
}
    800025f8:	60e2                	ld	ra,24(sp)
    800025fa:	6442                	ld	s0,16(sp)
    800025fc:	64a2                	ld	s1,8(sp)
    800025fe:	6105                	addi	sp,sp,32
    80002600:	8082                	ret

0000000080002602 <killed>:

int
killed(struct proc *p)
{
    80002602:	1101                	addi	sp,sp,-32
    80002604:	ec06                	sd	ra,24(sp)
    80002606:	e822                	sd	s0,16(sp)
    80002608:	e426                	sd	s1,8(sp)
    8000260a:	e04a                	sd	s2,0(sp)
    8000260c:	1000                	addi	s0,sp,32
    8000260e:	84aa                	mv	s1,a0
  int k;

  acquire(&p->lock);
    80002610:	dc2fe0ef          	jal	80000bd2 <acquire>
  k = p->killed;
    80002614:	0284a903          	lw	s2,40(s1)
  release(&p->lock);
    80002618:	8526                	mv	a0,s1
    8000261a:	e44fe0ef          	jal	80000c5e <release>
  return k;
}
    8000261e:	854a                	mv	a0,s2
    80002620:	60e2                	ld	ra,24(sp)
    80002622:	6442                	ld	s0,16(sp)
    80002624:	64a2                	ld	s1,8(sp)
    80002626:	6902                	ld	s2,0(sp)
    80002628:	6105                	addi	sp,sp,32
    8000262a:	8082                	ret

000000008000262c <kwait>:
{
    8000262c:	715d                	addi	sp,sp,-80
    8000262e:	e486                	sd	ra,72(sp)
    80002630:	e0a2                	sd	s0,64(sp)
    80002632:	fc26                	sd	s1,56(sp)
    80002634:	f84a                	sd	s2,48(sp)
    80002636:	f44e                	sd	s3,40(sp)
    80002638:	f052                	sd	s4,32(sp)
    8000263a:	ec56                	sd	s5,24(sp)
    8000263c:	e85a                	sd	s6,16(sp)
    8000263e:	e45e                	sd	s7,8(sp)
    80002640:	e062                	sd	s8,0(sp)
    80002642:	0880                	addi	s0,sp,80
    80002644:	8b2a                	mv	s6,a0
  struct proc *p = myproc();
    80002646:	ec6ff0ef          	jal	80001d0c <myproc>
    8000264a:	892a                	mv	s2,a0
  acquire(&wait_lock);
    8000264c:	00011517          	auipc	a0,0x11
    80002650:	46c50513          	addi	a0,a0,1132 # 80013ab8 <wait_lock>
    80002654:	d7efe0ef          	jal	80000bd2 <acquire>
    havekids = 0;
    80002658:	4c01                	li	s8,0
        if (pp->state == ZOMBIE) {
    8000265a:	4a15                	li	s4,5
        havekids = 1;
    8000265c:	4a85                	li	s5,1
    for (pp = proc; pp < &proc[NPROC]; pp++) {
    8000265e:	00018997          	auipc	s3,0x18
    80002662:	88298993          	addi	s3,s3,-1918 # 80019ee0 <tickslock>
    release(&wait_lock);
    80002666:	00011b97          	auipc	s7,0x11
    8000266a:	452b8b93          	addi	s7,s7,1106 # 80013ab8 <wait_lock>
    8000266e:	a84d                	j	80002720 <kwait+0xf4>
          pid = pp->pid;
    80002670:	0304a983          	lw	s3,48(s1)
          if (addr != 0 &&
    80002674:	000b0e63          	beqz	s6,80002690 <kwait+0x64>
              copyout(p->pagetable, p->sz, addr, (char *)&pp->xstate,
    80002678:	4711                	li	a4,4
    8000267a:	02c48693          	addi	a3,s1,44
    8000267e:	865a                	mv	a2,s6
    80002680:	04893583          	ld	a1,72(s2)
    80002684:	05093503          	ld	a0,80(s2)
    80002688:	9ecff0ef          	jal	80001874 <copyout>
          if (addr != 0 &&
    8000268c:	02054d63          	bltz	a0,800026c6 <kwait+0x9a>
          pp->parent = 0;
    80002690:	0204bc23          	sd	zero,56(s1)
          freeproc(pp);
    80002694:	8526                	mv	a0,s1
    80002696:	843ff0ef          	jal	80001ed8 <freeproc>
          release(&pp->lock);
    8000269a:	8526                	mv	a0,s1
    8000269c:	dc2fe0ef          	jal	80000c5e <release>
          release(&wait_lock);
    800026a0:	00011517          	auipc	a0,0x11
    800026a4:	41850513          	addi	a0,a0,1048 # 80013ab8 <wait_lock>
    800026a8:	db6fe0ef          	jal	80000c5e <release>
}
    800026ac:	854e                	mv	a0,s3
    800026ae:	60a6                	ld	ra,72(sp)
    800026b0:	6406                	ld	s0,64(sp)
    800026b2:	74e2                	ld	s1,56(sp)
    800026b4:	7942                	ld	s2,48(sp)
    800026b6:	79a2                	ld	s3,40(sp)
    800026b8:	7a02                	ld	s4,32(sp)
    800026ba:	6ae2                	ld	s5,24(sp)
    800026bc:	6b42                	ld	s6,16(sp)
    800026be:	6ba2                	ld	s7,8(sp)
    800026c0:	6c02                	ld	s8,0(sp)
    800026c2:	6161                	addi	sp,sp,80
    800026c4:	8082                	ret
            release(&pp->lock);
    800026c6:	8526                	mv	a0,s1
    800026c8:	d96fe0ef          	jal	80000c5e <release>
            release(&wait_lock);
    800026cc:	00011517          	auipc	a0,0x11
    800026d0:	3ec50513          	addi	a0,a0,1004 # 80013ab8 <wait_lock>
    800026d4:	d8afe0ef          	jal	80000c5e <release>
            return -1;
    800026d8:	59fd                	li	s3,-1
    800026da:	bfc9                	j	800026ac <kwait+0x80>
    for (pp = proc; pp < &proc[NPROC]; pp++) {
    800026dc:	18048493          	addi	s1,s1,384
    800026e0:	03348063          	beq	s1,s3,80002700 <kwait+0xd4>
      if (pp->parent == p) {
    800026e4:	7c9c                	ld	a5,56(s1)
    800026e6:	ff279be3          	bne	a5,s2,800026dc <kwait+0xb0>
        acquire(&pp->lock);
    800026ea:	8526                	mv	a0,s1
    800026ec:	ce6fe0ef          	jal	80000bd2 <acquire>
        if (pp->state == ZOMBIE) {
    800026f0:	4c9c                	lw	a5,24(s1)
    800026f2:	f7478fe3          	beq	a5,s4,80002670 <kwait+0x44>
        release(&pp->lock);
    800026f6:	8526                	mv	a0,s1
    800026f8:	d66fe0ef          	jal	80000c5e <release>
        havekids = 1;
    800026fc:	8756                	mv	a4,s5
    800026fe:	bff9                	j	800026dc <kwait+0xb0>
    if (!havekids || killed(p)) {
    80002700:	c715                	beqz	a4,8000272c <kwait+0x100>
    80002702:	854a                	mv	a0,s2
    80002704:	effff0ef          	jal	80002602 <killed>
    80002708:	e115                	bnez	a0,8000272c <kwait+0x100>
    sleep_prepare(p); //DOC: wait-sleep
    8000270a:	854a                	mv	a0,s2
    8000270c:	c9dff0ef          	jal	800023a8 <sleep_prepare>
    release(&wait_lock);
    80002710:	855e                	mv	a0,s7
    80002712:	d4cfe0ef          	jal	80000c5e <release>
    sleep();
    80002716:	ccfff0ef          	jal	800023e4 <sleep>
    acquire(&wait_lock);
    8000271a:	855e                	mv	a0,s7
    8000271c:	cb6fe0ef          	jal	80000bd2 <acquire>
    havekids = 0;
    80002720:	8762                	mv	a4,s8
    for (pp = proc; pp < &proc[NPROC]; pp++) {
    80002722:	00011497          	auipc	s1,0x11
    80002726:	7be48493          	addi	s1,s1,1982 # 80013ee0 <proc>
    8000272a:	bf6d                	j	800026e4 <kwait+0xb8>
      release(&wait_lock);
    8000272c:	00011517          	auipc	a0,0x11
    80002730:	38c50513          	addi	a0,a0,908 # 80013ab8 <wait_lock>
    80002734:	d2afe0ef          	jal	80000c5e <release>
      return -1;
    80002738:	59fd                	li	s3,-1
    8000273a:	bf8d                	j	800026ac <kwait+0x80>

000000008000273c <either_copyout>:
// Copy to either a user address, or kernel address,
// depending on usr_dst.
// Returns 0 on success, -1 on error.
int
either_copyout(int user_dst, uint64 dst, void *src, uint64 len)
{
    8000273c:	7179                	addi	sp,sp,-48
    8000273e:	f406                	sd	ra,40(sp)
    80002740:	f022                	sd	s0,32(sp)
    80002742:	ec26                	sd	s1,24(sp)
    80002744:	e84a                	sd	s2,16(sp)
    80002746:	e44e                	sd	s3,8(sp)
    80002748:	e052                	sd	s4,0(sp)
    8000274a:	1800                	addi	s0,sp,48
    8000274c:	84aa                	mv	s1,a0
    8000274e:	892e                	mv	s2,a1
    80002750:	89b2                	mv	s3,a2
    80002752:	8a36                	mv	s4,a3
  struct proc *p = myproc();
    80002754:	db8ff0ef          	jal	80001d0c <myproc>
  if (user_dst) {
    80002758:	c085                	beqz	s1,80002778 <either_copyout+0x3c>
    return copyout(p->pagetable, p->sz, dst, src, len);
    8000275a:	8752                	mv	a4,s4
    8000275c:	86ce                	mv	a3,s3
    8000275e:	864a                	mv	a2,s2
    80002760:	652c                	ld	a1,72(a0)
    80002762:	6928                	ld	a0,80(a0)
    80002764:	910ff0ef          	jal	80001874 <copyout>
  } else {
    memmove((char *)dst, src, len);
    return 0;
  }
}
    80002768:	70a2                	ld	ra,40(sp)
    8000276a:	7402                	ld	s0,32(sp)
    8000276c:	64e2                	ld	s1,24(sp)
    8000276e:	6942                	ld	s2,16(sp)
    80002770:	69a2                	ld	s3,8(sp)
    80002772:	6a02                	ld	s4,0(sp)
    80002774:	6145                	addi	sp,sp,48
    80002776:	8082                	ret
    memmove((char *)dst, src, len);
    80002778:	000a061b          	sext.w	a2,s4
    8000277c:	85ce                	mv	a1,s3
    8000277e:	854a                	mv	a0,s2
    80002780:	d72fe0ef          	jal	80000cf2 <memmove>
    return 0;
    80002784:	8526                	mv	a0,s1
    80002786:	b7cd                	j	80002768 <either_copyout+0x2c>

0000000080002788 <either_copyin>:
// Copy from either a user address, or kernel address,
// depending on usr_src.
// Returns 0 on success, -1 on error.
int
either_copyin(void *dst, int user_src, uint64 src, uint64 len)
{
    80002788:	7179                	addi	sp,sp,-48
    8000278a:	f406                	sd	ra,40(sp)
    8000278c:	f022                	sd	s0,32(sp)
    8000278e:	ec26                	sd	s1,24(sp)
    80002790:	e84a                	sd	s2,16(sp)
    80002792:	e44e                	sd	s3,8(sp)
    80002794:	e052                	sd	s4,0(sp)
    80002796:	1800                	addi	s0,sp,48
    80002798:	892a                	mv	s2,a0
    8000279a:	84ae                	mv	s1,a1
    8000279c:	89b2                	mv	s3,a2
    8000279e:	8a36                	mv	s4,a3
  struct proc *p = myproc();
    800027a0:	d6cff0ef          	jal	80001d0c <myproc>
  if (user_src) {
    800027a4:	c085                	beqz	s1,800027c4 <either_copyin+0x3c>
    return copyin(p->pagetable, p->sz, dst, src, len);
    800027a6:	8752                	mv	a4,s4
    800027a8:	86ce                	mv	a3,s3
    800027aa:	864a                	mv	a2,s2
    800027ac:	652c                	ld	a1,72(a0)
    800027ae:	6928                	ld	a0,80(a0)
    800027b0:	9b0ff0ef          	jal	80001960 <copyin>
  } else {
    memmove(dst, (char *)src, len);
    return 0;
  }
}
    800027b4:	70a2                	ld	ra,40(sp)
    800027b6:	7402                	ld	s0,32(sp)
    800027b8:	64e2                	ld	s1,24(sp)
    800027ba:	6942                	ld	s2,16(sp)
    800027bc:	69a2                	ld	s3,8(sp)
    800027be:	6a02                	ld	s4,0(sp)
    800027c0:	6145                	addi	sp,sp,48
    800027c2:	8082                	ret
    memmove(dst, (char *)src, len);
    800027c4:	000a061b          	sext.w	a2,s4
    800027c8:	85ce                	mv	a1,s3
    800027ca:	854a                	mv	a0,s2
    800027cc:	d26fe0ef          	jal	80000cf2 <memmove>
    return 0;
    800027d0:	8526                	mv	a0,s1
    800027d2:	b7cd                	j	800027b4 <either_copyin+0x2c>

00000000800027d4 <procdump>:
// Print a process listing to console.  For debugging.
// Runs when user types ^P on console.
// No lock to avoid wedging a stuck machine further.
void
procdump(void)
{
    800027d4:	715d                	addi	sp,sp,-80
    800027d6:	e486                	sd	ra,72(sp)
    800027d8:	e0a2                	sd	s0,64(sp)
    800027da:	fc26                	sd	s1,56(sp)
    800027dc:	f84a                	sd	s2,48(sp)
    800027de:	f44e                	sd	s3,40(sp)
    800027e0:	f052                	sd	s4,32(sp)
    800027e2:	ec56                	sd	s5,24(sp)
    800027e4:	e85a                	sd	s6,16(sp)
    800027e6:	e45e                	sd	s7,8(sp)
    800027e8:	0880                	addi	s0,sp,80
    // clang-format on
  };
  struct proc *p;
  char *state;

  printk("\n");
    800027ea:	00006517          	auipc	a0,0x6
    800027ee:	8ae50513          	addi	a0,a0,-1874 # 80008098 <etext+0x98>
    800027f2:	d19fd0ef          	jal	8000050a <printk>
  for (p = proc; p < &proc[NPROC]; p++) {
    800027f6:	00012497          	auipc	s1,0x12
    800027fa:	85a48493          	addi	s1,s1,-1958 # 80014050 <proc+0x170>
    800027fe:	00018917          	auipc	s2,0x18
    80002802:	85290913          	addi	s2,s2,-1966 # 8001a050 <bcache+0x158>
    if (p->state == UNUSED)
      continue;
    if (p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80002806:	4b15                	li	s6,5
      state = states[p->state];
    else
      state = "???";
    80002808:	00006997          	auipc	s3,0x6
    8000280c:	a4098993          	addi	s3,s3,-1472 # 80008248 <etext+0x248>
    printk("%d %s %s", p->pid, state, p->name);
    80002810:	00006a97          	auipc	s5,0x6
    80002814:	a40a8a93          	addi	s5,s5,-1472 # 80008250 <etext+0x250>
    printk("\n");
    80002818:	00006a17          	auipc	s4,0x6
    8000281c:	880a0a13          	addi	s4,s4,-1920 # 80008098 <etext+0x98>
    if (p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80002820:	00006b97          	auipc	s7,0x6
    80002824:	0a8b8b93          	addi	s7,s7,168 # 800088c8 <states.0>
    80002828:	a829                	j	80002842 <procdump+0x6e>
    printk("%d %s %s", p->pid, state, p->name);
    8000282a:	ec06a583          	lw	a1,-320(a3)
    8000282e:	8556                	mv	a0,s5
    80002830:	cdbfd0ef          	jal	8000050a <printk>
    printk("\n");
    80002834:	8552                	mv	a0,s4
    80002836:	cd5fd0ef          	jal	8000050a <printk>
  for (p = proc; p < &proc[NPROC]; p++) {
    8000283a:	18048493          	addi	s1,s1,384
    8000283e:	03248263          	beq	s1,s2,80002862 <procdump+0x8e>
    if (p->state == UNUSED)
    80002842:	86a6                	mv	a3,s1
    80002844:	ea84a783          	lw	a5,-344(s1)
    80002848:	dbed                	beqz	a5,8000283a <procdump+0x66>
      state = "???";
    8000284a:	864e                	mv	a2,s3
    if (p->state >= 0 && p->state < NELEM(states) && states[p->state])
    8000284c:	fcfb6fe3          	bltu	s6,a5,8000282a <procdump+0x56>
    80002850:	02079713          	slli	a4,a5,0x20
    80002854:	01d75793          	srli	a5,a4,0x1d
    80002858:	97de                	add	a5,a5,s7
    8000285a:	6390                	ld	a2,0(a5)
    8000285c:	f679                	bnez	a2,8000282a <procdump+0x56>
      state = "???";
    8000285e:	864e                	mv	a2,s3
    80002860:	b7e9                	j	8000282a <procdump+0x56>
  }
}
    80002862:	60a6                	ld	ra,72(sp)
    80002864:	6406                	ld	s0,64(sp)
    80002866:	74e2                	ld	s1,56(sp)
    80002868:	7942                	ld	s2,48(sp)
    8000286a:	79a2                	ld	s3,40(sp)
    8000286c:	7a02                	ld	s4,32(sp)
    8000286e:	6ae2                	ld	s5,24(sp)
    80002870:	6b42                	ld	s6,16(sp)
    80002872:	6ba2                	ld	s7,8(sp)
    80002874:	6161                	addi	sp,sp,80
    80002876:	8082                	ret

0000000080002878 <count_active_procs>:

uint64
count_active_procs(void)
{
    80002878:	1141                	addi	sp,sp,-16
    8000287a:	e422                	sd	s0,8(sp)
    8000287c:	0800                	addi	s0,sp,16
  struct proc *p;
  uint64 count = 0;
    8000287e:	4501                	li	a0,0

  for(p = proc; p < &proc[NPROC]; p++) {
    80002880:	00011797          	auipc	a5,0x11
    80002884:	66078793          	addi	a5,a5,1632 # 80013ee0 <proc>
    80002888:	00017697          	auipc	a3,0x17
    8000288c:	65868693          	addi	a3,a3,1624 # 80019ee0 <tickslock>
    // No lock is strictly required for an approximate active count here,
    // but we check if the state is not UNUSED.
    if(p->state != UNUSED) {
    80002890:	4f98                	lw	a4,24(a5)
      count++;
    80002892:	00e03733          	snez	a4,a4
    80002896:	953a                	add	a0,a0,a4
  for(p = proc; p < &proc[NPROC]; p++) {
    80002898:	18078793          	addi	a5,a5,384
    8000289c:	fed79ae3          	bne	a5,a3,80002890 <count_active_procs+0x18>
    }
  }
  return count;
}
    800028a0:	6422                	ld	s0,8(sp)
    800028a2:	0141                	addi	sp,sp,16
    800028a4:	8082                	ret

00000000800028a6 <get_uprocs>:

int
get_uprocs(uint64 buf_addr, int max)
{
    800028a6:	7119                	addi	sp,sp,-128
    800028a8:	fc86                	sd	ra,120(sp)
    800028aa:	f8a2                	sd	s0,112(sp)
    800028ac:	f0ca                	sd	s2,96(sp)
    800028ae:	ecce                	sd	s3,88(sp)
    800028b0:	e4d6                	sd	s5,72(sp)
    800028b2:	0100                	addi	s0,sp,128
    800028b4:	8aaa                	mv	s5,a0
    800028b6:	89ae                	mv	s3,a1
  struct proc *p;
  struct proc *my_p = myproc();
    800028b8:	c54ff0ef          	jal	80001d0c <myproc>
  struct uproc uptr;
  int count = 0;

  if (max < 0) return -1;
    800028bc:	0e09c863          	bltz	s3,800029ac <get_uprocs+0x106>
    800028c0:	f4a6                	sd	s1,104(sp)
    800028c2:	e8d2                	sd	s4,80(sp)
    800028c4:	e0da                	sd	s6,64(sp)
    800028c6:	fc5e                	sd	s7,56(sp)
    800028c8:	f862                	sd	s8,48(sp)
    800028ca:	8a2a                	mv	s4,a0

  // 1. Acquire wait_lock first per instructions
  acquire(&wait_lock);
    800028cc:	00011517          	auipc	a0,0x11
    800028d0:	1ec50513          	addi	a0,a0,492 # 80013ab8 <wait_lock>
    800028d4:	afefe0ef          	jal	80000bd2 <acquire>
  int count = 0;
    800028d8:	4901                	li	s2,0

  for(p = proc; p < &proc[NPROC]; p++) {
    800028da:	00011497          	auipc	s1,0x11
    800028de:	60648493          	addi	s1,s1,1542 # 80013ee0 <proc>
    // 2. Lock the individual process state
    acquire(&p->lock);

    if(p->state != UNUSED) {
      uptr.pid = p->pid;
      uptr.ppid = p->parent ? p->parent->pid : 0;
    800028e2:	4b81                	li	s7,0
      uptr.sz = p->sz;
      safestrcpy(uptr.name, p->name, sizeof(p->name));

      // Release locks before copying data to user space
      release(&p->lock);
      release(&wait_lock);
    800028e4:	00011b17          	auipc	s6,0x11
    800028e8:	1d4b0b13          	addi	s6,s6,468 # 80013ab8 <wait_lock>
  for(p = proc; p < &proc[NPROC]; p++) {
    800028ec:	00017c17          	auipc	s8,0x17
    800028f0:	5f4c0c13          	addi	s8,s8,1524 # 80019ee0 <tickslock>
    800028f4:	a839                	j	80002912 <get_uprocs+0x6c>
      if(count >= max) {
        return count; 
      }

      // Re-acquire locks to safely inspect the next process entry in the table
      acquire(&wait_lock);
    800028f6:	00011517          	auipc	a0,0x11
    800028fa:	1c250513          	addi	a0,a0,450 # 80013ab8 <wait_lock>
    800028fe:	ad4fe0ef          	jal	80000bd2 <acquire>
      continue;
    80002902:	a021                	j	8000290a <get_uprocs+0x64>
    }
    release(&p->lock);
    80002904:	8526                	mv	a0,s1
    80002906:	b58fe0ef          	jal	80000c5e <release>
  for(p = proc; p < &proc[NPROC]; p++) {
    8000290a:	18048493          	addi	s1,s1,384
    8000290e:	09848363          	beq	s1,s8,80002994 <get_uprocs+0xee>
    acquire(&p->lock);
    80002912:	8526                	mv	a0,s1
    80002914:	abefe0ef          	jal	80000bd2 <acquire>
    if(p->state != UNUSED) {
    80002918:	4c9c                	lw	a5,24(s1)
    8000291a:	d7ed                	beqz	a5,80002904 <get_uprocs+0x5e>
      uptr.pid = p->pid;
    8000291c:	5898                	lw	a4,48(s1)
    8000291e:	f8e42423          	sw	a4,-120(s0)
      uptr.ppid = p->parent ? p->parent->pid : 0;
    80002922:	7c94                	ld	a3,56(s1)
    80002924:	875e                	mv	a4,s7
    80002926:	c291                	beqz	a3,8000292a <get_uprocs+0x84>
    80002928:	5a98                	lw	a4,48(a3)
    8000292a:	f8e42623          	sw	a4,-116(s0)
      uptr.state = p->state;
    8000292e:	f8f42823          	sw	a5,-112(s0)
      uptr.sz = p->sz;
    80002932:	64bc                	ld	a5,72(s1)
    80002934:	f8f43c23          	sd	a5,-104(s0)
      safestrcpy(uptr.name, p->name, sizeof(p->name));
    80002938:	4641                	li	a2,16
    8000293a:	17048593          	addi	a1,s1,368
    8000293e:	fa040513          	addi	a0,s0,-96
    80002942:	c92fe0ef          	jal	80000dd4 <safestrcpy>
      release(&p->lock);
    80002946:	8526                	mv	a0,s1
    80002948:	b16fe0ef          	jal	80000c5e <release>
      release(&wait_lock);
    8000294c:	855a                	mv	a0,s6
    8000294e:	b10fe0ef          	jal	80000c5e <release>
      uint64 dst_element_addr = buf_addr + (count * sizeof(struct uproc));
    80002952:	00291613          	slli	a2,s2,0x2
    80002956:	964a                	add	a2,a2,s2
    80002958:	060e                	slli	a2,a2,0x3
    8000295a:	015605b3          	add	a1,a2,s5
      if(copyout(my_p->pagetable, dst_element_addr, dst_element_addr, (char *)&uptr, sizeof(struct uproc)) < 0) {
    8000295e:	02800713          	li	a4,40
    80002962:	f8840693          	addi	a3,s0,-120
    80002966:	862e                	mv	a2,a1
    80002968:	050a3503          	ld	a0,80(s4)
    8000296c:	f09fe0ef          	jal	80001874 <copyout>
    80002970:	04054063          	bltz	a0,800029b0 <get_uprocs+0x10a>
      count++;
    80002974:	2905                	addiw	s2,s2,1
      if(count >= max) {
    80002976:	f93940e3          	blt	s2,s3,800028f6 <get_uprocs+0x50>
    8000297a:	74a6                	ld	s1,104(sp)
    8000297c:	6a46                	ld	s4,80(sp)
    8000297e:	6b06                	ld	s6,64(sp)
    80002980:	7be2                	ld	s7,56(sp)
    80002982:	7c42                	ld	s8,48(sp)
  }
  
  release(&wait_lock);
  return count;
}
    80002984:	854a                	mv	a0,s2
    80002986:	70e6                	ld	ra,120(sp)
    80002988:	7446                	ld	s0,112(sp)
    8000298a:	7906                	ld	s2,96(sp)
    8000298c:	69e6                	ld	s3,88(sp)
    8000298e:	6aa6                	ld	s5,72(sp)
    80002990:	6109                	addi	sp,sp,128
    80002992:	8082                	ret
  release(&wait_lock);
    80002994:	00011517          	auipc	a0,0x11
    80002998:	12450513          	addi	a0,a0,292 # 80013ab8 <wait_lock>
    8000299c:	ac2fe0ef          	jal	80000c5e <release>
  return count;
    800029a0:	74a6                	ld	s1,104(sp)
    800029a2:	6a46                	ld	s4,80(sp)
    800029a4:	6b06                	ld	s6,64(sp)
    800029a6:	7be2                	ld	s7,56(sp)
    800029a8:	7c42                	ld	s8,48(sp)
    800029aa:	bfe9                	j	80002984 <get_uprocs+0xde>
  if (max < 0) return -1;
    800029ac:	597d                	li	s2,-1
    800029ae:	bfd9                	j	80002984 <get_uprocs+0xde>
        return -1;
    800029b0:	597d                	li	s2,-1
    800029b2:	74a6                	ld	s1,104(sp)
    800029b4:	6a46                	ld	s4,80(sp)
    800029b6:	6b06                	ld	s6,64(sp)
    800029b8:	7be2                	ld	s7,56(sp)
    800029ba:	7c42                	ld	s8,48(sp)
    800029bc:	b7e1                	j	80002984 <get_uprocs+0xde>

00000000800029be <get_pinfos>:

int
get_pinfos(uint64 buf_addr, int max)
{
    800029be:	7159                	addi	sp,sp,-112
    800029c0:	f486                	sd	ra,104(sp)
    800029c2:	f0a2                	sd	s0,96(sp)
    800029c4:	e8ca                	sd	s2,80(sp)
    800029c6:	e4ce                	sd	s3,72(sp)
    800029c8:	fc56                	sd	s5,56(sp)
    800029ca:	1880                	addi	s0,sp,112
    800029cc:	8aaa                	mv	s5,a0
    800029ce:	89ae                	mv	s3,a1
  struct proc *p;
  struct proc *my_p = myproc();
    800029d0:	b3cff0ef          	jal	80001d0c <myproc>
  struct pinfo info;
  int count = 0;

  if (max < 0)
    800029d4:	0a09ce63          	bltz	s3,80002a90 <get_pinfos+0xd2>
    800029d8:	eca6                	sd	s1,88(sp)
    800029da:	e0d2                	sd	s4,64(sp)
    800029dc:	f85a                	sd	s6,48(sp)
    800029de:	8a2a                	mv	s4,a0
  int count = 0;
    800029e0:	4901                	li	s2,0
    return -1;

  for(p = proc; p < &proc[NPROC]; p++) {
    800029e2:	00011497          	auipc	s1,0x11
    800029e6:	4fe48493          	addi	s1,s1,1278 # 80013ee0 <proc>
    800029ea:	00017b17          	auipc	s6,0x17
    800029ee:	4f6b0b13          	addi	s6,s6,1270 # 80019ee0 <tickslock>
    800029f2:	a801                	j	80002a02 <get_pinfos+0x44>
      if(count >= max) {
        return count;
      }
      continue;
    }
    release(&p->lock);
    800029f4:	8526                	mv	a0,s1
    800029f6:	a68fe0ef          	jal	80000c5e <release>
  for(p = proc; p < &proc[NPROC]; p++) {
    800029fa:	18048493          	addi	s1,s1,384
    800029fe:	09648563          	beq	s1,s6,80002a88 <get_pinfos+0xca>
    acquire(&p->lock);
    80002a02:	8526                	mv	a0,s1
    80002a04:	9cefe0ef          	jal	80000bd2 <acquire>
    if(p->state != UNUSED) {
    80002a08:	4c9c                	lw	a5,24(s1)
    80002a0a:	d7ed                	beqz	a5,800029f4 <get_pinfos+0x36>
      info.pid = p->pid;
    80002a0c:	5898                	lw	a4,48(s1)
    80002a0e:	f8e42c23          	sw	a4,-104(s0)
      info.state = p->state;
    80002a12:	f8f42e23          	sw	a5,-100(s0)
      info.level = p->level;
    80002a16:	15c4a783          	lw	a5,348(s1)
    80002a1a:	faf42023          	sw	a5,-96(s0)
      info.runticks = p->runticks;
    80002a1e:	1644a783          	lw	a5,356(s1)
    80002a22:	faf42223          	sw	a5,-92(s0)
      info.nsched = p->nsched;
    80002a26:	1684a783          	lw	a5,360(s1)
    80002a2a:	faf42423          	sw	a5,-88(s0)
      info.ctime = p->ctime;
    80002a2e:	16c4a783          	lw	a5,364(s1)
    80002a32:	faf42623          	sw	a5,-84(s0)
      safestrcpy(info.name, p->name, sizeof(info.name));
    80002a36:	4641                	li	a2,16
    80002a38:	17048593          	addi	a1,s1,368
    80002a3c:	fb040513          	addi	a0,s0,-80
    80002a40:	b94fe0ef          	jal	80000dd4 <safestrcpy>
      release(&p->lock);
    80002a44:	8526                	mv	a0,s1
    80002a46:	a18fe0ef          	jal	80000c5e <release>
      uint64 dst_addr = buf_addr + (count * sizeof(struct pinfo));
    80002a4a:	00291613          	slli	a2,s2,0x2
    80002a4e:	964a                	add	a2,a2,s2
    80002a50:	060e                	slli	a2,a2,0x3
    80002a52:	015605b3          	add	a1,a2,s5
      if(copyout(my_p->pagetable, dst_addr, dst_addr, (char *)&info, sizeof(struct pinfo)) < 0) {
    80002a56:	02800713          	li	a4,40
    80002a5a:	f9840693          	addi	a3,s0,-104
    80002a5e:	862e                	mv	a2,a1
    80002a60:	050a3503          	ld	a0,80(s4)
    80002a64:	e11fe0ef          	jal	80001874 <copyout>
    80002a68:	02054663          	bltz	a0,80002a94 <get_pinfos+0xd6>
      count++;
    80002a6c:	2905                	addiw	s2,s2,1
      if(count >= max) {
    80002a6e:	f93946e3          	blt	s2,s3,800029fa <get_pinfos+0x3c>
    80002a72:	64e6                	ld	s1,88(sp)
    80002a74:	6a06                	ld	s4,64(sp)
    80002a76:	7b42                	ld	s6,48(sp)
  }

  return count;
}
    80002a78:	854a                	mv	a0,s2
    80002a7a:	70a6                	ld	ra,104(sp)
    80002a7c:	7406                	ld	s0,96(sp)
    80002a7e:	6946                	ld	s2,80(sp)
    80002a80:	69a6                	ld	s3,72(sp)
    80002a82:	7ae2                	ld	s5,56(sp)
    80002a84:	6165                	addi	sp,sp,112
    80002a86:	8082                	ret
    80002a88:	64e6                	ld	s1,88(sp)
    80002a8a:	6a06                	ld	s4,64(sp)
    80002a8c:	7b42                	ld	s6,48(sp)
    80002a8e:	b7ed                	j	80002a78 <get_pinfos+0xba>
    return -1;
    80002a90:	597d                	li	s2,-1
    80002a92:	b7dd                	j	80002a78 <get_pinfos+0xba>
        return -1;
    80002a94:	597d                	li	s2,-1
    80002a96:	64e6                	ld	s1,88(sp)
    80002a98:	6a06                	ld	s4,64(sp)
    80002a9a:	7b42                	ld	s6,48(sp)
    80002a9c:	bff1                	j	80002a78 <get_pinfos+0xba>

0000000080002a9e <mlfq_tick>:

// Called on each timer tick while p is RUNNING.
// Returns 1 if p should yield the CPU, 0 if it should keep running.
int
mlfq_tick(struct proc *p)
{
    80002a9e:	7139                	addi	sp,sp,-64
    80002aa0:	fc06                	sd	ra,56(sp)
    80002aa2:	f822                	sd	s0,48(sp)
    80002aa4:	f04a                	sd	s2,32(sp)
    80002aa6:	e852                	sd	s4,16(sp)
    80002aa8:	0080                	addi	s0,sp,64
    80002aaa:	892a                	mv	s2,a0
  int should_yield = 0;
  int current_level;

  acquire(&p->lock);
    80002aac:	926fe0ef          	jal	80000bd2 <acquire>
  p->runticks++;
    80002ab0:	16492783          	lw	a5,356(s2)
    80002ab4:	2785                	addiw	a5,a5,1
    80002ab6:	16f92223          	sw	a5,356(s2)
  p->ticks_used++;
    80002aba:	16092783          	lw	a5,352(s2)
    80002abe:	2785                	addiw	a5,a5,1
    80002ac0:	0007871b          	sext.w	a4,a5
    80002ac4:	16f92023          	sw	a5,352(s2)

  int slice = mlfq_slices[p->level];
    80002ac8:	15c92a03          	lw	s4,348(s2)
    80002acc:	002a1693          	slli	a3,s4,0x2
    80002ad0:	00006797          	auipc	a5,0x6
    80002ad4:	df878793          	addi	a5,a5,-520 # 800088c8 <states.0>
    80002ad8:	97b6                	add	a5,a5,a3
  if (p->ticks_used >= slice) {
    80002ada:	5b9c                	lw	a5,48(a5)
    80002adc:	06f74463          	blt	a4,a5,80002b44 <mlfq_tick+0xa6>
    // Time slice used up: demote (up to level 3), reset used time, and yield
    if (p->level < 3) {
    80002ae0:	4789                	li	a5,2
    80002ae2:	0147c563          	blt	a5,s4,80002aec <mlfq_tick+0x4e>
      p->level++;
    80002ae6:	2a05                	addiw	s4,s4,1
    80002ae8:	15492e23          	sw	s4,348(s2)
    }
    p->ticks_used = 0;
    80002aec:	16092023          	sw	zero,352(s2)
    should_yield = 1;
  }
  current_level = p->level;
  release(&p->lock);
    80002af0:	854a                	mv	a0,s2
    80002af2:	96cfe0ef          	jal	80000c5e <release>
    80002af6:	4505                	li	a0,1
      release(&q->lock);
    }
  }

  return should_yield;
}
    80002af8:	70e2                	ld	ra,56(sp)
    80002afa:	7442                	ld	s0,48(sp)
    80002afc:	7902                	ld	s2,32(sp)
    80002afe:	6a42                	ld	s4,16(sp)
    80002b00:	6121                	addi	sp,sp,64
    80002b02:	8082                	ret
      release(&q->lock);
    80002b04:	8526                	mv	a0,s1
    80002b06:	958fe0ef          	jal	80000c5e <release>
    for (q = proc; q < &proc[NPROC]; q++) {
    80002b0a:	18048493          	addi	s1,s1,384
    80002b0e:	03348663          	beq	s1,s3,80002b3a <mlfq_tick+0x9c>
      if (q == p) continue;
    80002b12:	fe990ce3          	beq	s2,s1,80002b0a <mlfq_tick+0x6c>
      acquire(&q->lock);
    80002b16:	8526                	mv	a0,s1
    80002b18:	8bafe0ef          	jal	80000bd2 <acquire>
      if (q->state == RUNNABLE && q->level < current_level) {
    80002b1c:	4c9c                	lw	a5,24(s1)
    80002b1e:	ff5793e3          	bne	a5,s5,80002b04 <mlfq_tick+0x66>
    80002b22:	15c4a783          	lw	a5,348(s1)
    80002b26:	fd47dfe3          	bge	a5,s4,80002b04 <mlfq_tick+0x66>
        release(&q->lock);
    80002b2a:	8526                	mv	a0,s1
    80002b2c:	932fe0ef          	jal	80000c5e <release>
        should_yield = 1; // Preempt without resetting p->ticks_used
    80002b30:	4505                	li	a0,1
        break;
    80002b32:	74a2                	ld	s1,40(sp)
    80002b34:	69e2                	ld	s3,24(sp)
    80002b36:	6aa2                	ld	s5,8(sp)
    80002b38:	b7c1                	j	80002af8 <mlfq_tick+0x5a>
    80002b3a:	4501                	li	a0,0
    80002b3c:	74a2                	ld	s1,40(sp)
    80002b3e:	69e2                	ld	s3,24(sp)
    80002b40:	6aa2                	ld	s5,8(sp)
    80002b42:	bf5d                	j	80002af8 <mlfq_tick+0x5a>
    80002b44:	f426                	sd	s1,40(sp)
    80002b46:	ec4e                	sd	s3,24(sp)
    80002b48:	e456                	sd	s5,8(sp)
  release(&p->lock);
    80002b4a:	854a                	mv	a0,s2
    80002b4c:	912fe0ef          	jal	80000c5e <release>
    for (q = proc; q < &proc[NPROC]; q++) {
    80002b50:	00011497          	auipc	s1,0x11
    80002b54:	39048493          	addi	s1,s1,912 # 80013ee0 <proc>
      if (q->state == RUNNABLE && q->level < current_level) {
    80002b58:	4a8d                	li	s5,3
    for (q = proc; q < &proc[NPROC]; q++) {
    80002b5a:	00017997          	auipc	s3,0x17
    80002b5e:	38698993          	addi	s3,s3,902 # 80019ee0 <tickslock>
  if (!should_yield && current_level > 0) {
    80002b62:	fb4048e3          	bgtz	s4,80002b12 <mlfq_tick+0x74>
    80002b66:	4501                	li	a0,0
  return should_yield;
    80002b68:	74a2                	ld	s1,40(sp)
    80002b6a:	69e2                	ld	s3,24(sp)
    80002b6c:	6aa2                	ld	s5,8(sp)
    80002b6e:	b769                	j	80002af8 <mlfq_tick+0x5a>

0000000080002b70 <mlfq_boost>:

// Boost all processes to level 0 every 64 global ticks.
// Called from clockintr() where tickslock is already held (matches lock order).
void
mlfq_boost(void)
{
    80002b70:	1101                	addi	sp,sp,-32
    80002b72:	ec06                	sd	ra,24(sp)
    80002b74:	e822                	sd	s0,16(sp)
    80002b76:	e426                	sd	s1,8(sp)
    80002b78:	e04a                	sd	s2,0(sp)
    80002b7a:	1000                	addi	s0,sp,32
  struct proc *p;
  for (p = proc; p < &proc[NPROC]; p++) {
    80002b7c:	00011497          	auipc	s1,0x11
    80002b80:	36448493          	addi	s1,s1,868 # 80013ee0 <proc>
    80002b84:	00017917          	auipc	s2,0x17
    80002b88:	35c90913          	addi	s2,s2,860 # 80019ee0 <tickslock>
    80002b8c:	a801                	j	80002b9c <mlfq_boost+0x2c>
    acquire(&p->lock);
    if (p->state != UNUSED) {
      p->level = 0;
      p->ticks_used = 0;
    }
    release(&p->lock);
    80002b8e:	8526                	mv	a0,s1
    80002b90:	8cefe0ef          	jal	80000c5e <release>
  for (p = proc; p < &proc[NPROC]; p++) {
    80002b94:	18048493          	addi	s1,s1,384
    80002b98:	01248c63          	beq	s1,s2,80002bb0 <mlfq_boost+0x40>
    acquire(&p->lock);
    80002b9c:	8526                	mv	a0,s1
    80002b9e:	834fe0ef          	jal	80000bd2 <acquire>
    if (p->state != UNUSED) {
    80002ba2:	4c9c                	lw	a5,24(s1)
    80002ba4:	d7ed                	beqz	a5,80002b8e <mlfq_boost+0x1e>
      p->level = 0;
    80002ba6:	1404ae23          	sw	zero,348(s1)
      p->ticks_used = 0;
    80002baa:	1604a023          	sw	zero,352(s1)
    80002bae:	b7c5                	j	80002b8e <mlfq_boost+0x1e>
  }
}
    80002bb0:	60e2                	ld	ra,24(sp)
    80002bb2:	6442                	ld	s0,16(sp)
    80002bb4:	64a2                	ld	s1,8(sp)
    80002bb6:	6902                	ld	s2,0(sp)
    80002bb8:	6105                	addi	sp,sp,32
    80002bba:	8082                	ret

0000000080002bbc <swtch>:
# Save current registers in old. Load from new.	


.globl swtch
swtch:
        sd ra, 0(a0)
    80002bbc:	00153023          	sd	ra,0(a0)
        sd sp, 8(a0)
    80002bc0:	00253423          	sd	sp,8(a0)
        sd s0, 16(a0)
    80002bc4:	e900                	sd	s0,16(a0)
        sd s1, 24(a0)
    80002bc6:	ed04                	sd	s1,24(a0)
        sd s2, 32(a0)
    80002bc8:	03253023          	sd	s2,32(a0)
        sd s3, 40(a0)
    80002bcc:	03353423          	sd	s3,40(a0)
        sd s4, 48(a0)
    80002bd0:	03453823          	sd	s4,48(a0)
        sd s5, 56(a0)
    80002bd4:	03553c23          	sd	s5,56(a0)
        sd s6, 64(a0)
    80002bd8:	05653023          	sd	s6,64(a0)
        sd s7, 72(a0)
    80002bdc:	05753423          	sd	s7,72(a0)
        sd s8, 80(a0)
    80002be0:	05853823          	sd	s8,80(a0)
        sd s9, 88(a0)
    80002be4:	05953c23          	sd	s9,88(a0)
        sd s10, 96(a0)
    80002be8:	07a53023          	sd	s10,96(a0)
        sd s11, 104(a0)
    80002bec:	07b53423          	sd	s11,104(a0)

        ld ra, 0(a1)
    80002bf0:	0005b083          	ld	ra,0(a1)
        ld sp, 8(a1)
    80002bf4:	0085b103          	ld	sp,8(a1)
        ld s0, 16(a1)
    80002bf8:	6980                	ld	s0,16(a1)
        ld s1, 24(a1)
    80002bfa:	6d84                	ld	s1,24(a1)
        ld s2, 32(a1)
    80002bfc:	0205b903          	ld	s2,32(a1)
        ld s3, 40(a1)
    80002c00:	0285b983          	ld	s3,40(a1)
        ld s4, 48(a1)
    80002c04:	0305ba03          	ld	s4,48(a1)
        ld s5, 56(a1)
    80002c08:	0385ba83          	ld	s5,56(a1)
        ld s6, 64(a1)
    80002c0c:	0405bb03          	ld	s6,64(a1)
        ld s7, 72(a1)
    80002c10:	0485bb83          	ld	s7,72(a1)
        ld s8, 80(a1)
    80002c14:	0505bc03          	ld	s8,80(a1)
        ld s9, 88(a1)
    80002c18:	0585bc83          	ld	s9,88(a1)
        ld s10, 96(a1)
    80002c1c:	0605bd03          	ld	s10,96(a1)
        ld s11, 104(a1)
    80002c20:	0685bd83          	ld	s11,104(a1)
        
        ret
    80002c24:	8082                	ret

0000000080002c26 <trapinit>:

extern int devintr();

void
trapinit(void)
{
    80002c26:	1141                	addi	sp,sp,-16
    80002c28:	e406                	sd	ra,8(sp)
    80002c2a:	e022                	sd	s0,0(sp)
    80002c2c:	0800                	addi	s0,sp,16
  initlock(&tickslock, "time");
    80002c2e:	00005597          	auipc	a1,0x5
    80002c32:	66258593          	addi	a1,a1,1634 # 80008290 <etext+0x290>
    80002c36:	00017517          	auipc	a0,0x17
    80002c3a:	2aa50513          	addi	a0,a0,682 # 80019ee0 <tickslock>
    80002c3e:	f1ffd0ef          	jal	80000b5c <initlock>
}
    80002c42:	60a2                	ld	ra,8(sp)
    80002c44:	6402                	ld	s0,0(sp)
    80002c46:	0141                	addi	sp,sp,16
    80002c48:	8082                	ret

0000000080002c4a <trapinithart>:

// set up to take exceptions and traps while in the kernel.
void
trapinithart(void)
{
    80002c4a:	1141                	addi	sp,sp,-16
    80002c4c:	e422                	sd	s0,8(sp)
    80002c4e:	0800                	addi	s0,sp,16
  asm volatile("csrw stvec, %0" : : "r"(x));
    80002c50:	00003797          	auipc	a5,0x3
    80002c54:	47078793          	addi	a5,a5,1136 # 800060c0 <kernelvec>
    80002c58:	10579073          	csrw	stvec,a5
  w_stvec((uint64)kernelvec);
}
    80002c5c:	6422                	ld	s0,8(sp)
    80002c5e:	0141                	addi	sp,sp,16
    80002c60:	8082                	ret

0000000080002c62 <prepare_return>:
//
// set up trapframe and control registers for a return to user space
//
void
prepare_return(void)
{
    80002c62:	1141                	addi	sp,sp,-16
    80002c64:	e406                	sd	ra,8(sp)
    80002c66:	e022                	sd	s0,0(sp)
    80002c68:	0800                	addi	s0,sp,16
  struct proc *p = myproc();
    80002c6a:	8a2ff0ef          	jal	80001d0c <myproc>
  __asm__ __volatile__("csrc sstatus, %0" ::"rK"(x) : "memory");
    80002c6e:	10017073          	csrci	sstatus,2
  // kerneltrap() to usertrap(). because a trap from kernel
  // code to usertrap would be a disaster, turn off interrupts.
  intr_off();

  // send syscalls, interrupts, and exceptions to uservec in trampoline.S
  uint64 trampoline_uservec = TRAMPOLINE + (uservec - trampoline);
    80002c72:	04000737          	lui	a4,0x4000
    80002c76:	177d                	addi	a4,a4,-1 # 3ffffff <_entry-0x7c000001>
    80002c78:	0732                	slli	a4,a4,0xc
    80002c7a:	00004797          	auipc	a5,0x4
    80002c7e:	38678793          	addi	a5,a5,902 # 80007000 <_trampoline>
    80002c82:	00004697          	auipc	a3,0x4
    80002c86:	37e68693          	addi	a3,a3,894 # 80007000 <_trampoline>
    80002c8a:	8f95                	sub	a5,a5,a3
    80002c8c:	97ba                	add	a5,a5,a4
  asm volatile("csrw stvec, %0" : : "r"(x));
    80002c8e:	10579073          	csrw	stvec,a5
  w_stvec(trampoline_uservec);

  // set up trapframe values that uservec will need when
  // the process next traps into the kernel.
  p->trapframe->kernel_satp = r_satp();         // kernel page table
    80002c92:	6d3c                	ld	a5,88(a0)
  asm volatile("csrr %0, satp" : "=r"(x));
    80002c94:	18002773          	csrr	a4,satp
    80002c98:	e398                	sd	a4,0(a5)
  p->trapframe->kernel_sp = p->kstack + PGSIZE; // process's kernel stack
    80002c9a:	6d38                	ld	a4,88(a0)
    80002c9c:	613c                	ld	a5,64(a0)
    80002c9e:	6685                	lui	a3,0x1
    80002ca0:	97b6                	add	a5,a5,a3
    80002ca2:	e71c                	sd	a5,8(a4)
  p->trapframe->kernel_trap = (uint64)usertrap;
    80002ca4:	6d3c                	ld	a5,88(a0)
    80002ca6:	00000717          	auipc	a4,0x0
    80002caa:	10c70713          	addi	a4,a4,268 # 80002db2 <usertrap>
    80002cae:	eb98                	sd	a4,16(a5)
  p->trapframe->kernel_hartid = r_tp(); // hartid for cpuid()
    80002cb0:	6d3c                	ld	a5,88(a0)
  asm volatile("mv %0, tp" : "=r"(x));
    80002cb2:	8712                	mv	a4,tp
    80002cb4:	f398                	sd	a4,32(a5)
  asm volatile("csrr %0, sstatus" : "=r"(x));
    80002cb6:	100027f3          	csrr	a5,sstatus
  // set up the registers that trampoline.S's sret will use
  // to get to user space.

  // set S Previous Privilege mode to User.
  unsigned long x = r_sstatus();
  x &= ~SSTATUS_SPP; // clear SPP to 0 for user mode
    80002cba:	eff7f793          	andi	a5,a5,-257
  x |= SSTATUS_SPIE; // enable interrupts in user mode
    80002cbe:	0207e793          	ori	a5,a5,32
  asm volatile("csrw sstatus, %0" : : "r"(x));
    80002cc2:	10079073          	csrw	sstatus,a5
  w_sstatus(x);

  // set S Exception Program Counter to the saved user pc.
  w_sepc(p->trapframe->epc);
    80002cc6:	6d3c                	ld	a5,88(a0)
  asm volatile("csrw sepc, %0" : : "r"(x));
    80002cc8:	6f9c                	ld	a5,24(a5)
    80002cca:	14179073          	csrw	sepc,a5
}
    80002cce:	60a2                	ld	ra,8(sp)
    80002cd0:	6402                	ld	s0,0(sp)
    80002cd2:	0141                	addi	sp,sp,16
    80002cd4:	8082                	ret

0000000080002cd6 <clockintr>:
  w_sstatus(sstatus);
}

void
clockintr()
{
    80002cd6:	1141                	addi	sp,sp,-16
    80002cd8:	e406                	sd	ra,8(sp)
    80002cda:	e022                	sd	s0,0(sp)
    80002cdc:	0800                	addi	s0,sp,16
  if(cpuid() == 0){
    80002cde:	802ff0ef          	jal	80001ce0 <cpuid>
    80002ce2:	cd11                	beqz	a0,80002cfe <clockintr+0x28>
  asm volatile("csrr %0, time" : "=r"(x));
    80002ce4:	c01027f3          	rdtime	a5
  }

  // ask for the next timer interrupt. this also clears
  // the interrupt request. 1000000 is about a tenth
  // of a second.
  w_stimecmp(r_time() + 1000000);
    80002ce8:	000f4737          	lui	a4,0xf4
    80002cec:	24070713          	addi	a4,a4,576 # f4240 <_entry-0x7ff0bdc0>
    80002cf0:	97ba                	add	a5,a5,a4
  asm volatile("csrw 0x14d, %0" : : "r"(x));
    80002cf2:	14d79073          	csrw	stimecmp,a5
}
    80002cf6:	60a2                	ld	ra,8(sp)
    80002cf8:	6402                	ld	s0,0(sp)
    80002cfa:	0141                	addi	sp,sp,16
    80002cfc:	8082                	ret
    acquire(&tickslock);
    80002cfe:	00017517          	auipc	a0,0x17
    80002d02:	1e250513          	addi	a0,a0,482 # 80019ee0 <tickslock>
    80002d06:	ecdfd0ef          	jal	80000bd2 <acquire>
    ticks++;
    80002d0a:	00009717          	auipc	a4,0x9
    80002d0e:	c7670713          	addi	a4,a4,-906 # 8000b980 <ticks>
    80002d12:	431c                	lw	a5,0(a4)
    80002d14:	2785                	addiw	a5,a5,1
    80002d16:	c31c                	sw	a5,0(a4)
    if (ticks % 64 == 0) {
    80002d18:	03f7f793          	andi	a5,a5,63
    80002d1c:	cf91                	beqz	a5,80002d38 <clockintr+0x62>
    wakeup(&ticks);
    80002d1e:	00009517          	auipc	a0,0x9
    80002d22:	c6250513          	addi	a0,a0,-926 # 8000b980 <ticks>
    80002d26:	eeeff0ef          	jal	80002414 <wakeup>
    release(&tickslock);
    80002d2a:	00017517          	auipc	a0,0x17
    80002d2e:	1b650513          	addi	a0,a0,438 # 80019ee0 <tickslock>
    80002d32:	f2dfd0ef          	jal	80000c5e <release>
    80002d36:	b77d                	j	80002ce4 <clockintr+0xe>
      mlfq_boost();
    80002d38:	e39ff0ef          	jal	80002b70 <mlfq_boost>
    80002d3c:	b7cd                	j	80002d1e <clockintr+0x48>

0000000080002d3e <devintr>:
// returns 2 if timer interrupt,
// 1 if other device,
// 0 if not recognized.
int
devintr()
{
    80002d3e:	1101                	addi	sp,sp,-32
    80002d40:	ec06                	sd	ra,24(sp)
    80002d42:	e822                	sd	s0,16(sp)
    80002d44:	1000                	addi	s0,sp,32
  asm volatile("csrr %0, scause" : "=r"(x));
    80002d46:	14202773          	csrr	a4,scause
  uint64 scause = r_scause();

  if (scause == 0x8000000000000009L) {
    80002d4a:	57fd                	li	a5,-1
    80002d4c:	17fe                	slli	a5,a5,0x3f
    80002d4e:	07a5                	addi	a5,a5,9
    80002d50:	00f70c63          	beq	a4,a5,80002d68 <devintr+0x2a>
    // now allowed to interrupt again.
    if (irq)
      plic_complete(irq);

    return 1;
  } else if (scause == 0x8000000000000005L) {
    80002d54:	57fd                	li	a5,-1
    80002d56:	17fe                	slli	a5,a5,0x3f
    80002d58:	0795                	addi	a5,a5,5
    // timer interrupt.
    clockintr();
    return 2;
  } else {
    return 0;
    80002d5a:	4501                	li	a0,0
  } else if (scause == 0x8000000000000005L) {
    80002d5c:	04f70763          	beq	a4,a5,80002daa <devintr+0x6c>
  }
}
    80002d60:	60e2                	ld	ra,24(sp)
    80002d62:	6442                	ld	s0,16(sp)
    80002d64:	6105                	addi	sp,sp,32
    80002d66:	8082                	ret
    80002d68:	e426                	sd	s1,8(sp)
    int irq = plic_claim();
    80002d6a:	402030ef          	jal	8000616c <plic_claim>
    80002d6e:	84aa                	mv	s1,a0
    if (irq == UART0_IRQ) {
    80002d70:	47a9                	li	a5,10
    80002d72:	00f50963          	beq	a0,a5,80002d84 <devintr+0x46>
    } else if (irq == VIRTIO0_IRQ) {
    80002d76:	4785                	li	a5,1
    80002d78:	00f50963          	beq	a0,a5,80002d8a <devintr+0x4c>
    return 1;
    80002d7c:	4505                	li	a0,1
    } else if (irq) {
    80002d7e:	e889                	bnez	s1,80002d90 <devintr+0x52>
    80002d80:	64a2                	ld	s1,8(sp)
    80002d82:	bff9                	j	80002d60 <devintr+0x22>
      uartintr();
    80002d84:	c09fd0ef          	jal	8000098c <uartintr>
    if (irq)
    80002d88:	a819                	j	80002d9e <devintr+0x60>
      virtio_disk_intr();
    80002d8a:	0c7030ef          	jal	80006650 <virtio_disk_intr>
    if (irq)
    80002d8e:	a801                	j	80002d9e <devintr+0x60>
      printk("unexpected interrupt irq=%d\n", irq);
    80002d90:	85a6                	mv	a1,s1
    80002d92:	00005517          	auipc	a0,0x5
    80002d96:	50650513          	addi	a0,a0,1286 # 80008298 <etext+0x298>
    80002d9a:	f70fd0ef          	jal	8000050a <printk>
      plic_complete(irq);
    80002d9e:	8526                	mv	a0,s1
    80002da0:	3ec030ef          	jal	8000618c <plic_complete>
    return 1;
    80002da4:	4505                	li	a0,1
    80002da6:	64a2                	ld	s1,8(sp)
    80002da8:	bf65                	j	80002d60 <devintr+0x22>
    clockintr();
    80002daa:	f2dff0ef          	jal	80002cd6 <clockintr>
    return 2;
    80002dae:	4509                	li	a0,2
    80002db0:	bf45                	j	80002d60 <devintr+0x22>

0000000080002db2 <usertrap>:
{
    80002db2:	1101                	addi	sp,sp,-32
    80002db4:	ec06                	sd	ra,24(sp)
    80002db6:	e822                	sd	s0,16(sp)
    80002db8:	e426                	sd	s1,8(sp)
    80002dba:	e04a                	sd	s2,0(sp)
    80002dbc:	1000                	addi	s0,sp,32
  asm volatile("csrr %0, sstatus" : "=r"(x));
    80002dbe:	100027f3          	csrr	a5,sstatus
  if ((r_sstatus() & SSTATUS_SPP) != 0)
    80002dc2:	1007f793          	andi	a5,a5,256
    80002dc6:	eba5                	bnez	a5,80002e36 <usertrap+0x84>
  asm volatile("csrw stvec, %0" : : "r"(x));
    80002dc8:	00003797          	auipc	a5,0x3
    80002dcc:	2f878793          	addi	a5,a5,760 # 800060c0 <kernelvec>
    80002dd0:	10579073          	csrw	stvec,a5
  struct proc *p = myproc();
    80002dd4:	f39fe0ef          	jal	80001d0c <myproc>
    80002dd8:	84aa                	mv	s1,a0
  p->trapframe->epc = r_sepc();
    80002dda:	6d3c                	ld	a5,88(a0)
  asm volatile("csrr %0, sepc" : "=r"(x));
    80002ddc:	14102773          	csrr	a4,sepc
    80002de0:	ef98                	sd	a4,24(a5)
  asm volatile("csrr %0, scause" : "=r"(x));
    80002de2:	14202773          	csrr	a4,scause
  if (r_scause() == 8) {
    80002de6:	47a1                	li	a5,8
    80002de8:	04f70d63          	beq	a4,a5,80002e42 <usertrap+0x90>
  } else if ((which_dev = devintr()) != 0) {
    80002dec:	f53ff0ef          	jal	80002d3e <devintr>
    80002df0:	892a                	mv	s2,a0
    80002df2:	e54d                	bnez	a0,80002e9c <usertrap+0xea>
    80002df4:	14202773          	csrr	a4,scause
  } else if ((r_scause() == 15 || r_scause() == 13) &&
    80002df8:	47bd                	li	a5,15
    80002dfa:	08f70463          	beq	a4,a5,80002e82 <usertrap+0xd0>
    80002dfe:	14202773          	csrr	a4,scause
    80002e02:	47b5                	li	a5,13
    80002e04:	06f70f63          	beq	a4,a5,80002e82 <usertrap+0xd0>
    80002e08:	142025f3          	csrr	a1,scause
    printk("usertrap(): unexpected scause 0x%lx pid=%d\n", r_scause(), p->pid);
    80002e0c:	5890                	lw	a2,48(s1)
    80002e0e:	00005517          	auipc	a0,0x5
    80002e12:	4ca50513          	addi	a0,a0,1226 # 800082d8 <etext+0x2d8>
    80002e16:	ef4fd0ef          	jal	8000050a <printk>
  asm volatile("csrr %0, sepc" : "=r"(x));
    80002e1a:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r"(x));
    80002e1e:	14302673          	csrr	a2,stval
    printk("            sepc=0x%lx stval=0x%lx\n", r_sepc(), r_stval());
    80002e22:	00005517          	auipc	a0,0x5
    80002e26:	4e650513          	addi	a0,a0,1254 # 80008308 <etext+0x308>
    80002e2a:	ee0fd0ef          	jal	8000050a <printk>
    setkilled(p);
    80002e2e:	8526                	mv	a0,s1
    80002e30:	faeff0ef          	jal	800025de <setkilled>
    80002e34:	a015                	j	80002e58 <usertrap+0xa6>
    panic("usertrap: not from user mode");
    80002e36:	00005517          	auipc	a0,0x5
    80002e3a:	48250513          	addi	a0,a0,1154 # 800082b8 <etext+0x2b8>
    80002e3e:	9b3fd0ef          	jal	800007f0 <panic>
    if (killed(p))
    80002e42:	fc0ff0ef          	jal	80002602 <killed>
    80002e46:	e915                	bnez	a0,80002e7a <usertrap+0xc8>
    p->trapframe->epc += 4;
    80002e48:	6cb8                	ld	a4,88(s1)
    80002e4a:	6f1c                	ld	a5,24(a4)
    80002e4c:	0791                	addi	a5,a5,4
    80002e4e:	ef1c                	sd	a5,24(a4)
  __asm__ __volatile__("csrs sstatus, %0" ::"rK"(x) : "memory");
    80002e50:	10016073          	csrsi	sstatus,2
    syscall();
    80002e54:	268000ef          	jal	800030bc <syscall>
  if (killed(p))
    80002e58:	8526                	mv	a0,s1
    80002e5a:	fa8ff0ef          	jal	80002602 <killed>
    80002e5e:	e521                	bnez	a0,80002ea6 <usertrap+0xf4>
  prepare_return();
    80002e60:	e03ff0ef          	jal	80002c62 <prepare_return>
  uint64 satp = MAKE_SATP(p->pagetable);
    80002e64:	68a8                	ld	a0,80(s1)
    80002e66:	8131                	srli	a0,a0,0xc
    80002e68:	57fd                	li	a5,-1
    80002e6a:	17fe                	slli	a5,a5,0x3f
    80002e6c:	8d5d                	or	a0,a0,a5
}
    80002e6e:	60e2                	ld	ra,24(sp)
    80002e70:	6442                	ld	s0,16(sp)
    80002e72:	64a2                	ld	s1,8(sp)
    80002e74:	6902                	ld	s2,0(sp)
    80002e76:	6105                	addi	sp,sp,32
    80002e78:	8082                	ret
      kexit(-1);
    80002e7a:	557d                	li	a0,-1
    80002e7c:	e54ff0ef          	jal	800024d0 <kexit>
    80002e80:	b7e1                	j	80002e48 <usertrap+0x96>
  asm volatile("csrr %0, stval" : "=r"(x));
    80002e82:	14302673          	csrr	a2,stval
  asm volatile("csrr %0, scause" : "=r"(x));
    80002e86:	142026f3          	csrr	a3,scause
             vmfault(p->pagetable, p->sz, r_stval(),
    80002e8a:	16cd                	addi	a3,a3,-13 # ff3 <_entry-0x7ffff00d>
    80002e8c:	0016b693          	seqz	a3,a3
    80002e90:	64ac                	ld	a1,72(s1)
    80002e92:	68a8                	ld	a0,80(s1)
    80002e94:	965fe0ef          	jal	800017f8 <vmfault>
  } else if ((r_scause() == 15 || r_scause() == 13) &&
    80002e98:	f161                	bnez	a0,80002e58 <usertrap+0xa6>
    80002e9a:	b7bd                	j	80002e08 <usertrap+0x56>
  if (killed(p))
    80002e9c:	8526                	mv	a0,s1
    80002e9e:	f64ff0ef          	jal	80002602 <killed>
    80002ea2:	c511                	beqz	a0,80002eae <usertrap+0xfc>
    80002ea4:	a011                	j	80002ea8 <usertrap+0xf6>
    80002ea6:	4901                	li	s2,0
    kexit(-1);
    80002ea8:	557d                	li	a0,-1
    80002eaa:	e26ff0ef          	jal	800024d0 <kexit>
  if(which_dev == 2) {
    80002eae:	4789                	li	a5,2
    80002eb0:	faf918e3          	bne	s2,a5,80002e60 <usertrap+0xae>
    if(mlfq_tick(p)) {
    80002eb4:	8526                	mv	a0,s1
    80002eb6:	be9ff0ef          	jal	80002a9e <mlfq_tick>
    80002eba:	d15d                	beqz	a0,80002e60 <usertrap+0xae>
    yield();
    80002ebc:	cc0ff0ef          	jal	8000237c <yield>
    80002ec0:	b745                	j	80002e60 <usertrap+0xae>

0000000080002ec2 <kerneltrap>:
{
    80002ec2:	7179                	addi	sp,sp,-48
    80002ec4:	f406                	sd	ra,40(sp)
    80002ec6:	f022                	sd	s0,32(sp)
    80002ec8:	ec26                	sd	s1,24(sp)
    80002eca:	e84a                	sd	s2,16(sp)
    80002ecc:	e44e                	sd	s3,8(sp)
    80002ece:	1800                	addi	s0,sp,48
  asm volatile("csrr %0, sepc" : "=r"(x));
    80002ed0:	14102973          	csrr	s2,sepc
  asm volatile("csrr %0, sstatus" : "=r"(x));
    80002ed4:	100024f3          	csrr	s1,sstatus
  asm volatile("csrr %0, scause" : "=r"(x));
    80002ed8:	142029f3          	csrr	s3,scause
  if ((sstatus & SSTATUS_SPP) == 0)
    80002edc:	1004f793          	andi	a5,s1,256
    80002ee0:	c795                	beqz	a5,80002f0c <kerneltrap+0x4a>
  asm volatile("csrr %0, sstatus" : "=r"(x));
    80002ee2:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80002ee6:	8b89                	andi	a5,a5,2
  if (intr_get() != 0)
    80002ee8:	eb85                	bnez	a5,80002f18 <kerneltrap+0x56>
  if ((which_dev = devintr()) == 0) {
    80002eea:	e55ff0ef          	jal	80002d3e <devintr>
    80002eee:	c91d                	beqz	a0,80002f24 <kerneltrap+0x62>
  if(which_dev == 2 && myproc() != 0 && myproc()->state == RUNNING) {
    80002ef0:	4789                	li	a5,2
    80002ef2:	04f50a63          	beq	a0,a5,80002f46 <kerneltrap+0x84>
  asm volatile("csrw sepc, %0" : : "r"(x));
    80002ef6:	14191073          	csrw	sepc,s2
  asm volatile("csrw sstatus, %0" : : "r"(x));
    80002efa:	10049073          	csrw	sstatus,s1
}
    80002efe:	70a2                	ld	ra,40(sp)
    80002f00:	7402                	ld	s0,32(sp)
    80002f02:	64e2                	ld	s1,24(sp)
    80002f04:	6942                	ld	s2,16(sp)
    80002f06:	69a2                	ld	s3,8(sp)
    80002f08:	6145                	addi	sp,sp,48
    80002f0a:	8082                	ret
    panic("kerneltrap: not from supervisor mode");
    80002f0c:	00005517          	auipc	a0,0x5
    80002f10:	42450513          	addi	a0,a0,1060 # 80008330 <etext+0x330>
    80002f14:	8ddfd0ef          	jal	800007f0 <panic>
    panic("kerneltrap: interrupts enabled");
    80002f18:	00005517          	auipc	a0,0x5
    80002f1c:	44050513          	addi	a0,a0,1088 # 80008358 <etext+0x358>
    80002f20:	8d1fd0ef          	jal	800007f0 <panic>
  asm volatile("csrr %0, sepc" : "=r"(x));
    80002f24:	14102673          	csrr	a2,sepc
  asm volatile("csrr %0, stval" : "=r"(x));
    80002f28:	143026f3          	csrr	a3,stval
    printk("scause=0x%lx sepc=0x%lx stval=0x%lx\n", scause, r_sepc(),
    80002f2c:	85ce                	mv	a1,s3
    80002f2e:	00005517          	auipc	a0,0x5
    80002f32:	44a50513          	addi	a0,a0,1098 # 80008378 <etext+0x378>
    80002f36:	dd4fd0ef          	jal	8000050a <printk>
    panic("kerneltrap");
    80002f3a:	00005517          	auipc	a0,0x5
    80002f3e:	46650513          	addi	a0,a0,1126 # 800083a0 <etext+0x3a0>
    80002f42:	8affd0ef          	jal	800007f0 <panic>
  if(which_dev == 2 && myproc() != 0 && myproc()->state == RUNNING) {
    80002f46:	dc7fe0ef          	jal	80001d0c <myproc>
    80002f4a:	d555                	beqz	a0,80002ef6 <kerneltrap+0x34>
    80002f4c:	dc1fe0ef          	jal	80001d0c <myproc>
    80002f50:	4d18                	lw	a4,24(a0)
    80002f52:	4791                	li	a5,4
    80002f54:	faf711e3          	bne	a4,a5,80002ef6 <kerneltrap+0x34>
    if(mlfq_tick(myproc())) {
    80002f58:	db5fe0ef          	jal	80001d0c <myproc>
    80002f5c:	b43ff0ef          	jal	80002a9e <mlfq_tick>
    80002f60:	d959                	beqz	a0,80002ef6 <kerneltrap+0x34>
      yield();
    80002f62:	c1aff0ef          	jal	8000237c <yield>
    80002f66:	bf41                	j	80002ef6 <kerneltrap+0x34>

0000000080002f68 <argraw>:
  return strlen(buf);
}

static uint64
argraw(int n)
{
    80002f68:	1101                	addi	sp,sp,-32
    80002f6a:	ec06                	sd	ra,24(sp)
    80002f6c:	e822                	sd	s0,16(sp)
    80002f6e:	e426                	sd	s1,8(sp)
    80002f70:	1000                	addi	s0,sp,32
    80002f72:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80002f74:	d99fe0ef          	jal	80001d0c <myproc>
  switch (n) {
    80002f78:	4795                	li	a5,5
    80002f7a:	0497e163          	bltu	a5,s1,80002fbc <argraw+0x54>
    80002f7e:	048a                	slli	s1,s1,0x2
    80002f80:	00006717          	auipc	a4,0x6
    80002f84:	98870713          	addi	a4,a4,-1656 # 80008908 <mlfq_slices+0x10>
    80002f88:	94ba                	add	s1,s1,a4
    80002f8a:	409c                	lw	a5,0(s1)
    80002f8c:	97ba                	add	a5,a5,a4
    80002f8e:	8782                	jr	a5
  case 0:
    return p->trapframe->a0;
    80002f90:	6d3c                	ld	a5,88(a0)
    80002f92:	7ba8                	ld	a0,112(a5)
  case 5:
    return p->trapframe->a5;
  }
  panic("argraw");
  return -1;
}
    80002f94:	60e2                	ld	ra,24(sp)
    80002f96:	6442                	ld	s0,16(sp)
    80002f98:	64a2                	ld	s1,8(sp)
    80002f9a:	6105                	addi	sp,sp,32
    80002f9c:	8082                	ret
    return p->trapframe->a1;
    80002f9e:	6d3c                	ld	a5,88(a0)
    80002fa0:	7fa8                	ld	a0,120(a5)
    80002fa2:	bfcd                	j	80002f94 <argraw+0x2c>
    return p->trapframe->a2;
    80002fa4:	6d3c                	ld	a5,88(a0)
    80002fa6:	63c8                	ld	a0,128(a5)
    80002fa8:	b7f5                	j	80002f94 <argraw+0x2c>
    return p->trapframe->a3;
    80002faa:	6d3c                	ld	a5,88(a0)
    80002fac:	67c8                	ld	a0,136(a5)
    80002fae:	b7dd                	j	80002f94 <argraw+0x2c>
    return p->trapframe->a4;
    80002fb0:	6d3c                	ld	a5,88(a0)
    80002fb2:	6bc8                	ld	a0,144(a5)
    80002fb4:	b7c5                	j	80002f94 <argraw+0x2c>
    return p->trapframe->a5;
    80002fb6:	6d3c                	ld	a5,88(a0)
    80002fb8:	6fc8                	ld	a0,152(a5)
    80002fba:	bfe9                	j	80002f94 <argraw+0x2c>
  panic("argraw");
    80002fbc:	00005517          	auipc	a0,0x5
    80002fc0:	3f450513          	addi	a0,a0,1012 # 800083b0 <etext+0x3b0>
    80002fc4:	82dfd0ef          	jal	800007f0 <panic>

0000000080002fc8 <fetchaddr>:
{
    80002fc8:	1101                	addi	sp,sp,-32
    80002fca:	ec06                	sd	ra,24(sp)
    80002fcc:	e822                	sd	s0,16(sp)
    80002fce:	e426                	sd	s1,8(sp)
    80002fd0:	e04a                	sd	s2,0(sp)
    80002fd2:	1000                	addi	s0,sp,32
    80002fd4:	84aa                	mv	s1,a0
    80002fd6:	892e                	mv	s2,a1
  struct proc *p = myproc();
    80002fd8:	d35fe0ef          	jal	80001d0c <myproc>
  if (addr >= p->sz ||
    80002fdc:	652c                	ld	a1,72(a0)
    80002fde:	02b4f663          	bgeu	s1,a1,8000300a <fetchaddr+0x42>
      addr + sizeof(uint64) > p->sz) // both tests needed, in case of overflow
    80002fe2:	00848793          	addi	a5,s1,8
  if (addr >= p->sz ||
    80002fe6:	02f5e463          	bltu	a1,a5,8000300e <fetchaddr+0x46>
  if (copyin(p->pagetable, p->sz, (char *)ip, addr, sizeof(*ip)) != 0)
    80002fea:	4721                	li	a4,8
    80002fec:	86a6                	mv	a3,s1
    80002fee:	864a                	mv	a2,s2
    80002ff0:	6928                	ld	a0,80(a0)
    80002ff2:	96ffe0ef          	jal	80001960 <copyin>
    80002ff6:	00a03533          	snez	a0,a0
    80002ffa:	40a00533          	neg	a0,a0
}
    80002ffe:	60e2                	ld	ra,24(sp)
    80003000:	6442                	ld	s0,16(sp)
    80003002:	64a2                	ld	s1,8(sp)
    80003004:	6902                	ld	s2,0(sp)
    80003006:	6105                	addi	sp,sp,32
    80003008:	8082                	ret
    return -1;
    8000300a:	557d                	li	a0,-1
    8000300c:	bfcd                	j	80002ffe <fetchaddr+0x36>
    8000300e:	557d                	li	a0,-1
    80003010:	b7fd                	j	80002ffe <fetchaddr+0x36>

0000000080003012 <fetchstr>:
{
    80003012:	7179                	addi	sp,sp,-48
    80003014:	f406                	sd	ra,40(sp)
    80003016:	f022                	sd	s0,32(sp)
    80003018:	ec26                	sd	s1,24(sp)
    8000301a:	e84a                	sd	s2,16(sp)
    8000301c:	e44e                	sd	s3,8(sp)
    8000301e:	1800                	addi	s0,sp,48
    80003020:	892a                	mv	s2,a0
    80003022:	84ae                	mv	s1,a1
    80003024:	89b2                	mv	s3,a2
  struct proc *p = myproc();
    80003026:	ce7fe0ef          	jal	80001d0c <myproc>
  if (copyinstr(p->pagetable, p->sz, buf, addr, max) < 0)
    8000302a:	874e                	mv	a4,s3
    8000302c:	86ca                	mv	a3,s2
    8000302e:	8626                	mv	a2,s1
    80003030:	652c                	ld	a1,72(a0)
    80003032:	6928                	ld	a0,80(a0)
    80003034:	9c3fe0ef          	jal	800019f6 <copyinstr>
    80003038:	00054c63          	bltz	a0,80003050 <fetchstr+0x3e>
  return strlen(buf);
    8000303c:	8526                	mv	a0,s1
    8000303e:	dc9fd0ef          	jal	80000e06 <strlen>
}
    80003042:	70a2                	ld	ra,40(sp)
    80003044:	7402                	ld	s0,32(sp)
    80003046:	64e2                	ld	s1,24(sp)
    80003048:	6942                	ld	s2,16(sp)
    8000304a:	69a2                	ld	s3,8(sp)
    8000304c:	6145                	addi	sp,sp,48
    8000304e:	8082                	ret
    return -1;
    80003050:	557d                	li	a0,-1
    80003052:	bfc5                	j	80003042 <fetchstr+0x30>

0000000080003054 <argint>:

// Fetch the nth 32-bit system call argument.
void
argint(int n, int *ip)
{
    80003054:	1101                	addi	sp,sp,-32
    80003056:	ec06                	sd	ra,24(sp)
    80003058:	e822                	sd	s0,16(sp)
    8000305a:	e426                	sd	s1,8(sp)
    8000305c:	1000                	addi	s0,sp,32
    8000305e:	84ae                	mv	s1,a1
  *ip = argraw(n);
    80003060:	f09ff0ef          	jal	80002f68 <argraw>
    80003064:	c088                	sw	a0,0(s1)
}
    80003066:	60e2                	ld	ra,24(sp)
    80003068:	6442                	ld	s0,16(sp)
    8000306a:	64a2                	ld	s1,8(sp)
    8000306c:	6105                	addi	sp,sp,32
    8000306e:	8082                	ret

0000000080003070 <argaddr>:
// Retrieve an argument as a pointer.
// Doesn't check for legality, since
// copyin/copyout will do that.
void
argaddr(int n, uint64 *ip)
{
    80003070:	1101                	addi	sp,sp,-32
    80003072:	ec06                	sd	ra,24(sp)
    80003074:	e822                	sd	s0,16(sp)
    80003076:	e426                	sd	s1,8(sp)
    80003078:	1000                	addi	s0,sp,32
    8000307a:	84ae                	mv	s1,a1
  *ip = argraw(n);
    8000307c:	eedff0ef          	jal	80002f68 <argraw>
    80003080:	e088                	sd	a0,0(s1)
}
    80003082:	60e2                	ld	ra,24(sp)
    80003084:	6442                	ld	s0,16(sp)
    80003086:	64a2                	ld	s1,8(sp)
    80003088:	6105                	addi	sp,sp,32
    8000308a:	8082                	ret

000000008000308c <argstr>:
// Fetch the nth word-sized system call argument as a null-terminated string.
// Copies into buf, at most max.
// Returns string length if OK (not including nul), -1 if error.
int
argstr(int n, char *buf, int max)
{
    8000308c:	7179                	addi	sp,sp,-48
    8000308e:	f406                	sd	ra,40(sp)
    80003090:	f022                	sd	s0,32(sp)
    80003092:	ec26                	sd	s1,24(sp)
    80003094:	e84a                	sd	s2,16(sp)
    80003096:	1800                	addi	s0,sp,48
    80003098:	84ae                	mv	s1,a1
    8000309a:	8932                	mv	s2,a2
  uint64 addr;
  argaddr(n, &addr);
    8000309c:	fd840593          	addi	a1,s0,-40
    800030a0:	fd1ff0ef          	jal	80003070 <argaddr>
  return fetchstr(addr, buf, max);
    800030a4:	864a                	mv	a2,s2
    800030a6:	85a6                	mv	a1,s1
    800030a8:	fd843503          	ld	a0,-40(s0)
    800030ac:	f67ff0ef          	jal	80003012 <fetchstr>
}
    800030b0:	70a2                	ld	ra,40(sp)
    800030b2:	7402                	ld	s0,32(sp)
    800030b4:	64e2                	ld	s1,24(sp)
    800030b6:	6942                	ld	s2,16(sp)
    800030b8:	6145                	addi	sp,sp,48
    800030ba:	8082                	ret

00000000800030bc <syscall>:
};


void
syscall(void)
{
    800030bc:	7119                	addi	sp,sp,-128
    800030be:	fc86                	sd	ra,120(sp)
    800030c0:	f8a2                	sd	s0,112(sp)
    800030c2:	f4a6                	sd	s1,104(sp)
    800030c4:	f0ca                	sd	s2,96(sp)
    800030c6:	ecce                	sd	s3,88(sp)
    800030c8:	e8d2                	sd	s4,80(sp)
    800030ca:	0100                	addi	s0,sp,128
  int num;
  struct proc *p = myproc();
    800030cc:	c41fe0ef          	jal	80001d0c <myproc>
    800030d0:	84aa                	mv	s1,a0

  num = p->trapframe->a7; // System call number is in register a7
    800030d2:	05853a03          	ld	s4,88(a0)
    800030d6:	0a8a3983          	ld	s3,168(s4)
    800030da:	0009891b          	sext.w	s2,s3
  if(num > 0 && num < NELEM(syscalls) && syscalls[num]) {
    800030de:	fff9871b          	addiw	a4,s3,-1
    800030e2:	47ed                	li	a5,27
    800030e4:	0ce7e863          	bltu	a5,a4,800031b4 <syscall+0xf8>
    800030e8:	e4d6                	sd	s5,72(sp)
    800030ea:	00391713          	slli	a4,s2,0x3
    800030ee:	00006797          	auipc	a5,0x6
    800030f2:	83278793          	addi	a5,a5,-1998 # 80008920 <syscalls>
    800030f6:	97ba                	add	a5,a5,a4
    800030f8:	0007ba83          	ld	s5,0(a5)
    800030fc:	0a0a8b63          	beqz	s5,800031b2 <syscall+0xf6>
    80003100:	e0da                	sd	s6,64(sp)

    // 1. Core Constraint: Fetch string arguments BEFORE the handler overwrites them
    uint64 arg0 = p->trapframe->a0; 
    80003102:	070a3b03          	ld	s6,112(s4)
    char strarg[64];
    int has_str = 0;

    if ((p->trace_mask & (1 << num))) {
    80003106:	15852783          	lw	a5,344(a0)
    8000310a:	4127d7bb          	sraw	a5,a5,s2
    8000310e:	8b85                	andi	a5,a5,1
    80003110:	10078a63          	beqz	a5,80003224 <syscall+0x168>
      // Check if this system call takes a string as its first argument
      if (num == SYS_open || num == SYS_exec || num == 4 || // chdir
    80003114:	47d1                	li	a5,20
    80003116:	0127ea63          	bltu	a5,s2,8000312a <syscall+0x6e>
    8000311a:	001e87b7          	lui	a5,0x1e8
    8000311e:	09078793          	addi	a5,a5,144 # 1e8090 <_entry-0x7fe17f70>
    80003122:	0127d7b3          	srl	a5,a5,s2
    80003126:	8b85                	andi	a5,a5,1
    80003128:	ef89                	bnez	a5,80003142 <syscall+0x86>
        has_str = 1;
      }
    }

    // 2. Fire the underlying system call handler
    p->trapframe->a0 = syscalls[num]();
    8000312a:	9a82                	jalr	s5
    8000312c:	06aa3823          	sd	a0,112(s4)

    // 3. Print out the dynamic tracing output if tracked
    if(p->trace_mask & (1 << num)) {
    80003130:	1584a783          	lw	a5,344(s1)
    80003134:	4127d7bb          	sraw	a5,a5,s2
    80003138:	8b85                	andi	a5,a5,1
    8000313a:	e7b1                	bnez	a5,80003186 <syscall+0xca>
    8000313c:	6aa6                	ld	s5,72(sp)
    8000313e:	6b06                	ld	s6,64(sp)
    80003140:	a079                	j	800031ce <syscall+0x112>
        if (fetchstr(arg0, strarg, sizeof(strarg)) < 0) {
    80003142:	04000613          	li	a2,64
    80003146:	f8040593          	addi	a1,s0,-128
    8000314a:	855a                	mv	a0,s6
    8000314c:	ec7ff0ef          	jal	80003012 <fetchstr>
    80003150:	02054063          	bltz	a0,80003170 <syscall+0xb4>
    p->trapframe->a0 = syscalls[num]();
    80003154:	0584b983          	ld	s3,88(s1)
    80003158:	9a82                	jalr	s5
    8000315a:	06a9b823          	sd	a0,112(s3)
    if(p->trace_mask & (1 << num)) {
    8000315e:	1584a783          	lw	a5,344(s1)
    80003162:	4127d7bb          	sraw	a5,a5,s2
    80003166:	8b85                	andi	a5,a5,1
    80003168:	ebf1                	bnez	a5,8000323c <syscall+0x180>
    8000316a:	6aa6                	ld	s5,72(sp)
    8000316c:	6b06                	ld	s6,64(sp)
    8000316e:	a085                	j	800031ce <syscall+0x112>
          safestrcpy(strarg, "?", sizeof(strarg));
    80003170:	04000613          	li	a2,64
    80003174:	00005597          	auipc	a1,0x5
    80003178:	24458593          	addi	a1,a1,580 # 800083b8 <etext+0x3b8>
    8000317c:	f8040513          	addi	a0,s0,-128
    80003180:	c55fd0ef          	jal	80000dd4 <safestrcpy>
    80003184:	bfc1                	j	80003154 <syscall+0x98>
      printk("[%d] %s(", p->pid, syscall_names[num]);
    80003186:	090e                	slli	s2,s2,0x3
    80003188:	00005797          	auipc	a5,0x5
    8000318c:	79878793          	addi	a5,a5,1944 # 80008920 <syscalls>
    80003190:	97ca                	add	a5,a5,s2
    80003192:	77f0                	ld	a2,232(a5)
    80003194:	588c                	lw	a1,48(s1)
    80003196:	00005517          	auipc	a0,0x5
    8000319a:	22a50513          	addi	a0,a0,554 # 800083c0 <etext+0x3c0>
    8000319e:	b6cfd0ef          	jal	8000050a <printk>

      // Custom argument format rules matching assignment spec
      if (has_str) {
    800031a2:	a8a1                	j	800031fa <syscall+0x13e>
        if (strarg[0] == '?' && strarg[1] == '\0') {
          printk("?");
    800031a4:	00005517          	auipc	a0,0x5
    800031a8:	21450513          	addi	a0,a0,532 # 800083b8 <etext+0x3b8>
    800031ac:	b5efd0ef          	jal	8000050a <printk>
    800031b0:	a0e9                	j	8000327a <syscall+0x1be>
    800031b2:	6aa6                	ld	s5,72(sp)
      }

      printk(") -> %d\n", (int)p->trapframe->a0);
    }
  } else {
    printk("%d %s: unknown sys call %d\n",
    800031b4:	86ca                	mv	a3,s2
    800031b6:	17048613          	addi	a2,s1,368
    800031ba:	588c                	lw	a1,48(s1)
    800031bc:	00005517          	auipc	a0,0x5
    800031c0:	23450513          	addi	a0,a0,564 # 800083f0 <etext+0x3f0>
    800031c4:	b46fd0ef          	jal	8000050a <printk>
            p->pid, p->name, num);
    p->trapframe->a0 = -1;
    800031c8:	6cbc                	ld	a5,88(s1)
    800031ca:	577d                	li	a4,-1
    800031cc:	fbb8                	sd	a4,112(a5)
  }
}
    800031ce:	70e6                	ld	ra,120(sp)
    800031d0:	7446                	ld	s0,112(sp)
    800031d2:	74a6                	ld	s1,104(sp)
    800031d4:	7906                	ld	s2,96(sp)
    800031d6:	69e6                	ld	s3,88(sp)
    800031d8:	6a46                	ld	s4,80(sp)
    800031da:	6109                	addi	sp,sp,128
    800031dc:	8082                	ret
      printk("[%d] %s(", p->pid, syscall_names[num]);
    800031de:	090e                	slli	s2,s2,0x3
    800031e0:	00005797          	auipc	a5,0x5
    800031e4:	74078793          	addi	a5,a5,1856 # 80008920 <syscalls>
    800031e8:	97ca                	add	a5,a5,s2
    800031ea:	77f0                	ld	a2,232(a5)
    800031ec:	588c                	lw	a1,48(s1)
    800031ee:	00005517          	auipc	a0,0x5
    800031f2:	1d250513          	addi	a0,a0,466 # 800083c0 <etext+0x3c0>
    800031f6:	b14fd0ef          	jal	8000050a <printk>
      } else if (num == 1 || num == 11 || num == 14 || num == 21) { // fork/kfork, getpid, uptime, sync
    800031fa:	2981                	sext.w	s3,s3
    800031fc:	47d5                	li	a5,21
    800031fe:	0137ea63          	bltu	a5,s3,80003212 <syscall+0x156>
    80003202:	002057b7          	lui	a5,0x205
    80003206:	80278793          	addi	a5,a5,-2046 # 204802 <_entry-0x7fdfb7fe>
    8000320a:	0137d7b3          	srl	a5,a5,s3
    8000320e:	8b85                	andi	a5,a5,1
    80003210:	e7ad                	bnez	a5,8000327a <syscall+0x1be>
        printk("%d", (int)arg0);
    80003212:	000b059b          	sext.w	a1,s6
    80003216:	00005517          	auipc	a0,0x5
    8000321a:	1c250513          	addi	a0,a0,450 # 800083d8 <etext+0x3d8>
    8000321e:	aecfd0ef          	jal	8000050a <printk>
    80003222:	a8a1                	j	8000327a <syscall+0x1be>
    p->trapframe->a0 = syscalls[num]();
    80003224:	9a82                	jalr	s5
    80003226:	06aa3823          	sd	a0,112(s4)
    if(p->trace_mask & (1 << num)) {
    8000322a:	1584a783          	lw	a5,344(s1)
    8000322e:	4127d7bb          	sraw	a5,a5,s2
    80003232:	8b85                	andi	a5,a5,1
    80003234:	f7cd                	bnez	a5,800031de <syscall+0x122>
    80003236:	6aa6                	ld	s5,72(sp)
    80003238:	6b06                	ld	s6,64(sp)
    8000323a:	bf51                	j	800031ce <syscall+0x112>
      printk("[%d] %s(", p->pid, syscall_names[num]);
    8000323c:	090e                	slli	s2,s2,0x3
    8000323e:	00005797          	auipc	a5,0x5
    80003242:	6e278793          	addi	a5,a5,1762 # 80008920 <syscalls>
    80003246:	97ca                	add	a5,a5,s2
    80003248:	77f0                	ld	a2,232(a5)
    8000324a:	588c                	lw	a1,48(s1)
    8000324c:	00005517          	auipc	a0,0x5
    80003250:	17450513          	addi	a0,a0,372 # 800083c0 <etext+0x3c0>
    80003254:	ab6fd0ef          	jal	8000050a <printk>
        if (strarg[0] == '?' && strarg[1] == '\0') {
    80003258:	f8044703          	lbu	a4,-128(s0)
    8000325c:	03f00793          	li	a5,63
    80003260:	00f71563          	bne	a4,a5,8000326a <syscall+0x1ae>
    80003264:	f8144783          	lbu	a5,-127(s0)
    80003268:	df95                	beqz	a5,800031a4 <syscall+0xe8>
          printk("\"%s\"", strarg);
    8000326a:	f8040593          	addi	a1,s0,-128
    8000326e:	00005517          	auipc	a0,0x5
    80003272:	16250513          	addi	a0,a0,354 # 800083d0 <etext+0x3d0>
    80003276:	a94fd0ef          	jal	8000050a <printk>
      printk(") -> %d\n", (int)p->trapframe->a0);
    8000327a:	6cbc                	ld	a5,88(s1)
    8000327c:	5bac                	lw	a1,112(a5)
    8000327e:	00005517          	auipc	a0,0x5
    80003282:	16250513          	addi	a0,a0,354 # 800083e0 <etext+0x3e0>
    80003286:	a84fd0ef          	jal	8000050a <printk>
  if(num > 0 && num < NELEM(syscalls) && syscalls[num]) {
    8000328a:	6aa6                	ld	s5,72(sp)
    8000328c:	6b06                	ld	s6,64(sp)
    8000328e:	b781                	j	800031ce <syscall+0x112>

0000000080003290 <sys_exit>:
#include "kernel/sysinfo.h"
#include "kernel/vmstat.h"

uint64
sys_exit(void)
{
    80003290:	1101                	addi	sp,sp,-32
    80003292:	ec06                	sd	ra,24(sp)
    80003294:	e822                	sd	s0,16(sp)
    80003296:	1000                	addi	s0,sp,32
  int n;
  argint(0, &n);
    80003298:	fec40593          	addi	a1,s0,-20
    8000329c:	4501                	li	a0,0
    8000329e:	db7ff0ef          	jal	80003054 <argint>
  kexit(n);
    800032a2:	fec42503          	lw	a0,-20(s0)
    800032a6:	a2aff0ef          	jal	800024d0 <kexit>
  return 0; // not reached
}
    800032aa:	4501                	li	a0,0
    800032ac:	60e2                	ld	ra,24(sp)
    800032ae:	6442                	ld	s0,16(sp)
    800032b0:	6105                	addi	sp,sp,32
    800032b2:	8082                	ret

00000000800032b4 <sys_getpid>:

uint64
sys_getpid(void)
{
    800032b4:	1141                	addi	sp,sp,-16
    800032b6:	e406                	sd	ra,8(sp)
    800032b8:	e022                	sd	s0,0(sp)
    800032ba:	0800                	addi	s0,sp,16
  return myproc()->pid;
    800032bc:	a51fe0ef          	jal	80001d0c <myproc>
}
    800032c0:	5908                	lw	a0,48(a0)
    800032c2:	60a2                	ld	ra,8(sp)
    800032c4:	6402                	ld	s0,0(sp)
    800032c6:	0141                	addi	sp,sp,16
    800032c8:	8082                	ret

00000000800032ca <sys_fork>:

uint64
sys_fork(void)
{
    800032ca:	1141                	addi	sp,sp,-16
    800032cc:	e406                	sd	ra,8(sp)
    800032ce:	e022                	sd	s0,0(sp)
    800032d0:	0800                	addi	s0,sp,16
  return kfork();
    800032d2:	db7fe0ef          	jal	80002088 <kfork>
}
    800032d6:	60a2                	ld	ra,8(sp)
    800032d8:	6402                	ld	s0,0(sp)
    800032da:	0141                	addi	sp,sp,16
    800032dc:	8082                	ret

00000000800032de <sys_wait>:

uint64
sys_wait(void)
{
    800032de:	1101                	addi	sp,sp,-32
    800032e0:	ec06                	sd	ra,24(sp)
    800032e2:	e822                	sd	s0,16(sp)
    800032e4:	1000                	addi	s0,sp,32
  uint64 p;
  argaddr(0, &p);
    800032e6:	fe840593          	addi	a1,s0,-24
    800032ea:	4501                	li	a0,0
    800032ec:	d85ff0ef          	jal	80003070 <argaddr>
  return kwait(p);
    800032f0:	fe843503          	ld	a0,-24(s0)
    800032f4:	b38ff0ef          	jal	8000262c <kwait>
}
    800032f8:	60e2                	ld	ra,24(sp)
    800032fa:	6442                	ld	s0,16(sp)
    800032fc:	6105                	addi	sp,sp,32
    800032fe:	8082                	ret

0000000080003300 <sys_sbrk>:

uint64
sys_sbrk(void)
{
    80003300:	7179                	addi	sp,sp,-48
    80003302:	f406                	sd	ra,40(sp)
    80003304:	f022                	sd	s0,32(sp)
    80003306:	ec26                	sd	s1,24(sp)
    80003308:	1800                	addi	s0,sp,48
  uint64 addr;
  int t;
  int n;

  argint(0, &n);
    8000330a:	fd840593          	addi	a1,s0,-40
    8000330e:	4501                	li	a0,0
    80003310:	d45ff0ef          	jal	80003054 <argint>
  argint(1, &t);
    80003314:	fdc40593          	addi	a1,s0,-36
    80003318:	4505                	li	a0,1
    8000331a:	d3bff0ef          	jal	80003054 <argint>
  addr = myproc()->sz;
    8000331e:	9effe0ef          	jal	80001d0c <myproc>
    80003322:	6524                	ld	s1,72(a0)

  if (t == SBRK_EAGER || n < 0) {
    80003324:	fdc42703          	lw	a4,-36(s0)
    80003328:	4785                	li	a5,1
    8000332a:	02f70763          	beq	a4,a5,80003358 <sys_sbrk+0x58>
    8000332e:	fd842783          	lw	a5,-40(s0)
    80003332:	0207c363          	bltz	a5,80003358 <sys_sbrk+0x58>
    }
  } else {
    // Lazily allocate memory for this process: increase its memory
    // size but don't allocate memory. If the processes uses the
    // memory, vmfault() will allocate it.
    if (addr + n < addr)
    80003336:	97a6                	add	a5,a5,s1
    80003338:	0297ee63          	bltu	a5,s1,80003374 <sys_sbrk+0x74>
      return -1;
    if (addr + n > TRAPFRAME)
    8000333c:	02000737          	lui	a4,0x2000
    80003340:	177d                	addi	a4,a4,-1 # 1ffffff <_entry-0x7e000001>
    80003342:	0736                	slli	a4,a4,0xd
    80003344:	02f76a63          	bltu	a4,a5,80003378 <sys_sbrk+0x78>
      return -1;
    myproc()->sz += n;
    80003348:	9c5fe0ef          	jal	80001d0c <myproc>
    8000334c:	fd842703          	lw	a4,-40(s0)
    80003350:	653c                	ld	a5,72(a0)
    80003352:	97ba                	add	a5,a5,a4
    80003354:	e53c                	sd	a5,72(a0)
    80003356:	a039                	j	80003364 <sys_sbrk+0x64>
    if (growproc(n) < 0) {
    80003358:	fd842503          	lw	a0,-40(s0)
    8000335c:	ccbfe0ef          	jal	80002026 <growproc>
    80003360:	00054863          	bltz	a0,80003370 <sys_sbrk+0x70>
  }
  return addr;
}
    80003364:	8526                	mv	a0,s1
    80003366:	70a2                	ld	ra,40(sp)
    80003368:	7402                	ld	s0,32(sp)
    8000336a:	64e2                	ld	s1,24(sp)
    8000336c:	6145                	addi	sp,sp,48
    8000336e:	8082                	ret
      return -1;
    80003370:	54fd                	li	s1,-1
    80003372:	bfcd                	j	80003364 <sys_sbrk+0x64>
      return -1;
    80003374:	54fd                	li	s1,-1
    80003376:	b7fd                	j	80003364 <sys_sbrk+0x64>
      return -1;
    80003378:	54fd                	li	s1,-1
    8000337a:	b7ed                	j	80003364 <sys_sbrk+0x64>

000000008000337c <sys_pause>:

uint64
sys_pause(void)
{
    8000337c:	7139                	addi	sp,sp,-64
    8000337e:	fc06                	sd	ra,56(sp)
    80003380:	f822                	sd	s0,48(sp)
    80003382:	ec4e                	sd	s3,24(sp)
    80003384:	0080                	addi	s0,sp,64
  int n;
  uint ticks0;

  argint(0, &n);
    80003386:	fcc40593          	addi	a1,s0,-52
    8000338a:	4501                	li	a0,0
    8000338c:	cc9ff0ef          	jal	80003054 <argint>
  if (n < 0)
    80003390:	fcc42783          	lw	a5,-52(s0)
    80003394:	0607cf63          	bltz	a5,80003412 <sys_pause+0x96>
    n = 0;
  acquire(&tickslock);
    80003398:	00017517          	auipc	a0,0x17
    8000339c:	b4850513          	addi	a0,a0,-1208 # 80019ee0 <tickslock>
    800033a0:	833fd0ef          	jal	80000bd2 <acquire>
  ticks0 = ticks;
    800033a4:	00008997          	auipc	s3,0x8
    800033a8:	5dc9a983          	lw	s3,1500(s3) # 8000b980 <ticks>
  while (ticks - ticks0 < n) {
    800033ac:	fcc42783          	lw	a5,-52(s0)
    800033b0:	c7a9                	beqz	a5,800033fa <sys_pause+0x7e>
    800033b2:	f426                	sd	s1,40(sp)
    800033b4:	f04a                	sd	s2,32(sp)
    if (killed(myproc())) {
      release(&tickslock);
      return -1;
    }
    sleep_prepare(&ticks);
    800033b6:	00008917          	auipc	s2,0x8
    800033ba:	5ca90913          	addi	s2,s2,1482 # 8000b980 <ticks>
    release(&tickslock);
    800033be:	00017497          	auipc	s1,0x17
    800033c2:	b2248493          	addi	s1,s1,-1246 # 80019ee0 <tickslock>
    if (killed(myproc())) {
    800033c6:	947fe0ef          	jal	80001d0c <myproc>
    800033ca:	a38ff0ef          	jal	80002602 <killed>
    800033ce:	e529                	bnez	a0,80003418 <sys_pause+0x9c>
    sleep_prepare(&ticks);
    800033d0:	854a                	mv	a0,s2
    800033d2:	fd7fe0ef          	jal	800023a8 <sleep_prepare>
    release(&tickslock);
    800033d6:	8526                	mv	a0,s1
    800033d8:	887fd0ef          	jal	80000c5e <release>
    sleep();
    800033dc:	808ff0ef          	jal	800023e4 <sleep>
    acquire(&tickslock);
    800033e0:	8526                	mv	a0,s1
    800033e2:	ff0fd0ef          	jal	80000bd2 <acquire>
  while (ticks - ticks0 < n) {
    800033e6:	00092783          	lw	a5,0(s2)
    800033ea:	413787bb          	subw	a5,a5,s3
    800033ee:	fcc42703          	lw	a4,-52(s0)
    800033f2:	fce7eae3          	bltu	a5,a4,800033c6 <sys_pause+0x4a>
    800033f6:	74a2                	ld	s1,40(sp)
    800033f8:	7902                	ld	s2,32(sp)
  }
  release(&tickslock);
    800033fa:	00017517          	auipc	a0,0x17
    800033fe:	ae650513          	addi	a0,a0,-1306 # 80019ee0 <tickslock>
    80003402:	85dfd0ef          	jal	80000c5e <release>
  return 0;
    80003406:	4501                	li	a0,0
}
    80003408:	70e2                	ld	ra,56(sp)
    8000340a:	7442                	ld	s0,48(sp)
    8000340c:	69e2                	ld	s3,24(sp)
    8000340e:	6121                	addi	sp,sp,64
    80003410:	8082                	ret
    n = 0;
    80003412:	fc042623          	sw	zero,-52(s0)
    80003416:	b749                	j	80003398 <sys_pause+0x1c>
      release(&tickslock);
    80003418:	00017517          	auipc	a0,0x17
    8000341c:	ac850513          	addi	a0,a0,-1336 # 80019ee0 <tickslock>
    80003420:	83ffd0ef          	jal	80000c5e <release>
      return -1;
    80003424:	557d                	li	a0,-1
    80003426:	74a2                	ld	s1,40(sp)
    80003428:	7902                	ld	s2,32(sp)
    8000342a:	bff9                	j	80003408 <sys_pause+0x8c>

000000008000342c <sys_kill>:

uint64
sys_kill(void)
{
    8000342c:	1101                	addi	sp,sp,-32
    8000342e:	ec06                	sd	ra,24(sp)
    80003430:	e822                	sd	s0,16(sp)
    80003432:	1000                	addi	s0,sp,32
  int pid;

  argint(0, &pid);
    80003434:	fec40593          	addi	a1,s0,-20
    80003438:	4501                	li	a0,0
    8000343a:	c1bff0ef          	jal	80003054 <argint>
  return kkill(pid);
    8000343e:	fec42503          	lw	a0,-20(s0)
    80003442:	930ff0ef          	jal	80002572 <kkill>
}
    80003446:	60e2                	ld	ra,24(sp)
    80003448:	6442                	ld	s0,16(sp)
    8000344a:	6105                	addi	sp,sp,32
    8000344c:	8082                	ret

000000008000344e <sys_uptime>:

// return how many clock tick interrupts have occurred
// since start.
uint64
sys_uptime(void)
{
    8000344e:	1101                	addi	sp,sp,-32
    80003450:	ec06                	sd	ra,24(sp)
    80003452:	e822                	sd	s0,16(sp)
    80003454:	e426                	sd	s1,8(sp)
    80003456:	1000                	addi	s0,sp,32
  uint xticks;

  acquire(&tickslock);
    80003458:	00017517          	auipc	a0,0x17
    8000345c:	a8850513          	addi	a0,a0,-1400 # 80019ee0 <tickslock>
    80003460:	f72fd0ef          	jal	80000bd2 <acquire>
  xticks = ticks;
    80003464:	00008497          	auipc	s1,0x8
    80003468:	51c4a483          	lw	s1,1308(s1) # 8000b980 <ticks>
  release(&tickslock);
    8000346c:	00017517          	auipc	a0,0x17
    80003470:	a7450513          	addi	a0,a0,-1420 # 80019ee0 <tickslock>
    80003474:	feafd0ef          	jal	80000c5e <release>
  return xticks;
}
    80003478:	02049513          	slli	a0,s1,0x20
    8000347c:	9101                	srli	a0,a0,0x20
    8000347e:	60e2                	ld	ra,24(sp)
    80003480:	6442                	ld	s0,16(sp)
    80003482:	64a2                	ld	s1,8(sp)
    80003484:	6105                	addi	sp,sp,32
    80003486:	8082                	ret

0000000080003488 <sys_trace>:

uint64
sys_trace(void)
{
    80003488:	1101                	addi	sp,sp,-32
    8000348a:	ec06                	sd	ra,24(sp)
    8000348c:	e822                	sd	s0,16(sp)
    8000348e:	1000                	addi	s0,sp,32
  int mask;

  //Grab first integer argument from register a0
  argint(0, &mask);
    80003490:	fec40593          	addi	a1,s0,-20
    80003494:	4501                	li	a0,0
    80003496:	bbfff0ef          	jal	80003054 <argint>

  myproc()->trace_mask = mask;
    8000349a:	873fe0ef          	jal	80001d0c <myproc>
    8000349e:	fec42783          	lw	a5,-20(s0)
    800034a2:	14f52c23          	sw	a5,344(a0)
  return 0;
}
    800034a6:	4501                	li	a0,0
    800034a8:	60e2                	ld	ra,24(sp)
    800034aa:	6442                	ld	s0,16(sp)
    800034ac:	6105                	addi	sp,sp,32
    800034ae:	8082                	ret

00000000800034b0 <sys_sysinfo>:

uint64
sys_sysinfo(void)
{
    800034b0:	7139                	addi	sp,sp,-64
    800034b2:	fc06                	sd	ra,56(sp)
    800034b4:	f822                	sd	s0,48(sp)
    800034b6:	f426                	sd	s1,40(sp)
    800034b8:	0080                	addi	s0,sp,64
  uint64 addr;
  struct sysinfo info;
  struct proc *p = myproc();
    800034ba:	853fe0ef          	jal	80001d0c <myproc>
    800034be:	84aa                	mv	s1,a0

  // Fetch the user space pointer address passed as an argument
  argaddr(0, &addr);
    800034c0:	fd840593          	addi	a1,s0,-40
    800034c4:	4501                	li	a0,0
    800034c6:	babff0ef          	jal	80003070 <argaddr>

  // Populate our structure fields
  info.freemem = count_free_mem();
    800034ca:	e50fd0ef          	jal	80000b1a <count_free_mem>
    800034ce:	fca43023          	sd	a0,-64(s0)
  info.nproc = count_active_procs();
    800034d2:	ba6ff0ef          	jal	80002878 <count_active_procs>
    800034d6:	fca43423          	sd	a0,-56(s0)
  info.nopenfile = count_open_files();
    800034da:	26b010ef          	jal	80004f44 <count_open_files>
    800034de:	fca43823          	sd	a0,-48(s0)

  // Pass all 5 arguments to match your kernel's copyout signature:
if(copyout(p->pagetable, addr, addr, (char *)&info, sizeof(info)) < 0){
    800034e2:	fd843583          	ld	a1,-40(s0)
    800034e6:	4761                	li	a4,24
    800034e8:	fc040693          	addi	a3,s0,-64
    800034ec:	862e                	mv	a2,a1
    800034ee:	68a8                	ld	a0,80(s1)
    800034f0:	b84fe0ef          	jal	80001874 <copyout>
    // If it fails, print a kernel log to console to pinpoint exactly why
    printk("sysinfo kernel alert: copyout failed for pid %d at addr 0x%lx\n", p->pid, addr);
    return -1;
  }

  return 0;
    800034f4:	4781                	li	a5,0
if(copyout(p->pagetable, addr, addr, (char *)&info, sizeof(info)) < 0){
    800034f6:	00054863          	bltz	a0,80003506 <sys_sysinfo+0x56>
}
    800034fa:	853e                	mv	a0,a5
    800034fc:	70e2                	ld	ra,56(sp)
    800034fe:	7442                	ld	s0,48(sp)
    80003500:	74a2                	ld	s1,40(sp)
    80003502:	6121                	addi	sp,sp,64
    80003504:	8082                	ret
    printk("sysinfo kernel alert: copyout failed for pid %d at addr 0x%lx\n", p->pid, addr);
    80003506:	fd843603          	ld	a2,-40(s0)
    8000350a:	588c                	lw	a1,48(s1)
    8000350c:	00005517          	auipc	a0,0x5
    80003510:	fd450513          	addi	a0,a0,-44 # 800084e0 <etext+0x4e0>
    80003514:	ff7fc0ef          	jal	8000050a <printk>
    return -1;
    80003518:	57fd                	li	a5,-1
    8000351a:	b7c5                	j	800034fa <sys_sysinfo+0x4a>

000000008000351c <sys_getprocs>:

uint64
sys_getprocs(void)
{
    8000351c:	1101                	addi	sp,sp,-32
    8000351e:	ec06                	sd	ra,24(sp)
    80003520:	e822                	sd	s0,16(sp)
    80003522:	1000                	addi	s0,sp,32
  uint64 buf;
  int max;

  argaddr(0, &buf);
    80003524:	fe840593          	addi	a1,s0,-24
    80003528:	4501                	li	a0,0
    8000352a:	b47ff0ef          	jal	80003070 <argaddr>
  argint(1, &max);
    8000352e:	fe440593          	addi	a1,s0,-28
    80003532:	4505                	li	a0,1
    80003534:	b21ff0ef          	jal	80003054 <argint>

  return get_uprocs(buf, max);
    80003538:	fe442583          	lw	a1,-28(s0)
    8000353c:	fe843503          	ld	a0,-24(s0)
    80003540:	b66ff0ef          	jal	800028a6 <get_uprocs>
}
    80003544:	60e2                	ld	ra,24(sp)
    80003546:	6442                	ld	s0,16(sp)
    80003548:	6105                	addi	sp,sp,32
    8000354a:	8082                	ret

000000008000354c <sys_getpinfo>:

uint64
sys_getpinfo(void)
{
    8000354c:	1101                	addi	sp,sp,-32
    8000354e:	ec06                	sd	ra,24(sp)
    80003550:	e822                	sd	s0,16(sp)
    80003552:	1000                	addi	s0,sp,32
  uint64 buf;
  int max;

  argaddr(0, &buf);
    80003554:	fe840593          	addi	a1,s0,-24
    80003558:	4501                	li	a0,0
    8000355a:	b17ff0ef          	jal	80003070 <argaddr>
  argint(1, &max);
    8000355e:	fe440593          	addi	a1,s0,-28
    80003562:	4505                	li	a0,1
    80003564:	af1ff0ef          	jal	80003054 <argint>

  return get_pinfos(buf, max);
    80003568:	fe442583          	lw	a1,-28(s0)
    8000356c:	fe843503          	ld	a0,-24(s0)
    80003570:	c4eff0ef          	jal	800029be <get_pinfos>
}
    80003574:	60e2                	ld	ra,24(sp)
    80003576:	6442                	ld	s0,16(sp)
    80003578:	6105                	addi	sp,sp,32
    8000357a:	8082                	ret

000000008000357c <sys_vmprint>:

uint64
sys_vmprint(void)
{
    8000357c:	1141                	addi	sp,sp,-16
    8000357e:	e406                	sd	ra,8(sp)
    80003580:	e022                	sd	s0,0(sp)
    80003582:	0800                	addi	s0,sp,16
  vmprint(myproc()->pagetable);
    80003584:	f88fe0ef          	jal	80001d0c <myproc>
    80003588:	6928                	ld	a0,80(a0)
    8000358a:	d3afe0ef          	jal	80001ac4 <vmprint>
  return 0;
}
    8000358e:	4501                	li	a0,0
    80003590:	60a2                	ld	ra,8(sp)
    80003592:	6402                	ld	s0,0(sp)
    80003594:	0141                	addi	sp,sp,16
    80003596:	8082                	ret

0000000080003598 <sys_vmstat>:

uint64
sys_vmstat(void)
{
    80003598:	715d                	addi	sp,sp,-80
    8000359a:	e486                	sd	ra,72(sp)
    8000359c:	e0a2                	sd	s0,64(sp)
    8000359e:	fc26                	sd	s1,56(sp)
    800035a0:	0880                	addi	s0,sp,80
  uint64 addr;
  struct vmstat st;
  struct proc *p = myproc();
    800035a2:	f6afe0ef          	jal	80001d0c <myproc>
    800035a6:	84aa                	mv	s1,a0

  argaddr(0, &addr);
    800035a8:	fd840593          	addi	a1,s0,-40
    800035ac:	4501                	li	a0,0
    800035ae:	ac3ff0ef          	jal	80003070 <argaddr>
  vmstat_collect(p->pagetable, p->sz, &st);
    800035b2:	fb040613          	addi	a2,s0,-80
    800035b6:	64ac                	ld	a1,72(s1)
    800035b8:	68a8                	ld	a0,80(s1)
    800035ba:	d48fe0ef          	jal	80001b02 <vmstat_collect>

  if (copyout(p->pagetable, addr, addr, (char *)&st, sizeof(st)) < 0)
    800035be:	fd843583          	ld	a1,-40(s0)
    800035c2:	02800713          	li	a4,40
    800035c6:	fb040693          	addi	a3,s0,-80
    800035ca:	862e                	mv	a2,a1
    800035cc:	68a8                	ld	a0,80(s1)
    800035ce:	aa6fe0ef          	jal	80001874 <copyout>
    return -1;

  return 0;
}
    800035d2:	957d                	srai	a0,a0,0x3f
    800035d4:	60a6                	ld	ra,72(sp)
    800035d6:	6406                	ld	s0,64(sp)
    800035d8:	74e2                	ld	s1,56(sp)
    800035da:	6161                	addi	sp,sp,80
    800035dc:	8082                	ret

00000000800035de <binit>:
  struct buf head;
} bcache;

void
binit(void)
{
    800035de:	7179                	addi	sp,sp,-48
    800035e0:	f406                	sd	ra,40(sp)
    800035e2:	f022                	sd	s0,32(sp)
    800035e4:	ec26                	sd	s1,24(sp)
    800035e6:	e84a                	sd	s2,16(sp)
    800035e8:	e44e                	sd	s3,8(sp)
    800035ea:	e052                	sd	s4,0(sp)
    800035ec:	1800                	addi	s0,sp,48
  struct buf *b;

  initlock(&bcache.lock, "bcache");
    800035ee:	00005597          	auipc	a1,0x5
    800035f2:	f3258593          	addi	a1,a1,-206 # 80008520 <etext+0x520>
    800035f6:	00017517          	auipc	a0,0x17
    800035fa:	90250513          	addi	a0,a0,-1790 # 80019ef8 <bcache>
    800035fe:	d5efd0ef          	jal	80000b5c <initlock>

  // Create linked list of buffers
  bcache.head.prev = &bcache.head;
    80003602:	0001f797          	auipc	a5,0x1f
    80003606:	8f678793          	addi	a5,a5,-1802 # 80021ef8 <bcache+0x8000>
    8000360a:	0001f717          	auipc	a4,0x1f
    8000360e:	b5670713          	addi	a4,a4,-1194 # 80022160 <bcache+0x8268>
    80003612:	2ae7b823          	sd	a4,688(a5)
  bcache.head.next = &bcache.head;
    80003616:	2ae7bc23          	sd	a4,696(a5)
  for (b = bcache.buf; b < bcache.buf + NBUF; b++) {
    8000361a:	00017497          	auipc	s1,0x17
    8000361e:	8f648493          	addi	s1,s1,-1802 # 80019f10 <bcache+0x18>
    b->next = bcache.head.next;
    80003622:	893e                	mv	s2,a5
    b->prev = &bcache.head;
    80003624:	89ba                	mv	s3,a4
    initsleeplock(&b->lock, "buffer");
    80003626:	00005a17          	auipc	s4,0x5
    8000362a:	f02a0a13          	addi	s4,s4,-254 # 80008528 <etext+0x528>
    b->next = bcache.head.next;
    8000362e:	2b893783          	ld	a5,696(s2)
    80003632:	e8bc                	sd	a5,80(s1)
    b->prev = &bcache.head;
    80003634:	0534b423          	sd	s3,72(s1)
    initsleeplock(&b->lock, "buffer");
    80003638:	85d2                	mv	a1,s4
    8000363a:	01048513          	addi	a0,s1,16
    8000363e:	412010ef          	jal	80004a50 <initsleeplock>
    bcache.head.next->prev = b;
    80003642:	2b893783          	ld	a5,696(s2)
    80003646:	e7a4                	sd	s1,72(a5)
    bcache.head.next = b;
    80003648:	2a993c23          	sd	s1,696(s2)
  for (b = bcache.buf; b < bcache.buf + NBUF; b++) {
    8000364c:	45848493          	addi	s1,s1,1112
    80003650:	fd349fe3          	bne	s1,s3,8000362e <binit+0x50>
  }
}
    80003654:	70a2                	ld	ra,40(sp)
    80003656:	7402                	ld	s0,32(sp)
    80003658:	64e2                	ld	s1,24(sp)
    8000365a:	6942                	ld	s2,16(sp)
    8000365c:	69a2                	ld	s3,8(sp)
    8000365e:	6a02                	ld	s4,0(sp)
    80003660:	6145                	addi	sp,sp,48
    80003662:	8082                	ret

0000000080003664 <bread>:
}

// Return a locked buf with the contents of the indicated block.
struct buf *
bread(uint dev, uint blockno)
{
    80003664:	7179                	addi	sp,sp,-48
    80003666:	f406                	sd	ra,40(sp)
    80003668:	f022                	sd	s0,32(sp)
    8000366a:	ec26                	sd	s1,24(sp)
    8000366c:	e84a                	sd	s2,16(sp)
    8000366e:	e44e                	sd	s3,8(sp)
    80003670:	1800                	addi	s0,sp,48
    80003672:	892a                	mv	s2,a0
    80003674:	89ae                	mv	s3,a1
  acquire(&bcache.lock);
    80003676:	00017517          	auipc	a0,0x17
    8000367a:	88250513          	addi	a0,a0,-1918 # 80019ef8 <bcache>
    8000367e:	d54fd0ef          	jal	80000bd2 <acquire>
  for (b = bcache.head.next; b != &bcache.head; b = b->next) {
    80003682:	0001f497          	auipc	s1,0x1f
    80003686:	b2e4b483          	ld	s1,-1234(s1) # 800221b0 <bcache+0x82b8>
    8000368a:	0001f797          	auipc	a5,0x1f
    8000368e:	ad678793          	addi	a5,a5,-1322 # 80022160 <bcache+0x8268>
    80003692:	02f48b63          	beq	s1,a5,800036c8 <bread+0x64>
    80003696:	873e                	mv	a4,a5
    80003698:	a021                	j	800036a0 <bread+0x3c>
    8000369a:	68a4                	ld	s1,80(s1)
    8000369c:	02e48663          	beq	s1,a4,800036c8 <bread+0x64>
    if (b->dev == dev && b->blockno == blockno) {
    800036a0:	449c                	lw	a5,8(s1)
    800036a2:	ff279ce3          	bne	a5,s2,8000369a <bread+0x36>
    800036a6:	44dc                	lw	a5,12(s1)
    800036a8:	ff3799e3          	bne	a5,s3,8000369a <bread+0x36>
      b->refcnt++;
    800036ac:	40bc                	lw	a5,64(s1)
    800036ae:	2785                	addiw	a5,a5,1
    800036b0:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    800036b2:	00017517          	auipc	a0,0x17
    800036b6:	84650513          	addi	a0,a0,-1978 # 80019ef8 <bcache>
    800036ba:	da4fd0ef          	jal	80000c5e <release>
      acquiresleep(&b->lock);
    800036be:	01048513          	addi	a0,s1,16
    800036c2:	3c4010ef          	jal	80004a86 <acquiresleep>
      return b;
    800036c6:	a889                	j	80003718 <bread+0xb4>
  for (b = bcache.head.prev; b != &bcache.head; b = b->prev) {
    800036c8:	0001f497          	auipc	s1,0x1f
    800036cc:	ae04b483          	ld	s1,-1312(s1) # 800221a8 <bcache+0x82b0>
    800036d0:	0001f797          	auipc	a5,0x1f
    800036d4:	a9078793          	addi	a5,a5,-1392 # 80022160 <bcache+0x8268>
    800036d8:	00f48863          	beq	s1,a5,800036e8 <bread+0x84>
    800036dc:	873e                	mv	a4,a5
    if (b->refcnt == 0) {
    800036de:	40bc                	lw	a5,64(s1)
    800036e0:	cb91                	beqz	a5,800036f4 <bread+0x90>
  for (b = bcache.head.prev; b != &bcache.head; b = b->prev) {
    800036e2:	64a4                	ld	s1,72(s1)
    800036e4:	fee49de3          	bne	s1,a4,800036de <bread+0x7a>
  panic("bget: no buffers");
    800036e8:	00005517          	auipc	a0,0x5
    800036ec:	e4850513          	addi	a0,a0,-440 # 80008530 <etext+0x530>
    800036f0:	900fd0ef          	jal	800007f0 <panic>
      b->dev = dev;
    800036f4:	0124a423          	sw	s2,8(s1)
      b->blockno = blockno;
    800036f8:	0134a623          	sw	s3,12(s1)
      b->valid = 0;
    800036fc:	0004a023          	sw	zero,0(s1)
      b->refcnt = 1;
    80003700:	4785                	li	a5,1
    80003702:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    80003704:	00016517          	auipc	a0,0x16
    80003708:	7f450513          	addi	a0,a0,2036 # 80019ef8 <bcache>
    8000370c:	d52fd0ef          	jal	80000c5e <release>
      acquiresleep(&b->lock);
    80003710:	01048513          	addi	a0,s1,16
    80003714:	372010ef          	jal	80004a86 <acquiresleep>
  struct buf *b;

  b = bget(dev, blockno);
  if (!b->valid) {
    80003718:	409c                	lw	a5,0(s1)
    8000371a:	cb89                	beqz	a5,8000372c <bread+0xc8>
    virtio_disk_rw(b, 0);
    b->valid = 1;
  }
  return b;
}
    8000371c:	8526                	mv	a0,s1
    8000371e:	70a2                	ld	ra,40(sp)
    80003720:	7402                	ld	s0,32(sp)
    80003722:	64e2                	ld	s1,24(sp)
    80003724:	6942                	ld	s2,16(sp)
    80003726:	69a2                	ld	s3,8(sp)
    80003728:	6145                	addi	sp,sp,48
    8000372a:	8082                	ret
    virtio_disk_rw(b, 0);
    8000372c:	4581                	li	a1,0
    8000372e:	8526                	mv	a0,s1
    80003730:	4f1020ef          	jal	80006420 <virtio_disk_rw>
    b->valid = 1;
    80003734:	4785                	li	a5,1
    80003736:	c09c                	sw	a5,0(s1)
  return b;
    80003738:	b7d5                	j	8000371c <bread+0xb8>

000000008000373a <bwrite>:

// Write b's contents to disk.  Must be locked.
// Only the log calls bwrite.
void
bwrite(struct buf *b)
{
    8000373a:	1101                	addi	sp,sp,-32
    8000373c:	ec06                	sd	ra,24(sp)
    8000373e:	e822                	sd	s0,16(sp)
    80003740:	e426                	sd	s1,8(sp)
    80003742:	1000                	addi	s0,sp,32
    80003744:	84aa                	mv	s1,a0
  if (!holdingsleep(&b->lock))
    80003746:	0541                	addi	a0,a0,16
    80003748:	3ca010ef          	jal	80004b12 <holdingsleep>
    8000374c:	c911                	beqz	a0,80003760 <bwrite+0x26>
    panic("bwrite");
  virtio_disk_rw(b, 1);
    8000374e:	4585                	li	a1,1
    80003750:	8526                	mv	a0,s1
    80003752:	4cf020ef          	jal	80006420 <virtio_disk_rw>
}
    80003756:	60e2                	ld	ra,24(sp)
    80003758:	6442                	ld	s0,16(sp)
    8000375a:	64a2                	ld	s1,8(sp)
    8000375c:	6105                	addi	sp,sp,32
    8000375e:	8082                	ret
    panic("bwrite");
    80003760:	00005517          	auipc	a0,0x5
    80003764:	de850513          	addi	a0,a0,-536 # 80008548 <etext+0x548>
    80003768:	888fd0ef          	jal	800007f0 <panic>

000000008000376c <brelse>:

// Release a locked buffer.
// Move to the head of the most-recently-used list.
void
brelse(struct buf *b)
{
    8000376c:	1101                	addi	sp,sp,-32
    8000376e:	ec06                	sd	ra,24(sp)
    80003770:	e822                	sd	s0,16(sp)
    80003772:	e426                	sd	s1,8(sp)
    80003774:	e04a                	sd	s2,0(sp)
    80003776:	1000                	addi	s0,sp,32
    80003778:	84aa                	mv	s1,a0
  if (!holdingsleep(&b->lock))
    8000377a:	01050913          	addi	s2,a0,16
    8000377e:	854a                	mv	a0,s2
    80003780:	392010ef          	jal	80004b12 <holdingsleep>
    80003784:	c135                	beqz	a0,800037e8 <brelse+0x7c>
    panic("brelse");

  releasesleep(&b->lock);
    80003786:	854a                	mv	a0,s2
    80003788:	352010ef          	jal	80004ada <releasesleep>

  acquire(&bcache.lock);
    8000378c:	00016517          	auipc	a0,0x16
    80003790:	76c50513          	addi	a0,a0,1900 # 80019ef8 <bcache>
    80003794:	c3efd0ef          	jal	80000bd2 <acquire>
  b->refcnt--;
    80003798:	40bc                	lw	a5,64(s1)
    8000379a:	37fd                	addiw	a5,a5,-1
    8000379c:	0007871b          	sext.w	a4,a5
    800037a0:	c0bc                	sw	a5,64(s1)
  if (b->refcnt == 0) {
    800037a2:	e71d                	bnez	a4,800037d0 <brelse+0x64>
    // no one is waiting for it.
    b->next->prev = b->prev;
    800037a4:	68b8                	ld	a4,80(s1)
    800037a6:	64bc                	ld	a5,72(s1)
    800037a8:	e73c                	sd	a5,72(a4)
    b->prev->next = b->next;
    800037aa:	68b8                	ld	a4,80(s1)
    800037ac:	ebb8                	sd	a4,80(a5)
    b->next = bcache.head.next;
    800037ae:	0001e797          	auipc	a5,0x1e
    800037b2:	74a78793          	addi	a5,a5,1866 # 80021ef8 <bcache+0x8000>
    800037b6:	2b87b703          	ld	a4,696(a5)
    800037ba:	e8b8                	sd	a4,80(s1)
    b->prev = &bcache.head;
    800037bc:	0001f717          	auipc	a4,0x1f
    800037c0:	9a470713          	addi	a4,a4,-1628 # 80022160 <bcache+0x8268>
    800037c4:	e4b8                	sd	a4,72(s1)
    bcache.head.next->prev = b;
    800037c6:	2b87b703          	ld	a4,696(a5)
    800037ca:	e724                	sd	s1,72(a4)
    bcache.head.next = b;
    800037cc:	2a97bc23          	sd	s1,696(a5)
  }

  release(&bcache.lock);
    800037d0:	00016517          	auipc	a0,0x16
    800037d4:	72850513          	addi	a0,a0,1832 # 80019ef8 <bcache>
    800037d8:	c86fd0ef          	jal	80000c5e <release>
}
    800037dc:	60e2                	ld	ra,24(sp)
    800037de:	6442                	ld	s0,16(sp)
    800037e0:	64a2                	ld	s1,8(sp)
    800037e2:	6902                	ld	s2,0(sp)
    800037e4:	6105                	addi	sp,sp,32
    800037e6:	8082                	ret
    panic("brelse");
    800037e8:	00005517          	auipc	a0,0x5
    800037ec:	d6850513          	addi	a0,a0,-664 # 80008550 <etext+0x550>
    800037f0:	800fd0ef          	jal	800007f0 <panic>

00000000800037f4 <bpin>:

void
bpin(struct buf *b)
{
    800037f4:	1101                	addi	sp,sp,-32
    800037f6:	ec06                	sd	ra,24(sp)
    800037f8:	e822                	sd	s0,16(sp)
    800037fa:	e426                	sd	s1,8(sp)
    800037fc:	1000                	addi	s0,sp,32
    800037fe:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    80003800:	00016517          	auipc	a0,0x16
    80003804:	6f850513          	addi	a0,a0,1784 # 80019ef8 <bcache>
    80003808:	bcafd0ef          	jal	80000bd2 <acquire>
  b->refcnt++;
    8000380c:	40bc                	lw	a5,64(s1)
    8000380e:	2785                	addiw	a5,a5,1
    80003810:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    80003812:	00016517          	auipc	a0,0x16
    80003816:	6e650513          	addi	a0,a0,1766 # 80019ef8 <bcache>
    8000381a:	c44fd0ef          	jal	80000c5e <release>
}
    8000381e:	60e2                	ld	ra,24(sp)
    80003820:	6442                	ld	s0,16(sp)
    80003822:	64a2                	ld	s1,8(sp)
    80003824:	6105                	addi	sp,sp,32
    80003826:	8082                	ret

0000000080003828 <bunpin>:

void
bunpin(struct buf *b)
{
    80003828:	1101                	addi	sp,sp,-32
    8000382a:	ec06                	sd	ra,24(sp)
    8000382c:	e822                	sd	s0,16(sp)
    8000382e:	e426                	sd	s1,8(sp)
    80003830:	1000                	addi	s0,sp,32
    80003832:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    80003834:	00016517          	auipc	a0,0x16
    80003838:	6c450513          	addi	a0,a0,1732 # 80019ef8 <bcache>
    8000383c:	b96fd0ef          	jal	80000bd2 <acquire>
  b->refcnt--;
    80003840:	40bc                	lw	a5,64(s1)
    80003842:	37fd                	addiw	a5,a5,-1
    80003844:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    80003846:	00016517          	auipc	a0,0x16
    8000384a:	6b250513          	addi	a0,a0,1714 # 80019ef8 <bcache>
    8000384e:	c10fd0ef          	jal	80000c5e <release>
}
    80003852:	60e2                	ld	ra,24(sp)
    80003854:	6442                	ld	s0,16(sp)
    80003856:	64a2                	ld	s1,8(sp)
    80003858:	6105                	addi	sp,sp,32
    8000385a:	8082                	ret

000000008000385c <bfree>:
}

// Free a disk block.
static void
bfree(int dev, uint b)
{
    8000385c:	1101                	addi	sp,sp,-32
    8000385e:	ec06                	sd	ra,24(sp)
    80003860:	e822                	sd	s0,16(sp)
    80003862:	e426                	sd	s1,8(sp)
    80003864:	e04a                	sd	s2,0(sp)
    80003866:	1000                	addi	s0,sp,32
    80003868:	84ae                	mv	s1,a1
  struct buf *bp;
  int bi, m;

  bp = bread(dev, BBLOCK(b, sb));
    8000386a:	00d5d59b          	srliw	a1,a1,0xd
    8000386e:	0001f797          	auipc	a5,0x1f
    80003872:	d667a783          	lw	a5,-666(a5) # 800225d4 <sb+0x1c>
    80003876:	9dbd                	addw	a1,a1,a5
    80003878:	dedff0ef          	jal	80003664 <bread>
  bi = b % BPB;
  m = 1 << (bi % 8);
    8000387c:	0074f713          	andi	a4,s1,7
    80003880:	4785                	li	a5,1
    80003882:	00e797bb          	sllw	a5,a5,a4
  if ((bp->data[bi / 8] & m) == 0)
    80003886:	14ce                	slli	s1,s1,0x33
    80003888:	90d9                	srli	s1,s1,0x36
    8000388a:	00950733          	add	a4,a0,s1
    8000388e:	05874703          	lbu	a4,88(a4)
    80003892:	00e7f6b3          	and	a3,a5,a4
    80003896:	c29d                	beqz	a3,800038bc <bfree+0x60>
    80003898:	892a                	mv	s2,a0
    panic("freeing free block");
  bp->data[bi / 8] &= ~m;
    8000389a:	94aa                	add	s1,s1,a0
    8000389c:	fff7c793          	not	a5,a5
    800038a0:	8f7d                	and	a4,a4,a5
    800038a2:	04e48c23          	sb	a4,88(s1)
  log_write(bp);
    800038a6:	078010ef          	jal	8000491e <log_write>
  brelse(bp);
    800038aa:	854a                	mv	a0,s2
    800038ac:	ec1ff0ef          	jal	8000376c <brelse>
}
    800038b0:	60e2                	ld	ra,24(sp)
    800038b2:	6442                	ld	s0,16(sp)
    800038b4:	64a2                	ld	s1,8(sp)
    800038b6:	6902                	ld	s2,0(sp)
    800038b8:	6105                	addi	sp,sp,32
    800038ba:	8082                	ret
    panic("freeing free block");
    800038bc:	00005517          	auipc	a0,0x5
    800038c0:	c9c50513          	addi	a0,a0,-868 # 80008558 <etext+0x558>
    800038c4:	f2dfc0ef          	jal	800007f0 <panic>

00000000800038c8 <balloc>:
{
    800038c8:	711d                	addi	sp,sp,-96
    800038ca:	ec86                	sd	ra,88(sp)
    800038cc:	e8a2                	sd	s0,80(sp)
    800038ce:	e4a6                	sd	s1,72(sp)
    800038d0:	1080                	addi	s0,sp,96
  for (b = 0; b < sb.size; b += BPB) {
    800038d2:	0001f797          	auipc	a5,0x1f
    800038d6:	cea7a783          	lw	a5,-790(a5) # 800225bc <sb+0x4>
    800038da:	0e078f63          	beqz	a5,800039d8 <balloc+0x110>
    800038de:	e0ca                	sd	s2,64(sp)
    800038e0:	fc4e                	sd	s3,56(sp)
    800038e2:	f852                	sd	s4,48(sp)
    800038e4:	f456                	sd	s5,40(sp)
    800038e6:	f05a                	sd	s6,32(sp)
    800038e8:	ec5e                	sd	s7,24(sp)
    800038ea:	e862                	sd	s8,16(sp)
    800038ec:	e466                	sd	s9,8(sp)
    800038ee:	8baa                	mv	s7,a0
    800038f0:	4a81                	li	s5,0
    bp = bread(dev, BBLOCK(b, sb));
    800038f2:	0001fb17          	auipc	s6,0x1f
    800038f6:	cc6b0b13          	addi	s6,s6,-826 # 800225b8 <sb>
    for (bi = 0; bi < BPB && b + bi < sb.size; bi++) {
    800038fa:	4c01                	li	s8,0
      m = 1 << (bi % 8);
    800038fc:	4985                	li	s3,1
    for (bi = 0; bi < BPB && b + bi < sb.size; bi++) {
    800038fe:	6a09                	lui	s4,0x2
  for (b = 0; b < sb.size; b += BPB) {
    80003900:	6c89                	lui	s9,0x2
    80003902:	a0b5                	j	8000396e <balloc+0xa6>
        bp->data[bi / 8] |= m;           // Mark block in use.
    80003904:	97ca                	add	a5,a5,s2
    80003906:	8e55                	or	a2,a2,a3
    80003908:	04c78c23          	sb	a2,88(a5)
        log_write(bp);
    8000390c:	854a                	mv	a0,s2
    8000390e:	010010ef          	jal	8000491e <log_write>
        brelse(bp);
    80003912:	854a                	mv	a0,s2
    80003914:	e59ff0ef          	jal	8000376c <brelse>
  bp = bread(dev, bno);
    80003918:	85a6                	mv	a1,s1
    8000391a:	855e                	mv	a0,s7
    8000391c:	d49ff0ef          	jal	80003664 <bread>
    80003920:	892a                	mv	s2,a0
  memset(bp->data, 0, BSIZE);
    80003922:	40000613          	li	a2,1024
    80003926:	4581                	li	a1,0
    80003928:	05850513          	addi	a0,a0,88
    8000392c:	b6afd0ef          	jal	80000c96 <memset>
  log_write(bp);
    80003930:	854a                	mv	a0,s2
    80003932:	7ed000ef          	jal	8000491e <log_write>
  brelse(bp);
    80003936:	854a                	mv	a0,s2
    80003938:	e35ff0ef          	jal	8000376c <brelse>
}
    8000393c:	6906                	ld	s2,64(sp)
    8000393e:	79e2                	ld	s3,56(sp)
    80003940:	7a42                	ld	s4,48(sp)
    80003942:	7aa2                	ld	s5,40(sp)
    80003944:	7b02                	ld	s6,32(sp)
    80003946:	6be2                	ld	s7,24(sp)
    80003948:	6c42                	ld	s8,16(sp)
    8000394a:	6ca2                	ld	s9,8(sp)
}
    8000394c:	8526                	mv	a0,s1
    8000394e:	60e6                	ld	ra,88(sp)
    80003950:	6446                	ld	s0,80(sp)
    80003952:	64a6                	ld	s1,72(sp)
    80003954:	6125                	addi	sp,sp,96
    80003956:	8082                	ret
    brelse(bp);
    80003958:	854a                	mv	a0,s2
    8000395a:	e13ff0ef          	jal	8000376c <brelse>
  for (b = 0; b < sb.size; b += BPB) {
    8000395e:	015c87bb          	addw	a5,s9,s5
    80003962:	00078a9b          	sext.w	s5,a5
    80003966:	004b2703          	lw	a4,4(s6)
    8000396a:	04eaff63          	bgeu	s5,a4,800039c8 <balloc+0x100>
    bp = bread(dev, BBLOCK(b, sb));
    8000396e:	41fad79b          	sraiw	a5,s5,0x1f
    80003972:	0137d79b          	srliw	a5,a5,0x13
    80003976:	015787bb          	addw	a5,a5,s5
    8000397a:	40d7d79b          	sraiw	a5,a5,0xd
    8000397e:	01cb2583          	lw	a1,28(s6)
    80003982:	9dbd                	addw	a1,a1,a5
    80003984:	855e                	mv	a0,s7
    80003986:	cdfff0ef          	jal	80003664 <bread>
    8000398a:	892a                	mv	s2,a0
    for (bi = 0; bi < BPB && b + bi < sb.size; bi++) {
    8000398c:	004b2503          	lw	a0,4(s6)
    80003990:	000a849b          	sext.w	s1,s5
    80003994:	8762                	mv	a4,s8
    80003996:	fca4f1e3          	bgeu	s1,a0,80003958 <balloc+0x90>
      m = 1 << (bi % 8);
    8000399a:	00777693          	andi	a3,a4,7
    8000399e:	00d996bb          	sllw	a3,s3,a3
      if ((bp->data[bi / 8] & m) == 0) { // Is block free?
    800039a2:	41f7579b          	sraiw	a5,a4,0x1f
    800039a6:	01d7d79b          	srliw	a5,a5,0x1d
    800039aa:	9fb9                	addw	a5,a5,a4
    800039ac:	4037d79b          	sraiw	a5,a5,0x3
    800039b0:	00f90633          	add	a2,s2,a5
    800039b4:	05864603          	lbu	a2,88(a2) # 1058 <_entry-0x7fffefa8>
    800039b8:	00c6f5b3          	and	a1,a3,a2
    800039bc:	d5a1                	beqz	a1,80003904 <balloc+0x3c>
    for (bi = 0; bi < BPB && b + bi < sb.size; bi++) {
    800039be:	2705                	addiw	a4,a4,1
    800039c0:	2485                	addiw	s1,s1,1
    800039c2:	fd471ae3          	bne	a4,s4,80003996 <balloc+0xce>
    800039c6:	bf49                	j	80003958 <balloc+0x90>
    800039c8:	6906                	ld	s2,64(sp)
    800039ca:	79e2                	ld	s3,56(sp)
    800039cc:	7a42                	ld	s4,48(sp)
    800039ce:	7aa2                	ld	s5,40(sp)
    800039d0:	7b02                	ld	s6,32(sp)
    800039d2:	6be2                	ld	s7,24(sp)
    800039d4:	6c42                	ld	s8,16(sp)
    800039d6:	6ca2                	ld	s9,8(sp)
  printk("balloc: out of blocks\n");
    800039d8:	00005517          	auipc	a0,0x5
    800039dc:	b9850513          	addi	a0,a0,-1128 # 80008570 <etext+0x570>
    800039e0:	b2bfc0ef          	jal	8000050a <printk>
  return 0;
    800039e4:	4481                	li	s1,0
    800039e6:	b79d                	j	8000394c <balloc+0x84>

00000000800039e8 <bmap>:
// Return the disk block address of the nth block in inode ip.
// If there is no such block, bmap allocates one.
// returns 0 if out of disk space.
static uint
bmap(struct inode *ip, uint bn)
{
    800039e8:	7179                	addi	sp,sp,-48
    800039ea:	f406                	sd	ra,40(sp)
    800039ec:	f022                	sd	s0,32(sp)
    800039ee:	ec26                	sd	s1,24(sp)
    800039f0:	e84a                	sd	s2,16(sp)
    800039f2:	e44e                	sd	s3,8(sp)
    800039f4:	1800                	addi	s0,sp,48
    800039f6:	89aa                	mv	s3,a0
  uint addr, *a;
  struct buf *bp;

  if (bn < NDIRECT) {
    800039f8:	47ad                	li	a5,11
    800039fa:	02b7e663          	bltu	a5,a1,80003a26 <bmap+0x3e>
    if ((addr = ip->addrs[bn]) == 0) {
    800039fe:	02059793          	slli	a5,a1,0x20
    80003a02:	01e7d593          	srli	a1,a5,0x1e
    80003a06:	00b504b3          	add	s1,a0,a1
    80003a0a:	0504a903          	lw	s2,80(s1)
    80003a0e:	06091a63          	bnez	s2,80003a82 <bmap+0x9a>
      addr = balloc(ip->dev);
    80003a12:	4108                	lw	a0,0(a0)
    80003a14:	eb5ff0ef          	jal	800038c8 <balloc>
    80003a18:	0005091b          	sext.w	s2,a0
      if (addr == 0)
    80003a1c:	06090363          	beqz	s2,80003a82 <bmap+0x9a>
        return 0;
      ip->addrs[bn] = addr;
    80003a20:	0524a823          	sw	s2,80(s1)
    80003a24:	a8b9                	j	80003a82 <bmap+0x9a>
    }
    return addr;
  }
  bn -= NDIRECT;
    80003a26:	ff45849b          	addiw	s1,a1,-12
    80003a2a:	0004871b          	sext.w	a4,s1

  if (bn < NINDIRECT) {
    80003a2e:	0ff00793          	li	a5,255
    80003a32:	06e7ee63          	bltu	a5,a4,80003aae <bmap+0xc6>
    // Load indirect block, allocating if necessary.
    if ((addr = ip->addrs[NDIRECT]) == 0) {
    80003a36:	08052903          	lw	s2,128(a0)
    80003a3a:	00091d63          	bnez	s2,80003a54 <bmap+0x6c>
      addr = balloc(ip->dev);
    80003a3e:	4108                	lw	a0,0(a0)
    80003a40:	e89ff0ef          	jal	800038c8 <balloc>
    80003a44:	0005091b          	sext.w	s2,a0
      if (addr == 0)
    80003a48:	02090d63          	beqz	s2,80003a82 <bmap+0x9a>
    80003a4c:	e052                	sd	s4,0(sp)
        return 0;
      ip->addrs[NDIRECT] = addr;
    80003a4e:	0929a023          	sw	s2,128(s3)
    80003a52:	a011                	j	80003a56 <bmap+0x6e>
    80003a54:	e052                	sd	s4,0(sp)
    }
    bp = bread(ip->dev, addr);
    80003a56:	85ca                	mv	a1,s2
    80003a58:	0009a503          	lw	a0,0(s3)
    80003a5c:	c09ff0ef          	jal	80003664 <bread>
    80003a60:	8a2a                	mv	s4,a0
    a = (uint *)bp->data;
    80003a62:	05850793          	addi	a5,a0,88
    if ((addr = a[bn]) == 0) {
    80003a66:	02049713          	slli	a4,s1,0x20
    80003a6a:	01e75593          	srli	a1,a4,0x1e
    80003a6e:	00b784b3          	add	s1,a5,a1
    80003a72:	0004a903          	lw	s2,0(s1)
    80003a76:	00090e63          	beqz	s2,80003a92 <bmap+0xaa>
      if (addr) {
        a[bn] = addr;
        log_write(bp);
      }
    }
    brelse(bp);
    80003a7a:	8552                	mv	a0,s4
    80003a7c:	cf1ff0ef          	jal	8000376c <brelse>
    return addr;
    80003a80:	6a02                	ld	s4,0(sp)
  }

  panic("bmap: out of range");
}
    80003a82:	854a                	mv	a0,s2
    80003a84:	70a2                	ld	ra,40(sp)
    80003a86:	7402                	ld	s0,32(sp)
    80003a88:	64e2                	ld	s1,24(sp)
    80003a8a:	6942                	ld	s2,16(sp)
    80003a8c:	69a2                	ld	s3,8(sp)
    80003a8e:	6145                	addi	sp,sp,48
    80003a90:	8082                	ret
      addr = balloc(ip->dev);
    80003a92:	0009a503          	lw	a0,0(s3)
    80003a96:	e33ff0ef          	jal	800038c8 <balloc>
    80003a9a:	0005091b          	sext.w	s2,a0
      if (addr) {
    80003a9e:	fc090ee3          	beqz	s2,80003a7a <bmap+0x92>
        a[bn] = addr;
    80003aa2:	0124a023          	sw	s2,0(s1)
        log_write(bp);
    80003aa6:	8552                	mv	a0,s4
    80003aa8:	677000ef          	jal	8000491e <log_write>
    80003aac:	b7f9                	j	80003a7a <bmap+0x92>
    80003aae:	e052                	sd	s4,0(sp)
  panic("bmap: out of range");
    80003ab0:	00005517          	auipc	a0,0x5
    80003ab4:	ad850513          	addi	a0,a0,-1320 # 80008588 <etext+0x588>
    80003ab8:	d39fc0ef          	jal	800007f0 <panic>

0000000080003abc <iget>:
{
    80003abc:	7179                	addi	sp,sp,-48
    80003abe:	f406                	sd	ra,40(sp)
    80003ac0:	f022                	sd	s0,32(sp)
    80003ac2:	ec26                	sd	s1,24(sp)
    80003ac4:	e84a                	sd	s2,16(sp)
    80003ac6:	e44e                	sd	s3,8(sp)
    80003ac8:	e052                	sd	s4,0(sp)
    80003aca:	1800                	addi	s0,sp,48
    80003acc:	89aa                	mv	s3,a0
    80003ace:	8a2e                	mv	s4,a1
  acquire(&itable.lock);
    80003ad0:	0001f517          	auipc	a0,0x1f
    80003ad4:	b0850513          	addi	a0,a0,-1272 # 800225d8 <itable>
    80003ad8:	8fafd0ef          	jal	80000bd2 <acquire>
  empty = 0;
    80003adc:	4901                	li	s2,0
  for (ip = &itable.inode[0]; ip < &itable.inode[NINODE]; ip++) {
    80003ade:	0001f497          	auipc	s1,0x1f
    80003ae2:	b1248493          	addi	s1,s1,-1262 # 800225f0 <itable+0x18>
    80003ae6:	00020697          	auipc	a3,0x20
    80003aea:	59a68693          	addi	a3,a3,1434 # 80024080 <log>
    80003aee:	a039                	j	80003afc <iget+0x40>
    if (empty == 0 && ip->ref == 0) // Remember empty slot.
    80003af0:	02090963          	beqz	s2,80003b22 <iget+0x66>
  for (ip = &itable.inode[0]; ip < &itable.inode[NINODE]; ip++) {
    80003af4:	08848493          	addi	s1,s1,136
    80003af8:	02d48863          	beq	s1,a3,80003b28 <iget+0x6c>
    if (ip->ref > 0 && ip->dev == dev && ip->inum == inum) {
    80003afc:	449c                	lw	a5,8(s1)
    80003afe:	fef059e3          	blez	a5,80003af0 <iget+0x34>
    80003b02:	4098                	lw	a4,0(s1)
    80003b04:	ff3716e3          	bne	a4,s3,80003af0 <iget+0x34>
    80003b08:	40d8                	lw	a4,4(s1)
    80003b0a:	ff4713e3          	bne	a4,s4,80003af0 <iget+0x34>
      ip->ref++;
    80003b0e:	2785                	addiw	a5,a5,1
    80003b10:	c49c                	sw	a5,8(s1)
      release(&itable.lock);
    80003b12:	0001f517          	auipc	a0,0x1f
    80003b16:	ac650513          	addi	a0,a0,-1338 # 800225d8 <itable>
    80003b1a:	944fd0ef          	jal	80000c5e <release>
      return ip;
    80003b1e:	8926                	mv	s2,s1
    80003b20:	a02d                	j	80003b4a <iget+0x8e>
    if (empty == 0 && ip->ref == 0) // Remember empty slot.
    80003b22:	fbe9                	bnez	a5,80003af4 <iget+0x38>
      empty = ip;
    80003b24:	8926                	mv	s2,s1
    80003b26:	b7f9                	j	80003af4 <iget+0x38>
  if (empty == 0)
    80003b28:	02090a63          	beqz	s2,80003b5c <iget+0xa0>
  ip->dev = dev;
    80003b2c:	01392023          	sw	s3,0(s2)
  ip->inum = inum;
    80003b30:	01492223          	sw	s4,4(s2)
  ip->ref = 1;
    80003b34:	4785                	li	a5,1
    80003b36:	00f92423          	sw	a5,8(s2)
  ip->valid = 0;
    80003b3a:	04092023          	sw	zero,64(s2)
  release(&itable.lock);
    80003b3e:	0001f517          	auipc	a0,0x1f
    80003b42:	a9a50513          	addi	a0,a0,-1382 # 800225d8 <itable>
    80003b46:	918fd0ef          	jal	80000c5e <release>
}
    80003b4a:	854a                	mv	a0,s2
    80003b4c:	70a2                	ld	ra,40(sp)
    80003b4e:	7402                	ld	s0,32(sp)
    80003b50:	64e2                	ld	s1,24(sp)
    80003b52:	6942                	ld	s2,16(sp)
    80003b54:	69a2                	ld	s3,8(sp)
    80003b56:	6a02                	ld	s4,0(sp)
    80003b58:	6145                	addi	sp,sp,48
    80003b5a:	8082                	ret
    panic("iget: no inodes");
    80003b5c:	00005517          	auipc	a0,0x5
    80003b60:	a4450513          	addi	a0,a0,-1468 # 800085a0 <etext+0x5a0>
    80003b64:	c8dfc0ef          	jal	800007f0 <panic>

0000000080003b68 <iinit>:
{
    80003b68:	7179                	addi	sp,sp,-48
    80003b6a:	f406                	sd	ra,40(sp)
    80003b6c:	f022                	sd	s0,32(sp)
    80003b6e:	ec26                	sd	s1,24(sp)
    80003b70:	e84a                	sd	s2,16(sp)
    80003b72:	e44e                	sd	s3,8(sp)
    80003b74:	1800                	addi	s0,sp,48
  initlock(&itable.lock, "itable");
    80003b76:	00005597          	auipc	a1,0x5
    80003b7a:	a3a58593          	addi	a1,a1,-1478 # 800085b0 <etext+0x5b0>
    80003b7e:	0001f517          	auipc	a0,0x1f
    80003b82:	a5a50513          	addi	a0,a0,-1446 # 800225d8 <itable>
    80003b86:	fd7fc0ef          	jal	80000b5c <initlock>
  for (i = 0; i < NINODE; i++) {
    80003b8a:	0001f497          	auipc	s1,0x1f
    80003b8e:	a7648493          	addi	s1,s1,-1418 # 80022600 <itable+0x28>
    80003b92:	00020997          	auipc	s3,0x20
    80003b96:	4fe98993          	addi	s3,s3,1278 # 80024090 <log+0x10>
    initsleeplock(&itable.inode[i].lock, "inode");
    80003b9a:	00005917          	auipc	s2,0x5
    80003b9e:	a1e90913          	addi	s2,s2,-1506 # 800085b8 <etext+0x5b8>
    80003ba2:	85ca                	mv	a1,s2
    80003ba4:	8526                	mv	a0,s1
    80003ba6:	6ab000ef          	jal	80004a50 <initsleeplock>
  for (i = 0; i < NINODE; i++) {
    80003baa:	08848493          	addi	s1,s1,136
    80003bae:	ff349ae3          	bne	s1,s3,80003ba2 <iinit+0x3a>
}
    80003bb2:	70a2                	ld	ra,40(sp)
    80003bb4:	7402                	ld	s0,32(sp)
    80003bb6:	64e2                	ld	s1,24(sp)
    80003bb8:	6942                	ld	s2,16(sp)
    80003bba:	69a2                	ld	s3,8(sp)
    80003bbc:	6145                	addi	sp,sp,48
    80003bbe:	8082                	ret

0000000080003bc0 <ialloc>:
{
    80003bc0:	7139                	addi	sp,sp,-64
    80003bc2:	fc06                	sd	ra,56(sp)
    80003bc4:	f822                	sd	s0,48(sp)
    80003bc6:	0080                	addi	s0,sp,64
  for (inum = 1; inum < sb.ninodes; inum++) {
    80003bc8:	0001f717          	auipc	a4,0x1f
    80003bcc:	9fc72703          	lw	a4,-1540(a4) # 800225c4 <sb+0xc>
    80003bd0:	4785                	li	a5,1
    80003bd2:	06e7f063          	bgeu	a5,a4,80003c32 <ialloc+0x72>
    80003bd6:	f426                	sd	s1,40(sp)
    80003bd8:	f04a                	sd	s2,32(sp)
    80003bda:	ec4e                	sd	s3,24(sp)
    80003bdc:	e852                	sd	s4,16(sp)
    80003bde:	e456                	sd	s5,8(sp)
    80003be0:	e05a                	sd	s6,0(sp)
    80003be2:	8aaa                	mv	s5,a0
    80003be4:	8b2e                	mv	s6,a1
    80003be6:	4905                	li	s2,1
    bp = bread(dev, IBLOCK(inum, sb));
    80003be8:	0001fa17          	auipc	s4,0x1f
    80003bec:	9d0a0a13          	addi	s4,s4,-1584 # 800225b8 <sb>
    80003bf0:	00495593          	srli	a1,s2,0x4
    80003bf4:	018a2783          	lw	a5,24(s4)
    80003bf8:	9dbd                	addw	a1,a1,a5
    80003bfa:	8556                	mv	a0,s5
    80003bfc:	a69ff0ef          	jal	80003664 <bread>
    80003c00:	84aa                	mv	s1,a0
    dip = (struct dinode *)bp->data + inum % IPB;
    80003c02:	05850993          	addi	s3,a0,88
    80003c06:	00f97793          	andi	a5,s2,15
    80003c0a:	079a                	slli	a5,a5,0x6
    80003c0c:	99be                	add	s3,s3,a5
    if (dip->type == 0) { // a free inode
    80003c0e:	00099783          	lh	a5,0(s3)
    80003c12:	cb9d                	beqz	a5,80003c48 <ialloc+0x88>
    brelse(bp);
    80003c14:	b59ff0ef          	jal	8000376c <brelse>
  for (inum = 1; inum < sb.ninodes; inum++) {
    80003c18:	0905                	addi	s2,s2,1
    80003c1a:	00ca2703          	lw	a4,12(s4)
    80003c1e:	0009079b          	sext.w	a5,s2
    80003c22:	fce7e7e3          	bltu	a5,a4,80003bf0 <ialloc+0x30>
    80003c26:	74a2                	ld	s1,40(sp)
    80003c28:	7902                	ld	s2,32(sp)
    80003c2a:	69e2                	ld	s3,24(sp)
    80003c2c:	6a42                	ld	s4,16(sp)
    80003c2e:	6aa2                	ld	s5,8(sp)
    80003c30:	6b02                	ld	s6,0(sp)
  printk("ialloc: no inodes\n");
    80003c32:	00005517          	auipc	a0,0x5
    80003c36:	98e50513          	addi	a0,a0,-1650 # 800085c0 <etext+0x5c0>
    80003c3a:	8d1fc0ef          	jal	8000050a <printk>
  return 0;
    80003c3e:	4501                	li	a0,0
}
    80003c40:	70e2                	ld	ra,56(sp)
    80003c42:	7442                	ld	s0,48(sp)
    80003c44:	6121                	addi	sp,sp,64
    80003c46:	8082                	ret
      memset(dip, 0, sizeof(*dip));
    80003c48:	04000613          	li	a2,64
    80003c4c:	4581                	li	a1,0
    80003c4e:	854e                	mv	a0,s3
    80003c50:	846fd0ef          	jal	80000c96 <memset>
      dip->type = type;
    80003c54:	01699023          	sh	s6,0(s3)
      log_write(bp); // mark it allocated on the disk
    80003c58:	8526                	mv	a0,s1
    80003c5a:	4c5000ef          	jal	8000491e <log_write>
      brelse(bp);
    80003c5e:	8526                	mv	a0,s1
    80003c60:	b0dff0ef          	jal	8000376c <brelse>
      return iget(dev, inum);
    80003c64:	0009059b          	sext.w	a1,s2
    80003c68:	8556                	mv	a0,s5
    80003c6a:	e53ff0ef          	jal	80003abc <iget>
    80003c6e:	74a2                	ld	s1,40(sp)
    80003c70:	7902                	ld	s2,32(sp)
    80003c72:	69e2                	ld	s3,24(sp)
    80003c74:	6a42                	ld	s4,16(sp)
    80003c76:	6aa2                	ld	s5,8(sp)
    80003c78:	6b02                	ld	s6,0(sp)
    80003c7a:	b7d9                	j	80003c40 <ialloc+0x80>

0000000080003c7c <iupdate>:
{
    80003c7c:	1101                	addi	sp,sp,-32
    80003c7e:	ec06                	sd	ra,24(sp)
    80003c80:	e822                	sd	s0,16(sp)
    80003c82:	e426                	sd	s1,8(sp)
    80003c84:	e04a                	sd	s2,0(sp)
    80003c86:	1000                	addi	s0,sp,32
    80003c88:	84aa                	mv	s1,a0
  bp = bread(ip->dev, IBLOCK(ip->inum, sb));
    80003c8a:	415c                	lw	a5,4(a0)
    80003c8c:	0047d79b          	srliw	a5,a5,0x4
    80003c90:	0001f597          	auipc	a1,0x1f
    80003c94:	9405a583          	lw	a1,-1728(a1) # 800225d0 <sb+0x18>
    80003c98:	9dbd                	addw	a1,a1,a5
    80003c9a:	4108                	lw	a0,0(a0)
    80003c9c:	9c9ff0ef          	jal	80003664 <bread>
    80003ca0:	892a                	mv	s2,a0
  dip = (struct dinode *)bp->data + ip->inum % IPB;
    80003ca2:	05850793          	addi	a5,a0,88
    80003ca6:	40d8                	lw	a4,4(s1)
    80003ca8:	8b3d                	andi	a4,a4,15
    80003caa:	071a                	slli	a4,a4,0x6
    80003cac:	97ba                	add	a5,a5,a4
  dip->type = ip->type;
    80003cae:	04449703          	lh	a4,68(s1)
    80003cb2:	00e79023          	sh	a4,0(a5)
  dip->major = ip->major;
    80003cb6:	04649703          	lh	a4,70(s1)
    80003cba:	00e79123          	sh	a4,2(a5)
  dip->minor = ip->minor;
    80003cbe:	04849703          	lh	a4,72(s1)
    80003cc2:	00e79223          	sh	a4,4(a5)
  dip->nlink = ip->nlink;
    80003cc6:	04a49703          	lh	a4,74(s1)
    80003cca:	00e79323          	sh	a4,6(a5)
  dip->size = ip->size;
    80003cce:	44f8                	lw	a4,76(s1)
    80003cd0:	c798                	sw	a4,8(a5)
  memmove(dip->addrs, ip->addrs, sizeof(ip->addrs));
    80003cd2:	03400613          	li	a2,52
    80003cd6:	05048593          	addi	a1,s1,80
    80003cda:	00c78513          	addi	a0,a5,12
    80003cde:	814fd0ef          	jal	80000cf2 <memmove>
  log_write(bp);
    80003ce2:	854a                	mv	a0,s2
    80003ce4:	43b000ef          	jal	8000491e <log_write>
  brelse(bp);
    80003ce8:	854a                	mv	a0,s2
    80003cea:	a83ff0ef          	jal	8000376c <brelse>
}
    80003cee:	60e2                	ld	ra,24(sp)
    80003cf0:	6442                	ld	s0,16(sp)
    80003cf2:	64a2                	ld	s1,8(sp)
    80003cf4:	6902                	ld	s2,0(sp)
    80003cf6:	6105                	addi	sp,sp,32
    80003cf8:	8082                	ret

0000000080003cfa <idup>:
{
    80003cfa:	1101                	addi	sp,sp,-32
    80003cfc:	ec06                	sd	ra,24(sp)
    80003cfe:	e822                	sd	s0,16(sp)
    80003d00:	e426                	sd	s1,8(sp)
    80003d02:	1000                	addi	s0,sp,32
    80003d04:	84aa                	mv	s1,a0
  acquire(&itable.lock);
    80003d06:	0001f517          	auipc	a0,0x1f
    80003d0a:	8d250513          	addi	a0,a0,-1838 # 800225d8 <itable>
    80003d0e:	ec5fc0ef          	jal	80000bd2 <acquire>
  ip->ref++;
    80003d12:	449c                	lw	a5,8(s1)
    80003d14:	2785                	addiw	a5,a5,1
    80003d16:	c49c                	sw	a5,8(s1)
  release(&itable.lock);
    80003d18:	0001f517          	auipc	a0,0x1f
    80003d1c:	8c050513          	addi	a0,a0,-1856 # 800225d8 <itable>
    80003d20:	f3ffc0ef          	jal	80000c5e <release>
}
    80003d24:	8526                	mv	a0,s1
    80003d26:	60e2                	ld	ra,24(sp)
    80003d28:	6442                	ld	s0,16(sp)
    80003d2a:	64a2                	ld	s1,8(sp)
    80003d2c:	6105                	addi	sp,sp,32
    80003d2e:	8082                	ret

0000000080003d30 <ilock>:
{
    80003d30:	1101                	addi	sp,sp,-32
    80003d32:	ec06                	sd	ra,24(sp)
    80003d34:	e822                	sd	s0,16(sp)
    80003d36:	e426                	sd	s1,8(sp)
    80003d38:	1000                	addi	s0,sp,32
  if (ip == 0 || ip->ref < 1)
    80003d3a:	cd19                	beqz	a0,80003d58 <ilock+0x28>
    80003d3c:	84aa                	mv	s1,a0
    80003d3e:	451c                	lw	a5,8(a0)
    80003d40:	00f05c63          	blez	a5,80003d58 <ilock+0x28>
  acquiresleep(&ip->lock);
    80003d44:	0541                	addi	a0,a0,16
    80003d46:	541000ef          	jal	80004a86 <acquiresleep>
  if (ip->valid == 0) {
    80003d4a:	40bc                	lw	a5,64(s1)
    80003d4c:	cf89                	beqz	a5,80003d66 <ilock+0x36>
}
    80003d4e:	60e2                	ld	ra,24(sp)
    80003d50:	6442                	ld	s0,16(sp)
    80003d52:	64a2                	ld	s1,8(sp)
    80003d54:	6105                	addi	sp,sp,32
    80003d56:	8082                	ret
    80003d58:	e04a                	sd	s2,0(sp)
    panic("ilock");
    80003d5a:	00005517          	auipc	a0,0x5
    80003d5e:	87e50513          	addi	a0,a0,-1922 # 800085d8 <etext+0x5d8>
    80003d62:	a8ffc0ef          	jal	800007f0 <panic>
    80003d66:	e04a                	sd	s2,0(sp)
    bp = bread(ip->dev, IBLOCK(ip->inum, sb));
    80003d68:	40dc                	lw	a5,4(s1)
    80003d6a:	0047d79b          	srliw	a5,a5,0x4
    80003d6e:	0001f597          	auipc	a1,0x1f
    80003d72:	8625a583          	lw	a1,-1950(a1) # 800225d0 <sb+0x18>
    80003d76:	9dbd                	addw	a1,a1,a5
    80003d78:	4088                	lw	a0,0(s1)
    80003d7a:	8ebff0ef          	jal	80003664 <bread>
    80003d7e:	892a                	mv	s2,a0
    dip = (struct dinode *)bp->data + ip->inum % IPB;
    80003d80:	05850593          	addi	a1,a0,88
    80003d84:	40dc                	lw	a5,4(s1)
    80003d86:	8bbd                	andi	a5,a5,15
    80003d88:	079a                	slli	a5,a5,0x6
    80003d8a:	95be                	add	a1,a1,a5
    ip->type = dip->type;
    80003d8c:	00059783          	lh	a5,0(a1)
    80003d90:	04f49223          	sh	a5,68(s1)
    ip->major = dip->major;
    80003d94:	00259783          	lh	a5,2(a1)
    80003d98:	04f49323          	sh	a5,70(s1)
    ip->minor = dip->minor;
    80003d9c:	00459783          	lh	a5,4(a1)
    80003da0:	04f49423          	sh	a5,72(s1)
    ip->nlink = dip->nlink;
    80003da4:	00659783          	lh	a5,6(a1)
    80003da8:	04f49523          	sh	a5,74(s1)
    ip->size = dip->size;
    80003dac:	459c                	lw	a5,8(a1)
    80003dae:	c4fc                	sw	a5,76(s1)
    memmove(ip->addrs, dip->addrs, sizeof(ip->addrs));
    80003db0:	03400613          	li	a2,52
    80003db4:	05b1                	addi	a1,a1,12
    80003db6:	05048513          	addi	a0,s1,80
    80003dba:	f39fc0ef          	jal	80000cf2 <memmove>
    brelse(bp);
    80003dbe:	854a                	mv	a0,s2
    80003dc0:	9adff0ef          	jal	8000376c <brelse>
    ip->valid = 1;
    80003dc4:	4785                	li	a5,1
    80003dc6:	c0bc                	sw	a5,64(s1)
    if (ip->type == 0)
    80003dc8:	04449783          	lh	a5,68(s1)
    80003dcc:	c399                	beqz	a5,80003dd2 <ilock+0xa2>
    80003dce:	6902                	ld	s2,0(sp)
    80003dd0:	bfbd                	j	80003d4e <ilock+0x1e>
      panic("ilock: no type");
    80003dd2:	00005517          	auipc	a0,0x5
    80003dd6:	80e50513          	addi	a0,a0,-2034 # 800085e0 <etext+0x5e0>
    80003dda:	a17fc0ef          	jal	800007f0 <panic>

0000000080003dde <iunlock>:
{
    80003dde:	1101                	addi	sp,sp,-32
    80003de0:	ec06                	sd	ra,24(sp)
    80003de2:	e822                	sd	s0,16(sp)
    80003de4:	e426                	sd	s1,8(sp)
    80003de6:	e04a                	sd	s2,0(sp)
    80003de8:	1000                	addi	s0,sp,32
  if (ip == 0 || !holdingsleep(&ip->lock) || ip->ref < 1)
    80003dea:	c505                	beqz	a0,80003e12 <iunlock+0x34>
    80003dec:	84aa                	mv	s1,a0
    80003dee:	01050913          	addi	s2,a0,16
    80003df2:	854a                	mv	a0,s2
    80003df4:	51f000ef          	jal	80004b12 <holdingsleep>
    80003df8:	cd09                	beqz	a0,80003e12 <iunlock+0x34>
    80003dfa:	449c                	lw	a5,8(s1)
    80003dfc:	00f05b63          	blez	a5,80003e12 <iunlock+0x34>
  releasesleep(&ip->lock);
    80003e00:	854a                	mv	a0,s2
    80003e02:	4d9000ef          	jal	80004ada <releasesleep>
}
    80003e06:	60e2                	ld	ra,24(sp)
    80003e08:	6442                	ld	s0,16(sp)
    80003e0a:	64a2                	ld	s1,8(sp)
    80003e0c:	6902                	ld	s2,0(sp)
    80003e0e:	6105                	addi	sp,sp,32
    80003e10:	8082                	ret
    panic("iunlock");
    80003e12:	00004517          	auipc	a0,0x4
    80003e16:	7de50513          	addi	a0,a0,2014 # 800085f0 <etext+0x5f0>
    80003e1a:	9d7fc0ef          	jal	800007f0 <panic>

0000000080003e1e <itrunc>:

// Truncate inode (discard contents).
// Caller must hold ip->lock.
void
itrunc(struct inode *ip)
{
    80003e1e:	7179                	addi	sp,sp,-48
    80003e20:	f406                	sd	ra,40(sp)
    80003e22:	f022                	sd	s0,32(sp)
    80003e24:	ec26                	sd	s1,24(sp)
    80003e26:	e84a                	sd	s2,16(sp)
    80003e28:	e44e                	sd	s3,8(sp)
    80003e2a:	1800                	addi	s0,sp,48
    80003e2c:	89aa                	mv	s3,a0
  int i, j;
  struct buf *bp;
  uint *a;

  for (i = 0; i < NDIRECT; i++) {
    80003e2e:	05050493          	addi	s1,a0,80
    80003e32:	08050913          	addi	s2,a0,128
    80003e36:	a021                	j	80003e3e <itrunc+0x20>
    80003e38:	0491                	addi	s1,s1,4
    80003e3a:	01248b63          	beq	s1,s2,80003e50 <itrunc+0x32>
    if (ip->addrs[i]) {
    80003e3e:	408c                	lw	a1,0(s1)
    80003e40:	dde5                	beqz	a1,80003e38 <itrunc+0x1a>
      bfree(ip->dev, ip->addrs[i]);
    80003e42:	0009a503          	lw	a0,0(s3)
    80003e46:	a17ff0ef          	jal	8000385c <bfree>
      ip->addrs[i] = 0;
    80003e4a:	0004a023          	sw	zero,0(s1)
    80003e4e:	b7ed                	j	80003e38 <itrunc+0x1a>
    }
  }

  if (ip->addrs[NDIRECT]) {
    80003e50:	0809a583          	lw	a1,128(s3)
    80003e54:	ed89                	bnez	a1,80003e6e <itrunc+0x50>
    brelse(bp);
    bfree(ip->dev, ip->addrs[NDIRECT]);
    ip->addrs[NDIRECT] = 0;
  }

  ip->size = 0;
    80003e56:	0409a623          	sw	zero,76(s3)
  iupdate(ip);
    80003e5a:	854e                	mv	a0,s3
    80003e5c:	e21ff0ef          	jal	80003c7c <iupdate>
}
    80003e60:	70a2                	ld	ra,40(sp)
    80003e62:	7402                	ld	s0,32(sp)
    80003e64:	64e2                	ld	s1,24(sp)
    80003e66:	6942                	ld	s2,16(sp)
    80003e68:	69a2                	ld	s3,8(sp)
    80003e6a:	6145                	addi	sp,sp,48
    80003e6c:	8082                	ret
    80003e6e:	e052                	sd	s4,0(sp)
    bp = bread(ip->dev, ip->addrs[NDIRECT]);
    80003e70:	0009a503          	lw	a0,0(s3)
    80003e74:	ff0ff0ef          	jal	80003664 <bread>
    80003e78:	8a2a                	mv	s4,a0
    for (j = 0; j < NINDIRECT; j++) {
    80003e7a:	05850493          	addi	s1,a0,88
    80003e7e:	45850913          	addi	s2,a0,1112
    80003e82:	a021                	j	80003e8a <itrunc+0x6c>
    80003e84:	0491                	addi	s1,s1,4
    80003e86:	01248963          	beq	s1,s2,80003e98 <itrunc+0x7a>
      if (a[j])
    80003e8a:	408c                	lw	a1,0(s1)
    80003e8c:	dde5                	beqz	a1,80003e84 <itrunc+0x66>
        bfree(ip->dev, a[j]);
    80003e8e:	0009a503          	lw	a0,0(s3)
    80003e92:	9cbff0ef          	jal	8000385c <bfree>
    80003e96:	b7fd                	j	80003e84 <itrunc+0x66>
    brelse(bp);
    80003e98:	8552                	mv	a0,s4
    80003e9a:	8d3ff0ef          	jal	8000376c <brelse>
    bfree(ip->dev, ip->addrs[NDIRECT]);
    80003e9e:	0809a583          	lw	a1,128(s3)
    80003ea2:	0009a503          	lw	a0,0(s3)
    80003ea6:	9b7ff0ef          	jal	8000385c <bfree>
    ip->addrs[NDIRECT] = 0;
    80003eaa:	0809a023          	sw	zero,128(s3)
    80003eae:	6a02                	ld	s4,0(sp)
    80003eb0:	b75d                	j	80003e56 <itrunc+0x38>

0000000080003eb2 <iput>:
{
    80003eb2:	7179                	addi	sp,sp,-48
    80003eb4:	f406                	sd	ra,40(sp)
    80003eb6:	f022                	sd	s0,32(sp)
    80003eb8:	ec26                	sd	s1,24(sp)
    80003eba:	1800                	addi	s0,sp,48
    80003ebc:	84aa                	mv	s1,a0
  acquire(&itable.lock);
    80003ebe:	0001e517          	auipc	a0,0x1e
    80003ec2:	71a50513          	addi	a0,a0,1818 # 800225d8 <itable>
    80003ec6:	d0dfc0ef          	jal	80000bd2 <acquire>
  int last = (ip->ref == 1 && ip->valid && ip->nlink == 0);
    80003eca:	449c                	lw	a5,8(s1)
    80003ecc:	4705                	li	a4,1
    80003ece:	00e78f63          	beq	a5,a4,80003eec <iput+0x3a>
  ip->ref--;
    80003ed2:	37fd                	addiw	a5,a5,-1
    80003ed4:	c49c                	sw	a5,8(s1)
  release(&itable.lock);
    80003ed6:	0001e517          	auipc	a0,0x1e
    80003eda:	70250513          	addi	a0,a0,1794 # 800225d8 <itable>
    80003ede:	d81fc0ef          	jal	80000c5e <release>
}
    80003ee2:	70a2                	ld	ra,40(sp)
    80003ee4:	7402                	ld	s0,32(sp)
    80003ee6:	64e2                	ld	s1,24(sp)
    80003ee8:	6145                	addi	sp,sp,48
    80003eea:	8082                	ret
  int last = (ip->ref == 1 && ip->valid && ip->nlink == 0);
    80003eec:	40b8                	lw	a4,64(s1)
    80003eee:	d375                	beqz	a4,80003ed2 <iput+0x20>
    80003ef0:	e84a                	sd	s2,16(sp)
    80003ef2:	e052                	sd	s4,0(sp)
  uint dev = ip->dev, inum = ip->inum;
    80003ef4:	0004aa03          	lw	s4,0(s1)
    80003ef8:	0044a903          	lw	s2,4(s1)
  if (last) {
    80003efc:	04a49703          	lh	a4,74(s1)
    80003f00:	ef35                	bnez	a4,80003f7c <iput+0xca>
    80003f02:	e44e                	sd	s3,8(sp)
    acquiresleep(&ip->lock);
    80003f04:	01048993          	addi	s3,s1,16
    80003f08:	854e                	mv	a0,s3
    80003f0a:	37d000ef          	jal	80004a86 <acquiresleep>
    release(&itable.lock);
    80003f0e:	0001e517          	auipc	a0,0x1e
    80003f12:	6ca50513          	addi	a0,a0,1738 # 800225d8 <itable>
    80003f16:	d49fc0ef          	jal	80000c5e <release>
    itrunc(ip); // free the data blocks (type stays nonzero on disk)
    80003f1a:	8526                	mv	a0,s1
    80003f1c:	f03ff0ef          	jal	80003e1e <itrunc>
    ip->valid = 0;
    80003f20:	0404a023          	sw	zero,64(s1)
    releasesleep(&ip->lock);
    80003f24:	854e                	mv	a0,s3
    80003f26:	3b5000ef          	jal	80004ada <releasesleep>
    acquire(&itable.lock);
    80003f2a:	0001e517          	auipc	a0,0x1e
    80003f2e:	6ae50513          	addi	a0,a0,1710 # 800225d8 <itable>
    80003f32:	ca1fc0ef          	jal	80000bd2 <acquire>
  ip->ref--;
    80003f36:	449c                	lw	a5,8(s1)
    80003f38:	37fd                	addiw	a5,a5,-1
    80003f3a:	c49c                	sw	a5,8(s1)
  release(&itable.lock);
    80003f3c:	0001e517          	auipc	a0,0x1e
    80003f40:	69c50513          	addi	a0,a0,1692 # 800225d8 <itable>
    80003f44:	d1bfc0ef          	jal	80000c5e <release>
  struct buf *bp = bread(dev, IBLOCK(inum, sb));
    80003f48:	0049559b          	srliw	a1,s2,0x4
    80003f4c:	0001e797          	auipc	a5,0x1e
    80003f50:	6847a783          	lw	a5,1668(a5) # 800225d0 <sb+0x18>
    80003f54:	9dbd                	addw	a1,a1,a5
    80003f56:	8552                	mv	a0,s4
    80003f58:	f0cff0ef          	jal	80003664 <bread>
    80003f5c:	84aa                	mv	s1,a0
  struct dinode *dip = (struct dinode *)bp->data + inum % IPB;
    80003f5e:	00f97913          	andi	s2,s2,15
  dip->type = 0;
    80003f62:	091a                	slli	s2,s2,0x6
    80003f64:	992a                	add	s2,s2,a0
    80003f66:	04091c23          	sh	zero,88(s2)
  log_write(bp);
    80003f6a:	1b5000ef          	jal	8000491e <log_write>
  brelse(bp);
    80003f6e:	8526                	mv	a0,s1
    80003f70:	ffcff0ef          	jal	8000376c <brelse>
}
    80003f74:	6942                	ld	s2,16(sp)
    80003f76:	69a2                	ld	s3,8(sp)
    80003f78:	6a02                	ld	s4,0(sp)
    80003f7a:	b7a5                	j	80003ee2 <iput+0x30>
    80003f7c:	6942                	ld	s2,16(sp)
    80003f7e:	6a02                	ld	s4,0(sp)
    80003f80:	bf89                	j	80003ed2 <iput+0x20>

0000000080003f82 <iunlockput>:
{
    80003f82:	1101                	addi	sp,sp,-32
    80003f84:	ec06                	sd	ra,24(sp)
    80003f86:	e822                	sd	s0,16(sp)
    80003f88:	e426                	sd	s1,8(sp)
    80003f8a:	1000                	addi	s0,sp,32
    80003f8c:	84aa                	mv	s1,a0
  iunlock(ip);
    80003f8e:	e51ff0ef          	jal	80003dde <iunlock>
  iput(ip);
    80003f92:	8526                	mv	a0,s1
    80003f94:	f1fff0ef          	jal	80003eb2 <iput>
}
    80003f98:	60e2                	ld	ra,24(sp)
    80003f9a:	6442                	ld	s0,16(sp)
    80003f9c:	64a2                	ld	s1,8(sp)
    80003f9e:	6105                	addi	sp,sp,32
    80003fa0:	8082                	ret

0000000080003fa2 <ireclaim>:
  for (int inum = 1; inum < sb.ninodes; inum++) {
    80003fa2:	0001e717          	auipc	a4,0x1e
    80003fa6:	62272703          	lw	a4,1570(a4) # 800225c4 <sb+0xc>
    80003faa:	4785                	li	a5,1
    80003fac:	0ae7ff63          	bgeu	a5,a4,8000406a <ireclaim+0xc8>
{
    80003fb0:	7139                	addi	sp,sp,-64
    80003fb2:	fc06                	sd	ra,56(sp)
    80003fb4:	f822                	sd	s0,48(sp)
    80003fb6:	f426                	sd	s1,40(sp)
    80003fb8:	f04a                	sd	s2,32(sp)
    80003fba:	ec4e                	sd	s3,24(sp)
    80003fbc:	e852                	sd	s4,16(sp)
    80003fbe:	e456                	sd	s5,8(sp)
    80003fc0:	e05a                	sd	s6,0(sp)
    80003fc2:	0080                	addi	s0,sp,64
  for (int inum = 1; inum < sb.ninodes; inum++) {
    80003fc4:	4485                	li	s1,1
    struct buf *bp = bread(dev, IBLOCK(inum, sb));
    80003fc6:	00050a1b          	sext.w	s4,a0
    80003fca:	0001ea97          	auipc	s5,0x1e
    80003fce:	5eea8a93          	addi	s5,s5,1518 # 800225b8 <sb>
      printk("ireclaim: orphaned inode %d\n", inum);
    80003fd2:	00004b17          	auipc	s6,0x4
    80003fd6:	626b0b13          	addi	s6,s6,1574 # 800085f8 <etext+0x5f8>
    80003fda:	a099                	j	80004020 <ireclaim+0x7e>
    80003fdc:	85ce                	mv	a1,s3
    80003fde:	855a                	mv	a0,s6
    80003fe0:	d2afc0ef          	jal	8000050a <printk>
      ip = iget(dev, inum);
    80003fe4:	85ce                	mv	a1,s3
    80003fe6:	8552                	mv	a0,s4
    80003fe8:	ad5ff0ef          	jal	80003abc <iget>
    80003fec:	89aa                	mv	s3,a0
    brelse(bp);
    80003fee:	854a                	mv	a0,s2
    80003ff0:	f7cff0ef          	jal	8000376c <brelse>
    if (ip) {
    80003ff4:	00098f63          	beqz	s3,80004012 <ireclaim+0x70>
      begin_op();
    80003ff8:	780000ef          	jal	80004778 <begin_op>
      ilock(ip);
    80003ffc:	854e                	mv	a0,s3
    80003ffe:	d33ff0ef          	jal	80003d30 <ilock>
      iunlock(ip);
    80004002:	854e                	mv	a0,s3
    80004004:	ddbff0ef          	jal	80003dde <iunlock>
      iput(ip);
    80004008:	854e                	mv	a0,s3
    8000400a:	ea9ff0ef          	jal	80003eb2 <iput>
      end_op();
    8000400e:	7f0000ef          	jal	800047fe <end_op>
  for (int inum = 1; inum < sb.ninodes; inum++) {
    80004012:	0485                	addi	s1,s1,1
    80004014:	00caa703          	lw	a4,12(s5)
    80004018:	0004879b          	sext.w	a5,s1
    8000401c:	02e7fd63          	bgeu	a5,a4,80004056 <ireclaim+0xb4>
    80004020:	0004899b          	sext.w	s3,s1
    struct buf *bp = bread(dev, IBLOCK(inum, sb));
    80004024:	0044d593          	srli	a1,s1,0x4
    80004028:	018aa783          	lw	a5,24(s5)
    8000402c:	9dbd                	addw	a1,a1,a5
    8000402e:	8552                	mv	a0,s4
    80004030:	e34ff0ef          	jal	80003664 <bread>
    80004034:	892a                	mv	s2,a0
    struct dinode *dip = (struct dinode *)bp->data + inum % IPB;
    80004036:	05850793          	addi	a5,a0,88
    8000403a:	00f9f713          	andi	a4,s3,15
    8000403e:	071a                	slli	a4,a4,0x6
    80004040:	97ba                	add	a5,a5,a4
    if (dip->type != 0 && dip->nlink == 0) { // is an orphaned inode
    80004042:	00079703          	lh	a4,0(a5)
    80004046:	c701                	beqz	a4,8000404e <ireclaim+0xac>
    80004048:	00679783          	lh	a5,6(a5)
    8000404c:	dbc1                	beqz	a5,80003fdc <ireclaim+0x3a>
    brelse(bp);
    8000404e:	854a                	mv	a0,s2
    80004050:	f1cff0ef          	jal	8000376c <brelse>
    if (ip) {
    80004054:	bf7d                	j	80004012 <ireclaim+0x70>
}
    80004056:	70e2                	ld	ra,56(sp)
    80004058:	7442                	ld	s0,48(sp)
    8000405a:	74a2                	ld	s1,40(sp)
    8000405c:	7902                	ld	s2,32(sp)
    8000405e:	69e2                	ld	s3,24(sp)
    80004060:	6a42                	ld	s4,16(sp)
    80004062:	6aa2                	ld	s5,8(sp)
    80004064:	6b02                	ld	s6,0(sp)
    80004066:	6121                	addi	sp,sp,64
    80004068:	8082                	ret
    8000406a:	8082                	ret

000000008000406c <fsinit>:
{
    8000406c:	7179                	addi	sp,sp,-48
    8000406e:	f406                	sd	ra,40(sp)
    80004070:	f022                	sd	s0,32(sp)
    80004072:	ec26                	sd	s1,24(sp)
    80004074:	e84a                	sd	s2,16(sp)
    80004076:	e44e                	sd	s3,8(sp)
    80004078:	1800                	addi	s0,sp,48
    8000407a:	84aa                	mv	s1,a0
  bp = bread(dev, 1);
    8000407c:	4585                	li	a1,1
    8000407e:	de6ff0ef          	jal	80003664 <bread>
    80004082:	892a                	mv	s2,a0
  memmove(sb, bp->data, sizeof(*sb));
    80004084:	0001e997          	auipc	s3,0x1e
    80004088:	53498993          	addi	s3,s3,1332 # 800225b8 <sb>
    8000408c:	02000613          	li	a2,32
    80004090:	05850593          	addi	a1,a0,88
    80004094:	854e                	mv	a0,s3
    80004096:	c5dfc0ef          	jal	80000cf2 <memmove>
  brelse(bp);
    8000409a:	854a                	mv	a0,s2
    8000409c:	ed0ff0ef          	jal	8000376c <brelse>
  if (sb.magic != FSMAGIC)
    800040a0:	0009a703          	lw	a4,0(s3)
    800040a4:	102037b7          	lui	a5,0x10203
    800040a8:	04078793          	addi	a5,a5,64 # 10203040 <_entry-0x6fdfcfc0>
    800040ac:	02f71363          	bne	a4,a5,800040d2 <fsinit+0x66>
  initlog(dev, &sb);
    800040b0:	0001e597          	auipc	a1,0x1e
    800040b4:	50858593          	addi	a1,a1,1288 # 800225b8 <sb>
    800040b8:	8526                	mv	a0,s1
    800040ba:	640000ef          	jal	800046fa <initlog>
  ireclaim(dev);
    800040be:	8526                	mv	a0,s1
    800040c0:	ee3ff0ef          	jal	80003fa2 <ireclaim>
}
    800040c4:	70a2                	ld	ra,40(sp)
    800040c6:	7402                	ld	s0,32(sp)
    800040c8:	64e2                	ld	s1,24(sp)
    800040ca:	6942                	ld	s2,16(sp)
    800040cc:	69a2                	ld	s3,8(sp)
    800040ce:	6145                	addi	sp,sp,48
    800040d0:	8082                	ret
    panic("invalid file system");
    800040d2:	00004517          	auipc	a0,0x4
    800040d6:	54650513          	addi	a0,a0,1350 # 80008618 <etext+0x618>
    800040da:	f16fc0ef          	jal	800007f0 <panic>

00000000800040de <stati>:

// Copy stat information from inode.
// Caller must hold ip->lock.
void
stati(struct inode *ip, struct stat *st)
{
    800040de:	1141                	addi	sp,sp,-16
    800040e0:	e422                	sd	s0,8(sp)
    800040e2:	0800                	addi	s0,sp,16
  st->dev = ip->dev;
    800040e4:	411c                	lw	a5,0(a0)
    800040e6:	c19c                	sw	a5,0(a1)
  st->ino = ip->inum;
    800040e8:	415c                	lw	a5,4(a0)
    800040ea:	c1dc                	sw	a5,4(a1)
  st->type = ip->type;
    800040ec:	04451783          	lh	a5,68(a0)
    800040f0:	00f59423          	sh	a5,8(a1)
  st->nlink = ip->nlink;
    800040f4:	04a51783          	lh	a5,74(a0)
    800040f8:	00f59523          	sh	a5,10(a1)
  st->size = ip->size;
    800040fc:	04c56783          	lwu	a5,76(a0)
    80004100:	e99c                	sd	a5,16(a1)
}
    80004102:	6422                	ld	s0,8(sp)
    80004104:	0141                	addi	sp,sp,16
    80004106:	8082                	ret

0000000080004108 <readi>:
readi(struct inode *ip, int user_dst, uint64 dst, uint off, uint n)
{
  uint tot, m;
  struct buf *bp;

  if (off > ip->size || off + n < off)
    80004108:	457c                	lw	a5,76(a0)
    8000410a:	0ed7eb63          	bltu	a5,a3,80004200 <readi+0xf8>
{
    8000410e:	7159                	addi	sp,sp,-112
    80004110:	f486                	sd	ra,104(sp)
    80004112:	f0a2                	sd	s0,96(sp)
    80004114:	eca6                	sd	s1,88(sp)
    80004116:	e0d2                	sd	s4,64(sp)
    80004118:	fc56                	sd	s5,56(sp)
    8000411a:	f85a                	sd	s6,48(sp)
    8000411c:	f45e                	sd	s7,40(sp)
    8000411e:	1880                	addi	s0,sp,112
    80004120:	8b2a                	mv	s6,a0
    80004122:	8bae                	mv	s7,a1
    80004124:	8a32                	mv	s4,a2
    80004126:	84b6                	mv	s1,a3
    80004128:	8aba                	mv	s5,a4
  if (off > ip->size || off + n < off)
    8000412a:	9f35                	addw	a4,a4,a3
    return 0;
    8000412c:	4501                	li	a0,0
  if (off > ip->size || off + n < off)
    8000412e:	0cd76063          	bltu	a4,a3,800041ee <readi+0xe6>
    80004132:	e4ce                	sd	s3,72(sp)
  if (off + n > ip->size)
    80004134:	00e7f463          	bgeu	a5,a4,8000413c <readi+0x34>
    n = ip->size - off;
    80004138:	40d78abb          	subw	s5,a5,a3

  for (tot = 0; tot < n; tot += m, off += m, dst += m) {
    8000413c:	080a8f63          	beqz	s5,800041da <readi+0xd2>
    80004140:	e8ca                	sd	s2,80(sp)
    80004142:	f062                	sd	s8,32(sp)
    80004144:	ec66                	sd	s9,24(sp)
    80004146:	e86a                	sd	s10,16(sp)
    80004148:	e46e                	sd	s11,8(sp)
    8000414a:	4981                	li	s3,0
    uint addr = bmap(ip, off / BSIZE);
    if (addr == 0)
      break;
    bp = bread(ip->dev, addr);
    m = min(n - tot, BSIZE - off % BSIZE);
    8000414c:	40000c93          	li	s9,1024
    if (either_copyout(user_dst, dst, bp->data + (off % BSIZE), m) == -1) {
    80004150:	5c7d                	li	s8,-1
    80004152:	a80d                	j	80004184 <readi+0x7c>
    80004154:	020d1d93          	slli	s11,s10,0x20
    80004158:	020ddd93          	srli	s11,s11,0x20
    8000415c:	05890613          	addi	a2,s2,88
    80004160:	86ee                	mv	a3,s11
    80004162:	963a                	add	a2,a2,a4
    80004164:	85d2                	mv	a1,s4
    80004166:	855e                	mv	a0,s7
    80004168:	dd4fe0ef          	jal	8000273c <either_copyout>
    8000416c:	05850763          	beq	a0,s8,800041ba <readi+0xb2>
      brelse(bp);
      tot = -1;
      break;
    }
    brelse(bp);
    80004170:	854a                	mv	a0,s2
    80004172:	dfaff0ef          	jal	8000376c <brelse>
  for (tot = 0; tot < n; tot += m, off += m, dst += m) {
    80004176:	013d09bb          	addw	s3,s10,s3
    8000417a:	009d04bb          	addw	s1,s10,s1
    8000417e:	9a6e                	add	s4,s4,s11
    80004180:	0559f763          	bgeu	s3,s5,800041ce <readi+0xc6>
    uint addr = bmap(ip, off / BSIZE);
    80004184:	00a4d59b          	srliw	a1,s1,0xa
    80004188:	855a                	mv	a0,s6
    8000418a:	85fff0ef          	jal	800039e8 <bmap>
    8000418e:	0005059b          	sext.w	a1,a0
    if (addr == 0)
    80004192:	c5b1                	beqz	a1,800041de <readi+0xd6>
    bp = bread(ip->dev, addr);
    80004194:	000b2503          	lw	a0,0(s6)
    80004198:	cccff0ef          	jal	80003664 <bread>
    8000419c:	892a                	mv	s2,a0
    m = min(n - tot, BSIZE - off % BSIZE);
    8000419e:	3ff4f713          	andi	a4,s1,1023
    800041a2:	40ec87bb          	subw	a5,s9,a4
    800041a6:	413a86bb          	subw	a3,s5,s3
    800041aa:	8d3e                	mv	s10,a5
    800041ac:	2781                	sext.w	a5,a5
    800041ae:	0006861b          	sext.w	a2,a3
    800041b2:	faf671e3          	bgeu	a2,a5,80004154 <readi+0x4c>
    800041b6:	8d36                	mv	s10,a3
    800041b8:	bf71                	j	80004154 <readi+0x4c>
      brelse(bp);
    800041ba:	854a                	mv	a0,s2
    800041bc:	db0ff0ef          	jal	8000376c <brelse>
      tot = -1;
    800041c0:	59fd                	li	s3,-1
      break;
    800041c2:	6946                	ld	s2,80(sp)
    800041c4:	7c02                	ld	s8,32(sp)
    800041c6:	6ce2                	ld	s9,24(sp)
    800041c8:	6d42                	ld	s10,16(sp)
    800041ca:	6da2                	ld	s11,8(sp)
    800041cc:	a831                	j	800041e8 <readi+0xe0>
    800041ce:	6946                	ld	s2,80(sp)
    800041d0:	7c02                	ld	s8,32(sp)
    800041d2:	6ce2                	ld	s9,24(sp)
    800041d4:	6d42                	ld	s10,16(sp)
    800041d6:	6da2                	ld	s11,8(sp)
    800041d8:	a801                	j	800041e8 <readi+0xe0>
  for (tot = 0; tot < n; tot += m, off += m, dst += m) {
    800041da:	89d6                	mv	s3,s5
    800041dc:	a031                	j	800041e8 <readi+0xe0>
    800041de:	6946                	ld	s2,80(sp)
    800041e0:	7c02                	ld	s8,32(sp)
    800041e2:	6ce2                	ld	s9,24(sp)
    800041e4:	6d42                	ld	s10,16(sp)
    800041e6:	6da2                	ld	s11,8(sp)
  }
  return tot;
    800041e8:	0009851b          	sext.w	a0,s3
    800041ec:	69a6                	ld	s3,72(sp)
}
    800041ee:	70a6                	ld	ra,104(sp)
    800041f0:	7406                	ld	s0,96(sp)
    800041f2:	64e6                	ld	s1,88(sp)
    800041f4:	6a06                	ld	s4,64(sp)
    800041f6:	7ae2                	ld	s5,56(sp)
    800041f8:	7b42                	ld	s6,48(sp)
    800041fa:	7ba2                	ld	s7,40(sp)
    800041fc:	6165                	addi	sp,sp,112
    800041fe:	8082                	ret
    return 0;
    80004200:	4501                	li	a0,0
}
    80004202:	8082                	ret

0000000080004204 <writei>:
writei(struct inode *ip, int user_src, uint64 src, uint off, uint n)
{
  uint tot, m;
  struct buf *bp;

  if (off > ip->size || off + n < off)
    80004204:	457c                	lw	a5,76(a0)
    80004206:	10d7e363          	bltu	a5,a3,8000430c <writei+0x108>
{
    8000420a:	7159                	addi	sp,sp,-112
    8000420c:	f486                	sd	ra,104(sp)
    8000420e:	f0a2                	sd	s0,96(sp)
    80004210:	e8ca                	sd	s2,80(sp)
    80004212:	e0d2                	sd	s4,64(sp)
    80004214:	fc56                	sd	s5,56(sp)
    80004216:	f85a                	sd	s6,48(sp)
    80004218:	f45e                	sd	s7,40(sp)
    8000421a:	1880                	addi	s0,sp,112
    8000421c:	8aaa                	mv	s5,a0
    8000421e:	8bae                	mv	s7,a1
    80004220:	8a32                	mv	s4,a2
    80004222:	8936                	mv	s2,a3
    80004224:	8b3a                	mv	s6,a4
  if (off > ip->size || off + n < off)
    80004226:	00e687bb          	addw	a5,a3,a4
    8000422a:	0ed7e363          	bltu	a5,a3,80004310 <writei+0x10c>
    return -1;
  if (off + n > MAXFILE * BSIZE)
    8000422e:	00043737          	lui	a4,0x43
    80004232:	0ef76163          	bltu	a4,a5,80004314 <writei+0x110>
    80004236:	e4ce                	sd	s3,72(sp)
    return -1;

  for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80004238:	0c0b0263          	beqz	s6,800042fc <writei+0xf8>
    8000423c:	eca6                	sd	s1,88(sp)
    8000423e:	f062                	sd	s8,32(sp)
    80004240:	ec66                	sd	s9,24(sp)
    80004242:	e86a                	sd	s10,16(sp)
    80004244:	e46e                	sd	s11,8(sp)
    80004246:	4981                	li	s3,0
    uint addr = bmap(ip, off / BSIZE);
    if (addr == 0)
      break;
    bp = bread(ip->dev, addr);
    m = min(n - tot, BSIZE - off % BSIZE);
    80004248:	40000c93          	li	s9,1024
    if (either_copyin(bp->data + (off % BSIZE), user_src, src, m) == -1) {
    8000424c:	5c7d                	li	s8,-1
    8000424e:	a825                	j	80004286 <writei+0x82>
    80004250:	020d1d93          	slli	s11,s10,0x20
    80004254:	020ddd93          	srli	s11,s11,0x20
    80004258:	05848513          	addi	a0,s1,88
    8000425c:	86ee                	mv	a3,s11
    8000425e:	8652                	mv	a2,s4
    80004260:	85de                	mv	a1,s7
    80004262:	953a                	add	a0,a0,a4
    80004264:	d24fe0ef          	jal	80002788 <either_copyin>
    80004268:	05850a63          	beq	a0,s8,800042bc <writei+0xb8>
      // Might have partially updated the block, so we need to log it.
      log_write(bp);
      brelse(bp);
      break;
    }
    log_write(bp);
    8000426c:	8526                	mv	a0,s1
    8000426e:	6b0000ef          	jal	8000491e <log_write>
    brelse(bp);
    80004272:	8526                	mv	a0,s1
    80004274:	cf8ff0ef          	jal	8000376c <brelse>
  for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80004278:	013d09bb          	addw	s3,s10,s3
    8000427c:	012d093b          	addw	s2,s10,s2
    80004280:	9a6e                	add	s4,s4,s11
    80004282:	0569f363          	bgeu	s3,s6,800042c8 <writei+0xc4>
    uint addr = bmap(ip, off / BSIZE);
    80004286:	00a9559b          	srliw	a1,s2,0xa
    8000428a:	8556                	mv	a0,s5
    8000428c:	f5cff0ef          	jal	800039e8 <bmap>
    80004290:	0005059b          	sext.w	a1,a0
    if (addr == 0)
    80004294:	c995                	beqz	a1,800042c8 <writei+0xc4>
    bp = bread(ip->dev, addr);
    80004296:	000aa503          	lw	a0,0(s5)
    8000429a:	bcaff0ef          	jal	80003664 <bread>
    8000429e:	84aa                	mv	s1,a0
    m = min(n - tot, BSIZE - off % BSIZE);
    800042a0:	3ff97713          	andi	a4,s2,1023
    800042a4:	40ec87bb          	subw	a5,s9,a4
    800042a8:	413b06bb          	subw	a3,s6,s3
    800042ac:	8d3e                	mv	s10,a5
    800042ae:	2781                	sext.w	a5,a5
    800042b0:	0006861b          	sext.w	a2,a3
    800042b4:	f8f67ee3          	bgeu	a2,a5,80004250 <writei+0x4c>
    800042b8:	8d36                	mv	s10,a3
    800042ba:	bf59                	j	80004250 <writei+0x4c>
      log_write(bp);
    800042bc:	8526                	mv	a0,s1
    800042be:	660000ef          	jal	8000491e <log_write>
      brelse(bp);
    800042c2:	8526                	mv	a0,s1
    800042c4:	ca8ff0ef          	jal	8000376c <brelse>
  }

  if (off > ip->size)
    800042c8:	04caa783          	lw	a5,76(s5)
    800042cc:	0327fa63          	bgeu	a5,s2,80004300 <writei+0xfc>
    ip->size = off;
    800042d0:	052aa623          	sw	s2,76(s5)
    800042d4:	64e6                	ld	s1,88(sp)
    800042d6:	7c02                	ld	s8,32(sp)
    800042d8:	6ce2                	ld	s9,24(sp)
    800042da:	6d42                	ld	s10,16(sp)
    800042dc:	6da2                	ld	s11,8(sp)

  // write the i-node back to disk even if the size didn't change
  // because the loop above might have called bmap() and added a new
  // block to ip->addrs[].
  iupdate(ip);
    800042de:	8556                	mv	a0,s5
    800042e0:	99dff0ef          	jal	80003c7c <iupdate>

  return tot;
    800042e4:	0009851b          	sext.w	a0,s3
    800042e8:	69a6                	ld	s3,72(sp)
}
    800042ea:	70a6                	ld	ra,104(sp)
    800042ec:	7406                	ld	s0,96(sp)
    800042ee:	6946                	ld	s2,80(sp)
    800042f0:	6a06                	ld	s4,64(sp)
    800042f2:	7ae2                	ld	s5,56(sp)
    800042f4:	7b42                	ld	s6,48(sp)
    800042f6:	7ba2                	ld	s7,40(sp)
    800042f8:	6165                	addi	sp,sp,112
    800042fa:	8082                	ret
  for (tot = 0; tot < n; tot += m, off += m, src += m) {
    800042fc:	89da                	mv	s3,s6
    800042fe:	b7c5                	j	800042de <writei+0xda>
    80004300:	64e6                	ld	s1,88(sp)
    80004302:	7c02                	ld	s8,32(sp)
    80004304:	6ce2                	ld	s9,24(sp)
    80004306:	6d42                	ld	s10,16(sp)
    80004308:	6da2                	ld	s11,8(sp)
    8000430a:	bfd1                	j	800042de <writei+0xda>
    return -1;
    8000430c:	557d                	li	a0,-1
}
    8000430e:	8082                	ret
    return -1;
    80004310:	557d                	li	a0,-1
    80004312:	bfe1                	j	800042ea <writei+0xe6>
    return -1;
    80004314:	557d                	li	a0,-1
    80004316:	bfd1                	j	800042ea <writei+0xe6>

0000000080004318 <namecmp>:

// Directories

int
namecmp(const char *s, const char *t)
{
    80004318:	1141                	addi	sp,sp,-16
    8000431a:	e406                	sd	ra,8(sp)
    8000431c:	e022                	sd	s0,0(sp)
    8000431e:	0800                	addi	s0,sp,16
  return strncmp(s, t, DIRSIZ);
    80004320:	4639                	li	a2,14
    80004322:	a41fc0ef          	jal	80000d62 <strncmp>
}
    80004326:	60a2                	ld	ra,8(sp)
    80004328:	6402                	ld	s0,0(sp)
    8000432a:	0141                	addi	sp,sp,16
    8000432c:	8082                	ret

000000008000432e <dirlookup>:

// Look for a directory entry in a directory.
// If found, set *poff to byte offset of entry.
struct inode *
dirlookup(struct inode *dp, char *name, uint *poff)
{
    8000432e:	7139                	addi	sp,sp,-64
    80004330:	fc06                	sd	ra,56(sp)
    80004332:	f822                	sd	s0,48(sp)
    80004334:	f426                	sd	s1,40(sp)
    80004336:	f04a                	sd	s2,32(sp)
    80004338:	ec4e                	sd	s3,24(sp)
    8000433a:	e852                	sd	s4,16(sp)
    8000433c:	0080                	addi	s0,sp,64
  uint off, inum;
  struct dirent de;

  if (dp->type != T_DIR)
    8000433e:	04451703          	lh	a4,68(a0)
    80004342:	4785                	li	a5,1
    80004344:	00f71a63          	bne	a4,a5,80004358 <dirlookup+0x2a>
    80004348:	892a                	mv	s2,a0
    8000434a:	89ae                	mv	s3,a1
    8000434c:	8a32                	mv	s4,a2
    panic("dirlookup not DIR");

  for (off = 0; off < dp->size; off += sizeof(de)) {
    8000434e:	457c                	lw	a5,76(a0)
    80004350:	4481                	li	s1,0
      inum = de.inum;
      return iget(dp->dev, inum);
    }
  }

  return 0;
    80004352:	4501                	li	a0,0
  for (off = 0; off < dp->size; off += sizeof(de)) {
    80004354:	e39d                	bnez	a5,8000437a <dirlookup+0x4c>
    80004356:	a095                	j	800043ba <dirlookup+0x8c>
    panic("dirlookup not DIR");
    80004358:	00004517          	auipc	a0,0x4
    8000435c:	2d850513          	addi	a0,a0,728 # 80008630 <etext+0x630>
    80004360:	c90fc0ef          	jal	800007f0 <panic>
      panic("dirlookup read");
    80004364:	00004517          	auipc	a0,0x4
    80004368:	2e450513          	addi	a0,a0,740 # 80008648 <etext+0x648>
    8000436c:	c84fc0ef          	jal	800007f0 <panic>
  for (off = 0; off < dp->size; off += sizeof(de)) {
    80004370:	24c1                	addiw	s1,s1,16
    80004372:	04c92783          	lw	a5,76(s2)
    80004376:	04f4f163          	bgeu	s1,a5,800043b8 <dirlookup+0x8a>
    if (readi(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    8000437a:	4741                	li	a4,16
    8000437c:	86a6                	mv	a3,s1
    8000437e:	fc040613          	addi	a2,s0,-64
    80004382:	4581                	li	a1,0
    80004384:	854a                	mv	a0,s2
    80004386:	d83ff0ef          	jal	80004108 <readi>
    8000438a:	47c1                	li	a5,16
    8000438c:	fcf51ce3          	bne	a0,a5,80004364 <dirlookup+0x36>
    if (de.inum == 0)
    80004390:	fc045783          	lhu	a5,-64(s0)
    80004394:	dff1                	beqz	a5,80004370 <dirlookup+0x42>
    if (namecmp(name, de.name) == 0) {
    80004396:	fc240593          	addi	a1,s0,-62
    8000439a:	854e                	mv	a0,s3
    8000439c:	f7dff0ef          	jal	80004318 <namecmp>
    800043a0:	f961                	bnez	a0,80004370 <dirlookup+0x42>
      if (poff)
    800043a2:	000a0463          	beqz	s4,800043aa <dirlookup+0x7c>
        *poff = off;
    800043a6:	009a2023          	sw	s1,0(s4)
      return iget(dp->dev, inum);
    800043aa:	fc045583          	lhu	a1,-64(s0)
    800043ae:	00092503          	lw	a0,0(s2)
    800043b2:	f0aff0ef          	jal	80003abc <iget>
    800043b6:	a011                	j	800043ba <dirlookup+0x8c>
  return 0;
    800043b8:	4501                	li	a0,0
}
    800043ba:	70e2                	ld	ra,56(sp)
    800043bc:	7442                	ld	s0,48(sp)
    800043be:	74a2                	ld	s1,40(sp)
    800043c0:	7902                	ld	s2,32(sp)
    800043c2:	69e2                	ld	s3,24(sp)
    800043c4:	6a42                	ld	s4,16(sp)
    800043c6:	6121                	addi	sp,sp,64
    800043c8:	8082                	ret

00000000800043ca <namex>:
// If parent != 0, return the inode for the parent and copy the final
// path element into name, which must have room for DIRSIZ bytes.
// Must be called inside a transaction since it calls iput().
static struct inode *
namex(char *path, int nameiparent, char *name)
{
    800043ca:	711d                	addi	sp,sp,-96
    800043cc:	ec86                	sd	ra,88(sp)
    800043ce:	e8a2                	sd	s0,80(sp)
    800043d0:	e4a6                	sd	s1,72(sp)
    800043d2:	e0ca                	sd	s2,64(sp)
    800043d4:	fc4e                	sd	s3,56(sp)
    800043d6:	f852                	sd	s4,48(sp)
    800043d8:	f456                	sd	s5,40(sp)
    800043da:	f05a                	sd	s6,32(sp)
    800043dc:	ec5e                	sd	s7,24(sp)
    800043de:	e862                	sd	s8,16(sp)
    800043e0:	e466                	sd	s9,8(sp)
    800043e2:	1080                	addi	s0,sp,96
    800043e4:	84aa                	mv	s1,a0
    800043e6:	8b2e                	mv	s6,a1
    800043e8:	8ab2                	mv	s5,a2
  struct inode *ip, *next;

  if (*path == '/')
    800043ea:	00054703          	lbu	a4,0(a0)
    800043ee:	02f00793          	li	a5,47
    800043f2:	00f70e63          	beq	a4,a5,8000440e <namex+0x44>
    ip = iget(ROOTDEV, ROOTINO);
  else
    ip = idup(myproc()->cwd);
    800043f6:	917fd0ef          	jal	80001d0c <myproc>
    800043fa:	15053503          	ld	a0,336(a0)
    800043fe:	8fdff0ef          	jal	80003cfa <idup>
    80004402:	8a2a                	mv	s4,a0
  while (*path == '/')
    80004404:	02f00913          	li	s2,47
  if (len >= DIRSIZ)
    80004408:	4c35                	li	s8,13

  while ((path = skipelem(path, name)) != 0) {
    ilock(ip);
    if (ip->type != T_DIR) {
    8000440a:	4b85                	li	s7,1
    8000440c:	a075                	j	800044b8 <namex+0xee>
    ip = iget(ROOTDEV, ROOTINO);
    8000440e:	4585                	li	a1,1
    80004410:	4505                	li	a0,1
    80004412:	eaaff0ef          	jal	80003abc <iget>
    80004416:	8a2a                	mv	s4,a0
    80004418:	b7f5                	j	80004404 <namex+0x3a>
      iunlockput(ip);
    8000441a:	8552                	mv	a0,s4
    8000441c:	b67ff0ef          	jal	80003f82 <iunlockput>
      return 0;
    80004420:	4a01                	li	s4,0
  if (nameiparent) {
    iput(ip);
    return 0;
  }
  return ip;
}
    80004422:	8552                	mv	a0,s4
    80004424:	60e6                	ld	ra,88(sp)
    80004426:	6446                	ld	s0,80(sp)
    80004428:	64a6                	ld	s1,72(sp)
    8000442a:	6906                	ld	s2,64(sp)
    8000442c:	79e2                	ld	s3,56(sp)
    8000442e:	7a42                	ld	s4,48(sp)
    80004430:	7aa2                	ld	s5,40(sp)
    80004432:	7b02                	ld	s6,32(sp)
    80004434:	6be2                	ld	s7,24(sp)
    80004436:	6c42                	ld	s8,16(sp)
    80004438:	6ca2                	ld	s9,8(sp)
    8000443a:	6125                	addi	sp,sp,96
    8000443c:	8082                	ret
      iunlockput(ip);
    8000443e:	8552                	mv	a0,s4
    80004440:	b43ff0ef          	jal	80003f82 <iunlockput>
      return 0;
    80004444:	4a01                	li	s4,0
    80004446:	bff1                	j	80004422 <namex+0x58>
      iunlock(ip);
    80004448:	8552                	mv	a0,s4
    8000444a:	995ff0ef          	jal	80003dde <iunlock>
      return ip;
    8000444e:	bfd1                	j	80004422 <namex+0x58>
      iunlockput(ip);
    80004450:	8552                	mv	a0,s4
    80004452:	b31ff0ef          	jal	80003f82 <iunlockput>
      return 0;
    80004456:	8a4e                	mv	s4,s3
    80004458:	b7e9                	j	80004422 <namex+0x58>
  len = path - s;
    8000445a:	40998633          	sub	a2,s3,s1
    8000445e:	00060c9b          	sext.w	s9,a2
  if (len >= DIRSIZ)
    80004462:	099c5363          	bge	s8,s9,800044e8 <namex+0x11e>
    memmove(name, s, DIRSIZ);
    80004466:	4639                	li	a2,14
    80004468:	85a6                	mv	a1,s1
    8000446a:	8556                	mv	a0,s5
    8000446c:	887fc0ef          	jal	80000cf2 <memmove>
    80004470:	84ce                	mv	s1,s3
  while (*path == '/')
    80004472:	0004c783          	lbu	a5,0(s1)
    80004476:	01279763          	bne	a5,s2,80004484 <namex+0xba>
    path++;
    8000447a:	0485                	addi	s1,s1,1
  while (*path == '/')
    8000447c:	0004c783          	lbu	a5,0(s1)
    80004480:	ff278de3          	beq	a5,s2,8000447a <namex+0xb0>
    ilock(ip);
    80004484:	8552                	mv	a0,s4
    80004486:	8abff0ef          	jal	80003d30 <ilock>
    if (ip->type != T_DIR) {
    8000448a:	044a1783          	lh	a5,68(s4)
    8000448e:	f97796e3          	bne	a5,s7,8000441a <namex+0x50>
    if (ip->nlink == 0) {
    80004492:	04aa1783          	lh	a5,74(s4)
    80004496:	d7c5                	beqz	a5,8000443e <namex+0x74>
    if (nameiparent && *path == '\0') {
    80004498:	000b0563          	beqz	s6,800044a2 <namex+0xd8>
    8000449c:	0004c783          	lbu	a5,0(s1)
    800044a0:	d7c5                	beqz	a5,80004448 <namex+0x7e>
    if ((next = dirlookup(ip, name, 0)) == 0) {
    800044a2:	4601                	li	a2,0
    800044a4:	85d6                	mv	a1,s5
    800044a6:	8552                	mv	a0,s4
    800044a8:	e87ff0ef          	jal	8000432e <dirlookup>
    800044ac:	89aa                	mv	s3,a0
    800044ae:	d14d                	beqz	a0,80004450 <namex+0x86>
    iunlockput(ip);
    800044b0:	8552                	mv	a0,s4
    800044b2:	ad1ff0ef          	jal	80003f82 <iunlockput>
    ip = next;
    800044b6:	8a4e                	mv	s4,s3
  while (*path == '/')
    800044b8:	0004c783          	lbu	a5,0(s1)
    800044bc:	01279763          	bne	a5,s2,800044ca <namex+0x100>
    path++;
    800044c0:	0485                	addi	s1,s1,1
  while (*path == '/')
    800044c2:	0004c783          	lbu	a5,0(s1)
    800044c6:	ff278de3          	beq	a5,s2,800044c0 <namex+0xf6>
  if (*path == 0)
    800044ca:	cb8d                	beqz	a5,800044fc <namex+0x132>
  while (*path != '/' && *path != 0)
    800044cc:	0004c783          	lbu	a5,0(s1)
    800044d0:	89a6                	mv	s3,s1
  len = path - s;
    800044d2:	4c81                	li	s9,0
    800044d4:	4601                	li	a2,0
  while (*path != '/' && *path != 0)
    800044d6:	01278963          	beq	a5,s2,800044e8 <namex+0x11e>
    800044da:	d3c1                	beqz	a5,8000445a <namex+0x90>
    path++;
    800044dc:	0985                	addi	s3,s3,1
  while (*path != '/' && *path != 0)
    800044de:	0009c783          	lbu	a5,0(s3)
    800044e2:	ff279ce3          	bne	a5,s2,800044da <namex+0x110>
    800044e6:	bf95                	j	8000445a <namex+0x90>
    memmove(name, s, len);
    800044e8:	2601                	sext.w	a2,a2
    800044ea:	85a6                	mv	a1,s1
    800044ec:	8556                	mv	a0,s5
    800044ee:	805fc0ef          	jal	80000cf2 <memmove>
    name[len] = 0;
    800044f2:	9cd6                	add	s9,s9,s5
    800044f4:	000c8023          	sb	zero,0(s9) # 2000 <_entry-0x7fffe000>
    800044f8:	84ce                	mv	s1,s3
    800044fa:	bfa5                	j	80004472 <namex+0xa8>
  if (nameiparent) {
    800044fc:	f20b03e3          	beqz	s6,80004422 <namex+0x58>
    iput(ip);
    80004500:	8552                	mv	a0,s4
    80004502:	9b1ff0ef          	jal	80003eb2 <iput>
    return 0;
    80004506:	4a01                	li	s4,0
    80004508:	bf29                	j	80004422 <namex+0x58>

000000008000450a <dirlink>:
{
    8000450a:	7139                	addi	sp,sp,-64
    8000450c:	fc06                	sd	ra,56(sp)
    8000450e:	f822                	sd	s0,48(sp)
    80004510:	f04a                	sd	s2,32(sp)
    80004512:	ec4e                	sd	s3,24(sp)
    80004514:	e852                	sd	s4,16(sp)
    80004516:	0080                	addi	s0,sp,64
    80004518:	892a                	mv	s2,a0
    8000451a:	8a2e                	mv	s4,a1
    8000451c:	89b2                	mv	s3,a2
  if ((ip = dirlookup(dp, name, 0)) != 0) {
    8000451e:	4601                	li	a2,0
    80004520:	e0fff0ef          	jal	8000432e <dirlookup>
    80004524:	e535                	bnez	a0,80004590 <dirlink+0x86>
    80004526:	f426                	sd	s1,40(sp)
  for (off = 0; off < dp->size; off += sizeof(de)) {
    80004528:	04c92483          	lw	s1,76(s2)
    8000452c:	c48d                	beqz	s1,80004556 <dirlink+0x4c>
    8000452e:	4481                	li	s1,0
    if (readi(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    80004530:	4741                	li	a4,16
    80004532:	86a6                	mv	a3,s1
    80004534:	fc040613          	addi	a2,s0,-64
    80004538:	4581                	li	a1,0
    8000453a:	854a                	mv	a0,s2
    8000453c:	bcdff0ef          	jal	80004108 <readi>
    80004540:	47c1                	li	a5,16
    80004542:	04f51b63          	bne	a0,a5,80004598 <dirlink+0x8e>
    if (de.inum == 0)
    80004546:	fc045783          	lhu	a5,-64(s0)
    8000454a:	c791                	beqz	a5,80004556 <dirlink+0x4c>
  for (off = 0; off < dp->size; off += sizeof(de)) {
    8000454c:	24c1                	addiw	s1,s1,16
    8000454e:	04c92783          	lw	a5,76(s2)
    80004552:	fcf4efe3          	bltu	s1,a5,80004530 <dirlink+0x26>
  strncpy(de.name, name, DIRSIZ);
    80004556:	4639                	li	a2,14
    80004558:	85d2                	mv	a1,s4
    8000455a:	fc240513          	addi	a0,s0,-62
    8000455e:	83bfc0ef          	jal	80000d98 <strncpy>
  de.inum = inum;
    80004562:	fd341023          	sh	s3,-64(s0)
  if (writei(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    80004566:	4741                	li	a4,16
    80004568:	86a6                	mv	a3,s1
    8000456a:	fc040613          	addi	a2,s0,-64
    8000456e:	4581                	li	a1,0
    80004570:	854a                	mv	a0,s2
    80004572:	c93ff0ef          	jal	80004204 <writei>
    80004576:	1541                	addi	a0,a0,-16
    80004578:	00a03533          	snez	a0,a0
    8000457c:	40a00533          	neg	a0,a0
    80004580:	74a2                	ld	s1,40(sp)
}
    80004582:	70e2                	ld	ra,56(sp)
    80004584:	7442                	ld	s0,48(sp)
    80004586:	7902                	ld	s2,32(sp)
    80004588:	69e2                	ld	s3,24(sp)
    8000458a:	6a42                	ld	s4,16(sp)
    8000458c:	6121                	addi	sp,sp,64
    8000458e:	8082                	ret
    iput(ip);
    80004590:	923ff0ef          	jal	80003eb2 <iput>
    return -1;
    80004594:	557d                	li	a0,-1
    80004596:	b7f5                	j	80004582 <dirlink+0x78>
      panic("dirlink read");
    80004598:	00004517          	auipc	a0,0x4
    8000459c:	0c050513          	addi	a0,a0,192 # 80008658 <etext+0x658>
    800045a0:	a50fc0ef          	jal	800007f0 <panic>

00000000800045a4 <namei>:

struct inode *
namei(char *path)
{
    800045a4:	1101                	addi	sp,sp,-32
    800045a6:	ec06                	sd	ra,24(sp)
    800045a8:	e822                	sd	s0,16(sp)
    800045aa:	1000                	addi	s0,sp,32
  char name[DIRSIZ];
  return namex(path, 0, name);
    800045ac:	fe040613          	addi	a2,s0,-32
    800045b0:	4581                	li	a1,0
    800045b2:	e19ff0ef          	jal	800043ca <namex>
}
    800045b6:	60e2                	ld	ra,24(sp)
    800045b8:	6442                	ld	s0,16(sp)
    800045ba:	6105                	addi	sp,sp,32
    800045bc:	8082                	ret

00000000800045be <nameiparent>:

struct inode *
nameiparent(char *path, char *name)
{
    800045be:	1141                	addi	sp,sp,-16
    800045c0:	e406                	sd	ra,8(sp)
    800045c2:	e022                	sd	s0,0(sp)
    800045c4:	0800                	addi	s0,sp,16
    800045c6:	862e                	mv	a2,a1
  return namex(path, 1, name);
    800045c8:	4585                	li	a1,1
    800045ca:	e01ff0ef          	jal	800043ca <namex>
}
    800045ce:	60a2                	ld	ra,8(sp)
    800045d0:	6402                	ld	s0,0(sp)
    800045d2:	0141                	addi	sp,sp,16
    800045d4:	8082                	ret

00000000800045d6 <write_head>:
// Write in-memory log header to disk.
// This is the true point at which the
// current transaction commits.
static void
write_head(void)
{
    800045d6:	1101                	addi	sp,sp,-32
    800045d8:	ec06                	sd	ra,24(sp)
    800045da:	e822                	sd	s0,16(sp)
    800045dc:	e426                	sd	s1,8(sp)
    800045de:	e04a                	sd	s2,0(sp)
    800045e0:	1000                	addi	s0,sp,32
  struct buf *buf = bread(log.dev, log.start);
    800045e2:	00020917          	auipc	s2,0x20
    800045e6:	a9e90913          	addi	s2,s2,-1378 # 80024080 <log>
    800045ea:	01892583          	lw	a1,24(s2)
    800045ee:	02492503          	lw	a0,36(s2)
    800045f2:	872ff0ef          	jal	80003664 <bread>
    800045f6:	84aa                	mv	s1,a0
  struct logheader *hb = (struct logheader *)(buf->data);
  int i;
  hb->n = log.lh.n;
    800045f8:	02c92603          	lw	a2,44(s2)
    800045fc:	cd30                	sw	a2,88(a0)
  for (i = 0; i < log.lh.n; i++) {
    800045fe:	00c05f63          	blez	a2,8000461c <write_head+0x46>
    80004602:	00020717          	auipc	a4,0x20
    80004606:	aae70713          	addi	a4,a4,-1362 # 800240b0 <log+0x30>
    8000460a:	87aa                	mv	a5,a0
    8000460c:	060a                	slli	a2,a2,0x2
    8000460e:	962a                	add	a2,a2,a0
    hb->block[i] = log.lh.block[i];
    80004610:	4314                	lw	a3,0(a4)
    80004612:	cff4                	sw	a3,92(a5)
  for (i = 0; i < log.lh.n; i++) {
    80004614:	0711                	addi	a4,a4,4
    80004616:	0791                	addi	a5,a5,4
    80004618:	fec79ce3          	bne	a5,a2,80004610 <write_head+0x3a>
  }
  bwrite(buf);
    8000461c:	8526                	mv	a0,s1
    8000461e:	91cff0ef          	jal	8000373a <bwrite>
  brelse(buf);
    80004622:	8526                	mv	a0,s1
    80004624:	948ff0ef          	jal	8000376c <brelse>
}
    80004628:	60e2                	ld	ra,24(sp)
    8000462a:	6442                	ld	s0,16(sp)
    8000462c:	64a2                	ld	s1,8(sp)
    8000462e:	6902                	ld	s2,0(sp)
    80004630:	6105                	addi	sp,sp,32
    80004632:	8082                	ret

0000000080004634 <install_trans>:
  for (tail = 0; tail < log.lh.n; tail++) {
    80004634:	00020797          	auipc	a5,0x20
    80004638:	a787a783          	lw	a5,-1416(a5) # 800240ac <log+0x2c>
    8000463c:	0af05e63          	blez	a5,800046f8 <install_trans+0xc4>
{
    80004640:	715d                	addi	sp,sp,-80
    80004642:	e486                	sd	ra,72(sp)
    80004644:	e0a2                	sd	s0,64(sp)
    80004646:	fc26                	sd	s1,56(sp)
    80004648:	f84a                	sd	s2,48(sp)
    8000464a:	f44e                	sd	s3,40(sp)
    8000464c:	f052                	sd	s4,32(sp)
    8000464e:	ec56                	sd	s5,24(sp)
    80004650:	e85a                	sd	s6,16(sp)
    80004652:	e45e                	sd	s7,8(sp)
    80004654:	0880                	addi	s0,sp,80
    80004656:	8b2a                	mv	s6,a0
    80004658:	00020a97          	auipc	s5,0x20
    8000465c:	a58a8a93          	addi	s5,s5,-1448 # 800240b0 <log+0x30>
  for (tail = 0; tail < log.lh.n; tail++) {
    80004660:	4981                	li	s3,0
      printk("recovering tail %d dst %d\n", tail, log.lh.block[tail]);
    80004662:	00004b97          	auipc	s7,0x4
    80004666:	006b8b93          	addi	s7,s7,6 # 80008668 <etext+0x668>
    struct buf *lbuf = bread(log.dev, log.start + tail + 1); // read log block
    8000466a:	00020a17          	auipc	s4,0x20
    8000466e:	a16a0a13          	addi	s4,s4,-1514 # 80024080 <log>
    80004672:	a025                	j	8000469a <install_trans+0x66>
      printk("recovering tail %d dst %d\n", tail, log.lh.block[tail]);
    80004674:	000aa603          	lw	a2,0(s5)
    80004678:	85ce                	mv	a1,s3
    8000467a:	855e                	mv	a0,s7
    8000467c:	e8ffb0ef          	jal	8000050a <printk>
    80004680:	a839                	j	8000469e <install_trans+0x6a>
    brelse(lbuf);
    80004682:	854a                	mv	a0,s2
    80004684:	8e8ff0ef          	jal	8000376c <brelse>
    brelse(dbuf);
    80004688:	8526                	mv	a0,s1
    8000468a:	8e2ff0ef          	jal	8000376c <brelse>
  for (tail = 0; tail < log.lh.n; tail++) {
    8000468e:	2985                	addiw	s3,s3,1
    80004690:	0a91                	addi	s5,s5,4
    80004692:	02ca2783          	lw	a5,44(s4)
    80004696:	04f9d663          	bge	s3,a5,800046e2 <install_trans+0xae>
    if (recovering) {
    8000469a:	fc0b1de3          	bnez	s6,80004674 <install_trans+0x40>
    struct buf *lbuf = bread(log.dev, log.start + tail + 1); // read log block
    8000469e:	018a2583          	lw	a1,24(s4)
    800046a2:	013585bb          	addw	a1,a1,s3
    800046a6:	2585                	addiw	a1,a1,1
    800046a8:	024a2503          	lw	a0,36(s4)
    800046ac:	fb9fe0ef          	jal	80003664 <bread>
    800046b0:	892a                	mv	s2,a0
    struct buf *dbuf = bread(log.dev, log.lh.block[tail]);   // read dst
    800046b2:	000aa583          	lw	a1,0(s5)
    800046b6:	024a2503          	lw	a0,36(s4)
    800046ba:	fabfe0ef          	jal	80003664 <bread>
    800046be:	84aa                	mv	s1,a0
    memmove(dbuf->data, lbuf->data, BSIZE); // copy block to dst
    800046c0:	40000613          	li	a2,1024
    800046c4:	05890593          	addi	a1,s2,88
    800046c8:	05850513          	addi	a0,a0,88
    800046cc:	e26fc0ef          	jal	80000cf2 <memmove>
    bwrite(dbuf);                           // write dst to disk
    800046d0:	8526                	mv	a0,s1
    800046d2:	868ff0ef          	jal	8000373a <bwrite>
    if (recovering == 0)
    800046d6:	fa0b16e3          	bnez	s6,80004682 <install_trans+0x4e>
      bunpin(dbuf);
    800046da:	8526                	mv	a0,s1
    800046dc:	94cff0ef          	jal	80003828 <bunpin>
    800046e0:	b74d                	j	80004682 <install_trans+0x4e>
}
    800046e2:	60a6                	ld	ra,72(sp)
    800046e4:	6406                	ld	s0,64(sp)
    800046e6:	74e2                	ld	s1,56(sp)
    800046e8:	7942                	ld	s2,48(sp)
    800046ea:	79a2                	ld	s3,40(sp)
    800046ec:	7a02                	ld	s4,32(sp)
    800046ee:	6ae2                	ld	s5,24(sp)
    800046f0:	6b42                	ld	s6,16(sp)
    800046f2:	6ba2                	ld	s7,8(sp)
    800046f4:	6161                	addi	sp,sp,80
    800046f6:	8082                	ret
    800046f8:	8082                	ret

00000000800046fa <initlog>:
{
    800046fa:	7179                	addi	sp,sp,-48
    800046fc:	f406                	sd	ra,40(sp)
    800046fe:	f022                	sd	s0,32(sp)
    80004700:	ec26                	sd	s1,24(sp)
    80004702:	e84a                	sd	s2,16(sp)
    80004704:	e44e                	sd	s3,8(sp)
    80004706:	1800                	addi	s0,sp,48
    80004708:	892a                	mv	s2,a0
    8000470a:	89ae                	mv	s3,a1
  initlock(&log.lock, "log");
    8000470c:	00020497          	auipc	s1,0x20
    80004710:	97448493          	addi	s1,s1,-1676 # 80024080 <log>
    80004714:	00004597          	auipc	a1,0x4
    80004718:	f7458593          	addi	a1,a1,-140 # 80008688 <etext+0x688>
    8000471c:	8526                	mv	a0,s1
    8000471e:	c3efc0ef          	jal	80000b5c <initlock>
  log.start = sb->logstart;
    80004722:	0149a583          	lw	a1,20(s3)
    80004726:	cc8c                	sw	a1,24(s1)
  log.dev = dev;
    80004728:	0324a223          	sw	s2,36(s1)
  struct buf *buf = bread(log.dev, log.start);
    8000472c:	854a                	mv	a0,s2
    8000472e:	f37fe0ef          	jal	80003664 <bread>
  log.lh.n = lh->n;
    80004732:	4d30                	lw	a2,88(a0)
    80004734:	d4d0                	sw	a2,44(s1)
  for (i = 0; i < log.lh.n; i++) {
    80004736:	00c05f63          	blez	a2,80004754 <initlog+0x5a>
    8000473a:	87aa                	mv	a5,a0
    8000473c:	00020717          	auipc	a4,0x20
    80004740:	97470713          	addi	a4,a4,-1676 # 800240b0 <log+0x30>
    80004744:	060a                	slli	a2,a2,0x2
    80004746:	962a                	add	a2,a2,a0
    log.lh.block[i] = lh->block[i];
    80004748:	4ff4                	lw	a3,92(a5)
    8000474a:	c314                	sw	a3,0(a4)
  for (i = 0; i < log.lh.n; i++) {
    8000474c:	0791                	addi	a5,a5,4
    8000474e:	0711                	addi	a4,a4,4
    80004750:	fec79ce3          	bne	a5,a2,80004748 <initlog+0x4e>
  brelse(buf);
    80004754:	818ff0ef          	jal	8000376c <brelse>

static void
recover_from_log(void)
{
  read_head();
  install_trans(1); // if committed, copy from log to disk
    80004758:	4505                	li	a0,1
    8000475a:	edbff0ef          	jal	80004634 <install_trans>
  log.lh.n = 0;
    8000475e:	00020797          	auipc	a5,0x20
    80004762:	9407a723          	sw	zero,-1714(a5) # 800240ac <log+0x2c>
  write_head(); // clear the log
    80004766:	e71ff0ef          	jal	800045d6 <write_head>
}
    8000476a:	70a2                	ld	ra,40(sp)
    8000476c:	7402                	ld	s0,32(sp)
    8000476e:	64e2                	ld	s1,24(sp)
    80004770:	6942                	ld	s2,16(sp)
    80004772:	69a2                	ld	s3,8(sp)
    80004774:	6145                	addi	sp,sp,48
    80004776:	8082                	ret

0000000080004778 <begin_op>:
}

// called at the start of each FS system call.
void
begin_op(void)
{
    80004778:	1101                	addi	sp,sp,-32
    8000477a:	ec06                	sd	ra,24(sp)
    8000477c:	e822                	sd	s0,16(sp)
    8000477e:	e426                	sd	s1,8(sp)
    80004780:	e04a                	sd	s2,0(sp)
    80004782:	1000                	addi	s0,sp,32
  acquire(&log.lock);
    80004784:	00020517          	auipc	a0,0x20
    80004788:	8fc50513          	addi	a0,a0,-1796 # 80024080 <log>
    8000478c:	c46fc0ef          	jal	80000bd2 <acquire>
  while (1) {
    if (log.committing) {
    80004790:	00020497          	auipc	s1,0x20
    80004794:	8f048493          	addi	s1,s1,-1808 # 80024080 <log>
      sleep_prepare(&log);
      release(&log.lock);
      sleep();
      acquire(&log.lock);
    } else if (log.lh.n + (log.outstanding + 1) * MAXOPBLOCKS > LOGBLOCKS) {
    80004798:	4979                	li	s2,30
    8000479a:	a821                	j	800047b2 <begin_op+0x3a>
      sleep_prepare(&log);
    8000479c:	8526                	mv	a0,s1
    8000479e:	c0bfd0ef          	jal	800023a8 <sleep_prepare>
      release(&log.lock);
    800047a2:	8526                	mv	a0,s1
    800047a4:	cbafc0ef          	jal	80000c5e <release>
      sleep();
    800047a8:	c3dfd0ef          	jal	800023e4 <sleep>
      acquire(&log.lock);
    800047ac:	8526                	mv	a0,s1
    800047ae:	c24fc0ef          	jal	80000bd2 <acquire>
    if (log.committing) {
    800047b2:	509c                	lw	a5,32(s1)
    800047b4:	f7e5                	bnez	a5,8000479c <begin_op+0x24>
    } else if (log.lh.n + (log.outstanding + 1) * MAXOPBLOCKS > LOGBLOCKS) {
    800047b6:	4cd8                	lw	a4,28(s1)
    800047b8:	2705                	addiw	a4,a4,1
    800047ba:	0027179b          	slliw	a5,a4,0x2
    800047be:	9fb9                	addw	a5,a5,a4
    800047c0:	0017979b          	slliw	a5,a5,0x1
    800047c4:	54d4                	lw	a3,44(s1)
    800047c6:	9fb5                	addw	a5,a5,a3
    800047c8:	00f95e63          	bge	s2,a5,800047e4 <begin_op+0x6c>
      // this op might exhaust log space; wait for commit.
      sleep_prepare(&log);
    800047cc:	8526                	mv	a0,s1
    800047ce:	bdbfd0ef          	jal	800023a8 <sleep_prepare>
      release(&log.lock);
    800047d2:	8526                	mv	a0,s1
    800047d4:	c8afc0ef          	jal	80000c5e <release>
      sleep();
    800047d8:	c0dfd0ef          	jal	800023e4 <sleep>
      acquire(&log.lock);
    800047dc:	8526                	mv	a0,s1
    800047de:	bf4fc0ef          	jal	80000bd2 <acquire>
    800047e2:	bfc1                	j	800047b2 <begin_op+0x3a>
    } else {
      log.outstanding += 1;
    800047e4:	00020517          	auipc	a0,0x20
    800047e8:	89c50513          	addi	a0,a0,-1892 # 80024080 <log>
    800047ec:	cd58                	sw	a4,28(a0)
      release(&log.lock);
    800047ee:	c70fc0ef          	jal	80000c5e <release>
      break;
    }
  }
}
    800047f2:	60e2                	ld	ra,24(sp)
    800047f4:	6442                	ld	s0,16(sp)
    800047f6:	64a2                	ld	s1,8(sp)
    800047f8:	6902                	ld	s2,0(sp)
    800047fa:	6105                	addi	sp,sp,32
    800047fc:	8082                	ret

00000000800047fe <end_op>:

// called at the end of each FS system call.
// commits if this was the last outstanding operation.
void
end_op(void)
{
    800047fe:	7139                	addi	sp,sp,-64
    80004800:	fc06                	sd	ra,56(sp)
    80004802:	f822                	sd	s0,48(sp)
    80004804:	f426                	sd	s1,40(sp)
    80004806:	f04a                	sd	s2,32(sp)
    80004808:	0080                	addi	s0,sp,64
  int do_commit = 0;

  acquire(&log.lock);
    8000480a:	00020497          	auipc	s1,0x20
    8000480e:	87648493          	addi	s1,s1,-1930 # 80024080 <log>
    80004812:	8526                	mv	a0,s1
    80004814:	bbefc0ef          	jal	80000bd2 <acquire>
  log.outstanding -= 1;
    80004818:	4cdc                	lw	a5,28(s1)
    8000481a:	37fd                	addiw	a5,a5,-1
    8000481c:	0007891b          	sext.w	s2,a5
    80004820:	ccdc                	sw	a5,28(s1)
  if (log.committing)
    80004822:	509c                	lw	a5,32(s1)
    80004824:	e3b1                	bnez	a5,80004868 <end_op+0x6a>
    panic("log.committing");
  if (log.outstanding == 0) {
    80004826:	04091a63          	bnez	s2,8000487a <end_op+0x7c>
    do_commit = 1;
    log.committing = 1;
    8000482a:	00020497          	auipc	s1,0x20
    8000482e:	85648493          	addi	s1,s1,-1962 # 80024080 <log>
    80004832:	4785                	li	a5,1
    80004834:	d09c                	sw	a5,32(s1)
    // begin_op() may be waiting for log space,
    // and decrementing log.outstanding has decreased
    // the amount of reserved space.
    wakeup(&log);
  }
  release(&log.lock);
    80004836:	8526                	mv	a0,s1
    80004838:	c26fc0ef          	jal	80000c5e <release>
}

static void
commit()
{
  if (log.lh.n > 0) {
    8000483c:	54dc                	lw	a5,44(s1)
    8000483e:	04f04e63          	bgtz	a5,8000489a <end_op+0x9c>
    acquire(&log.lock);
    80004842:	00020497          	auipc	s1,0x20
    80004846:	83e48493          	addi	s1,s1,-1986 # 80024080 <log>
    8000484a:	8526                	mv	a0,s1
    8000484c:	b86fc0ef          	jal	80000bd2 <acquire>
    log.committing = 0;
    80004850:	0204a023          	sw	zero,32(s1)
    log.ncommit += 1;
    80004854:	549c                	lw	a5,40(s1)
    80004856:	2785                	addiw	a5,a5,1
    80004858:	d49c                	sw	a5,40(s1)
    wakeup(&log);
    8000485a:	8526                	mv	a0,s1
    8000485c:	bb9fd0ef          	jal	80002414 <wakeup>
    release(&log.lock);
    80004860:	8526                	mv	a0,s1
    80004862:	bfcfc0ef          	jal	80000c5e <release>
}
    80004866:	a025                	j	8000488e <end_op+0x90>
    80004868:	ec4e                	sd	s3,24(sp)
    8000486a:	e852                	sd	s4,16(sp)
    8000486c:	e456                	sd	s5,8(sp)
    panic("log.committing");
    8000486e:	00004517          	auipc	a0,0x4
    80004872:	e2250513          	addi	a0,a0,-478 # 80008690 <etext+0x690>
    80004876:	f7bfb0ef          	jal	800007f0 <panic>
    wakeup(&log);
    8000487a:	00020497          	auipc	s1,0x20
    8000487e:	80648493          	addi	s1,s1,-2042 # 80024080 <log>
    80004882:	8526                	mv	a0,s1
    80004884:	b91fd0ef          	jal	80002414 <wakeup>
  release(&log.lock);
    80004888:	8526                	mv	a0,s1
    8000488a:	bd4fc0ef          	jal	80000c5e <release>
}
    8000488e:	70e2                	ld	ra,56(sp)
    80004890:	7442                	ld	s0,48(sp)
    80004892:	74a2                	ld	s1,40(sp)
    80004894:	7902                	ld	s2,32(sp)
    80004896:	6121                	addi	sp,sp,64
    80004898:	8082                	ret
    8000489a:	ec4e                	sd	s3,24(sp)
    8000489c:	e852                	sd	s4,16(sp)
    8000489e:	e456                	sd	s5,8(sp)
  for (tail = 0; tail < log.lh.n; tail++) {
    800048a0:	00020a97          	auipc	s5,0x20
    800048a4:	810a8a93          	addi	s5,s5,-2032 # 800240b0 <log+0x30>
    struct buf *to = bread(log.dev, log.start + tail + 1); // log block
    800048a8:	0001fa17          	auipc	s4,0x1f
    800048ac:	7d8a0a13          	addi	s4,s4,2008 # 80024080 <log>
    800048b0:	018a2583          	lw	a1,24(s4)
    800048b4:	012585bb          	addw	a1,a1,s2
    800048b8:	2585                	addiw	a1,a1,1
    800048ba:	024a2503          	lw	a0,36(s4)
    800048be:	da7fe0ef          	jal	80003664 <bread>
    800048c2:	84aa                	mv	s1,a0
    struct buf *from = bread(log.dev, log.lh.block[tail]); // cache block
    800048c4:	000aa583          	lw	a1,0(s5)
    800048c8:	024a2503          	lw	a0,36(s4)
    800048cc:	d99fe0ef          	jal	80003664 <bread>
    800048d0:	89aa                	mv	s3,a0
    memmove(to->data, from->data, BSIZE);
    800048d2:	40000613          	li	a2,1024
    800048d6:	05850593          	addi	a1,a0,88
    800048da:	05848513          	addi	a0,s1,88
    800048de:	c14fc0ef          	jal	80000cf2 <memmove>
    bwrite(to); // write the log
    800048e2:	8526                	mv	a0,s1
    800048e4:	e57fe0ef          	jal	8000373a <bwrite>
    brelse(from);
    800048e8:	854e                	mv	a0,s3
    800048ea:	e83fe0ef          	jal	8000376c <brelse>
    brelse(to);
    800048ee:	8526                	mv	a0,s1
    800048f0:	e7dfe0ef          	jal	8000376c <brelse>
  for (tail = 0; tail < log.lh.n; tail++) {
    800048f4:	2905                	addiw	s2,s2,1
    800048f6:	0a91                	addi	s5,s5,4
    800048f8:	02ca2783          	lw	a5,44(s4)
    800048fc:	faf94ae3          	blt	s2,a5,800048b0 <end_op+0xb2>
    write_log();      // Write modified blocks from cache to log
    write_head();     // Write header to disk -- the real commit
    80004900:	cd7ff0ef          	jal	800045d6 <write_head>
    install_trans(0); // Now install writes to home locations
    80004904:	4501                	li	a0,0
    80004906:	d2fff0ef          	jal	80004634 <install_trans>
    log.lh.n = 0;
    8000490a:	0001f797          	auipc	a5,0x1f
    8000490e:	7a07a123          	sw	zero,1954(a5) # 800240ac <log+0x2c>
    write_head(); // Erase the transaction from the log
    80004912:	cc5ff0ef          	jal	800045d6 <write_head>
    80004916:	69e2                	ld	s3,24(sp)
    80004918:	6a42                	ld	s4,16(sp)
    8000491a:	6aa2                	ld	s5,8(sp)
    8000491c:	b71d                	j	80004842 <end_op+0x44>

000000008000491e <log_write>:
//   modify bp->data[]
//   log_write(bp)
//   brelse(bp)
void
log_write(struct buf *b)
{
    8000491e:	1101                	addi	sp,sp,-32
    80004920:	ec06                	sd	ra,24(sp)
    80004922:	e822                	sd	s0,16(sp)
    80004924:	e426                	sd	s1,8(sp)
    80004926:	e04a                	sd	s2,0(sp)
    80004928:	1000                	addi	s0,sp,32
    8000492a:	84aa                	mv	s1,a0
  int i;

  acquire(&log.lock);
    8000492c:	0001f917          	auipc	s2,0x1f
    80004930:	75490913          	addi	s2,s2,1876 # 80024080 <log>
    80004934:	854a                	mv	a0,s2
    80004936:	a9cfc0ef          	jal	80000bd2 <acquire>
  if (log.lh.n >= LOGBLOCKS)
    8000493a:	02c92603          	lw	a2,44(s2)
    8000493e:	47f5                	li	a5,29
    80004940:	04c7cc63          	blt	a5,a2,80004998 <log_write+0x7a>
    panic("too big a transaction");
  if (log.outstanding < 1)
    80004944:	0001f797          	auipc	a5,0x1f
    80004948:	7587a783          	lw	a5,1880(a5) # 8002409c <log+0x1c>
    8000494c:	04f05c63          	blez	a5,800049a4 <log_write+0x86>
    panic("log_write outside of trans");

  for (i = 0; i < log.lh.n; i++) {
    80004950:	4781                	li	a5,0
    80004952:	04c05f63          	blez	a2,800049b0 <log_write+0x92>
    if (log.lh.block[i] == b->blockno) // log absorption
    80004956:	44cc                	lw	a1,12(s1)
    80004958:	0001f717          	auipc	a4,0x1f
    8000495c:	75870713          	addi	a4,a4,1880 # 800240b0 <log+0x30>
  for (i = 0; i < log.lh.n; i++) {
    80004960:	4781                	li	a5,0
    if (log.lh.block[i] == b->blockno) // log absorption
    80004962:	4314                	lw	a3,0(a4)
    80004964:	04b68663          	beq	a3,a1,800049b0 <log_write+0x92>
  for (i = 0; i < log.lh.n; i++) {
    80004968:	2785                	addiw	a5,a5,1
    8000496a:	0711                	addi	a4,a4,4
    8000496c:	fef61be3          	bne	a2,a5,80004962 <log_write+0x44>
      break;
  }
  log.lh.block[i] = b->blockno;
    80004970:	0621                	addi	a2,a2,8
    80004972:	060a                	slli	a2,a2,0x2
    80004974:	0001f797          	auipc	a5,0x1f
    80004978:	70c78793          	addi	a5,a5,1804 # 80024080 <log>
    8000497c:	97b2                	add	a5,a5,a2
    8000497e:	44d8                	lw	a4,12(s1)
    80004980:	cb98                	sw	a4,16(a5)
  if (i == log.lh.n) { // Add new block to log?
    bpin(b);
    80004982:	8526                	mv	a0,s1
    80004984:	e71fe0ef          	jal	800037f4 <bpin>
    log.lh.n++;
    80004988:	0001f717          	auipc	a4,0x1f
    8000498c:	6f870713          	addi	a4,a4,1784 # 80024080 <log>
    80004990:	575c                	lw	a5,44(a4)
    80004992:	2785                	addiw	a5,a5,1
    80004994:	d75c                	sw	a5,44(a4)
    80004996:	a80d                	j	800049c8 <log_write+0xaa>
    panic("too big a transaction");
    80004998:	00004517          	auipc	a0,0x4
    8000499c:	d0850513          	addi	a0,a0,-760 # 800086a0 <etext+0x6a0>
    800049a0:	e51fb0ef          	jal	800007f0 <panic>
    panic("log_write outside of trans");
    800049a4:	00004517          	auipc	a0,0x4
    800049a8:	d1450513          	addi	a0,a0,-748 # 800086b8 <etext+0x6b8>
    800049ac:	e45fb0ef          	jal	800007f0 <panic>
  log.lh.block[i] = b->blockno;
    800049b0:	00878693          	addi	a3,a5,8
    800049b4:	068a                	slli	a3,a3,0x2
    800049b6:	0001f717          	auipc	a4,0x1f
    800049ba:	6ca70713          	addi	a4,a4,1738 # 80024080 <log>
    800049be:	9736                	add	a4,a4,a3
    800049c0:	44d4                	lw	a3,12(s1)
    800049c2:	cb14                	sw	a3,16(a4)
  if (i == log.lh.n) { // Add new block to log?
    800049c4:	faf60fe3          	beq	a2,a5,80004982 <log_write+0x64>
  }
  release(&log.lock);
    800049c8:	0001f517          	auipc	a0,0x1f
    800049cc:	6b850513          	addi	a0,a0,1720 # 80024080 <log>
    800049d0:	a8efc0ef          	jal	80000c5e <release>
}
    800049d4:	60e2                	ld	ra,24(sp)
    800049d6:	6442                	ld	s0,16(sp)
    800049d8:	64a2                	ld	s1,8(sp)
    800049da:	6902                	ld	s2,0(sp)
    800049dc:	6105                	addi	sp,sp,32
    800049de:	8082                	ret

00000000800049e0 <sys_sync>:

uint64
sys_sync(void)
{
    800049e0:	1101                	addi	sp,sp,-32
    800049e2:	ec06                	sd	ra,24(sp)
    800049e4:	e822                	sd	s0,16(sp)
    800049e6:	e426                	sd	s1,8(sp)
    800049e8:	1000                	addi	s0,sp,32
  acquire(&log.lock);
    800049ea:	0001f497          	auipc	s1,0x1f
    800049ee:	69648493          	addi	s1,s1,1686 # 80024080 <log>
    800049f2:	8526                	mv	a0,s1
    800049f4:	9defc0ef          	jal	80000bd2 <acquire>
  if (log.committing || log.outstanding > 0) {
    800049f8:	509c                	lw	a5,32(s1)
    800049fa:	e799                	bnez	a5,80004a08 <sys_sync+0x28>
    800049fc:	0001f797          	auipc	a5,0x1f
    80004a00:	6a07a783          	lw	a5,1696(a5) # 8002409c <log+0x1c>
    80004a04:	02f05a63          	blez	a5,80004a38 <sys_sync+0x58>
    80004a08:	e04a                	sd	s2,0(sp)
    int n = log.ncommit + 1;
    80004a0a:	0001f917          	auipc	s2,0x1f
    80004a0e:	69e92903          	lw	s2,1694(s2) # 800240a8 <log+0x28>
    while (log.ncommit < n) {
      sleep_prepare(&log);
    80004a12:	0001f497          	auipc	s1,0x1f
    80004a16:	66e48493          	addi	s1,s1,1646 # 80024080 <log>
    80004a1a:	8526                	mv	a0,s1
    80004a1c:	98dfd0ef          	jal	800023a8 <sleep_prepare>
      release(&log.lock);
    80004a20:	8526                	mv	a0,s1
    80004a22:	a3cfc0ef          	jal	80000c5e <release>
      sleep();
    80004a26:	9bffd0ef          	jal	800023e4 <sleep>
      acquire(&log.lock);
    80004a2a:	8526                	mv	a0,s1
    80004a2c:	9a6fc0ef          	jal	80000bd2 <acquire>
    while (log.ncommit < n) {
    80004a30:	549c                	lw	a5,40(s1)
    80004a32:	fef954e3          	bge	s2,a5,80004a1a <sys_sync+0x3a>
    80004a36:	6902                	ld	s2,0(sp)
    }
  }
  release(&log.lock);
    80004a38:	0001f517          	auipc	a0,0x1f
    80004a3c:	64850513          	addi	a0,a0,1608 # 80024080 <log>
    80004a40:	a1efc0ef          	jal	80000c5e <release>
  return 0;
}
    80004a44:	4501                	li	a0,0
    80004a46:	60e2                	ld	ra,24(sp)
    80004a48:	6442                	ld	s0,16(sp)
    80004a4a:	64a2                	ld	s1,8(sp)
    80004a4c:	6105                	addi	sp,sp,32
    80004a4e:	8082                	ret

0000000080004a50 <initsleeplock>:
#include "proc.h"
#include "sleeplock.h"

void
initsleeplock(struct sleeplock *lk, char *name)
{
    80004a50:	1101                	addi	sp,sp,-32
    80004a52:	ec06                	sd	ra,24(sp)
    80004a54:	e822                	sd	s0,16(sp)
    80004a56:	e426                	sd	s1,8(sp)
    80004a58:	e04a                	sd	s2,0(sp)
    80004a5a:	1000                	addi	s0,sp,32
    80004a5c:	84aa                	mv	s1,a0
    80004a5e:	892e                	mv	s2,a1
  initlock(&lk->lk, "sleep lock");
    80004a60:	00004597          	auipc	a1,0x4
    80004a64:	c7858593          	addi	a1,a1,-904 # 800086d8 <etext+0x6d8>
    80004a68:	0521                	addi	a0,a0,8
    80004a6a:	8f2fc0ef          	jal	80000b5c <initlock>
  lk->name = name;
    80004a6e:	0324b023          	sd	s2,32(s1)
  lk->locked = 0;
    80004a72:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    80004a76:	0204a423          	sw	zero,40(s1)
}
    80004a7a:	60e2                	ld	ra,24(sp)
    80004a7c:	6442                	ld	s0,16(sp)
    80004a7e:	64a2                	ld	s1,8(sp)
    80004a80:	6902                	ld	s2,0(sp)
    80004a82:	6105                	addi	sp,sp,32
    80004a84:	8082                	ret

0000000080004a86 <acquiresleep>:

void
acquiresleep(struct sleeplock *lk)
{
    80004a86:	1101                	addi	sp,sp,-32
    80004a88:	ec06                	sd	ra,24(sp)
    80004a8a:	e822                	sd	s0,16(sp)
    80004a8c:	e426                	sd	s1,8(sp)
    80004a8e:	e04a                	sd	s2,0(sp)
    80004a90:	1000                	addi	s0,sp,32
    80004a92:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    80004a94:	00850913          	addi	s2,a0,8
    80004a98:	854a                	mv	a0,s2
    80004a9a:	938fc0ef          	jal	80000bd2 <acquire>
  while (lk->locked) {
    80004a9e:	409c                	lw	a5,0(s1)
    80004aa0:	cf91                	beqz	a5,80004abc <acquiresleep+0x36>
    sleep_prepare(lk);
    80004aa2:	8526                	mv	a0,s1
    80004aa4:	905fd0ef          	jal	800023a8 <sleep_prepare>
    release(&lk->lk);
    80004aa8:	854a                	mv	a0,s2
    80004aaa:	9b4fc0ef          	jal	80000c5e <release>
    sleep();
    80004aae:	937fd0ef          	jal	800023e4 <sleep>
    acquire(&lk->lk);
    80004ab2:	854a                	mv	a0,s2
    80004ab4:	91efc0ef          	jal	80000bd2 <acquire>
  while (lk->locked) {
    80004ab8:	409c                	lw	a5,0(s1)
    80004aba:	f7e5                	bnez	a5,80004aa2 <acquiresleep+0x1c>
  }
  lk->locked = 1;
    80004abc:	4785                	li	a5,1
    80004abe:	c09c                	sw	a5,0(s1)
  lk->pid = myproc()->pid;
    80004ac0:	a4cfd0ef          	jal	80001d0c <myproc>
    80004ac4:	591c                	lw	a5,48(a0)
    80004ac6:	d49c                	sw	a5,40(s1)
  release(&lk->lk);
    80004ac8:	854a                	mv	a0,s2
    80004aca:	994fc0ef          	jal	80000c5e <release>
}
    80004ace:	60e2                	ld	ra,24(sp)
    80004ad0:	6442                	ld	s0,16(sp)
    80004ad2:	64a2                	ld	s1,8(sp)
    80004ad4:	6902                	ld	s2,0(sp)
    80004ad6:	6105                	addi	sp,sp,32
    80004ad8:	8082                	ret

0000000080004ada <releasesleep>:

void
releasesleep(struct sleeplock *lk)
{
    80004ada:	1101                	addi	sp,sp,-32
    80004adc:	ec06                	sd	ra,24(sp)
    80004ade:	e822                	sd	s0,16(sp)
    80004ae0:	e426                	sd	s1,8(sp)
    80004ae2:	e04a                	sd	s2,0(sp)
    80004ae4:	1000                	addi	s0,sp,32
    80004ae6:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    80004ae8:	00850913          	addi	s2,a0,8
    80004aec:	854a                	mv	a0,s2
    80004aee:	8e4fc0ef          	jal	80000bd2 <acquire>
  lk->locked = 0;
    80004af2:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    80004af6:	0204a423          	sw	zero,40(s1)
  wakeup(lk);
    80004afa:	8526                	mv	a0,s1
    80004afc:	919fd0ef          	jal	80002414 <wakeup>
  release(&lk->lk);
    80004b00:	854a                	mv	a0,s2
    80004b02:	95cfc0ef          	jal	80000c5e <release>
}
    80004b06:	60e2                	ld	ra,24(sp)
    80004b08:	6442                	ld	s0,16(sp)
    80004b0a:	64a2                	ld	s1,8(sp)
    80004b0c:	6902                	ld	s2,0(sp)
    80004b0e:	6105                	addi	sp,sp,32
    80004b10:	8082                	ret

0000000080004b12 <holdingsleep>:

int
holdingsleep(struct sleeplock *lk)
{
    80004b12:	7179                	addi	sp,sp,-48
    80004b14:	f406                	sd	ra,40(sp)
    80004b16:	f022                	sd	s0,32(sp)
    80004b18:	ec26                	sd	s1,24(sp)
    80004b1a:	e84a                	sd	s2,16(sp)
    80004b1c:	1800                	addi	s0,sp,48
    80004b1e:	84aa                	mv	s1,a0
  int r;

  acquire(&lk->lk);
    80004b20:	00850913          	addi	s2,a0,8
    80004b24:	854a                	mv	a0,s2
    80004b26:	8acfc0ef          	jal	80000bd2 <acquire>
  r = lk->locked && (lk->pid == myproc()->pid);
    80004b2a:	409c                	lw	a5,0(s1)
    80004b2c:	ef81                	bnez	a5,80004b44 <holdingsleep+0x32>
    80004b2e:	4481                	li	s1,0
  release(&lk->lk);
    80004b30:	854a                	mv	a0,s2
    80004b32:	92cfc0ef          	jal	80000c5e <release>
  return r;
}
    80004b36:	8526                	mv	a0,s1
    80004b38:	70a2                	ld	ra,40(sp)
    80004b3a:	7402                	ld	s0,32(sp)
    80004b3c:	64e2                	ld	s1,24(sp)
    80004b3e:	6942                	ld	s2,16(sp)
    80004b40:	6145                	addi	sp,sp,48
    80004b42:	8082                	ret
    80004b44:	e44e                	sd	s3,8(sp)
  r = lk->locked && (lk->pid == myproc()->pid);
    80004b46:	0284a983          	lw	s3,40(s1)
    80004b4a:	9c2fd0ef          	jal	80001d0c <myproc>
    80004b4e:	5904                	lw	s1,48(a0)
    80004b50:	413484b3          	sub	s1,s1,s3
    80004b54:	0014b493          	seqz	s1,s1
    80004b58:	69a2                	ld	s3,8(sp)
    80004b5a:	bfd9                	j	80004b30 <holdingsleep+0x1e>

0000000080004b5c <fileinit>:
  struct file file[NFILE];
} ftable;

void
fileinit(void)
{
    80004b5c:	1141                	addi	sp,sp,-16
    80004b5e:	e406                	sd	ra,8(sp)
    80004b60:	e022                	sd	s0,0(sp)
    80004b62:	0800                	addi	s0,sp,16
  initlock(&ftable.lock, "ftable");
    80004b64:	00004597          	auipc	a1,0x4
    80004b68:	b8458593          	addi	a1,a1,-1148 # 800086e8 <etext+0x6e8>
    80004b6c:	0001f517          	auipc	a0,0x1f
    80004b70:	65c50513          	addi	a0,a0,1628 # 800241c8 <ftable>
    80004b74:	fe9fb0ef          	jal	80000b5c <initlock>
}
    80004b78:	60a2                	ld	ra,8(sp)
    80004b7a:	6402                	ld	s0,0(sp)
    80004b7c:	0141                	addi	sp,sp,16
    80004b7e:	8082                	ret

0000000080004b80 <filealloc>:

// Allocate a file structure.
struct file *
filealloc(void)
{
    80004b80:	1101                	addi	sp,sp,-32
    80004b82:	ec06                	sd	ra,24(sp)
    80004b84:	e822                	sd	s0,16(sp)
    80004b86:	e426                	sd	s1,8(sp)
    80004b88:	1000                	addi	s0,sp,32
  struct file *f;

  acquire(&ftable.lock);
    80004b8a:	0001f517          	auipc	a0,0x1f
    80004b8e:	63e50513          	addi	a0,a0,1598 # 800241c8 <ftable>
    80004b92:	840fc0ef          	jal	80000bd2 <acquire>
  for (f = ftable.file; f < ftable.file + NFILE; f++) {
    80004b96:	0001f497          	auipc	s1,0x1f
    80004b9a:	64a48493          	addi	s1,s1,1610 # 800241e0 <ftable+0x18>
    80004b9e:	00020717          	auipc	a4,0x20
    80004ba2:	5e270713          	addi	a4,a4,1506 # 80025180 <disk>
    if (f->ref == 0) {
    80004ba6:	40dc                	lw	a5,4(s1)
    80004ba8:	cf89                	beqz	a5,80004bc2 <filealloc+0x42>
  for (f = ftable.file; f < ftable.file + NFILE; f++) {
    80004baa:	02848493          	addi	s1,s1,40
    80004bae:	fee49ce3          	bne	s1,a4,80004ba6 <filealloc+0x26>
      f->ref = 1;
      release(&ftable.lock);
      return f;
    }
  }
  release(&ftable.lock);
    80004bb2:	0001f517          	auipc	a0,0x1f
    80004bb6:	61650513          	addi	a0,a0,1558 # 800241c8 <ftable>
    80004bba:	8a4fc0ef          	jal	80000c5e <release>
  return 0;
    80004bbe:	4481                	li	s1,0
    80004bc0:	a809                	j	80004bd2 <filealloc+0x52>
      f->ref = 1;
    80004bc2:	4785                	li	a5,1
    80004bc4:	c0dc                	sw	a5,4(s1)
      release(&ftable.lock);
    80004bc6:	0001f517          	auipc	a0,0x1f
    80004bca:	60250513          	addi	a0,a0,1538 # 800241c8 <ftable>
    80004bce:	890fc0ef          	jal	80000c5e <release>
}
    80004bd2:	8526                	mv	a0,s1
    80004bd4:	60e2                	ld	ra,24(sp)
    80004bd6:	6442                	ld	s0,16(sp)
    80004bd8:	64a2                	ld	s1,8(sp)
    80004bda:	6105                	addi	sp,sp,32
    80004bdc:	8082                	ret

0000000080004bde <filedup>:

// Increment ref count for file f.
struct file *
filedup(struct file *f)
{
    80004bde:	1101                	addi	sp,sp,-32
    80004be0:	ec06                	sd	ra,24(sp)
    80004be2:	e822                	sd	s0,16(sp)
    80004be4:	e426                	sd	s1,8(sp)
    80004be6:	1000                	addi	s0,sp,32
    80004be8:	84aa                	mv	s1,a0
  acquire(&ftable.lock);
    80004bea:	0001f517          	auipc	a0,0x1f
    80004bee:	5de50513          	addi	a0,a0,1502 # 800241c8 <ftable>
    80004bf2:	fe1fb0ef          	jal	80000bd2 <acquire>
  if (f->ref < 1)
    80004bf6:	40dc                	lw	a5,4(s1)
    80004bf8:	02f05063          	blez	a5,80004c18 <filedup+0x3a>
    panic("filedup");
  f->ref++;
    80004bfc:	2785                	addiw	a5,a5,1
    80004bfe:	c0dc                	sw	a5,4(s1)
  release(&ftable.lock);
    80004c00:	0001f517          	auipc	a0,0x1f
    80004c04:	5c850513          	addi	a0,a0,1480 # 800241c8 <ftable>
    80004c08:	856fc0ef          	jal	80000c5e <release>
  return f;
}
    80004c0c:	8526                	mv	a0,s1
    80004c0e:	60e2                	ld	ra,24(sp)
    80004c10:	6442                	ld	s0,16(sp)
    80004c12:	64a2                	ld	s1,8(sp)
    80004c14:	6105                	addi	sp,sp,32
    80004c16:	8082                	ret
    panic("filedup");
    80004c18:	00004517          	auipc	a0,0x4
    80004c1c:	ad850513          	addi	a0,a0,-1320 # 800086f0 <etext+0x6f0>
    80004c20:	bd1fb0ef          	jal	800007f0 <panic>

0000000080004c24 <fileclose>:

// Close file f.  (Decrement ref count, close when reaches 0.)
void
fileclose(struct file *f)
{
    80004c24:	7139                	addi	sp,sp,-64
    80004c26:	fc06                	sd	ra,56(sp)
    80004c28:	f822                	sd	s0,48(sp)
    80004c2a:	f426                	sd	s1,40(sp)
    80004c2c:	0080                	addi	s0,sp,64
    80004c2e:	84aa                	mv	s1,a0
  struct file ff;

  acquire(&ftable.lock);
    80004c30:	0001f517          	auipc	a0,0x1f
    80004c34:	59850513          	addi	a0,a0,1432 # 800241c8 <ftable>
    80004c38:	f9bfb0ef          	jal	80000bd2 <acquire>
  if (f->ref < 1)
    80004c3c:	40dc                	lw	a5,4(s1)
    80004c3e:	04f05a63          	blez	a5,80004c92 <fileclose+0x6e>
    panic("fileclose");
  if (--f->ref > 0) {
    80004c42:	37fd                	addiw	a5,a5,-1
    80004c44:	0007871b          	sext.w	a4,a5
    80004c48:	c0dc                	sw	a5,4(s1)
    80004c4a:	04e04e63          	bgtz	a4,80004ca6 <fileclose+0x82>
    80004c4e:	f04a                	sd	s2,32(sp)
    80004c50:	ec4e                	sd	s3,24(sp)
    80004c52:	e852                	sd	s4,16(sp)
    80004c54:	e456                	sd	s5,8(sp)
    release(&ftable.lock);
    return;
  }
  ff = *f;
    80004c56:	0004a903          	lw	s2,0(s1)
    80004c5a:	0094ca83          	lbu	s5,9(s1)
    80004c5e:	0104ba03          	ld	s4,16(s1)
    80004c62:	0184b983          	ld	s3,24(s1)
  f->ref = 0;
    80004c66:	0004a223          	sw	zero,4(s1)
  f->type = FD_NONE;
    80004c6a:	0004a023          	sw	zero,0(s1)
  release(&ftable.lock);
    80004c6e:	0001f517          	auipc	a0,0x1f
    80004c72:	55a50513          	addi	a0,a0,1370 # 800241c8 <ftable>
    80004c76:	fe9fb0ef          	jal	80000c5e <release>

  if (ff.type == FD_PIPE) {
    80004c7a:	4785                	li	a5,1
    80004c7c:	04f90063          	beq	s2,a5,80004cbc <fileclose+0x98>
    pipeclose(ff.pipe, ff.writable);
  } else if (ff.type == FD_INODE || ff.type == FD_DEVICE) {
    80004c80:	3979                	addiw	s2,s2,-2
    80004c82:	4785                	li	a5,1
    80004c84:	0527f563          	bgeu	a5,s2,80004cce <fileclose+0xaa>
    80004c88:	7902                	ld	s2,32(sp)
    80004c8a:	69e2                	ld	s3,24(sp)
    80004c8c:	6a42                	ld	s4,16(sp)
    80004c8e:	6aa2                	ld	s5,8(sp)
    80004c90:	a00d                	j	80004cb2 <fileclose+0x8e>
    80004c92:	f04a                	sd	s2,32(sp)
    80004c94:	ec4e                	sd	s3,24(sp)
    80004c96:	e852                	sd	s4,16(sp)
    80004c98:	e456                	sd	s5,8(sp)
    panic("fileclose");
    80004c9a:	00004517          	auipc	a0,0x4
    80004c9e:	a5e50513          	addi	a0,a0,-1442 # 800086f8 <etext+0x6f8>
    80004ca2:	b4ffb0ef          	jal	800007f0 <panic>
    release(&ftable.lock);
    80004ca6:	0001f517          	auipc	a0,0x1f
    80004caa:	52250513          	addi	a0,a0,1314 # 800241c8 <ftable>
    80004cae:	fb1fb0ef          	jal	80000c5e <release>
    begin_op();
    iput(ff.ip);
    end_op();
  }
}
    80004cb2:	70e2                	ld	ra,56(sp)
    80004cb4:	7442                	ld	s0,48(sp)
    80004cb6:	74a2                	ld	s1,40(sp)
    80004cb8:	6121                	addi	sp,sp,64
    80004cba:	8082                	ret
    pipeclose(ff.pipe, ff.writable);
    80004cbc:	85d6                	mv	a1,s5
    80004cbe:	8552                	mv	a0,s4
    80004cc0:	39c000ef          	jal	8000505c <pipeclose>
    80004cc4:	7902                	ld	s2,32(sp)
    80004cc6:	69e2                	ld	s3,24(sp)
    80004cc8:	6a42                	ld	s4,16(sp)
    80004cca:	6aa2                	ld	s5,8(sp)
    80004ccc:	b7dd                	j	80004cb2 <fileclose+0x8e>
    begin_op();
    80004cce:	aabff0ef          	jal	80004778 <begin_op>
    iput(ff.ip);
    80004cd2:	854e                	mv	a0,s3
    80004cd4:	9deff0ef          	jal	80003eb2 <iput>
    end_op();
    80004cd8:	b27ff0ef          	jal	800047fe <end_op>
    80004cdc:	7902                	ld	s2,32(sp)
    80004cde:	69e2                	ld	s3,24(sp)
    80004ce0:	6a42                	ld	s4,16(sp)
    80004ce2:	6aa2                	ld	s5,8(sp)
    80004ce4:	b7f9                	j	80004cb2 <fileclose+0x8e>

0000000080004ce6 <filestat>:

// Get metadata about file f.
// addr is a user virtual address, pointing to a struct stat.
int
filestat(struct file *f, uint64 addr)
{
    80004ce6:	715d                	addi	sp,sp,-80
    80004ce8:	e486                	sd	ra,72(sp)
    80004cea:	e0a2                	sd	s0,64(sp)
    80004cec:	fc26                	sd	s1,56(sp)
    80004cee:	f44e                	sd	s3,40(sp)
    80004cf0:	0880                	addi	s0,sp,80
    80004cf2:	84aa                	mv	s1,a0
    80004cf4:	89ae                	mv	s3,a1
  struct proc *p = myproc();
    80004cf6:	816fd0ef          	jal	80001d0c <myproc>
  struct stat st;

  if (f->type == FD_INODE || f->type == FD_DEVICE) {
    80004cfa:	409c                	lw	a5,0(s1)
    80004cfc:	37f9                	addiw	a5,a5,-2
    80004cfe:	4705                	li	a4,1
    80004d00:	04f76263          	bltu	a4,a5,80004d44 <filestat+0x5e>
    80004d04:	f84a                	sd	s2,48(sp)
    80004d06:	892a                	mv	s2,a0
    ilock(f->ip);
    80004d08:	6c88                	ld	a0,24(s1)
    80004d0a:	826ff0ef          	jal	80003d30 <ilock>
    stati(f->ip, &st);
    80004d0e:	fb840593          	addi	a1,s0,-72
    80004d12:	6c88                	ld	a0,24(s1)
    80004d14:	bcaff0ef          	jal	800040de <stati>
    iunlock(f->ip);
    80004d18:	6c88                	ld	a0,24(s1)
    80004d1a:	8c4ff0ef          	jal	80003dde <iunlock>
    if (copyout(p->pagetable, p->sz, addr, (char *)&st, sizeof(st)) < 0)
    80004d1e:	4761                	li	a4,24
    80004d20:	fb840693          	addi	a3,s0,-72
    80004d24:	864e                	mv	a2,s3
    80004d26:	04893583          	ld	a1,72(s2)
    80004d2a:	05093503          	ld	a0,80(s2)
    80004d2e:	b47fc0ef          	jal	80001874 <copyout>
    80004d32:	41f5551b          	sraiw	a0,a0,0x1f
    80004d36:	7942                	ld	s2,48(sp)
      return -1;
    return 0;
  }
  return -1;
}
    80004d38:	60a6                	ld	ra,72(sp)
    80004d3a:	6406                	ld	s0,64(sp)
    80004d3c:	74e2                	ld	s1,56(sp)
    80004d3e:	79a2                	ld	s3,40(sp)
    80004d40:	6161                	addi	sp,sp,80
    80004d42:	8082                	ret
  return -1;
    80004d44:	557d                	li	a0,-1
    80004d46:	bfcd                	j	80004d38 <filestat+0x52>

0000000080004d48 <fileread>:

// Read from file f.
// addr is a user virtual address.
int
fileread(struct file *f, uint64 addr, int n)
{
    80004d48:	7179                	addi	sp,sp,-48
    80004d4a:	f406                	sd	ra,40(sp)
    80004d4c:	f022                	sd	s0,32(sp)
    80004d4e:	e84a                	sd	s2,16(sp)
    80004d50:	1800                	addi	s0,sp,48
  int r = 0;

  if (f->readable == 0 || n < 0)
    80004d52:	00854783          	lbu	a5,8(a0)
    80004d56:	c3c5                	beqz	a5,80004df6 <fileread+0xae>
    80004d58:	ec26                	sd	s1,24(sp)
    80004d5a:	e44e                	sd	s3,8(sp)
    80004d5c:	84aa                	mv	s1,a0
    80004d5e:	89ae                	mv	s3,a1
    80004d60:	8932                	mv	s2,a2
    80004d62:	08064c63          	bltz	a2,80004dfa <fileread+0xb2>
    return -1;

  if (f->type == FD_PIPE) {
    80004d66:	411c                	lw	a5,0(a0)
    80004d68:	4705                	li	a4,1
    80004d6a:	04e78363          	beq	a5,a4,80004db0 <fileread+0x68>
    r = piperead(f->pipe, addr, n);
  } else if (f->type == FD_DEVICE) {
    80004d6e:	470d                	li	a4,3
    80004d70:	04e78763          	beq	a5,a4,80004dbe <fileread+0x76>
    if (f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
      return -1;
    r = devsw[f->major].read(1, addr, n);
  } else if (f->type == FD_INODE) {
    80004d74:	4709                	li	a4,2
    80004d76:	06e79a63          	bne	a5,a4,80004dea <fileread+0xa2>
    ilock(f->ip);
    80004d7a:	6d08                	ld	a0,24(a0)
    80004d7c:	fb5fe0ef          	jal	80003d30 <ilock>
    if ((r = readi(f->ip, 1, addr, f->off, n)) > 0)
    80004d80:	874a                	mv	a4,s2
    80004d82:	5094                	lw	a3,32(s1)
    80004d84:	864e                	mv	a2,s3
    80004d86:	4585                	li	a1,1
    80004d88:	6c88                	ld	a0,24(s1)
    80004d8a:	b7eff0ef          	jal	80004108 <readi>
    80004d8e:	892a                	mv	s2,a0
    80004d90:	00a05563          	blez	a0,80004d9a <fileread+0x52>
      f->off += r;
    80004d94:	509c                	lw	a5,32(s1)
    80004d96:	9fa9                	addw	a5,a5,a0
    80004d98:	d09c                	sw	a5,32(s1)
    iunlock(f->ip);
    80004d9a:	6c88                	ld	a0,24(s1)
    80004d9c:	842ff0ef          	jal	80003dde <iunlock>
    80004da0:	64e2                	ld	s1,24(sp)
    80004da2:	69a2                	ld	s3,8(sp)
  } else {
    panic("fileread");
  }

  return r;
}
    80004da4:	854a                	mv	a0,s2
    80004da6:	70a2                	ld	ra,40(sp)
    80004da8:	7402                	ld	s0,32(sp)
    80004daa:	6942                	ld	s2,16(sp)
    80004dac:	6145                	addi	sp,sp,48
    80004dae:	8082                	ret
    r = piperead(f->pipe, addr, n);
    80004db0:	6908                	ld	a0,16(a0)
    80004db2:	406000ef          	jal	800051b8 <piperead>
    80004db6:	892a                	mv	s2,a0
    80004db8:	64e2                	ld	s1,24(sp)
    80004dba:	69a2                	ld	s3,8(sp)
    80004dbc:	b7e5                	j	80004da4 <fileread+0x5c>
    if (f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
    80004dbe:	02451783          	lh	a5,36(a0)
    80004dc2:	03079693          	slli	a3,a5,0x30
    80004dc6:	92c1                	srli	a3,a3,0x30
    80004dc8:	4725                	li	a4,9
    80004dca:	02d76c63          	bltu	a4,a3,80004e02 <fileread+0xba>
    80004dce:	0792                	slli	a5,a5,0x4
    80004dd0:	0001f717          	auipc	a4,0x1f
    80004dd4:	35870713          	addi	a4,a4,856 # 80024128 <devsw>
    80004dd8:	97ba                	add	a5,a5,a4
    80004dda:	639c                	ld	a5,0(a5)
    80004ddc:	c79d                	beqz	a5,80004e0a <fileread+0xc2>
    r = devsw[f->major].read(1, addr, n);
    80004dde:	4505                	li	a0,1
    80004de0:	9782                	jalr	a5
    80004de2:	892a                	mv	s2,a0
    80004de4:	64e2                	ld	s1,24(sp)
    80004de6:	69a2                	ld	s3,8(sp)
    80004de8:	bf75                	j	80004da4 <fileread+0x5c>
    panic("fileread");
    80004dea:	00004517          	auipc	a0,0x4
    80004dee:	91e50513          	addi	a0,a0,-1762 # 80008708 <etext+0x708>
    80004df2:	9fffb0ef          	jal	800007f0 <panic>
    return -1;
    80004df6:	597d                	li	s2,-1
    80004df8:	b775                	j	80004da4 <fileread+0x5c>
    80004dfa:	597d                	li	s2,-1
    80004dfc:	64e2                	ld	s1,24(sp)
    80004dfe:	69a2                	ld	s3,8(sp)
    80004e00:	b755                	j	80004da4 <fileread+0x5c>
      return -1;
    80004e02:	597d                	li	s2,-1
    80004e04:	64e2                	ld	s1,24(sp)
    80004e06:	69a2                	ld	s3,8(sp)
    80004e08:	bf71                	j	80004da4 <fileread+0x5c>
    80004e0a:	597d                	li	s2,-1
    80004e0c:	64e2                	ld	s1,24(sp)
    80004e0e:	69a2                	ld	s3,8(sp)
    80004e10:	bf51                	j	80004da4 <fileread+0x5c>

0000000080004e12 <filewrite>:
int
filewrite(struct file *f, uint64 addr, int n)
{
  int r, ret = 0;

  if (f->writable == 0 || n < 0)
    80004e12:	00954783          	lbu	a5,9(a0)
    80004e16:	10078663          	beqz	a5,80004f22 <filewrite+0x110>
{
    80004e1a:	715d                	addi	sp,sp,-80
    80004e1c:	e486                	sd	ra,72(sp)
    80004e1e:	e0a2                	sd	s0,64(sp)
    80004e20:	f84a                	sd	s2,48(sp)
    80004e22:	f052                	sd	s4,32(sp)
    80004e24:	e85a                	sd	s6,16(sp)
    80004e26:	0880                	addi	s0,sp,80
    80004e28:	892a                	mv	s2,a0
    80004e2a:	8b2e                	mv	s6,a1
    80004e2c:	8a32                	mv	s4,a2
  if (f->writable == 0 || n < 0)
    80004e2e:	0e064c63          	bltz	a2,80004f26 <filewrite+0x114>
    return -1;

  if (f->type == FD_PIPE) {
    80004e32:	411c                	lw	a5,0(a0)
    80004e34:	4705                	li	a4,1
    80004e36:	02e78763          	beq	a5,a4,80004e64 <filewrite+0x52>
    ret = pipewrite(f->pipe, addr, n);
  } else if (f->type == FD_DEVICE) {
    80004e3a:	470d                	li	a4,3
    80004e3c:	02e78863          	beq	a5,a4,80004e6c <filewrite+0x5a>
    if (f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
      return -1;
    ret = devsw[f->major].write(1, addr, n);
  } else if (f->type == FD_INODE) {
    80004e40:	4709                	li	a4,2
    80004e42:	0ce79563          	bne	a5,a4,80004f0c <filewrite+0xfa>
    // the maximum log transaction size, including
    // i-node, indirect block, allocation blocks,
    // and 2 blocks of slop for non-aligned writes.
    int max = ((MAXOPBLOCKS - 1 - 1 - 2) / 2) * BSIZE;
    int i = 0;
    while (i < n) {
    80004e46:	0ec05663          	blez	a2,80004f32 <filewrite+0x120>
    80004e4a:	fc26                	sd	s1,56(sp)
    80004e4c:	f44e                	sd	s3,40(sp)
    80004e4e:	ec56                	sd	s5,24(sp)
    80004e50:	e45e                	sd	s7,8(sp)
    80004e52:	e062                	sd	s8,0(sp)
    int i = 0;
    80004e54:	4981                	li	s3,0
      int n1 = n - i;
      if (n1 > max)
    80004e56:	6b85                	lui	s7,0x1
    80004e58:	c00b8b93          	addi	s7,s7,-1024 # c00 <_entry-0x7ffff400>
    80004e5c:	6c05                	lui	s8,0x1
    80004e5e:	c00c0c1b          	addiw	s8,s8,-1024 # c00 <_entry-0x7ffff400>
    80004e62:	a8b5                	j	80004ede <filewrite+0xcc>
    ret = pipewrite(f->pipe, addr, n);
    80004e64:	6908                	ld	a0,16(a0)
    80004e66:	24e000ef          	jal	800050b4 <pipewrite>
    80004e6a:	a851                	j	80004efe <filewrite+0xec>
    if (f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
    80004e6c:	02451783          	lh	a5,36(a0)
    80004e70:	03079693          	slli	a3,a5,0x30
    80004e74:	92c1                	srli	a3,a3,0x30
    80004e76:	4725                	li	a4,9
    80004e78:	0ad76963          	bltu	a4,a3,80004f2a <filewrite+0x118>
    80004e7c:	0792                	slli	a5,a5,0x4
    80004e7e:	0001f717          	auipc	a4,0x1f
    80004e82:	2aa70713          	addi	a4,a4,682 # 80024128 <devsw>
    80004e86:	97ba                	add	a5,a5,a4
    80004e88:	679c                	ld	a5,8(a5)
    80004e8a:	c3d5                	beqz	a5,80004f2e <filewrite+0x11c>
    ret = devsw[f->major].write(1, addr, n);
    80004e8c:	4505                	li	a0,1
    80004e8e:	9782                	jalr	a5
    80004e90:	a0bd                	j	80004efe <filewrite+0xec>
      if (n1 > max)
    80004e92:	00048a9b          	sext.w	s5,s1
        n1 = max;

      begin_op();
    80004e96:	8e3ff0ef          	jal	80004778 <begin_op>
      ilock(f->ip);
    80004e9a:	01893503          	ld	a0,24(s2)
    80004e9e:	e93fe0ef          	jal	80003d30 <ilock>
      if ((r = writei(f->ip, 1, addr + i, f->off, n1)) > 0)
    80004ea2:	8756                	mv	a4,s5
    80004ea4:	02092683          	lw	a3,32(s2)
    80004ea8:	01698633          	add	a2,s3,s6
    80004eac:	4585                	li	a1,1
    80004eae:	01893503          	ld	a0,24(s2)
    80004eb2:	b52ff0ef          	jal	80004204 <writei>
    80004eb6:	84aa                	mv	s1,a0
    80004eb8:	00a05763          	blez	a0,80004ec6 <filewrite+0xb4>
        f->off += r;
    80004ebc:	02092783          	lw	a5,32(s2)
    80004ec0:	9fa9                	addw	a5,a5,a0
    80004ec2:	02f92023          	sw	a5,32(s2)
      iunlock(f->ip);
    80004ec6:	01893503          	ld	a0,24(s2)
    80004eca:	f15fe0ef          	jal	80003dde <iunlock>
      end_op();
    80004ece:	931ff0ef          	jal	800047fe <end_op>

      if (r != n1) {
    80004ed2:	009a9e63          	bne	s5,s1,80004eee <filewrite+0xdc>
        // error from writei
        break;
      }
      i += r;
    80004ed6:	013489bb          	addw	s3,s1,s3
    while (i < n) {
    80004eda:	0149da63          	bge	s3,s4,80004eee <filewrite+0xdc>
      int n1 = n - i;
    80004ede:	413a04bb          	subw	s1,s4,s3
      if (n1 > max)
    80004ee2:	0004879b          	sext.w	a5,s1
    80004ee6:	fafbd6e3          	bge	s7,a5,80004e92 <filewrite+0x80>
    80004eea:	84e2                	mv	s1,s8
    80004eec:	b75d                	j	80004e92 <filewrite+0x80>
    }
    ret = (i == n ? n : -1);
    80004eee:	053a1463          	bne	s4,s3,80004f36 <filewrite+0x124>
    80004ef2:	8552                	mv	a0,s4
    80004ef4:	74e2                	ld	s1,56(sp)
    80004ef6:	79a2                	ld	s3,40(sp)
    80004ef8:	6ae2                	ld	s5,24(sp)
    80004efa:	6ba2                	ld	s7,8(sp)
    80004efc:	6c02                	ld	s8,0(sp)
  } else {
    panic("filewrite");
  }

  return ret;
}
    80004efe:	60a6                	ld	ra,72(sp)
    80004f00:	6406                	ld	s0,64(sp)
    80004f02:	7942                	ld	s2,48(sp)
    80004f04:	7a02                	ld	s4,32(sp)
    80004f06:	6b42                	ld	s6,16(sp)
    80004f08:	6161                	addi	sp,sp,80
    80004f0a:	8082                	ret
    80004f0c:	fc26                	sd	s1,56(sp)
    80004f0e:	f44e                	sd	s3,40(sp)
    80004f10:	ec56                	sd	s5,24(sp)
    80004f12:	e45e                	sd	s7,8(sp)
    80004f14:	e062                	sd	s8,0(sp)
    panic("filewrite");
    80004f16:	00004517          	auipc	a0,0x4
    80004f1a:	80250513          	addi	a0,a0,-2046 # 80008718 <etext+0x718>
    80004f1e:	8d3fb0ef          	jal	800007f0 <panic>
    return -1;
    80004f22:	557d                	li	a0,-1
}
    80004f24:	8082                	ret
    return -1;
    80004f26:	557d                	li	a0,-1
    80004f28:	bfd9                	j	80004efe <filewrite+0xec>
      return -1;
    80004f2a:	557d                	li	a0,-1
    80004f2c:	bfc9                	j	80004efe <filewrite+0xec>
    80004f2e:	557d                	li	a0,-1
    80004f30:	b7f9                	j	80004efe <filewrite+0xec>
    ret = (i == n ? n : -1);
    80004f32:	8532                	mv	a0,a2
    80004f34:	b7e9                	j	80004efe <filewrite+0xec>
    80004f36:	557d                	li	a0,-1
    80004f38:	74e2                	ld	s1,56(sp)
    80004f3a:	79a2                	ld	s3,40(sp)
    80004f3c:	6ae2                	ld	s5,24(sp)
    80004f3e:	6ba2                	ld	s7,8(sp)
    80004f40:	6c02                	ld	s8,0(sp)
    80004f42:	bf75                	j	80004efe <filewrite+0xec>

0000000080004f44 <count_open_files>:

uint64
count_open_files(void)
{
    80004f44:	1101                	addi	sp,sp,-32
    80004f46:	ec06                	sd	ra,24(sp)
    80004f48:	e822                	sd	s0,16(sp)
    80004f4a:	e426                	sd	s1,8(sp)
    80004f4c:	1000                	addi	s0,sp,32
  struct file *f;
  uint64 count = 0;

  // Read ftable.lock to securely count open entries
  acquire(&ftable.lock);
    80004f4e:	0001f517          	auipc	a0,0x1f
    80004f52:	27a50513          	addi	a0,a0,634 # 800241c8 <ftable>
    80004f56:	c7dfb0ef          	jal	80000bd2 <acquire>
  uint64 count = 0;
    80004f5a:	4481                	li	s1,0
  for(f = ftable.file; f < &ftable.file[NFILE]; f++) {
    80004f5c:	0001f797          	auipc	a5,0x1f
    80004f60:	28478793          	addi	a5,a5,644 # 800241e0 <ftable+0x18>
    80004f64:	00020697          	auipc	a3,0x20
    80004f68:	21c68693          	addi	a3,a3,540 # 80025180 <disk>
    if(f->ref > 0) {
    80004f6c:	43d8                	lw	a4,4(a5)
      count++;
    80004f6e:	00e02733          	sgtz	a4,a4
    80004f72:	94ba                	add	s1,s1,a4
  for(f = ftable.file; f < &ftable.file[NFILE]; f++) {
    80004f74:	02878793          	addi	a5,a5,40
    80004f78:	fed79ae3          	bne	a5,a3,80004f6c <count_open_files+0x28>
    }
  }
  release(&ftable.lock);
    80004f7c:	0001f517          	auipc	a0,0x1f
    80004f80:	24c50513          	addi	a0,a0,588 # 800241c8 <ftable>
    80004f84:	cdbfb0ef          	jal	80000c5e <release>
  return count;
}
    80004f88:	8526                	mv	a0,s1
    80004f8a:	60e2                	ld	ra,24(sp)
    80004f8c:	6442                	ld	s0,16(sp)
    80004f8e:	64a2                	ld	s1,8(sp)
    80004f90:	6105                	addi	sp,sp,32
    80004f92:	8082                	ret

0000000080004f94 <pipealloc>:
  int writeopen; // write fd is still open
};

int
pipealloc(struct file **f0, struct file **f1)
{
    80004f94:	7179                	addi	sp,sp,-48
    80004f96:	f406                	sd	ra,40(sp)
    80004f98:	f022                	sd	s0,32(sp)
    80004f9a:	ec26                	sd	s1,24(sp)
    80004f9c:	e052                	sd	s4,0(sp)
    80004f9e:	1800                	addi	s0,sp,48
    80004fa0:	84aa                	mv	s1,a0
    80004fa2:	8a2e                	mv	s4,a1
  struct pipe *pi;

  pi = 0;
  *f0 = *f1 = 0;
    80004fa4:	0005b023          	sd	zero,0(a1)
    80004fa8:	00053023          	sd	zero,0(a0)
  if ((*f0 = filealloc()) == 0 || (*f1 = filealloc()) == 0)
    80004fac:	bd5ff0ef          	jal	80004b80 <filealloc>
    80004fb0:	e088                	sd	a0,0(s1)
    80004fb2:	c549                	beqz	a0,8000503c <pipealloc+0xa8>
    80004fb4:	bcdff0ef          	jal	80004b80 <filealloc>
    80004fb8:	00aa3023          	sd	a0,0(s4)
    80004fbc:	cd25                	beqz	a0,80005034 <pipealloc+0xa0>
    80004fbe:	e84a                	sd	s2,16(sp)
    goto bad;
  if ((pi = (struct pipe *)kalloc()) == 0)
    80004fc0:	b0bfb0ef          	jal	80000aca <kalloc>
    80004fc4:	892a                	mv	s2,a0
    80004fc6:	c12d                	beqz	a0,80005028 <pipealloc+0x94>
    80004fc8:	e44e                	sd	s3,8(sp)
    goto bad;
  pi->readopen = 1;
    80004fca:	4985                	li	s3,1
    80004fcc:	23352023          	sw	s3,544(a0)
  pi->writeopen = 1;
    80004fd0:	23352223          	sw	s3,548(a0)
  pi->nwrite = 0;
    80004fd4:	20052e23          	sw	zero,540(a0)
  pi->nread = 0;
    80004fd8:	20052c23          	sw	zero,536(a0)
  initlock(&pi->lock, "pipe");
    80004fdc:	00003597          	auipc	a1,0x3
    80004fe0:	44c58593          	addi	a1,a1,1100 # 80008428 <etext+0x428>
    80004fe4:	b79fb0ef          	jal	80000b5c <initlock>
  (*f0)->type = FD_PIPE;
    80004fe8:	609c                	ld	a5,0(s1)
    80004fea:	0137a023          	sw	s3,0(a5)
  (*f0)->readable = 1;
    80004fee:	609c                	ld	a5,0(s1)
    80004ff0:	01378423          	sb	s3,8(a5)
  (*f0)->writable = 0;
    80004ff4:	609c                	ld	a5,0(s1)
    80004ff6:	000784a3          	sb	zero,9(a5)
  (*f0)->pipe = pi;
    80004ffa:	609c                	ld	a5,0(s1)
    80004ffc:	0127b823          	sd	s2,16(a5)
  (*f1)->type = FD_PIPE;
    80005000:	000a3783          	ld	a5,0(s4)
    80005004:	0137a023          	sw	s3,0(a5)
  (*f1)->readable = 0;
    80005008:	000a3783          	ld	a5,0(s4)
    8000500c:	00078423          	sb	zero,8(a5)
  (*f1)->writable = 1;
    80005010:	000a3783          	ld	a5,0(s4)
    80005014:	013784a3          	sb	s3,9(a5)
  (*f1)->pipe = pi;
    80005018:	000a3783          	ld	a5,0(s4)
    8000501c:	0127b823          	sd	s2,16(a5)
  return 0;
    80005020:	4501                	li	a0,0
    80005022:	6942                	ld	s2,16(sp)
    80005024:	69a2                	ld	s3,8(sp)
    80005026:	a01d                	j	8000504c <pipealloc+0xb8>

bad:
  if (pi)
    kfree((char *)pi);
  if (*f0)
    80005028:	6088                	ld	a0,0(s1)
    8000502a:	c119                	beqz	a0,80005030 <pipealloc+0x9c>
    8000502c:	6942                	ld	s2,16(sp)
    8000502e:	a029                	j	80005038 <pipealloc+0xa4>
    80005030:	6942                	ld	s2,16(sp)
    80005032:	a029                	j	8000503c <pipealloc+0xa8>
    80005034:	6088                	ld	a0,0(s1)
    80005036:	c10d                	beqz	a0,80005058 <pipealloc+0xc4>
    fileclose(*f0);
    80005038:	bedff0ef          	jal	80004c24 <fileclose>
  if (*f1)
    8000503c:	000a3783          	ld	a5,0(s4)
    fileclose(*f1);
  return -1;
    80005040:	557d                	li	a0,-1
  if (*f1)
    80005042:	c789                	beqz	a5,8000504c <pipealloc+0xb8>
    fileclose(*f1);
    80005044:	853e                	mv	a0,a5
    80005046:	bdfff0ef          	jal	80004c24 <fileclose>
  return -1;
    8000504a:	557d                	li	a0,-1
}
    8000504c:	70a2                	ld	ra,40(sp)
    8000504e:	7402                	ld	s0,32(sp)
    80005050:	64e2                	ld	s1,24(sp)
    80005052:	6a02                	ld	s4,0(sp)
    80005054:	6145                	addi	sp,sp,48
    80005056:	8082                	ret
  return -1;
    80005058:	557d                	li	a0,-1
    8000505a:	bfcd                	j	8000504c <pipealloc+0xb8>

000000008000505c <pipeclose>:

void
pipeclose(struct pipe *pi, int writable)
{
    8000505c:	1101                	addi	sp,sp,-32
    8000505e:	ec06                	sd	ra,24(sp)
    80005060:	e822                	sd	s0,16(sp)
    80005062:	e426                	sd	s1,8(sp)
    80005064:	e04a                	sd	s2,0(sp)
    80005066:	1000                	addi	s0,sp,32
    80005068:	84aa                	mv	s1,a0
    8000506a:	892e                	mv	s2,a1
  acquire(&pi->lock);
    8000506c:	b67fb0ef          	jal	80000bd2 <acquire>
  if (writable) {
    80005070:	02090763          	beqz	s2,8000509e <pipeclose+0x42>
    pi->writeopen = 0;
    80005074:	2204a223          	sw	zero,548(s1)
    wakeup(&pi->nread);
    80005078:	21848513          	addi	a0,s1,536
    8000507c:	b98fd0ef          	jal	80002414 <wakeup>
  } else {
    pi->readopen = 0;
    wakeup(&pi->nwrite);
  }
  if (pi->readopen == 0 && pi->writeopen == 0) {
    80005080:	2204b783          	ld	a5,544(s1)
    80005084:	e785                	bnez	a5,800050ac <pipeclose+0x50>
    release(&pi->lock);
    80005086:	8526                	mv	a0,s1
    80005088:	bd7fb0ef          	jal	80000c5e <release>
    kfree((char *)pi);
    8000508c:	8526                	mv	a0,s1
    8000508e:	95bfb0ef          	jal	800009e8 <kfree>
  } else
    release(&pi->lock);
}
    80005092:	60e2                	ld	ra,24(sp)
    80005094:	6442                	ld	s0,16(sp)
    80005096:	64a2                	ld	s1,8(sp)
    80005098:	6902                	ld	s2,0(sp)
    8000509a:	6105                	addi	sp,sp,32
    8000509c:	8082                	ret
    pi->readopen = 0;
    8000509e:	2204a023          	sw	zero,544(s1)
    wakeup(&pi->nwrite);
    800050a2:	21c48513          	addi	a0,s1,540
    800050a6:	b6efd0ef          	jal	80002414 <wakeup>
    800050aa:	bfd9                	j	80005080 <pipeclose+0x24>
    release(&pi->lock);
    800050ac:	8526                	mv	a0,s1
    800050ae:	bb1fb0ef          	jal	80000c5e <release>
}
    800050b2:	b7c5                	j	80005092 <pipeclose+0x36>

00000000800050b4 <pipewrite>:

int
pipewrite(struct pipe *pi, uint64 addr, int n)
{
    800050b4:	711d                	addi	sp,sp,-96
    800050b6:	ec86                	sd	ra,88(sp)
    800050b8:	e8a2                	sd	s0,80(sp)
    800050ba:	e4a6                	sd	s1,72(sp)
    800050bc:	e0ca                	sd	s2,64(sp)
    800050be:	fc4e                	sd	s3,56(sp)
    800050c0:	f852                	sd	s4,48(sp)
    800050c2:	f456                	sd	s5,40(sp)
    800050c4:	1080                	addi	s0,sp,96
    800050c6:	84aa                	mv	s1,a0
    800050c8:	8aae                	mv	s5,a1
    800050ca:	8a32                	mv	s4,a2
  int i = 0;
  struct proc *pr = myproc();
    800050cc:	c41fc0ef          	jal	80001d0c <myproc>
    800050d0:	89aa                	mv	s3,a0

  acquire(&pi->lock);
    800050d2:	8526                	mv	a0,s1
    800050d4:	afffb0ef          	jal	80000bd2 <acquire>
  while (i < n) {
    800050d8:	0d405e63          	blez	s4,800051b4 <pipewrite+0x100>
    800050dc:	f05a                	sd	s6,32(sp)
    800050de:	ec5e                	sd	s7,24(sp)
    800050e0:	e862                	sd	s8,16(sp)
  int i = 0;
    800050e2:	4901                	li	s2,0
      release(&pi->lock);
      sleep();
      acquire(&pi->lock);
    } else {
      char ch;
      if (copyin(pr->pagetable, pr->sz, &ch, addr + i, 1) == -1) {
    800050e4:	5b7d                	li	s6,-1
      wakeup(&pi->nread);
    800050e6:	21848c13          	addi	s8,s1,536
      sleep_prepare(&pi->nwrite);
    800050ea:	21c48b93          	addi	s7,s1,540
    800050ee:	a091                	j	80005132 <pipewrite+0x7e>
      release(&pi->lock);
    800050f0:	8526                	mv	a0,s1
    800050f2:	b6dfb0ef          	jal	80000c5e <release>
      return -1;
    800050f6:	597d                	li	s2,-1
    800050f8:	7b02                	ld	s6,32(sp)
    800050fa:	6be2                	ld	s7,24(sp)
    800050fc:	6c42                	ld	s8,16(sp)
  }
  wakeup(&pi->nread);
  release(&pi->lock);

  return i;
}
    800050fe:	854a                	mv	a0,s2
    80005100:	60e6                	ld	ra,88(sp)
    80005102:	6446                	ld	s0,80(sp)
    80005104:	64a6                	ld	s1,72(sp)
    80005106:	6906                	ld	s2,64(sp)
    80005108:	79e2                	ld	s3,56(sp)
    8000510a:	7a42                	ld	s4,48(sp)
    8000510c:	7aa2                	ld	s5,40(sp)
    8000510e:	6125                	addi	sp,sp,96
    80005110:	8082                	ret
      wakeup(&pi->nread);
    80005112:	8562                	mv	a0,s8
    80005114:	b00fd0ef          	jal	80002414 <wakeup>
      sleep_prepare(&pi->nwrite);
    80005118:	855e                	mv	a0,s7
    8000511a:	a8efd0ef          	jal	800023a8 <sleep_prepare>
      release(&pi->lock);
    8000511e:	8526                	mv	a0,s1
    80005120:	b3ffb0ef          	jal	80000c5e <release>
      sleep();
    80005124:	ac0fd0ef          	jal	800023e4 <sleep>
      acquire(&pi->lock);
    80005128:	8526                	mv	a0,s1
    8000512a:	aa9fb0ef          	jal	80000bd2 <acquire>
  while (i < n) {
    8000512e:	07495863          	bge	s2,s4,8000519e <pipewrite+0xea>
    if (pi->readopen == 0 || killed(pr)) {
    80005132:	2204a783          	lw	a5,544(s1)
    80005136:	dfcd                	beqz	a5,800050f0 <pipewrite+0x3c>
    80005138:	854e                	mv	a0,s3
    8000513a:	cc8fd0ef          	jal	80002602 <killed>
    8000513e:	f94d                	bnez	a0,800050f0 <pipewrite+0x3c>
    if (pi->nwrite == pi->nread + PIPESIZE) { //DOC: pipewrite-full
    80005140:	2184a783          	lw	a5,536(s1)
    80005144:	21c4a703          	lw	a4,540(s1)
    80005148:	2007879b          	addiw	a5,a5,512
    8000514c:	fcf703e3          	beq	a4,a5,80005112 <pipewrite+0x5e>
      if (copyin(pr->pagetable, pr->sz, &ch, addr + i, 1) == -1) {
    80005150:	4705                	li	a4,1
    80005152:	015906b3          	add	a3,s2,s5
    80005156:	faf40613          	addi	a2,s0,-81
    8000515a:	0489b583          	ld	a1,72(s3)
    8000515e:	0509b503          	ld	a0,80(s3)
    80005162:	ffefc0ef          	jal	80001960 <copyin>
    80005166:	03650163          	beq	a0,s6,80005188 <pipewrite+0xd4>
      pi->data[pi->nwrite++ % PIPESIZE] = ch;
    8000516a:	21c4a783          	lw	a5,540(s1)
    8000516e:	0017871b          	addiw	a4,a5,1
    80005172:	20e4ae23          	sw	a4,540(s1)
    80005176:	1ff7f793          	andi	a5,a5,511
    8000517a:	97a6                	add	a5,a5,s1
    8000517c:	faf44703          	lbu	a4,-81(s0)
    80005180:	00e78c23          	sb	a4,24(a5)
      i++;
    80005184:	2905                	addiw	s2,s2,1
    80005186:	b765                	j	8000512e <pipewrite+0x7a>
        if (i == 0)
    80005188:	00090663          	beqz	s2,80005194 <pipewrite+0xe0>
    8000518c:	7b02                	ld	s6,32(sp)
    8000518e:	6be2                	ld	s7,24(sp)
    80005190:	6c42                	ld	s8,16(sp)
    80005192:	a809                	j	800051a4 <pipewrite+0xf0>
          i = -1;
    80005194:	892a                	mv	s2,a0
        break;
    80005196:	7b02                	ld	s6,32(sp)
    80005198:	6be2                	ld	s7,24(sp)
    8000519a:	6c42                	ld	s8,16(sp)
    8000519c:	a021                	j	800051a4 <pipewrite+0xf0>
    8000519e:	7b02                	ld	s6,32(sp)
    800051a0:	6be2                	ld	s7,24(sp)
    800051a2:	6c42                	ld	s8,16(sp)
  wakeup(&pi->nread);
    800051a4:	21848513          	addi	a0,s1,536
    800051a8:	a6cfd0ef          	jal	80002414 <wakeup>
  release(&pi->lock);
    800051ac:	8526                	mv	a0,s1
    800051ae:	ab1fb0ef          	jal	80000c5e <release>
  return i;
    800051b2:	b7b1                	j	800050fe <pipewrite+0x4a>
  int i = 0;
    800051b4:	4901                	li	s2,0
    800051b6:	b7fd                	j	800051a4 <pipewrite+0xf0>

00000000800051b8 <piperead>:

int
piperead(struct pipe *pi, uint64 addr, int n)
{
    800051b8:	715d                	addi	sp,sp,-80
    800051ba:	e486                	sd	ra,72(sp)
    800051bc:	e0a2                	sd	s0,64(sp)
    800051be:	fc26                	sd	s1,56(sp)
    800051c0:	f84a                	sd	s2,48(sp)
    800051c2:	f44e                	sd	s3,40(sp)
    800051c4:	f052                	sd	s4,32(sp)
    800051c6:	ec56                	sd	s5,24(sp)
    800051c8:	0880                	addi	s0,sp,80
    800051ca:	84aa                	mv	s1,a0
    800051cc:	89ae                	mv	s3,a1
    800051ce:	8ab2                	mv	s5,a2
  int i;
  struct proc *pr = myproc();
    800051d0:	b3dfc0ef          	jal	80001d0c <myproc>
    800051d4:	892a                	mv	s2,a0
  char ch;

  acquire(&pi->lock);
    800051d6:	8526                	mv	a0,s1
    800051d8:	9fbfb0ef          	jal	80000bd2 <acquire>
  while (pi->nread == pi->nwrite && pi->writeopen) { //DOC: pipe-empty
    800051dc:	2184a703          	lw	a4,536(s1)
    800051e0:	21c4a783          	lw	a5,540(s1)
    if (killed(pr)) {
      release(&pi->lock);
      return -1;
    }
    sleep_prepare(&pi->nread); //DOC: piperead-sleep
    800051e4:	21848a13          	addi	s4,s1,536
  while (pi->nread == pi->nwrite && pi->writeopen) { //DOC: pipe-empty
    800051e8:	02f71c63          	bne	a4,a5,80005220 <piperead+0x68>
    800051ec:	2244a783          	lw	a5,548(s1)
    800051f0:	cf9d                	beqz	a5,8000522e <piperead+0x76>
    if (killed(pr)) {
    800051f2:	854a                	mv	a0,s2
    800051f4:	c0efd0ef          	jal	80002602 <killed>
    800051f8:	e515                	bnez	a0,80005224 <piperead+0x6c>
    sleep_prepare(&pi->nread); //DOC: piperead-sleep
    800051fa:	8552                	mv	a0,s4
    800051fc:	9acfd0ef          	jal	800023a8 <sleep_prepare>
    release(&pi->lock);
    80005200:	8526                	mv	a0,s1
    80005202:	a5dfb0ef          	jal	80000c5e <release>
    sleep();
    80005206:	9defd0ef          	jal	800023e4 <sleep>
    acquire(&pi->lock);
    8000520a:	8526                	mv	a0,s1
    8000520c:	9c7fb0ef          	jal	80000bd2 <acquire>
  while (pi->nread == pi->nwrite && pi->writeopen) { //DOC: pipe-empty
    80005210:	2184a703          	lw	a4,536(s1)
    80005214:	21c4a783          	lw	a5,540(s1)
    80005218:	fcf70ae3          	beq	a4,a5,800051ec <piperead+0x34>
    8000521c:	e85a                	sd	s6,16(sp)
    8000521e:	a809                	j	80005230 <piperead+0x78>
    80005220:	e85a                	sd	s6,16(sp)
    80005222:	a039                	j	80005230 <piperead+0x78>
      release(&pi->lock);
    80005224:	8526                	mv	a0,s1
    80005226:	a39fb0ef          	jal	80000c5e <release>
      return -1;
    8000522a:	5a7d                	li	s4,-1
    8000522c:	a08d                	j	8000528e <piperead+0xd6>
    8000522e:	e85a                	sd	s6,16(sp)
  }
  for (i = 0; i < n; i++) { //DOC: piperead-copy
    80005230:	4a01                	li	s4,0
    if (pi->nread == pi->nwrite)
      break;
    ch = pi->data[pi->nread % PIPESIZE];
    if (copyout(pr->pagetable, pr->sz, addr + i, &ch, 1) == -1) {
    80005232:	5b7d                	li	s6,-1
  for (i = 0; i < n; i++) { //DOC: piperead-copy
    80005234:	05505563          	blez	s5,8000527e <piperead+0xc6>
    if (pi->nread == pi->nwrite)
    80005238:	2184a783          	lw	a5,536(s1)
    8000523c:	21c4a703          	lw	a4,540(s1)
    80005240:	02f70f63          	beq	a4,a5,8000527e <piperead+0xc6>
    ch = pi->data[pi->nread % PIPESIZE];
    80005244:	1ff7f793          	andi	a5,a5,511
    80005248:	97a6                	add	a5,a5,s1
    8000524a:	0187c783          	lbu	a5,24(a5)
    8000524e:	faf40fa3          	sb	a5,-65(s0)
    if (copyout(pr->pagetable, pr->sz, addr + i, &ch, 1) == -1) {
    80005252:	4705                	li	a4,1
    80005254:	fbf40693          	addi	a3,s0,-65
    80005258:	864e                	mv	a2,s3
    8000525a:	04893583          	ld	a1,72(s2)
    8000525e:	05093503          	ld	a0,80(s2)
    80005262:	e12fc0ef          	jal	80001874 <copyout>
    80005266:	03650e63          	beq	a0,s6,800052a2 <piperead+0xea>
      if (i == 0)
        i = -1;
      break;
    }
    pi->nread++;
    8000526a:	2184a783          	lw	a5,536(s1)
    8000526e:	2785                	addiw	a5,a5,1
    80005270:	20f4ac23          	sw	a5,536(s1)
  for (i = 0; i < n; i++) { //DOC: piperead-copy
    80005274:	2a05                	addiw	s4,s4,1
    80005276:	0985                	addi	s3,s3,1
    80005278:	fd4a90e3          	bne	s5,s4,80005238 <piperead+0x80>
    8000527c:	8a56                	mv	s4,s5
  }
  wakeup(&pi->nwrite); //DOC: piperead-wakeup
    8000527e:	21c48513          	addi	a0,s1,540
    80005282:	992fd0ef          	jal	80002414 <wakeup>
  release(&pi->lock);
    80005286:	8526                	mv	a0,s1
    80005288:	9d7fb0ef          	jal	80000c5e <release>
    8000528c:	6b42                	ld	s6,16(sp)
  return i;
}
    8000528e:	8552                	mv	a0,s4
    80005290:	60a6                	ld	ra,72(sp)
    80005292:	6406                	ld	s0,64(sp)
    80005294:	74e2                	ld	s1,56(sp)
    80005296:	7942                	ld	s2,48(sp)
    80005298:	79a2                	ld	s3,40(sp)
    8000529a:	7a02                	ld	s4,32(sp)
    8000529c:	6ae2                	ld	s5,24(sp)
    8000529e:	6161                	addi	sp,sp,80
    800052a0:	8082                	ret
      if (i == 0)
    800052a2:	fc0a1ee3          	bnez	s4,8000527e <piperead+0xc6>
        i = -1;
    800052a6:	8a2a                	mv	s4,a0
    800052a8:	bfd9                	j	8000527e <piperead+0xc6>

00000000800052aa <flags2perm>:
static int loadseg(pde_t *, uint64, struct inode *, uint, uint);

// map ELF permissions to PTE permission bits.
int
flags2perm(int flags)
{
    800052aa:	1141                	addi	sp,sp,-16
    800052ac:	e422                	sd	s0,8(sp)
    800052ae:	0800                	addi	s0,sp,16
    800052b0:	87aa                	mv	a5,a0
  int perm = 0;
  if (flags & 0x1)
    800052b2:	8905                	andi	a0,a0,1
    800052b4:	050e                	slli	a0,a0,0x3
    perm = PTE_X;
  if (flags & 0x2)
    800052b6:	8b89                	andi	a5,a5,2
    800052b8:	c399                	beqz	a5,800052be <flags2perm+0x14>
    perm |= PTE_W;
    800052ba:	00456513          	ori	a0,a0,4
  return perm;
}
    800052be:	6422                	ld	s0,8(sp)
    800052c0:	0141                	addi	sp,sp,16
    800052c2:	8082                	ret

00000000800052c4 <kexec>:
//
// the implementation of the exec() system call
//
int
kexec(char *path, char **argv)
{
    800052c4:	df010113          	addi	sp,sp,-528
    800052c8:	20113423          	sd	ra,520(sp)
    800052cc:	20813023          	sd	s0,512(sp)
    800052d0:	ffa6                	sd	s1,504(sp)
    800052d2:	fbca                	sd	s2,496(sp)
    800052d4:	0c00                	addi	s0,sp,528
    800052d6:	892a                	mv	s2,a0
    800052d8:	dea43c23          	sd	a0,-520(s0)
    800052dc:	e0b43023          	sd	a1,-512(s0)
  uint64 argc, sz = 0, sp, ustack[MAXARG], stackbase;
  struct elfhdr elf;
  struct inode *ip;
  struct proghdr ph;
  pagetable_t pagetable = 0, oldpagetable;
  struct proc *p = myproc();
    800052e0:	a2dfc0ef          	jal	80001d0c <myproc>
    800052e4:	84aa                	mv	s1,a0

  begin_op();
    800052e6:	c92ff0ef          	jal	80004778 <begin_op>

  // Open the executable file.
  if ((ip = namei(path)) == 0) {
    800052ea:	854a                	mv	a0,s2
    800052ec:	ab8ff0ef          	jal	800045a4 <namei>
    800052f0:	c931                	beqz	a0,80005344 <kexec+0x80>
    800052f2:	f3d2                	sd	s4,480(sp)
    800052f4:	8a2a                	mv	s4,a0
    end_op();
    return -1;
  }
  ilock(ip);
    800052f6:	a3bfe0ef          	jal	80003d30 <ilock>

  // Read the ELF header.
  if (readi(ip, 0, (uint64)&elf, 0, sizeof(elf)) != sizeof(elf))
    800052fa:	04000713          	li	a4,64
    800052fe:	4681                	li	a3,0
    80005300:	e5040613          	addi	a2,s0,-432
    80005304:	4581                	li	a1,0
    80005306:	8552                	mv	a0,s4
    80005308:	e01fe0ef          	jal	80004108 <readi>
    8000530c:	04000793          	li	a5,64
    80005310:	00f51a63          	bne	a0,a5,80005324 <kexec+0x60>
    goto bad;

  // Is this really an ELF file?
  if (elf.magic != ELF_MAGIC)
    80005314:	e5042703          	lw	a4,-432(s0)
    80005318:	464c47b7          	lui	a5,0x464c4
    8000531c:	57f78793          	addi	a5,a5,1407 # 464c457f <_entry-0x39b3ba81>
    80005320:	02f70663          	beq	a4,a5,8000534c <kexec+0x88>

bad:
  if (pagetable)
    proc_freepagetable(pagetable, sz);
  if (ip) {
    iunlockput(ip);
    80005324:	8552                	mv	a0,s4
    80005326:	c5dfe0ef          	jal	80003f82 <iunlockput>
    end_op();
    8000532a:	cd4ff0ef          	jal	800047fe <end_op>
  }
  return -1;
    8000532e:	557d                	li	a0,-1
    80005330:	7a1e                	ld	s4,480(sp)
}
    80005332:	20813083          	ld	ra,520(sp)
    80005336:	20013403          	ld	s0,512(sp)
    8000533a:	74fe                	ld	s1,504(sp)
    8000533c:	795e                	ld	s2,496(sp)
    8000533e:	21010113          	addi	sp,sp,528
    80005342:	8082                	ret
    end_op();
    80005344:	cbaff0ef          	jal	800047fe <end_op>
    return -1;
    80005348:	557d                	li	a0,-1
    8000534a:	b7e5                	j	80005332 <kexec+0x6e>
    8000534c:	ebda                	sd	s6,464(sp)
  if ((pagetable = proc_pagetable(p)) == 0)
    8000534e:	8526                	mv	a0,s1
    80005350:	abffc0ef          	jal	80001e0e <proc_pagetable>
    80005354:	8b2a                	mv	s6,a0
    80005356:	2c050963          	beqz	a0,80005628 <kexec+0x364>
    8000535a:	f7ce                	sd	s3,488(sp)
    8000535c:	efd6                	sd	s5,472(sp)
    8000535e:	e7de                	sd	s7,456(sp)
    80005360:	e3e2                	sd	s8,448(sp)
    80005362:	ff66                	sd	s9,440(sp)
    80005364:	fb6a                	sd	s10,432(sp)
  for (i = 0, off = elf.phoff; i < elf.phnum; i++, off += sizeof(ph)) {
    80005366:	e7042d03          	lw	s10,-400(s0)
    8000536a:	e8845783          	lhu	a5,-376(s0)
    8000536e:	12078863          	beqz	a5,8000549e <kexec+0x1da>
    80005372:	f76e                	sd	s11,424(sp)
  uint64 argc, sz = 0, sp, ustack[MAXARG], stackbase;
    80005374:	4901                	li	s2,0
  for (i = 0, off = elf.phoff; i < elf.phnum; i++, off += sizeof(ph)) {
    80005376:	4d81                	li	s11,0
    if (ph.vaddr % PGSIZE != 0)
    80005378:	6c85                	lui	s9,0x1
    8000537a:	fffc8793          	addi	a5,s9,-1 # fff <_entry-0x7ffff001>
    8000537e:	def43823          	sd	a5,-528(s0)

  for (i = 0; i < sz; i += PGSIZE) {
    pa = walkaddr(pagetable, va + i);
    if (pa == 0)
      panic("loadseg: address should exist");
    if (sz - i < PGSIZE)
    80005382:	6a85                	lui	s5,0x1
    80005384:	a085                	j	800053e4 <kexec+0x120>
      panic("loadseg: address should exist");
    80005386:	00003517          	auipc	a0,0x3
    8000538a:	3a250513          	addi	a0,a0,930 # 80008728 <etext+0x728>
    8000538e:	c62fb0ef          	jal	800007f0 <panic>
    if (sz - i < PGSIZE)
    80005392:	2481                	sext.w	s1,s1
      n = sz - i;
    else
      n = PGSIZE;
    if (readi(ip, 0, (uint64)pa, offset + i, n) != n)
    80005394:	8726                	mv	a4,s1
    80005396:	012c06bb          	addw	a3,s8,s2
    8000539a:	4581                	li	a1,0
    8000539c:	8552                	mv	a0,s4
    8000539e:	d6bfe0ef          	jal	80004108 <readi>
    800053a2:	2501                	sext.w	a0,a0
    800053a4:	24a49863          	bne	s1,a0,800055f4 <kexec+0x330>
  for (i = 0; i < sz; i += PGSIZE) {
    800053a8:	012a893b          	addw	s2,s5,s2
    800053ac:	03397363          	bgeu	s2,s3,800053d2 <kexec+0x10e>
    pa = walkaddr(pagetable, va + i);
    800053b0:	02091593          	slli	a1,s2,0x20
    800053b4:	9181                	srli	a1,a1,0x20
    800053b6:	95de                	add	a1,a1,s7
    800053b8:	855a                	mv	a0,s6
    800053ba:	f47fb0ef          	jal	80001300 <walkaddr>
    800053be:	862a                	mv	a2,a0
    if (pa == 0)
    800053c0:	d179                	beqz	a0,80005386 <kexec+0xc2>
    if (sz - i < PGSIZE)
    800053c2:	412984bb          	subw	s1,s3,s2
    800053c6:	0004879b          	sext.w	a5,s1
    800053ca:	fcfcf4e3          	bgeu	s9,a5,80005392 <kexec+0xce>
    800053ce:	84d6                	mv	s1,s5
    800053d0:	b7c9                	j	80005392 <kexec+0xce>
    sz = sz1;
    800053d2:	e0843903          	ld	s2,-504(s0)
  for (i = 0, off = elf.phoff; i < elf.phnum; i++, off += sizeof(ph)) {
    800053d6:	2d85                	addiw	s11,s11,1
    800053d8:	038d0d1b          	addiw	s10,s10,56
    800053dc:	e8845783          	lhu	a5,-376(s0)
    800053e0:	08fdd063          	bge	s11,a5,80005460 <kexec+0x19c>
    if (readi(ip, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    800053e4:	2d01                	sext.w	s10,s10
    800053e6:	03800713          	li	a4,56
    800053ea:	86ea                	mv	a3,s10
    800053ec:	e1840613          	addi	a2,s0,-488
    800053f0:	4581                	li	a1,0
    800053f2:	8552                	mv	a0,s4
    800053f4:	d15fe0ef          	jal	80004108 <readi>
    800053f8:	03800793          	li	a5,56
    800053fc:	1cf51463          	bne	a0,a5,800055c4 <kexec+0x300>
    if (ph.type != ELF_PROG_LOAD)
    80005400:	e1842783          	lw	a5,-488(s0)
    80005404:	4705                	li	a4,1
    80005406:	fce798e3          	bne	a5,a4,800053d6 <kexec+0x112>
    if (ph.memsz < ph.filesz)
    8000540a:	e4043483          	ld	s1,-448(s0)
    8000540e:	e3843783          	ld	a5,-456(s0)
    80005412:	1af4ed63          	bltu	s1,a5,800055cc <kexec+0x308>
    if (ph.vaddr + ph.memsz < ph.vaddr)
    80005416:	e2843783          	ld	a5,-472(s0)
    8000541a:	94be                	add	s1,s1,a5
    8000541c:	1af4ec63          	bltu	s1,a5,800055d4 <kexec+0x310>
    if (ph.vaddr % PGSIZE != 0)
    80005420:	df043703          	ld	a4,-528(s0)
    80005424:	8ff9                	and	a5,a5,a4
    80005426:	1a079b63          	bnez	a5,800055dc <kexec+0x318>
    if ((sz1 = uvmalloc(pagetable, sz, ph.vaddr + ph.memsz,
    8000542a:	e1c42503          	lw	a0,-484(s0)
    8000542e:	e7dff0ef          	jal	800052aa <flags2perm>
    80005432:	86aa                	mv	a3,a0
    80005434:	8626                	mv	a2,s1
    80005436:	85ca                	mv	a1,s2
    80005438:	855a                	mv	a0,s6
    8000543a:	99efc0ef          	jal	800015d8 <uvmalloc>
    8000543e:	e0a43423          	sd	a0,-504(s0)
    80005442:	1a050163          	beqz	a0,800055e4 <kexec+0x320>
    if (loadseg(pagetable, ph.vaddr, ip, ph.off, ph.filesz) < 0)
    80005446:	e2843b83          	ld	s7,-472(s0)
    8000544a:	e2042c03          	lw	s8,-480(s0)
    8000544e:	e3842983          	lw	s3,-456(s0)
  for (i = 0; i < sz; i += PGSIZE) {
    80005452:	00098463          	beqz	s3,8000545a <kexec+0x196>
    80005456:	4901                	li	s2,0
    80005458:	bfa1                	j	800053b0 <kexec+0xec>
    sz = sz1;
    8000545a:	e0843903          	ld	s2,-504(s0)
    8000545e:	bfa5                	j	800053d6 <kexec+0x112>
    80005460:	7dba                	ld	s11,424(sp)
  iunlockput(ip);
    80005462:	8552                	mv	a0,s4
    80005464:	b1ffe0ef          	jal	80003f82 <iunlockput>
  end_op();
    80005468:	b96ff0ef          	jal	800047fe <end_op>
  p = myproc();
    8000546c:	8a1fc0ef          	jal	80001d0c <myproc>
    80005470:	89aa                	mv	s3,a0
  uint64 oldsz = p->sz;
    80005472:	04853a03          	ld	s4,72(a0)
  sz = PGROUNDUP(sz);
    80005476:	6b85                	lui	s7,0x1
    80005478:	1bfd                	addi	s7,s7,-1 # fff <_entry-0x7ffff001>
    8000547a:	9bca                	add	s7,s7,s2
    8000547c:	77fd                	lui	a5,0xfffff
    8000547e:	00fbfbb3          	and	s7,s7,a5
  if ((sz1 = uvmalloc(pagetable, sz, sz + (USERSTACK + 1) * PGSIZE, PTE_W)) ==
    80005482:	4691                	li	a3,4
    80005484:	6609                	lui	a2,0x2
    80005486:	965e                	add	a2,a2,s7
    80005488:	85de                	mv	a1,s7
    8000548a:	855a                	mv	a0,s6
    8000548c:	94cfc0ef          	jal	800015d8 <uvmalloc>
    80005490:	e0a43423          	sd	a0,-504(s0)
    80005494:	e519                	bnez	a0,800054a2 <kexec+0x1de>
  if (pagetable)
    80005496:	e1743423          	sd	s7,-504(s0)
    8000549a:	4a01                	li	s4,0
    8000549c:	aaa9                	j	800055f6 <kexec+0x332>
  uint64 argc, sz = 0, sp, ustack[MAXARG], stackbase;
    8000549e:	4901                	li	s2,0
    800054a0:	b7c9                	j	80005462 <kexec+0x19e>
  uvmclear(pagetable, sz - (USERSTACK + 1) * PGSIZE);
    800054a2:	75f9                	lui	a1,0xffffe
    800054a4:	8baa                	mv	s7,a0
    800054a6:	95aa                	add	a1,a1,a0
    800054a8:	855a                	mv	a0,s6
    800054aa:	b04fc0ef          	jal	800017ae <uvmclear>
  stackbase = sp - USERSTACK * PGSIZE;
    800054ae:	7afd                	lui	s5,0xfffff
    800054b0:	9ade                	add	s5,s5,s7
  for (argc = 0; argv[argc]; argc++) {
    800054b2:	e0043783          	ld	a5,-512(s0)
    800054b6:	6388                	ld	a0,0(a5)
    800054b8:	c15d                	beqz	a0,8000555e <kexec+0x29a>
    800054ba:	e9040913          	addi	s2,s0,-368
    800054be:	4481                	li	s1,0
    sp -= strlen(argv[argc]) + 1;
    800054c0:	947fb0ef          	jal	80000e06 <strlen>
    800054c4:	0015079b          	addiw	a5,a0,1
    800054c8:	40fb87b3          	sub	a5,s7,a5
    sp -= sp % 16; // riscv sp must be 16-byte aligned
    800054cc:	ff07fb93          	andi	s7,a5,-16
    if (sp < stackbase)
    800054d0:	115bee63          	bltu	s7,s5,800055ec <kexec+0x328>
    if (copyout(pagetable, sz, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
    800054d4:	e0043c83          	ld	s9,-512(s0)
    800054d8:	000cbc03          	ld	s8,0(s9)
    800054dc:	8562                	mv	a0,s8
    800054de:	929fb0ef          	jal	80000e06 <strlen>
    800054e2:	0015071b          	addiw	a4,a0,1
    800054e6:	86e2                	mv	a3,s8
    800054e8:	865e                	mv	a2,s7
    800054ea:	e0843583          	ld	a1,-504(s0)
    800054ee:	855a                	mv	a0,s6
    800054f0:	b84fc0ef          	jal	80001874 <copyout>
    800054f4:	0e054e63          	bltz	a0,800055f0 <kexec+0x32c>
    ustack[argc] = sp;
    800054f8:	01793023          	sd	s7,0(s2)
  for (argc = 0; argv[argc]; argc++) {
    800054fc:	0485                	addi	s1,s1,1
    800054fe:	008c8793          	addi	a5,s9,8
    80005502:	e0f43023          	sd	a5,-512(s0)
    80005506:	008cb503          	ld	a0,8(s9)
    8000550a:	0921                	addi	s2,s2,8
    8000550c:	f955                	bnez	a0,800054c0 <kexec+0x1fc>
  ustack[argc] = 0;
    8000550e:	00349793          	slli	a5,s1,0x3
    80005512:	f9078793          	addi	a5,a5,-112 # ffffffffffffef90 <end+0xffffffff7ffd9cd0>
    80005516:	97a2                	add	a5,a5,s0
    80005518:	f007b023          	sd	zero,-256(a5)
  sp -= (argc + 1) * sizeof(uint64);
    8000551c:	00148713          	addi	a4,s1,1
    80005520:	070e                	slli	a4,a4,0x3
    80005522:	40eb8933          	sub	s2,s7,a4
  sp -= sp % 16;
    80005526:	ff097913          	andi	s2,s2,-16
  sz = sz1;
    8000552a:	e0843583          	ld	a1,-504(s0)
    8000552e:	8bae                	mv	s7,a1
  if (sp < stackbase)
    80005530:	f75963e3          	bltu	s2,s5,80005496 <kexec+0x1d2>
  if (copyout(pagetable, sz, sp, (char *)ustack, (argc + 1) * sizeof(uint64)) <
    80005534:	e9040693          	addi	a3,s0,-368
    80005538:	864a                	mv	a2,s2
    8000553a:	855a                	mv	a0,s6
    8000553c:	b38fc0ef          	jal	80001874 <copyout>
    80005540:	0e054663          	bltz	a0,8000562c <kexec+0x368>
  p->trapframe->a1 = sp;
    80005544:	0589b783          	ld	a5,88(s3)
    80005548:	0727bc23          	sd	s2,120(a5)
  for (last = s = path; *s; s++)
    8000554c:	df843783          	ld	a5,-520(s0)
    80005550:	0007c703          	lbu	a4,0(a5)
    80005554:	c315                	beqz	a4,80005578 <kexec+0x2b4>
    80005556:	0785                	addi	a5,a5,1
    if (*s == '/')
    80005558:	02f00693          	li	a3,47
    8000555c:	a809                	j	8000556e <kexec+0x2aa>
  sp = sz;
    8000555e:	e0843b83          	ld	s7,-504(s0)
  for (argc = 0; argv[argc]; argc++) {
    80005562:	4481                	li	s1,0
    80005564:	b76d                	j	8000550e <kexec+0x24a>
  for (last = s = path; *s; s++)
    80005566:	0785                	addi	a5,a5,1
    80005568:	fff7c703          	lbu	a4,-1(a5)
    8000556c:	c711                	beqz	a4,80005578 <kexec+0x2b4>
    if (*s == '/')
    8000556e:	fed71ce3          	bne	a4,a3,80005566 <kexec+0x2a2>
      last = s + 1;
    80005572:	def43c23          	sd	a5,-520(s0)
    80005576:	bfc5                	j	80005566 <kexec+0x2a2>
  safestrcpy(p->name, last, sizeof(p->name));
    80005578:	4641                	li	a2,16
    8000557a:	df843583          	ld	a1,-520(s0)
    8000557e:	17098513          	addi	a0,s3,368
    80005582:	853fb0ef          	jal	80000dd4 <safestrcpy>
  oldpagetable = p->pagetable;
    80005586:	0509b503          	ld	a0,80(s3)
  p->pagetable = pagetable;
    8000558a:	0569b823          	sd	s6,80(s3)
  p->sz = sz;
    8000558e:	e0843783          	ld	a5,-504(s0)
    80005592:	04f9b423          	sd	a5,72(s3)
  p->trapframe->epc = elf.entry; // initial program counter = ulib.c:start()
    80005596:	0589b783          	ld	a5,88(s3)
    8000559a:	e6843703          	ld	a4,-408(s0)
    8000559e:	ef98                	sd	a4,24(a5)
  p->trapframe->sp = sp;         // initial stack pointer
    800055a0:	0589b783          	ld	a5,88(s3)
    800055a4:	0327b823          	sd	s2,48(a5)
  proc_freepagetable(oldpagetable, oldsz);
    800055a8:	85d2                	mv	a1,s4
    800055aa:	8e9fc0ef          	jal	80001e92 <proc_freepagetable>
  return argc; // this ends up in a0, the first argument to main(argc, argv)
    800055ae:	0004851b          	sext.w	a0,s1
    800055b2:	79be                	ld	s3,488(sp)
    800055b4:	7a1e                	ld	s4,480(sp)
    800055b6:	6afe                	ld	s5,472(sp)
    800055b8:	6b5e                	ld	s6,464(sp)
    800055ba:	6bbe                	ld	s7,456(sp)
    800055bc:	6c1e                	ld	s8,448(sp)
    800055be:	7cfa                	ld	s9,440(sp)
    800055c0:	7d5a                	ld	s10,432(sp)
    800055c2:	bb85                	j	80005332 <kexec+0x6e>
    800055c4:	e1243423          	sd	s2,-504(s0)
    800055c8:	7dba                	ld	s11,424(sp)
    800055ca:	a035                	j	800055f6 <kexec+0x332>
    800055cc:	e1243423          	sd	s2,-504(s0)
    800055d0:	7dba                	ld	s11,424(sp)
    800055d2:	a015                	j	800055f6 <kexec+0x332>
    800055d4:	e1243423          	sd	s2,-504(s0)
    800055d8:	7dba                	ld	s11,424(sp)
    800055da:	a831                	j	800055f6 <kexec+0x332>
    800055dc:	e1243423          	sd	s2,-504(s0)
    800055e0:	7dba                	ld	s11,424(sp)
    800055e2:	a811                	j	800055f6 <kexec+0x332>
    800055e4:	e1243423          	sd	s2,-504(s0)
    800055e8:	7dba                	ld	s11,424(sp)
    800055ea:	a031                	j	800055f6 <kexec+0x332>
  ip = 0;
    800055ec:	4a01                	li	s4,0
    800055ee:	a021                	j	800055f6 <kexec+0x332>
    800055f0:	4a01                	li	s4,0
  if (pagetable)
    800055f2:	a011                	j	800055f6 <kexec+0x332>
    800055f4:	7dba                	ld	s11,424(sp)
    proc_freepagetable(pagetable, sz);
    800055f6:	e0843583          	ld	a1,-504(s0)
    800055fa:	855a                	mv	a0,s6
    800055fc:	897fc0ef          	jal	80001e92 <proc_freepagetable>
  return -1;
    80005600:	557d                	li	a0,-1
  if (ip) {
    80005602:	000a1b63          	bnez	s4,80005618 <kexec+0x354>
    80005606:	79be                	ld	s3,488(sp)
    80005608:	7a1e                	ld	s4,480(sp)
    8000560a:	6afe                	ld	s5,472(sp)
    8000560c:	6b5e                	ld	s6,464(sp)
    8000560e:	6bbe                	ld	s7,456(sp)
    80005610:	6c1e                	ld	s8,448(sp)
    80005612:	7cfa                	ld	s9,440(sp)
    80005614:	7d5a                	ld	s10,432(sp)
    80005616:	bb31                	j	80005332 <kexec+0x6e>
    80005618:	79be                	ld	s3,488(sp)
    8000561a:	6afe                	ld	s5,472(sp)
    8000561c:	6b5e                	ld	s6,464(sp)
    8000561e:	6bbe                	ld	s7,456(sp)
    80005620:	6c1e                	ld	s8,448(sp)
    80005622:	7cfa                	ld	s9,440(sp)
    80005624:	7d5a                	ld	s10,432(sp)
    80005626:	b9fd                	j	80005324 <kexec+0x60>
    80005628:	6b5e                	ld	s6,464(sp)
    8000562a:	b9ed                	j	80005324 <kexec+0x60>
  sz = sz1;
    8000562c:	e0843b83          	ld	s7,-504(s0)
    80005630:	b59d                	j	80005496 <kexec+0x1d2>

0000000080005632 <argfd>:

// Fetch the nth word-sized system call argument as a file descriptor
// and return both the descriptor and the corresponding struct file.
static int
argfd(int n, int *pfd, struct file **pf)
{
    80005632:	7179                	addi	sp,sp,-48
    80005634:	f406                	sd	ra,40(sp)
    80005636:	f022                	sd	s0,32(sp)
    80005638:	ec26                	sd	s1,24(sp)
    8000563a:	e84a                	sd	s2,16(sp)
    8000563c:	1800                	addi	s0,sp,48
    8000563e:	892e                	mv	s2,a1
    80005640:	84b2                	mv	s1,a2
  int fd;
  struct file *f;

  argint(n, &fd);
    80005642:	fdc40593          	addi	a1,s0,-36
    80005646:	a0ffd0ef          	jal	80003054 <argint>
  if (fd < 0 || fd >= NOFILE || (f = myproc()->ofile[fd]) == 0)
    8000564a:	fdc42703          	lw	a4,-36(s0)
    8000564e:	47bd                	li	a5,15
    80005650:	02e7e963          	bltu	a5,a4,80005682 <argfd+0x50>
    80005654:	eb8fc0ef          	jal	80001d0c <myproc>
    80005658:	fdc42703          	lw	a4,-36(s0)
    8000565c:	01a70793          	addi	a5,a4,26
    80005660:	078e                	slli	a5,a5,0x3
    80005662:	953e                	add	a0,a0,a5
    80005664:	611c                	ld	a5,0(a0)
    80005666:	c385                	beqz	a5,80005686 <argfd+0x54>
    return -1;
  if (pfd)
    80005668:	00090463          	beqz	s2,80005670 <argfd+0x3e>
    *pfd = fd;
    8000566c:	00e92023          	sw	a4,0(s2)
  if (pf)
    *pf = f;
  return 0;
    80005670:	4501                	li	a0,0
  if (pf)
    80005672:	c091                	beqz	s1,80005676 <argfd+0x44>
    *pf = f;
    80005674:	e09c                	sd	a5,0(s1)
}
    80005676:	70a2                	ld	ra,40(sp)
    80005678:	7402                	ld	s0,32(sp)
    8000567a:	64e2                	ld	s1,24(sp)
    8000567c:	6942                	ld	s2,16(sp)
    8000567e:	6145                	addi	sp,sp,48
    80005680:	8082                	ret
    return -1;
    80005682:	557d                	li	a0,-1
    80005684:	bfcd                	j	80005676 <argfd+0x44>
    80005686:	557d                	li	a0,-1
    80005688:	b7fd                	j	80005676 <argfd+0x44>

000000008000568a <fdalloc>:

// Allocate a file descriptor for the given file.
// Takes over file reference from caller on success.
static int
fdalloc(struct file *f)
{
    8000568a:	1101                	addi	sp,sp,-32
    8000568c:	ec06                	sd	ra,24(sp)
    8000568e:	e822                	sd	s0,16(sp)
    80005690:	e426                	sd	s1,8(sp)
    80005692:	1000                	addi	s0,sp,32
    80005694:	84aa                	mv	s1,a0
  int fd;
  struct proc *p = myproc();
    80005696:	e76fc0ef          	jal	80001d0c <myproc>
    8000569a:	862a                	mv	a2,a0

  for (fd = 0; fd < NOFILE; fd++) {
    8000569c:	0d050793          	addi	a5,a0,208
    800056a0:	4501                	li	a0,0
    800056a2:	46c1                	li	a3,16
    if (p->ofile[fd] == 0) {
    800056a4:	6398                	ld	a4,0(a5)
    800056a6:	cb19                	beqz	a4,800056bc <fdalloc+0x32>
  for (fd = 0; fd < NOFILE; fd++) {
    800056a8:	2505                	addiw	a0,a0,1
    800056aa:	07a1                	addi	a5,a5,8
    800056ac:	fed51ce3          	bne	a0,a3,800056a4 <fdalloc+0x1a>
      p->ofile[fd] = f;
      return fd;
    }
  }
  return -1;
    800056b0:	557d                	li	a0,-1
}
    800056b2:	60e2                	ld	ra,24(sp)
    800056b4:	6442                	ld	s0,16(sp)
    800056b6:	64a2                	ld	s1,8(sp)
    800056b8:	6105                	addi	sp,sp,32
    800056ba:	8082                	ret
      p->ofile[fd] = f;
    800056bc:	01a50793          	addi	a5,a0,26
    800056c0:	078e                	slli	a5,a5,0x3
    800056c2:	963e                	add	a2,a2,a5
    800056c4:	e204                	sd	s1,0(a2)
      return fd;
    800056c6:	b7f5                	j	800056b2 <fdalloc+0x28>

00000000800056c8 <create>:
  return -1;
}

static struct inode *
create(char *path, short type, short major, short minor)
{
    800056c8:	715d                	addi	sp,sp,-80
    800056ca:	e486                	sd	ra,72(sp)
    800056cc:	e0a2                	sd	s0,64(sp)
    800056ce:	fc26                	sd	s1,56(sp)
    800056d0:	f84a                	sd	s2,48(sp)
    800056d2:	f44e                	sd	s3,40(sp)
    800056d4:	f052                	sd	s4,32(sp)
    800056d6:	ec56                	sd	s5,24(sp)
    800056d8:	0880                	addi	s0,sp,80
    800056da:	892e                	mv	s2,a1
    800056dc:	89b2                	mv	s3,a2
    800056de:	8a36                	mv	s4,a3
  struct inode *ip, *dp;
  char name[DIRSIZ];

  if ((dp = nameiparent(path, name)) == 0)
    800056e0:	fb040593          	addi	a1,s0,-80
    800056e4:	edbfe0ef          	jal	800045be <nameiparent>
    800056e8:	8aaa                	mv	s5,a0
    800056ea:	cd45                	beqz	a0,800057a2 <create+0xda>
    return 0;

  ilock(dp);
    800056ec:	e44fe0ef          	jal	80003d30 <ilock>

  if (dp->nlink == 0) {
    800056f0:	04aa9783          	lh	a5,74(s5) # fffffffffffff04a <end+0xffffffff7ffd9d8a>
    800056f4:	cf8d                	beqz	a5,8000572e <create+0x66>
    iunlockput(dp);
    return 0;
  }

  // a new directory's ".." would push dp->nlink past its maximum
  if (type == T_DIR && dp->nlink >= NLINK_MAX) {
    800056f6:	4705                	li	a4,1
    800056f8:	04e91563          	bne	s2,a4,80005742 <create+0x7a>
    800056fc:	6721                	lui	a4,0x8
    800056fe:	177d                	addi	a4,a4,-1 # 7fff <_entry-0x7fff8001>
    80005700:	02e78c63          	beq	a5,a4,80005738 <create+0x70>
    iunlockput(dp);
    return 0;
  }

  if ((ip = dirlookup(dp, name, 0)) != 0) {
    80005704:	4601                	li	a2,0
    80005706:	fb040593          	addi	a1,s0,-80
    8000570a:	8556                	mv	a0,s5
    8000570c:	c23fe0ef          	jal	8000432e <dirlookup>
    80005710:	84aa                	mv	s1,a0
    80005712:	e951                	bnez	a0,800057a6 <create+0xde>
      return ip;
    iunlockput(ip);
    return 0;
  }

  if ((ip = ialloc(dp->dev, type)) == 0) {
    80005714:	85ca                	mv	a1,s2
    80005716:	000aa503          	lw	a0,0(s5)
    8000571a:	ca6fe0ef          	jal	80003bc0 <ialloc>
    8000571e:	84aa                	mv	s1,a0
    80005720:	0c051e63          	bnez	a0,800057fc <create+0x134>
    iunlockput(dp);
    80005724:	8556                	mv	a0,s5
    80005726:	85dfe0ef          	jal	80003f82 <iunlockput>
    return 0;
    8000572a:	4481                	li	s1,0
    8000572c:	a0a1                	j	80005774 <create+0xac>
    iunlockput(dp);
    8000572e:	8556                	mv	a0,s5
    80005730:	853fe0ef          	jal	80003f82 <iunlockput>
    return 0;
    80005734:	4481                	li	s1,0
    80005736:	a83d                	j	80005774 <create+0xac>
    iunlockput(dp);
    80005738:	8556                	mv	a0,s5
    8000573a:	849fe0ef          	jal	80003f82 <iunlockput>
    return 0;
    8000573e:	4481                	li	s1,0
    80005740:	a815                	j	80005774 <create+0xac>
  if ((ip = dirlookup(dp, name, 0)) != 0) {
    80005742:	4601                	li	a2,0
    80005744:	fb040593          	addi	a1,s0,-80
    80005748:	8556                	mv	a0,s5
    8000574a:	be5fe0ef          	jal	8000432e <dirlookup>
    8000574e:	84aa                	mv	s1,a0
    80005750:	c535                	beqz	a0,800057bc <create+0xf4>
    iunlockput(dp);
    80005752:	8556                	mv	a0,s5
    80005754:	82ffe0ef          	jal	80003f82 <iunlockput>
    ilock(ip);
    80005758:	8526                	mv	a0,s1
    8000575a:	dd6fe0ef          	jal	80003d30 <ilock>
    if (type == T_FILE && (ip->type == T_FILE || ip->type == T_DEVICE))
    8000575e:	4789                	li	a5,2
    80005760:	04f91963          	bne	s2,a5,800057b2 <create+0xea>
    80005764:	0444d783          	lhu	a5,68(s1)
    80005768:	37f9                	addiw	a5,a5,-2
    8000576a:	17c2                	slli	a5,a5,0x30
    8000576c:	93c1                	srli	a5,a5,0x30
    8000576e:	4705                	li	a4,1
    80005770:	04f76163          	bltu	a4,a5,800057b2 <create+0xea>
  ip->nlink = 0;
  iupdate(ip);
  iunlockput(ip);
  iunlockput(dp);
  return 0;
}
    80005774:	8526                	mv	a0,s1
    80005776:	60a6                	ld	ra,72(sp)
    80005778:	6406                	ld	s0,64(sp)
    8000577a:	74e2                	ld	s1,56(sp)
    8000577c:	7942                	ld	s2,48(sp)
    8000577e:	79a2                	ld	s3,40(sp)
    80005780:	7a02                	ld	s4,32(sp)
    80005782:	6ae2                	ld	s5,24(sp)
    80005784:	6161                	addi	sp,sp,80
    80005786:	8082                	ret
  ip->nlink = 0;
    80005788:	04049523          	sh	zero,74(s1)
  iupdate(ip);
    8000578c:	8526                	mv	a0,s1
    8000578e:	ceefe0ef          	jal	80003c7c <iupdate>
  iunlockput(ip);
    80005792:	8526                	mv	a0,s1
    80005794:	feefe0ef          	jal	80003f82 <iunlockput>
  iunlockput(dp);
    80005798:	8556                	mv	a0,s5
    8000579a:	fe8fe0ef          	jal	80003f82 <iunlockput>
  return 0;
    8000579e:	4481                	li	s1,0
    800057a0:	bfd1                	j	80005774 <create+0xac>
    return 0;
    800057a2:	84aa                	mv	s1,a0
    800057a4:	bfc1                	j	80005774 <create+0xac>
    iunlockput(dp);
    800057a6:	8556                	mv	a0,s5
    800057a8:	fdafe0ef          	jal	80003f82 <iunlockput>
    ilock(ip);
    800057ac:	8526                	mv	a0,s1
    800057ae:	d82fe0ef          	jal	80003d30 <ilock>
    iunlockput(ip);
    800057b2:	8526                	mv	a0,s1
    800057b4:	fcefe0ef          	jal	80003f82 <iunlockput>
    return 0;
    800057b8:	4481                	li	s1,0
    800057ba:	bf6d                	j	80005774 <create+0xac>
  if ((ip = ialloc(dp->dev, type)) == 0) {
    800057bc:	85ca                	mv	a1,s2
    800057be:	000aa503          	lw	a0,0(s5)
    800057c2:	bfefe0ef          	jal	80003bc0 <ialloc>
    800057c6:	84aa                	mv	s1,a0
    800057c8:	dd31                	beqz	a0,80005724 <create+0x5c>
  ilock(ip);
    800057ca:	8526                	mv	a0,s1
    800057cc:	d64fe0ef          	jal	80003d30 <ilock>
  ip->major = major;
    800057d0:	05349323          	sh	s3,70(s1)
  ip->minor = minor;
    800057d4:	05449423          	sh	s4,72(s1)
  ip->nlink = 1;
    800057d8:	4785                	li	a5,1
    800057da:	04f49523          	sh	a5,74(s1)
  iupdate(ip);
    800057de:	8526                	mv	a0,s1
    800057e0:	c9cfe0ef          	jal	80003c7c <iupdate>
  if (dirlink(dp, name, ip->inum) < 0)
    800057e4:	40d0                	lw	a2,4(s1)
    800057e6:	fb040593          	addi	a1,s0,-80
    800057ea:	8556                	mv	a0,s5
    800057ec:	d1ffe0ef          	jal	8000450a <dirlink>
    800057f0:	f8054ce3          	bltz	a0,80005788 <create+0xc0>
  iunlockput(dp);
    800057f4:	8556                	mv	a0,s5
    800057f6:	f8cfe0ef          	jal	80003f82 <iunlockput>
  return ip;
    800057fa:	bfad                	j	80005774 <create+0xac>
  ilock(ip);
    800057fc:	8526                	mv	a0,s1
    800057fe:	d32fe0ef          	jal	80003d30 <ilock>
  ip->major = major;
    80005802:	05349323          	sh	s3,70(s1)
  ip->minor = minor;
    80005806:	05449423          	sh	s4,72(s1)
  ip->nlink = 1;
    8000580a:	4785                	li	a5,1
    8000580c:	04f49523          	sh	a5,74(s1)
  iupdate(ip);
    80005810:	8526                	mv	a0,s1
    80005812:	c6afe0ef          	jal	80003c7c <iupdate>
    if (dirlink(ip, ".", ip->inum) < 0 || dirlink(ip, "..", dp->inum) < 0)
    80005816:	40d0                	lw	a2,4(s1)
    80005818:	00003597          	auipc	a1,0x3
    8000581c:	f3858593          	addi	a1,a1,-200 # 80008750 <etext+0x750>
    80005820:	8526                	mv	a0,s1
    80005822:	ce9fe0ef          	jal	8000450a <dirlink>
    80005826:	f60541e3          	bltz	a0,80005788 <create+0xc0>
    8000582a:	004aa603          	lw	a2,4(s5)
    8000582e:	00003597          	auipc	a1,0x3
    80005832:	f1a58593          	addi	a1,a1,-230 # 80008748 <etext+0x748>
    80005836:	8526                	mv	a0,s1
    80005838:	cd3fe0ef          	jal	8000450a <dirlink>
    8000583c:	f40546e3          	bltz	a0,80005788 <create+0xc0>
  if (dirlink(dp, name, ip->inum) < 0)
    80005840:	40d0                	lw	a2,4(s1)
    80005842:	fb040593          	addi	a1,s0,-80
    80005846:	8556                	mv	a0,s5
    80005848:	cc3fe0ef          	jal	8000450a <dirlink>
    8000584c:	f2054ee3          	bltz	a0,80005788 <create+0xc0>
    dp->nlink++; // for ".."
    80005850:	04aad783          	lhu	a5,74(s5)
    80005854:	2785                	addiw	a5,a5,1
    80005856:	04fa9523          	sh	a5,74(s5)
    iupdate(dp);
    8000585a:	8556                	mv	a0,s5
    8000585c:	c20fe0ef          	jal	80003c7c <iupdate>
    80005860:	bf51                	j	800057f4 <create+0x12c>

0000000080005862 <sys_dup>:
{
    80005862:	7179                	addi	sp,sp,-48
    80005864:	f406                	sd	ra,40(sp)
    80005866:	f022                	sd	s0,32(sp)
    80005868:	1800                	addi	s0,sp,48
  if (argfd(0, 0, &f) < 0)
    8000586a:	fd840613          	addi	a2,s0,-40
    8000586e:	4581                	li	a1,0
    80005870:	4501                	li	a0,0
    80005872:	dc1ff0ef          	jal	80005632 <argfd>
    return -1;
    80005876:	57fd                	li	a5,-1
  if (argfd(0, 0, &f) < 0)
    80005878:	02054363          	bltz	a0,8000589e <sys_dup+0x3c>
    8000587c:	ec26                	sd	s1,24(sp)
    8000587e:	e84a                	sd	s2,16(sp)
  if ((fd = fdalloc(f)) < 0)
    80005880:	fd843903          	ld	s2,-40(s0)
    80005884:	854a                	mv	a0,s2
    80005886:	e05ff0ef          	jal	8000568a <fdalloc>
    8000588a:	84aa                	mv	s1,a0
    return -1;
    8000588c:	57fd                	li	a5,-1
  if ((fd = fdalloc(f)) < 0)
    8000588e:	00054d63          	bltz	a0,800058a8 <sys_dup+0x46>
  filedup(f);
    80005892:	854a                	mv	a0,s2
    80005894:	b4aff0ef          	jal	80004bde <filedup>
  return fd;
    80005898:	87a6                	mv	a5,s1
    8000589a:	64e2                	ld	s1,24(sp)
    8000589c:	6942                	ld	s2,16(sp)
}
    8000589e:	853e                	mv	a0,a5
    800058a0:	70a2                	ld	ra,40(sp)
    800058a2:	7402                	ld	s0,32(sp)
    800058a4:	6145                	addi	sp,sp,48
    800058a6:	8082                	ret
    800058a8:	64e2                	ld	s1,24(sp)
    800058aa:	6942                	ld	s2,16(sp)
    800058ac:	bfcd                	j	8000589e <sys_dup+0x3c>

00000000800058ae <sys_read>:
{
    800058ae:	7179                	addi	sp,sp,-48
    800058b0:	f406                	sd	ra,40(sp)
    800058b2:	f022                	sd	s0,32(sp)
    800058b4:	1800                	addi	s0,sp,48
  argaddr(1, &p);
    800058b6:	fd840593          	addi	a1,s0,-40
    800058ba:	4505                	li	a0,1
    800058bc:	fb4fd0ef          	jal	80003070 <argaddr>
  argint(2, &n);
    800058c0:	fe440593          	addi	a1,s0,-28
    800058c4:	4509                	li	a0,2
    800058c6:	f8efd0ef          	jal	80003054 <argint>
  if (argfd(0, 0, &f) < 0)
    800058ca:	fe840613          	addi	a2,s0,-24
    800058ce:	4581                	li	a1,0
    800058d0:	4501                	li	a0,0
    800058d2:	d61ff0ef          	jal	80005632 <argfd>
    800058d6:	87aa                	mv	a5,a0
    return -1;
    800058d8:	557d                	li	a0,-1
  if (argfd(0, 0, &f) < 0)
    800058da:	0007ca63          	bltz	a5,800058ee <sys_read+0x40>
  return fileread(f, p, n);
    800058de:	fe442603          	lw	a2,-28(s0)
    800058e2:	fd843583          	ld	a1,-40(s0)
    800058e6:	fe843503          	ld	a0,-24(s0)
    800058ea:	c5eff0ef          	jal	80004d48 <fileread>
}
    800058ee:	70a2                	ld	ra,40(sp)
    800058f0:	7402                	ld	s0,32(sp)
    800058f2:	6145                	addi	sp,sp,48
    800058f4:	8082                	ret

00000000800058f6 <sys_write>:
{
    800058f6:	7179                	addi	sp,sp,-48
    800058f8:	f406                	sd	ra,40(sp)
    800058fa:	f022                	sd	s0,32(sp)
    800058fc:	1800                	addi	s0,sp,48
  argaddr(1, &p);
    800058fe:	fd840593          	addi	a1,s0,-40
    80005902:	4505                	li	a0,1
    80005904:	f6cfd0ef          	jal	80003070 <argaddr>
  argint(2, &n);
    80005908:	fe440593          	addi	a1,s0,-28
    8000590c:	4509                	li	a0,2
    8000590e:	f46fd0ef          	jal	80003054 <argint>
  if (argfd(0, 0, &f) < 0)
    80005912:	fe840613          	addi	a2,s0,-24
    80005916:	4581                	li	a1,0
    80005918:	4501                	li	a0,0
    8000591a:	d19ff0ef          	jal	80005632 <argfd>
    8000591e:	87aa                	mv	a5,a0
    return -1;
    80005920:	557d                	li	a0,-1
  if (argfd(0, 0, &f) < 0)
    80005922:	0007ca63          	bltz	a5,80005936 <sys_write+0x40>
  return filewrite(f, p, n);
    80005926:	fe442603          	lw	a2,-28(s0)
    8000592a:	fd843583          	ld	a1,-40(s0)
    8000592e:	fe843503          	ld	a0,-24(s0)
    80005932:	ce0ff0ef          	jal	80004e12 <filewrite>
}
    80005936:	70a2                	ld	ra,40(sp)
    80005938:	7402                	ld	s0,32(sp)
    8000593a:	6145                	addi	sp,sp,48
    8000593c:	8082                	ret

000000008000593e <sys_close>:
{
    8000593e:	1101                	addi	sp,sp,-32
    80005940:	ec06                	sd	ra,24(sp)
    80005942:	e822                	sd	s0,16(sp)
    80005944:	1000                	addi	s0,sp,32
  if (argfd(0, &fd, &f) < 0)
    80005946:	fe040613          	addi	a2,s0,-32
    8000594a:	fec40593          	addi	a1,s0,-20
    8000594e:	4501                	li	a0,0
    80005950:	ce3ff0ef          	jal	80005632 <argfd>
    return -1;
    80005954:	57fd                	li	a5,-1
  if (argfd(0, &fd, &f) < 0)
    80005956:	02054063          	bltz	a0,80005976 <sys_close+0x38>
  myproc()->ofile[fd] = 0;
    8000595a:	bb2fc0ef          	jal	80001d0c <myproc>
    8000595e:	fec42783          	lw	a5,-20(s0)
    80005962:	07e9                	addi	a5,a5,26
    80005964:	078e                	slli	a5,a5,0x3
    80005966:	953e                	add	a0,a0,a5
    80005968:	00053023          	sd	zero,0(a0)
  fileclose(f);
    8000596c:	fe043503          	ld	a0,-32(s0)
    80005970:	ab4ff0ef          	jal	80004c24 <fileclose>
  return 0;
    80005974:	4781                	li	a5,0
}
    80005976:	853e                	mv	a0,a5
    80005978:	60e2                	ld	ra,24(sp)
    8000597a:	6442                	ld	s0,16(sp)
    8000597c:	6105                	addi	sp,sp,32
    8000597e:	8082                	ret

0000000080005980 <sys_fstat>:
{
    80005980:	1101                	addi	sp,sp,-32
    80005982:	ec06                	sd	ra,24(sp)
    80005984:	e822                	sd	s0,16(sp)
    80005986:	1000                	addi	s0,sp,32
  argaddr(1, &st);
    80005988:	fe040593          	addi	a1,s0,-32
    8000598c:	4505                	li	a0,1
    8000598e:	ee2fd0ef          	jal	80003070 <argaddr>
  if (argfd(0, 0, &f) < 0)
    80005992:	fe840613          	addi	a2,s0,-24
    80005996:	4581                	li	a1,0
    80005998:	4501                	li	a0,0
    8000599a:	c99ff0ef          	jal	80005632 <argfd>
    8000599e:	87aa                	mv	a5,a0
    return -1;
    800059a0:	557d                	li	a0,-1
  if (argfd(0, 0, &f) < 0)
    800059a2:	0007c863          	bltz	a5,800059b2 <sys_fstat+0x32>
  return filestat(f, st);
    800059a6:	fe043583          	ld	a1,-32(s0)
    800059aa:	fe843503          	ld	a0,-24(s0)
    800059ae:	b38ff0ef          	jal	80004ce6 <filestat>
}
    800059b2:	60e2                	ld	ra,24(sp)
    800059b4:	6442                	ld	s0,16(sp)
    800059b6:	6105                	addi	sp,sp,32
    800059b8:	8082                	ret

00000000800059ba <sys_link>:
{
    800059ba:	7169                	addi	sp,sp,-304
    800059bc:	f606                	sd	ra,296(sp)
    800059be:	f222                	sd	s0,288(sp)
    800059c0:	1a00                	addi	s0,sp,304
  if (argstr(0, old, MAXPATH) < 0 || argstr(1, new, MAXPATH) < 0)
    800059c2:	08000613          	li	a2,128
    800059c6:	ed040593          	addi	a1,s0,-304
    800059ca:	4501                	li	a0,0
    800059cc:	ec0fd0ef          	jal	8000308c <argstr>
    return -1;
    800059d0:	57fd                	li	a5,-1
  if (argstr(0, old, MAXPATH) < 0 || argstr(1, new, MAXPATH) < 0)
    800059d2:	10054163          	bltz	a0,80005ad4 <sys_link+0x11a>
    800059d6:	08000613          	li	a2,128
    800059da:	f5040593          	addi	a1,s0,-176
    800059de:	4505                	li	a0,1
    800059e0:	eacfd0ef          	jal	8000308c <argstr>
    return -1;
    800059e4:	57fd                	li	a5,-1
  if (argstr(0, old, MAXPATH) < 0 || argstr(1, new, MAXPATH) < 0)
    800059e6:	0e054763          	bltz	a0,80005ad4 <sys_link+0x11a>
    800059ea:	ee26                	sd	s1,280(sp)
  begin_op();
    800059ec:	d8dfe0ef          	jal	80004778 <begin_op>
  if ((ip = namei(old)) == 0) {
    800059f0:	ed040513          	addi	a0,s0,-304
    800059f4:	bb1fe0ef          	jal	800045a4 <namei>
    800059f8:	84aa                	mv	s1,a0
    800059fa:	cd35                	beqz	a0,80005a76 <sys_link+0xbc>
  ilock(ip);
    800059fc:	b34fe0ef          	jal	80003d30 <ilock>
  if (ip->type == T_DIR) {
    80005a00:	04449703          	lh	a4,68(s1)
    80005a04:	4785                	li	a5,1
    80005a06:	06f70d63          	beq	a4,a5,80005a80 <sys_link+0xc6>
  if (ip->nlink >= NLINK_MAX) {
    80005a0a:	04a49783          	lh	a5,74(s1)
    80005a0e:	6721                	lui	a4,0x8
    80005a10:	177d                	addi	a4,a4,-1 # 7fff <_entry-0x7fff8001>
    80005a12:	06e78f63          	beq	a5,a4,80005a90 <sys_link+0xd6>
    80005a16:	ea4a                	sd	s2,272(sp)
  ip->nlink++;
    80005a18:	2785                	addiw	a5,a5,1
    80005a1a:	04f49523          	sh	a5,74(s1)
  iupdate(ip);
    80005a1e:	8526                	mv	a0,s1
    80005a20:	a5cfe0ef          	jal	80003c7c <iupdate>
  iunlock(ip);
    80005a24:	8526                	mv	a0,s1
    80005a26:	bb8fe0ef          	jal	80003dde <iunlock>
  if ((dp = nameiparent(new, name)) == 0)
    80005a2a:	fd040593          	addi	a1,s0,-48
    80005a2e:	f5040513          	addi	a0,s0,-176
    80005a32:	b8dfe0ef          	jal	800045be <nameiparent>
    80005a36:	892a                	mv	s2,a0
    80005a38:	c93d                	beqz	a0,80005aae <sys_link+0xf4>
  ilock(dp);
    80005a3a:	af6fe0ef          	jal	80003d30 <ilock>
  if (dp->nlink == 0) {
    80005a3e:	04a91783          	lh	a5,74(s2)
    80005a42:	cfb9                	beqz	a5,80005aa0 <sys_link+0xe6>
  if (dp->dev != ip->dev || dirlink(dp, name, ip->inum) < 0) {
    80005a44:	00092703          	lw	a4,0(s2)
    80005a48:	409c                	lw	a5,0(s1)
    80005a4a:	04f71f63          	bne	a4,a5,80005aa8 <sys_link+0xee>
    80005a4e:	40d0                	lw	a2,4(s1)
    80005a50:	fd040593          	addi	a1,s0,-48
    80005a54:	854a                	mv	a0,s2
    80005a56:	ab5fe0ef          	jal	8000450a <dirlink>
    80005a5a:	04054763          	bltz	a0,80005aa8 <sys_link+0xee>
  iunlockput(dp);
    80005a5e:	854a                	mv	a0,s2
    80005a60:	d22fe0ef          	jal	80003f82 <iunlockput>
  iput(ip);
    80005a64:	8526                	mv	a0,s1
    80005a66:	c4cfe0ef          	jal	80003eb2 <iput>
  end_op();
    80005a6a:	d95fe0ef          	jal	800047fe <end_op>
  return 0;
    80005a6e:	4781                	li	a5,0
    80005a70:	64f2                	ld	s1,280(sp)
    80005a72:	6952                	ld	s2,272(sp)
    80005a74:	a085                	j	80005ad4 <sys_link+0x11a>
    end_op();
    80005a76:	d89fe0ef          	jal	800047fe <end_op>
    return -1;
    80005a7a:	57fd                	li	a5,-1
    80005a7c:	64f2                	ld	s1,280(sp)
    80005a7e:	a899                	j	80005ad4 <sys_link+0x11a>
    iunlockput(ip);
    80005a80:	8526                	mv	a0,s1
    80005a82:	d00fe0ef          	jal	80003f82 <iunlockput>
    end_op();
    80005a86:	d79fe0ef          	jal	800047fe <end_op>
    return -1;
    80005a8a:	57fd                	li	a5,-1
    80005a8c:	64f2                	ld	s1,280(sp)
    80005a8e:	a099                	j	80005ad4 <sys_link+0x11a>
    iunlockput(ip);
    80005a90:	8526                	mv	a0,s1
    80005a92:	cf0fe0ef          	jal	80003f82 <iunlockput>
    end_op();
    80005a96:	d69fe0ef          	jal	800047fe <end_op>
    return -1;
    80005a9a:	57fd                	li	a5,-1
    80005a9c:	64f2                	ld	s1,280(sp)
    80005a9e:	a81d                	j	80005ad4 <sys_link+0x11a>
    iunlockput(dp);
    80005aa0:	854a                	mv	a0,s2
    80005aa2:	ce0fe0ef          	jal	80003f82 <iunlockput>
    goto bad;
    80005aa6:	a021                	j	80005aae <sys_link+0xf4>
    iunlockput(dp);
    80005aa8:	854a                	mv	a0,s2
    80005aaa:	cd8fe0ef          	jal	80003f82 <iunlockput>
  ilock(ip);
    80005aae:	8526                	mv	a0,s1
    80005ab0:	a80fe0ef          	jal	80003d30 <ilock>
  ip->nlink--;
    80005ab4:	04a4d783          	lhu	a5,74(s1)
    80005ab8:	37fd                	addiw	a5,a5,-1
    80005aba:	04f49523          	sh	a5,74(s1)
  iupdate(ip);
    80005abe:	8526                	mv	a0,s1
    80005ac0:	9bcfe0ef          	jal	80003c7c <iupdate>
  iunlockput(ip);
    80005ac4:	8526                	mv	a0,s1
    80005ac6:	cbcfe0ef          	jal	80003f82 <iunlockput>
  end_op();
    80005aca:	d35fe0ef          	jal	800047fe <end_op>
  return -1;
    80005ace:	57fd                	li	a5,-1
    80005ad0:	64f2                	ld	s1,280(sp)
    80005ad2:	6952                	ld	s2,272(sp)
}
    80005ad4:	853e                	mv	a0,a5
    80005ad6:	70b2                	ld	ra,296(sp)
    80005ad8:	7412                	ld	s0,288(sp)
    80005ada:	6155                	addi	sp,sp,304
    80005adc:	8082                	ret

0000000080005ade <sys_unlink>:
{
    80005ade:	7151                	addi	sp,sp,-240
    80005ae0:	f586                	sd	ra,232(sp)
    80005ae2:	f1a2                	sd	s0,224(sp)
    80005ae4:	1980                	addi	s0,sp,240
  if (argstr(0, path, MAXPATH) < 0)
    80005ae6:	08000613          	li	a2,128
    80005aea:	f3040593          	addi	a1,s0,-208
    80005aee:	4501                	li	a0,0
    80005af0:	d9cfd0ef          	jal	8000308c <argstr>
    80005af4:	16054063          	bltz	a0,80005c54 <sys_unlink+0x176>
    80005af8:	eda6                	sd	s1,216(sp)
  begin_op();
    80005afa:	c7ffe0ef          	jal	80004778 <begin_op>
  if ((dp = nameiparent(path, name)) == 0) {
    80005afe:	fb040593          	addi	a1,s0,-80
    80005b02:	f3040513          	addi	a0,s0,-208
    80005b06:	ab9fe0ef          	jal	800045be <nameiparent>
    80005b0a:	84aa                	mv	s1,a0
    80005b0c:	c945                	beqz	a0,80005bbc <sys_unlink+0xde>
  ilock(dp);
    80005b0e:	a22fe0ef          	jal	80003d30 <ilock>
  if (namecmp(name, ".") == 0 || namecmp(name, "..") == 0)
    80005b12:	00003597          	auipc	a1,0x3
    80005b16:	c3e58593          	addi	a1,a1,-962 # 80008750 <etext+0x750>
    80005b1a:	fb040513          	addi	a0,s0,-80
    80005b1e:	ffafe0ef          	jal	80004318 <namecmp>
    80005b22:	10050e63          	beqz	a0,80005c3e <sys_unlink+0x160>
    80005b26:	00003597          	auipc	a1,0x3
    80005b2a:	c2258593          	addi	a1,a1,-990 # 80008748 <etext+0x748>
    80005b2e:	fb040513          	addi	a0,s0,-80
    80005b32:	fe6fe0ef          	jal	80004318 <namecmp>
    80005b36:	10050463          	beqz	a0,80005c3e <sys_unlink+0x160>
    80005b3a:	e9ca                	sd	s2,208(sp)
  if ((ip = dirlookup(dp, name, &off)) == 0)
    80005b3c:	f2c40613          	addi	a2,s0,-212
    80005b40:	fb040593          	addi	a1,s0,-80
    80005b44:	8526                	mv	a0,s1
    80005b46:	fe8fe0ef          	jal	8000432e <dirlookup>
    80005b4a:	892a                	mv	s2,a0
    80005b4c:	0e050863          	beqz	a0,80005c3c <sys_unlink+0x15e>
  ilock(ip);
    80005b50:	9e0fe0ef          	jal	80003d30 <ilock>
  if (ip->nlink < 1)
    80005b54:	04a91783          	lh	a5,74(s2)
    80005b58:	06f05763          	blez	a5,80005bc6 <sys_unlink+0xe8>
  if (ip->type == T_DIR && !isdirempty(ip)) {
    80005b5c:	04491703          	lh	a4,68(s2)
    80005b60:	4785                	li	a5,1
    80005b62:	06f70963          	beq	a4,a5,80005bd4 <sys_unlink+0xf6>
  memset(&de, 0, sizeof(de));
    80005b66:	4641                	li	a2,16
    80005b68:	4581                	li	a1,0
    80005b6a:	fc040513          	addi	a0,s0,-64
    80005b6e:	928fb0ef          	jal	80000c96 <memset>
  if (writei(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    80005b72:	4741                	li	a4,16
    80005b74:	f2c42683          	lw	a3,-212(s0)
    80005b78:	fc040613          	addi	a2,s0,-64
    80005b7c:	4581                	li	a1,0
    80005b7e:	8526                	mv	a0,s1
    80005b80:	e84fe0ef          	jal	80004204 <writei>
    80005b84:	47c1                	li	a5,16
    80005b86:	08f51b63          	bne	a0,a5,80005c1c <sys_unlink+0x13e>
  if (ip->type == T_DIR) {
    80005b8a:	04491703          	lh	a4,68(s2)
    80005b8e:	4785                	li	a5,1
    80005b90:	08f70d63          	beq	a4,a5,80005c2a <sys_unlink+0x14c>
  iunlockput(dp);
    80005b94:	8526                	mv	a0,s1
    80005b96:	becfe0ef          	jal	80003f82 <iunlockput>
  ip->nlink--;
    80005b9a:	04a95783          	lhu	a5,74(s2)
    80005b9e:	37fd                	addiw	a5,a5,-1
    80005ba0:	04f91523          	sh	a5,74(s2)
  iupdate(ip);
    80005ba4:	854a                	mv	a0,s2
    80005ba6:	8d6fe0ef          	jal	80003c7c <iupdate>
  iunlockput(ip);
    80005baa:	854a                	mv	a0,s2
    80005bac:	bd6fe0ef          	jal	80003f82 <iunlockput>
  end_op();
    80005bb0:	c4ffe0ef          	jal	800047fe <end_op>
  return 0;
    80005bb4:	4501                	li	a0,0
    80005bb6:	64ee                	ld	s1,216(sp)
    80005bb8:	694e                	ld	s2,208(sp)
    80005bba:	a849                	j	80005c4c <sys_unlink+0x16e>
    end_op();
    80005bbc:	c43fe0ef          	jal	800047fe <end_op>
    return -1;
    80005bc0:	557d                	li	a0,-1
    80005bc2:	64ee                	ld	s1,216(sp)
    80005bc4:	a061                	j	80005c4c <sys_unlink+0x16e>
    80005bc6:	e5ce                	sd	s3,200(sp)
    panic("unlink: nlink < 1");
    80005bc8:	00003517          	auipc	a0,0x3
    80005bcc:	b9050513          	addi	a0,a0,-1136 # 80008758 <etext+0x758>
    80005bd0:	c21fa0ef          	jal	800007f0 <panic>
  for (off = 2 * sizeof(de); off < dp->size; off += sizeof(de)) {
    80005bd4:	04c92703          	lw	a4,76(s2)
    80005bd8:	02000793          	li	a5,32
    80005bdc:	f8e7f5e3          	bgeu	a5,a4,80005b66 <sys_unlink+0x88>
    80005be0:	e5ce                	sd	s3,200(sp)
    80005be2:	02000993          	li	s3,32
    if (readi(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    80005be6:	4741                	li	a4,16
    80005be8:	86ce                	mv	a3,s3
    80005bea:	f1840613          	addi	a2,s0,-232
    80005bee:	4581                	li	a1,0
    80005bf0:	854a                	mv	a0,s2
    80005bf2:	d16fe0ef          	jal	80004108 <readi>
    80005bf6:	47c1                	li	a5,16
    80005bf8:	00f51c63          	bne	a0,a5,80005c10 <sys_unlink+0x132>
    if (de.inum != 0)
    80005bfc:	f1845783          	lhu	a5,-232(s0)
    80005c00:	efa1                	bnez	a5,80005c58 <sys_unlink+0x17a>
  for (off = 2 * sizeof(de); off < dp->size; off += sizeof(de)) {
    80005c02:	29c1                	addiw	s3,s3,16
    80005c04:	04c92783          	lw	a5,76(s2)
    80005c08:	fcf9efe3          	bltu	s3,a5,80005be6 <sys_unlink+0x108>
    80005c0c:	69ae                	ld	s3,200(sp)
    80005c0e:	bfa1                	j	80005b66 <sys_unlink+0x88>
      panic("isdirempty: readi");
    80005c10:	00003517          	auipc	a0,0x3
    80005c14:	b6050513          	addi	a0,a0,-1184 # 80008770 <etext+0x770>
    80005c18:	bd9fa0ef          	jal	800007f0 <panic>
    80005c1c:	e5ce                	sd	s3,200(sp)
    panic("unlink: writei");
    80005c1e:	00003517          	auipc	a0,0x3
    80005c22:	b6a50513          	addi	a0,a0,-1174 # 80008788 <etext+0x788>
    80005c26:	bcbfa0ef          	jal	800007f0 <panic>
    dp->nlink--;
    80005c2a:	04a4d783          	lhu	a5,74(s1)
    80005c2e:	37fd                	addiw	a5,a5,-1
    80005c30:	04f49523          	sh	a5,74(s1)
    iupdate(dp);
    80005c34:	8526                	mv	a0,s1
    80005c36:	846fe0ef          	jal	80003c7c <iupdate>
    80005c3a:	bfa9                	j	80005b94 <sys_unlink+0xb6>
    80005c3c:	694e                	ld	s2,208(sp)
  iunlockput(dp);
    80005c3e:	8526                	mv	a0,s1
    80005c40:	b42fe0ef          	jal	80003f82 <iunlockput>
  end_op();
    80005c44:	bbbfe0ef          	jal	800047fe <end_op>
  return -1;
    80005c48:	557d                	li	a0,-1
    80005c4a:	64ee                	ld	s1,216(sp)
}
    80005c4c:	70ae                	ld	ra,232(sp)
    80005c4e:	740e                	ld	s0,224(sp)
    80005c50:	616d                	addi	sp,sp,240
    80005c52:	8082                	ret
    return -1;
    80005c54:	557d                	li	a0,-1
    80005c56:	bfdd                	j	80005c4c <sys_unlink+0x16e>
    iunlockput(ip);
    80005c58:	854a                	mv	a0,s2
    80005c5a:	b28fe0ef          	jal	80003f82 <iunlockput>
    goto bad;
    80005c5e:	694e                	ld	s2,208(sp)
    80005c60:	69ae                	ld	s3,200(sp)
    80005c62:	bff1                	j	80005c3e <sys_unlink+0x160>

0000000080005c64 <sys_open>:

uint64
sys_open(void)
{
    80005c64:	7131                	addi	sp,sp,-192
    80005c66:	fd06                	sd	ra,184(sp)
    80005c68:	f922                	sd	s0,176(sp)
    80005c6a:	0180                	addi	s0,sp,192
  int fd, omode;
  struct file *f;
  struct inode *ip;
  int n;

  argint(1, &omode);
    80005c6c:	f4c40593          	addi	a1,s0,-180
    80005c70:	4505                	li	a0,1
    80005c72:	be2fd0ef          	jal	80003054 <argint>
  if ((n = argstr(0, path, MAXPATH)) < 0)
    80005c76:	08000613          	li	a2,128
    80005c7a:	f5040593          	addi	a1,s0,-176
    80005c7e:	4501                	li	a0,0
    80005c80:	c0cfd0ef          	jal	8000308c <argstr>
    80005c84:	87aa                	mv	a5,a0
    return -1;
    80005c86:	557d                	li	a0,-1
  if ((n = argstr(0, path, MAXPATH)) < 0)
    80005c88:	0a07c263          	bltz	a5,80005d2c <sys_open+0xc8>
    80005c8c:	f526                	sd	s1,168(sp)

  begin_op();
    80005c8e:	aebfe0ef          	jal	80004778 <begin_op>

  if (omode & O_CREATE) {
    80005c92:	f4c42783          	lw	a5,-180(s0)
    80005c96:	2007f793          	andi	a5,a5,512
    80005c9a:	c3d5                	beqz	a5,80005d3e <sys_open+0xda>
    ip = create(path, T_FILE, 0, 0);
    80005c9c:	4681                	li	a3,0
    80005c9e:	4601                	li	a2,0
    80005ca0:	4589                	li	a1,2
    80005ca2:	f5040513          	addi	a0,s0,-176
    80005ca6:	a23ff0ef          	jal	800056c8 <create>
    80005caa:	84aa                	mv	s1,a0
    if (ip == 0) {
    80005cac:	c541                	beqz	a0,80005d34 <sys_open+0xd0>
      end_op();
      return -1;
    }
  }

  if (ip->type == T_DEVICE && (ip->major < 0 || ip->major >= NDEV)) {
    80005cae:	04449703          	lh	a4,68(s1)
    80005cb2:	478d                	li	a5,3
    80005cb4:	00f71763          	bne	a4,a5,80005cc2 <sys_open+0x5e>
    80005cb8:	0464d703          	lhu	a4,70(s1)
    80005cbc:	47a5                	li	a5,9
    80005cbe:	0ae7ed63          	bltu	a5,a4,80005d78 <sys_open+0x114>
    80005cc2:	f14a                	sd	s2,160(sp)
    iunlockput(ip);
    end_op();
    return -1;
  }

  if ((f = filealloc()) == 0 || (fd = fdalloc(f)) < 0) {
    80005cc4:	ebdfe0ef          	jal	80004b80 <filealloc>
    80005cc8:	892a                	mv	s2,a0
    80005cca:	c179                	beqz	a0,80005d90 <sys_open+0x12c>
    80005ccc:	ed4e                	sd	s3,152(sp)
    80005cce:	9bdff0ef          	jal	8000568a <fdalloc>
    80005cd2:	89aa                	mv	s3,a0
    80005cd4:	0a054a63          	bltz	a0,80005d88 <sys_open+0x124>
    iunlockput(ip);
    end_op();
    return -1;
  }

  if (ip->type == T_DEVICE) {
    80005cd8:	04449703          	lh	a4,68(s1)
    80005cdc:	478d                	li	a5,3
    80005cde:	0cf70263          	beq	a4,a5,80005da2 <sys_open+0x13e>
    f->type = FD_DEVICE;
    f->major = ip->major;
  } else {
    f->type = FD_INODE;
    80005ce2:	4789                	li	a5,2
    80005ce4:	00f92023          	sw	a5,0(s2)
    f->off = 0;
    80005ce8:	02092023          	sw	zero,32(s2)
  }
  f->ip = ip;
    80005cec:	00993c23          	sd	s1,24(s2)
  f->readable = !(omode & O_WRONLY);
    80005cf0:	f4c42783          	lw	a5,-180(s0)
    80005cf4:	0017c713          	xori	a4,a5,1
    80005cf8:	8b05                	andi	a4,a4,1
    80005cfa:	00e90423          	sb	a4,8(s2)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    80005cfe:	0037f713          	andi	a4,a5,3
    80005d02:	00e03733          	snez	a4,a4
    80005d06:	00e904a3          	sb	a4,9(s2)

  if ((omode & O_TRUNC) && ip->type == T_FILE) {
    80005d0a:	4007f793          	andi	a5,a5,1024
    80005d0e:	c791                	beqz	a5,80005d1a <sys_open+0xb6>
    80005d10:	04449703          	lh	a4,68(s1)
    80005d14:	4789                	li	a5,2
    80005d16:	08f70d63          	beq	a4,a5,80005db0 <sys_open+0x14c>
    itrunc(ip);
  }

  iunlock(ip);
    80005d1a:	8526                	mv	a0,s1
    80005d1c:	8c2fe0ef          	jal	80003dde <iunlock>
  end_op();
    80005d20:	adffe0ef          	jal	800047fe <end_op>

  return fd;
    80005d24:	854e                	mv	a0,s3
    80005d26:	74aa                	ld	s1,168(sp)
    80005d28:	790a                	ld	s2,160(sp)
    80005d2a:	69ea                	ld	s3,152(sp)
}
    80005d2c:	70ea                	ld	ra,184(sp)
    80005d2e:	744a                	ld	s0,176(sp)
    80005d30:	6129                	addi	sp,sp,192
    80005d32:	8082                	ret
      end_op();
    80005d34:	acbfe0ef          	jal	800047fe <end_op>
      return -1;
    80005d38:	557d                	li	a0,-1
    80005d3a:	74aa                	ld	s1,168(sp)
    80005d3c:	bfc5                	j	80005d2c <sys_open+0xc8>
    if ((ip = namei(path)) == 0) {
    80005d3e:	f5040513          	addi	a0,s0,-176
    80005d42:	863fe0ef          	jal	800045a4 <namei>
    80005d46:	84aa                	mv	s1,a0
    80005d48:	c11d                	beqz	a0,80005d6e <sys_open+0x10a>
    ilock(ip);
    80005d4a:	fe7fd0ef          	jal	80003d30 <ilock>
    if (ip->type == T_DIR && omode != O_RDONLY) {
    80005d4e:	04449703          	lh	a4,68(s1)
    80005d52:	4785                	li	a5,1
    80005d54:	f4f71de3          	bne	a4,a5,80005cae <sys_open+0x4a>
    80005d58:	f4c42783          	lw	a5,-180(s0)
    80005d5c:	d3bd                	beqz	a5,80005cc2 <sys_open+0x5e>
      iunlockput(ip);
    80005d5e:	8526                	mv	a0,s1
    80005d60:	a22fe0ef          	jal	80003f82 <iunlockput>
      end_op();
    80005d64:	a9bfe0ef          	jal	800047fe <end_op>
      return -1;
    80005d68:	557d                	li	a0,-1
    80005d6a:	74aa                	ld	s1,168(sp)
    80005d6c:	b7c1                	j	80005d2c <sys_open+0xc8>
      end_op();
    80005d6e:	a91fe0ef          	jal	800047fe <end_op>
      return -1;
    80005d72:	557d                	li	a0,-1
    80005d74:	74aa                	ld	s1,168(sp)
    80005d76:	bf5d                	j	80005d2c <sys_open+0xc8>
    iunlockput(ip);
    80005d78:	8526                	mv	a0,s1
    80005d7a:	a08fe0ef          	jal	80003f82 <iunlockput>
    end_op();
    80005d7e:	a81fe0ef          	jal	800047fe <end_op>
    return -1;
    80005d82:	557d                	li	a0,-1
    80005d84:	74aa                	ld	s1,168(sp)
    80005d86:	b75d                	j	80005d2c <sys_open+0xc8>
      fileclose(f);
    80005d88:	854a                	mv	a0,s2
    80005d8a:	e9bfe0ef          	jal	80004c24 <fileclose>
    80005d8e:	69ea                	ld	s3,152(sp)
    iunlockput(ip);
    80005d90:	8526                	mv	a0,s1
    80005d92:	9f0fe0ef          	jal	80003f82 <iunlockput>
    end_op();
    80005d96:	a69fe0ef          	jal	800047fe <end_op>
    return -1;
    80005d9a:	557d                	li	a0,-1
    80005d9c:	74aa                	ld	s1,168(sp)
    80005d9e:	790a                	ld	s2,160(sp)
    80005da0:	b771                	j	80005d2c <sys_open+0xc8>
    f->type = FD_DEVICE;
    80005da2:	00f92023          	sw	a5,0(s2)
    f->major = ip->major;
    80005da6:	04649783          	lh	a5,70(s1)
    80005daa:	02f91223          	sh	a5,36(s2)
    80005dae:	bf3d                	j	80005cec <sys_open+0x88>
    itrunc(ip);
    80005db0:	8526                	mv	a0,s1
    80005db2:	86cfe0ef          	jal	80003e1e <itrunc>
    80005db6:	b795                	j	80005d1a <sys_open+0xb6>

0000000080005db8 <sys_mkdir>:

uint64
sys_mkdir(void)
{
    80005db8:	7175                	addi	sp,sp,-144
    80005dba:	e506                	sd	ra,136(sp)
    80005dbc:	e122                	sd	s0,128(sp)
    80005dbe:	0900                	addi	s0,sp,144
  char path[MAXPATH];
  struct inode *ip;

  begin_op();
    80005dc0:	9b9fe0ef          	jal	80004778 <begin_op>
  if (argstr(0, path, MAXPATH) < 0 || (ip = create(path, T_DIR, 0, 0)) == 0) {
    80005dc4:	08000613          	li	a2,128
    80005dc8:	f7040593          	addi	a1,s0,-144
    80005dcc:	4501                	li	a0,0
    80005dce:	abefd0ef          	jal	8000308c <argstr>
    80005dd2:	02054363          	bltz	a0,80005df8 <sys_mkdir+0x40>
    80005dd6:	4681                	li	a3,0
    80005dd8:	4601                	li	a2,0
    80005dda:	4585                	li	a1,1
    80005ddc:	f7040513          	addi	a0,s0,-144
    80005de0:	8e9ff0ef          	jal	800056c8 <create>
    80005de4:	c911                	beqz	a0,80005df8 <sys_mkdir+0x40>
    end_op();
    return -1;
  }
  iunlockput(ip);
    80005de6:	99cfe0ef          	jal	80003f82 <iunlockput>
  end_op();
    80005dea:	a15fe0ef          	jal	800047fe <end_op>
  return 0;
    80005dee:	4501                	li	a0,0
}
    80005df0:	60aa                	ld	ra,136(sp)
    80005df2:	640a                	ld	s0,128(sp)
    80005df4:	6149                	addi	sp,sp,144
    80005df6:	8082                	ret
    end_op();
    80005df8:	a07fe0ef          	jal	800047fe <end_op>
    return -1;
    80005dfc:	557d                	li	a0,-1
    80005dfe:	bfcd                	j	80005df0 <sys_mkdir+0x38>

0000000080005e00 <sys_mknod>:

uint64
sys_mknod(void)
{
    80005e00:	7135                	addi	sp,sp,-160
    80005e02:	ed06                	sd	ra,152(sp)
    80005e04:	e922                	sd	s0,144(sp)
    80005e06:	1100                	addi	s0,sp,160
  struct inode *ip;
  char path[MAXPATH];
  int major, minor;

  begin_op();
    80005e08:	971fe0ef          	jal	80004778 <begin_op>
  argint(1, &major);
    80005e0c:	f6c40593          	addi	a1,s0,-148
    80005e10:	4505                	li	a0,1
    80005e12:	a42fd0ef          	jal	80003054 <argint>
  argint(2, &minor);
    80005e16:	f6840593          	addi	a1,s0,-152
    80005e1a:	4509                	li	a0,2
    80005e1c:	a38fd0ef          	jal	80003054 <argint>
  if ((argstr(0, path, MAXPATH)) < 0 ||
    80005e20:	08000613          	li	a2,128
    80005e24:	f7040593          	addi	a1,s0,-144
    80005e28:	4501                	li	a0,0
    80005e2a:	a62fd0ef          	jal	8000308c <argstr>
    80005e2e:	02054563          	bltz	a0,80005e58 <sys_mknod+0x58>
      (ip = create(path, T_DEVICE, major, minor)) == 0) {
    80005e32:	f6841683          	lh	a3,-152(s0)
    80005e36:	f6c41603          	lh	a2,-148(s0)
    80005e3a:	458d                	li	a1,3
    80005e3c:	f7040513          	addi	a0,s0,-144
    80005e40:	889ff0ef          	jal	800056c8 <create>
  if ((argstr(0, path, MAXPATH)) < 0 ||
    80005e44:	c911                	beqz	a0,80005e58 <sys_mknod+0x58>
    end_op();
    return -1;
  }
  iunlockput(ip);
    80005e46:	93cfe0ef          	jal	80003f82 <iunlockput>
  end_op();
    80005e4a:	9b5fe0ef          	jal	800047fe <end_op>
  return 0;
    80005e4e:	4501                	li	a0,0
}
    80005e50:	60ea                	ld	ra,152(sp)
    80005e52:	644a                	ld	s0,144(sp)
    80005e54:	610d                	addi	sp,sp,160
    80005e56:	8082                	ret
    end_op();
    80005e58:	9a7fe0ef          	jal	800047fe <end_op>
    return -1;
    80005e5c:	557d                	li	a0,-1
    80005e5e:	bfcd                	j	80005e50 <sys_mknod+0x50>

0000000080005e60 <sys_chdir>:

uint64
sys_chdir(void)
{
    80005e60:	7135                	addi	sp,sp,-160
    80005e62:	ed06                	sd	ra,152(sp)
    80005e64:	e922                	sd	s0,144(sp)
    80005e66:	e14a                	sd	s2,128(sp)
    80005e68:	1100                	addi	s0,sp,160
  char path[MAXPATH];
  struct inode *ip;
  struct proc *p = myproc();
    80005e6a:	ea3fb0ef          	jal	80001d0c <myproc>
    80005e6e:	892a                	mv	s2,a0

  begin_op();
    80005e70:	909fe0ef          	jal	80004778 <begin_op>
  if (argstr(0, path, MAXPATH) < 0 || (ip = namei(path)) == 0) {
    80005e74:	08000613          	li	a2,128
    80005e78:	f6040593          	addi	a1,s0,-160
    80005e7c:	4501                	li	a0,0
    80005e7e:	a0efd0ef          	jal	8000308c <argstr>
    80005e82:	04054363          	bltz	a0,80005ec8 <sys_chdir+0x68>
    80005e86:	e526                	sd	s1,136(sp)
    80005e88:	f6040513          	addi	a0,s0,-160
    80005e8c:	f18fe0ef          	jal	800045a4 <namei>
    80005e90:	84aa                	mv	s1,a0
    80005e92:	c915                	beqz	a0,80005ec6 <sys_chdir+0x66>
    end_op();
    return -1;
  }
  ilock(ip);
    80005e94:	e9dfd0ef          	jal	80003d30 <ilock>
  if (ip->type != T_DIR) {
    80005e98:	04449703          	lh	a4,68(s1)
    80005e9c:	4785                	li	a5,1
    80005e9e:	02f71963          	bne	a4,a5,80005ed0 <sys_chdir+0x70>
    iunlockput(ip);
    end_op();
    return -1;
  }
  iunlock(ip);
    80005ea2:	8526                	mv	a0,s1
    80005ea4:	f3bfd0ef          	jal	80003dde <iunlock>
  iput(p->cwd);
    80005ea8:	15093503          	ld	a0,336(s2)
    80005eac:	806fe0ef          	jal	80003eb2 <iput>
  end_op();
    80005eb0:	94ffe0ef          	jal	800047fe <end_op>
  p->cwd = ip;
    80005eb4:	14993823          	sd	s1,336(s2)
  return 0;
    80005eb8:	4501                	li	a0,0
    80005eba:	64aa                	ld	s1,136(sp)
}
    80005ebc:	60ea                	ld	ra,152(sp)
    80005ebe:	644a                	ld	s0,144(sp)
    80005ec0:	690a                	ld	s2,128(sp)
    80005ec2:	610d                	addi	sp,sp,160
    80005ec4:	8082                	ret
    80005ec6:	64aa                	ld	s1,136(sp)
    end_op();
    80005ec8:	937fe0ef          	jal	800047fe <end_op>
    return -1;
    80005ecc:	557d                	li	a0,-1
    80005ece:	b7fd                	j	80005ebc <sys_chdir+0x5c>
    iunlockput(ip);
    80005ed0:	8526                	mv	a0,s1
    80005ed2:	8b0fe0ef          	jal	80003f82 <iunlockput>
    end_op();
    80005ed6:	929fe0ef          	jal	800047fe <end_op>
    return -1;
    80005eda:	557d                	li	a0,-1
    80005edc:	64aa                	ld	s1,136(sp)
    80005ede:	bff9                	j	80005ebc <sys_chdir+0x5c>

0000000080005ee0 <sys_exec>:

uint64
sys_exec(void)
{
    80005ee0:	7121                	addi	sp,sp,-448
    80005ee2:	ff06                	sd	ra,440(sp)
    80005ee4:	fb22                	sd	s0,432(sp)
    80005ee6:	0380                	addi	s0,sp,448
  char path[MAXPATH], *argv[MAXARG];
  int i;
  uint64 uargv, uarg;

  argaddr(1, &uargv);
    80005ee8:	e4840593          	addi	a1,s0,-440
    80005eec:	4505                	li	a0,1
    80005eee:	982fd0ef          	jal	80003070 <argaddr>
  if (argstr(0, path, MAXPATH) < 0) {
    80005ef2:	08000613          	li	a2,128
    80005ef6:	f5040593          	addi	a1,s0,-176
    80005efa:	4501                	li	a0,0
    80005efc:	990fd0ef          	jal	8000308c <argstr>
    80005f00:	87aa                	mv	a5,a0
    return -1;
    80005f02:	557d                	li	a0,-1
  if (argstr(0, path, MAXPATH) < 0) {
    80005f04:	0c07c463          	bltz	a5,80005fcc <sys_exec+0xec>
    80005f08:	f726                	sd	s1,424(sp)
    80005f0a:	f34a                	sd	s2,416(sp)
    80005f0c:	ef4e                	sd	s3,408(sp)
    80005f0e:	eb52                	sd	s4,400(sp)
  }
  memset(argv, 0, sizeof(argv));
    80005f10:	10000613          	li	a2,256
    80005f14:	4581                	li	a1,0
    80005f16:	e5040513          	addi	a0,s0,-432
    80005f1a:	d7dfa0ef          	jal	80000c96 <memset>
  for (i = 0;; i++) {
    if (i >= NELEM(argv)) {
    80005f1e:	e5040493          	addi	s1,s0,-432
  memset(argv, 0, sizeof(argv));
    80005f22:	89a6                	mv	s3,s1
    80005f24:	4901                	li	s2,0
    if (i >= NELEM(argv)) {
    80005f26:	02000a13          	li	s4,32
      goto bad;
    }
    if (fetchaddr(uargv + sizeof(uint64) * i, (uint64 *)&uarg) < 0) {
    80005f2a:	00391513          	slli	a0,s2,0x3
    80005f2e:	e4040593          	addi	a1,s0,-448
    80005f32:	e4843783          	ld	a5,-440(s0)
    80005f36:	953e                	add	a0,a0,a5
    80005f38:	890fd0ef          	jal	80002fc8 <fetchaddr>
    80005f3c:	02054663          	bltz	a0,80005f68 <sys_exec+0x88>
      goto bad;
    }
    if (uarg == 0) {
    80005f40:	e4043783          	ld	a5,-448(s0)
    80005f44:	c3a9                	beqz	a5,80005f86 <sys_exec+0xa6>
      argv[i] = 0;
      break;
    }
    argv[i] = kalloc();
    80005f46:	b85fa0ef          	jal	80000aca <kalloc>
    80005f4a:	85aa                	mv	a1,a0
    80005f4c:	00a9b023          	sd	a0,0(s3)
    if (argv[i] == 0)
    80005f50:	cd01                	beqz	a0,80005f68 <sys_exec+0x88>
      goto bad;
    if (fetchstr(uarg, argv[i], PGSIZE) < 0)
    80005f52:	6605                	lui	a2,0x1
    80005f54:	e4043503          	ld	a0,-448(s0)
    80005f58:	8bafd0ef          	jal	80003012 <fetchstr>
    80005f5c:	00054663          	bltz	a0,80005f68 <sys_exec+0x88>
    if (i >= NELEM(argv)) {
    80005f60:	0905                	addi	s2,s2,1
    80005f62:	09a1                	addi	s3,s3,8
    80005f64:	fd4913e3          	bne	s2,s4,80005f2a <sys_exec+0x4a>
    kfree(argv[i]);

  return ret;

bad:
  for (i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80005f68:	f5040913          	addi	s2,s0,-176
    80005f6c:	6088                	ld	a0,0(s1)
    80005f6e:	c931                	beqz	a0,80005fc2 <sys_exec+0xe2>
    kfree(argv[i]);
    80005f70:	a79fa0ef          	jal	800009e8 <kfree>
  for (i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80005f74:	04a1                	addi	s1,s1,8
    80005f76:	ff249be3          	bne	s1,s2,80005f6c <sys_exec+0x8c>
  return -1;
    80005f7a:	557d                	li	a0,-1
    80005f7c:	74ba                	ld	s1,424(sp)
    80005f7e:	791a                	ld	s2,416(sp)
    80005f80:	69fa                	ld	s3,408(sp)
    80005f82:	6a5a                	ld	s4,400(sp)
    80005f84:	a0a1                	j	80005fcc <sys_exec+0xec>
      argv[i] = 0;
    80005f86:	0009079b          	sext.w	a5,s2
    80005f8a:	078e                	slli	a5,a5,0x3
    80005f8c:	fd078793          	addi	a5,a5,-48
    80005f90:	97a2                	add	a5,a5,s0
    80005f92:	e807b023          	sd	zero,-384(a5)
  int ret = kexec(path, argv);
    80005f96:	e5040593          	addi	a1,s0,-432
    80005f9a:	f5040513          	addi	a0,s0,-176
    80005f9e:	b26ff0ef          	jal	800052c4 <kexec>
    80005fa2:	892a                	mv	s2,a0
  for (i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80005fa4:	f5040993          	addi	s3,s0,-176
    80005fa8:	6088                	ld	a0,0(s1)
    80005faa:	c511                	beqz	a0,80005fb6 <sys_exec+0xd6>
    kfree(argv[i]);
    80005fac:	a3dfa0ef          	jal	800009e8 <kfree>
  for (i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80005fb0:	04a1                	addi	s1,s1,8
    80005fb2:	ff349be3          	bne	s1,s3,80005fa8 <sys_exec+0xc8>
  return ret;
    80005fb6:	854a                	mv	a0,s2
    80005fb8:	74ba                	ld	s1,424(sp)
    80005fba:	791a                	ld	s2,416(sp)
    80005fbc:	69fa                	ld	s3,408(sp)
    80005fbe:	6a5a                	ld	s4,400(sp)
    80005fc0:	a031                	j	80005fcc <sys_exec+0xec>
  return -1;
    80005fc2:	557d                	li	a0,-1
    80005fc4:	74ba                	ld	s1,424(sp)
    80005fc6:	791a                	ld	s2,416(sp)
    80005fc8:	69fa                	ld	s3,408(sp)
    80005fca:	6a5a                	ld	s4,400(sp)
}
    80005fcc:	70fa                	ld	ra,440(sp)
    80005fce:	745a                	ld	s0,432(sp)
    80005fd0:	6139                	addi	sp,sp,448
    80005fd2:	8082                	ret

0000000080005fd4 <sys_pipe>:

uint64
sys_pipe(void)
{
    80005fd4:	7139                	addi	sp,sp,-64
    80005fd6:	fc06                	sd	ra,56(sp)
    80005fd8:	f822                	sd	s0,48(sp)
    80005fda:	f426                	sd	s1,40(sp)
    80005fdc:	0080                	addi	s0,sp,64
  uint64 fdarray; // user pointer to array of two integers
  struct file *rf, *wf;
  int fd0, fd1;
  struct proc *p = myproc();
    80005fde:	d2ffb0ef          	jal	80001d0c <myproc>
    80005fe2:	84aa                	mv	s1,a0

  argaddr(0, &fdarray);
    80005fe4:	fd840593          	addi	a1,s0,-40
    80005fe8:	4501                	li	a0,0
    80005fea:	886fd0ef          	jal	80003070 <argaddr>
  if (pipealloc(&rf, &wf) < 0)
    80005fee:	fc840593          	addi	a1,s0,-56
    80005ff2:	fd040513          	addi	a0,s0,-48
    80005ff6:	f9ffe0ef          	jal	80004f94 <pipealloc>
    return -1;
    80005ffa:	57fd                	li	a5,-1
  if (pipealloc(&rf, &wf) < 0)
    80005ffc:	0a054663          	bltz	a0,800060a8 <sys_pipe+0xd4>
  fd0 = -1;
    80006000:	fcf42223          	sw	a5,-60(s0)
  if ((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0) {
    80006004:	fd043503          	ld	a0,-48(s0)
    80006008:	e82ff0ef          	jal	8000568a <fdalloc>
    8000600c:	fca42223          	sw	a0,-60(s0)
    80006010:	08054363          	bltz	a0,80006096 <sys_pipe+0xc2>
    80006014:	fc843503          	ld	a0,-56(s0)
    80006018:	e72ff0ef          	jal	8000568a <fdalloc>
    8000601c:	fca42023          	sw	a0,-64(s0)
    80006020:	06054263          	bltz	a0,80006084 <sys_pipe+0xb0>
      p->ofile[fd0] = 0;
    fileclose(rf);
    fileclose(wf);
    return -1;
  }
  if (copyout(p->pagetable, p->sz, fdarray, (char *)&fd0, sizeof(fd0)) < 0 ||
    80006024:	4711                	li	a4,4
    80006026:	fc440693          	addi	a3,s0,-60
    8000602a:	fd843603          	ld	a2,-40(s0)
    8000602e:	64ac                	ld	a1,72(s1)
    80006030:	68a8                	ld	a0,80(s1)
    80006032:	843fb0ef          	jal	80001874 <copyout>
    80006036:	00054f63          	bltz	a0,80006054 <sys_pipe+0x80>
      copyout(p->pagetable, p->sz, fdarray + sizeof(fd0), (char *)&fd1,
    8000603a:	4711                	li	a4,4
    8000603c:	fc040693          	addi	a3,s0,-64
    80006040:	fd843603          	ld	a2,-40(s0)
    80006044:	0611                	addi	a2,a2,4 # 1004 <_entry-0x7fffeffc>
    80006046:	64ac                	ld	a1,72(s1)
    80006048:	68a8                	ld	a0,80(s1)
    8000604a:	82bfb0ef          	jal	80001874 <copyout>
    p->ofile[fd1] = 0;
    fileclose(rf);
    fileclose(wf);
    return -1;
  }
  return 0;
    8000604e:	4781                	li	a5,0
  if (copyout(p->pagetable, p->sz, fdarray, (char *)&fd0, sizeof(fd0)) < 0 ||
    80006050:	04055c63          	bgez	a0,800060a8 <sys_pipe+0xd4>
    p->ofile[fd0] = 0;
    80006054:	fc442783          	lw	a5,-60(s0)
    80006058:	07e9                	addi	a5,a5,26
    8000605a:	078e                	slli	a5,a5,0x3
    8000605c:	97a6                	add	a5,a5,s1
    8000605e:	0007b023          	sd	zero,0(a5)
    p->ofile[fd1] = 0;
    80006062:	fc042783          	lw	a5,-64(s0)
    80006066:	07e9                	addi	a5,a5,26
    80006068:	078e                	slli	a5,a5,0x3
    8000606a:	94be                	add	s1,s1,a5
    8000606c:	0004b023          	sd	zero,0(s1)
    fileclose(rf);
    80006070:	fd043503          	ld	a0,-48(s0)
    80006074:	bb1fe0ef          	jal	80004c24 <fileclose>
    fileclose(wf);
    80006078:	fc843503          	ld	a0,-56(s0)
    8000607c:	ba9fe0ef          	jal	80004c24 <fileclose>
    return -1;
    80006080:	57fd                	li	a5,-1
    80006082:	a01d                	j	800060a8 <sys_pipe+0xd4>
    if (fd0 >= 0)
    80006084:	fc442783          	lw	a5,-60(s0)
    80006088:	0007c763          	bltz	a5,80006096 <sys_pipe+0xc2>
      p->ofile[fd0] = 0;
    8000608c:	07e9                	addi	a5,a5,26
    8000608e:	078e                	slli	a5,a5,0x3
    80006090:	97a6                	add	a5,a5,s1
    80006092:	0007b023          	sd	zero,0(a5)
    fileclose(rf);
    80006096:	fd043503          	ld	a0,-48(s0)
    8000609a:	b8bfe0ef          	jal	80004c24 <fileclose>
    fileclose(wf);
    8000609e:	fc843503          	ld	a0,-56(s0)
    800060a2:	b83fe0ef          	jal	80004c24 <fileclose>
    return -1;
    800060a6:	57fd                	li	a5,-1
}
    800060a8:	853e                	mv	a0,a5
    800060aa:	70e2                	ld	ra,56(sp)
    800060ac:	7442                	ld	s0,48(sp)
    800060ae:	74a2                	ld	s1,40(sp)
    800060b0:	6121                	addi	sp,sp,64
    800060b2:	8082                	ret
	...

00000000800060c0 <kernelvec>:
.globl kerneltrap
.globl kernelvec
.align 4
kernelvec:
        # make room to save registers.
        addi sp, sp, -256
    800060c0:	7111                	addi	sp,sp,-256

        # save caller-saved registers.
        sd ra, 0(sp)
    800060c2:	e006                	sd	ra,0(sp)
        # sd sp, 8(sp)
        sd gp, 16(sp)
    800060c4:	e80e                	sd	gp,16(sp)
        # sd tp, 24(sp)
        sd t0, 32(sp)
    800060c6:	f016                	sd	t0,32(sp)
        sd t1, 40(sp)
    800060c8:	f41a                	sd	t1,40(sp)
        sd t2, 48(sp)
    800060ca:	f81e                	sd	t2,48(sp)
        sd a0, 72(sp)
    800060cc:	e4aa                	sd	a0,72(sp)
        sd a1, 80(sp)
    800060ce:	e8ae                	sd	a1,80(sp)
        sd a2, 88(sp)
    800060d0:	ecb2                	sd	a2,88(sp)
        sd a3, 96(sp)
    800060d2:	f0b6                	sd	a3,96(sp)
        sd a4, 104(sp)
    800060d4:	f4ba                	sd	a4,104(sp)
        sd a5, 112(sp)
    800060d6:	f8be                	sd	a5,112(sp)
        sd a6, 120(sp)
    800060d8:	fcc2                	sd	a6,120(sp)
        sd a7, 128(sp)
    800060da:	e146                	sd	a7,128(sp)
        sd t3, 216(sp)
    800060dc:	edf2                	sd	t3,216(sp)
        sd t4, 224(sp)
    800060de:	f1f6                	sd	t4,224(sp)
        sd t5, 232(sp)
    800060e0:	f5fa                	sd	t5,232(sp)
        sd t6, 240(sp)
    800060e2:	f9fe                	sd	t6,240(sp)

        # call the C trap handler in trap.c
        call kerneltrap
    800060e4:	ddffc0ef          	jal	80002ec2 <kerneltrap>

        # restore registers.
        ld ra, 0(sp)
    800060e8:	6082                	ld	ra,0(sp)
        # ld sp, 8(sp)
        ld gp, 16(sp)
    800060ea:	61c2                	ld	gp,16(sp)
        # not tp (contains hartid), in case we moved CPUs
        ld t0, 32(sp)
    800060ec:	7282                	ld	t0,32(sp)
        ld t1, 40(sp)
    800060ee:	7322                	ld	t1,40(sp)
        ld t2, 48(sp)
    800060f0:	73c2                	ld	t2,48(sp)
        ld a0, 72(sp)
    800060f2:	6526                	ld	a0,72(sp)
        ld a1, 80(sp)
    800060f4:	65c6                	ld	a1,80(sp)
        ld a2, 88(sp)
    800060f6:	6666                	ld	a2,88(sp)
        ld a3, 96(sp)
    800060f8:	7686                	ld	a3,96(sp)
        ld a4, 104(sp)
    800060fa:	7726                	ld	a4,104(sp)
        ld a5, 112(sp)
    800060fc:	77c6                	ld	a5,112(sp)
        ld a6, 120(sp)
    800060fe:	7866                	ld	a6,120(sp)
        ld a7, 128(sp)
    80006100:	688a                	ld	a7,128(sp)
        ld t3, 216(sp)
    80006102:	6e6e                	ld	t3,216(sp)
        ld t4, 224(sp)
    80006104:	7e8e                	ld	t4,224(sp)
        ld t5, 232(sp)
    80006106:	7f2e                	ld	t5,232(sp)
        ld t6, 240(sp)
    80006108:	7fce                	ld	t6,240(sp)

        addi sp, sp, 256
    8000610a:	6111                	addi	sp,sp,256

        # return to whatever we were doing in the kernel.
        sret
    8000610c:	10200073          	sret
	...

000000008000611e <plicinit>:
// the riscv Platform Level Interrupt Controller (PLIC).
//

void
plicinit(void)
{
    8000611e:	1141                	addi	sp,sp,-16
    80006120:	e422                	sd	s0,8(sp)
    80006122:	0800                	addi	s0,sp,16
  // set desired IRQ priorities non-zero (otherwise disabled).
  *(uint32 *)(PLIC + UART0_IRQ * 4) = 1;
    80006124:	0c0007b7          	lui	a5,0xc000
    80006128:	4705                	li	a4,1
    8000612a:	d798                	sw	a4,40(a5)
  *(uint32 *)(PLIC + VIRTIO0_IRQ * 4) = 1;
    8000612c:	0c0007b7          	lui	a5,0xc000
    80006130:	c3d8                	sw	a4,4(a5)
}
    80006132:	6422                	ld	s0,8(sp)
    80006134:	0141                	addi	sp,sp,16
    80006136:	8082                	ret

0000000080006138 <plicinithart>:

void
plicinithart(void)
{
    80006138:	1141                	addi	sp,sp,-16
    8000613a:	e406                	sd	ra,8(sp)
    8000613c:	e022                	sd	s0,0(sp)
    8000613e:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80006140:	ba1fb0ef          	jal	80001ce0 <cpuid>

  // set enable bits for this hart's S-mode
  // for the uart and virtio disk.
  *(uint32 *)PLIC_SENABLE(hart) = (1 << UART0_IRQ) | (1 << VIRTIO0_IRQ);
    80006144:	0085171b          	slliw	a4,a0,0x8
    80006148:	0c0027b7          	lui	a5,0xc002
    8000614c:	97ba                	add	a5,a5,a4
    8000614e:	40200713          	li	a4,1026
    80006152:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>

  // set this hart's S-mode priority threshold to 0.
  *(uint32 *)PLIC_SPRIORITY(hart) = 0;
    80006156:	00d5151b          	slliw	a0,a0,0xd
    8000615a:	0c2017b7          	lui	a5,0xc201
    8000615e:	97aa                	add	a5,a5,a0
    80006160:	0007a023          	sw	zero,0(a5) # c201000 <_entry-0x73dff000>
}
    80006164:	60a2                	ld	ra,8(sp)
    80006166:	6402                	ld	s0,0(sp)
    80006168:	0141                	addi	sp,sp,16
    8000616a:	8082                	ret

000000008000616c <plic_claim>:

// ask the PLIC what interrupt we should serve.
int
plic_claim(void)
{
    8000616c:	1141                	addi	sp,sp,-16
    8000616e:	e406                	sd	ra,8(sp)
    80006170:	e022                	sd	s0,0(sp)
    80006172:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80006174:	b6dfb0ef          	jal	80001ce0 <cpuid>
  int irq = *(uint32 *)PLIC_SCLAIM(hart);
    80006178:	00d5151b          	slliw	a0,a0,0xd
    8000617c:	0c2017b7          	lui	a5,0xc201
    80006180:	97aa                	add	a5,a5,a0
  return irq;
}
    80006182:	43c8                	lw	a0,4(a5)
    80006184:	60a2                	ld	ra,8(sp)
    80006186:	6402                	ld	s0,0(sp)
    80006188:	0141                	addi	sp,sp,16
    8000618a:	8082                	ret

000000008000618c <plic_complete>:

// tell the PLIC we've served this IRQ.
void
plic_complete(int irq)
{
    8000618c:	1101                	addi	sp,sp,-32
    8000618e:	ec06                	sd	ra,24(sp)
    80006190:	e822                	sd	s0,16(sp)
    80006192:	e426                	sd	s1,8(sp)
    80006194:	1000                	addi	s0,sp,32
    80006196:	84aa                	mv	s1,a0
  int hart = cpuid();
    80006198:	b49fb0ef          	jal	80001ce0 <cpuid>
  *(uint32 *)PLIC_SCLAIM(hart) = irq;
    8000619c:	00d5151b          	slliw	a0,a0,0xd
    800061a0:	0c2017b7          	lui	a5,0xc201
    800061a4:	97aa                	add	a5,a5,a0
    800061a6:	c3c4                	sw	s1,4(a5)
}
    800061a8:	60e2                	ld	ra,24(sp)
    800061aa:	6442                	ld	s0,16(sp)
    800061ac:	64a2                	ld	s1,8(sp)
    800061ae:	6105                	addi	sp,sp,32
    800061b0:	8082                	ret

00000000800061b2 <free_desc>:
}

// mark a descriptor as free.
static void
free_desc(int i)
{
    800061b2:	1141                	addi	sp,sp,-16
    800061b4:	e406                	sd	ra,8(sp)
    800061b6:	e022                	sd	s0,0(sp)
    800061b8:	0800                	addi	s0,sp,16
  if (i >= NUM)
    800061ba:	479d                	li	a5,7
    800061bc:	04a7ca63          	blt	a5,a0,80006210 <free_desc+0x5e>
    panic("free_desc 1");
  if (disk.free[i])
    800061c0:	0001f797          	auipc	a5,0x1f
    800061c4:	fc078793          	addi	a5,a5,-64 # 80025180 <disk>
    800061c8:	97aa                	add	a5,a5,a0
    800061ca:	0187c783          	lbu	a5,24(a5)
    800061ce:	e7b9                	bnez	a5,8000621c <free_desc+0x6a>
    panic("free_desc 2");
  disk.desc[i].addr = 0;
    800061d0:	00451693          	slli	a3,a0,0x4
    800061d4:	0001f797          	auipc	a5,0x1f
    800061d8:	fac78793          	addi	a5,a5,-84 # 80025180 <disk>
    800061dc:	6398                	ld	a4,0(a5)
    800061de:	9736                	add	a4,a4,a3
    800061e0:	00073023          	sd	zero,0(a4)
  disk.desc[i].len = 0;
    800061e4:	6398                	ld	a4,0(a5)
    800061e6:	9736                	add	a4,a4,a3
    800061e8:	00072423          	sw	zero,8(a4)
  disk.desc[i].flags = 0;
    800061ec:	00071623          	sh	zero,12(a4)
  disk.desc[i].next = 0;
    800061f0:	00071723          	sh	zero,14(a4)
  disk.free[i] = 1;
    800061f4:	97aa                	add	a5,a5,a0
    800061f6:	4705                	li	a4,1
    800061f8:	00e78c23          	sb	a4,24(a5)
  wakeup(&disk.free[0]);
    800061fc:	0001f517          	auipc	a0,0x1f
    80006200:	f9c50513          	addi	a0,a0,-100 # 80025198 <disk+0x18>
    80006204:	a10fc0ef          	jal	80002414 <wakeup>
}
    80006208:	60a2                	ld	ra,8(sp)
    8000620a:	6402                	ld	s0,0(sp)
    8000620c:	0141                	addi	sp,sp,16
    8000620e:	8082                	ret
    panic("free_desc 1");
    80006210:	00002517          	auipc	a0,0x2
    80006214:	58850513          	addi	a0,a0,1416 # 80008798 <etext+0x798>
    80006218:	dd8fa0ef          	jal	800007f0 <panic>
    panic("free_desc 2");
    8000621c:	00002517          	auipc	a0,0x2
    80006220:	58c50513          	addi	a0,a0,1420 # 800087a8 <etext+0x7a8>
    80006224:	dccfa0ef          	jal	800007f0 <panic>

0000000080006228 <virtio_disk_init>:
{
    80006228:	1101                	addi	sp,sp,-32
    8000622a:	ec06                	sd	ra,24(sp)
    8000622c:	e822                	sd	s0,16(sp)
    8000622e:	e426                	sd	s1,8(sp)
    80006230:	e04a                	sd	s2,0(sp)
    80006232:	1000                	addi	s0,sp,32
  initlock(&disk.vdisk_lock, "virtio_disk");
    80006234:	00002597          	auipc	a1,0x2
    80006238:	58458593          	addi	a1,a1,1412 # 800087b8 <etext+0x7b8>
    8000623c:	0001f517          	auipc	a0,0x1f
    80006240:	06c50513          	addi	a0,a0,108 # 800252a8 <disk+0x128>
    80006244:	919fa0ef          	jal	80000b5c <initlock>
  if (*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    80006248:	100017b7          	lui	a5,0x10001
    8000624c:	4398                	lw	a4,0(a5)
    8000624e:	2701                	sext.w	a4,a4
    80006250:	747277b7          	lui	a5,0x74727
    80006254:	97678793          	addi	a5,a5,-1674 # 74726976 <_entry-0xb8d968a>
    80006258:	18f71063          	bne	a4,a5,800063d8 <virtio_disk_init+0x1b0>
      *R(VIRTIO_MMIO_VERSION) != 2 || *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    8000625c:	100017b7          	lui	a5,0x10001
    80006260:	0791                	addi	a5,a5,4 # 10001004 <_entry-0x6fffeffc>
    80006262:	439c                	lw	a5,0(a5)
    80006264:	2781                	sext.w	a5,a5
  if (*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    80006266:	4709                	li	a4,2
    80006268:	16e79863          	bne	a5,a4,800063d8 <virtio_disk_init+0x1b0>
      *R(VIRTIO_MMIO_VERSION) != 2 || *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    8000626c:	100017b7          	lui	a5,0x10001
    80006270:	07a1                	addi	a5,a5,8 # 10001008 <_entry-0x6fffeff8>
    80006272:	439c                	lw	a5,0(a5)
    80006274:	2781                	sext.w	a5,a5
    80006276:	16e79163          	bne	a5,a4,800063d8 <virtio_disk_init+0x1b0>
      *R(VIRTIO_MMIO_VENDOR_ID) != 0x554d4551) {
    8000627a:	100017b7          	lui	a5,0x10001
    8000627e:	47d8                	lw	a4,12(a5)
    80006280:	2701                	sext.w	a4,a4
      *R(VIRTIO_MMIO_VERSION) != 2 || *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80006282:	554d47b7          	lui	a5,0x554d4
    80006286:	55178793          	addi	a5,a5,1361 # 554d4551 <_entry-0x2ab2baaf>
    8000628a:	14f71763          	bne	a4,a5,800063d8 <virtio_disk_init+0x1b0>
  *R(VIRTIO_MMIO_STATUS) = status;
    8000628e:	100017b7          	lui	a5,0x10001
    80006292:	0607a823          	sw	zero,112(a5) # 10001070 <_entry-0x6fffef90>
  *R(VIRTIO_MMIO_STATUS) = status;
    80006296:	4705                	li	a4,1
    80006298:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    8000629a:	470d                	li	a4,3
    8000629c:	dbb8                	sw	a4,112(a5)
  uint64 features = *R(VIRTIO_MMIO_DEVICE_FEATURES);
    8000629e:	10001737          	lui	a4,0x10001
    800062a2:	4b14                	lw	a3,16(a4)
  features &= ~(1 << VIRTIO_RING_F_INDIRECT_DESC);
    800062a4:	c7ffe737          	lui	a4,0xc7ffe
    800062a8:	55f70713          	addi	a4,a4,1375 # ffffffffc7ffe55f <end+0xffffffff47fd929f>
  *R(VIRTIO_MMIO_DRIVER_FEATURES) = features;
    800062ac:	8ef9                	and	a3,a3,a4
    800062ae:	10001737          	lui	a4,0x10001
    800062b2:	d314                	sw	a3,32(a4)
  *R(VIRTIO_MMIO_STATUS) = status;
    800062b4:	472d                	li	a4,11
    800062b6:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    800062b8:	07078793          	addi	a5,a5,112
  status = *R(VIRTIO_MMIO_STATUS);
    800062bc:	439c                	lw	a5,0(a5)
    800062be:	0007891b          	sext.w	s2,a5
  if (!(status & VIRTIO_CONFIG_S_FEATURES_OK))
    800062c2:	8ba1                	andi	a5,a5,8
    800062c4:	12078063          	beqz	a5,800063e4 <virtio_disk_init+0x1bc>
  *R(VIRTIO_MMIO_QUEUE_SEL) = 0;
    800062c8:	100017b7          	lui	a5,0x10001
    800062cc:	0207a823          	sw	zero,48(a5) # 10001030 <_entry-0x6fffefd0>
  if (*R(VIRTIO_MMIO_QUEUE_READY))
    800062d0:	100017b7          	lui	a5,0x10001
    800062d4:	04478793          	addi	a5,a5,68 # 10001044 <_entry-0x6fffefbc>
    800062d8:	439c                	lw	a5,0(a5)
    800062da:	2781                	sext.w	a5,a5
    800062dc:	10079a63          	bnez	a5,800063f0 <virtio_disk_init+0x1c8>
  uint32 max = *R(VIRTIO_MMIO_QUEUE_NUM_MAX);
    800062e0:	100017b7          	lui	a5,0x10001
    800062e4:	03478793          	addi	a5,a5,52 # 10001034 <_entry-0x6fffefcc>
    800062e8:	439c                	lw	a5,0(a5)
    800062ea:	2781                	sext.w	a5,a5
  if (max == 0)
    800062ec:	10078863          	beqz	a5,800063fc <virtio_disk_init+0x1d4>
  if (max < NUM)
    800062f0:	471d                	li	a4,7
    800062f2:	10f77b63          	bgeu	a4,a5,80006408 <virtio_disk_init+0x1e0>
  disk.desc = kalloc();
    800062f6:	fd4fa0ef          	jal	80000aca <kalloc>
    800062fa:	0001f497          	auipc	s1,0x1f
    800062fe:	e8648493          	addi	s1,s1,-378 # 80025180 <disk>
    80006302:	e088                	sd	a0,0(s1)
  disk.avail = kalloc();
    80006304:	fc6fa0ef          	jal	80000aca <kalloc>
    80006308:	e488                	sd	a0,8(s1)
  disk.used = kalloc();
    8000630a:	fc0fa0ef          	jal	80000aca <kalloc>
    8000630e:	87aa                	mv	a5,a0
    80006310:	e888                	sd	a0,16(s1)
  if (!disk.desc || !disk.avail || !disk.used)
    80006312:	6088                	ld	a0,0(s1)
    80006314:	10050063          	beqz	a0,80006414 <virtio_disk_init+0x1ec>
    80006318:	0001f717          	auipc	a4,0x1f
    8000631c:	e7073703          	ld	a4,-400(a4) # 80025188 <disk+0x8>
    80006320:	0e070a63          	beqz	a4,80006414 <virtio_disk_init+0x1ec>
    80006324:	0e078863          	beqz	a5,80006414 <virtio_disk_init+0x1ec>
  memset(disk.desc, 0, PGSIZE);
    80006328:	6605                	lui	a2,0x1
    8000632a:	4581                	li	a1,0
    8000632c:	96bfa0ef          	jal	80000c96 <memset>
  memset(disk.avail, 0, PGSIZE);
    80006330:	0001f497          	auipc	s1,0x1f
    80006334:	e5048493          	addi	s1,s1,-432 # 80025180 <disk>
    80006338:	6605                	lui	a2,0x1
    8000633a:	4581                	li	a1,0
    8000633c:	6488                	ld	a0,8(s1)
    8000633e:	959fa0ef          	jal	80000c96 <memset>
  memset(disk.used, 0, PGSIZE);
    80006342:	6605                	lui	a2,0x1
    80006344:	4581                	li	a1,0
    80006346:	6888                	ld	a0,16(s1)
    80006348:	94ffa0ef          	jal	80000c96 <memset>
  *R(VIRTIO_MMIO_QUEUE_NUM) = NUM;
    8000634c:	100017b7          	lui	a5,0x10001
    80006350:	4721                	li	a4,8
    80006352:	df98                	sw	a4,56(a5)
  *R(VIRTIO_MMIO_QUEUE_DESC_LOW) = (uint64)disk.desc;
    80006354:	4098                	lw	a4,0(s1)
    80006356:	100017b7          	lui	a5,0x10001
    8000635a:	08e7a023          	sw	a4,128(a5) # 10001080 <_entry-0x6fffef80>
  *R(VIRTIO_MMIO_QUEUE_DESC_HIGH) = (uint64)disk.desc >> 32;
    8000635e:	40d8                	lw	a4,4(s1)
    80006360:	100017b7          	lui	a5,0x10001
    80006364:	08e7a223          	sw	a4,132(a5) # 10001084 <_entry-0x6fffef7c>
  *R(VIRTIO_MMIO_DRIVER_DESC_LOW) = (uint64)disk.avail;
    80006368:	649c                	ld	a5,8(s1)
    8000636a:	0007869b          	sext.w	a3,a5
    8000636e:	10001737          	lui	a4,0x10001
    80006372:	08d72823          	sw	a3,144(a4) # 10001090 <_entry-0x6fffef70>
  *R(VIRTIO_MMIO_DRIVER_DESC_HIGH) = (uint64)disk.avail >> 32;
    80006376:	9781                	srai	a5,a5,0x20
    80006378:	10001737          	lui	a4,0x10001
    8000637c:	08f72a23          	sw	a5,148(a4) # 10001094 <_entry-0x6fffef6c>
  *R(VIRTIO_MMIO_DEVICE_DESC_LOW) = (uint64)disk.used;
    80006380:	689c                	ld	a5,16(s1)
    80006382:	0007869b          	sext.w	a3,a5
    80006386:	10001737          	lui	a4,0x10001
    8000638a:	0ad72023          	sw	a3,160(a4) # 100010a0 <_entry-0x6fffef60>
  *R(VIRTIO_MMIO_DEVICE_DESC_HIGH) = (uint64)disk.used >> 32;
    8000638e:	9781                	srai	a5,a5,0x20
    80006390:	10001737          	lui	a4,0x10001
    80006394:	0af72223          	sw	a5,164(a4) # 100010a4 <_entry-0x6fffef5c>
  *R(VIRTIO_MMIO_QUEUE_READY) = 0x1;
    80006398:	10001737          	lui	a4,0x10001
    8000639c:	4785                	li	a5,1
    8000639e:	c37c                	sw	a5,68(a4)
    disk.free[i] = 1;
    800063a0:	00f48c23          	sb	a5,24(s1)
    800063a4:	00f48ca3          	sb	a5,25(s1)
    800063a8:	00f48d23          	sb	a5,26(s1)
    800063ac:	00f48da3          	sb	a5,27(s1)
    800063b0:	00f48e23          	sb	a5,28(s1)
    800063b4:	00f48ea3          	sb	a5,29(s1)
    800063b8:	00f48f23          	sb	a5,30(s1)
    800063bc:	00f48fa3          	sb	a5,31(s1)
  status |= VIRTIO_CONFIG_S_DRIVER_OK;
    800063c0:	00496913          	ori	s2,s2,4
  *R(VIRTIO_MMIO_STATUS) = status;
    800063c4:	100017b7          	lui	a5,0x10001
    800063c8:	0727a823          	sw	s2,112(a5) # 10001070 <_entry-0x6fffef90>
}
    800063cc:	60e2                	ld	ra,24(sp)
    800063ce:	6442                	ld	s0,16(sp)
    800063d0:	64a2                	ld	s1,8(sp)
    800063d2:	6902                	ld	s2,0(sp)
    800063d4:	6105                	addi	sp,sp,32
    800063d6:	8082                	ret
    panic("could not find virtio disk");
    800063d8:	00002517          	auipc	a0,0x2
    800063dc:	3f050513          	addi	a0,a0,1008 # 800087c8 <etext+0x7c8>
    800063e0:	c10fa0ef          	jal	800007f0 <panic>
    panic("virtio disk FEATURES_OK unset");
    800063e4:	00002517          	auipc	a0,0x2
    800063e8:	40450513          	addi	a0,a0,1028 # 800087e8 <etext+0x7e8>
    800063ec:	c04fa0ef          	jal	800007f0 <panic>
    panic("virtio disk should not be ready");
    800063f0:	00002517          	auipc	a0,0x2
    800063f4:	41850513          	addi	a0,a0,1048 # 80008808 <etext+0x808>
    800063f8:	bf8fa0ef          	jal	800007f0 <panic>
    panic("virtio disk has no queue 0");
    800063fc:	00002517          	auipc	a0,0x2
    80006400:	42c50513          	addi	a0,a0,1068 # 80008828 <etext+0x828>
    80006404:	becfa0ef          	jal	800007f0 <panic>
    panic("virtio disk max queue too short");
    80006408:	00002517          	auipc	a0,0x2
    8000640c:	44050513          	addi	a0,a0,1088 # 80008848 <etext+0x848>
    80006410:	be0fa0ef          	jal	800007f0 <panic>
    panic("virtio disk kalloc");
    80006414:	00002517          	auipc	a0,0x2
    80006418:	45450513          	addi	a0,a0,1108 # 80008868 <etext+0x868>
    8000641c:	bd4fa0ef          	jal	800007f0 <panic>

0000000080006420 <virtio_disk_rw>:
  return 0;
}

void
virtio_disk_rw(struct buf *b, int write)
{
    80006420:	7159                	addi	sp,sp,-112
    80006422:	f486                	sd	ra,104(sp)
    80006424:	f0a2                	sd	s0,96(sp)
    80006426:	eca6                	sd	s1,88(sp)
    80006428:	e8ca                	sd	s2,80(sp)
    8000642a:	e4ce                	sd	s3,72(sp)
    8000642c:	e0d2                	sd	s4,64(sp)
    8000642e:	fc56                	sd	s5,56(sp)
    80006430:	f85a                	sd	s6,48(sp)
    80006432:	f45e                	sd	s7,40(sp)
    80006434:	f062                	sd	s8,32(sp)
    80006436:	ec66                	sd	s9,24(sp)
    80006438:	1880                	addi	s0,sp,112
    8000643a:	8a2a                	mv	s4,a0
    8000643c:	8bae                	mv	s7,a1
  uint64 sector = b->blockno * (BSIZE / 512);
    8000643e:	00c52c83          	lw	s9,12(a0)
    80006442:	001c9c9b          	slliw	s9,s9,0x1
    80006446:	1c82                	slli	s9,s9,0x20
    80006448:	020cdc93          	srli	s9,s9,0x20

  acquire(&disk.vdisk_lock);
    8000644c:	0001f517          	auipc	a0,0x1f
    80006450:	e5c50513          	addi	a0,a0,-420 # 800252a8 <disk+0x128>
    80006454:	f7efa0ef          	jal	80000bd2 <acquire>
  for (int i = 0; i < 3; i++) {
    80006458:	4981                	li	s3,0
  for (int i = 0; i < NUM; i++) {
    8000645a:	44a1                	li	s1,8
      disk.free[i] = 0;
    8000645c:	0001fb17          	auipc	s6,0x1f
    80006460:	d24b0b13          	addi	s6,s6,-732 # 80025180 <disk>
  for (int i = 0; i < 3; i++) {
    80006464:	4a8d                	li	s5,3
  int idx[3];
  while (1) {
    if (alloc3_desc(idx) == 0) {
      break;
    }
    sleep_prepare(&disk.free[0]);
    80006466:	0001fc17          	auipc	s8,0x1f
    8000646a:	d32c0c13          	addi	s8,s8,-718 # 80025198 <disk+0x18>
    8000646e:	a0bd                	j	800064dc <virtio_disk_rw+0xbc>
      disk.free[i] = 0;
    80006470:	00fb0733          	add	a4,s6,a5
    80006474:	00070c23          	sb	zero,24(a4) # 10001018 <_entry-0x6fffefe8>
    idx[i] = alloc_desc();
    80006478:	c19c                	sw	a5,0(a1)
    if (idx[i] < 0) {
    8000647a:	0207c563          	bltz	a5,800064a4 <virtio_disk_rw+0x84>
  for (int i = 0; i < 3; i++) {
    8000647e:	2905                	addiw	s2,s2,1
    80006480:	0611                	addi	a2,a2,4 # 1004 <_entry-0x7fffeffc>
    80006482:	07590163          	beq	s2,s5,800064e4 <virtio_disk_rw+0xc4>
    idx[i] = alloc_desc();
    80006486:	85b2                	mv	a1,a2
  for (int i = 0; i < NUM; i++) {
    80006488:	0001f717          	auipc	a4,0x1f
    8000648c:	cf870713          	addi	a4,a4,-776 # 80025180 <disk>
    80006490:	87ce                	mv	a5,s3
    if (disk.free[i]) {
    80006492:	01874683          	lbu	a3,24(a4)
    80006496:	fee9                	bnez	a3,80006470 <virtio_disk_rw+0x50>
  for (int i = 0; i < NUM; i++) {
    80006498:	2785                	addiw	a5,a5,1
    8000649a:	0705                	addi	a4,a4,1
    8000649c:	fe979be3          	bne	a5,s1,80006492 <virtio_disk_rw+0x72>
    idx[i] = alloc_desc();
    800064a0:	57fd                	li	a5,-1
    800064a2:	c19c                	sw	a5,0(a1)
      for (int j = 0; j < i; j++)
    800064a4:	01205d63          	blez	s2,800064be <virtio_disk_rw+0x9e>
        free_desc(idx[j]);
    800064a8:	f9042503          	lw	a0,-112(s0)
    800064ac:	d07ff0ef          	jal	800061b2 <free_desc>
      for (int j = 0; j < i; j++)
    800064b0:	4785                	li	a5,1
    800064b2:	0127d663          	bge	a5,s2,800064be <virtio_disk_rw+0x9e>
        free_desc(idx[j]);
    800064b6:	f9442503          	lw	a0,-108(s0)
    800064ba:	cf9ff0ef          	jal	800061b2 <free_desc>
    sleep_prepare(&disk.free[0]);
    800064be:	8562                	mv	a0,s8
    800064c0:	ee9fb0ef          	jal	800023a8 <sleep_prepare>
    release(&disk.vdisk_lock);
    800064c4:	0001f917          	auipc	s2,0x1f
    800064c8:	de490913          	addi	s2,s2,-540 # 800252a8 <disk+0x128>
    800064cc:	854a                	mv	a0,s2
    800064ce:	f90fa0ef          	jal	80000c5e <release>
    sleep();
    800064d2:	f13fb0ef          	jal	800023e4 <sleep>
    acquire(&disk.vdisk_lock);
    800064d6:	854a                	mv	a0,s2
    800064d8:	efafa0ef          	jal	80000bd2 <acquire>
  for (int i = 0; i < 3; i++) {
    800064dc:	f9040613          	addi	a2,s0,-112
    800064e0:	894e                	mv	s2,s3
    800064e2:	b755                	j	80006486 <virtio_disk_rw+0x66>
  }

  // format the three descriptors.
  // qemu's virtio-blk.c reads them.

  struct virtio_blk_req *buf0 = &disk.ops[idx[0]];
    800064e4:	f9042503          	lw	a0,-112(s0)
    800064e8:	00451693          	slli	a3,a0,0x4

  if (write)
    800064ec:	0001f797          	auipc	a5,0x1f
    800064f0:	c9478793          	addi	a5,a5,-876 # 80025180 <disk>
    800064f4:	00a50713          	addi	a4,a0,10
    800064f8:	0712                	slli	a4,a4,0x4
    800064fa:	973e                	add	a4,a4,a5
    800064fc:	01703633          	snez	a2,s7
    80006500:	c710                	sw	a2,8(a4)
    buf0->type = VIRTIO_BLK_T_OUT; // write the disk
  else
    buf0->type = VIRTIO_BLK_T_IN; // read the disk
  buf0->reserved = 0;
    80006502:	00072623          	sw	zero,12(a4)
  buf0->sector = sector;
    80006506:	01973823          	sd	s9,16(a4)

  disk.desc[idx[0]].addr = (uint64)buf0;
    8000650a:	6398                	ld	a4,0(a5)
    8000650c:	9736                	add	a4,a4,a3
  struct virtio_blk_req *buf0 = &disk.ops[idx[0]];
    8000650e:	0a868613          	addi	a2,a3,168
    80006512:	963e                	add	a2,a2,a5
  disk.desc[idx[0]].addr = (uint64)buf0;
    80006514:	e310                	sd	a2,0(a4)
  disk.desc[idx[0]].len = sizeof(struct virtio_blk_req);
    80006516:	6390                	ld	a2,0(a5)
    80006518:	00d605b3          	add	a1,a2,a3
    8000651c:	4741                	li	a4,16
    8000651e:	c598                	sw	a4,8(a1)
  disk.desc[idx[0]].flags = VRING_DESC_F_NEXT;
    80006520:	4805                	li	a6,1
    80006522:	01059623          	sh	a6,12(a1)
  disk.desc[idx[0]].next = idx[1];
    80006526:	f9442703          	lw	a4,-108(s0)
    8000652a:	00e59723          	sh	a4,14(a1)

  disk.desc[idx[1]].addr = (uint64)b->data;
    8000652e:	0712                	slli	a4,a4,0x4
    80006530:	963a                	add	a2,a2,a4
    80006532:	058a0593          	addi	a1,s4,88
    80006536:	e20c                	sd	a1,0(a2)
  disk.desc[idx[1]].len = BSIZE;
    80006538:	0007b883          	ld	a7,0(a5)
    8000653c:	9746                	add	a4,a4,a7
    8000653e:	40000613          	li	a2,1024
    80006542:	c710                	sw	a2,8(a4)
  if (write)
    80006544:	001bb613          	seqz	a2,s7
    80006548:	0016161b          	slliw	a2,a2,0x1
    disk.desc[idx[1]].flags = 0; // device reads b->data
  else
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
  disk.desc[idx[1]].flags |= VRING_DESC_F_NEXT;
    8000654c:	00166613          	ori	a2,a2,1
    80006550:	00c71623          	sh	a2,12(a4)
  disk.desc[idx[1]].next = idx[2];
    80006554:	f9842583          	lw	a1,-104(s0)
    80006558:	00b71723          	sh	a1,14(a4)

  disk.info[idx[0]].status = 0xff; // device writes 0 on success
    8000655c:	00250613          	addi	a2,a0,2
    80006560:	0612                	slli	a2,a2,0x4
    80006562:	963e                	add	a2,a2,a5
    80006564:	577d                	li	a4,-1
    80006566:	00e60823          	sb	a4,16(a2)
  disk.desc[idx[2]].addr = (uint64)&disk.info[idx[0]].status;
    8000656a:	0592                	slli	a1,a1,0x4
    8000656c:	98ae                	add	a7,a7,a1
    8000656e:	03068713          	addi	a4,a3,48
    80006572:	973e                	add	a4,a4,a5
    80006574:	00e8b023          	sd	a4,0(a7)
  disk.desc[idx[2]].len = 1;
    80006578:	6398                	ld	a4,0(a5)
    8000657a:	972e                	add	a4,a4,a1
    8000657c:	01072423          	sw	a6,8(a4)
  disk.desc[idx[2]].flags = VRING_DESC_F_WRITE; // device writes the status
    80006580:	4689                	li	a3,2
    80006582:	00d71623          	sh	a3,12(a4)
  disk.desc[idx[2]].next = 0;
    80006586:	00071723          	sh	zero,14(a4)

  // record struct buf for virtio_disk_intr().
  b->disk = 1;
    8000658a:	010a2223          	sw	a6,4(s4)
  disk.info[idx[0]].b = b;
    8000658e:	01463423          	sd	s4,8(a2)

  // tell the device the first index in our chain of descriptors.
  disk.avail->ring[disk.avail->idx % NUM] = idx[0];
    80006592:	6794                	ld	a3,8(a5)
    80006594:	0026d703          	lhu	a4,2(a3)
    80006598:	8b1d                	andi	a4,a4,7
    8000659a:	0706                	slli	a4,a4,0x1
    8000659c:	96ba                	add	a3,a3,a4
    8000659e:	00a69223          	sh	a0,4(a3)

// fence for memory-mapped IO
static inline void
io_fence()
{
  asm volatile("fence iorw, iorw" ::: "memory");
    800065a2:	0ff0000f          	fence

  io_fence();

  // tell the device another avail ring entry is available.
  disk.avail->idx += 1; // not % NUM ...
    800065a6:	6798                	ld	a4,8(a5)
    800065a8:	00275783          	lhu	a5,2(a4)
    800065ac:	2785                	addiw	a5,a5,1
    800065ae:	00f71123          	sh	a5,2(a4)
    800065b2:	0ff0000f          	fence

  io_fence();

  *R(VIRTIO_MMIO_QUEUE_NOTIFY) = 0; // value is queue number
    800065b6:	100017b7          	lui	a5,0x10001
    800065ba:	0407a823          	sw	zero,80(a5) # 10001050 <_entry-0x6fffefb0>

  // Wait for virtio_disk_intr() to say request has finished.
  while (b->disk == 1) {
    800065be:	004a2783          	lw	a5,4(s4)
    sleep_prepare(b);
    release(&disk.vdisk_lock);
    800065c2:	0001f497          	auipc	s1,0x1f
    800065c6:	ce648493          	addi	s1,s1,-794 # 800252a8 <disk+0x128>
  while (b->disk == 1) {
    800065ca:	4905                	li	s2,1
    800065cc:	03079163          	bne	a5,a6,800065ee <virtio_disk_rw+0x1ce>
    sleep_prepare(b);
    800065d0:	8552                	mv	a0,s4
    800065d2:	dd7fb0ef          	jal	800023a8 <sleep_prepare>
    release(&disk.vdisk_lock);
    800065d6:	8526                	mv	a0,s1
    800065d8:	e86fa0ef          	jal	80000c5e <release>
    sleep();
    800065dc:	e09fb0ef          	jal	800023e4 <sleep>
    acquire(&disk.vdisk_lock);
    800065e0:	8526                	mv	a0,s1
    800065e2:	df0fa0ef          	jal	80000bd2 <acquire>
  while (b->disk == 1) {
    800065e6:	004a2783          	lw	a5,4(s4)
    800065ea:	ff2783e3          	beq	a5,s2,800065d0 <virtio_disk_rw+0x1b0>
  }

  disk.info[idx[0]].b = 0;
    800065ee:	f9042903          	lw	s2,-112(s0)
    800065f2:	00290713          	addi	a4,s2,2
    800065f6:	0712                	slli	a4,a4,0x4
    800065f8:	0001f797          	auipc	a5,0x1f
    800065fc:	b8878793          	addi	a5,a5,-1144 # 80025180 <disk>
    80006600:	97ba                	add	a5,a5,a4
    80006602:	0007b423          	sd	zero,8(a5)
    int flag = disk.desc[i].flags;
    80006606:	0001f997          	auipc	s3,0x1f
    8000660a:	b7a98993          	addi	s3,s3,-1158 # 80025180 <disk>
    8000660e:	00491713          	slli	a4,s2,0x4
    80006612:	0009b783          	ld	a5,0(s3)
    80006616:	97ba                	add	a5,a5,a4
    80006618:	00c7d483          	lhu	s1,12(a5)
    int nxt = disk.desc[i].next;
    8000661c:	854a                	mv	a0,s2
    8000661e:	00e7d903          	lhu	s2,14(a5)
    free_desc(i);
    80006622:	b91ff0ef          	jal	800061b2 <free_desc>
    if (flag & VRING_DESC_F_NEXT)
    80006626:	8885                	andi	s1,s1,1
    80006628:	f0fd                	bnez	s1,8000660e <virtio_disk_rw+0x1ee>
  free_chain(idx[0]);

  release(&disk.vdisk_lock);
    8000662a:	0001f517          	auipc	a0,0x1f
    8000662e:	c7e50513          	addi	a0,a0,-898 # 800252a8 <disk+0x128>
    80006632:	e2cfa0ef          	jal	80000c5e <release>
}
    80006636:	70a6                	ld	ra,104(sp)
    80006638:	7406                	ld	s0,96(sp)
    8000663a:	64e6                	ld	s1,88(sp)
    8000663c:	6946                	ld	s2,80(sp)
    8000663e:	69a6                	ld	s3,72(sp)
    80006640:	6a06                	ld	s4,64(sp)
    80006642:	7ae2                	ld	s5,56(sp)
    80006644:	7b42                	ld	s6,48(sp)
    80006646:	7ba2                	ld	s7,40(sp)
    80006648:	7c02                	ld	s8,32(sp)
    8000664a:	6ce2                	ld	s9,24(sp)
    8000664c:	6165                	addi	sp,sp,112
    8000664e:	8082                	ret

0000000080006650 <virtio_disk_intr>:

void
virtio_disk_intr()
{
    80006650:	1101                	addi	sp,sp,-32
    80006652:	ec06                	sd	ra,24(sp)
    80006654:	e822                	sd	s0,16(sp)
    80006656:	e426                	sd	s1,8(sp)
    80006658:	1000                	addi	s0,sp,32
  acquire(&disk.vdisk_lock);
    8000665a:	0001f497          	auipc	s1,0x1f
    8000665e:	b2648493          	addi	s1,s1,-1242 # 80025180 <disk>
    80006662:	0001f517          	auipc	a0,0x1f
    80006666:	c4650513          	addi	a0,a0,-954 # 800252a8 <disk+0x128>
    8000666a:	d68fa0ef          	jal	80000bd2 <acquire>
  // we've seen this interrupt, which the following line does.
  // this may race with the device writing new entries to
  // the "used" ring, in which case we may process the new
  // completion entries in this interrupt, and have nothing to do
  // in the next interrupt, which is harmless.
  *R(VIRTIO_MMIO_INTERRUPT_ACK) = *R(VIRTIO_MMIO_INTERRUPT_STATUS) & 0x3;
    8000666e:	100017b7          	lui	a5,0x10001
    80006672:	53b8                	lw	a4,96(a5)
    80006674:	8b0d                	andi	a4,a4,3
    80006676:	100017b7          	lui	a5,0x10001
    8000667a:	d3f8                	sw	a4,100(a5)
    8000667c:	0ff0000f          	fence
  io_fence();

  // the device increments disk.used->idx when it
  // adds an entry to the used ring.

  while (disk.used_idx != disk.used->idx) {
    80006680:	689c                	ld	a5,16(s1)
    80006682:	0204d703          	lhu	a4,32(s1)
    80006686:	0027d783          	lhu	a5,2(a5) # 10001002 <_entry-0x6fffeffe>
    8000668a:	04f70663          	beq	a4,a5,800066d6 <virtio_disk_intr+0x86>
    8000668e:	0ff0000f          	fence
    io_fence();
    int id = disk.used->ring[disk.used_idx % NUM].id;
    80006692:	6898                	ld	a4,16(s1)
    80006694:	0204d783          	lhu	a5,32(s1)
    80006698:	8b9d                	andi	a5,a5,7
    8000669a:	078e                	slli	a5,a5,0x3
    8000669c:	97ba                	add	a5,a5,a4
    8000669e:	43dc                	lw	a5,4(a5)

    if (disk.info[id].status != 0)
    800066a0:	00278713          	addi	a4,a5,2
    800066a4:	0712                	slli	a4,a4,0x4
    800066a6:	9726                	add	a4,a4,s1
    800066a8:	01074703          	lbu	a4,16(a4)
    800066ac:	e321                	bnez	a4,800066ec <virtio_disk_intr+0x9c>
      panic("virtio_disk_intr status");

    struct buf *b = disk.info[id].b;
    800066ae:	0789                	addi	a5,a5,2
    800066b0:	0792                	slli	a5,a5,0x4
    800066b2:	97a6                	add	a5,a5,s1
    800066b4:	6788                	ld	a0,8(a5)
    b->disk = 0; // disk is done with buf
    800066b6:	00052223          	sw	zero,4(a0)
    wakeup(b);
    800066ba:	d5bfb0ef          	jal	80002414 <wakeup>

    disk.used_idx += 1;
    800066be:	0204d783          	lhu	a5,32(s1)
    800066c2:	2785                	addiw	a5,a5,1
    800066c4:	17c2                	slli	a5,a5,0x30
    800066c6:	93c1                	srli	a5,a5,0x30
    800066c8:	02f49023          	sh	a5,32(s1)
  while (disk.used_idx != disk.used->idx) {
    800066cc:	6898                	ld	a4,16(s1)
    800066ce:	00275703          	lhu	a4,2(a4)
    800066d2:	faf71ee3          	bne	a4,a5,8000668e <virtio_disk_intr+0x3e>
  }

  release(&disk.vdisk_lock);
    800066d6:	0001f517          	auipc	a0,0x1f
    800066da:	bd250513          	addi	a0,a0,-1070 # 800252a8 <disk+0x128>
    800066de:	d80fa0ef          	jal	80000c5e <release>
}
    800066e2:	60e2                	ld	ra,24(sp)
    800066e4:	6442                	ld	s0,16(sp)
    800066e6:	64a2                	ld	s1,8(sp)
    800066e8:	6105                	addi	sp,sp,32
    800066ea:	8082                	ret
      panic("virtio_disk_intr status");
    800066ec:	00002517          	auipc	a0,0x2
    800066f0:	19450513          	addi	a0,a0,404 # 80008880 <etext+0x880>
    800066f4:	8fcfa0ef          	jal	800007f0 <panic>
	...

0000000080007000 <_trampoline>:
    80007000:	14051073          	csrw	sscratch,a0
    80007004:	02000537          	lui	a0,0x2000
    80007008:	357d                	addiw	a0,a0,-1 # 1ffffff <_entry-0x7e000001>
    8000700a:	0536                	slli	a0,a0,0xd
    8000700c:	02153423          	sd	ra,40(a0)
    80007010:	02253823          	sd	sp,48(a0)
    80007014:	02353c23          	sd	gp,56(a0)
    80007018:	04453023          	sd	tp,64(a0)
    8000701c:	04553423          	sd	t0,72(a0)
    80007020:	04653823          	sd	t1,80(a0)
    80007024:	04753c23          	sd	t2,88(a0)
    80007028:	f120                	sd	s0,96(a0)
    8000702a:	f524                	sd	s1,104(a0)
    8000702c:	fd2c                	sd	a1,120(a0)
    8000702e:	e150                	sd	a2,128(a0)
    80007030:	e554                	sd	a3,136(a0)
    80007032:	e958                	sd	a4,144(a0)
    80007034:	ed5c                	sd	a5,152(a0)
    80007036:	0b053023          	sd	a6,160(a0)
    8000703a:	0b153423          	sd	a7,168(a0)
    8000703e:	0b253823          	sd	s2,176(a0)
    80007042:	0b353c23          	sd	s3,184(a0)
    80007046:	0d453023          	sd	s4,192(a0)
    8000704a:	0d553423          	sd	s5,200(a0)
    8000704e:	0d653823          	sd	s6,208(a0)
    80007052:	0d753c23          	sd	s7,216(a0)
    80007056:	0f853023          	sd	s8,224(a0)
    8000705a:	0f953423          	sd	s9,232(a0)
    8000705e:	0fa53823          	sd	s10,240(a0)
    80007062:	0fb53c23          	sd	s11,248(a0)
    80007066:	11c53023          	sd	t3,256(a0)
    8000706a:	11d53423          	sd	t4,264(a0)
    8000706e:	11e53823          	sd	t5,272(a0)
    80007072:	11f53c23          	sd	t6,280(a0)
    80007076:	140022f3          	csrr	t0,sscratch
    8000707a:	06553823          	sd	t0,112(a0)
    8000707e:	00853103          	ld	sp,8(a0)
    80007082:	02053203          	ld	tp,32(a0)
    80007086:	01053283          	ld	t0,16(a0)
    8000708a:	00053303          	ld	t1,0(a0)
    8000708e:	12000073          	sfence.vma
    80007092:	18031073          	csrw	satp,t1
    80007096:	12000073          	sfence.vma
    8000709a:	9282                	jalr	t0

000000008000709c <userret>:
    8000709c:	0000100f          	fence.i
    800070a0:	12000073          	sfence.vma
    800070a4:	18051073          	csrw	satp,a0
    800070a8:	12000073          	sfence.vma
    800070ac:	02000537          	lui	a0,0x2000
    800070b0:	357d                	addiw	a0,a0,-1 # 1ffffff <_entry-0x7e000001>
    800070b2:	0536                	slli	a0,a0,0xd
    800070b4:	02853083          	ld	ra,40(a0)
    800070b8:	03053103          	ld	sp,48(a0)
    800070bc:	03853183          	ld	gp,56(a0)
    800070c0:	04053203          	ld	tp,64(a0)
    800070c4:	04853283          	ld	t0,72(a0)
    800070c8:	05053303          	ld	t1,80(a0)
    800070cc:	05853383          	ld	t2,88(a0)
    800070d0:	7120                	ld	s0,96(a0)
    800070d2:	7524                	ld	s1,104(a0)
    800070d4:	7d2c                	ld	a1,120(a0)
    800070d6:	6150                	ld	a2,128(a0)
    800070d8:	6554                	ld	a3,136(a0)
    800070da:	6958                	ld	a4,144(a0)
    800070dc:	6d5c                	ld	a5,152(a0)
    800070de:	0a053803          	ld	a6,160(a0)
    800070e2:	0a853883          	ld	a7,168(a0)
    800070e6:	0b053903          	ld	s2,176(a0)
    800070ea:	0b853983          	ld	s3,184(a0)
    800070ee:	0c053a03          	ld	s4,192(a0)
    800070f2:	0c853a83          	ld	s5,200(a0)
    800070f6:	0d053b03          	ld	s6,208(a0)
    800070fa:	0d853b83          	ld	s7,216(a0)
    800070fe:	0e053c03          	ld	s8,224(a0)
    80007102:	0e853c83          	ld	s9,232(a0)
    80007106:	0f053d03          	ld	s10,240(a0)
    8000710a:	0f853d83          	ld	s11,248(a0)
    8000710e:	10053e03          	ld	t3,256(a0)
    80007112:	10853e83          	ld	t4,264(a0)
    80007116:	11053f03          	ld	t5,272(a0)
    8000711a:	11853f83          	ld	t6,280(a0)
    8000711e:	7928                	ld	a0,112(a0)
    80007120:	10200073          	sret
	...
