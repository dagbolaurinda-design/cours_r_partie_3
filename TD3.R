# Question 1
## Importation de la base
library(readr)

## Question 2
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

## Question3

## implémenter une fonction
filtre_anomalie <- function(df) {
  df_filtre <- df[!(df$`Probabilité de présence d'anomalies` %in% c("Forte", "Faible")), ]
  return(df_filtre)
}

## application de cette fonction sur les datas frame creer ci dessus
df_b_880_clean <- filtre_anomalie(df_b_880)
df_b_670_clean <- filtre_anomalie(df_b_670)

df_d_1005_clean <- filtre_anomalie(df_d_1005)
df_d_1406_clean <- filtre_anomalie(df_d_1406)

## Vérification
nrow(df_b_880) - nrow(df_b_880_clean)
#46 lignes sont flitrées