options obs=100; /* cap input rows for the captured run */
libname orion "."; /* sample tables for this bundle are created below */

data orion.country;
  input Country $ ContinentID CountryName :$20.;
  datalines;
US 91 UnitedStates
CA 91 Canada
DE 93 Germany
ZA 94 SouthAfrica
CN 95 China
AU 96 Australia
;
run;
