.model small
.stack 100h
.data
    msg1 db 'Nhap mot chu hoa: $'
    msg2 db 13, 10, 'Chu thuong tuong ung la: $'
    char db ?

.code
main proc
    ; Khoi tao doan du lieu
    mov ax, @data
    mov ds, ax

    ; --- Nhap chu hoa ---
    lea dx, msg1
    mov ah, 9
    int 21h
    
    mov ah, 1       ; Ham nhap 1 ky tu tu ban phim
    int 21h

    ; --- Xu ly chuyen doi ---
    ; Cong them 20h (32) de chuyen tu Hoa sang Thuong
    add al, 20h       
    push ax

    ; --- In thong bao ket qua ---
    lea dx, msg2
    mov ah, 9
    int 21h
    
    ; --- In ky tu da chuyen doi ---
    pop ax  
    mov dl, al
    mov ah, 2       ; Ham in 1 ky tu ra man hinh
    int 21h

    ; Ket thuc
    mov ax, 4ch
    int 21h
main endp
end main