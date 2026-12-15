options obs=100; /* cap input rows for the captured run */
libname orion "."; /* sample tables for this bundle are created below */

data orion.shoesales;
  length ProductID $12 ProductName $30;
  input ProductID $ ProductName :$30. TotalRetailPrice;
  datalines;
210100100001 Running_Shoe 90.5
210200100002 Trail_Shoe 120
220100200003 Court_Shoe 70.25
230200100004 Hiking_Boot 150
240100200005 Sandal 35
240100200006 Slipper 20
240100200007 Clog 45
250100200008 Loafer 110
250100200009 Oxford 140
250100200010 Pump 130
250100200011 Wedge 95
;
run;
data orion.orderfact;
  input CustomerID OrderType Quantity;
  datalines;
89 1 1
89 1 3
2550 3 6
14 1 2
14 1 2
19 3 5
;
run;
