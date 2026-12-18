options obs=100; /* cap input rows for the captured run */
libname orion "."; /* mock Orion data standing in for the course library */
data orion.orders;
  input order_id order_type customer_id employee_id order_date :date9. delivery_date :date9.;
  format order_date delivery_date date9.;
  datalines;
1 1 10 100 01JAN2011 01JAN2011
2 2 11 101 05FEB2011 09FEB2011
3 3 12 102 10MAR2011 17MAR2011
4 1 13 103 11APR2011 11APR2011
5 4 14 104 12MAY2011 20MAY2011
6 2 15 105 03JUN2011 04JUN2011
7 3 16 106 04JUL2011 12JUL2011
8 1 17 107 08AUG2011 08AUG2011
9 1 18 108 09SEP2012 10SEP2012
10 2 19 109 10OCT2012 18OCT2012
;
run;
