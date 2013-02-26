// Copyright (C) 2013 - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

// Reference
// http://en.wikipedia.org/wiki/Laguerre_polynomials

// laguerre_norm : Compute Laguerre L2 norm
// laguerre_weight : Exponential weight function
// laguerre_pdf : Exponential PDF
// laguerre_eval : Evaluate Laguerre polynomial
// laguerre_poly : Create Laguerre polynomial
// laguerre_variance : Variance of Laguerre polynomials (TODO)

///////////////////////////////////
// Laguerre weight function

function y=laguerre_weight(x)
    // Laguerre weight function
    //  
    // Calling Sequence
    // y=laguerre_weight(x)
    //
    // Argument
    // x : a matrix of doubles
    // y : a matrix of doubles, the weight
    //
    // Description
    // Computes the Exponential weight function:
    //
    // <latex>
    // w(x)=\exp(-x)
    // </latex>
    //
    // for x positive.
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    y=exp(-x)
endfunction

if (%f) then
    x=linspace(0,4,1000);
    y=laguerre_weight(x);
    scf();
    plot(x,y)
    xtitle("Exponential weight","x","w(x)")

    v=intg(0,10,laguerre_weight)
    1
end

///////////////////////////////////
// Laguerre distribution function

function y=laguerre_pdf(x)
    // Laguerre PDF
    //  
    // Calling Sequence
    // y=laguerre_pdf(x)
    //
    // Argument
    // x : a matrix of doubles
    // y : a matrix of doubles, the weight
    //
    // Description
    // Computes the standard Exponential probability 
    // distribution function:
    //
    // <latex>
    // f(x)=\exp(-x)
    // </latex>
    //
    // for any real positive x.
    // Its integral is equal to 1.
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    y=exp(-x)
endfunction

if (%f) then
    x=linspace(-4,4,1000);
    y=laguerre_pdf(x);
    scf();
    plot(x,y)
    xtitle("Standard exponential distribution","x","f(x)")
end


///////////////////////////////////
//
// Evaluate Laguerre Polynomials
//

function y=laguerre_poly(n)
    // Create Laguerre polynomial
    //  
    // Calling Sequence
    // y=laguerre_poly(n)
    //
    // Argument
    // n : a 1-by-1 matrix of doubles, integer value, positive
    // y : a matrix of doubles, the function value
    //
    // Description.
    // Create a Laguerre polynomial of degree n at point x. 
    // To evaluate it, we can use the horner function, 
    // but hermite_eval might be faster and more accurate.
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    apifun_checkgreq("laguerre_poly",n,"n",2,0)
    apifun_checkflint("laguerre_poly",n,"n",2)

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
if (%f) then

    for n=0:10
        y=laguerre_poly(n);
        disp(factorial(n)*y)
    end

    x=linspace(0,10,100);
    y0=horner(laguerre_poly(0),x);
    y1=horner(laguerre_poly(1),x);
    y2=horner(laguerre_poly(2),x);
    y3=horner(laguerre_poly(3),x);
    h=scf();
    plot(x,y0,"r-")
    plot(x,y1,"g-")
    plot(x,y2,"b-")
    plot(x,y3,"c:")
    xtitle("Laguerre Polynomials","x","Ln(x)")
    legend(["n=0","n=1","n=2","n=3"]);
    h.children.data_bounds(1:2,1)=[0;7];
    h.children.data_bounds(1:2,2)=[-5;5];
    h.children.children(4).children.thickness=3;
    h.children.children(5).children.thickness=2;
    h.children.children(5).children.line_style=5;
end

///////////////////////////////////
//
// Evaluate Laguerre Polynomials
//

function y=laguerre_eval(x,n)
    // Evaluate Laguerre polynomial
    //  
    // Calling Sequence
    // y=hermite_eval(x,n)
    //
    // Argument
    // x : a matrix of doubles
    // n : a 1-by-1 matrix of doubles, integer value, positive
    // y : a matrix of doubles, the function value
    //
    // Description.
    // Evaluates a Laguerre polynomial of degree n at point x.
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    apifun_checkgreq("laguerre_eval",n,"n",2,0)
    apifun_checkflint("laguerre_eval",n,"n",2)

    if (n==0) then
        nrows=size(x,"r")
        y=ones(nrows,1)
    elseif (n==1) then
        y=1-x
    else
        // y(n-2)
        yn2=1
        // y(n-1)
        yn1=1-x
        for k=2:n
            y=((2*k-1-x).*yn1-(k-1)*yn2)/k
            yn2=yn1
            yn1=y
        end
    end
endfunction

if (%f) then
    x=linspace(0,10,100);
    y0=laguerre_eval(x,0);
    y1=laguerre_eval(x,1);
    y2=laguerre_eval(x,2);
    y3=laguerre_eval(x,3);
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
end


///////////////////////////////////
//
// Check that int Ln(x)^2 w(x) dx=1
// for w(x)=exp(-x)
//

function y=laguerre_norm(n)
    // Compute Laguerre L2 norm
    //  
    // Calling Sequence
    // y=laguerre_norm(n)
    //
    // Argument
    // n : a 1-by-1 matrix of doubles, integer value, positive
    // y : a matrix of doubles, the norm
    //
    // Description.
    // Returns 1.
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    apifun_checkgreq("laguerre_norm",n,"n",1,0)
    apifun_checkflint("laguerre_norm",n,"n",1)

    y=1
endfunction
if (%f) then
    function y=sqLw(x,n)
        y=laguerre_eval(x,n)^2*laguerre_weight(x)
    endfunction

    for n = 1:5
        [v,err]=intg(0,100,list(sqLw,n));
        I=laguerre_norm(n);
        disp([n,I,v])
    end
end
///////////////////////////////////
//
// Check the accuracy of Ln(x), evaluated from the polynomial, 
// or from the recurrence.
//
if (%f) then
    //
    // With one single x, n
    // Reference
    // http://www.wolframalpha.com/input/?i=laguerre%28100%2C10%29
    n=100;
    x=10;
    L=laguerre_poly(n);
    y1=horner(L,x)
    y2=laguerre_eval(x,n)
    exact=13.277662844303454137789892644070318985922997400185621
    assert_computedigits(y1,exact)
    assert_computedigits(y2,exact)
    //
    // With various x, n
    R=[];
    nmax=100;
    xmax=21;
    i=0;
    j=0;
    for x=1:4:xmax
        i=i+1;
        j=0;
        for n=1:10:nmax
            j=j+1;
            L=laguerre_poly(n);
            y1=horner(L,x);
            y2=laguerre_eval(x,n);
            d=assert_computedigits(y1,y2,2);
            d=floor(d);
            R(i,j)=d;
        end
    end
    // Create a bubble chart for the data
    h=scf();
    xtitle("Area=Number of digits","x","n");
    bubblematrix(1:4:xmax,1:10:nmax,R,-2,1.);
end
