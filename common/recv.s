.global _recv 
.extern _print

_recv:
  push %rbp 
  mov %rsp, %rbp
  mov 16(%rbp), %rdi 
  sub $4096, %rsp
  mov %rsp, %rsi 
  mov $4096, %rdx
  mov $0x0, %r10
  mov $0x0, %r9
  mov $0x0, %r8
  mov $45, %rax

  syscall

  cmp $0, %rax
  jle _error_receiving_msg 

_sucess_receiving_msg:
  pushq %rsp
  pushq %rax
  call _print
  add $16, %rsp

_ret_receiving_msg:
  add $4096, %rsp
  pop %rbp
  ret 

_error_receiving_msg:
  pushq $receiving_msg_error
  pushq (receiving_msg_error_len)
  call _print 
  add $16, %rsp
  jmp _exit

.data
receiving_msg_error: .asciz "[+] Error receiving msg"
receiving_msg_error_len: .quad . - receiving_msg_error
