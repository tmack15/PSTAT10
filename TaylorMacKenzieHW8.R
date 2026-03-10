# Homework 8 
# 1.) Using the course database, suggest a suitable domain for each 
# attribute of PRODUCT.
tmackdb <- dbConnect(RSQLite::SQLite(), "tmack-db.sqlite")
dbGetQuery(tmackdb, 'SELECT * FROM PRODUCT')
# PROD_NO DOMAIN: <p1,p2,p3,p4,p5,p6,...>
# NAME DOMAIN: <PANTS,SHIRTS,SOCKS,...>
# COLOR DOMAIN: <BLUE,GREEN,KHAKI,WHITE,...>

# 2.) Find the age of the oldest employee at 'Tiny Clothes'
dbGetQuery(tmackdb, 'SELECT * FROM EMPLOYEE')
dbGetQuery(tmackdb, 'SELECT EMP_NO, NAME, MAX(AGE) FROM EMPLOYEE')

# 3.) Are there any employees under the age of 50 whose name contains
# the letter 'R'?
dbGetQuery(tmackdb, 'SELECT * FROM EMPLOYEE WHERE (AGE < 50) AND NAME
            LIKE "%R%"')
# No, there are no employees under the age of 50 whose name contains 
# the letter 'R'

# 4.) Retrieve the employment number of the sales department manager
dbGetQuery(tmackdb, 'SELECT * FROM DEPARTMENT')
dbGetQuery(tmackdb, 'SELECT * FROM EMPLOYEE')
dbGetQuery(tmackdb, 'SELECT EMP_NO FROM EMPLOYEE JOIN DEPARTMENT
           WHERE (EMPLOYEE.EMP_NO = DEPARTMENT.MANAGER)
           AND (DEPARTMENT.NAME = "Sales")')

# 5.) How many departments are there at 'Tiny Clothes'?
dbGetQuery(tmackdb, 'SELECT * FROM DEPARTMENT')
dbGetQuery(tmackdb, 'SELECT COUNT(NAME) FROM DEPARTMENT')
# or
dbGetQuery(tmackdb, 'SELECT COUNT(DEPT_NO) FROM DEPARTMENT')

# 6.) What is Carol's customer number?
dbGetQuery(tmackdb, 'SELECT * FROM CUSTOMER')
dbGetQuery(tmackdb, 'SELECT CUST_NO FROM CUSTOMER WHERE NAME = "CAROL"')

# 7.) Who works in Department D2?
dbGetQuery(tmackdb, 'SELECT * FROM EMPLOYEE')
dbGetQuery(tmackdb, 'SELECT EMP_NO, NAME FROM EMPLOYEE WHERE 
           DEPT_NO = "D2"')

# 8.) Use a LEFT JOIN to join EMPLOYEE and DEPARTMENT (in that order)
# on DEPT_NO
dbGetQuery(tmackdb, 'SELECT * FROM EMPLOYEE')
dbGetQuery(tmackdb, 'SELECT * FROM DEPARTMENT')
dbGetQuery(tmackdb, 'SELECT * FROM EMPLOYEE LEFT JOIN DEPARTMENT
           WHERE EMPLOYEE.DEPT_NO = DEPARTMENT.DEPT_NO')

# 9.) Create a new relation named RETIRED and insert the details
# of all employees who are over 50 years of age
RETIRED <- dbGetQuery(tmackdb, 'SELECT * FROM EMPLOYEE WHERE AGE > 50')
dbWriteTable(tmackdb, 'RETIRED', RETIRED, overwrite = TRUE)
dbListTables(tmackdb)
dbGetQuery(tmackdb, 'SELECT * FROM RETIRED')
dbSendStatement(tmackdb, 'INSERT INTO RETIRED VALUES 
                ("E3", "5432", "BROWN","65","D2")')
dbSendStatement(tmackdb, 'INSERT INTO RETIRED VALUES 
                ("E5", "7654", "GREEN","52","D3")')
dbReadTable(tmackdb, 'RETIRED')
# These last few lines are written to show the 'INSERT' tool for the problem 








