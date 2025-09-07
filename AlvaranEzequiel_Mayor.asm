.data
		msg: .asciiz "Comparación de 5 números, para hallar el número mayor \n "
		msg1: .asciiz "\nIngresa el primer número: "
		msg2: .asciiz "Ingresa el segundo número: "
 		msg3: .asciiz "Ingresa el tercer número: "
		msg4: .asciiz "Ingresa el cuarto número: "
		msg5: .asciiz "Ingresa el quinto número:  "
    	res:  .asciiz "\n El número mayor es: "

.text
main:
    	# sección que contiene las instrucciones para leer los números.
    	
    	# Menssaje inicial
    	li $v0, 4
    	la $a0, msg
    	syscall
    	
    	#num1
    	li $v0, 4
    	la $a0, msg1
    	syscall
    
    	li $v0, 5
    	syscall
    	move $t0, $v0  
    
   	# num2  
    	li $v0, 4
    	la $a0, msg2
    	syscall

    	li $v0, 5
    	syscall
    	move $t1, $v0    
    
    	# num3
    	li $v0, 4
    	la $a0, msg3
    	syscall

	li $v0, 5
    	syscall
    	move $t2, $v0    
    
    	# num4
    	li $v0, 4
    	la $a0, msg4
    	syscall

    	li $v0, 5
    	syscall
    	move $t3, $v0    
    
    	# num5
    	li $v0, 4
    	la $a0, msg5
    	syscall

    	li $v0, 5
    	syscall
    	move $t4, $v0    

    	# Sección de comparación, con cada uno de los valores. El mayor es almacenado en t5 
    
    	# Se realiza el movimiento de t0 a t5 para lograr realizar las comparaciones adecuadamente, 
    	# ya que al realizarla las pruebas sin esa linea,  no siempre me daba la respuesta correcta.
    	
    	move $t5, $t0
    	bgt $t1, $t5 , mover_t1  # si t1 > t5, entonces ejecuta el proceso para ser almacenado en t5.
    	j comparar_t2				 # si t1 < t5, entonces se compara con t2.
    
mover_t1:
    	move $t5, $t1    #  en el caso que t1 se mayor que t5. Se alamacena su valor en t5 replazando en anterior.
    
comparar_t2:
    	bgt $t2,$t5, mover_t2
    	j comparar_t3
    
mover_t2:
    	move $t5, $t2
    
comparar_t3:
    	bgt $t3,$t5, mover_t3
    	j comparar_t4
    
mover_t3:
    	move $t5, $t3

comparar_t4:
    	bgt $t4,$t5 , mover_t4
    	j imprimir
    
mover_t4:
    	move $t5, $t4
    
    	#Sección final con la cual se termina  Imprimiendo un mensaje y el valor.	
imprimir:
    	li $v0, 4
    	la $a0, res
    	syscall

    	# valor final t5
    	li $v0, 1
    	move $a0, $t5
    	syscall

    	# Salir
    	li $v0, 10
    	syscall

