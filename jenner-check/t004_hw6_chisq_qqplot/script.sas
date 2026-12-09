/* 4.26 */

proc iml;
at = {1 2 3 4 5 6 7 8 9 11, 18.95 19.00 17.95 15.54 14.00 12.95 8.94 7.49 6.00 3.99};
a = t(at);
Scov   = cov(a);
Sinv   = inv(Scov);
x_bar  = mean(a);
x_bart = t(x_bar);
diff = at - x_bart;
difft = t(diff);
dist2 = difft*Sinv*diff;
d2 = vecdiag(dist2);
  probs = (rank(d2) - j(10,1,.5))/10;   /* contains (r-.5)/n  values */
   quants = quantile('chisquare', probs, 2);
print a at Scov Sinv x_bar x_bart diff difft dist2 d2 probs quants;
create d2_one from d2;
append from d2;
create a26 from a;
append from a;
quit;

proc sort data = d2_one;
	by col1;
run;

data plot;
	set d2_one;
	rename col1 = d2;
	input quantiles;
	datalines;
	0.1025
	0.3250
	0.5753
	0.8615
	1.1956
	1.5970
	2.0996
	2.7725
	3.7942
	5.9914
	;
run;

proc sgplot data=plot;
   scatter y=d2 x=quantiles;
run;
