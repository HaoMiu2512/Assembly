.model small
.stack 100h

.data
msg1 db 'Nhap a = $'
msg2 db 13,10,'Nhap b = $'
msg3 db 13,10,'Tong a + b = $'
a dw 0
b dw 0
sum dw 0

.code
main proc
    mov ax,@data
    mov ds,ax
    ; in cau msg1
    mov ah,9
    lea dx,msg1
    int 21h
    ; nhap so a
Enter1:
    mov ah,1
    int 21h
    ; so sanh ky tu vua nhap voi 13
    cmp al,13
    ; neu bang thi nhap so b
    je Enter2
    sub al,30h ; doi ky tu sang so
    mov ah,0 ; xoa bit cao
    ; chuyen so vua nhap vao cx
    mov cx,ax
    ; dua bien a ve kieu byte
    mov ax,a
    mov bx,10 ; gan bx = 10
    mul bx ; nhan ax voi 10
    ; cong ket qua vua nhan voi so vua nhap
    add ax,cx
    ; dua ket qua vao bien a
    mov a,ax
    jmp Enter1
Enter2:
    mov ah,9 ; in cau msg2
    lea dx,msg2
    int 21h
Enter:
    mov ah,1 ; nhap so b
    int 21h
    ; so sanh ki tu vua nhap voi 13
    cmp al,13
    ; neu bang thi tinh tong
    je Process
    sub al,30h ; doi ki tu sang so
    mov ah,0 ; xoa bit cao
    mov cx,ax ; dua ket qua vao cx
    ; dua bien b ve kieu byte
    mov ax,b
    mov bx,10 ; gan bx = 10
    mul bx ; nhan ax voi 10
    ; cong ket qua vua nhan voi so vua nhap
    add ax,cx
    ; dua ket qua vao bien b
    mov b,ax
    jmp Enter
Process:
    mov dx,sum
    ; chuyen a vao thanh ghi ax
    mov ax,a
    ; chuyen b vao thanh ghi bx
    mov bx,b
    add ax,bx ; cong ax va bx
    ; chuyen ax vao bien sum
    mov sum,ax
Print:
    mov ah,9 ; in cau msg3
    lea dx,msg3
    int 21h
    ; chuyen ket qua vao thanh ghi ax
    mov ax,sum
    mov dx,0 ; xoa bit cao dx
    mov bx,10 ; gan bx = 10
    mov cx,0 ; khoi tao bien dem
Divi:
    ; lay ket qua chia cho 10
    div bx
    ; chuyen phan du vao stack
    push dx
    inc cx ; tang bien dem
    cmp ax,0 ; so sanh thuong voi 0
    ; neu bang thi hien ket qua
    je Output
    xor dx,dx ; xoa bit cao trong dx
    jmp Divi
Output:
    ; lay phan du trong stack
    pop dx
    ; chuyen so thanh ki tu
    add dl,30h
    mov ah,2 ; in tong
    int 21h
    loop Output
Exit:
    mov ax,4ch
    int 21h
main endp
end main