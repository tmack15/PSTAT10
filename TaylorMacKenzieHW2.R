# Homework 2

# 1
HairEyeColor1 <- HairEyeColor  # renaming matrix
rm(HairEyeColor)  # removing the given matrix
View(HairEyeColor)  # viewing the dataset "HairEyeColor"
is.array(HairEyeColor)  # checking if HairEyeColor is an array
totalrespondents <- sum(HairEyeColor)  # total respondents
print(totalrespondents)
male_responses <- sum(HairEyeColor[, , "Male"])  # total male respondents
print(male_responses)
blue_eyes <- sum(HairEyeColor[, "Blue",])  # total respondents with blue eyes
blue_eyes
female_red <- sum(HairEyeColor["Red", , "Female"])  # total female respondents with red hair
female_red

# 2
View(mtcars)
plot(mtcars$drat, mtcars$mpg, xlab = "Rear Axle Ratio", 
     ylab = "Miles/(US) gallon")  # plotting Miles/(US) gallon versus Rear axle ratio
barplot(mtcars$gear, xlab = "Number of Forward Gears",
        ylab = "Count")  # barplot of the number of forward gears
summary(mtcars)  # numeric summary of the mtcars dataset
mpg_box <- boxplot(mtcars$mpg, col = "red", main = "Boxplot of Miles per Gallon")
options(scipen=999)  # boxplot of miles per gallon only 
mpgcolor <- "red"
gearcolor <- "green"
mpg_gear_box <- boxplot(mtcars$mpg ~ mtcars$gear, col = c(mpgcolor, gearcolor),
        main = "Comparison of MPG and the Number of Gears",
        xlab = "Number of Gears", ylab = "Miles per Gallon")
# side-by-side boxplots comparing miles per gallon to the number of gears

# 3
numbers <- c(77,44,33)
names <- c("Hamilton", "Bottas", "Verstappen")
z <- list(numbers, names)  # creating a list of the vectors above
z
z[[3]] <- "Perez"  # adding Perez to the list
z[[4]] <- 11  # adding 11 to the list
z
HBV <- substr(z[[2]], 1, 1)
HBV  # extracting "H", "B", and "V" from the list

# 4
mat <- matrix(16:31, nrow = 4, ncol = 4, byrow = TRUE)
colnames(mat) <- c("C1", "C2", "C3", "C4")
rownames(mat) <- c("R1", "R2", "R3", "R4")
mat  # 4x4 matrix containing elements 16 through 31
element <- mat[2,3]
element  # returning the 3rd element in the 2nd row

# 5
x <- 1:20
x_array <- array(x, dim = c(3,4,2), 
                 dimnames = list(c("R1", "R2", "R3"),
                                 c("C1","C2","C3","C4"),
                                 c("M1","M2")))  # an array of two 3x4 matrices from a vector containing 1:20
x_array
col_sums <- apply(x_array, c(2,3), sum)
col_sums  # sum of the columns 
meanx_array <- apply(x_array, c(1,2,3), mean)
meanx_array  # mean of the array elements
