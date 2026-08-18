/* jenner-check autoexec for t003_lab07_report */
options obs=100; /* cap input rows for the captured run */

/* Jenner's sashelp library doesn't ship SASHELP.SHOES, so this small mock
   stands in for it -- same columns the original lab07 script summarizes with
   PROC REPORT (Region, Product, Sales, Inventory). */
data sashelp_shoes_mock;
	length Region $20 Product $20;
	input Region $ Product $ Sales Inventory;
	datalines;
Africa Boot 5000 1200
Africa Sandal 3200 900
Asia Boot 8100 2000
Asia Slipper 4300 1100
Canada Boot 6200 1600
Canada Sandal 2900 800
Europe Boot 3600 950
Europe Slipper 2100 500
;
run;
