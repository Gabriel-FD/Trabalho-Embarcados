; vers�o de 10/05/2007
; corrigido erro de arredondamento na rotina line.
; circle e full_circle disponibilizados por Jefferson Moro em 10/2009
;
mouse

segment code
..start:
    		mov 		ax,data
    		mov 		ds,ax
    		mov 		ax,stack
    		mov 		ss,ax
    		mov 		sp,stacktop

; salvar modo corrente de video(vendo como est� o modo de video da maquina)
            mov  		ah,0Fh
    		int  		10h
    		mov  		[modo_anterior],al   

; alterar modo de video para gr�fico 640x480 16 cores
    	mov     	al,12h
   		mov     	ah,0
    	int     	10h
		
;pinta a tela de branco
		mov byte[cor], branco
        mov ax, 0 ; x1
        mov bx, 0 ;y1 and y2
        mov cx, 639 ;x2
        mov word [yf], 479 ;yf
        call full_rectangle

;faz os quadrinhos em baixo para colocar velocidade de angulo
		mov byte[cor], preto
        mov ax, 147 ; x1
        mov bx, 23 ;y1 and y2
        mov cx, 267 ;x2
        mov word [yf], 53 ;yf
        call full_rectangle

		mov byte[cor], cinza
        mov ax, 150 ; x1
        mov bx, 26 ;y1 and y2
        mov cx, 270 ;x2
        mov word [yf], 56 ;yf
        call full_rectangle

		mov byte[cor], preto
        mov ax, 147 ; x1
        mov bx, 70 ;y1 and y2
        mov cx, 267 ;x2
        mov word [yf], 100 ;yf
        call full_rectangle

		mov byte[cor], cinza
        mov ax, 150 ; x1
        mov bx, 73 ;y1 and y2
        mov cx, 270 ;x2
        mov word [yf], 103 ;yf
        call full_rectangle

;faz os quadrinhos para printar a altura e distância
		mov byte[cor], preto
        mov ax, 496 ; x1
        mov bx, 23 ;y1 and y2
        mov cx, 616 ;x2
        mov word [yf], 53 ;yf
        call full_rectangle

		mov byte[cor], cinza
        mov ax, 499 ; x1
        mov bx, 26 ;y1 and y2
        mov cx, 619 ;x2
        mov word [yf], 56 ;yf
        call full_rectangle

		mov byte[cor], preto
        mov ax, 496 ; x1
        mov bx, 70 ;y1 and y2
        mov cx, 616 ;x2
        mov word [yf], 100 ;yf
        call full_rectangle

		mov byte[cor], cinza
        mov ax, 499 ; x1
        mov bx, 73 ;y1 and y2
        mov cx, 619 ;x2
        mov word [yf], 103 ;yf
        call full_rectangle

;tela para o canhao
		mov byte [cor], branco_intenso
		mov byte [edge_color], cinza
		mov ax, 20 ; 20
		mov bx, 123 ;  123
		mov cx, 619  ; 619
		mov word [yf], 429 ; 439
		mov word [edge], 3 ; 3
		call edge_rectangle

;desenha canhao
		mov byte[cor], marrom
        mov ax, 40 ; x1
        mov bx, 123 ;y1 
        mov cx, 80 ;x2
		mov dx, 163 ;y2
        mov word [inclin], 183 ;tamanho
        call inclined_rectangle

		mov ax, 40;xc
		push ax
		mov ax, 143;yc
		push ax
		mov ax, 20;r
		push ax
		call full_circle
		

;print velocidade e angulo
        mov     	cx,	14		;n�mero de caracteres
    	mov     	bx,0
    	mov     	dh, 27		;linha 0-29
    	mov     	dl, 4			;coluna 0-79
		mov 		byte [cor], amarelo
l127:
		call	cursor
    	mov     al,[bx+mens_ang]
		call	caracter
    	inc     bx			;proximo caracter
		inc		dl			;avanca a coluna
    	loop    l127

        mov     	cx,17			;n�mero de caracteres
    	mov     	bx,0
    	mov     	dh, 24		;linha 0-29
    	mov     	dl, 1			;coluna 0-79
		mov 		byte [cor], amarelo
