#include "kernel/types.h"
#include "kernel/stat.h"
#include "user/user.h"
#include "user/uthread.h"

struct mutex lock;
volatile int shared_counter = 0;

void
worker(void *arg)
{
  int id = (int)(uint64)arg;
  for (int i = 0; i < 5; i++) {
    mutex_lock(&lock);
    int tmp = shared_counter;
    thread_yield(); // Force context switch while holding lock to test mutex!
    shared_counter = tmp + 1;
    mutex_unlock(&lock);

    printf("thread %d (arg=%d) iteration %d\n", thread_self(), id, i);
    thread_yield();
  }
}

int
main(int argc, char *argv[])
{
  thread_init();
  printf("main thread id: %d\n", thread_self());

  int tids[3];
  for (int i = 0; i < 3; i++) {
    tids[i] = thread_create(worker, (void *)(uint64)(i + 1));
    if (tids[i] < 0) {
      printf("FAIL: thread_create failed\n");
      exit(1);
    }
  }

  for (int i = 0; i < 3; i++) {
    if (thread_join(tids[i]) < 0) {
      printf("FAIL: thread_join failed for %d\n", tids[i]);
      exit(1);
    }
  }

  printf("shared_counter = %d (expected 15)\n", shared_counter);
  if (shared_counter != 15) {
    printf("FAIL: mutex did not protect shared_counter\n");
    exit(1);
  }

  printf("uthreadtest: ALL CHECKS PASSED\n");
  exit(0);
}
