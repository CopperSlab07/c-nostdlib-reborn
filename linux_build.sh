#!/bin/sh

set -xe

# Linux
# nasm -g -f elf64 -o linux_header.o linux_header.asm
# clang -std=c11 -Wall -Wextra -DPAGE_SIZE=$(getconf PAGE_SIZE) -nobuiltininc -nostdlib -nostdinc -ffreestanding -fno-stack-protector -static -g -o run linux_main.c linux_header.o

nasm -g -f elf64 -o linux_header.o linux_header.asm
tcc -std=c11 -Wall -Wextra -DPAGE_SIZE=$(getconf PAGE_SIZE) -nostdlib -nostdinc -ffreestanding -fno-stack-protector -static -ggdb -o run linux_main.c linux_header.o
./run
