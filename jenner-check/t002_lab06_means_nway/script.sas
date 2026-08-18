/* Adapted from lab06_730391571.sas (BIOS 511 Lab 6) */
* run proc means on sashelp orsales dataset by creating a new nways dataset;
proc means data=sashelp_orsales_mock noprint nway;
	where year=2001;
	class Product_Line Product_Category;
	var Quantity Profit Total_Retail_Price;
	output out=orsales_nway sum=/autoname;
run;

* run proc print on new NWAY dataset looking at only golf and running-jogging categories;
proc print data=orsales_nway NOOBS;
	title1 "Proc Print on NWAY OrSales Dataset";
	where Product_Category in ("Golf" "Running-Jogging");
	format Profit_Sum dollar12.2;
	var Product_Line Product_Category Profit_Sum;
run;

* re-run proc means from above but create own variable names instead of autonames in nway;
proc means data=sashelp_orsales_mock noprint nway;
	where year=2001;
	class Product_Line Product_Category;
	var Profit Total_Retail_Price;
	output out=orsales_modified sum(profit)=Profit_Sum sum(total_retail_price)=Retail_Price_Sum mean(profit)=Profit_Mean mean(total_retail_price)=Retail_Price_Mean;
run;

proc print data=orsales_modified (obs=10) noobs;
	title1 "Custom-Named Summary Statistics";
	var Product_Line Product_Category Profit_Sum Retail_Price_Sum Profit_Mean Retail_Price_Mean;
run;
