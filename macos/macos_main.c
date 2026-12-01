#include "macos_header.h"

int main(int argc, char **argv/*, char **env*/){
    char **arguments = argv;
    //char **environments = env;
    if(argc <= 1){
        println("--------------");
        println("|Hello world!|");
        println("--------------");
    }

    else {
        println("--------------");
        for(int i = 0; i < argc; i++){
            print("- |");
            print(arguments[i]);
            println("|");
        }
//DANGEROUS! - FOR DEMONSTRATION PURPOSES ONLY! - DO NOT USE!
/*
        print("--------------\n");
        for(int i = 0; environments[i] != NULL; i++){
            print("- |", 3);
            print(environments[i]);
            print("|\n", 2);
        }
*/
    }

    println("--------------");
    char buffer[32] = {0};
    char *ptr = &buffer[0];
    memset(buffer, 'a', 32);
    memset(buffer, 'b', 16);
    write(1, (addr_t)buffer, 32);
    println(" <");
    println("--------------");
    memmove((void*)(buffer + 10), buffer, 5);
    write(1, (addr_t)buffer, 32);
    println(" <");
    println("--------------");

    println("--------------");
    return 0;
}
