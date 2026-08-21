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

/*6.	Write a program to find out which CUSTOMER has given a "5" score immediately followed by a missing score (among
 the data shown above, it is C).*/
data _null_;
set feedback;
retain pre_scores .;

if score=5 and pre_scores=. then do;
put customer "has given '5'score immediately followed by a missing score";
end;

pre_scores=score;

run;

/*7.	Write a program to find out which CUSTOMER has commented on "parking" and "expensive" (among the data shown
 above, it is A).*/
data _null_;
set feedback;

retain has_parking 0;
retain has_expensive 0;

if index(comment,'parking')>0 then has_parking=1;
if index(comment,'expensive')>0 then has_expensive=1;

if has_parking and has_expensive then do;
put customer "has commented on 'parking' and 'expensive'";
stop;
end;

run;
