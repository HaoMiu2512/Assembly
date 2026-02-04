.model small
.stack 100h
.data
    msg1 db 'Nhap ky tu: $'
    msg2 db 13, 10, 'Da nhap xong: $'
    res equ 20

.code
main proc
    ; Khoi tao doan du lieu
    mov ax, @data
    mov ds, ax
     
    mov ah, 9
    lea dx, msg1
    int 21h
    
    mov cx, res
    mov ah , 1
    nhap:
        int 21h
        cmp al, 13
        loopnz nhap  
        
    mov ah, 9
    lea dx, msg2
    int 21h
    
    mov ax, 4ch              
    int 21h
main endp
end main