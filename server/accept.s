.global _accept
.extern _print

_accept:
  push %rbp
  mov %rsp, %rbp 
  mov 16(%rbp), %rdi
  mov $0, %rsi 
  mov $0, %rdx
  mov $43, %rax
  syscall

  cmp $0, %rax
  mov %rax, socket
  jl _error_accepting 

_sucess_accepting:
  pushq $accepting_success
  pushq (accepting_success_len)
  call _print
  add $16, %rsp

_ret_accepting:
  mov socket, %rax
  pop %rbp
  ret 

_error_accepting:
  pushq $accepting_error
  pushq (accepting_error_len)
  call _print 
  add $16, %rsp
  jmp _exit


.data
socket: .quad 0
accepting_error: .ascii "[+] Error during accepting incoming connection\n"
accepting_error_len: .quad . - accepting_error
accepting_success: .ascii "[+] Connection received\n"
accepting_success_len: .quad . - accepting_success
