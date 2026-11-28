#include <stdio.h>
#include <string.h>
#include <errno.h>
#include <sys/mman.h>

int main(){
    char *test = (void*)mmap(NULL, 1024, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANON | MAP_JIT, -1, 0);
    if(test == MAP_FAILED || errno){
        fprintf(stderr, "Failed to mmap: Errno: %d, %s", errno, strerror(errno));
        return 0;
    }
    test[0] = 'a';
    printf("%s    ", test);
    munmap(test, 1024);
    if(errno){
        fprintf(stderr, "Failed to munmap: Errno: %d, %s", errno, strerror(errno));
    }
    printf("All success!");
    return 0;
}
