.global _start
.extern _create_socket
.extern _bind
.extern _accept
.extern _exit
.extern _send_msg

_start:
  call _create_socket
  movq %rax, server_s 
  
  push %rax

  call _bind
  call _listen
  call _accept

  add $8, %rsp
  movq %rax, client_s
  
  push $hello 
  push (hello_len)
  push client_s
  call _send_msg

  add $24, %rsp

  push client_s 
  call _recv 
  add $8, %rsp

loop:
  jmp .

.data
server_s: .quad 0
client_s: .quad 0
max_connection: .quad 50
hello: .ascii "[server]: Hello from server\n\0"
hello_len: .quad . - hello
