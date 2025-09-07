.data
    msg: .asciiz " Serie Fibonacci \n "
    msg1: .asciiz "Cuantos números de Fibonacci, quiere generar: "
  	 msg2: .asciiz "Total de terminos  en la serie: "
    salto:   .asciiz "\n"

.text
main:
    # Mostrar mensaje
    li $v0, 4
    la $a0, msg
    syscall
    
    # Mostrar mensaje
    li $v0, 4
    la $a0, msg1
    syscall

    # Leer cantidad de términos
    li $v0, 5
    syscall
    move $t0, $v0     # $t0 = n cantidad de terminos 
    
    
    #  contador de la serie de números 
    li $t5, 0            

    # Los dos primeros números de Fibonacci
    li $t1, 0         # t1 = 0
    li $t2, 1         # t2 = 1

    # Mostrar  t1
    li $v0, 1
    move $a0, $t1
    syscall
    
    # En esta aprte se incorpora un salto de linea para que los distintos terminos queden como una lista.
    li $v0, 4
    la $a0, salto
    syscall
    
    # contadores para la sumatoria   
    add  $t5, $t5, $t1   
    
    # Si el ususario solo ingresa 1  termino , al comparar salta a la instrucción de finalizar. 
    li $t3, 1       # Número inicial. 
    beq $t0, 1, fin #  Comparación del termino ingresados si es 1 , aqui se ejecuta y finaliza.

    # Mostrar t2
    li $v0, 1
    move $a0, $t2
    syscall
    
    # Salto de línea 
    li $v0, 4
    la $a0, salto
    syscall
    
    # contadores para la sumatoria 
    add  $t5, $t5, $t2 
    addi $t3, $t3, 1  
    
    # en esta parte este bloque corresponde a las instrucciones , de comparacion y suma de los terminos.
loop:
    # Verificar si terminamos
    beq $t3, $t0, fin

    # Calcular siguiente término
    add $t4, $t1, $t2     # t4 = t1 + t2

    # Imprimir t4
    li $v0, 1
    move $a0, $t4
    syscall
    
    # Salto de línea 
    li $v0, 4
    la $a0, salto
    syscall
    
    # los  contadores sumando, cada vez  que se repite las instrucciones.  
    add  $t5, $t5, $t4  

    # Actualizar valores: avanzar en la serie
    move $t1, $t2         # t1 = t2
    move $t2, $t4         # t2 = t4

    addi $t3, $t3, 1     
    j loop

fin:

    # Salto de línea 
    li $v0, 4
    la $a0, salto
    syscall
    
    # Mostrar mensaje de suma total
    li $v0, 4
    la $a0, msg2
    syscall

    # Mostrar la suma total de la serie.
    li $v0, 1
    move $a0, $t5
    syscall

    # Salto de línea 
    li $v0, 4
    la $a0, salto
    syscall
    
    li $v0, 10
    syscall
