########################### MATRIX ################################
# One atomic vector type
x <- matrix(1:9, nrow = 3)
x[, 1] # first col as a vector
x[1,] # first line as a vector

cbind(1:3, 1:3)
rbind(1:3, 1:3)

# adding rows to an existing matrix
m <- matrix(1:6, byrow = TRUE, nrow = 2)
rbind(m, 7:9)

# adding by col
cbind(m, c(10, 11))

## Indexing an array by a matrix
x = array(1:27, dim = c(3, 3, 3))
y = matrix(c(1, 2, 3, 2, 2, 2, 3, 2, 1), byrow = TRUE, ncol = 3)

# Naming a matrix
rownames(m) <- c("row1", "row2", "row3")
colnames(m) <- c("col1", "col2", "col3")
m <- matrix(1:6, byrow = TRUE, nrow = 2, 
            dimnames = list(c("row1", "row2"), c("col1", "col2", "col3")))

# Subset

m[2, c(2, 3)]
m[c(1, 2), c(2, 3)]
m["row1", "col1"]
m[3, "col2", "col3"]
m[c(FALSE, FALSE, TRUE), c(FALSE, TRUE, FALSE)]


# Matrix Arithmetic

#- Element-wise computation
the_fellowship <- c(316, 556)
two_towers <- c(343, 584)
return_king <- c(378, 742)

lotr_matrix <- rbind(the_fellowship, two_towers, return_king)
colnames(lotr_matrix) <- c("US", "non-US")
rownames(lotr_matrix) <- c("Fellowship", "Two Towers", "Return king")

lotr_matrix / 1.12 # divide each element per 1.12

# Recycling

lotr_matrix - c(50, 80, 100)

##################################### LIST ###########

# Are vectors-like but the elements are allowed to have different R objects
song <- list("Rsome times", 190, 5)
names(song) <- c("title", "duration", "track")
# or
song <- list(title = "Rsome", duration = 190, track = 5)

y = list(a = 1, 17, b = 4:5, c = "a")
names(a) # -> "a" "" "b" "c"

# Subtset

song[1] # => name and element
song[[1]] # => element
song[["duration"]]
song[c("duration", "similar")]
song$duration

# extending list
friends <- c("Kurt", "Florence", "Patti", "Dave")
song$sent <- friends
song$similar$reason <- "too long"

# LIST SUBSETTING

myl = list(a1 = 10, b = 20, c = 30)
myl[c(2, 4)] # > returns a list with 2 and 3 index

myl$a1 # > return the element of a1
myl$a # > $ does not validates the second part of element

myl[1] # > return the a1 list
myl[[1]] # > returns the a1 element

# Subsetting with negative indices
x = 1:10
x(c(-2, -8)) # the element -2, -8 will not be returned

# Subetting with characters
x = 1:5
names(x) = letters[1:5]
x[c("a", "d")] # > return by elements attribute name

names(x)[3] = "a" # change element 3 name to a
x[c("a", "a")] = # only return the first index matched
names(x) %in% "a" # returns a list of TRUE or FALSE elements that matches a

# Subsetting with logical indices
(letters[1:10])[c(TRUE, FALSE, NA)]
(1:5)[rep(NA, 6)]

# Matrix subscripts

x[1, , drop = FALSE] # return first col as matrix
x[1:3] = 10 # subset assignments

# negative assignments
x = 1:10
x[-(2:4)] = 10

########## Function replacemnt
x = 1:4
x = `[<-`(x, 2, value = 10)

names(x) = letters[1:4] # copying
names(x)
x = "names<-"(x, LETTERS[1:4]) # replacement





