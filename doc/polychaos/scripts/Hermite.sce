// Copyright (C) 2013 - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

// Reference
// http://en.wikipedia.org/wiki/Gaussian_integral
// http://en.wikipedia.org/wiki/Hermite_polynomials

function y=mygauss(x)
    y=exp(-0.5*x.^2)
endfunction

x=linspace(-4,4,1000);
y=mygauss(x);
scf();
plot(x,y)
xtitle("Gaussian weight","x","w(x)")

[v,err]=intg(-10,10,mygauss)
sqrt(2*%pi)

///////////////////////////////////

function y=Hermite1W(x)
    y=x.^2 .*exp(-0.5*x.^2)
endfunction

x=linspace(-4,4,1000);
y=Hermite1W(x);
scf();
plot(x,y)
xtitle("","x","$x^2w(x)$")

[v,err]=intg(-10,10,Hermite1W)
sqrt(2*%pi)

///////////////////////////////////

function y=Hermite2W(x)
    y=(x.^2-1).^2 .*exp(-0.5*x.^2)
endfunction

x=linspace(-4,4,1000);
y=Hermite2W(x);
scf();
plot(x,y)
xtitle("","x","$(x^2-1)^2w(x)$")

[v,err]=intg(-10,10,Hermite2W)
sqrt(2*%pi)*2

///////////////////////////////////
//
// Evaluate Hermite Polynomials
//

function y=Hermite(x,n)
    if (n==0) then
        y=1
    elseif (n==1) then
        y=x
    else
        yyy=Hermite(x,n-2)
        yy=Hermite(x,n-1)
        y=x.*yy-(n-1)*yyy
    end
endfunction

x=linspace(-3,6,1000);
y0=Hermite(x,0);
y1=Hermite(x,1);
y2=Hermite(x,2);
y3=Hermite(x,3);
h=scf();
plot(x,y0,"r-")
plot(x,y1,"g-")
plot(x,y2,"b-")
plot(x,y3,"c-")
xtitle("Hermite Polynomials","x","f(x)")
legend(["n=0","n=1","n=2","n=3"]);
h.children.data_bounds(1,2)=-10;
h.children.data_bounds(2,2)=20;


///////////////////////////////////
//
// Evaluate Hermite Polynomials
//

function y=HermitePoly(x,n)
    if (n==0) then
        y=poly(1,"x","coeff")
    elseif (n==1) then
        y=poly([0 1],"x","coeff")
    else
        polyx=poly([0 1],"x","coeff")
        yyy=HermitePoly(x,n-2)
        yy=HermitePoly(x,n-1)
        y=polyx*yy-(n-1)*yyy
    end
endfunction

for n=0:5
    y=HermitePoly(x,n);
    disp(y)
end
