#include "macos_header.h"

#define TOTAL_CAPACITY (4 * 1024 * 1024)
static unsigned char heap[TOTAL_CAPACITY];

int main(void){
    println("--------------");
    println("|Hello world!|");
    println("--------------");
    return 0;
}
