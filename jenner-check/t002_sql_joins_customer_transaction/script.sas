data Customer;
length ID $ 1 Product $ 20;
input ID $ Product $;
label ID="ID" Product="Product";
datalines;
A Checking
B Credit
D Saving
;
proc print data=Customer;
title "Customer";
run;

data Transaction;
input ID $ Amount;
label ID="ID" Amount="Amount";
datalines;
B 100
C 200
C 300
;
proc print data=Transaction;
title "Transaction";
run;


/*1.Write a Proc SQL to perform an inner join of the two data sets, and also fill in the Result table below.*/
proc sql;
create table x_inner as
select *
from Customer c inner join Transaction t on c.ID=t.ID;
quit;

proc print data=x_inner;
title "Inner Join";
run;

/*2.Write a Proc SQL to perform a left join of the two data sets, and also fill in the Result table below.*/
proc sql;
create table x_left as
select *
from Customer c left join Transaction t on c.ID=t.ID;
quit;

proc print data=x_left;
title "Left Join";
run;

/*3.Write a Proc SQL to perform a full outer join of the two data sets, and also fill in the Result table below.*/
proc sql;
create table x_full as
select *
from Customer c full join Transaction t on c.ID=t.ID;
quit;

proc print data=x_full;
title "Full Join";
run;
