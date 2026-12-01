section .text
extern _main
global syscall_bsd
global _write_bsd
global start
        
syscall_bsd:
        add rax, 0x2000000
        syscall
        ret

_write_bsd:
        mov rax, 4
        call syscall_bsd
        ret

_exit_bsd:
        mov rax, 1
        call syscall_bsd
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
        call _exit_bsd
        ret
