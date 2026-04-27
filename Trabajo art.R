title: "Nocturnality constrains morphological and functional diversity in the eyes of reef fishes."
author: "Jose Ulises Arevalo Rodriguez"
format: 
DOI: 10.1186/1471-2148-11-338


# Activar libreria
install.packages("ggfortify")
library(ggplot2)
library(ggfortify)
library(factoextra)



# Cargar datos
data <- read.csv("1471-2148-11-338-S1.XLSX - dap_eyes bw.csv")

# Seleccionar columnas numéricas 
data_subset <- X1471_2148_11_338_S1[, c("family", "bm", "ed", "al", "ld", "pdmax", "pdmin")]

# Eliminar CUALQUIER fila que tenga un NA en esas columnas
data_final <- na.omit(data_subset)

# Filtro 2
pca_result <- prcomp(data_final[, 2:7], center = TRUE, scale. = TRUE)

# Graficar 

autoplot(pca_result, data = data_final, colour = 'family',
         loadings = TRUE, loadings.label = TRUE) +
  theme_minimal()
