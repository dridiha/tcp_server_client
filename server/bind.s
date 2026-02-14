.global _bind
.extern _print

_bind:
  push %rbp
  mov %rsp, %rbp 
  mov 16(%rbp), %rdi
  mov $sock_addr_in, %rsi 
  mov (sock_addr_len), %rdx 
  mov $49, %rax
  syscall

  cmp $0, %rax
  jl _error_binding 

_sucess_binding:
  pushq $binding_success
  pushq (binding_success_len)
  call _print
  add $16, %rsp


_ret_binding:
  pop %rbp
  ret 

_error_binding:
  pushq $binding_error
  pushq (binding_error_len)
  call _print 
  add $16, %rsp
  jmp _exit


.data
sock_addr_in:
  .word 0x2
  .word 0xB80B
  .long 0x0
  .long 0x0
  .long 0
sock_addr_len: .quad . - sock_addr_in
binding_error: .ascii "[+] Error during the binding\n"
binding_error_len: .quad . - binding_error
binding_success: .ascii "[+] Socket bounded successfully\n"
binding_success_len: .quad . - binding_success
