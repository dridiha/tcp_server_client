.global _create_socket
.extern _print
.extern _exit

_create_socket:
  movq (AF_INET), %rdi
  movq (SOCK_STREAM), %rsi
  movq $0, %rdx
  movq $41, %rax
  syscall

  cmp $0, %rax
  jl _error_socket 
  mov %rax, socket_fd

_success_socket:
  pushq $socket_success
  pushq (socket_success_len)
  call _print
  add $16, %rsp


_ret_socket:
  mov (socket_fd), %rax
  ret 

_error_socket:
  pushq $socket_error
  pushq (socket_error_len)
  call _print 
  add $16, %rsp
  jmp _exit

.data
AF_INET:  .quad 2
SOCK_STREAM: .quad 1
socket_fd: .quad 0
socket_error: .ascii "[+] Error creating the socket\n"
socket_error_len: .quad . - socket_error
socket_success: .ascii "[+] Socket created successfully\n"
socket_success_len: .quad . - socket_success