l140:
		call	cursor
    	mov     al,[bx+mens_vel]
		call	caracter
    	inc     bx			;proximo caracter
		inc		dl			;avanca a coluna
    	loop    l140

;print altura e distância
        mov     	cx,	11		;n�mero de caracteres
    	mov     	bx,0
    	mov     	dh, 27		;linha 0-29
    	mov     	dl, 50			;coluna 0-79
		mov 		byte [cor], amarelo
l154:
		call	cursor
    	mov     al,[bx+mens_alt]
		call	caracter
    	inc     bx			;proximo caracter
		inc		dl			;avanca a coluna
    	loop    l154

        mov     	cx,14			;n�mero de caracteres
    	mov     	bx,0
    	mov     	dh, 24		;linha 0-29
    	mov     	dl, 47			;coluna 0-79
		mov 		byte [cor], amarelo
l167:
		call	cursor
    	mov     al,[bx+mens_dist]
		call	caracter
    	inc     bx			;proximo caracter
		inc		dl			;avanca a coluna
    	loop    l167

        


;escrever uma mensagem
        mov     	cx,6			;n�mero de caracteres
    	mov     	bx,0
    	mov     	dh, 1		;linha 0-29
    	mov     	dl, 36			;coluna 0-79
		mov 		byte [cor], amarelo
l4:
		call	cursor
    	mov     al,[bx+mens]
		call	caracter
    	inc     bx			;proximo caracter
		inc		dl			;avanca a coluna
    	loop    l4


	    


;***************************************************************************
;Código de calculo da distancia e altura

main:
		mov ah, 0
    	int 16h                    ; AL = caractere ASCII

		cmp al, 'v'
		je near vel
		cmp al, 'a'
		je near ang
		cmp al, 't'
		je near tiro
		cmp al, 'l'
		je near clean
		cmp al, 's'
		je near exit

		mov ax, [velocidade]
		mov bx, [angulo]
		cmp ax, 0
		je main
		cmp bx, 0
		je main

		jmp main

vel:
		;apaga as informações dos quadrinho velocidade
		mov byte[cor], cinza
        mov ax, 150 ; x1
        mov bx, 73 ;y1 and y2
        mov cx, 270 ;x2
        mov word [yf], 103 ;yf
        call full_rectangle
		
		mov 		cx, 1
    	xor 		bx,bx
    	mov     	dh, 24		;linha 0-29
    	mov     	dl, 19		;coluna 0-79
		mov 		byte [cor], amarelo
		call scan
		mov [velocidade], ax ; no fim da função scan ela joga o valor digitado para ax
		jmp main

ang:
	;apaga quadrinho angulo
	mov byte[cor], cinza
	mov ax, 150 ; x1
	mov bx, 26 ;y1 and y2
	mov cx, 270 ;x2
	mov word [yf], 56 ;yf
	call full_rectangle

    mov cx, 1
    xor bx, bx
    mov dh, 27
    mov dl, 19
    mov byte [cor], amarelo
    call scan
    
    ; Validar se o ângulo está entre 1 e 89 graus
    cmp ax, 0
    jb angulo_invalido
    cmp ax, 90
    ja angulo_invalido
	; Ângulo válido
    mov [angulo], ax
    
apaga_erro:
   	mov byte[cor], branco
	mov ax, 1 ; x1
	mov bx, 445 ;y1 and y2
	mov cx, 180 ;x2
	mov word [yf], 479 ;yf
	call full_rectangle

    jmp main

angulo_invalido:
    ; Mostrar mensagem de erro
    mov cx, 15
    mov bx, 0
    mov dh, 1
    mov dl, 1
    mov byte [cor], vermelho
    
mostra_erro:
    call cursor
    mov al, [bx + mens_erro_angulo]
    call caracter
    inc bx
    inc dl
    loop mostra_erro
    
    jmp ang  ; Voltar para pedir o ângulo novamente


