alpha <- 0.55
beta <- 3

# Probabiliad de que falle durante las 2 horas posteriores al despliegue P(X <= 2)

p_acumulada <- pweibull(2, shape = alpha, scale = beta)
cat("P(X<= 2): ", round(p_acumulada, 4), "\n")

# Probabilidad de que falle entre la hora 3 y la 6

p_fallo <- pweibull(6, shape = alpha, scale = beta) - pweibull(3, shape = alpha, scale = beta)
cat ("P(3 <= X <= 6): ", round(p_fallo, 4), "\n")

# Probabilidad de que resista 3 horas más si ha resistido 4

p_7horas <- pweibull(7, shape = alpha, scale = beta, lower.tail = FALSE) / pweibull(4, shape = alpha, scale = beta, lower.tail = FALSE)
cat ("P(X >= 7) / P(X >= 4): ", round(p_7horas, 4), "\n")

# Calcular el tiempo de neceseario para que se produzca el 75% de los fallos

cuantil_75 <- qweibull(0.75, shape = alpha, scale = beta)
cat ("el percentil 75 es ", cuantil_75, "\n")
