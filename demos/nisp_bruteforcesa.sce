//
// This help file was automatically generated from nisp_bruteforcesa.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of nisp_bruteforcesa.sci
//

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
function x = myrandgen ( nx, n, step, i)
if ( step == 1 ) then
x = grand(n,nx,"unf",-%pi,%pi)
else
sn = sqrt(n)
xi = grand(sn,1,"unf",-%pi,%pi)
xr = grand(n,nx-1,"unf",-%pi,%pi)
x = [xr(:,1:i-1),xi.*.ones(sn,1),xr(:,i:nx-1)]
end
endfunction
a=7.;
b=0.1;
exact = nisp_ishigamisa(a,b);
n = 500;
nx = 3;
// See the sampling in step 1
step = 1;
x = myrandgen ( nx, 4, step, [])
// See the sampling in step 2.
// See how the variable #3 is replicated.
step = 2;
x = myrandgen ( nx, 16, step, 3)
[ s , nbevalf ] = nisp_bruteforcesa ( ishigami , nx , myrandgen , n );
mprintf("S1 : %f (expected = %f)\n", s(1), exact.S1);
mprintf("S2 : %f (expected = %f)\n", s(2), exact.S2);
mprintf("S3 : %f (expected = %f)\n", s(3), exact.S3);
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "nisp_bruteforcesa.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