tiro:
		;inicia tiro limpando os dados nos quadrinhos
		;apaga as informações dos quadrinhos altura e distância
		mov byte[cor], cinza
        mov ax, 499 ; x1
        mov bx, 26 ;y1 and y2
        mov cx, 619 ;x2
        mov word [yf], 56 ;yf
        call full_rectangle

		mov byte[cor], cinza
        mov ax, 499 ; x1
        mov bx, 73 ;y1 and y2
        mov cx, 619 ;x2
        mov word [yf], 103 ;yf
        call full_rectangle

		;faz o print do calculo da distancia e da altura
		call calculo_distancia
		; DI já contém o ponteiro para a string convertida
		mov si, di              ; SI = ponteiro para string da distância
		mov bx, 0
		mov dh, 24              ; linha
		mov dl, 63              ; coluna
		mov byte [cor], amarelo
    
print_dist:
		call cursor
		mov al, [si]            ; Pega caractere da string
		cmp al, 0               ; Fim da string?
		je fim_dist
		call caracter
		inc si                  ; próximo caractere
		inc dl                  ; avança coluna
		jmp print_dist
fim_dist:

		call calculo_altura
		; DI já contém o ponteiro para a string convertida  
		mov si, di              ; SI = ponteiro para string da altura
		mov bx, 0
		mov dh, 27              ; linha
		mov dl, 63              ; coluna
		mov byte [cor], amarelo
    
print_alt:
		call cursor
		mov al, [si]            ; Pega caractere da string
		cmp al, 0               ; Fim da string?
		je fim_alt
		call caracter
		inc si                  ; próximo caractere
		inc dl                  ; avança coluna
		jmp print_alt
fim_alt:

		call plotar_trajetoria
		jmp main

clean:
;tela para o canhao
		mov byte [cor], branco_intenso
		mov byte [edge_color], cinza
		mov ax, 20 ; 20
		mov bx, 123 ;  123
		mov cx, 619  ; 619
		mov word [yf], 429 ; 439
		mov word [edge], 3 ; 3
		call edge_rectangle

;desenha canhao
		mov byte[cor], marrom
        mov ax, 40 ; x1
        mov bx, 123 ;y1 
        mov cx, 80 ;x2
		mov dx, 163 ;y2
        mov word [inclin], 183 ;tamanho
        call inclined_rectangle

		mov ax, 40;xc
		push ax
		mov ax, 143;yc
		push ax
		mov ax, 20;r
		push ax
		call full_circle
		jmp main

exit:
		mov    	ah,08h
		int     21h
	    mov  	ah,0   			; set video mode
	    mov  	al,[modo_anterior]   	; modo anterior
		int  	10h
		mov     ax,4c00h
		int     21h

;***************************************************************************
;
;   fun��o cursor
;
; dh = linha (0-29) e  dl=coluna  (0-79)
cursor:
		pushf
		push 		ax
		push 		bx
		push		cx
		push		dx
		push		si
		push		di
		push		bp
		mov     	ah,2
		mov     	bh,0
		int     	10h
		pop		bp
		pop		di
		pop		si
		pop		dx
		pop		cx
		pop		bx
		pop		ax
		popf
		ret
;_____________________________________________________________________________
;
;   fun��o caracter escrito na posi��o do cursor
;
; al= caracter a ser escrito
; cor definida na variavel cor
caracter:
		pushf
		push 		ax
		push 		bx
		push		cx
		push		dx
		push		si
		push		di
		push		bp
		mov     	ah,9
		mov     	bh,0
		mov     	cx,1
   		mov     	bl,[cor]
		int     	10h
		pop		bp
		pop		di
		pop		si
		pop		dx
		pop		cx
		pop		bx
		pop		ax
		popf
		ret
;_____________________________________________________________________________
;
;   fun��o plot_xy
;
; push x; push y; call plot_xy;  (x<639, y<479)
; cor definida na variavel cor
plot_xy:
		push		bp
		mov		bp,sp
		pushf
		push 		ax
		push 		bx
		push		cx
		push		dx
		push		si
		push		di
	    mov     	ah,0ch
	    mov     	al,[cor]
	    mov     	bh,0
	    mov     	dx,479
		sub		dx,[bp+4]
	    mov     	cx,[bp+6]
	    int     	10h
		pop		di
		pop		si
		pop		dx
		pop		cx
		pop		bx
		pop		ax
		popf
		pop		bp
		ret		4
