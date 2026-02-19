; UPDATES TIME EVERY 0.2 SECONDS WITH ZERO PADDED

section .data
    timeMsg db "Time in Uzbekistan UTC+5: ", 10, 0
    timeMsgLen equ $ - timeMsg

    timeBuff db "00:00:00", 0 ; Time format HH:MM:SS
    timeLen equ $ - timeBuff
    delay dq 0, 200000000 ; 0.2 seconds (100 million ns) sleep to prevent 100% cpu usage

section .bss

section .text
	global _start

_start:
	mov rax, 1    ; Syscall write
	mov rdi, 1    ; Arg 1
	mov rsi, timeMsg    ; Arg 2
	mov rdx, timeMsgLen    ; Arg 3
	syscall

mainLoop:
    ; Get unix timestamp
	mov rax, 201    ; Syscall ID
	xor rdi, rdi
	syscall

	; First you take the big Unix timestamp and TimeStamp % 86400.
	; The remainder is the total number of seconds passed since midnight (UTC)

	; Adjust for Local Time (UTC+5 for Uzbekistan)
	; 5 hours = 18000 seconds
	add rax, 18000

	xor rdx, rdx
	mov rbx, 86400
	div rbx ; rax = days (discard) rdx = seconds passed since midnight
	mov r12, rdx ; Save seconds today to get hours

	; CALCULATE HOURS
	mov rax, r12
	xor rdx, rdx
	mov rbx, 3600
	div rbx ; rax = hours | rdx = remaining secods
	mov r12, rdx ; Save remaining seconds to get minutes
	mov rdi, rax
	lea rsi, [timeBuff]
	call writeTwoDigits

	; CALCULATE MINUTES
	mov rax, r12
	xor rdx, rdx
	mov rbx, 60
	div rbx ; rax = minutes | rdx = remaining secods
	mov r12, rdx ; Save remaining seconds to get seconds
	mov rdi, rax
	lea rsi, [timeBuff + 3]
	call writeTwoDigits

	; CALCULATE SECONDS
	mov rdi, r12
	lea rsi, [timeBuff + 6]
	call writeTwoDigits

	; CARRIAGE RETURN
	mov byte [timeBuff + 8], 13

	; PRINT TIME
	mov rax, 1
	mov rdi, 1
	lea rsi, [timeBuff]
	lea rdx, [timeLen]
	syscall

	; Sleep to prevent 100% CPU usage
	mov rax, 35 ; sys_nanosleep
	mov rdi, delay
	xor rsi, rsi
	syscall

	jmp mainLoop


exit:
	mov rax, 60       ; sys_exit syscall number
	xor rdi, rdi      ; Exit code 0 (success)
	syscall

writeTwoDigits:
    mov rax, rdi
    xor rdx, rdx
    mov rbx, 10
    div rbx
    add al, "0"
    add dl, "0"
    mov [rsi], al
    mov [rsi + 1], dl
    mov byte [rsi + 2], ":"
    ret
