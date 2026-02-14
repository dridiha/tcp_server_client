.global _start
.extern _create_socket
.extern _connect
.extern _exit
.extern _recv
.extern _send_msg

_start:
  call _create_socket
  mov %rax, client 
  
  push client 
  call _connect
  call _recv
  add $8, %rsp

  push $hello
  push (hello_len)
  push client

  call _send_msg

wait:
  jmp .


.data
client: .quad 0
hello: .ascii "[client]: Hello from client\n\0"
hello_len: .quad . - hello
