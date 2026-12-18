options obs=100; /* cap input rows for the captured run */
libname orion "."; /* mock Orion data standing in for the course library */
data orion.customers_ex5;
  length name $ 30;
  input gender $ name & $30.;
  datalines;
M  Smith, John
F  Jones, Mary
F  Lee, Anna
M  Garcia, Luis
;
run;
data orion.employee_donations;
  length recipients $ 60;
  input recipients & $60.;
  datalines;
Cancer Care 50% Cyclists 50%
Child Survivors 100%
Active Voice 25% Children's Wishes 75%
Save the Wetlands
;
run;
