.global _listen
.extern _print

_listen:
  push %rbp
  mov %rsp, %rbp 
  mov 16(%rbp), %rdi
  mov $50, %rsi 
  mov $50, %rax
  syscall

  cmp $0, %rax
  jl _error_listening 

_sucess_listening:
  pushq $listening_success
  pushq (listening_success_len)
  call _print
  add $16, %rsp


_ret_listening:
  pop %rbp
  ret 

_error_listening:
  pushq $listening_error
  pushq (listening_error_len)
  call _print 
  add $16, %rsp
  jmp _exit


.data
listening_error: .ascii "[+] Error during setting listening mode\n"
listening_error_len: .quad . - listening_error
listening_success: .ascii "[+] Socket set up in listening mode successfully\n"
listening_success_len: .quad . - listening_success