;-----------------------------------------------------------------------------
;    fun��o full_circle
;	 push xc; push yc; push r; call full_circle;  (xc+r<639,yc+r<479)e(xc-r>0,yc-r>0)
; cor definida na variavel cor		
full_circle:
	push 	bp
	mov	 	bp,sp
	pushf                        ;coloca os flags na pilha
	push 	ax
	push 	bx
	push	cx
	push	dx
	push	si
	push	di

	mov		ax,[bp+8]    ; resgata xc
	mov		bx,[bp+6]    ; resgata yc
	mov		cx,[bp+4]    ; resgata r
	
	mov		si,bx
	sub		si,cx
	push    ax			;coloca xc na pilha			
	push	si			;coloca yc-r na pilha
	mov		si,bx
	add		si,cx
	push	ax		;coloca xc na pilha
	push	si		;coloca yc+r na pilha
	call line
	
		
	mov		di,cx
	sub		di,1	 ;di=r-1
	mov		dx,0  	;dx ser� a vari�vel x. cx � a variavel y
	
;aqui em cima a l�gica foi invertida, 1-r => r-1
;e as compara��es passaram a ser jl => jg, assim garante 
;valores positivos para d

stay_full:				;loop
	mov		si,di
	cmp		si,0
	jg		inf_full       ;caso d for menor que 0, seleciona pixel superior (n�o  salta)
	mov		si,dx		;o jl � importante porque trata-se de conta com sinal
	sal		si,1		;multiplica por doi (shift arithmetic left)
	add		si,3
	add		di,si     ;nesse ponto d=d+2*dx+3
	inc		dx		;incrementa dx
	jmp		plotar_full
inf_full:	
	mov		si,dx
	sub		si,cx  		;faz x - y (dx-cx), e salva em di 
	sal		si,1
	add		si,5
	add		di,si		;nesse ponto d=d+2*(dx-cx)+5
	inc		dx		;incrementa x (dx)
	dec		cx		;decrementa y (cx)
	
plotar_full:	
	mov		si,ax
	add		si,cx
	push	si		;coloca a abcisa y+xc na pilha			
	mov		si,bx
	sub		si,dx
	push    si		;coloca a ordenada yc-x na pilha
	mov		si,ax
	add		si,cx
	push	si		;coloca a abcisa y+xc na pilha	
	mov		si,bx
	add		si,dx
	push    si		;coloca a ordenada yc+x na pilha	
	call 	line
	
	mov		si,ax
	add		si,dx
	push	si		;coloca a abcisa xc+x na pilha			
	mov		si,bx
	sub		si,cx
	push    si		;coloca a ordenada yc-y na pilha
	mov		si,ax
	add		si,dx
	push	si		;coloca a abcisa xc+x na pilha	
	mov		si,bx
	add		si,cx
	push    si		;coloca a ordenada yc+y na pilha	
	call	line
	
	mov		si,ax
	sub		si,dx
	push	si		;coloca a abcisa xc-x na pilha			
	mov		si,bx
	sub		si,cx
	push    si		;coloca a ordenada yc-y na pilha
	mov		si,ax
	sub		si,dx
	push	si		;coloca a abcisa xc-x na pilha	
	mov		si,bx
	add		si,cx
	push    si		;coloca a ordenada yc+y na pilha	
	call	line
	
	mov		si,ax
	sub		si,cx
	push	si		;coloca a abcisa xc-y na pilha			
	mov		si,bx
	sub		si,dx
	push    si		;coloca a ordenada yc-x na pilha
	mov		si,ax
	sub		si,cx
	push	si		;coloca a abcisa xc-y na pilha	
	mov		si,bx
	add		si,dx
	push    si		;coloca a ordenada yc+x na pilha	
	call	line
	
	cmp		cx,dx
	jb		fim_full_circle  ;se cx (y) est� abaixo de dx (x), termina     
	jmp		stay_full		;se cx (y) est� acima de dx (x), continua no loop
	
	
