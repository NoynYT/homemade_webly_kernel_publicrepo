; define current bit space
BITS 16
ORG 0x7C00 ; load bootlaoder at this addr, as bootloader only copies the 512 bytes of memory at 0x7c00, up to 0x7DFF.

; reset funky values cause this is like shitty 
xor ax, ax
mov ds, ax
cld

mov si, .string ; initialize string into source index.

.main:
    lodsb ; load 1 byte of data into AL (register for some thing i forgot)
    test al, al
    jz .end
    
    mov ah, 0x0e ; teletubbies type
    int 0x10 ; interrupt after loading string into register for printing, 0x10 is just direct call to bios video service, writes in tty as put above.
    
    jmp .main ; snap back to reality

.end:
    jmp $ ; just make cpu go wee

.string db "webly tests!", 0x00

; define self and run self by using BIOS boot addr (MBR)
times 510-($-$$) db 0
dw 0xaa55