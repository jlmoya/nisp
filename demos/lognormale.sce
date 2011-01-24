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

// See Dider Pelat, "Bases et méthodes pour le traitement de données"
x = linspace ( 0 , 5 , 1000 );
p = lognormalpdf ( x , 0.0 , 1.0 );
plot ( x , p );

// See http://en.wikipedia.org/wiki/File:Lognormal_distribution_PDF.png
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
legend ( ["s=1/4" "s=1/2" "s=1" "s=3/2" "s=10" ] );
h = gca();
h.data_bounds =[
    0.    0.
    5.    2.
];
// See http://en.wikipedia.org/wiki/File:Lognormal_distribution_CDF.png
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
legend ( ["s=1/4" "s=1/2" "s=1" "s=3/2" "s=10" ] );