fim_full_circle:
	pop		di
	pop		si
	pop		dx
	pop		cx
	pop		bx
	pop		ax
	popf
	pop		bp
	ret		6
;-----------------------------------------------------------------------------
;
			
full_rectangle:
		push ax
		push bx
		push cx
		push bx
		call line
		inc bx
		cmp bx, word [yf]
		jbe full_rectangle
		ret	


edge_rectangle:
		push ax
		push bx
		push cx
		call full_rectangle
		pop cx
		pop bx
		mov al, byte [edge_color]
		mov byte [cor], al
		pop ax
		mov dx, bx ;dx = yi --123
		sub bx, word [edge] ; bx = yi-edge --120
edgeInf: ;responsavel por fazer a borda de baixo (de baixo para cima)
		push ax ; xi 
		push bx ; yi 
		push cx ; xf 
		push bx ; yi
		call line
		inc bx 
		cmp bx, dx ;no topo do codigo dx recebe a altura inicial
		jb edgeInf
		;ax = 20
		;bx = 123
		;cx = 619
		;dx = 123
		mov dx, word [yf] 
		add dx, word [edge] ; dx = xf+edge = 442
		
edgeSup:
		push ax
		push dx; 440
		push cx
		push dx
		call line
		dec dx ; 439
		cmp dx, word [yf]
		ja edgeSup


		add dx, word [edge]; dx = xf+edge
		push cx ; cx =xf = 619
		mov cx, ax ; cx = 20
		sub ax, word [edge] ; ax = xi-edge = 17
		sub bx, word [edge] ; bx = yi-edge = 120
edgeEsq:
		push ax; 17
		push bx
		push ax
		push dx
		call line
		inc ax
		cmp ax, cx ;antes da subtração cx recebe o valor inicial de ax
		jb edgeEsq
		pop cx ; cx = xf = 619
		push ax ; 20
		mov ax, cx ;ax = 619
		add cx, word [edge] ; cx = xf+edge = 622

edgeDir:
		push cx ; 622
		push bx
		push cx
		push dx
		call line
		dec cx
		cmp cx, ax
		ja edgeDir
		pop ax
		mov word [cor], branco_intenso
		ret


inclined_rectangle:
		push ax
		push bx
		push cx
		push dx
		call line
		inc	bx
		inc dx
		dec ax
		dec cx
		cmp dx, word [inclin]
		jl inclined_rectangle
		ret 

scan:
    mov ah, 0
    int 16h                    ; AL = caractere ASCII

    cmp al, 13                 ; Enter - finaliza
    je end_scan
    cmp al, 's'                ; Tecla 's' - sai
    je near exit
    
    ; Verifica se é dígito 0-9
    cmp al, '0'
    jb scan                    ; Ignora se < '0'
    cmp al, '9'
    ja scan                    ; Ignora se > '9'
    
    ; Armazena caractere ASCII (não convertido ainda)
    mov [scanner + bx], al
    
    call cursor
    call caracter
    
    inc bx                     ; próximo caractere
    inc dl                     ; avança coluna
    jmp scan

end_scan:
    mov cx, bx                 ; CX = quantidade de dígitos
    push cx                    ; Salva tamanho original
    
    xor bx, bx                 ; BX = índice
    xor ax, ax                 ; AX = acumulador = 0
    mov si, 10                 ; SI = multiplicador

converte_numero:
    ; Converte caractere ASCII para número
    mov dl, [scanner + bx]     ; DL = caractere ASCII '0'-'9'
    sub dl, '0'                ; Converte para número 0-9
    xor dh, dh                 ; DX = 0..9
    
    ; AX = AX * 10 + novo_digito
    push dx                    ; Salva dígito
    mul si                     ; AX = AX * 10
    pop dx                     ; Recupera dígito
    add ax, dx                 ; AX += dígito
    
    inc bx                     ; Próximo caractere
    loop converte_numero
    
    ; AX agora contém o valor numérico convertido!
    pop cx                     ; Recupera tamanho da string
	ret

