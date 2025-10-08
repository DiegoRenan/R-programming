################## FUNCTIONAL PROGRAMMING

# Map applies a function to the corresponding elements of an arbitrary
# number of input vectors.

Map(paste, 1:4, letters[1:4], sep = "_")

# Filter is also similar to the apply family of functions, with the distinction
# that it filters out values that fail the predicate
set.seed(123) # to result same range values as book
x = rnorm(1000) # datas generate
x = ifelse(abs(x) > 2.2, NA, x) # set to NA if greater than 2.2

y = x[!is.na(x)] # Filter if is not NA
y2 = Filter(Negate(is.na), x) # Filter if not NA

all(y == y2) # comparer both variables


########################### WRITING FUNCTIONS
sq1 = function(x) return(x * x) # Function with explict return
sq2 = function(x) x * x # Function with implicit return
sq1(1:4)
sq2(3)

# function with serveral expressions
sq3 = function(x, y) {
  c = x + y
  c * x
}

sq3(1:4, 4:1)
sq3(2, 3)

###################### FLOW CONTROL

# for
for( i in  1:3) print(i)
for(i in 1:5) if (i > 3) break
for(i in 1:3){
  print(i)
}

# while
i = 0
while (i < 3){
  print(i)
  i = i + 1
}

# repeat
repeat{
  i = i + 1
  if(i > 5) break
  print(i)
}


# Conditions
# ifelse
x = matrix(1:10, nc = 2)
ifelse(x < 2, x, c(10, 11, 12))

doit <- function(x){
  x <- sample(x, replace = TRUE)
  if(length(unique(x)) > 30) mean(x)
  else stop("too few unique points")
}
#switch
centre = function(x, type) {
  switch(type, mean = mean(x), median = median(x), trimmed = mean(x, trim = 0.1))
}

x = rcauchy(10)
centre(x, "mean")
centre(x, "median")
centre(x, "trimmed")

# Exception handling
options(show.error.messages = FALSE)
try(log("a"))
print(.Last.value)
options(show.error.messages = TRUE)

## alternatively,
print(try(log("a"), TRUE))

#### TryCatch

foo <- function(x) {
  if(x < 3)
    list() + x
  else {
    if (x < 10)
      warning("ouch")
    else 33
  }
}

tryCatch(foo(2), error = function(e) "an error", warning = function(e) "a warning")
tryCatch(foo(5), error = function(e) "an error", warning = function(e) "a warning")
tryCatch(foo(29), error = function(e) "an error", warning = function(e) "a warning")

# finally
# tryCatch has an additional argument named finally, which is an expres-
# sion to be evaluated before returning and exiting

tryCatch(1, finally = print("Hello"))
tryCatch(stop(e), finally = print("Hello"))

# handling of signals
tryCatch(1, interrupt=function(e) print("howdy"))

########## LEXICAL SCOPE

# closure

foo = function(){
  y = 10
  function(x) x + y
}

bar = foo()
bar(3)

# Likelihoods

# nao entendi

# Function optimization
# NE


###################### GRAPHICS


