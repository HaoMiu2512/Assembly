.model small
.stack 100h
.data
    msg1 db 'Nhap chieu dai (0-9): $'
    msg2 db 13, 10, 'Nhap chieu rong (0-9): $'
    msg3 db 13, 10, 'Dien tich hinh chu nhat la: $'
    a db ?

.code
main proc
    ; Khoi tao doan du lieu
    mov ax, @data
    mov ds, ax

    ; --- Nhap chieu dai ---
    lea dx, msg1
    mov ah, 9
    int 21h
    
    mov ah, 1       ; Ham nhap 1 ky tu
    int 21h
    sub al, 30h       ; Chuyen tu ASCII sang so (VD: '5' (35h) -> 5)
    push ax

    ; --- Nhap chieu rong ---
    lea dx, msg2
    mov ah, 9
    int 21h
    
    mov ah, 1
    int 21h
    sub al, 30h

    ; --- Tinh dien tich ---
    pop cx
    mul cl                 
    add al, 30h
    mov a, al
    
    mov ah, 9
    lea dx, msg3
    int 21h   
    
    mov dl, a
    mov ah, 2
    int 21h
    
    mov ax, 4ch
    int 21h
main endp
end main