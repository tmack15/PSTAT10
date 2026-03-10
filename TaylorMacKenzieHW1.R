# 1
x <- c(5,7,3,10,1)  # creating a vector with 5, 7, 3, 10, and 1
x
x[3]  # extracting the 3rd element of x
x[-2]  # extracting all elements of x except the 2nd
x[c(2,3,5)]  # extracting the 2nd, 3rd, and 5th element of x
x[4] <- 17  # adding 17 as the 4th element of x
x
x[c(1,3)] <- 4  # replacing the 1st and 3rd elements of x with 4
x

#2
x <- c(1, 2, 3, 7, 6, 8, 3,12, 0, 17)  # vector with the specified elements
x
length(x)  # code to find the length of x
sort(x, decreasing = TRUE)  # sort x in descending order
mean(x)  # finding the mean of x

#3
print("PSTAT 10 HW 1 Question 5", quote = FALSE)  # printing the specified text with no quotes

#4
seq(2, 3, by = .25)  # creating a sequence from 2 to 3 by increments of .25

#5
x <- rep(c(1,2,3,4), each = 3, length = 10)  # creating a vector 1-4 with 3 of each except for 4
x

#6
? readline()
fun <- function()  {
  ANSWER <- readline(prompt = "What is your name? ")
  ## function asks user to type their name
  if (substr(ANSWER, 1, 1) == "n")  # if their name is invalid, the function then replies with this
    cat("This is impossible. You lie to me!\n")
  else
    cat("User's name is: ", ANSWER)  # 
}
if(interactive()) fun()





  
  
  

