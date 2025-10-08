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


################# Customizing Plot

temperature <- seq(from = 0, to = 360, by = 20)


# constantes de Antoine para Hg
A <- 7.43155
B <- 2508.27
C <- -16.02

fn_pressure <- function (temperature) return(10^(A - B / (C + temperature)))

# cálculo da pressão em mmHg
# pressure <- fn_pressure(temperature)

# just for example
pressure <- temperature^2

mercury <- data.frame(temperature, pressure)

par(col = "blue") # set params to all plots through here
plot(mercury$temperature, mercury$pressure)

plot(mercury$temperature, mercury$pressure,
     xlab = "Temperature",
     ylab = "Pressure",
     main = "T vs P for Mercury",
     type = "o", # plot type "o" or "l",
     col = "orange",
     col.main = "darkgray", # main title color
     cex.axis = 0.6, # font size of x axis mark
     lty = 5, # line types
     pch = 4 # plot simble
     )

############## plots layout
set.seed(123)
sales <- sort(runif(20, min = 100, max = 500))
ads <- sort(runif(20, min = 5.2, max = 30.3))
comp <- sort(runif(10, min = 10, max = 50))
inv <- sort(runif(20, min = 290, max = 700))
size_dist <- sort(runif(20, min = 1.5, max = 30.5))

shop <- data.frame(sales, ads, comp, inv, size_dist)

# mfrow
par(mfrow = c(2, 2))
plot(shop$ads, shop$sales)
plot(shop$comp, shop$sales)
plot(shop$inv, shop$sales)
plot(shop$size_dist, shop$sales)

# mfcol
par(mfcol = c(2, 2))
plot(shop$ads, shop$sales)
plot(shop$comp, shop$sales)
plot(shop$inv, shop$sales)
plot(shop$size_dist, shop$sales)


par(mfrow = c(1, 1))

# grid layout

grid <- matrix(c(1, 1, 2, 3), nrow = 2, ncol = 2, byrow = TRUE)
layout(grid)
plot(shop$ads, shop$sales)
plot(shop$comp, shop$sales)
plot(shop$inv, shop$sales)
plot(shop$size_dist, shop$sales)

# reset the grid
old_par <- par() # save old par
layout(1)

################## Stack graphical elements
plot(shop$ads, shop$sales,
     pch = 16, col = 2,
     xlab = "advertisement",
     ylab = "net sales")
lm_sales <- lm(shop$sales ~ shop$ads)
abline(coef(lm_sales), lwd = 2)
# more functions
# points
# segments
# lines
# text()

# ordering when not ordered
ranks <- order(shop$ads)
plot(shop$ads, shop$sales,
     pch = 16, col = 2,
     xlab = "advertisement",
     ylab = "net sales")
abline(coef(lm_sales), lwd = 2)
lines(shop$ads[ranks], shop$sales[ranks])
