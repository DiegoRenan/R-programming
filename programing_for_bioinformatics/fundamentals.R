i################### ASSIGMENTS: #########################

# add
x = 10
y <- 10

# remove
rm(x)
show(x)


################## Primitive types

#Logical
  #Values: TRUE, FALSE, and NA.


## Numeric
  #Double (Numeric)
    #By default numerics are double.
    #Real (floating-point) numbers. This is the default numeric type in R.
    #Example: c(1.2, 3.5, 7.0)
  #Integer
    #Whole numbers. You can explicitly create them with L (e.g., 1L).
    #Example: c(1L, 2L, 3L)
  #Complex
    #Numbers with real and imaginary parts.
    #Example: c(2+3i, 1-4i)

#Character
  #Text strings.
  #Example: c("apple", "banana", "cherry")

#Raw
  #Raw bytes (rarely used directly, useful for binary data).
  #Example: as.raw(c(0, 255, 16))


################### verify type
# NA is the missing value for all atomic types

is.na(NA)
is.vector(1:5)
is.numeric("4.5")
typeof(NA)
typeof(as.integer(NA))

rm(y)
y = 10
typeof(y) # is a double
typeof(is.na) # builtin
typeof(mean) # clouse
mode(NA) # logical
storage.mode(letters) # character

is.integer(y)
is.character(y)
is.double(y)
is.numeric(y)

storage.mode(1:3)
storage.mode(1.3:4.2)

# Find more about objects
class(y)
str(y)
object.size(y)

#################### Coercion
  # convert types

as.character(NA)
as.integer("4.5")
as.character(4.5)
as.numeric(TRUE)


################### Attributes

x = 1:10 
# attach an attribute to x
attr(x, "foo") = 11


####################### OOP

# A generic function
mean
# See all defined methods fo mean function
methods("mean")

############################ Special values

length(NULL) # The value NULL is the null object
c(1, NULL) # Concatentating with other object
list("a", NULL) # is the default value for the elements of a list

# representation of values infinity and no a number

y = 1/0
y
-y
y - y

############################# VECTORS

# Is a ordered collections of objects data structure where all elements are 
# of the same type
# R has six basic vector types: logical, integer, real, complex, string 
# (or character) and raw
# basic data structure
# A logical value is either TRUE, FALSE or NA
# All single variable in R is a Vector 

x <- c(1, 2, 3, 4)

# Labling a vector
remain <- c(11, 23, 11, 14)
suits <- c("spades", "hearts", "diamonds", "clubs")
names(remain) <- suits

# or 
remain <- c(spades = 11, hearts = 23, diamonds = 11, clubs = 14)
# or
remain <- c("spades" = 11, "hearts" = 23, "diamonds" = 11, "clubs" = 14)

# show the structure of the object
str(remain)

# A dim attribute can be added to an atomic vector to create a matrix or an 
# array
dim(x) = c(2, 2)
typeof(x)
y = letters[1:10]
dim(y) = c(2, 5)
typeof(y)


c(1, 3:5) # create a simple vector of double
c(1, "c") # creates a character vector
numeric(2) # creates a vector of numeric with lenght 2
character(2) # creates a vector of character with lenght 2
b = seq(1, 10, by = 2) # creates a vector with sequence values
sample(1:100, 5) # a vector with random values

# operations with vectors

earnings <- c(50, 100, 30)
earnings * 2 # => 100, 200, 60
expenses <- c(30, 40, 80)
earnings - expenses # => c(20, 60, -50)
sum(earnings) # => 180
earnings > expenses # => TRUE, TRUE, FALSE

# Subsetting
remain <- c(spades = 11, hearts = 23, diamonds = 11, clubs = 14)
remain[1] # => result is a vector from first index
remain["spades"]
remain[c(1, 4)]
remain[c("hearts", "clubs")]
# all except
remain[-1]
remain[-c(1, 4)]
# by logical
remain[c(TRUE, TRUE, FALSE, FALSE)]
# recicly selection
remain[c(TRUE, FALSE)] # => R will continue like c(TRUE, FALSE, TRUE, FALSE) 

######################## SEQUENCE

1:3
1.3:3.2
6:3
x = 11:20
x[4:5]
seq_len(2.2) # sequence of dimension 2.2
seq_along(numeric(3)) # a sequence of integers of the same length as its argument

