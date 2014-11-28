// Copyright (C) 2014 - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

//
// <-- ENGLISH IMPOSED -->

// Confidence interval at 95%
rho=0.3;
n=100;
[rhomin,rhomax] = nisp_cicorrcoef(rho,n);
assert_checkalmostequal(rhomax,0.468794214523);
assert_checkalmostequal(rhomin,0.110067667541);

// Confidence interval at 99%
rho=0.3;
n=100;
c=1-0.99;
[rhomin,rhomax] = nisp_cicorrcoef(rho,n,c);
assert_checkalmostequal(rhomax,0.516133980034);
assert_checkalmostequal(rhomin,0.047946970944);
