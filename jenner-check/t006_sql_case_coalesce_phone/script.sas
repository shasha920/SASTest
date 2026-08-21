/*8.	Using Proc SQL create the below dataset and instruct SAS to show the Landline Number of the customer,
 if the Mobile number column is missing otherwise show the Mobile number.*/
data customer;
input Obs custid Mobile Landline;
datalines;
1 1 9800131356 9800232356
2 2 8900230356 .
3 3 . 9743231250
;
run;

proc sql;
create table final_customer as
select custid,
case when Landline is null or Landline=. then Mobile
else
Landline
end as phone
from customer;
quit;

proc print data=final_customer;
title"customer's phone";
run;
