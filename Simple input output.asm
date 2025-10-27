.model small
.stack 100h
.code   

main proc
    
    mov ah,1
    int 21h
    sub al,48
    mov bl,al 
    
    mov ah,1 
    int 21h        
    sub al,48   
    
    mul bl
    mov bx,ax
    
    
    mov ah,2 
    mov dl,10
    int 21h
    mov dl,13
    int 21h 
    
    mov dl,bh
    add dl,48
    int 21h
    
    mov dl,bl
    add dl,48
    int 21h
    
    exit:
    mov ah,4ch
    int 21h
    main endp 

end main