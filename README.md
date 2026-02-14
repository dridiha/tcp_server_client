# tcp_server_client

This project is a simple TCP server/client example written in x86_64 GAS assembly (Linux).

The server and client exchange a basic hello message and then exit.

The code is intentionally minimal but can be extended easily:

- The client can read input from stdin using the read syscall.
- In the current implementation, the server accepts only one connection and then terminates.
- This can be extended to accept multiple clients (for example by looping on accept()).
- For concurrency, using POSIX threads (pthreads) from glibc is a reasonable option.

The following documents are being used for the development of this example ( NO AI was used ):
- <a href="https://blog.rchapman.org/posts/Linux_System_Call_Table_for_x86_64/"> The linux system call table for x86_64 (ABI) </a>
- <a href="https://cs.brown.edu/courses/cs033/docs/guides/x64_cheatsheet.pdf"> Cheat sheet for the GAS assembly </a>

**How to run it**
On one terminal: use
```
make clean
make
make run_server
```
On another terminal: use
```
make run_client
```