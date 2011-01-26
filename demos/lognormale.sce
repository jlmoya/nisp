// Copyright (C) 2011 - INRIA - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

// A small demonstration of the Log-Normale distribution function.
// This function is not provided by Scilab.
// References
// Dider Pelat, "Bases et méthodes pour le traitement de données", section 8.2.8, "Loi log-normale".
// Wikipedia, Lognormal probability distribution function, http://en.wikipedia.org/wiki/File:Lognormal_distribution_PDF.png
// Wikipedia, Lognormal cumulated distribution function, http://en.wikipedia.org/wiki/File:Lognormal_distribution_CDF.png

function p = lognormalpdf ( x , mu , sigma )
  ii = find ( x<=0 )
  p(ii) = 0
  ii = find ( x>0 )
  c = (log(x(ii)) - mu)/sigma
  p(ii) = exp ( -0.5 * c^2 ) ./ ( sigma * x(ii) * sqrt(2*%pi) )
endfunction

function p = lognormalcdf ( x , mu , sigma )
  ii = find ( x<=0 )
  p(ii) = 0
  ii = find ( x>0 )
  c = - (log(x(ii)) - mu)/sigma/sqrt(2)
  p(ii) = 0.5 * erfc ( c )
endfunction

function y = erfcinv_bad ( x )
  // Temporary workaround: this is not an accurate implementation
  y = erfinv(1-x)
endfunction

function y = erfcinv ( x )
  // This is accurate, even if x is small:
  // erfcinv ( 10^-20 ) is 6.6015806223551425615163916324187
  y = -cdfnor("X",0,1,x/2,1-x/2)/sqrt(2)
endfunction

function x = lognormalinv ( p , mu , sigma )
  c = erfcinv(2*p)
  x = exp(mu - c*sqrt(2)*sigma)
endfunction


// See Dider Pelat, "Bases et méthodes pour le traitement de données"
scf();
x = linspace ( 0 , 5 , 1000 );
p = lognormalpdf ( x , 0.0 , 1.0 );
plot ( x , p );
xtitle("The log-normale probability distribution function","X","P(x)");

// See http://en.wikipedia.org/wiki/File:Lognormal_distribution_PDF.png
scf();
x = linspace ( 0 , 5 , 1000 );
p = lognormalpdf ( x , 0.0 , 10 );
plot ( x , p , "k" );
p = lognormalpdf ( x , 0.0 , 3/2 );
plot ( x , p , "b" );
p = lognormalpdf ( x , 0.0 , 1 );
plot ( x , p , "g" );
p = lognormalpdf ( x , 0.0 , 1/2 );
plot ( x , p , "y" );
p = lognormalpdf ( x , 0.0 , 1/4 );
plot ( x , p , "r" );
legend ( ["s=10" "s=3/2" "s=1" "s=1/2" "s=1/4"] );
h = gca();
h.data_bounds =[
    0.    0.
    5.    2.
];
xtitle("The log-normale probability distribution function","X","P(x)");

// See http://en.wikipedia.org/wiki/File:Lognormal_distribution_CDF.png
scf();
x = linspace ( 0 , 3 , 1000 );
p = lognormalcdf ( x , 0.0 , 10 );
plot ( x , p , "k" );
p = lognormalcdf ( x , 0.0 , 3/2 );
plot ( x , p , "b" );
p = lognormalcdf ( x , 0.0 , 1 );
plot ( x , p , "g" );
p = lognormalcdf ( x , 0.0 , 1/2 );
plot ( x , p , "y" );
p = lognormalcdf ( x , 0.0 , 1/4 );
plot ( x , p , "r" );
legend ( ["s=10" "s=3/2" "s=1" "s=1/2" "s=1/4"] );
xtitle("The log-normale cumulated distribution function","X","P(x)");
//
// Check the inverse lognormale
mu = 1;
sigma=10;
x=2;
p = lognormalcdf ( x , mu , sigma ); // 0.4877603
x = lognormalinv ( p , mu , sigma ) // Must be 2
//
// Load this script into the editor
//
filename = 'lognormale.sce';
dname = get_absolute_file_path(filename);
editor ( dname + filename );

