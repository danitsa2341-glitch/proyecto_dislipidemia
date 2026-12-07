
# ============================================================
# PROYECTO: ANALISIS DE DATOS SOBRE DISLIPIDEMIA
# MODELOS: REGRESION LINEAL SIMPLE Y MULTIPLE
# PROGRAMA: RSTUDIO
# ============================================================


# 1. INSTALAR Y CARGAR PAQUETES -------------------------------

if (!requireNamespace("ggplot2", quietly = TRUE)) {
  install.packages("ggplot2")
}

library(ggplot2)


# 2. IMPORTAR BASE DE DATOS DESDE LA CARPETA DATOS

datos <- read.csv(
  "datos/sop_dislipidemia.csv",
  header = TRUE,
  sep = ",",
  check.names = FALSE,
  fileEncoding = "UTF-8"
)

# Comprobar que la base se importo correctamente

cat("BASE DE DATOS IMPORTADA CORRECTAMENTE\n")

print(dim(datos))
print(head(datos))
str(datos)


# 3. PREPARAR LAS VARIABLES -----------------------------------

# Renombrar algunas columnas para facilitar el trabajo

names(datos)[names(datos) == "InsulinaUI"] <- "insulina"

names(datos)[names(datos) == "Circunferenciaabdominalcm"] <-
  "circunferencia"

names(datos)[names(datos) == "PresiónarterialsistólicammHg"] <-
  "PAS"

# Verificar que existan las variables necesarias

variables <- c(
  "insulina",
  "imc",
  "circunferencia",
  "edad_a",
  "PAS"
)

if (!all(variables %in% names(datos))) {
  stop("ERROR: No se encontraron todas las variables necesarias.")
}

# Convertir las variables a formato numerico

datos[variables] <- lapply(datos[variables], function(x) {
  as.numeric(as.character(x))
})

# Revisar datos faltantes

cat("\nDATOS FALTANTES:\n")
print(colSums(is.na(datos[variables])))

# Crear una base exclusiva para los modelos

datos_modelo <- datos[
  complete.cases(datos[variables]),
  variables
]

cat("\nREGISTROS UTILIZADOS EN LOS MODELOS:\n")
print(nrow(datos_modelo))


# 4. CREAR CARPETA PARA GUARDAR LOS RESULTADOS ----------------

dir.create("Resultados_Dislipidemia", showWarnings = FALSE)

carpeta <- "Resultados_Dislipidemia"


# ============================================================
# MODELO 1: REGRESION LINEAL SIMPLE
# RELACION ENTRE IMC E INSULINA
# ============================================================


# 5. AJUSTAR EL MODELO ----------------------------------------

modelo_simple <- lm(insulina ~ imc, data = datos_modelo)

# Mostrar resultados estadisticos

cat("\n====================================\n")
cat("REGRESION LINEAL SIMPLE\n")
cat("====================================\n")

print(summary(modelo_simple))


# 6. EXTRAER RESULTADOS ---------------------------------------

resumen_simple <- summary(modelo_simple)

r2_simple <- resumen_simple$r.squared

p_simple <- resumen_simple$coefficients[
  "imc", "Pr(>|t|)"
]

intercepto <- coef(modelo_simple)[1]

pendiente <- coef(modelo_simple)[2]

ecuacion <- paste0(
  "Insulina = ",
  round(intercepto, 2),
  " + ",
  round(pendiente, 2),
  " x IMC"
)

etiqueta_simple <- paste0(
  ecuacion,
  "\nR² = ", round(r2_simple, 3),
  "\np = ", format.pval(p_simple, digits = 3)
)


# 7. CREAR GRAFICO DE REGRESION SIMPLE ------------------------

grafico_simple <- ggplot(
  datos_modelo,
  aes(x = imc, y = insulina)
) +
  
  geom_point(
    color = "steelblue",
    size = 2.5,
    alpha = 0.75
  ) +
  
  geom_smooth(
    method = "lm",
    formula = y ~ x,
    color = "red",
    fill = "lightblue",
    se = TRUE
  ) +
  
  annotate(
    "text",
    x = Inf,
    y = Inf,
    label = etiqueta_simple,
    hjust = 1.1,
    vjust = 1.5,
    size = 4
  ) +
  
  labs(
    title = "Regresion lineal simple",
    subtitle = "Relacion entre IMC y niveles de insulina",
    x = "Indice de masa corporal (IMC)",
    y = "Insulina (UI)",
    caption = "Fuente: Base de datos sop_dislipidemia.csv"
  ) +
  
  theme_minimal(base_size = 13)

