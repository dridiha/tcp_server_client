.global _print

_print:
  pushq %rbp
  movq %rsp, %rbp
  movq $1, %rdi 
  movq 16(%rbp), %rdx
  movq 24(%rbp), %rsi
  movq $1, %rax
  syscall 
  popq %rbp
  ret
