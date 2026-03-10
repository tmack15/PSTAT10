# Homework 4 Code

# 1
# a.) The number of sixes scored when two fair six-sided dice are thrown
# Define the random variable X as number of sixes
X <- 0:2

# Define the probability mass function (PMF) for X
pmf <- c(5/36, 10/36, 21/36)

# Calculate the cumulative probabilities
cdf <- cumsum(pmf)

# Create a bar plot for the CDF
barplot(cdf, names.arg = X, xlab = "Number of Sixes", ylab = "CDF",
        main = "CDF of Number of Sixes (Two Fair Six-Sided Dice)")

# b.) The number of heads when three fair coins are tossed.
X <- 0:3

# Define the probability mass function (PMF) for X
pmf <- dbinom(X, size = 3, prob = 0.5)

# Calculate the cumulative probabilities
cdf <- cumsum(pmf)

# Create a bar plot for the CDF
barplot(cdf, names.arg = X, xlab = "Number of Heads", ylab = "CDF",
        main = "CDF of Number of Heads (Three Fair Coins)")

# 2
# Set the number of rolls
num_rolls <- 20

# Simulate the rolls
rolls <- sample(1:8, num_rolls, replace = TRUE)

# Print the results
print(rolls)

# 3
# Load the mtcars dataset
data(mtcars)

# Set the number of samples
num_samples <- 5

# Sample 5 MPG values from the mtcars dataset
mpg_samples <- sample(mtcars$mpg, num_samples)

# Print the results
print(mpg_samples)

# 4
# Set the number of samples
num_samples <- 6

# Randomly sample 6 rows from the mtcars dataframe
sample_rows <- mtcars[sample(nrow(mtcars), num_samples), ]

# Print the sampled rows
print(sample_rows)

# 5
# Define the colors of the balls
colors <- c("red", "red", "red", "blue", "blue", "blue", "green", "green", "green", "green")

# Simulate drawing two balls without replacement
drawn_balls <- sample(colors, 2, replace = FALSE)

# Print the colors of the drawn balls
print(drawn_balls)









