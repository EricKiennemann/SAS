options obs=100; /* cap input rows for the captured run */
libname orion "."; /* mock Orion data standing in for the course library */
data orion.shipped;
  input ship_date :date9. quantity price :$9.;
  format ship_date date9.;
  datalines;
05JAN2011 3 $12.50
17FEB2011 10 $7.25
21MAR2011 1 $199.99
02APR2011 4 $45.00
;
run;
data orion.us_newhire;
  length id $ 12;
  input id $ telephone;
  datalines;
123-45-6789 5551234
987-65-4321 5559876
111-22-3333 5550001
;
run;
