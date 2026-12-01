#ifndef _CROSS_H
#define _CROSS_H

#define NULL (void*)0

typedef long long int          ssize_t;
typedef unsigned long long int size_t;

typedef struct {
    char *begin;
    size_t length;
} String_Slice;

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

//DUMB IMPLEMENTATION AHEAD!
void *memset(void *ptr, int value, size_t count){
    if(count == 0) return ptr;
    void *result = ptr;
    while(count){
        *(unsigned char*)ptr = (unsigned char)value;
        ptr++;
        count--;
    }
    return result;
}

void *memcpy(void restrict *dest, void restrict *src, size_t count){
    if(count == 0) return dest;
    void *result = dest;
    while(count){
        *(unsigned char*)dest = *(unsigned char*)src;
        dest++;
        src++;
        count--;
    }
    return result;
}

void *memmove(void *dest, void *src, size_t count){
    if(dest - src == 0 || count == 0 || dest == NULL) return dest;
    if(src == NULL) return NULL;
    void *result = dest;
    if(dest > src){
        (unsigned char*)dest += count;
        (unsigned char*)src += count;
        while(count){
            *(unsigned char*)(dest) = *(unsigned char*)(src);
            *(unsigned char*)(src) = (unsigned char)'0';
            dest--;
            src--;
            count--;
        }
    }
    else{
        while(count){
            *(unsigned char*)(dest) = *(unsigned char*)(src);
            *(unsigned char*)(src) = (unsigned char)'0';
            dest++;
            src++;
            count--;
        }
    }
    return result;
}

#endif //_CROSS_H
