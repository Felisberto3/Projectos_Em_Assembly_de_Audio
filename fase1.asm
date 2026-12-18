extern sound_init, sound_play, sound_close
global  _start

section .bss
    bloco1 resw 44100

section .text
_start: 
    call sound_init
    xor ecx, ecx 
    xor edx, edx

ciclo:  
    cmp ecx, 44100
    jae tocar

    mov ax, 4000
    cmp edx, 50
    jb  guardar
    mov ax, -4000

guardar: 
    mov [bloco1 + rcx*2], ax

    inc edx
    cmp edx, 100
    jb proxima
    xor edx, edx

proxima: 
     inc ecx
     jmp ciclo

tocar: 
    mov rdi, bloco1
    mov esi, 44100
    call sound_play

    call sound_close
    mov eax, 60
    xor edi, edi
    syscall