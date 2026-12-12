#include "kernel/types.h"
#include "kernel/stat.h"
#include "user/user.h"
#include "user/uthread.h"

#define MAX_THREAD  8
#define STACK_SIZE  8192

// Thread states
#define T_FREE      0
#define T_RUNNING   1
#define T_RUNNABLE  2
#define T_EXITED    3

struct context {
  uint64 ra;
  uint64 sp;
  uint64 s0;
  uint64 s1;
  uint64 s2;
  uint64 s3;
  uint64 s4;
  uint64 s5;
  uint64 s6;
  uint64 s7;
  uint64 s8;
  uint64 s9;
  uint64 s10;
  uint64 s11;
};

struct thread {
  int state;
  struct context ctx;
  void (*fn)(void *);
  void *arg;
  char stack[STACK_SIZE];
};

static struct thread threads[MAX_THREAD];
static int current_tid = 0;

extern void thread_switch(struct context *old, struct context *new);

// Entry trampoline for newly created threads
static void
thread_entry(void)
{
  struct thread *t = &threads[current_tid];
  t->fn(t->arg);
  thread_exit();
}

void
thread_init(void)
{
  for (int i = 0; i < MAX_THREAD; i++) {
    threads[i].state = T_FREE;
  }
  threads[0].state = T_RUNNING;
  current_tid = 0;
}

int
thread_self(void)
{
  return current_tid;
}

int
thread_create(void (*fn)(void *), void *arg)
{
  int tid = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    if (threads[i].state == T_FREE) {
      tid = i;
      break;
    }
  }
  if (tid < 0) {
    return -1;
  }

  struct thread *t = &threads[tid];
  memset(&t->ctx, 0, sizeof(t->ctx));
  t->fn = fn;
  t->arg = arg;

  // Stack grows downward; keep 16-byte alignment at top of stack
  uint64 sp = (uint64)(t->stack + STACK_SIZE);
  sp &= ~0xFUL;

  t->ctx.sp = sp;
  t->ctx.ra = (uint64)thread_entry;
  t->state = T_RUNNABLE;

  return tid;
}

void
thread_yield(void)
{
  int next = -1;
  for (int i = 1; i < MAX_THREAD; i++) {
    int cand = (current_tid + i) % MAX_THREAD;
    if (threads[cand].state == T_RUNNABLE) {
      next = cand;
      break;
    }
  }

  // If no other thread is runnable, return immediately
  if (next < 0) {
    return;
  }

  int prev = current_tid;
  if (threads[prev].state == T_RUNNING) {
    threads[prev].state = T_RUNNABLE;
  }
  threads[next].state = T_RUNNING;
  current_tid = next;

  thread_switch(&threads[prev].ctx, &threads[next].ctx);
}

void
thread_exit(void)
{
  threads[current_tid].state = T_EXITED;
  thread_yield();

  // If no runnable threads remain, terminate process
  exit(0);
}

int
thread_join(int tid)
{
  if (tid < 0 || tid >= MAX_THREAD || tid == current_tid) {
    return -1;
  }
  if (threads[tid].state == T_FREE) {
    return -1;
  }

  while (threads[tid].state != T_EXITED) {
    thread_yield();
  }

  // Reap thread and free its slot
  threads[tid].state = T_FREE;
  return 0;
}

void
mutex_lock(struct mutex *m)
{
  while (__sync_lock_test_and_set(&m->locked, 1) != 0) {
    thread_yield();
  }
}

void
mutex_unlock(struct mutex *m)
{
  __sync_lock_release(&m->locked);
}
