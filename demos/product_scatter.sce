// Copyright (C) 2009 - CEA - Jean-Marc Martinez
// Copyright (C) 2009-2011 - INRIA - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

//
// Draw the scatter plots of the product function.
// Two normal random variables.
//

function y = Exemple (x)
  y(:,1) = x(:,1) .* x(:,2)
endfunction


// 
function exact = product_saexact ( mu1 , sigma1 , mu2 , sigma2 )
    // Exact results for the Product function
    exact.expectation = mu1*mu2;
    exact.var = mu2^2*sigma1^2 + mu1^2*sigma2^2 + sigma1^2*sigma2^2;
    // Sensitivity indices.
    exact.S1 = ( mu2^2*sigma1^2 ) / exact.var;
    exact.S2 = ( mu1^2*sigma2^2 ) / exact.var;
    exact.S12 = ( sigma1^2 * sigma2^2 ) / exact.var;
    exact.ST1 = exact.S1 + exact.S12;
    exact.ST2 = exact.S2 + exact.S12;
endfunction

// First variable
// Normal
mu1 = 1.5;
sigma1 = 0.5;
// Second variable
// Normal
mu2 = 3.5;
sigma2 = 2.5;
exact = product_saexact ( mu1 , sigma1 , mu2 , sigma2 );

np = 1000;

// Define a sampling for x1.
u = grand(np,1,"def");
x1 = cdfnor("X",mu1*ones(np,1),sigma1*ones(np,1),u,1-u);
// Define a sampling for x2.
u = grand(np,1,"def");
x2 = cdfnor("X",mu2*ones(np,1),sigma2*ones(np,1),u,1-u);
// Merge the two samplings
x = [x1 x2];
// Perform the experiments
y = Exemple (x);
// Scatter plots : y depending on X_i
for k=1:2
  scf();
  plot(x(:,k),y,'rx');
  xistr="X"+string(k);
  xtitle("Scatter plot for "+xistr,xistr,"Y");
end
// Histogram of Y
scf();
histplot(50,y);
xtitle("Histogram of Y","Y","P(Y)");

//
// Another case.
// mu2=0 implies S1=0.
// But Y is not independent of X1.
mu1 = 0.1;
sigma1 = 0.5;
mu2 = 0;
sigma2 = 2.5;
exact = product_saexact ( mu1 , sigma1 , mu2 , sigma2 )
//
np = 1000;

// Define a sampling for x1.
u = grand(np,1,"def");
x1 = cdfnor("X",mu1*ones(np,1),sigma1*ones(np,1),u,1-u);
// Define a sampling for x2.
u = grand(np,1,"def");
x2 = cdfnor("X",mu2*ones(np,1),sigma2*ones(np,1),u,1-u);
// Merge the two samplings
x = [x1 x2];
// Perform the experiments
y = Exemple (x);
// Scatter plots : y depending on X_i
for k=1:2
  scf();
  plot(x(:,k),y,'rx');
  xistr="X"+string(k);
  xtitle("Scatter plot for "+xistr,xistr,"Y");
end

