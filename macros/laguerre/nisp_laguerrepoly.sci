// Copyright (C) 2013-2015 - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

function y=nisp_laguerrepoly(n)
    // Create Laguerre polynomial
    //  
    // Calling Sequence
    // y=nisp_laguerrepoly(n)
    //
    // Parameters
    // n : a 1-by-1 matrix of doubles, integer value, n>=0.
    // y : a polynomial
    //
    // Description
    // Create a Laguerre polynomial of degree n at point x. 
    //
    // The Laguerre polynomials are orthogonals with respect to 
    // the scalar product :
    //
    // <latex>
    // <f,g>=\int_{0}^{\infty} f(x) g(x) w(x) dx
    // </latex>
    //
    // where w(x) is the Laguerre weight.
    //
    // Examples
    // // for n=0:10
    //     y=nisp_laguerrepoly(n);
    //     disp(factorial(n)*y)
    // end
    // 
    // x=linspace(0,10,100);
    // y0=horner(nisp_laguerrepoly(0),x);
    // y1=horner(nisp_laguerrepoly(1),x);
    // y2=horner(nisp_laguerrepoly(2),x);
    // y3=horner(nisp_laguerrepoly(3),x);
    // h=scf();
    // plot(x,y0,"r-")
    // plot(x,y1,"g-")
    // plot(x,y2,"b-")
    // plot(x,y3,"c:")
    // xtitle("Laguerre Polynomials","x","Ln(x)")
    // legend(["n=0","n=1","n=2","n=3"]);
    // h.children.data_bounds(1:2,1)=[0;7];
    // h.children.data_bounds(1:2,2)=[-5;5];
    // h.children.children(4).children.thickness=3;
    // h.children.children(5).children.thickness=2;
    // h.children.children(5).children.line_style=5;
    // 
    // // Check the values.
    // x=linspace(0,10,10)';
    // //
    // y1=nisp_laguerreeval(x,0);
    // L=nisp_laguerrepoly(0);
    // y2=horner(L,x);
    // mprintf("n=0\n");
    // disp([y1 y2])
    // //
    // y1=nisp_laguerreeval(x,1);
    // L=nisp_laguerrepoly(1);
    // y2=horner(L,x);
    // mprintf("n=1\n");
    // disp([y1 y2])
    // //
    // y1=nisp_laguerreeval(x,4);
    // L=nisp_laguerrepoly(4);
    // y2=horner(L,x);
    // mprintf("n=4\n");
    // disp([y1 y2])
    //
    // Authors
    // Copyright (C) 2013-2015 - Michael Baudin

    apifun_checkgreq("nisp_laguerrepoly",n,"n",1,0)
    apifun_checkflint("nisp_laguerrepoly",n,"n",1)

    if (n==0) then
        y=poly(1,"x","coeff")
    elseif (n==1) then
        y=poly([1 -1],"x","coeff")
    else
        polyx=poly([0 1],"x","coeff")
        // y(n-2)
        yn2=poly(1,"x","coeff")
        // y(n-1)
        yn1=1-polyx
        for k=2:n
            y=((2*k-1-polyx)*yn1-(k-1)*yn2)/k
            yn2=yn1
            yn1=y
        end
    end
endfunction
