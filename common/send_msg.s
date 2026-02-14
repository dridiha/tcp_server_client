.global _send_msg
.extern _print

_send_msg:
  push %rbp
  mov %rsp, %rbp 
  
  mov 16(%rbp), %rdi
  mov 24(%rbp), %rdx
  mov 32(%rbp), %rsi
  mov $0x0, %r10
  mov $0x0, %r9
  mov $0x0, %r8
  mov $44, %rax

  syscall

  cmp $0, %rax
  jle _error_sending_msg 

_sucess_sending_msg:
  pushq $sending_msg_success
  pushq (sending_msg_success_len)
  call _print
  add $16, %rsp

_ret_sending_msg:
  pop %rbp
  ret 

_error_sending_msg:
  pushq $sending_msg_error
  pushq (sending_msg_error_len)
  call _print 
  add $16, %rsp
  jmp _exit

.data
sending_msg_error: .ascii "[+] Error during sending msg\n"
sending_msg_error_len: .quad . - sending_msg_error
sending_msg_success: .ascii "[+] msg sent successfully\n"
sending_msg_success_len: .quad . - sending_msg_success

