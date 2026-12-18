extern sound_init, sound_play, sound_close

section .data
    F dd 321
    D dd 0.5
    taxa_F dd 44100.0

section .bss
    bloco resw 441000

section .text
global  _start
_start: 
    call sound_init
    movss xmm0, [D]
    mulss xmm0, [taxa_F]
    cvttss2si ebx, xmm0
    cmp ebx, 441000
    jbe n_ok
    mov ebx, 441000
n_ok: 
    xor ecx, ecx
zeros: 
    cmp ecx, ebx   
    jae zeros_fim
    mov word [bloco + rcx*2], 0
    inc ecx
    jmp zeros
zeros_fim: 
    mov ecx, [F]
    test ecx, ecx
    jz tocar
    mov eax, 44100
    xor edx, edx
    div ecx
    mov r10d, eax
    mov r11d, eax
    shr r11d, 1
    xor edx, edx
    xor ecx, ecx

onda: 
    cmp ecx, ebx
    jae tocar
    mov ax, 4000
    cmp edx, r11d
    jb guardar
    mov ax, -4000
guardar: 
    mov [bloco + rcx*2], ax
    inc edx
    cmp edx, r10d 
    jb prox
    xor edx, edx
prox: 
    inc ecx
    jmp onda

tocar: 
    mov rdi, bloco
    mov esi, ebx
    call sound_play
    call sound_close


    mov eax, 60         
    xor edi, edi    
    syscall
