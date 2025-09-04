.data 

    #Procedemos a declar las variables
    bienvenida: .asciiz ". Bienvenido, ¿Cuántos números de la sucesión desea generar? \n"
    alerta: .asciiz "El número ingresado debe ser un número natural o entero positivo\n"
    resultado: .asciiz "Los términos solicitados son: "
    suma_resultado: .asciiz "\nLa suma de los términos generados es: "
    
.text
.globl main
    
main:

solicita_la_entrada:         #Solicitamos el número de términos a trabajar
    li $v0, 4
    la $a0, bienvenida
    syscall
    
    li $v0, 5
    syscall
    move $t0, $v0            #Guardamos el número de términos solicitado en la variable temporaral $t0
    
    blez $t0, muestra_la_alerta       #Nos aseguramos de que el número ingresado sea un número natural, o entero positivo
    j genera_la_sucesion              #Si el valor ingresado cumple la condición procedemos a generar la sucesión
    
muestra_la_alerta:

    li $v0, 4
    la $a0, alerta
    syscall
    j solicita_la_entrada
    
genera_la_sucesion:

     li $v0, 4
     la $a0, resultado
     syscall
     
     li $t1, 0             #El primer término de la suceción, que es cero
     li $t2, 1             #El segundo término de la sucesión, que es 1
     li $t3, 0             #Actua como un contador para controlar el programa de acuerdo al número de terminos de la suceción solicitados
     li $t6, 0             #Para ir registrado el resultado de la suma término a término
     
bucle_sucesion:

     beq $t3, $t0, suma_termino_a_termino
     
     li $v0, 1             #Todo este bloque permite ir mostrando el término actual que se vaya generando
     move $a0, $t1
     syscall
     
     li $v0, 11            #Todo este bloque permite apreciar los términos de la suceción separados por una coma
     li $a0, 44
     syscall
     
     add $t6, $t6, $t1     #Para ir acumulando la suma
     
     add $t4, $t1, $t2     #Todo el bloque es para calcular el término siguiente
     move $t1, $t2
     move $t2, $t4
     
     addi $t3, $t3, 1      #actualliza el contador
     j bucle_sucesion
     
suma_termino_a_termino:

     li $v0, 4
     la $a0, suma_resultado
     syscall
     
     li $v0, 1
     move $a0, $t6
     syscall
     
     li $v0, 10            #Finalizamos
     syscall
     
     
  
     
     
     
