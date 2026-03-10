# Homework 3
# 1. Arrays in Practice: A Clinical Trial 
# a) create an array of 2 matrices, each with 2 rows and 2 columns
matrix1 <- matrix(c(8,98,5,115), nrow = 2, ncol = 2)
matrix2 <- matrix(c(22,76,16,69), nrow = 2, ncol = 2)
array_of_M <- array(c(matrix1,matrix2), dim = c(2,2,2))
array_of_M

# b) Adding dimension names to the array 
dimnames(array_of_M) <- list(Outcome = c("Death", "Survivors"),
                             Treatment = c("TOLB", "Placebo"),
                             Age_Group = c("Age <55", "Age >=55"))
array_of_M

# c
# total number of deaths and total number of survivors
total_deaths <- array_of_M["Death", ,]
sum(total_deaths)
total_survivors <- array_of_M["Survivors", ,]
sum(total_survivors)
# total number given tolbutamide and total number given placebo 
total_TOLB <- array_of_M[, "TOLB",]
sum(total_TOLB)
total_placebo <- array_of_M[, "Placebo",]
sum(total_placebo)
# print row 2, column 2, of matrix 2
rcm <- array_of_M[2,2,2]
rcm

# d
# matrix of the combined data 
combined_data <- matrix(c(30,174,21,184), nrow = 2, ncol = 2)
combined_data

# 2. Data Frames in Practice
VADeaths
# a) is VADeaths a dataframe? if not, coerce it to a data frame
is.data.frame(VADeaths)
VADeaths <- as.data.frame(VADeaths)
is.data.frame(VADeaths)

# b) create a new variable, showing the sum of each row
VADeaths$RowSum <- rowSums(VADeaths)
VADeaths$RowSum

# c) create a suitable chart summarizing the data 
?legend
barplot(as.matrix(VADeaths), beside = TRUE,
        main = "Death Rates in Virginia (1940)",
        xlab = "Age Group", ylab = "Death Rate",
        col = c("red", "blue", "black", "orange"),
        legend.text = rownames(VADeaths),
        args.legend = list(x= "topleft"))

# 3. Working with Data Frames
state.x77
# a) what kind of R object is state.x77?
typeof(state.x77)
# b) Create a data frame df1 using the state.X77 data.
df1 <- as.data.frame(state.x77)
df1
# c) Using df1 determine how many states have an income of less than $4300
less_than_4300 <- sum(df1$Income < 4300)
less_than_4300

# 4. Factors
# a) Create a factor, z, with elements:
# "Agree", "Agree", "Strongly Agree", "Disagree", "Agree"
z <- factor(c("Agree", "Agree", "Strongly Agree", "Disagree", "Agree"))
z
# b) Write code to determine the number of levels in z
num_levels <- length(levels(z))
num_levels
# c) Write code to determine the levels in z
levels(z)

# 5. Create a Data Frame from Raw Data
# a) Create the data frame using the provided raw data
data <- data.frame(Subject = c("English", "Maths", "Chemistry", "Physics"),
                   Percentage = c(80,100,85,95))
data
# b) Rename the columns as Course and Score respectively 
colnames(data) <- c("Course", "Score")
data
# c) Write code to extract the course column
data$Course

# 6. Create a Data Frame from an Existing Data Frame
data(swiss)
swiss
rows <- c(1,2,3,10,11,12,13)
variables <- c("Examination", "Education", "Infant.Mortality")
df_swiss <- swiss[rows,variables]
df_swiss
