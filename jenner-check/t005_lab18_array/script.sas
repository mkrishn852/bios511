/* Adapted from lab18_730391571.sas (BIOS 511 Lab 18) */
* change characters to uppercase, scale numerics, and subset observations;
data heart;
	set sashelp.heart;
	array chars{*} _CHARACTER_;
	do i=1 to dim(chars);
		chars{i} = upcase(chars{i});
	end;
	array nums{*} _NUMERIC_;
	do i=1 to dim(nums);
		if nums{i}^=. then do;
			nums{i} = 1.1*nums{i};
		end;
	end;
	if sex="FEMALE" and status="DEAD" and weight<180;
	drop i;
run;

* print first 10 observations of heart dataset;
proc print data=heart (obs=10);
	title1 "First 10 Observations of Cause of Death and Age at Death from Temporary Heart Dataset";
	var DeathCause AgeAtDeath;
run;
