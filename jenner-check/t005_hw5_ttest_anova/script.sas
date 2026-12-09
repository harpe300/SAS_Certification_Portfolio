/* 2a */
proc ttest data = _exp0_.diabetes h0=70 alpha=.05 sides=u;
var pulse;
run;

/* this function excecutes a t-test to see if the average heart rate is over 70 */

/* 2b */

data twob;
set _exp0_.diabetes;
Gluc = 'FastGluc';
score = FastGluc;
output;
Gluc = 'PostGluc';
score = PostGluc;
output;
run;
/* in order to excecute the two-sample t-test, variables for different
Glucose ratings and scores had to be created */

proc ttest data = twob;
class Gluc;
var score;
run;
/* this function is a two-sample t-test comparing the two categories of Glucose */

/* 2c */

proc ttest data = _exp0_.diabetes;
paired FastGluc*PostGluc;
run;
/* this function excecutes a paired t-test of PostGluc scores against FastGluc */

/* 3a */

proc anova data = _exp0_.diameter;
class machine;
model diameter = machine;
run;
quit;
/* this function is an anova test comparing the mean diameter size of each machine
group against eachother. the class function assigns the categories to be compared */

/* 3b */

proc anova data = _exp0_.diameter;
class machine;
model diameter = machine;
means machine / tukey lines;
run;
quit;
/* the tukey lines statement allows one to parse out which groups differ
siginificantly */

/* 3c */

proc anova data = _exp0_.diameter;
class operator;
model diameter = operator;
run;
quit;

/* 3d */

proc anova data = _exp0_.diameter;
class operator;
model diameter = operator;
means operator / tukey cldiff;
run;
quit;
/* the tukey cldiff statement works like the tukey lines statement, but presents
the output differently */ 
