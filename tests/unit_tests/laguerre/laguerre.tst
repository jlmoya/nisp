
// Copyright (C) 2015 - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

// Check the accuracy of Ln(x), evaluated from the polynomial, 
// or from the recurrence.
//
//
// With one single x, n
// Reference
// http://www.wolframalpha.com/input/?i=laguerre%28100%2C10%29
n=100;
x=10;
L=nisp_laguerrepoly(n);
y1=horner(L,x); // Not accurate
y2=nisp_laguerreeval(x,n); // Accurate
exact=13.277662844303454137789892644070318985922997400185621;
d=assert_computedigits(y1,exact); // TODO : finish this
assert_checkalmostequal(y2,exact,10*%eps);
//
// With various x, n
R=[];
nmax=100;
xmax=21;
i=0;
j=0;
for x=1:4:xmax
    i=i+1;
    j=0;
    for n=1:10:nmax
        j=j+1;
        L=nisp_laguerrepoly(n);
        y1=horner(L,x);
        y2=nisp_laguerreeval(x,n);
        d=assert_computedigits(y1,y2,2);
        d=floor(d);
        R(i,j)=d;
    end
end
// Create a bubble chart for the data
h=scf();
xtitle("Area=Number of digits","x","n");
bubblematrix(1:4:xmax,1:10:nmax,R,-2,1.);

// Check the L(X) for n=5
n=5;
m=100000;
x=distfun_exprnd(1,m,1);
y=nisp_laguerreeval(x,n);
scf();
plot(1:m,y,"b.");
