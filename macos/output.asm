	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 12, 0	sdk_version 13, 1
	.file	1 "/Users/sleepderived07/programming/c-nostdlib/macos" "macos_header.h"
	.globl	_syscall                        ## -- Begin function syscall
	.p2align	4, 0x90
_syscall:                               ## @syscall
Lfunc_begin0:
	.loc	1 13 0                          ## macos_header.h:13:0
	.cfi_sections .debug_frame
	.cfi_startproc
## %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$64, %rsp
	movq	16(%rbp), %rax
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movq	%rdx, -24(%rbp)
	movq	%rcx, -32(%rbp)
	movq	%r8, -40(%rbp)
	movq	%r9, -48(%rbp)
Ltmp0:
	.loc	1 14 24 prologue_end            ## macos_header.h:14:24
	movq	-8(%rbp), %rdi
	.loc	1 14 30 is_stmt 0               ## macos_header.h:14:30
	movq	-16(%rbp), %rsi
	.loc	1 14 36                         ## macos_header.h:14:36
	movq	-24(%rbp), %rdx
	.loc	1 14 42                         ## macos_header.h:14:42
	movq	-32(%rbp), %rcx
	.loc	1 14 48                         ## macos_header.h:14:48
	movq	-40(%rbp), %r8
	.loc	1 14 54                         ## macos_header.h:14:54
	movq	-48(%rbp), %r9
	.loc	1 14 60                         ## macos_header.h:14:60
	movq	16(%rbp), %rax
	.loc	1 14 12                         ## macos_header.h:14:12
	movq	%rax, (%rsp)
	callq	_syscall_bsd
	.loc	1 14 5                          ## macos_header.h:14:5
	addq	$64, %rsp
	popq	%rbp
	retq
Ltmp1:
Lfunc_end0:
	.cfi_endproc
                                        ## -- End function
	.globl	_write                          ## -- Begin function write
	.p2align	4, 0x90
_write:                                 ## @write
Lfunc_begin1:
	.loc	1 17 0 is_stmt 1                ## macos_header.h:17:0
	.cfi_startproc
## %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$32, %rsp
	movl	%edi, -4(%rbp)
	movq	%rsi, -16(%rbp)
	movq	%rdx, -24(%rbp)
Ltmp2:
	.loc	1 18 27 prologue_end            ## macos_header.h:18:27
	movslq	-4(%rbp), %rsi
	.loc	1 18 40 is_stmt 0               ## macos_header.h:18:40
	movq	-16(%rbp), %rdx
	.loc	1 18 55                         ## macos_header.h:18:55
	movq	-24(%rbp), %rcx
	.loc	1 18 12                         ## macos_header.h:18:12
	movl	$4, %edi
	xorl	%eax, %eax
	movl	%eax, %r9d
	movq	%r9, %r8
	movq	$0, (%rsp)
	callq	_syscall_bsd
	.loc	1 18 5                          ## macos_header.h:18:5
	addq	$32, %rsp
	popq	%rbp
	retq
Ltmp3:
Lfunc_end1:
	.cfi_endproc
                                        ## -- End function
	.section	__DWARF,__debug_abbrev,regular,debug
Lsection_abbrev:
	.byte	1                               ## Abbreviation Code
	.byte	17                              ## DW_TAG_compile_unit
	.byte	1                               ## DW_CHILDREN_yes
	.byte	37                              ## DW_AT_producer
	.byte	14                              ## DW_FORM_strp
	.byte	19                              ## DW_AT_language
	.byte	5                               ## DW_FORM_data2
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.ascii	"\202|"                         ## DW_AT_LLVM_sysroot
	.byte	14                              ## DW_FORM_strp
	.ascii	"\357\177"                      ## DW_AT_APPLE_sdk
	.byte	14                              ## DW_FORM_strp
	.byte	16                              ## DW_AT_stmt_list
	.byte	23                              ## DW_FORM_sec_offset
	.byte	27                              ## DW_AT_comp_dir
	.byte	14                              ## DW_FORM_strp
	.byte	17                              ## DW_AT_low_pc
	.byte	1                               ## DW_FORM_addr
	.byte	18                              ## DW_AT_high_pc
	.byte	6                               ## DW_FORM_data4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	2                               ## Abbreviation Code
	.byte	22                              ## DW_TAG_typedef
	.byte	0                               ## DW_CHILDREN_no
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	11                              ## DW_FORM_data1
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	3                               ## Abbreviation Code
	.byte	36                              ## DW_TAG_base_type
	.byte	0                               ## DW_CHILDREN_no
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	62                              ## DW_AT_encoding
	.byte	11                              ## DW_FORM_data1
	.byte	11                              ## DW_AT_byte_size
	.byte	11                              ## DW_FORM_data1
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	4                               ## Abbreviation Code
	.byte	46                              ## DW_TAG_subprogram
	.byte	1                               ## DW_CHILDREN_yes
	.byte	17                              ## DW_AT_low_pc
	.byte	1                               ## DW_FORM_addr
	.byte	18                              ## DW_AT_high_pc
	.byte	6                               ## DW_FORM_data4
	.byte	64                              ## DW_AT_frame_base
	.byte	24                              ## DW_FORM_exprloc
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	11                              ## DW_FORM_data1
	.byte	39                              ## DW_AT_prototyped
	.byte	25                              ## DW_FORM_flag_present
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	63                              ## DW_AT_external
	.byte	25                              ## DW_FORM_flag_present
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	5                               ## Abbreviation Code
	.byte	5                               ## DW_TAG_formal_parameter
	.byte	0                               ## DW_CHILDREN_no
	.byte	2                               ## DW_AT_location
	.byte	24                              ## DW_FORM_exprloc
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	11                              ## DW_FORM_data1
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	0                               ## EOM(3)
	.section	__DWARF,__debug_info,regular,debug
