// Copyright (C) 2012 - Michael Baudin
// Copyright (C) 2008-2009 - INRIA - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

// <-- JVM NOT MANDATORY -->

//
// Test transformations
//

//
// Uniform -> LogUniforme
// (Transform a Uniform outcome into a LogUniforme outcome)
//
nisp_initseed ( 0 );
a = 10.0;
b = 20.0;
rv = randvar_new ( "LogUniforme" , a , b );
rv2 = randvar_new ( "Uniforme" , 2 , 3 );
nbshots = 1000;
for i=1:nbshots
  value2 = randvar_getvalue( rv2 );
  values(i) = randvar_getvalue( rv , rv2 , value2 );
end
// Check that the values are from a LogUniforme law with parameters (a,b)
computed = mean (values);
mu = (b-a)/(log(b)-log(a));
expected = mu;
assert_checkalmostequal ( computed , expected , 1.e-1 );
randvar_destroy(rv);
randvar_destroy(rv2);

//
// Uniform -> Uniform
//
nisp_initseed ( 0 );
a = 10.0;
b = 20.0;
rv = randvar_new ( "Uniforme" , a , b );
rv2 = randvar_new ( "Uniforme" , 2 , 3 );
nbshots = 1000;
for i=1:nbshots
  value2 = randvar_getvalue( rv2 );
  values(i) = randvar_getvalue( rv , rv2 , value2 );
end
// Check that the values are from a Uniforme law with parameters (a,b)
computed = mean (values);
mu = (a+b)/2;
expected = mu;
assert_checkalmostequal ( computed , expected , 1.e-1 );
randvar_destroy(rv);
randvar_destroy(rv2);

//
// Uniform -> Normale
//
nisp_initseed ( 0 );
mu = 10.0;
sigma = 20.0;
rv = randvar_new ( "Normale" , mu , sigma );
rv2 = randvar_new ( "Uniforme" , 2 , 3 );
nbshots = 1000;
for i=1:nbshots
  value2 = randvar_getvalue( rv2 );
  values(i) = randvar_getvalue( rv , rv2 , value2 );
end
// Check that the values are from a Uniforme law with parameters (a,b)
computed = mean (values);
expected = mu;
assert_checkalmostequal ( computed , expected , 2.e-1 );
randvar_destroy(rv);
randvar_destroy(rv2);

// TODO : Uniforme > "Exponentielle"
// TODO : Uniforme > "LogNormale"
// TODO : Normale > *
// TODO : LogNormale > *
// TODO : LogUniforme > *
// TODO : Exponentielle > Exponentielle
