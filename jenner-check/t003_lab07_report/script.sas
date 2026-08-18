/* Adapted from lab07_730391571.sas (BIOS 511 Lab 7) */
* create a proc report for the montreal team subset of the baseball dataset;
proc report data=sashelp.baseball (obs=25);
	title1 "Detailed Report on Team Montreal Subset of Baseball Dataset";
	where Team = "Montreal";
	column name position ("Statistics" nAtBat nHits);
run;

* create a proc report on the shoes dataset, and create two new column headers that request statistics of sales and inventory;
proc report data=sashelp_shoes_mock;
	title1 "Summary Report on Shoes Dataset";
	column region product sales inventory;
	define region / group 'Region';
	define product / group 'Product';
	define sales / 'Max Sales' analysis max;
	define inventory / 'Avg Inventory' analysis mean;
run;

* create a report for the number of cars by type and suppress printing of column labels;
proc report data=sashelp.cars missing;
	title1 "Proc Report for Number of Cars by Type";
	define origin / group '';
	define type / across '';
	define n / '';
	column origin type, n;
run;
