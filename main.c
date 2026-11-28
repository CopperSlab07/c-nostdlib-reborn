#define NULL (void*)0

typedef long long int          ssize_t;
typedef unsigned long long int size_t;

typedef size_t  user_size_t;
typedef ssize_t user_ssize_t;
typedef size_t  user_addr_t;

extern user_ssize_t write(int fd, user_addr_t cbuf, user_size_t nbyte);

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
        write(1, (user_addr_t)"--------------\n", 15);
    }

    return 0;
}
