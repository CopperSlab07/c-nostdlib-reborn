#!/bin/sh

set -xe

# MacOS
nasm -g -f macho64 -o macos_header.o macos_header.asm
clang --std=c11 -Wall -Wextra -nostdlib -nostdinc -ffreestanding -fno-stack-protector -static -g -o run main.c macos_header.o
./run