# Mostrar el grafico

print(grafico_simple)

# Guardar el grafico

ggsave(
  filename = file.path(carpeta, "Grafico_1_Regresion_Simple.png"),
  plot = grafico_simple,
  width = 9,
  height = 6,
  dpi = 300
)


# ============================================================
# MODELO 2: REGRESION LINEAL MULTIPLE
# ============================================================


# 8. AJUSTAR EL MODELO ----------------------------------------

modelo_multiple <- lm(
  insulina ~ imc + circunferencia + edad_a + PAS,
  data = datos_modelo
)

# Mostrar resultados

cat("\n====================================\n")
cat("REGRESION LINEAL MULTIPLE\n")
cat("====================================\n")

print(summary(modelo_multiple))


# 9. EXTRAER RESULTADOS ---------------------------------------

resumen_multiple <- summary(modelo_multiple)

cat("\nR CUADRADO:\n")
print(resumen_multiple$r.squared)

cat("\nR CUADRADO AJUSTADO:\n")
print(resumen_multiple$adj.r.squared)

cat("\nPRUEBA F DEL MODELO:\n")
print(resumen_multiple$fstatistic)


# 10. CALCULAR VALORES PREDICHOS ------------------------------

datos_modelo$predicho <- predict(modelo_multiple)

datos_modelo$residuo <- residuals(modelo_multiple)


# 11. GRAFICO DE VALORES OBSERVADOS Y PREDICHOS ---------------

grafico_multiple <- ggplot(
  datos_modelo,
  aes(x = predicho, y = insulina)
) +
  
  geom_point(
    color = "darkgreen",
    size = 2.5,
    alpha = 0.75
  ) +
  
  geom_abline(
    intercept = 0,
    slope = 1,
    color = "red",
    linetype = "dashed",
    linewidth = 1
  ) +
  
  labs(
    title = "Regresion lineal multiple",
    subtitle = "Valores observados frente a valores predichos",
    x = "Valores predichos de insulina",
    y = "Valores observados de insulina",
    caption = "La linea roja representa la concordancia ideal"
  ) +
  
  theme_minimal(base_size = 13)

# Mostrar el grafico

print(grafico_multiple)

# Guardar el grafico

ggsave(
  filename = file.path(carpeta, "Grafico_2_Regresion_Multiple.png"),
  plot = grafico_multiple,
  width = 9,
  height = 6,
  dpi = 300
)


# 12. EVALUAR MULTICOLINEALIDAD MEDIANTE VIF ------------------

predictores <- c(
  "imc",
  "circunferencia",
  "edad_a",
  "PAS"
)

vif_resultados <- sapply(predictores, function(variable) {
  
  otros <- setdiff(predictores, variable)
  
  modelo_auxiliar <- lm(
    reformulate(otros, response = variable),
    data = datos_modelo
  )
  
  1 / (1 - summary(modelo_auxiliar)$r.squared)
  
})

cat("\n====================================\n")
cat("FACTORES DE INFLACION DE VARIANZA (VIF)\n")
cat("====================================\n")

print(vif_resultados)


# 13. GRAFICOS DE DIAGNOSTICO ---------------------------------

# Estos graficos permiten revisar los supuestos del modelo.

png(
  filename = file.path(carpeta, "Diagnostico_Modelo_Multiple.png"),
  width = 1200,
  height = 1000,
  res = 150
)

par(mfrow = c(2, 2))

plot(modelo_multiple)

dev.off()

# Restaurar distribucion normal de graficos

par(mfrow = c(1, 1))


# 14. GUARDAR RESULTADOS ESTADISTICOS -------------------------

capture.output(
  summary(modelo_simple),
  summary(modelo_multiple),
  vif_resultados,
  file = file.path(carpeta, "Resultados_Estadisticos.txt")
)


# 15. MENSAJE FINAL -------------------------------------------

cat("\n====================================\n")
cat("ANALISIS FINALIZADO CORRECTAMENTE\n")
cat("====================================\n")

cat("\nLos graficos y resultados se guardaron en:\n")
cat(normalizePath(carpeta), "\n")

cat("\nArchivos generados:\n")
print(list.files(carpeta))
