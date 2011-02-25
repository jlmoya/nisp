// Copyright (C) 2010 - INRIA - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html


//
// <-- JVM NOT MANDATORY -->
// <-- ENGLISH IMPOSED -->

x = [1;2];
y = [3;4];
computed = nisp_cov (x,y);
expected = [0.5,0.5;0.5,0.5];
assert_checkequal ( computed , expected );
//
x = [230;181;165;150;97;192;181;189;172;170];
y = [125;99;97;115;120;100;80;90;95;125];
expected = [1152.4556,-88.911111;-88.911111,244.26667];
computed = nisp_cov (x,y);
assert_checkalmostequal ( computed , expected , 1.e-7 );


