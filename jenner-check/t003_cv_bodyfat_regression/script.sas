proc contents data = bodyfat;
run;

/* 1 */

proc reg data = bodyfat;
	model fat = abdom adipos age ankle biceps chest forearm free height hip knee neck thigh weight wrist / selection = adjrsq;
	output out = resid1 r = resid;
	plot r.*nqq. /noline mse cframe=ligr;
run; quit;

/* 2 */

proc univariate data = resid1 normal;
	var resid;
	histogram / normal;
run;

/* 3 */

proc reg data = bodyfat;
	model fat = abdom adipos ankle biceps chest forearm free height knee thigh weight wrist / dwprob;
	plot r.*nqq. /noline mse cframe=ligr;
	output out = resid1 r = resid;
run; quit;

