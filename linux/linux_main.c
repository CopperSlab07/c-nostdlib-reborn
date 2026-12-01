#include "linux_header.h"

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

ssize_t write_safe(int fd, const void *cbuf, size_t nbyte){
    ssize_t result = 0;
    if(nbyte > 0 && cbuf != NULL) result = write(fd, cbuf, nbyte);
    return result;
}

void write_newline(int fd){
    write_safe(fd, "\n", 1);
}

void write_digit(int fd, char digit){
    char buffer[1] = {digit};
    write_safe(fd, buffer, 1);
    //write_newline(fd);
}

//VERY DUMB INPLEMENTATION BELOW - DO NOT USE UNLESS FOR EDUCATIONAL PURPOSES
void *memset(void *dest, int ch, size_t count){
    void *result = dest;
    while(count){
        *(unsigned char*)dest = (unsigned char)ch;
        dest++;
        count--;
    }
    return result;
}

int main(int argc, char **argv/*, char **env*/){
    char **arguments = argv;
    //char **environments = env;
    if(argc < 1){
        write(1, "--------------\n", 15);
        write(1, "|Hello world!|\n", 15);
        write(1, "--------------\n", 15);
    }

    else {
        write(1, "--------------\n", 15);
        for(int i = 0; i < argc; i++){
            write(1, "- |", 3);
            write(1, arguments[i], cstring_len(arguments[i]));
            write(1, "|\n", 2);
        }
//DANGEROUS! - FOR DEMONSTRATION PURPOSES ONLY! - DO NOT USE!
/*
        write(1, "--------------\n", 15);
        for(int i = 0; environments[i] != NULL; i++){
            write(1, "- |", 3);
            write_safe(1, environments[i], cstring_len(environments[i]));
            write(1, "|\n", 2);
        }
*/
    }

    return 0;
}
