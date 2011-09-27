// Copyright (C) 2010 - DIGITEO - Michael Baudin


// Version Papier

function y = ishigami (x)
  a=7.; b=0.1; s1=sin(x(1)); s2=sin(x(2));
  y(1) = s1 + a*s2^2 + b*s1*x(3)^4;
endfunction
srvx = setrandvar_new ( 3 );
rvu1 = randvar_new ( "Uniforme" , -%pi , %pi );
rvu2 = randvar_new ( "Uniforme" , -%pi , %pi );
rvu3 = randvar_new ( "Uniforme" , -%pi , %pi );
srvu = setrandvar_new();
setrandvar_addrandvar ( srvu , rvu1 );
setrandvar_addrandvar ( srvu , rvu2 );
setrandvar_addrandvar ( srvu , rvu3 );
degre = 9;  setrandvar_buildsample ( srvx , "Petras" , degre );
setrandvar_buildsample ( srvu , srvx );
pc = polychaos_new ( srvx , 1 );
polychaos_setdegree ( pc , degre);
np = setrandvar_getsize ( srvu );
polychaos_setsizetarget ( pc , np );
for k=1:np
  inputdata = setrandvar_getsample ( srvu , k );
  outputdata = ishigami ( inputdata );
  polychaos_settarget ( pc , k , outputdata );
end

polychaos_computeexp ( pc , srvx , "Integration" );
average = polychaos_getmean(pc)
var = polychaos_getvariance(pc)
disp("Indice du 1er ordre :"); disp(polychaos_getindexfirst(pc)')
disp("Indice Totaux :"); disp(polychaos_getindextotal(pc)')

// Version Slides

function y = ishigami (x)
  a=7.
  b=0.1
  s1=sin(x(1))
  s2=sin(x(2))
  y(1) = s1 + a*s2^2 + b*s1*x(3)^4
endfunction
srvx = setrandvar_new ( 3 );
rvu1 = randvar_new ( "Uniforme" , -%pi , %pi );
rvu2 = randvar_new ( "Uniforme" , -%pi , %pi );
rvu3 = randvar_new ( "Uniforme" , -%pi , %pi );
srvu = setrandvar_new();
setrandvar_addrandvar ( srvu , rvu1 );
setrandvar_addrandvar ( srvu , rvu2 );
setrandvar_addrandvar ( srvu , rvu3 );
degre = 9;  
setrandvar_buildsample ( srvx , "Petras" , degre );
setrandvar_buildsample ( srvu , srvx );
pc = polychaos_new ( srvx , 1 );
polychaos_setdegree ( pc , degre);
np = setrandvar_getsize ( srvu );
polychaos_setsizetarget ( pc , np );
for k=1:np
  inputdata = setrandvar_getsample ( srvu , k );
  outputdata = ishigami ( inputdata );
  polychaos_settarget ( pc , k , outputdata );
end

polychaos_computeexp ( pc , srvx , "Integration" );
average = polychaos_getmean(pc)
var = polychaos_getvariance(pc)
s = polychaos_getindexfirst(pc)';
disp("Indice du 1er ordre :"); disp(s)
s = polychaos_getindextotal(pc)';
disp("Indice Totaux :"); disp(s)

