options obs=100; /* cap input rows for the captured run */
libname orion "."; /* mock Orion data standing in for the course library */
data orion.orders_midyear;
  input customer_id month1-month6;
  datalines;
1 100 200 150 . 300 250
2 50 . . . 75 .
3 400 380 410 395 420 .
4 10 20 30 40 50 60
5 . . 90 . . 120
;
run;
