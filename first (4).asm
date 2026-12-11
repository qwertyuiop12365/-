.data
numbers dword 11, 21, 44, 35, 65, 96, 47, 78
i dw 0
.code
main proc
    lea rbx,numbers
    mov i,0
    mov eax,0
for_start:
    cmp i,8
    jnl for_end
    movzx rsi,i
    mov edx, [rbx+rsi*4]
    test edx,1
    jz inc_i    
    add eax, edx
inc_i:
    inc i
    jmp for_start
for_end:
    ret
main endp
end