sin:
    ; AX = ângulo em graus (0-180)
    cmp ax, 90
    jbe .primeiro_quadrante
    
    ; Segundo quadrante: sen(θ) = sen(180° - θ)
    mov bx, 180
    sub bx, ax
    mov ax, bx ; ax = 180 - θ
    
.primeiro_quadrante:
    ; Garantir que não ultrapasse 90°
    cmp ax, 90
    jbe .buscar_tabela
	mov ax, 45
    
.buscar_tabela:
    mov bx, ax
    shl bx, 1
    mov ax, [tabela_senos + bx]
    mov [seno], ax
    ret

calculo_distancia:
    ; sin(2θ) - garantir que 2θ não passe de 180°
    mov ax, [angulo]
    mov bx, 2
    mul bx                 ; AX = 2θ
    cmp ax, 180
    jbe .calcular_seno
    mov ax, 180
    
.calcular_seno:
    call sin
    mov ax, [velocidade]
    mov bx, ax
    mul bx                 ; DX:AX = velocidade²
    
    mov bx, [seno]         ; BX = sin(2θ) × 1000
    mul bx                 ; DX:AX = velocidade² × sin(2θ) × 1000
    
    ; Divisão por 9800 (1000 × 9.8)
    mov bx, 9800
    div bx
    mov [distancia], ax
    call hex_to_dec
    
    ret

calculo_altura:

    mov ax, [angulo]
    call sin
    
    ; sin²(θ) = (sin(θ))² / 1000
    mov ax, [seno]
    mov bx, ax
    mul bx                 ; DX:AX = sin²(θ) × 1000000
    mov bx, 1000
    div bx                 ; AX = sin²(θ) × 1000
    
    ; velocidade² × sin²(θ)
	mov cx, ax
    mov bx, [velocidade]
	mov ax, bx 
	mul bx ; ax = v^2
    mul cx                ; DX:AX = velocidade² × sin²(θ) × 1000
    
    ; Divisão por 19600 (2 × 9.8 × 1000)
    mov bx, 19600
    div bx
    mov [altura], ax
    call hex_to_dec
    
    ret

;======================================================================
; CORREÇÃO DA TRAJETÓRIA
;======================================================================

plotar_trajetoria:
    ; Calcular velocidades iniciais
    mov ax, [angulo]
    call sin
    mov ax, [velocidade]
    mov bx, [seno]
    mul bx
    mov bx, 1000
    div bx
    mov [vy], ax
    
    mov ax, [angulo]
    call cos
    mov ax, [velocidade]
    mov bx, [coseno]
    mul bx
    mov bx, 1000
    div bx
    mov [vx], ax
    
    mov ax, [distancia]
    cmp ax, 2000
    ja .trajetoria_vermelha

	mov ax, [altura]
	cmp ax, 1000
	ja .trajetoria_vermelha
    
    
.trajetoria_normal:
	push ax
	mov al, byte [colorido]
    mov byte [cor], al 
	inc al
	cmp al, branco_intenso
	je .preto

	cmp al, vermelho
	jne .coloridinho
	inc al

.coloridinho
	mov byte[colorido], al
	pop ax
    jmp .plotar

.preto
	mov byte [colorido], preto
	mov byte [cor], preto
	pop ax
	jmp .plotar


.trajetoria_vermelha
    mov byte [cor], vermelho


.plotar:
    ; Posição inicial: BOCA DO CANHÃO (80, 143)
    mov cx, 0
    mov word [px], 72
    mov word [py], 172
    
