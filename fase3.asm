extern sound_init, sound_play, sound_close

section .data
    taxa_F dd 44100.0
    acorde:dd 2.5
         dw 131, 165, 196, 262, 330, 392

section .bss
    buffer resw 441000

section .text
global  _start
_start: 
    call sound_init

    mov rdi, acorde
    mov rsi, buffer
    call  gerar_acorde

    mov rdi, buffer
    mov esi, eax
    call sound_play

    call sound_close

    mov eax, 60
    xor edi,edi
    syscall


gerar_acorde: 
    movss xmm0, [rdi]
    mulss xmm0, [taxa_F]
    cvttss2si r8d, xmm0
    cmp r8d, 441000
    jbe limpar_init
    mov r8d, 441000

limpar_init:
    xor ecx, ecx

zeros: 
    cmp ecx, r8d
    jae zeros_fim
    mov word [rsi + rcx*2], 0
    inc ecx
    jmp zeros
zeros_fim: 
    xor r9d,r9d

voz: 
    cmp r9d, 6
    jae fim 
    movzx ecx, word [rdi + 4 + r9*2]
    inc r9d
    test ecx, ecx
    jz voz

    mov eax,44100
    xor edx, edx
    div ecx
    mov r10d, eax
    mov r11d, eax
    shr r11d, 1
    xor ecx, ecx
    xor edx, edx

amostra: 
    cmp ecx,r8d
    jae voz
    mov ax, 4000
    cmp edx, r11d
    jb somar
    mov ax, -4000 

somar:
    add [rsi+ rcx*2], ax
    inc edx
    cmp edx, r10d
    jb proxima
    xor edx, edx

proxima: 
    inc ecx
    jmp amostra

fim: 
    mov eax, r8d
    ret
