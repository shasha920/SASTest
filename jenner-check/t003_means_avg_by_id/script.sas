/*4.Please write a SAS program that will create this result:*/
data x2;
input ID $ Checking_Amount Saving_Amount;
label ID="ID" Checking_Amount="Checking_Amount" Saving_Amount="Saving Amount";
datalines;
A 150 20
A 150 20
A 150 20
B 250 25
B 250 25
C . .
;

proc means data=x2 noprint NWAY;
class ID;
var Checking_Amount Saving_Amount;
output out=Avg(drop=_TYPE_)  mean=Average_Checking Average_Saving;
run;

proc print data=Avg;
title "Avg";
var ID _FREQ_ Average_Checking Average_Saving;
run;
