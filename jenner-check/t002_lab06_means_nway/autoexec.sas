/* jenner-check autoexec for t002_lab06_means_nway */
options obs=100; /* cap input rows for the captured run */

/* Jenner's sashelp library doesn't ship SASHELP.ORSALES, so this small mock
   stands in for it -- same columns the original lab06 script summarizes with
   PROC MEANS (Product_Line, Product_Category, Quantity, Profit,
   Total_Retail_Price, Year). */
data sashelp_orsales_mock;
	length Product_Category $20 Product_Line $20;
	input Product_Category $ Product_Line $ Profit Quantity Total_Retail_Price Year;
	datalines;
Golf Putters 120.50 3 450.00 2001
Golf Drivers 340.00 2 700.00 2001
Golf Putters 95.00 1 300.00 2001
Running-Jogging Sneakers 45.25 10 89.99 2001
Running-Jogging Sneakers 61.00 6 120.00 2001
Running-Jogging Shorts 12.10 15 24.99 2001
Golf Drivers 410.00 3 810.00 2000
Running-Jogging Sneakers 30.00 4 60.00 2000
;
run;
