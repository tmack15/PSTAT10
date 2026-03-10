# Homework 6 Code 
# 1.) Write a function that calculates (x, x^2, x^3, etc.)
# for integer values of x

my_func <- function(x){ # definining the function 
  for (integer in x){   # for every item in input
    b <- integer^(integer)  # actual code that 'does something'
    print(b)
  }
}
# b.) test the function with different values
my_func(1:10)
my_func(1:5)
my_func(3:12)
z <- c(4, 3, 2, 1)
my_func(z)

# 2.) Write a function, my_function, to test if two given arguments, a and b, are both numeric.
# If they are both numeric, calculate a + b. 
# If they are not both numeric, print “the arguments were not both numeric”
my_function <- function(a, b){
  if(is.numeric(a) && is.numeric(b) == TRUE){
    a + b
  }else print("the arguments were both not numeric")
}
# b.) testing the function
num1 <- c(1.5,2.3,3)
num2 <- c(2.5,3.7,8)
my_function(num1, num2)
not1 <- c("Hello", "Goodbye")
not2 <- c("Good morning", "Good afternoon")
my_function(not1, not2)

# 3.) Using the faithful data set and ifelse
View(faithful)
class(faithful)
str(faithful)
# Using the ifelse function, write code that returns “short” if 
# the eruption duration is less than 3 minutes and
# “long” if it is 3 minutes or longer.
ifelse(faithful$eruptions < 3, "short", "long")

# 4.) Create a vector with the values (16, 7, 4, 8, 3, 21). 
# Write a for() loop that prints the first four elements
vec <- c(16,7,4,8,3,21)
for(i in 1:4){
  print(vec[i])
}

# 5.) 
x <- c("PSTAT")
i <- 1
# Write a repeat() loop that breaks off the incrementation of i 
# after 6 loops and prints the vector x at every increment.
repeat{
  print(x)
  if(i == 6){
    break
  }
  i <- i + 1
}

# 6.) Write a while() loop that prints the square of 
# the odd numbers from 13 through 17
i <- 13
while(i <= 17){
  if(i%%2 == 1){
    sq <- i^2
    print(sq)
  }
  i = i + 1
}

# 7.) Construct a matrix with three rows and two columns, filled by column,
# with elements 1 through 6.
# Write nested for loops to return the elements 1 and 5 only
Umatrix <- matrix(1:6, 3, 2, byrow = FALSE)
Umatrix

for(col in 1:2){
  for(row in 1:3){
    if(Umatrix[row,col] %in% c(1,5)){
      print(Umatrix[row,col])
    }
  }
}

# 8.) 
# Modify the code shown in lecture to determine 
# how many odd numbers there are in x.
x <- c(2,5,3,9,8,11,6)
count <- 0
for(i in x){
  if(i %% 2 == 1)
    count <- count + 1
}
print(count)
# combining the code to find both even and odd numbers
count1 <- 0
count2 <- 0
for(i in x){
  if(i %% 2 == 0)
    count1 <- count1 + 1
  if(i %% 2 == 1)
    count2 <- count2 + 1
}
print(count1)  # printing the amount of even numbers 
print(count2)  # printing the amount of odd numbers
