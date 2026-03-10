# HW 9
# 1.) 
tmackdb <- dbConnect(RSQLite::SQLite(), "tmack-db.sqlite")
dbGetQuery(tmackdb, 'SELECT * FROM CUSTOMER')
dbGetQuery(tmackdb, 'SELECT * FROM SALES_ORDER_LINE')
dbGetQuery(tmackdb, 'SELECT * FROM SALES_ORDER')
dbGetQuery(tmackdb, 'SELECT * FROM PRODUCT')
dbGetQuery(tmackdb, 'SELECT PRODUCT.NAME, PRODUCT.COLOR FROM PRODUCT
LEFT JOIN SALES_ORDER_LINE ON PRODUCT.PROD_NO = SALES_ORDER_LINE.PROD_NO
LEFT JOIN SALES_ORDER ON SALES_ORDER_LINE.ORDER_NO = SALES_ORDER.ORDER_NO
LEFT JOIN CUSTOMER ON SALES_ORDER.CUST_NO = CUSTOMER.CUST_NO
WHERE CUSTOMER.CUST_NO IN ("C3")')
# Finding out what the customer ordered by using left join to pinpoint similarities within each table 

# 2.) 
InsectSprays
dbWriteTable(tmackdb, 'InsectSprays', InsectSprays)
dbListTables(tmackdb)
# a.) 
dbGetQuery(tmackdb, 'SELECT DISTINCT spray FROM InsectSprays')  # Types of Sprays
# b.) 
dbGetQuery(tmackdb, 'SELECT COUNT(DISTINCT spray) FROM InsectSprays')  # Number of Sprays
# c.)
dbGetQuery(tmackdb, 'SELECT sum(count), spray AS SumSprays
           FROM InsectSprays GROUP BY spray HAVING sum(count) > 30')
# Sum of the individual sprays that are greater than 30 