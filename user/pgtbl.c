#include "kernel/types.h"
#include "kernel/stat.h"
#include "user/user.h"
#include "kernel/vmstat.h"

void
print_vmstat(char *label)
{
  struct vmstat st;
  if (vmstat(&st) < 0) {
    printf("FAIL: vmstat failed\n");
    exit(1);
  }
  printf("[%s] sz=%lu resident=%lu lazy=%lu ptpages=%lu freepages=%lu\n",
         label, st.sz, st.resident, st.lazy, st.ptpages, st.freepages);
}

int
main(int argc, char *argv[])
{
  printf("=== Page Table Dump ===\n");
  vmprint();

  printf("\n=== vmstat Lazy Allocation Test ===\n");
  print_vmstat("initial");

  // Allocate 3 pages lazily (sbrk raises p->sz without mapping pages yet)
  char *p = sbrk(3 * 4096);
  print_vmstat("after sbrk(3 pages)");

  // Touch the first lazy page to trigger a page fault and map it
  p[0] = 'A';
  print_vmstat("after touching page 0");

  exit(0);
}
