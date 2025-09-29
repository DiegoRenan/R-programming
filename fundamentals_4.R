# Graphics package

# - ggplot2
# - ggvis
# - lattice

############## PLOT FUNCTION

# plot()
# - one or two columns from dataframes
# - from vectors, linear models, kernel densities ...

# categorical plot
countries <- c("Brasil", "Argentina", "México", "Estados Unidos", "Canadá", 
            "Nigéria", "Egito", "África do Sul", "China", "Índia", "Japão", 
            "Indonésia", "Arábia Saudita", "Rússia", "Alemanha", "França", 
            "Itália", "Espanha", "Austrália", "Nova Zelândia")

continents <- factor(c(
  "América do Sul", "América do Sul", "América do Norte", "América do Norte", 
  "América do Norte",
  "África", "África", "África",
  "Ásia", "Ásia", "Ásia", "Ásia", "Ásia",
  "Europa/Ásia", "Europa", "Europa", "Europa", "Europa",
  "Oceania", "Oceania")
)


areas <- c(
  8515767, 2780400, 1964375, 9833517, 9984670,
  923768, 1001449, 1221037,
  9596961, 3287263, 377975, 1904569, 2149690,
  17098242, 357022, 551695, 301340, 505990,
  7692024, 268021
)

population <- c(
  204000000, 46000000, 129000000, 340000000, 40000000,
  229000000, 114000000, 62000000,
  1410000000, 1430000000, 124000000, 279000000, 37000000,
  143000000, 84000000, 65000000, 58000000, 47000000,
  27000000, 5000000
)

religion <- factor(
  c("Catholicism","Catholicism","Catholicism",
       "Protestantism","Christianity",
       "Christianity","Islam","Christianity",
       "Unaffiliated","Hinduism","Buddhism","Islam","Islam",
       "Christianity","Christianity",
       "Catholicism","Christianity",
       "Catholicism", "Christianity","Christianity"),
  levels = c("Catholicism", "Protestantism", "Islam", "Unaffiliated","Hinduism","Buddhism", "Christianity")
)

area <- c(
  8515767,2780400,1964375,9833517,9984670,
  923768,1001449,1221037,
  9596961,3287263,377975,1904569,2149690,
  17098242,357022,551695,301340,505990,
  7692024,268021
)

df <- data.frame(Country = countries, Continent = continents, 
                 Population = population, Religion = religion,
                 Area = area, stringsAsFactors = FALSE)


str(df)

# catogorical plot
plot(df$Continent)

# numerical plot
plot(df$Population)

# numerical x numerical
plot(df$Area, df$Population)
plot(log(df$Area), log(df$Population)) # to make more clear

# categorical x categorial
plot(df$Continent, df$Religion)

###### Histogram

# - visual representation of distribution
# - bin all values
# - Plot frequency of bins


# getting the first impression on a population in all africa's countries
africa_obs <- df$Continent == "África"
africa <- df[africa_obs, ]
hist(africa$Population, breaks = 10)

