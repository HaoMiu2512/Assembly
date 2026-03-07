.model small
.stack 100h

.data
    msg1 db "Nhap so a = $"
    msg2 db 13,10,"Nhap so b = $"
    msg3 db 13,10,"Khong the thuc hien phep tinh.$"
    msg4 db 13,10,"Tong lon hon 5.$"
    msg5 db 13,10,"Tong nho hon 5.$"
    msg6 db 13,10,"Tong bang 5.$"

.code
main proc
    mov ax,@data
    mov ds,ax
    
    ; in cau msg1
    mov ah,9
    lea dx,msg1
    int 21h
    
    ; nhap so a
    mov ah,1
    int 21h
    push ax
    
    ; in cau msg2
    mov ah,9
    lea dx,msg2
    int 21h
    
    ; nhap so b
    mov ah,1
    int 21h
    
    ; lay lai gia tri a
    pop cx
    
    ; tinh tong
    add cl,al
    sub cl,30h
    
    ; so sanh dieu kien
    cmp cl,39h ; so sanh voi so 9
    ja notadd
    
    cmp cl,35h ; so sanh voi so 5
    je Same
    jb Below
    ja Above
    
    ; neu khong tinh duoc
notadd:
    mov ah,9
    lea dx,msg3
    int 21h
    jmp Exit
    
    ; neu bang 5
Same:
    mov ah,9
    lea dx,msg6
    int 21h
    jmp Exit
    
    ; neu nho hon 5
Below:
    mov ah,9
    lea dx,msg5
    int 21h
    jmp Exit
    
    ; neu lon hon 5
Above:
    mov ah,9
    lea dx,msg4
    int 21h
    
    ; tro ve dos
Exit:
    mov ax,4ch
    int 21h

main endp
end main