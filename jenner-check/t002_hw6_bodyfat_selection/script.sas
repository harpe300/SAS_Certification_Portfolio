/* J.Harper Assignment Six */

/* J.Harper Problem One */
/* 1a */

data bodyfat;
set work.bodyfat;
run;

proc corr data = bodyfat;
var _fat age weight height chest abdomen hip thigh;
run;
/*proc corr creates the correlation matrix for the specified variables */

/* 1bcde */

proc reg data = bodyfat;
Forward_Method:  model _fat = age weight height chest abdomen hip thigh/ selection = forward;
Backward_Method: model _fat = age weight height chest abdomen hip thigh/ selection = backward;
Stepwise_Method: model _fat = age weight height chest abdomen hip thigh/ selection = stepwise;
All_Method:      model _fat = age weight height chest abdomen hip thigh/ selection = rsquare;
run;
/* proc reg performs a regression on the speficied variables, and the selection option allows
one to choose what kind of method to use to try and fit a model to %fat (such as forward and
stepwise */

