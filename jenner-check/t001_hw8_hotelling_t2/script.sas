/* 5.1 */

data fiveone;
	input x1 x2;
	datalines;
	2 12
	8  9
	6  9
	8 10
	;

proc iml;
  start hotel;
    mu0={7, 11};
    one=j(nrow(x),1,1);
    ident=i(nrow(x));
    ybar=x`*one/nrow(x);
    s=x`*(ident-one*one`/nrow(x))*x/(nrow(x)-1.0);
	sinv = inv(s);
    print mu0 ybar;
    print s sinv;
    t2=nrow(x)*(ybar-mu0)`*inv(s)*(ybar-mu0);
    f=(nrow(x)-ncol(x))*t2/ncol(x)/(nrow(x)-1);
    df1=ncol(x);
    df2=nrow(x)-ncol(x);
    p=1-probf(f,df1,df2);
    print t2 f df1 df2 p;
  finish;
  use fiveone;
  read all var{x1 x2} into x;
  print x;
  run hotel;
quit;
