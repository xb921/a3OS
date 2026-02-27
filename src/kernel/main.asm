org 0x0
bits 16

%define ENDL 0x0D, 0x0A


start:

;print message
mov si, msg_boot
call puts


.halt:
cli
hlt


;prints a message to the screen
puts:
push si
push ax


.loop:
lodsb		;load next char into al
or al, al	;check if next char is null
jz .done	;jump to done if null char


mov ah, 0x0e 	;intupt to print char
mov bh, 0	;sets page number to 0
int 0x10	;call the interupt
jmp .loop	;jump to top if not null char	

.done:
pop ax		;remove ax and si from the stack
pop si
ret



msg_boot: db 'Kernel booted successfully!', ENDL, 0