Lsection_info:
Lcu_begin0:
.set Lset0, Ldebug_info_end0-Ldebug_info_start0 ## Length of Unit
	.long	Lset0
Ldebug_info_start0:
	.short	4                               ## DWARF version number
.set Lset1, Lsection_abbrev-Lsection_abbrev ## Offset Into Abbrev. Section
	.long	Lset1
	.byte	8                               ## Address Size (in bytes)
	.byte	1                               ## Abbrev [1] 0xb:0x11e DW_TAG_compile_unit
	.long	0                               ## DW_AT_producer
	.short	12                              ## DW_AT_language
	.long	49                              ## DW_AT_name
	.long	64                              ## DW_AT_LLVM_sysroot
	.long	116                             ## DW_AT_APPLE_sdk
.set Lset2, Lline_table_start0-Lsection_line ## DW_AT_stmt_list
	.long	Lset2
	.long	127                             ## DW_AT_comp_dir
	.quad	Lfunc_begin0                    ## DW_AT_low_pc
.set Lset3, Lfunc_end1-Lfunc_begin0     ## DW_AT_high_pc
	.long	Lset3
	.byte	2                               ## Abbrev [2] 0x32:0xb DW_TAG_typedef
	.long	61                              ## DW_AT_type
	.long	178                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	6                               ## DW_AT_decl_line
	.byte	3                               ## Abbrev [3] 0x3d:0x7 DW_TAG_base_type
	.long	186                             ## DW_AT_name
	.byte	5                               ## DW_AT_encoding
	.byte	8                               ## DW_AT_byte_size
	.byte	4                               ## Abbrev [4] 0x44:0x7c DW_TAG_subprogram
	.quad	Lfunc_begin0                    ## DW_AT_low_pc
.set Lset4, Lfunc_end0-Lfunc_begin0     ## DW_AT_high_pc
	.long	Lset4
	.byte	1                               ## DW_AT_frame_base
	.byte	86
	.long	196                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	13                              ## DW_AT_decl_line
                                        ## DW_AT_prototyped
	.long	50                              ## DW_AT_type
                                        ## DW_AT_external
	.byte	5                               ## Abbrev [5] 0x5d:0xe DW_TAG_formal_parameter
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	120
	.long	210                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	13                              ## DW_AT_decl_line
	.long	50                              ## DW_AT_type
	.byte	5                               ## Abbrev [5] 0x6b:0xe DW_TAG_formal_parameter
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	112
	.long	215                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	13                              ## DW_AT_decl_line
	.long	50                              ## DW_AT_type
	.byte	5                               ## Abbrev [5] 0x79:0xe DW_TAG_formal_parameter
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	104
	.long	220                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	13                              ## DW_AT_decl_line
	.long	50                              ## DW_AT_type
	.byte	5                               ## Abbrev [5] 0x87:0xe DW_TAG_formal_parameter
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	96
	.long	225                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	13                              ## DW_AT_decl_line
	.long	50                              ## DW_AT_type
	.byte	5                               ## Abbrev [5] 0x95:0xe DW_TAG_formal_parameter
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	88
	.long	230                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	13                              ## DW_AT_decl_line
	.long	50                              ## DW_AT_type
	.byte	5                               ## Abbrev [5] 0xa3:0xe DW_TAG_formal_parameter
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	80
	.long	235                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	13                              ## DW_AT_decl_line
	.long	50                              ## DW_AT_type
	.byte	5                               ## Abbrev [5] 0xb1:0xe DW_TAG_formal_parameter
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	16
	.long	240                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	13                              ## DW_AT_decl_line
	.long	50                              ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	4                               ## Abbrev [4] 0xc0:0x44 DW_TAG_subprogram
	.quad	Lfunc_begin1                    ## DW_AT_low_pc
