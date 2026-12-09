/* cap input rows for the captured run */
options obs=100;

/* sample rows standing in for the course _exp0_ library */
libname _exp0_ '.';
data _exp0_.diabetes;
	input pulse FastGluc PostGluc;
	datalines;
	72 96 141
	68 101 150
	75 110 162
	80 99 138
	66 92 130
	74 105 155
	78 120 171
	71 98 144
	69 103 149
	77 108 160
	73 95 136
	70 112 158
	;
run;
data _exp0_.diameter;
	input machine $ operator $ diameter;
	datalines;
	A X 10.1
	A Y 10.3
	A Z 10.2
	A X 10.0
	B X 10.6
	B Y 10.8
	B Z 10.7
	B Y 10.9
	C X 10.2
	C Y 10.4
	C Z 10.5
	C Z 10.3
	;
run;
