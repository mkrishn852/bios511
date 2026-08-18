/* jenner-check autoexec for t001_lab02_contents_print */
options obs=100; /* cap input rows for the captured run */

/* Jenner's sashelp library doesn't ship SASHELP.ORSALES, so this small mock
   stands in for it -- same columns the original lab02 script prints via
   PROC CONTENTS (Product_Category, Product_Group, Product_Line, Profit,
   Quantity, Quarter, Total_Retail_Price, Year). */
data sashelp_orsales_mock;
	length Product_Category $20 Product_Group $20 Product_Line $20;
	input Product_Category $ Product_Group $ Product_Line $ Profit Quantity Quarter Total_Retail_Price Year;
	datalines;
Golf Clubs Putters 120.50 3 1 450.00 2001
Golf Clubs Drivers 340.00 2 2 700.00 2001
Running-Jogging Shoes Sneakers 45.25 10 3 89.99 2001
Running-Jogging Apparel Shorts 12.10 15 4 24.99 2001
Outdoors Tents 2-Person 210.75 4 1 320.00 2002
Outdoors Backpacks Daypack 60.00 8 2 95.00 2002
;
run;
