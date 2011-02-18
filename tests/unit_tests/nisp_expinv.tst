// Copyright (C) 2011 - INRIA - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html



//
// <-- JVM NOT MANDATORY -->
// <-- ENGLISH IMPOSED -->

// TODO : improve the tests

lambda=2;
p = 9.975212478233336233D-01;
computed = nisp_expinv ( p , lambda );
expected=3;
assert_checkalmostequal ( computed , expected , 10*%eps );