.loop_trajetoria:
    ; x = x0 + vx * t (MRU)
    mov ax, [vx]
    mul cx
    mov bx, 41           ; Ajuste de escala otimizado
    div bx
    add ax, [px]
    mov [x_atual], ax
    
    ; y = y0 + vy × t - (g × t²)/2
    mov ax, [vy]
    mul cx
    mov bx, 41 ; quanto maior mais curto da tela
    div bx
    mov bx, [py]
    add ax, bx
    mov [y_temp], ax
    
    ; (g × t²)/2 (g = 10 m/s²)
    mov ax, cx
    mul cx
    mov bx, 8           ; 10/2 = 5 - ajuste de altura
    mul bx
    mov bx, 704 ;quanto maior mais alto na tela
    div bx
    
    mov bx, [y_temp]
    sub bx, ax
    mov [y_atual], bx
    
    ; Verificar limites da tela do canhão
    mov ax, [x_atual]
    cmp ax, 20
    jb .fim_trajetoria
    cmp ax, 619
    ja .fim_trajetoria
    
    mov ax, [y_atual]
    cmp ax, 123
    jb .fim_trajetoria
    cmp ax, 427
    ja .fim_trajetoria
    
    ; Plotar ponto
    mov ax, [x_atual]
    mov bx, [y_atual]
    push ax
    push bx
    call plot_xy
    
	inc cx
    jmp .loop_trajetoria

.fim_trajetoria:
    ret

hex_to_dec:
    ; Entrada: AX = número a converter
    ; Saída: string em 'mem' terminada em 0
    mov di, mem + 5        ; Buffer para 5 dígitos
    mov byte [di], 0       ; Terminador null
    mov bx, 10             ; Divisor
    
.convert:
    xor dx, dx             ; DX = 0
    div bx                 ; AX = quociente, DX = resto
    add dl, '0'            ; Converte resto para ASCII
    dec di                 ; Move para posição anterior
    mov [di], dl           ; Armazena dígito
    test ax, ax            ; AX == 0?
    jnz .convert           ; Não, continua
    
    ; Retorna ponteiro para string em DI
    ret

; Função cosseno (usando cos(θ) = sin(90-θ))
cos:
    mov bx, 90
    sub bx, ax
    mov ax, bx
    call sin
    mov ax, [seno]
    mov [coseno], ax
    ret
;-----------------------------------------------------------------------------
;   fun��o line
;
; push x1; push y1; push x2; push y2; call line;  (x<639, y<479)
line:
		push		bp
		mov		bp,sp
		pushf                        ;coloca os flags na pilha
		push 		ax
		push 		bx
		push		cx
		push		dx
		push		si
		push		di
		mov		ax,[bp+10]   ; resgata os valores das coordenadas x1
		mov		bx,[bp+8]    ; resgata os valores das coordenadas y1
		mov		cx,[bp+6]    ; resgata os valores das coordenadas x2
		mov		dx,[bp+4]    ; resgata os valores das coordenadas y2
		cmp		ax,cx
		je		line2 ;ax = cx
		jb		line1 ; ax < cx
		xchg		ax,cx
		xchg		bx,dx
		jmp		line1
line2:		; deltax=0
		cmp		bx,dx  ;subtrai dx de bx
		jb		line3
		xchg		bx,dx        ;troca os valores de bx e dx entre eles
line3:	; dx > bx
		push		ax
		push		bx
		call 		plot_xy
		cmp		bx,dx
		jne		line31
		jmp		fim_line
line31:		
        inc		bx
		jmp		line3
;deltax <>0
line1:
; comparar m�dulos de deltax e deltay sabendo que cx>ax
	; cx > ax
		push		cx
		sub		cx,ax
		mov		[deltax],cx
		pop		cx
		push		dx
		sub		dx,bx
		ja		line32
		neg		dx
line32:		
		mov		[deltay],dx
		pop		dx

		push		ax
		mov		ax,[deltax]
		cmp		ax,[deltay]
		pop		ax
		jb		line5

	; cx > ax e deltax>deltay
		push		cx
		sub		cx,ax
		mov		[deltax],cx
		pop		cx
		push		dx
		sub		dx,bx
		mov		[deltay],dx
		pop		dx

		mov		si,ax
line4:
		push		ax
		push		dx
		push		si
		sub		si,ax	;(x-x1)
		mov		ax,[deltay]
		imul		si
		mov		si,[deltax]		;arredondar
		shr		si,1
; se numerador (DX)>0 soma se <0 subtrai
		cmp		dx,0
		jl		ar1
		add		ax,si
		adc		dx,0
		jmp		arc1
ar1:		sub		ax,si
		sbb		dx,0
