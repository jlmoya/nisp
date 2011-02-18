// Copyright (C) 2011 - INRIA - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html


//
// <-- JVM NOT MANDATORY -->
// <-- ENGLISH IMPOSED -->

// TODO : improve the tests

x = 2;
mu = 3;
sigma = 4;
computed = nisp_lognormalpdf ( x , mu , sigma );
expected = 4.222768901896055416D-02; // From Scilab itself
assert_checkalmostequal ( computed , expected , 10*%eps );

