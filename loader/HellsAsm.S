.intel_syntax noprefix

.data
    .global wSystemCall
    .global qSyscallInsAdress

wSystemCall:
    .long 0

qSyscallInsAdress:
    .quad 0


.text

# -----------------------------------------------------------------------------
# VOID SetSSn(DWORD dwSSn, PVOID pSyscallInstAddress)
# Args: ecx = dwSSn, rdx = pSyscallInstAddress (Windows x64 calling convention)
# -----------------------------------------------------------------------------
    .global SetSSn
SetSSn:
    xor rax, rax                          # rax = 0
    mov dword ptr [rip + wSystemCall], eax       # wSystemCall = 0
    mov qword ptr [rip + qSyscallInsAdress], rax # qSyscallInsAdress = 0
    mov eax, ecx                          # eax = ssn (first arg)
    mov dword ptr [rip + wSystemCall], eax       # wSystemCall = ssn
    mov r9, rdx                           # r9 = pSyscallInstAddress (second arg)
    mov qword ptr [rip + qSyscallInsAdress], r9  # qSyscallInsAdress = r9
    ret


# -----------------------------------------------------------------------------
# NTSTATUS RunSyscall(...)
# First arg in rcx gets moved to r10, syscall number loaded from wSystemCall
# -----------------------------------------------------------------------------
    .global RunSyscall
RunSyscall:
    xor r10, r10                          # r10 = 0
    mov rax, rcx                          # rax = first arg
    mov r10, rax                          # r10 = first arg (syscall expects arg1 in r10)
    mov eax, dword ptr [rip + wSystemCall]       # eax = syscall number
    jmp Run                               # jump to Run
    # Dead code for obfuscation
    xor eax, eax
    xor rcx, rcx
    shl r10, 2
Run:
    jmp qword ptr [rip + qSyscallInsAdress]      # indirect jump to syscall;ret gadget
    # The following never executes (return happens from the gadget's ret)
    xor r10, r10
    mov qword ptr [rip + qSyscallInsAdress], r10
    ret
