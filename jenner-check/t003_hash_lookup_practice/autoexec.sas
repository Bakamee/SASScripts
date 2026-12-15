options obs=100; /* cap input rows for the captured run */
libname orion "."; /* sample tables for this bundle are created below */

data orion.orders;
  input OrderID OrderType CustomerID;
  datalines;
1230000001 1 10
1230000002 2 11
1230000003 3 12
1230000004 1 13
1230000005 2 14
1230000006 3 15
;
run;
