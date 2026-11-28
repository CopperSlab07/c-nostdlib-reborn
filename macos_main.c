#define NULL (void*)0

typedef long long int          ssize_t;
typedef unsigned long long int size_t;

typedef size_t  user_size_t;
typedef ssize_t user_ssize_t;
typedef size_t  user_addr_t;
typedef char   *caddr_t;
typedef ssize_t off_t;

extern int errno;
extern user_ssize_t write(int fd, user_addr_t cbuf, user_size_t nbyte);
extern user_addr_t mmap(caddr_t addr, size_t len, int prot, int flags, int fd, off_t pos);
extern int munmap(caddr_t addr, size_t len);

#define PROT_NONE       0x00    /* [MC2] no permissions */
#define PROT_READ       0x01    /* [MC2] pages can be read */
#define PROT_WRITE      0x02    /* [MC2] pages can be written */
#define PROT_EXEC       0x04    /* [MC2] pages can be executed */

#define MAP_SHARED      0x0001 /* [MF|SHM] share changes */
#define MAP_PRIVATE     0x0002 /* [MF|SHM] changes are private */
#define MAP_ANON        0x1000 /* allocated from memory, swap space */
#define MAP_JIT         0x0800 /* Allocate a region that will be used for JIT purposes */
#define MAP_FAILED      ((void *)-1)    /* [MF|SHM] mmap failed */

user_ssize_t write_safe(int fd, user_addr_t cbuf, user_size_t nbyte){
    user_ssize_t result = 0;
    if(nbyte > 0 && cbuf != (user_addr_t)0) result = write(fd, cbuf, nbyte);
    return result;
}

size_t cstring_len(char *cstring){
    size_t result = 0;
    if(cstring == NULL) return result;
    char *pointer = cstring;
    while (*pointer != '\0'){
        pointer++;
        result++;
    }
    return result;
}

int main(int argc, char **argv/*, char **env*/){
    char **arguments = argv;
    //char **environments = env;
    if(argc <= 1){
        write(1, (user_addr_t)"--------------\n", 15);
        write(1, (user_addr_t)"|Hello world!|\n", 15);
        write(1, (user_addr_t)"--------------\n", 15);
    }

    else {
        write(1, (user_addr_t)"--------------\n", 15);
        for(int i = 0; i < argc; i++){
            write(1, (user_addr_t)"- |", 3);
            write(1, (user_addr_t)arguments[i], cstring_len(arguments[i]));
            write(1, (user_addr_t)"|\n", 2);
        }
//DANGEROUS! - FOR DEMONSTRATION PURPOSES ONLY! - DO NOT USE!
/*
        write(1, (user_addr_t)"--------------\n", 15);
        for(int i = 0; environments[i] != NULL; i++){
            write(1, (user_addr_t)"- |", 3);
            write_safe(1, (user_addr_t)environments[i], cstring_len(environments[i]));
            write(1, (user_addr_t)"|\n", 2);
        }
*/
    }

    write(1, (user_addr_t)"--------------\n", 15);
    char *test = (void*)mmap(NULL, PAGE_SIZE, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANON | MAP_JIT, -1, 0);
    if(test == MAP_FAILED){
        write(1, (user_addr_t)"mmap failed!\n", cstring_len("mmap failed!\n"));
    }

    else {
        write(1, (user_addr_t)"- |", 3);
        test[1024] = 10;
        test[PAGE_SIZE - 1] = 0;
        write(1, (user_addr_t)test, PAGE_SIZE);
        write(1, (user_addr_t)"|\n", 2);
        munmap(test, PAGE_SIZE);
    }
    write(1, (user_addr_t)"--------------\n", 15);
    return 0;
}
