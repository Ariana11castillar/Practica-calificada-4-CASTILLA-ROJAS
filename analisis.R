
# 1. Carpeta de salida
if (!dir.exists("resultados")) dir.create("resultados")

# 2. Importacion (ruta relativa)
ruta <- file.path("datos", "practica.csv")
if (!file.exists(ruta)) stop("No se encuentra ", ruta, ". Abra el proyecto en su raiz.")
datos <- read.csv(ruta, stringsAsFactors = FALSE)

# 3. Verificaciones
stopifnot(identical(names(datos), c("id", "horas", "puntaje")))
stopifnot(!anyDuplicated(datos$id), !anyNA(datos$id))
stopifnot(is.numeric(datos$horas), is.numeric(datos$puntaje))
stopifnot(all(datos$horas >= 0, na.rm = TRUE))
stopifnot(all(datos$puntaje >= 0 & datos$puntaje <= 20, na.rm = TRUE))

# 4. Pares completos
completos <- complete.cases(datos$horas, datos$puntaje)
analizados <- datos[completos, ]
excluidos <- datos$id[!completos]
n <- nrow(analizados)
cat("Registros recibidos:", nrow(datos), "\n")
cat("Registros analizados:", n, "\n")
cat("Registros excluidos:", paste(excluidos, collapse = ", "), "(dato faltante)\n")

# 5. Descriptivos (media y DE muestral)
resumen <- data.frame(
  variable = c("horas", "puntaje"),
  n = n,
  media = c(mean(analizados$horas), mean(analizados$puntaje)),
  desviacion_estandar = c(sd(analizados$horas), sd(analizados$puntaje))
)
write.csv(resumen, file.path("resultados", "resumen.csv"), row.names = FALSE)
print(resumen)

# 6. Grafico de dispersion
png(file.path("resultados", "dispersion.png"), width = 800, height = 600, res = 120)
plot(analizados$horas, analizados$puntaje, pch = 19,
     xlab = "Horas semanales de practica con R",
     ylab = "Puntaje en la evaluacion (sobre 20)",
     main = "Horas de practica vs. puntaje (n = 10)")
abline(lm(puntaje ~ horas, data = analizados), lty = 2)
dev.off()

# 7. Correlacion de Pearson (bilateral, alfa = 0.05)
prueba <- cor.test(analizados$horas, analizados$puntaje,
                   method = "pearson", alternative = "two.sided", conf.level = 0.95)
sink(file.path("resultados", "correlacion.txt"))
cat("n =", n, "\n")
cat("r =", round(unname(prueba$estimate), 4), "\n")
cat("valor p =", format(prueba$p.value, digits = 4), "\n")
cat("IC 95% = [", round(prueba$conf.int[1], 4), ",", round(prueba$conf.int[2], 4), "]\n\n")
print(prueba)
sink()
print(prueba)

# 8. Sesion
writeLines(capture.output(sessionInfo()), file.path("resultados", "sesion.txt"))
cat("Listo: archivos generados en resultados/\n")