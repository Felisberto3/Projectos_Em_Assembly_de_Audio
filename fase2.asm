extern sound_init, sound_play, sound_close
MAX_AMOSTRAS equ 441000
AMPLITUDE equ 4000
TAXA_AMOSTRAGEM equ 44100

section .data
    F dd 321
    D dd 0.5

section .bss
    amostras resw MAX_AMOSTRAS

section .text
global  _start
_start: 
    call sound_init
    movss xmm0, [D]
    mov eax, TAXA_AMOSTRAGEM
    cvtsi2ss xmm1, eax
    mulss xmm0, xmm1
    cvttss2si ebx, xmm0

    xor esi,esi

zero:
    mov word [amostras + rsi*2], 0
    inc esi
    cmp esi, ebx
    jb zero

    mov ecx, [F]
    cmp ecx, 0
    je tocar

    mov eax, TAXA_AMOSTRAGEM
    xor edx, edx
    div ecx
    mov ecx, eax
    shr eax, 1
    mov r8d, eax

    xor esi, esi
    xor edx, edx

ciclo:
    mov ax, AMPLITUDE
    cmp edx, r8d
    jb guardar
    mov ax, -AMPLITUDE

guardar:    
    mov [amostras + rsi*2], ax

    inc edx
    cmp     edx, ecx
    jb seguinte
    xor edx, edx

seguinte:
    inc esi
    cmp esi, ebx
    jb ciclo

tocar:  
    mov rdi, amostras
    mov esi, ebx
    call sound_play

    call sound_close


    mov eax, 60
    xor edi, edi
    syscall