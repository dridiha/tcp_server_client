.global _connect
.extern _print

_connect:
  push %rbp
  mov %rsp, %rbp 
  mov 16(%rbp), %rdi
  mov $server_addr_in, %rsi 
  mov (server_addr_len), %rdx
  mov $42, %rax 
  syscall

  cmp $0, %rax
  jl _error_connecting 

_success_connecting:
  pushq $connecting_success
  pushq (connecting_success_len)
  call _print
  add $16, %rsp

_ret_connect:
  pop %rbp
  ret

_error_connecting:
  pushq $connecting_error
  pushq (connecting_error_len)
  call _print 
  add $16, %rsp
  jmp _exit


.data 
server_addr_in:
  .word 0x2
  .word 0xB80B
  .long 0x0
  .long 0x0
  .long 0x0
server_addr_len: .quad . - server_addr_in
connecting_error: .ascii "[+] Error when establishing the connection\n"
connecting_error_len: .quad . - connecting_error
connecting_success: .ascii "[+] Connection established successfully\n"
connecting_success_len: .quad . - connecting_success
