/*For the remaining questions, suppose you are given the following data set and a macro code:*/
%macro subset( cust=);
proc print data= feedback;
  where customer = "&cust";
  run;
%mend;

data feedback;
input customer $ 1 score comment $ 50.;
datalines;
A 3 The is no parking
A 5 The food is expensive
B . I like the food
C 5 It tastes good
C .
C 3 I like the drink
D 4 The dessert is tasty
C 2 I don't like the services
;
proc print data=feedback;
title "feedback";
run;

/*5.	Write a program that will programmatically call %subset for each customer value in Feedback.  Note that we do not know
how many unique values of customer there are in the data set.  Also, you cannot modify the macro %subset itself.*/
proc sql noprint;
create table unique_customer as
select distinct customer
from feedback;
quit;


data _null_;
set unique_customer;
call execute('%nrstr(%subset(cust=' || customer || '))');
run;
