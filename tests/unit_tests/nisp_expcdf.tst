// Copyright (C) 2011 - INRIA - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html



//
// <-- JVM NOT MANDATORY -->
// <-- ENGLISH IMPOSED -->

// TODO : improve the tests

x = 2;
lambda = 3;
computed = nisp_expcdf ( x , lambda );
expected = 9.975212478233337e-1;
assert_checkalmostequal ( computed , expected , %eps );

