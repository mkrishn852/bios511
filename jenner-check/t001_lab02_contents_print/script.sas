/* Adapted from lab02_730391571.sas (BIOS 511 Lab 2) */
* Run the proc contents to see the attributes of the dataset and the descriptors;
proc contents data=sashelp_orsales_mock;
run;
* Contains variable names Product_Category, Product_Group, Product_Line, Profit, Quantity, Quarter, Total_Retail_Price, Year;

* Run a proc print to see 10 observations in the dataset;
proc print data=sashelp_orsales_mock (obs=10);
run;

* Create my own dataset in SAS with my personal informatio;
data personal_info;
	first_name = "Maya";	* add my first name to dataset;
	last_name = "Krishnamoorthy";	* add my last name to dataset;
	age = 20;	* add my age to dataset;
run;

* Run a proc contents to see the attributes of the data and the descriptors;
proc contents data=personal_info;
run;
* Observation names match!;
