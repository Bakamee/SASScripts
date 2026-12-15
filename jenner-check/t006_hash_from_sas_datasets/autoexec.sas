options obs=100; /* cap input rows for the captured run */
libname orion "."; /* sample tables for this bundle are created below */

data orion.continent;
  length ContinentName $30;
  input ContinentID ContinentName :$30.;
  datalines;
91 North_America
93 Europe
94 Africa
95 Asia
96 Australia_Pacific
;
run;
data orion.country;
  input Country $ ContinentID;
  datalines;
US 91
DE 93
ZA 94
CN 95
AU 96
;
run;
