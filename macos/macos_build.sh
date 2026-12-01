#!/bin/sh

set -xe

# MacOS
# nasm -g -f macho64 -o macos_header.o macos_header.asm
# clang -std=c11 -Wall -Wextra -DPAGE_SIZE=$(getconf PAGE_SIZE) -nobuiltininc -nostdlib -nostdinc -ffreestanding -fno-stack-protector -static -g -o run macos_main.c macos_header.o
nasm -g -f elf64 -o macos_header.o macos_header.asm
tcc -std=c11 -Wall -Wextra -nostdlib -nostdinc -ffreestanding -fno-stack-protector -static -g -o run macos_main.c macos_header.o
tcc -std=c11 -Wall -Wextra -DPAGE_SIZE=$(getconf PAGE_SIZE) -nostdlib -nostdinc -ffreestanding -fno-stack-protector -static -g -o heap_emu heap_emu.c macos_header.o
# clang -std=c11 -Wall -Wextra -DPAGE_SIZE=$(getconf PAGE_SIZE) -nostdlib -nostdinc -ffreestanding -fno-stack-protector -static -g -S -fverbose-asm -x c -o output.asm macos_header.h
./run
./heap_emu
