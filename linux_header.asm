section .text
extern main
global read
global write
global open
global close
global mmap
global munmap
global exit
global _start

read:
        mov rax, 1
        syscall
        ret

write:
        mov rax, 1
        syscall
        ret

open:
        mov rax, 2
        syscall
        ret
        
close:
        mov rax, 3
        syscall
        ret
        
mmap:
        mov rax, 9
        syscall
        ret

munmap:
        mov rax, 11
        syscall
        ret

exit:
        mov rax, 60
        syscall
        ret
        
_start:
        pop rdi
        pop rcx
        lea rsi, [rsp]
        dec rdi

;;DANGEROUS! - FOR DEMONSTRATION PURPOSES ONLY! - DO NOT USE!
        ;lea rdx, [rsp + 16 + (rdi) * 8]

        call main
        mov rdi, rax
        call exit
        ret
