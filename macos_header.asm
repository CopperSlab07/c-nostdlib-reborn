section .text
extern _main
global _write
global _mmap
global _munmap
global start
global syscall_bsd

_write:
        mov rax, 4
        call syscall_bsd
        ret

_mmap:
        mov rax, 197
        call syscall_bsd
        ret

_munmap:
        mov rax, 73
        call syscall_bsd
        ret
        
syscall_bsd:
        add rax, 0x2000000
        syscall
        ret
        
start:
        pop rdi
        pop rcx
        lea rsi, [rsp]
        dec rdi

;;DANGEROUS! - FOR DEMONSTRATION PURPOSES ONLY! - DO NOT USE!
        ;lea rdx, [rsp + 16 + (rdi) * 8]

        call _main
        mov rdi, rax
        mov rax, 1
        call syscall_bsd
        ret
