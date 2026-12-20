extern sound_init, sound_play, sound_close

MAX_AMOSTRAS equ 441000
AMPLITUDE equ 4000
TAXA_AMOSTRAGEM equ 44100


section .data
    sequencia:
        dd 1.0
        dw 441, 0, 0, 0, 0, 0 
        dd 0.5
        dw 321, 0, 0, 0, 0, 0 
        dd 0.75
        dw 0, 0, 0, 0, 0, 0
        dd 2.5
        dw 131, 165, 196, 262, 330, 392
    n_blocos equ 4

section .bss
    bloco1 resw MAX_AMOSTRAS

section .text

gerar_acorde: 
    mov r8, rdi
    mov r10, rdx
    
    xor edi, edi

zero:
    mov word [r8 + rdi*2], 0
    inc edi
    cmp edi, esi
    jb zero

    mov r9d, 6

voz: 
   movzx ecx, word [r10]
   add r10, 2
   cmp ecx, 0
   je proxima_voz

   mov eax, TAXA_AMOSTRAGEM
   xor edx, edx
   div ecx
   mov ecx, eax
   shr eax, 1
   mov r11d, eax

   xor edi, edi
   xor edx, edx

amostra: 
    mov ax, AMPLITUDE
    cmp edx, r11d
    jb somar 
    mov ax, -AMPLITUDE

somar:
    add [r8 + rdi*2], ax
    inc edx
    cmp edx, ecx
    jb seguinte
    xor edx, edx

seguinte:
    inc edi
    cmp edi, esi
    jb amostra

proxima_voz:
    dec r9d
    jnz voz
    ret

global  _start
_start:
    call sound_init
    mov r12, sequencia
    mov r13d , n_blocos

proximo_bloco:
    movss xmm0, [r12]
    mov eax, TAXA_AMOSTRAGEM
    cvtsi2ss xmm1, eax
    mulss xmm0, xmm1
    cvttss2si ebx, xmm0

    mov rdi, bloco1
    mov esi, ebx
    lea rdx, [r12 + 4]
    call gerar_acorde


    mov rdi, bloco1
    mov esi, ebx
    call sound_play


    add r12, 16
    dec r13d
    jnz proximo_bloco

    call sound_close

    mov eax, 60
    xor edi, edi
    syscall
    