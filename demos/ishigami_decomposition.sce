// Copyright (C) 2009 - CEA - Jean-Marc Martinez
// Copyright (C) 2009-2011 - INRIA - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

//
// Compute Sobol decomposition of the ishigami function.
// Three random variables uniform in [-pi,pi].
//


function y = ishigami (x)
  // Returns the output y of the product x1 * x2.
  // Parameters
  // x: a np-by-nx matrix of doubles, where np is the number of experiments, and nx=2.
  // y: a np-by-1 matrix of doubles
  a=7.
  b=0.1
  s1=sin(x(:,1))
  s2=sin(x(:,2))
  x34 = x(:,3).^4
  y(:,1) = s1 + a.*s2.^2 + b.*x34.*s1
endfunction

function exact = ishigami_saexact ( a , b )
    // Exact results for the Ishigami function
    exact.expectation = a/2;
    exact.var = 1/2 + a^2/8 + b*%pi^4/5 + b^2*%pi^8/18;
    // Sensitivity indices.
    exact.S1 = (1/2 + b*%pi^4/5+b^2*%pi^8/50)/exact.var;
    exact.S2 = (a^2/8)/exact.var;
    exact.S3 = 0;
    exact.S12 = 0;
    exact.S23 = 0;
    exact.S13 = b^2*%pi^8/2*(1/9-1/25)/exact.var;
    exact.S123 = 0;
    exact.ST1 = exact.S1 + exact.S12 + exact.S13 + exact.S123;
    exact.ST2 = exact.S2 + exact.S12 + exact.S23 + exact.S123;
    exact.ST3 = exact.S3 + exact.S13 + exact.S23 + exact.S123;
endfunction

function y = ishigami_f0 ( x , a , b )
    y = a/2
endfunction

function y = ishigami_f1 ( x , a , b )
    s1=sin(x(:,1))
    y = s1.*(1+b*%pi^4/5)
endfunction

function y = ishigami_f2 ( x , a , b )
    s2=sin(x(:,2))
    y = -a/2 + a.*s2.^2
endfunction

function y = ishigami_f3 ( x , a , b )
    y = 0
endfunction

function y = ishigami_f12 ( x , a , b )
    y = 0
endfunction

function y = ishigami_f13 ( x , a , b )
    s1=sin(x(:,1))
    x34 = x(:,3).^4
    y = b.*s1.*(x34-%pi^4/5)
endfunction

function y = ishigami_f23 ( x , a , b )
    y = 0
endfunction

function y = ishigami_f123 ( x , a , b )
    y = 0
endfunction

// Exact results
a=7.;
b=0.1;
exact = ishigami_saexact ( a , b )

// Get a sample uniform x
x = grand(1,3,"def")*2*%pi - %pi;
// Compare the function and its decomposition
y1 = ishigami (x)
y2 = ..
    ishigami_f0 ( x , a , b ) + ..
    ishigami_f1 ( x , a , b ) + ..
    ishigami_f2 ( x , a , b ) + ..
    ishigami_f3 ( x , a , b ) + ..
    ishigami_f12 ( x , a , b ) + ..
    ishigami_f13 ( x , a , b ) + ..
    ishigami_f23 ( x , a , b ) + ..
    ishigami_f123 ( x , a , b )
// Plot the function with respect to each of 
// its arguments.
// This is Figure 8 in "Analyse the sensibilite globale",
// Julien Jacques, 2010.
np = 1000;
A = grand(np,3,"def")*2*%pi - %pi;
y = ishigami (A);
h = scf();
subplot(1,3,1);
plot(A(:,1),y,"bo")
xtitle("","X1","f(X1,X2,X3)");
subplot(1,3,2);
plot(A(:,2),y,"bo")
xtitle("","X2","f(X1,X2,X3)");
subplot(1,3,3);
plot(A(:,3),y,"bo")
xtitle("","X3","f(X1,X2,X3)");
// Put the marks as transparent
h.children(1).children.children.mark_background = 0;
h.children(2).children.children.mark_background = 0;
h.children(3).children.children.mark_background = 0;



