.model small
.stack 64
.data
    prompt db "Enter a string (at least 10 characters): $"
    menu db 13,10, "Select an option:", 13,10  ,"a - converte to uppercase",13,10,"s - Convert to lowercase", 13,10 ,"c - Center the text", 13,10, "ul - Upper left corner", 13,10  , "ur - Upper right corner", 13,10,"ll - Lower left corner", 13,10, "lr - Lower right corner", 13,10 , "x - Replace numbers with 'X'", 13,10 , "ESC - Terminate program", 13,10, "$"
    
    
    ;------------
    para label byte 
     
   maxlen db 100
    actualLen db ?      
    inputString db 101 dup('$') 
    ;------------ 
    
    endl db "",13,10,'$'   ;new line
    
    
    option label byte
     
    maxL db 3
    actualL db ?
    choice db 3 dup('$')
    
     
    errorOption label byte     ;yes/no
    max db 2
    act db ?           
    errorChoice db 2 dup ('$') 
    
      
    finishOption label byte 
      m db 2
    a db ?           
    finishChoice db 2 dup ('$') 
    
    
    errorMSG db "You have enterd invalid input,Do u want to try again ? (Y->yes,N->no",13,10,'$' 
    finishMSG db "The operation is done, do u want to do anything else ? (Y->yes,N->no",13,10,'$' 
    
.code
main proc    far
            
    mov ax, @data
    mov ds, ax
    
    call clearScreen   
    mov dx,,0000
    call setCursor
    
  
    ;Prompt user for input
    mov ah, 09h
    lea dx, prompt
    int 21h

    ;Get the input string
    mov ah, 0Ah
    lea dx, para
    int 21h 
    
    
    ;endl
    mov ah, 09h
    lea dx, endl
    int 21h
    
    ;is it less than 10 ?
    cmp actualLen, 10
    jb main
    
    reinput:
    ;Display menu
    mov ah, 09h
    lea dx, menu
    int 21h

    ;Get user choice 
    mov ah, 0Ah
    lea dx, option
    int 21h 
    
    
    cmp choice,'s'
    je toLowerCase
   
    
    cmp choice,'a'
    je toUpperCase
    
    cmp choice,'c'
    je toCenter
    
    
    cmp choice,'u'
    je cmpULR
    
    cmp choice, 'l'
    je cmpLLR 
     
     
    cmp choice,'x'
    je toNumeric 
     
    cmp choice,1bh
    je doneo 
                    
                   
     ;the first characters is not occured
     call printerror
     jmp mnn      
    
    
    
    
    
    cmpULR:
    cmp choice+1,'l'
    je toUpperLeft
    
    cmp choice+1,'r'
    je toUpperRight 
    
    
    cmpLLR:
     cmp choice+1,'l'
    je toLowerLeft
    
   cmp choice+1,'r'
    je toLowerRight
   
     ;-------------- 
     
        
    call printerror
     jmp mnn
    
     

    
    
    toLowerCase:
    call lowerCase 
     call print
     jmp doneM 
    
    ;------------
    
    toUpperCase:
    call upperCase
    call print
    jmp doneM
    
    ;----------- 
    
    toCenter:
    call center
     
    
    jmp  doneo
    
    ;----------- 
    
    toUpperLeft:
    call upperLeft
    
    jmp  doneo     
    
    ;-------------
    
    toupperRight:
    call upperRight
    
    jmp  doneo  
    
    ;-------------
    
    toLowerLeft:
    call lowerLeft
    
    jmp  doneo
    
    ;---------------
    
    toLowerRight:
    call lowerRight
    
    jmp  doneo
    
    ;---------------
    
    toNumeric:
    call numeric
    call print
    jmp doneM
    
    ;------------
    
    
     
    doneM:
      
       call print
     mov ah, 09h
    lea dx, finishMSG
    int 21h
   mnn:
         mov ah, 09h
    lea dx, endl
    int 21h
     
    mov ah, 0Ah
    lea dx,finishOption
    int 21h 
    
    cmp finishchoice,'y'
    je reinput 
    cmp finishchoice,'n'
    je doneo
      
      call printerror
   jmp mnn
    
    doneo: 
    mov ah, 4Ch
    int 21h

main endp   
                 
                 
                 
                 
                 
                 


clearScreen proc near
    mov ax,0600h
    mov bh,8h
    mov cx,0000h ; start
    mov dx,184fh ;end
    int 10h
    ret
clearScreen endp  

setCursor proc near
    mov ah,02h
    mov bh,00
    int 10h
    ret
setCursor endp

print proc near
     
    mov ah, 09h
    lea dx, endl
    int 21h
    
     mov ah, 09h
    lea dx, inputstring
    int 21h 
    
    ret
print endp 

printError proc near
     mov ah, 09h
    lea dx, endl
    int 21h
    
     mov ah, 09h
    lea dx, errormsg
    int 21h 
    ret
printError endp    

lowerCase proc near
    lea bx,inputstring
    mov cl,actualLen +1 
    


    L1:
     mov ah,[bx] ; the content of bx = the character itself
     cmp ah,41h ; the range of small letters (61h - > 7AH)
     jb done1

      cmp ah,5ah
      ja done1
      or ah,00100000b ; just the 5th bit make it 0 . to change it to upper case
       mov [bx],ah 
      

      done1:
      inc bx
      loop L1 
      
      ret    
lowerCase endp   

upperCase proc near
    
         lea bx,inputstring
    mov cl,actuallen


    L2:
     mov ah,[bx] ; the content of bx = the character itself
     cmp ah,61h 
     jb done2

      cmp ah,7ah
      ja done2
      and ah,11011111b 
       mov [bx],ah

      done2:
      inc bx
      loop L2 
      
      ret   
upperCase endp

center proc near  
    
    mov dl,actualLen         
    shr dl,1
     
    
    neg dl
    add dl,40    
    mov dh,0xch
   
    call setCursor
    call clearScreen
    mov ah, 09h
    lea dx, inputstring
    int 21h
    ret   
center endp  

upperLeft proc near
    mov dx,0000h
    call setCursor
    call clearScreen
    mov ah, 09h
    lea dx, inputstring
    int 21h
    ret
upperLeft endp 

upperRight proc near
     
   mov dh,00h    ;rows
   mov dl,4fh    ;cols
   sub dl,actualLen 
   
    call setCursor
    call clearScreen
    mov ah, 09h
    lea dx, inputstring
    int 21h
    ret   
    
upperRight endp    

lowerLeft proc near
    mov dx,1800h
     call setCursor
    call clearScreen
    mov ah, 09h
    lea dx, inputstring
    int 21h
    ret
lowerLeft endp 

lowerRight proc near
   mov dh,17h
   mov dl,4fh 
   sub dl,actualLen
    call setCursor
    call clearScreen
    mov ah, 09h
    lea dx, inputstring
    int 21h
    ret
lowerRight endp    

numeric proc near  
    
    lea bx,inputstring   
    mov cl,actualLen   
    
    lArray: 
   
    cmp [bx],30h
    jb donne     
    cmp [bx],39h
    ja donne 
    
    mov [bx],58h
       
    donne: 
    inc bx
    loop lArray
    
    
     
    ret
numeric endp
    

end 
