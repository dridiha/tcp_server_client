.global _exit

_exit:
  mov $0, %rsi 
  mov $60, %rax
  syscall
