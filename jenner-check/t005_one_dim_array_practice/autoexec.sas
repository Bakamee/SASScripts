options obs=100; /* cap input rows for the captured run */
libname orion "."; /* sample tables for this bundle are created below */

data orion.retail;
  input OrderID OrderDate :date9.;
  format OrderDate date9.;
  datalines;
1 05JAN2011
2 17FEB2011
3 21MAR2011
4 02DEC2011
;
run;
data orion.retailinformation;
  length Statistic $20;
  input Statistic $ Month1-Month12;
  datalines;
MedianRetailPrice 50 55 60 65 70 75 80 85 90 95 100 105
;
run;
data orion.shoestats;
  input Statistic $ Product21 Product22 Product23 Product24;
  datalines;
AvgPrice 70.5 80.25 90 100.75
MedianPrice 65 75 85 95
;
run;
data orion.orderfact;
  input CustomerID OrderType OrderDate :date9. DeliveryDate :date9. Quantity;
  format OrderDate DeliveryDate date9.;
  datalines;
89 1 05JAN2011 08JAN2011 2
89 1 17FEB2011 20FEB2011 3
2550 2 21MAR2011 25MAR2011 1
2550 3 02DEC2011 05DEC2011 4
14 1 03MAR2010 06MAR2010 1
;
run;
