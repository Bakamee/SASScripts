options obs=100; /* cap input rows for the captured run */
libname orion "."; /* sample tables for this bundle are created below */

data orion.orderfact;
  input CustomerID OrderType Quantity;
  datalines;
89 1 1
89 2 3
2550 3 6
14 1 2
16 2 4
19 3 5
;
run;
data orion.shoesales;
  length ProductID $12 ProductName $30;
  input ProductID $ ProductName :$30. TotalRetailPrice;
  datalines;
210100100001 Running_Shoe 90.5
210200100002 Trail_Shoe 120
220100200003 Court_Shoe 70.25
230200100004 Hiking_Boot 150
240100200005 Sandal 35
;
run;
data orion.productlist;
  input ProductID :12. ProductName :$30. ProductLevel;
  datalines;
210100100001 Running_Shoe 1
210200100002 Trail_Shoe 1
220100100003 Court_Shoe 1
220300200004 Hiking_Boot 1
230100100005 Sandal 2
;
run;
