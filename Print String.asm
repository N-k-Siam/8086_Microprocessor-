.model small
.stack 100h
.data
string db 'Hellow World!$'
.code

main proc
    mov ax,@data
    mov ds,ax
    
    mov ah,9    ;print string
    lea dx,string
    int 21h
    

    
    exit:
    mov ah,4ch
    int 21h
    main endp
end main