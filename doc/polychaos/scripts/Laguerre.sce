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

    apifun_checkgreq("laguerre_weight",x,"x",1,0)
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

    apifun_checkgreq("laguerre_pdf",x,"x",1,0)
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
    // n : a 1-by-1 matrix of doubles, integer value, n>=0.
    // y : a polynomial
    //
    // Description.
    // Create a Laguerre polynomial of degree n at point x. 
    // To evaluate it, we can use the horner function, 
    // but hermite_eval might be faster and more accurate.
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    apifun_checkgreq("laguerre_poly",n,"n",1,0)
    apifun_checkflint("laguerre_poly",n,"n",1)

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
    
        // Check the values.
    x=linspace(0,10,10)';
    //
    y1=laguerre_eval(x,0);
    L=laguerre_poly(0);
    y2=horner(L,x);
    mprintf("n=0\n");
    disp([y1 y2])
    //
    y1=laguerre_eval(x,1);
    L=laguerre_poly(1);
    y2=horner(L,x);
    mprintf("n=1\n");
    disp([y1 y2])
    //
    y1=laguerre_eval(x,4);
    L=laguerre_poly(4);
    y2=horner(L,x);
    mprintf("n=4\n");
    disp([y1 y2])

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
    // n : a 1-by-1 matrix of doubles, integer value, n>=0.
    // y : a matrix of doubles, the function value
    //
    // Description.
    // Evaluates a Laguerre polynomial of degree n at point x.
    //
    // The first Laguerre polynomials are
    // <latex>
    // \begin{eqnarray}
    // L_0(x)=1, \\
    // L_1(x)=-x+1
    // \end{eqnarray}
    // </latex>
    // The remaining Laguerre polynomials satisfy the recurrence:
    // <latex>
    // \begin{eqnarray}
    // (n+1) L_{n+1}(x) = (2n+1-x) L_n(x) - n L_{n-1}(x),
    // \end{eqnarray}
    // </latex>
    // for n=1,2,....
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    apifun_checkgreq("laguerre_eval",x,"x",1,0)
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
    // n : a 1-by-1 matrix of doubles, integer value, n>=0.
    // y : a matrix of doubles, the norm
    //
    // Description.
    // Returns the integral:
    //
    // <latex>
    // int_{-1}^1 L_n(x)^2 w(x) dx
    // </latex>
    //
    // where Ln is Laguerre polynomial.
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

///////////////////////////////////
//
// Check that V(Ln(x))=1
// for n>=1
//

function y=laguerre_variance(n)
    // Variance of Laguerre polynomials
    //  
    // Calling Sequence
    // y=laguerre_variance(n)
    //
    // Argument
    // n : a 1-by-1 matrix of doubles, integer value, n>=0.
    // y : a matrix of doubles, the variance
    //
    // Description.
    // Compute the variance 
    //
    // <latex>
    // V(L_n(X))=1
    // </latex>
    //
    // for n=0,1,2,..., where X is a standard exponential random variable.
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    apifun_checkgreq("laguerre_variance",n,"n",1,0)
    apifun_checkflint("laguerre_variance",n,"n",1)

    if (n==0) then
        y=0
    else
        y=1
    end
endfunction

if (%f) then
    m=1000000;
    for n=0:5
        mprintf("n=%d\n",n)
        x=distfun_exprnd(1,m,1);
        y=laguerre_eval(x,n);
        mprintf("    Empirical Variance(Ln(X))=%f\n",variance(y))
        mprintf("    Exact Variance(Ln(X))=%f\n",laguerre_variance(n))
    end
    // Check the variance for n=5
    n=5;
    m=100000;
    R=[];
    for i=1:200
        x=distfun_exprnd(1,m,1);
        y=laguerre_eval(x,n);
        R(i)=variance(y);
    end
    scf();
    histplot(linspace(0.1,2,30),R);

    // Print the histograms of L(X)
    m=100000;
    X = distfun_exprnd(1,m,1);
    k=1;
    scf();
    for n=0:5
        y=laguerre_eval(X,n);
        v=perctl(y,1);
        xmin=v(1);
        v=perctl(y,99);
        xmax=v(1);
        subplot(2,3,k);
        if (n==0) then
            histplot(20,y);
        else
            histplot(linspace(xmin,xmax,20),y);
        end
        str=msprintf("n=%d",n);
        xtitle(str,"L(X)","Frequency");
        k=k+1;
        //
        m=mean(y);
        v=variance(y);
        disp([n,m,v,laguerre_variance(n)])
    end
    
    // Check the L(X) for n=5
    n=5;
    m=100000;
    x=distfun_exprnd(1,m,1);
    y=laguerre_eval(x,n);
    scf();
    plot(1:m,y,"b.");
    
    //Valeur bizarre
    n=5;
    x=10.875555515289306640625
    y=laguerre_eval(x,n)
    // P(X>x)
    distfun_expcdf(x,1,%f)
    //
    n=5;
    x=linspace(0,20,100);
    y=laguerre_eval(x,n);
    scf();
    plot(x,y,"b-")
    //
    n=5;
    m=1000000;
    x=distfun_exprnd(1,m,1);
    y=laguerre_eval(x,n);
    scf();
    histplot(linspace(1,40,40),y)
end
