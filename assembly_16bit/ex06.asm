.model small
.stack 100h
.data
    msg1 db 'Nhap ky tu: $'
    msg2 db 13, 10, 'Ky tu nhap la so: $'
    msg3 db 13, 10, 'Ky tu nhap khong la so: $'
.code
main proc
    ; Khoi tao doan du lieu
    mov ax, @data
    mov ds, ax
     
    mov ah, 9
    lea dx, msg1
    int 21h
    
    ; Nhap ky tu kiem tra
    mov ah, 1
    int 21h
    cmp al, 48
    jb khonglaso
    cmp al, 57
    ja khonglaso
    
    ; Neu la so  
    mov ah, 9
    lea dx, msg2
    int 21h
    jmp thoat
    
    ; Neu khong la so
    khonglaso:
        mov ah, 9
        lea dx, msg3
        int 21h
    thoat:
        mov ax, 4ch
        int 21h
    
main endp
end main
