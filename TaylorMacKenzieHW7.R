# Homework 7 Code
# a) Find the employee number and age of all employees whose age is less than 50.
tmackdb <- dbConnect(RSQLite::SQLite(), "tmack-db.sqlite")
dbGetQuery(tmackdb, 'SELECT EMP_NO, AGE FROM EMPLOYEE WHERE 
           AGE <=50')
# b) Retrieve all the distinct employee names of employees at 'Tiny Clothes'
dbGetQuery(tmackdb, 'SELECT DISTINCT NAME FROM EMPLOYEE')
# c) Find all the employee names that begin with the letter 'B'.
dbGetQuery(tmackdb, 'SELECT NAME FROM EMPLOYEE WHERE NAME
           LIKE "%B%"')
# d) Retrieve details of employees who are between 
# 31 years of age and 65 years of age
dbGetQuery(tmackdb, 'SELECT * FROM EMPLOYEE')
dbGetQuery(tmackdb, 'SELECT * FROM EMPLOYEE WHERE 
           AGE >=31 AND AGE <= 65')
# e) Have all departments been assigned a manager?
dbGetQuery(tmackdb, 'SELECT * FROM DEPARTMENT')  
  # All Departments have been assigned a manager, E1, E3, E5
# f) On what date did customer C3 place their order?
dbGetQuery(tmackdb, 'SELECT * FROM SALES_ORDER')
dbGetQuery(tmackdb, 'SELECT DATE FROM SALES_ORDER
           WHERE CUST_NO IS "C3"')
# g) Which office does employee E2 occupy?
dbListTables(tmackdb)
dbGetQuery(tmackdb, 'SELECT * FROM EMPLOYEE_PHONE')
dbGetQuery(tmackdb, 'SELECT OFFICE FROM EMPLOYEE_PHONE WHERE 
           EMP_NO IS "E2"') 