.set Lset5, Lfunc_end1-Lfunc_begin1     ## DW_AT_high_pc
	.long	Lset5
	.byte	1                               ## DW_AT_frame_base
	.byte	86
	.long	204                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	17                              ## DW_AT_decl_line
                                        ## DW_AT_prototyped
	.long	50                              ## DW_AT_type
                                        ## DW_AT_external
	.byte	5                               ## Abbrev [5] 0xd9:0xe DW_TAG_formal_parameter
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	124
	.long	245                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	17                              ## DW_AT_decl_line
	.long	260                             ## DW_AT_type
	.byte	5                               ## Abbrev [5] 0xe7:0xe DW_TAG_formal_parameter
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	112
	.long	252                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	17                              ## DW_AT_decl_line
	.long	267                             ## DW_AT_type
	.byte	5                               ## Abbrev [5] 0xf5:0xe DW_TAG_formal_parameter
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	104
	.long	290                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	17                              ## DW_AT_decl_line
	.long	278                             ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	3                               ## Abbrev [3] 0x104:0x7 DW_TAG_base_type
	.long	248                             ## DW_AT_name
	.byte	5                               ## DW_AT_encoding
	.byte	4                               ## DW_AT_byte_size
	.byte	2                               ## Abbrev [2] 0x10b:0xb DW_TAG_typedef
	.long	278                             ## DW_AT_type
	.long	257                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	9                               ## DW_AT_decl_line
	.byte	2                               ## Abbrev [2] 0x116:0xb DW_TAG_typedef
	.long	289                             ## DW_AT_type
	.long	264                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	7                               ## DW_AT_decl_line
	.byte	3                               ## Abbrev [3] 0x121:0x7 DW_TAG_base_type
	.long	271                             ## DW_AT_name
	.byte	7                               ## DW_AT_encoding
	.byte	8                               ## DW_AT_byte_size
	.byte	0                               ## End Of Children Mark
Ldebug_info_end0:
	.section	__DWARF,__debug_str,regular,debug
Linfo_string:
	.asciz	"Apple clang version 14.0.0 (clang-1400.0.29.202)" ## string offset=0
	.asciz	"macos_header.h"                ## string offset=49
	.asciz	"/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk" ## string offset=64
	.asciz	"MacOSX.sdk"                    ## string offset=116
	.asciz	"/Users/sleepderived07/programming/c-nostdlib/macos" ## string offset=127
	.asciz	"ssize_t"                       ## string offset=178
	.asciz	"long long"                     ## string offset=186
	.asciz	"syscall"                       ## string offset=196
	.asciz	"write"                         ## string offset=204
	.asciz	"call"                          ## string offset=210
	.asciz	"arg1"                          ## string offset=215
	.asciz	"arg2"                          ## string offset=220
	.asciz	"arg3"                          ## string offset=225
	.asciz	"arg4"                          ## string offset=230
	.asciz	"arg5"                          ## string offset=235
	.asciz	"arg6"                          ## string offset=240
	.asciz	"fd"                            ## string offset=245
	.asciz	"int"                           ## string offset=248
	.asciz	"cbuf"                          ## string offset=252
	.asciz	"addr_t"                        ## string offset=257
	.asciz	"size_t"                        ## string offset=264
	.asciz	"unsigned long long"            ## string offset=271
	.asciz	"nbyte"                         ## string offset=290
	.section	__DWARF,__apple_names,regular,debug
Lnames_begin:
	.long	1212240712                      ## Header Magic
	.short	1                               ## Header Version
	.short	0                               ## Header Hash Function
	.long	2                               ## Header Bucket Count
	.long	2                               ## Header Hash Count
	.long	12                              ## Header Data Length
	.long	0                               ## HeaderData Die Offset Base
	.long	1                               ## HeaderData Atom Count
	.short	1                               ## DW_ATOM_die_offset
	.short	6                               ## DW_FORM_data4
	.long	0                               ## Bucket 0
	.long	-1                              ## Bucket 1
	.long	279491920                       ## Hash in Bucket 0
	.long	-1161686368                     ## Hash in Bucket 0
.set Lset6, LNames1-Lnames_begin        ## Offset in Bucket 0
	.long	Lset6
