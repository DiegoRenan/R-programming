values <- c(30, 75, 80, 88, 95, 100, 100, 100, 150)

################ Median
# - middle or central value
# - If the vector has an even number of elements, R will return the average of the two middle values

median(values) # => 95

############## Midrange
# - is the midpoint between the minimum and maximum values

(min(values) + max(x))/2


############# Average
# - Sum of Xi, i 1 to n divided by n
mean(values, na.rm = TRUE)


############# Mode
fn_mode <- function(v) {
  unique_vals <- unique(values)
  match_vals <- match(values, unique_vals)
  tabulate_vals <- tabulate(match_vals)
  which_max <-which.max(tabulate_vals)
  unique_vals[which_max]
}

fn_mode(values)

################## range
# - the difference between the maximum and minimum values, but R’s built-in range() 
# - function actually gives you the minimum and maximum themselves.

range(values) # => min 30 e max 150
diff(range(x)) # => 18.6
