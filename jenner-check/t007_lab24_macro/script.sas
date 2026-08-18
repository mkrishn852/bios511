/* Adapted from lab24_730391571.sas (BIOS 511 Lab 24) */
* macro debugging options;
options mprint;
options mlogic;
options symbolgen;

* create macro with parameters, run proc means and proc print;
%macro program2(lib=, ds=, class=, var=, stats=);
	title1 "Dataset: &ds.";
	ods noproctitle;
	proc means data=&lib..&ds &stats;
		class &class;
		var &var;
		output out=&ds._stats;
	run;
	title1 "Dataset: &ds._stats";
	proc print data=&ds._stats;
		where _type_=1 & _stat_="MIN";
	run;
%mend program2;

* execute the macro against a sashelp-style dataset;
%program2(lib=work, ds=sashelp_pricedata_mock, class=region product, var=price discount, stats=mean min max);

* create macro using if-then-do block gated by a macro variable;
%macro program4(ds=);
	title1 "Dataset: &ds.";
	%if &obs.^=0 %then %do;
		proc print data=&ds. (obs=5);
		run;
	%end;
%mend program4;

* execute macro twice, showing the conditional gate behavior;
%let obs=0;
%program4(ds=sashelp.baseball);

%let obs=1;
%program4(ds=sashelp_snacks_mock);
