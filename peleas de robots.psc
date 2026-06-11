Algoritmo sin_titulo
	// BLOQUE 1: Declarar variables
    Definir modeloR1, modeloR2 Como Cadena
    Definir categoriaR1, categoriaR2 Como Cadena
    Definir energiaR1, energiaR2 Como Real
    Definir fuerzaR1, fuerzaR2 Como Real
    Definir velocidadR1, velocidadR2 Como Real
    Definir iniciativaR1, iniciativaR2 Como Real
    Definir danoR1, danoR2 Como Real
	
    // BLOQUE 2: Datos Robot 1
    modeloR1 <- "IronClad X"
    categoriaR1 <- "Pesado"
    energiaR1 <- 120
    fuerzaR1 <- 85
    velocidadR1 <- 4.2
	
    // BLOQUE 3: Datos Robot 2
    modeloR2 <- "SwiftBot Z"
    categoriaR2 <- "Ligero"
    energiaR2 <- 90
    fuerzaR2 <- 60
    velocidadR2 <- 7.8
	
    // BLOQUE 4: Mostrar fichas
    Escribir "ROBOT 1: ", modeloR1
    Escribir "Categoria: ", categoriaR1
    Escribir "Energia: ", energiaR1
    Escribir "Fuerza: ", fuerzaR1
    Escribir "Velocidad: ", velocidadR1
	
    Escribir ""
	
    Escribir "ROBOT 2: ", modeloR2
    Escribir "Categoria: ", categoriaR2
    Escribir "Energia: ", energiaR2
    Escribir "Fuerza: ", fuerzaR2
    Escribir "Velocidad: ", velocidadR2
	
    // BLOQUE 5: Calcular iniciativa
    iniciativaR1 <- (fuerzaR1 * velocidadR1) / 10
    iniciativaR2 <- (fuerzaR2 * velocidadR2) / 10
	
    Escribir ""
    Escribir "Iniciativa R1: ", iniciativaR1
    Escribir "Iniciativa R2: ", iniciativaR2
	
    // BLOQUE 6: Determinar quien ataca primero
    Si iniciativaR1 > iniciativaR2 Entonces
        Escribir modeloR1, " ataca primero"
    Sino
        Escribir modeloR2, " ataca primero"
    FinSi
	
    // BLOQUE 7: Calcular daño
    danoR1 <- fuerzaR1 * 0.75
    danoR2 <- fuerzaR2 * 0.75
	
    // Bono de esquiva para robot ligero
    Si categoriaR2 = "Ligero" Entonces
        danoR1 <- danoR1 * 0.8
    FinSi
	
    Escribir ""
    Escribir "Daño de R1: ", danoR1
    Escribir "Daño de R2: ", danoR2
	
    // BLOQUE 8: Aplicar daño y actualizar energía
    energiaR1 <- energiaR1 - danoR2
    energiaR2 <- energiaR2 - danoR1
	
    Escribir ""
    Escribir "Energia restante R1: ", energiaR1
    Escribir "Energia restante R2: ", energiaR2
	
    // BLOQUE 9: Determinar resultado
    Si energiaR1 > energiaR2 Entonces
        Escribir modeloR1, " GANA"
    Sino
        Si energiaR2 > energiaR1 Entonces
            Escribir modeloR2, " GANA"
        Sino
            Escribir "COMBATE SIN GANADOR (EMPATE)"
        FinSi
    FinSi
	
FinProceso

