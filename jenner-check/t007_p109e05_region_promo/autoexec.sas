options obs=100; /* cap input rows for the captured run */
libname orion "."; /* mock Orion data standing in for the course library */
data orion.supplier;
  length supplier_name $ 30 country $ 2;
  input country $ supplier_name & $30.;
  datalines;
US  Greenfield Sports
CA  Maple Outdoor
DE  Berlin Gear
AU  Outback Supply
US  Peak Equipment
;
run;
data orion.customer_dim;
  length customer_name $ 25;
  input customer_id customer_birthdate :date9. customer_age customer_name & $25.;
  format customer_birthdate date9.;
  datalines;
1 05FEB1990 21 Anna Lee
2 17APR1950 61 Hans Meyer
3 23AUG1993 19 Lena Park
4 02NOV1940 71 Omar Said
5 14JAN1985 26 Tom Brandt
;
run;
