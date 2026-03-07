.model small
.stack 100h

.data ; khai bao du lieu
msg1 db "Nhap vao so a = $"
msg2 db 10,13,"Nhap vao so b = $"
msg3 db 10,13,"Hieu b - a = $"
a db ?
b db ?

.code
main proc
    mov ax,@data
    mov ds,ax
    mov ah,9 ; in cau msg1
    lea dx,msg1
    int 21h
    mov ah,1 ; nhap so a
    int 21h
    mov a,al
    mov ah,9 ; in cau msg2
    lea dx,msg2
    int 21h
    mov ah,1 ; nhap so b
    int 21h
    mov b,al
    mov ah,9 ; in cau msg3
    lea dx,msg3
    int 21h
    mov al,a ; tinh hieu
    mov cl,b
    sub cl,al
    mov ah,2 ; in ket qua
    add cl,30h
    mov dl,cl
    int 21h
    mov ax,4ch ; tro ve dos
    int 21h
main endp
end main