.model small
.stack 100h

.data
    msg1 db "Nhap vao so a = $"
    msg2 db 10,13,"Nhap vao so b = $"
    msg3 db 10,13,"Tong a + b = $"
    a db ?
    b db ?

.code
main proc
    mov ax,@data
    mov ds,ax

    ; In cau hoi nhap a
    mov ah,9 ; in cau msg1
    lea dx,msg1
    int 21h

    ; Nhap so a
    mov ah,1 ; nhap so a
    int 21h
    mov a,al ; day al vao a

    ; In cau hoi nhap b
    mov ah,9 ; in cau msg2
    lea dx,msg2
    int 21h

    ; Nhap so b
    mov ah,1 ; nhap so b
    int 21h
    mov b,al ; day al vao b

    ; In cau thong bao ket qua
    mov ah,9 ; in cau msg3
    lea dx,msg3
    int 21h

    ; Tinh tong
    mov al,a
    mov cl,b
    ; cong al voi cl
    add al,cl

    ; In ket qua
    mov ah,2 ; in ket qua
    ; chuyen al thanh ki tu
    sub al,30h
    mov dl,al
    int 21h

    ; Thoat chuong trinh
    mov ax,4ch
    int 21h
main endp
end main