arc1:
		idiv		word [deltax]
		add		ax,bx
		pop		si
		push		si
		push		ax
		call		plot_xy
		pop		dx
		pop		ax
		cmp		si,cx
		je		fim_line
		inc		si
		jmp		line4

line5:		cmp		bx,dx
		jb 		line7
		xchg		ax,cx
		xchg		bx,dx
line7:
		push		cx
		sub		cx,ax
		mov		[deltax],cx
		pop		cx
		push		dx
		sub		dx,bx
		mov		[deltay],dx
		pop		dx



		mov		si,bx
line6:
		push		dx
		push		si
		push		ax
		sub		si,bx	;(y-y1)
		mov		ax,[deltax]
		imul		si
		mov		si,[deltay]		;arredondar
		shr		si,1
; se numerador (DX)>0 soma se <0 subtrai
		cmp		dx,0
		jl		ar2
		add		ax,si
		adc		dx,0
		jmp		arc2
ar2:		sub		ax,si
		sbb		dx,0
arc2:
		idiv		word [deltay]
		mov		di,ax
		pop		ax
		add		di,ax
		pop		si
		push		di
		push		si
		call		plot_xy
		pop		dx
		cmp		si,dx
		je		fim_line
		inc		si
		jmp		line6

fim_line:
		pop		di
		pop		si
		pop		dx
		pop		cx
		pop		bx
		pop		ax
		popf
		pop		bp
		ret		8
;*******************************************************************
segment data

cor		db		branco_intenso

;	I R G B COR
;	0 0 0 0 preto
;	0 0 0 1 azul
;	0 0 1 0 verde
;	0 0 1 1 cyan
;	0 1 0 0 vermelho
;	0 1 0 1 magenta
;	0 1 1 0 marrom
;	0 1 1 1 branco
;	1 0 0 0 cinza
;	1 0 0 1 azul claro
;	1 0 1 0 verde claro
;	1 0 1 1 cyan claro
;	1 1 0 0 rosa
;	1 1 0 1 magenta claro
;	1 1 1 0 amarelo
;	1 1 1 1 branco intenso

preto		equ		0
azul		equ		1
verde		equ		2
cyan		equ		3
vermelho	equ		4
magenta		equ		5
marrom		equ		6
branco		equ		7
cinza		equ		8
azul_claro	equ		9
verde_claro	equ		10
cyan_claro	equ		11
rosa		equ		12
magenta_claro	equ		13
amarelo		equ		14
branco_intenso	equ		15

modo_anterior	db		0
linha   	dw  		0
coluna  	dw  		0
deltax		dw		0
deltay		dw		0	
mens    	db  		'Canhao'
mens_ang	db			'Angulo (grau):'
mens_vel	db			'Velocidade (m/s):'
mens_alt	db			'Altura (m):'
mens_dist	db			'Distancia (m):'
mens_erro_angulo db 	'Angulo invalido'
yf		    dw      0
inclin 		dw 		0
edge		dw		0
edge_color 	db		0
velocidade	dw      0 ;valor usado nas contas
angulo		dw 		0
angulo_rad 	dw 		0 ; Ângulo em radianos × 1000
distancia	dw 		0
altura		dw 		0
scanner 	db 		0
seno		dw 		0
mem 		dw		0
colorido 	db		0
vx          dw 		0
vy          dw 		0
px          dw 		0
py          dw 		0
x_atual     dw 		0
y_atual     dw 		0
y_temp      dw 		0
coseno      dw 		0
distancia_real dw 	0
tempo		dw 		0
tabela_senos:  dw	0,17,35,52,70,87,105,122,139,156,174,191,208,225,242,259,276,292,309,326,342,358,375,391,407,423,438,454,469,485,500,515,530,545,559,574,588,602,616,629,643,656,669,682,695,707,719,731,743,754,766,777,788,798,809,819,829,839,848,857,866,875,883,891,899,907,914,921,927,934,940,946,951,956,961,967,970,974,978,982,985,988,990,993,995,996,998,999,999,1000,1000
;*************************************************************************
segment stack stack
    		resb 		512
stacktop:


