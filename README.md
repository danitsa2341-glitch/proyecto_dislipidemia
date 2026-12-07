# UNIVERSIDAD PRIVADA SAN JUAN BAUTISTA

**Escuela Profesional de Tecnología Médica**

**LRPD 03**

**Curso:** Sistematización y Métodos Estadísticos

**Docente:** Elmer Leonidas Landeo Alfaro

**Estudiante:** Danitsa Presa Melgar

**Herramienta de análisis:** RStudio

**Lenguaje de programación:** R

## 1. Descripción del proyecto

Este proyecto desarrolla un análisis estadístico utilizando el lenguaje de programación R y el entorno RStudio, con el propósito de estudiar la relación entre los niveles de insulina y diferentes variables antropométricas y clínicas.

Se aplican dos modelos estadísticos: regresión lineal simple y regresión lineal múltiple. Mediante estos procedimientos se busca identificar asociaciones entre las variables estudiadas, evaluar la capacidad explicativa de los modelos y examinar sus principales supuestos estadísticos.

El análisis utiliza una base de datos denominada `sop_dislipidemia.csv`, obtenida del repositorio público de GitHub de KJPaez1.

## 2. Objetivos

### Objetivo general

Analizar la relación entre los niveles de insulina y determinadas variables antropométricas y clínicas mediante modelos de regresión lineal simple y múltiple en R.

### Objetivos específicos

- Evaluar la relación entre el índice de masa corporal (IMC) y los niveles de insulina.
- Construir un modelo de regresión lineal múltiple incorporando IMC, circunferencia abdominal, edad y presión arterial sistólica.
- Interpretar los coeficientes de regresión y la significancia estadística.
- Evaluar la capacidad explicativa de los modelos mediante R² y R² ajustado.
- Examinar posibles problemas de multicolinealidad y el cumplimiento de los supuestos del modelo.

## 3. Fuente de datos

La base de datos utilizada fue obtenida del siguiente repositorio:

**Autor del repositorio:** KJPaez1\
**Repositorio:** Basic_Stat_Methods\
**Directorio:** data_for_students\
**Archivo:** sop_dislipidemia.csv

Enlace: <https://github.com/KJPaez1/Basic_Stat_Methods/tree/main/data_for_students>

**Nota sobre la procedencia:** La información disponible permite identificar el repositorio de descarga, pero no confirma el autor original de los datos, la población estudiada, el procedimiento de recolección ni el período al que corresponden las observaciones. Estos aspectos permanecen sin documentar.

## 4. Variables de estudio

La variable dependiente utilizada en ambos modelos es la insulina.

| Variable                         | Función en el análisis |
|----------------------------------|------------------------|
| Insulina                         | Variable dependiente   |
| IMC                              | Variable independiente |
| Circunferencia abdominal         | Variable independiente |
| Edad                             | Variable independiente |
| Presión arterial sistólica (PAS) | Variable independiente |

Las unidades y definiciones operacionales deben verificarse con el diccionario de datos original.

## 5. Metodología estadística

Se desarrolló un análisis cuantitativo utilizando modelos de regresión lineal.

### Preparación de los datos

Se realizaron los siguientes procedimientos:

1.  Importación del archivo CSV.
2.  Renombramiento de algunas columnas para facilitar su manipulación.
3.  Conversión de las variables seleccionadas a formato numérico.
4.  Identificación de valores faltantes.
5.  Eliminación de registros incompletos en las cinco variables utilizadas.

Después de la preparación se obtuvieron 266 observaciones completas para ambos modelos.

### Modelo de regresión lineal simple

Se estableció la relación entre el índice de masa corporal (IMC) y los niveles de insulina.

Modelo:

Insulina = β₀ + β₁(IMC) + ε

Ecuación estimada:

Insulina = -16.727 + 1.182(IMC)

### Modelo de regresión lineal múltiple

Se incorporaron cuatro variables independientes para estudiar su asociación conjunta con los niveles de insulina.

Modelo:

Insulina = β₀ + β₁(IMC) + β₂(Circunferencia) + β₃(Edad) + β₄(PAS) + ε

Ecuación estimada:

Insulina = -8.630 + 1.084(IMC) + 0.056(Circunferencia) - 0.229(Edad) - 0.033(PAS)

### Evaluación de los modelos

Se utilizaron los siguientes indicadores:

- Coeficientes de regresión.
- Error estándar.
- Estadístico t.
- Valores p.
- Coeficiente de determinación (R²).
- Coeficiente de determinación ajustado.
- Estadístico F.
- Factores de inflación de varianza (VIF).
- Gráficos de diagnóstico de residuos.

## 6. Resultados estadísticos

### Regresión lineal simple

| Indicador               |  Resultado |
|-------------------------|-----------:|
| Número de observaciones |        266 |
| R²                      |     0.3579 |
| R² ajustado             |     0.3555 |
| Error estándar residual |      3.251 |
| Estadístico F           |      147.2 |
| Valor p del modelo      | \< 2.2e-16 |

El coeficiente del IMC fue 1.18228, con un valor p inferior a 0.001.

Los resultados muestran una asociación lineal positiva estadísticamente significativa entre el IMC y los niveles de insulina.

El modelo explica aproximadamente el 35.79 % de la variabilidad observada en la variable dependiente.

### Regresión lineal múltiple

| Indicador               |  Resultado |
|-------------------------|-----------:|
| Número de observaciones |        266 |
| R²                      |     0.4273 |
| R² ajustado             |     0.4186 |
| Error estándar residual |      3.088 |
| Estadístico F           |      48.69 |
| Valor p del modelo      | \< 2.2e-16 |

**Significancia de los predictores:**

| Variable                 | Coeficiente |   Valor p |
|--------------------------|------------:|----------:|
| IMC                      |     1.08357 |  \< 0.001 |
| Circunferencia abdominal |     0.05623 |  0.000943 |
| Edad                     |    -0.22852 | 0.0000595 |
| PAS                      |    -0.03348 |  0.652957 |

Los resultados indican que el IMC, la circunferencia abdominal y la edad presentan asociaciones estadísticamente significativas con los niveles de insulina, manteniendo constantes las demás variables del modelo.

La presión arterial sistólica no presentó una asociación estadísticamente significativa al nivel de significancia del 5 %.

El modelo múltiple explica el 42.73 % de la variabilidad de la insulina.

## 7. Evaluación de la multicolinealidad

Se calcularon los factores de inflación de varianza (VIF) para evaluar la posible correlación entre las variables independientes.

| Variable                 |    VIF |
|--------------------------|-------:|
| IMC                      | 1.7251 |
| Circunferencia abdominal | 1.5339 |
| Edad                     | 1.1231 |
| PAS                      | 1.1475 |

Los resultados presentan valores inferiores a 2, por lo que no se observa evidencia importante de multicolinealidad entre los predictores.

## 8. Diagnóstico del modelo

Se generaron cuatro gráficos para examinar los supuestos de la regresión múltiple:

- Residuals vs Fitted: permite examinar la linealidad y posibles patrones en los residuos.
- Normal Q-Q: permite evaluar la aproximación de los residuos a una distribución normal.
- Scale-Location: permite examinar la homogeneidad de la varianza.
- Residuals vs Leverage: permite identificar observaciones potencialmente influyentes.

La inspección visual muestra posibles desviaciones en los gráficos de residuos y una observación con leverage elevado. Por ello, los supuestos estadísticos requieren una evaluación complementaria antes de considerar el modelo plenamente validado.

## 9. Resultados gráficos

### Regresión lineal simple

Se presenta la relación entre el índice de masa corporal (IMC) y los niveles de insulina. La línea roja representa la tendencia estimada mediante el modelo de regresión lineal simple.

[Ver gráfico en tamaño original](Resultados_Dislipidemia/Grafico_1_Regresion_Simple.png)

### Regresión lineal múltiple

Se presenta la comparación entre los valores observados y los valores predichos de insulina. La línea roja discontinua representa la concordancia ideal entre ambos valores.

[Ver gráfico en tamaño original](Resultados_Dislipidemia/Grafico_2_Regresion_Multiple.png)

### Diagnóstico del modelo múltiple

Se presentan cuatro gráficos de diagnóstico que permiten evaluar la linealidad, normalidad de los residuos, homocedasticidad y posibles observaciones influyentes.

[Ver gráficos de diagnóstico en tamaño original](Resultados_Dislipidemia/Diagnostico_Modelo_Multiple.png)

## 10. Requisitos para reproducir el análisis

Para ejecutar el proyecto se requiere:

- R

- RStudio.

- Paquete `ggplot2`.

- Archivo `sop_dislipidemia.csv`.

- Archivo `Analisis_Dislipidemia.R`.

El paquete ggplot2 se instala automáticamente desde el script si no se encuentra disponible.

## 11. Instrucciones de ejecución en RStudio

1.  Descargar o clonar el repositorio del proyecto.
2.  Abrir RStudio.
3.  Abrir el archivo `Analisis_Dislipidemia.R`.
4.  Ejecutar el código desde el inicio.
5.  Cuando aparezca la ventana de selección de archivos, localizar y seleccionar `sop_dislipidemia.csv`.
6.  Esperar a que finalice la importación y el procesamiento de los datos.
7.  Revisar los resultados estadísticos en la consola.
8.  Consultar la carpeta `Resultados_Dislipidemia`, donde se almacenan los gráficos y el archivo de resultados.

## 12. Estructura del proyecto

``` text
proyecto-dislipidemia/
│
├── README.md
├── Analisis_Dislipidemia.R
│
├── datos/
│   └── sop_dislipidemia.csv
│
└── Resultados_Dislipidemia/
    ├── Grafico_1_Regresion_Simple.png
    ├── Grafico_2_Regresion_Multiple.png
    ├── Diagnostico_Modelo_Multiple.png
    └── Resultados_Estadisticos.txt
```

La carpeta de resultados se genera automáticamente al ejecutar el código.

La inclusión de la base de datos en el repositorio público dependerá de la verificación de sus condiciones de uso y de que no contenga información personal o confidencial.

## 13. Análisis

El análisis estadístico realizado permitió estudiar la relación entre los niveles de insulina y diferentes variables antropométricas y clínicas mediante modelos de regresión lineal simple y múltiple, utilizando una muestra de 266 participantes.

En la regresión lineal simple se identificó una asociación positiva y estadísticamente significativa entre el índice de masa corporal y los niveles de insulina (β = 1.18; p \< 0.001), con una capacidad explicativa del 35.79 %. Esto indica que, a medida que aumenta el IMC, también tienden a incrementarse los niveles de insulina.

Posteriormente, mediante la regresión lineal múltiple, se incorporaron la circunferencia abdominal, la edad y la presión arterial sistólica. El modelo presentó un R² de 0.4273, explicando el 42.73 % de la variabilidad de la insulina. El IMC y la edad mostraron asociaciones estadísticamente significativas, mientras que la presión arterial sistólica no presentó una asociación significativa. La circunferencia abdominal mostró resultados significativos en el modelo convencional, pero no al aplicar errores estándar robustos, por lo que su contribución debe interpretarse con precaución.

Las representaciones gráficas permitieron visualizar la tendencia positiva entre el IMC y la insulina, así como comparar los valores observados y predichos por el modelo múltiple. Asimismo, los gráficos de diagnóstico evidenciaron posibles desviaciones de los supuestos de normalidad y homocedasticidad, además de una observación influyente que requiere verificación.

En conjunto, los resultados sugieren que el IMC constituye el indicador con la asociación más consistente con los niveles de insulina dentro de la muestra estudiada. Sin embargo, la capacidad explicativa moderada de los modelos y las limitaciones identificadas demuestran que existen otros factores que pueden intervenir en la regulación de la insulina. Por tanto, los hallazgos representan asociaciones estadísticas y no permiten establecer relaciones causales ni realizar diagnósticos individuales.

## 14. Limitaciones

- No se dispone de documentación suficiente sobre el origen original de la base de datos.
- No se ha confirmado la población ni el procedimiento de recolección de los datos.
- Los resultados representan asociaciones estadísticas y no permiten establecer relaciones causales.
- Los gráficos de diagnóstico muestran posibles desviaciones de algunos supuestos de la regresión.
- La interpretación clínica está limitada por la ausencia de información completa sobre las unidades y definiciones de las variables.

## 15. Conclusiones

Los resultados muestran una asociación positiva entre el índice de masa corporal y los niveles de insulina en el modelo de regresión simple.

En el modelo múltiple, el IMC y la circunferencia abdominal presentan asociaciones positivas, mientras que la edad presenta una asociación negativa estadísticamente significativa. La presión arterial sistólica no muestra significancia estadística.

El modelo múltiple presenta una mayor capacidad explicativa que el modelo simple según los valores de R² y R² ajustado. Sin embargo, se requiere complementar la evaluación de sus supuestos antes de considerar sus resultados plenamente validados.

## 16. Herramientas utilizadas

- Lenguaje de programación: R.
- Entorno de desarrollo: RStudio.
- Visualización de datos: ggplot2.
- Modelamiento estadístico: función `lm()` de R.
