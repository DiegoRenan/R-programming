############# LIST SUBSETTING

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
x = matrix(1:9, nc = 3)
x[, 1] # first col as a vector
x[1,] # first line as a vector

x[1, , drop = FALSE] # return first col as matrix

## Indexing an array by a matrix
x = array(1:27, dim = c(3, 3, 3))
y = matrix(c(1, 2, 3, 2, 2, 2, 3, 2, 1), byrow = TRUE, ncol = 3)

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





