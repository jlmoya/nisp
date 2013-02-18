// Copyright (C) 2013 - Michael Baudin
// Copyright (C) 2008-2009 - INRIA - Michael Baudin
// Copyright (C) 2010 - INRIA - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

// <-- JVM NOT MANDATORY -->
// <-- ENGLISH IMPOSED -->

// Compute the first order sensitivity indices of the ishigami function.
// Three random variables uniform in [-pi,pi].
function y=ishigami(x)
    a=7.
    b=0.1
    s1=sin(x(:,1))
    s2=sin(x(:,2))
    x34 = x(:,3).^4
    y(:,1) = s1 + a.*s2.^2 + b.*x34.*s1
endfunction
function x = myrandgen ( nx, n, i)
    x = grand(n,1,"unf",-%pi,%pi)
endfunction
grand("setsd",0);
a=7.;
b=0.1;
exact = nisp_ishigamisa(a,b);
n = 500;
nx = 3;
// Check myrandgen
x = myrandgen ( nx, 4, 1);
assert_checkequal ( size(x) , [4,1] );
//
[ s , nbevalf ] = nisp_bruteforcesa ( ishigami , nx , myrandgen , n );
assert_checkalmostequal ( s(1), exact.S1 , 1.e-1 );
assert_checkalmostequal ( s(2), exact.S2 , 1.e-1 );
assert_checkalmostequal ( s(3), exact.S3 , [] , 1.e-1 );
assert_checkequal ( nbevalf , 750500 );
//
// Test on product function
function x = myrandgen2 ( nx, n, i)
    if (i==1) then
        x = grand(n,1,"nor",4,1)
    elseif (i==2) then
        x = grand(n,1,"nor",2,2)
    elseif (i==3) then
        x = grand(n,1,"nor",1,4)
    end
endfunction
grand("setsd",0);
mu=[4 2 1];
sigma=[1 2 4];
exact = nisp_productsa(mu,sigma);
n=2^7;
nx=3;
s=nisp_bruteforcesa(nisp_product,nx,myrandgen2,n);
assert_checkalmostequal(s,exact.S,[],0.2);

//
// Test on sum function
function x = myrandgen3 ( nx, n, i, mu, sigma)
    x = grand(n,1,"nor",mu(i),sigma(i))
endfunction
grand("setsd",0);
mu=[0 0 0]';
sigma=[1 2 4]';
a = [1 2 4 0]';
exact = nisp_sumsa ( a , mu , sigma );
n=2^7;
nx=3;
s=nisp_bruteforcesa(list(nisp_sum,a),nx,..
list(myrandgen3,mu,sigma),n);
assert_checkalmostequal(s,exact.S,[],0.1);
