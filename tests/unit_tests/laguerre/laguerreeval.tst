// Copyright (C) 2015 - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

x=linspace(0,10,100);
//
n=0;
y=nisp_laguerreeval(x,n);
assert_checkalmostequal(y,ones(1,100));
//
n=1;
y=nisp_laguerreeval(x,n);
assert_checkalmostequal(y,1-x);
//
n=2;
y=nisp_laguerreeval(3,n);
assert_checkalmostequal(y,-0.5);
//
n=3;
y=nisp_laguerreeval(3,n);
assert_checkalmostequal(y,1);
//
n=4;
y=nisp_laguerreeval(3,n);
assert_checkalmostequal(y,11./8.);
//
n=5;
y=nisp_laguerreeval(3,n);
assert_checkalmostequal(y,17./20.);

//
x=linspace(0,10,100);
y0=nisp_laguerreeval(x,0);
y1=nisp_laguerreeval(x,1);
y2=nisp_laguerreeval(x,2);
y3=nisp_laguerreeval(x,3);
h=scf();
plot(x,y0,"r-")
plot(x,y1,"g-")
plot(x,y2,"b-")
plot(x,y3,"c:")
xtitle("Laguerre Polynomials","x","He(x)")
legend(["n=0","n=1","n=2","n=3"]);
h.children.data_bounds(1:2,1)=[0;7];
h.children.data_bounds(1:2,2)=[-5;5];
h.children.children(4).children.thickness=3;
h.children.children(5).children.thickness=2;
h.children.children(5).children.line_style=5;

// Check that int Ln(x)^2 w(x) dx=1
// for w(x)=exp(-x)
function y=sqLw(x, n)
    w=nisp_laguerreweight(x)
    Px=nisp_laguerreeval(x,n)
    y=Px^2*w
endfunction

for n = 1:5
    [v,err]=intg(0,30,list(sqLw,n),1.e-4,1.e-4);
    assert_checkalmostequal(v,1,[],1.e-3);
end
