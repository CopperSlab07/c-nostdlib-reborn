#ifndef MACOS_HEADER
#define MACOS_HEADER

#include "../cross.h"

typedef size_t addr_t;

//extern int errno;
extern ssize_t write_bsd(int fd, addr_t cbuf, size_t nbyte);
ssize_t write(int fd, addr_t cbuf, size_t nbyte){
    return write_bsd(fd, cbuf, nbyte);
}

ssize_t print(char *cstring){
    ssize_t result = 0;
    size_t len = cstring_len(cstring);
    if(len > 0 && cstring != (addr_t)0) result = write(1, (addr_t)cstring, len);
    return result;
}

ssize_t println(char *cstring){
    ssize_t result = 0;
    result = print(cstring);
    print("\n");
    return result;
}

#endif //MACOS_HEADER
