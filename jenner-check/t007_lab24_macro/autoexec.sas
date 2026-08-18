/* jenner-check autoexec for t007_lab24_macro */
options obs=100; /* cap input rows for the captured run */

/* Jenner's sashelp library doesn't ship SASHELP.PRICEDATA or SASHELP.SNACKS,
   so these small mocks stand in for them -- same columns the original lab24
   script summarizes/prints (region, product, price, discount / product). */
data sashelp_pricedata_mock;
	length region $20 product $20;
	input region $ product $ price discount;
	datalines;
East Widget 12.50 1.00
East Widget 13.00 0.50
West Widget 11.75 1.25
West Gadget 22.00 2.00
East Gadget 24.50 1.50
West Gadget 21.00 2.50
;
run;

data sashelp_snacks_mock;
	length product $20;
	input product $ price;
	datalines;
Pretzel twists 2.50
Potato chips 3.00
Popcorn 2.25
Tortilla chips 3.25
;
run;
