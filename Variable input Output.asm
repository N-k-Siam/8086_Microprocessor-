.model small
.stack 100h
.data
a db 5
b db ?
.code

main proc
    mov ax,@data
    mov ds,ax
    
    mov ah,1    ;input b
    int 21h
    mov b,al  
    
    mov ah,2    ;print newline
    mov dl,10
    int 21h
    mov dl,13
    int 21h
    
    mov ah,2    ;print a
    mov dl,a
    add dl,48   ;add 48 to covert ASCII
    int 21h
    
    mov ah,2    ;print newline
    mov dl,10
    int 21h
    mov dl,13
    int 21h      
    
    mov ah,2    ;print b
    mov dl,b
    int 21h 
    
    exit:
    mov ah,4ch
    int 21h
    main endp
end main