/* Adapted from lab19_730391571.sas (BIOS 511 Lab 19) */
* sum the nruns and nrbi variables within each combination of
league and division using a retain statement;
proc sort data=sashelp.baseball out=baseball;
	by league division;
run;

data sum_baseball;
	set baseball;
	by league division;
	retain total_nruns total_nrbi;
	if first.division then do;
		total_nruns = 0;
		total_nrbi = 0;
	end;
	total_nruns = total_nruns + nRuns;
	total_nrbi = total_nrbi + nRBI;
	if last.division;
	keep league division total_nruns total_nrbi;
	label total_nruns="Total Runs";
	label total_nrbi="Total RBIs";
run;

* print sum_baseball data and run a proc means to find sum of nruns and nrbis based on league and division;
proc print data=sum_baseball label;
	title1 "Print Data from #1: Baseball";
run;

proc means data=sum_baseball sum;
	title1 "Proc Means on Baseball Data: Sum nRuns and nRBIs with League and Division";
	var total_nruns total_nrbi;
	class league division;
run;
