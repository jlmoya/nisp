// Copyright (C) 2011 - INRIA - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html



//
// <-- JVM NOT MANDATORY -->
// <-- ENGLISH IMPOSED -->

// TODO : improve the tests

p = 2.820666053156566377D-01; // From Scilab itself
mu = 3;
sigma = 4;
computed = nisp_lognormalinv ( p , mu , sigma );
expected = 2;
assert_checkalmostequal ( computed , expected , 10*%eps );

