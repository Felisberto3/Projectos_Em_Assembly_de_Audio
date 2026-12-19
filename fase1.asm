extern sound_init, sound_play, sound_close
global  _start

section .bss
    bloco1 resw 44100

section .text
_start: 
    call sound_init
    xor ebx, ebx

ciclo:  
    mov eax, ebx
    xor edx, edx
    mov ecx, 100 
    div ecx
    mov ax, 4000
    cmp edx, 50
    jb guardar
    mov ax, -4000

guardar:    
    mov [bloco1 + rbx*2], ax

    inc ebx
    cmp ebx, 44100
    jb ciclo 

    mov rdi, bloco1
    mov esi, 44100
    call sound_play
    call sound_close

    mov eax, 60
    xor edi, edi
    syscall