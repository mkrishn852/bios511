/* jenner-check autoexec for t004_lab12_datastep_sort */
options obs=100; /* cap input rows for the captured run */

/* Jenner's sashelp library doesn't ship SASHELP.US_DATA, so this small mock
   stands in for it -- same columns the original lab12 script derives from
   (statename, division, density_2010, density_2000). */
data sashelp_us_data_mock;
	length statename $20 division $20;
	input statename $ division $ density_2010 density_2000;
	datalines;
California Pacific 239.1 217.0
Texas West South Central 98.1 79.6
New York Middle Atlantic 411.2 401.9
Florida South Atlantic 350.6 296.4
Ohio East North Central 282.3 277.3
Vermont New England 67.9 65.8
Wyoming Mountain 5.8 5.1
Montana Mountain 6.8 6.2
;
run;
