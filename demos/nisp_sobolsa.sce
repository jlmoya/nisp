//
// This help file was automatically generated from nisp_sobolsa.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of nisp_sobolsa.sci
//

// Compute the first order sensitivity indices of the ishigami function.
// Three random variables uniform in [-pi,pi].
function y = ishigami (x)
a=7.
b=0.1
s1=sin(x(:,1))
s2=sin(x(:,2))
x34 = x(:,3).^4
y(:,1) = s1 + a.*s2.^2 + b.*x34.*s1
endfunction
function x = myrandgen ( m , n , i )
x = grand(m,n,"unf",-%pi,%pi)
endfunction
a=7.;
b=0.1;
exact.expectation = a/2;
exact.var = 1/2 + a^2/8 + b*%pi^4/5 + b^2*%pi^8/18;
exact.S1 = (1/2 + b*%pi^4/5+b^2*%pi^8/50)/exact.var;
exact.S2 = (a^2/8)/exact.var;
exact.S3 = 0;
n = 1000;
nx = 3;
[ s , nbevalf ] = nisp_sobolsa ( ishigami , nx , myrandgen , n );
mprintf("S1 : %f (expected = %f)\n", s(1), exact.S1);
mprintf("S2 : %f (expected = %f)\n", s(2), exact.S2);
mprintf("S3 : %f (expected = %f)\n", s(3), exact.S3);
halt()   // Press return to continue
 
// See the variability of the sensitivity indices.
for k = 1 : 100
[ s , nbevalf ] = nisp_sobolsa ( ishigami , nx , myrandgen , 1000 );
sall(k,:) = s';
end
scf();
subplot(2,2,1);
histplot(10,sall(:,1));
xtitle("Variability of the sensitivity index for X1","X","P(X)");
subplot(2,2,2);
histplot(10,sall(:,2));
xtitle("Variability of the sensitivity index for X2","X","P(X)");
subplot(2,2,3);
histplot(10,sall(:,3));
xtitle("Variability of the sensitivity index for X3","X","P(X)");
halt()   // Press return to continue
 
// See the convergence of the sensitivity indices
n=10;
stacksize("max");
for k = 1 : 100
tic();
[ s , nbevalf ] = nisp_sobolsa ( ishigami , nx , myrandgen , n );
sc(k,:) = s';
t = toc();
mprintf("Run #%d, n=%d, t=%.2f (s)\n",k,n,t);
if ( t > 1 ) then
break
end
n = 1.2*n;
end
h = scf();
subplot(1,2,1);
plot(1:k,sc(1:k,1),"bx-");
plot(1:k,sc(1:k,2),"ro-");
plot(1:k,sc(1:k,3),"g*-");
xtitle("Convergence of the sensitivity indices","Number of simulations","S");
legend(["S1","S2","S3"]);
subplot(1,2,2);
plot(1:k,abs(sc(1:k,1)-exact.S1),"bx-");
plot(1:k,abs(sc(1:k,2)-exact.S2),"ro-");
plot(1:k,abs(sc(1:k,3)-exact.S3),"g*-");
xtitle("Convergence of the sensitivity indices","Number of simulations","|S-exact|");
legend(["S1","S2","S3"]);
h.children(1).log_flags="lnn";
halt()   // Press return to continue
 
// Compute the total sensivity indices.
[ s , nbevalf , st ] = nisp_sobolsa ( ishigami , nx , myrandgen )
halt()   // Press return to continue
 
// Compute all the sensivity indices.
[ s , nbevalf , st , mi , si ] = nisp_sobolsa ( ishigami , nx , myrandgen )
// The ANOVA decomposition can be seen more easily in
[mi si]
// The sum of si is 1.
sum(si) // expected = 1.
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "nisp_sobolsa.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
