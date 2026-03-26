# Question 1
## Importation de la base
library(readr)

df_velo <- X244400404_comptages_velo_nantes_metropole
View(df_velo)
## explorer la base 
head(df_velo)
str(df_velo)
names(df_velo)

# creaction de 2 dataframe pour les boucles
df_b_880 <- df_velo[df_velo$`Numéro de boucle` == 880, ]  #  - Madeleine vers Nord
df_b_670 <- df_velo[df_velo$`Numéro de boucle` == 670, ]  #  - Pont de Pirmil vers Sud

# creaction de 2 dataframes pour les dates
df_d_1005 <- df_velo[df_velo$Jour == "2025-05-10", ]
df_d_1406 <- df_velo[df_velo$Jour == "2025-06-14", ]

