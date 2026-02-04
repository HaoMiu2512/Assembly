.model small
.stack 100h
.data
    msg db "Day la truong HUTECH",13,10,"khoa CNTT$"
.code
    main proc
        mov ax, @data
        mov ds, ax 
          
        mov ah, 9    
        lea dx, msg  
        int 21h  
            
        mov ah,4ch   
        int 21h      
    main endp
end main
