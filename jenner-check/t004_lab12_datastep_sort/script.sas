/* Adapted from lab12_730391571.sas (BIOS 511 Lab 12) */
* create temporary version of dataset sashelp.us_data and alter some variables;
data temp_us_data;
	set sashelp_us_data_mock;
	length comb_statediv $40;
	comb_statediv = catx(': ', statename, division);
	percentchange = round((((density_2010 - density_2000)/density_2000)*100),.01);
	output;
run;

* organize temp_us_data by descending percent change;
proc sort data=temp_us_data out=sorted_temp_us_data;
	by descending percentchange;
run;

* print sorted_temp_us_data observations;
proc print data=sorted_temp_us_data (obs=15) noobs;
	title1 "Top 15 Observations Sorted Based on Highest Percent Change in Density between 2000 and 2010";
	var statename division density_2010 density_2000 comb_statediv percentchange;
run;