.set Lset7, LNames0-Lnames_begin        ## Offset in Bucket 0
	.long	Lset7
LNames1:
	.long	204                             ## write
	.long	1                               ## Num DIEs
	.long	192
	.long	0
LNames0:
	.long	196                             ## syscall
	.long	1                               ## Num DIEs
	.long	68
	.long	0
	.section	__DWARF,__apple_objc,regular,debug
Lobjc_begin:
	.long	1212240712                      ## Header Magic
	.short	1                               ## Header Version
	.short	0                               ## Header Hash Function
	.long	1                               ## Header Bucket Count
	.long	0                               ## Header Hash Count
	.long	12                              ## Header Data Length
	.long	0                               ## HeaderData Die Offset Base
	.long	1                               ## HeaderData Atom Count
	.short	1                               ## DW_ATOM_die_offset
	.short	6                               ## DW_FORM_data4
	.long	-1                              ## Bucket 0
	.section	__DWARF,__apple_namespac,regular,debug
Lnamespac_begin:
	.long	1212240712                      ## Header Magic
	.short	1                               ## Header Version
	.short	0                               ## Header Hash Function
	.long	1                               ## Header Bucket Count
	.long	0                               ## Header Hash Count
	.long	12                              ## Header Data Length
	.long	0                               ## HeaderData Die Offset Base
	.long	1                               ## HeaderData Atom Count
	.short	1                               ## DW_ATOM_die_offset
	.short	6                               ## DW_FORM_data4
	.long	-1                              ## Bucket 0
	.section	__DWARF,__apple_types,regular,debug
Ltypes_begin:
	.long	1212240712                      ## Header Magic
	.short	1                               ## Header Version
	.short	0                               ## Header Hash Function
	.long	6                               ## Header Bucket Count
	.long	6                               ## Header Hash Count
	.long	20                              ## Header Data Length
	.long	0                               ## HeaderData Die Offset Base
	.long	3                               ## HeaderData Atom Count
	.short	1                               ## DW_ATOM_die_offset
	.short	6                               ## DW_FORM_data4
	.short	3                               ## DW_ATOM_die_tag
	.short	5                               ## DW_FORM_data2
	.short	4                               ## DW_ATOM_type_flags
	.short	11                              ## DW_FORM_data1
	.long	-1                              ## Bucket 0
	.long	0                               ## Bucket 1
	.long	2                               ## Bucket 2
	.long	4                               ## Bucket 3
	.long	5                               ## Bucket 4
	.long	-1                              ## Bucket 5
	.long	-1921963995                     ## Hash in Bucket 1
	.long	-244464717                      ## Hash in Bucket 1
	.long	193495088                       ## Hash in Bucket 2
	.long	-1407527450                     ## Hash in Bucket 2
	.long	466678419                       ## Hash in Bucket 3
	.long	857652610                       ## Hash in Bucket 4
.set Lset8, Ltypes0-Ltypes_begin        ## Offset in Bucket 1
	.long	Lset8
.set Lset9, Ltypes4-Ltypes_begin        ## Offset in Bucket 1
	.long	Lset9
.set Lset10, Ltypes2-Ltypes_begin       ## Offset in Bucket 2
	.long	Lset10
.set Lset11, Ltypes1-Ltypes_begin       ## Offset in Bucket 2
	.long	Lset11
.set Lset12, Ltypes5-Ltypes_begin       ## Offset in Bucket 3
	.long	Lset12
.set Lset13, Ltypes3-Ltypes_begin       ## Offset in Bucket 4
	.long	Lset13
Ltypes0:
	.long	186                             ## long long
	.long	1                               ## Num DIEs
	.long	61
	.short	36
	.byte	0
	.long	0
Ltypes4:
	.long	257                             ## addr_t
	.long	1                               ## Num DIEs
	.long	267
	.short	22
	.byte	0
	.long	0
Ltypes2:
	.long	248                             ## int
	.long	1                               ## Num DIEs
	.long	260
	.short	36
	.byte	0
	.long	0
Ltypes1:
	.long	178                             ## ssize_t
	.long	1                               ## Num DIEs
	.long	50
	.short	22
	.byte	0
	.long	0
Ltypes5:
	.long	264                             ## size_t
	.long	1                               ## Num DIEs
	.long	278
	.short	22
	.byte	0
	.long	0
Ltypes3:
	.long	271                             ## unsigned long long
	.long	1                               ## Num DIEs
	.long	289
	.short	36
	.byte	0
	.long	0
.subsections_via_symbols
	.section	__DWARF,__debug_line,regular,debug
Lsection_line:
Lline_table_start0:
