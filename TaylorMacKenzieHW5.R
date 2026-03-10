# HOMEWORK 5 CODE
#5
# set the number of rolls to simulate
num_rolls <- 100

# simulate rolling the die num_rolls times
rolls <- sample(1:6, num_rolls, replace = TRUE)

# count the number of 6's
num_6s <- sum(rolls == 6)

# print the result
cat("Number of 6's scored:", num_6s)

#8 
lambda <- 0.4
prob_3errors <- dpois(3, lambda)
prob_3errors