#help(":")

############### Type of functions

# In R there are basically three types of functions: builtins, specials and closures. 
# Users can only create closures


############################### Exercise 2.3 #####################
c_logical = c(TRUE, FALSE, TRUE, NA)
c_integer = c(1L, 2L, 3L)
c_double = c(3, 4, 5.2)
c_character = c("apple", "banana", "cherry")

#Creating matrices with dim

dim(c_logical) <- c(2,2) # creates a 2x2 filling values by colum
c_logical

dim(c_integer) <- c(3, 1)
c_integer

dim(c_double) <- c(1, 3, 1)
c_double

dim(c_character) <- c(3, 1)
c_character

 # Creating matrices with matriz()

matrix(c_logical, nrow = 1, ncol = 4)
matrix(c_integer, nrow = 1, ncol = 3)
matrix(c(20, 8, 2, 10, 9, 5), nrow = 2, ncol = 3, byrow = TRUE)

.Machine
noquote(unlist(format(.Machine)))
a = sqrt(2)
a * a == 2

############################## Factors ########################################

# Factors is a categorical variable
# Categorical variable has limited number of different valeus

# Example is person blood type that only can be A AB B or O

# Blood samples type: "B", "AB", "O", "A", "O", "O", "A", "B"

# converting this factors to a R factor
# Factor in R is an interger vector

blood <- c("B", "AB", "O", "A",  "O", "O", "A", "B")
blood_factor <- factor(blood)

# Other way to create vectors

y = sample(letters[1:5], 20, rep = TRUE)
v = as.factor(y)

# rename levels
blood <- c("B", "AB", "O", "A",  "O", "O", "A", "B")
levels(blood) <- c("BT_A", "BT_AB", "BT_B", "BT_O")
# or
factor(blood, 
       levels = c("O", "A", "B", "AB"),
       labels = c("BT_O", "BT_A", "BT_B", "BT_AB"))

# Coarsen levels of factor
y = sample(letters[1:5], 20, rep = T)
v = as.factor(y) # here level is a b c d e

xx = list(I = c("a", "e"), II = c("b", "c", "d"))
levels(v) <- xx # now levels is I and II. All those were "a" and "e" becomes I and the other "b" to "d" becomes II

# Ordered factor
tshirt_factor <- factor(tshirt, ordered = TRUE, levels = c("S", "M", "L"))

z = ordered(y)
class(z)



######################################### DATA FRAMES ########
# - specifically for datasets
# - rows = observations
# - columns = variables
# - contain = elements of different types
# - element in same column has same type

# creating

name <- c("Anne", "Pete", "Frank", "Julia", "Cath")
age <- c(28, 30, 21, 39, 35)
child <- c(FALSE, TRUE, TRUE, FALSE, TRUE)
df <- data.frame(name, age, child) # => name age and child will be variable names

# Name
names(df) <- c("Name", "Age", "Child")
# or
df <- data.frame(Name = name, Age = age, Child = child)


L3 <- LETTERS[1:3]
char <- sample(L3, 10, replace = TRUE)
d <- data.frame(x = 1, y = 1:10, char = char)

# the same with automatic column names:
data.frame(1, 1:10,  sample(L3, 10, replace = TRUE))

# Subset
df <- data.frame(Name = name, Age = age, Child = child, stringsAsFactors = FALSE)
df[3, 2]
df[3, "Age"]
df[3,]
df[, "Age"]
df[c(3, 5), c("Age", "Child")]
df$Age

# Add column
height <- c(163, 177, 163, 162, 157)
df$height <- height
# or
df[["height"]] <- height
# or
cbind(df, height)

# Add row
tom <- data.frame(Name = "Tom", Age = 37, child = FALSE, height = 183)
rbing(df, tom)

# Sorting

sort(people$Age)

# data frame sorting
ranks <- order(people$Age)
df[ranks, ]

# or
df[order(df$Age, decreasing = TRUE), ]


################################## Environments

# create environment
e1 = new.env()
e1$a = 10 # Creates a variable on environment
ls(e1) # show environment

###################################### Session

# capabilities and computer properties
capabilities()

# find out what packages are on the search path
search()

# list de first few or last few rows of a matrix
head(matrix_a)
tail(matrix_a)











