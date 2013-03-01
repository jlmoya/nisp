// Copyright (C) 2013 - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

// Reference
// http://en.wikipedia.org/wiki/Legendre_polynomials

// legendre_norm : Compute Legendre L2 norm
// legendre_weight : Legendre weight function
// legendre_pdf : Legendre PDF
// legendre_eval : Evaluate Legendre polynomial
// legendre_poly : Create Legendre polynomial
// legendre_variance : Variance of Legendre polynomials

///////////////////////////////////
// Legendre weight function

function y=legendre_weight(x)
    // Legendre weight function
    //  
    // Calling Sequence
    // y=hermite_weight(x)
    //
    // Argument
    // x : a matrix of doubles
    // y : a matrix of doubles, the weight
    //
    // Description
    // Computes the Legendre weight function:
    //
    // <latex>
    // w(x)=1
    // </latex>
    //
    // for x in [-1,1], and zero otherwise.
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    y=zeros(x)
    i=find(x<=1&x>=-1)
    y(i)=1
endfunction

if (%f) then
    x=linspace(-2,2,1000);
    y=legendre_weight(x);
    h=scf();
    plot(x,y)
    xtitle("Legendre weight","x","w(x)")
    h.children.data_bounds(:,2)=[-0.1;1.1];

    v=intg(-1,1,legendre_weight)
    2
end

///////////////////////////////////
// Legendre distribution function

function y=legendre_pdf(x)
    // Legendre PDF
    //  
    // Calling Sequence
    // y=legendre_pdf(x)
    //
    // Argument
    // x : a matrix of doubles
    // y : a matrix of doubles, the weight
    //
    // Description
    // Computes the Legendre probability 
    // distribution function:
    //
    // <latex>
    // f(x)=1/2
    // </latex>
    //
    // for x in [-1,1], and zero otherwise.
    // Its integral is equal to 1.
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    y=zeros(x)
    i=find(x<=1&x>=-1)
    y(i)=0.5
endfunction

if (%f) then
    x=linspace(-2,2,1000);
    y=legendre_pdf(x);
    h=scf();
    plot(x,y)
    xtitle("Legendre distribution","x","f(x)")
    h.children.data_bounds(:,2)=[-0.1;0.6];
end

///////////////////////////////////
//
// Evaluate Legendre Polynomials
//

function y=legendre_eval(x,n)
    // Evaluate Legendre polynomial
    //  
    // Calling Sequence
    // y=legendre_eval(x,n)
    //
    // Argument
    // x : a matrix of doubles, in the interval [-1,1].
    // n : a 1-by-1 matrix of doubles, integer value, n>=0.
    // y : a matrix of doubles, the function value
    //
    // Description.
    // Evaluates a Legendre polynomial of degree n at point x.
    //
    // The first Legendre polynomials are
    // <latex>
    // \begin{eqnarray}
    // P_0(x)=1, \\
    // P_1(x)=x
    // \end{eqnarray}
    // </latex>
    // The remaining Legendre polynomials satisfy the recurrence:
    // <latex>
    // \begin{eqnarray}
    // (n+1) P_{n+1}(x) = (2n+1) x P_n(x) - n P_{n-1}(x),
    // \end{eqnarray}
    // </latex>
    // for n=1,2,....
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    apifun_checkrange("legendre_eval",x,"x",1,-1,1)
    apifun_checkgreq("legendre_eval",n,"n",2,0)
    apifun_checkflint("legendre_eval",n,"n",2)

    if (n==0) then
        y=ones(x)
    elseif (n==1) then
        y=x
    else
        // y(n-2)
        yn2=1
        // y(n-1)
        yn1=x
        for k=2:n
            y=((2*k-1)*x.*yn1-(k-1)*yn2)/k
            yn2=yn1
            yn1=y
        end
    end
endfunction

if (%f) then
    x=linspace(-1,1,100);
    y0=legendre_eval(x,0);
    y1=legendre_eval(x,1);
    y2=legendre_eval(x,2);
    y3=legendre_eval(x,3);
    h=scf();
    plot(x,y0,"r-")
    plot(x,y1,"g-")
    plot(x,y2,"b-")
    plot(x,y3,"c:")
    xtitle("Legendre Polynomials","x","Pn(x)")
    legend(["n=0","n=1","n=2","n=3"]);
    h.children.data_bounds(1:2,2)=[-1.05;1.05];
    h.children.children(4).children.thickness=3;
    h.children.children(5).children.thickness=2;
    h.children.children(5).children.line_style=5;
end

function y=legendre_poly(n)
    // Create Legendre polynomial
    //  
    // Calling Sequence
    // y=hermite_poly(n)
    //
    // Argument
    // n : a 1-by-1 matrix of doubles, integer value, n>=0.
    // y : a polynomial
    //
    // Description.
    // Create a Legendre polynomial of degree n at point x. 
    // To evaluate it, we can use the horner function, 
    // but legendre_eval might be faster and more accurate.
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    apifun_checkgreq("legendre_poly",n,"n",1,0)
    apifun_checkflint("legendre_poly",n,"n",1)

    if (n==0) then
        y=poly(1,"x","coeff")
    elseif (n==1) then
        y=poly([0 1],"x","coeff")
    else
        polyx=poly([0 1],"x","coeff")
        // y(n-2)
        yn2=poly(1,"x","coeff")
        // y(n-1)
        yn1=polyx
        for k=2:n
            y=((2*k-1)*polyx*yn1-(k-1)*yn2)/k
            yn2=yn1
            yn1=y
        end
    end
endfunction

if (%f) then
    for n=0:10
        y=legendre_poly(n);
        disp(y)
    end

    // Check the values.
    x=linspace(-1,1,10)';
    //
    y1=legendre_eval(x,0);
    L=legendre_poly(0);
    y2=horner(L,x);
    mprintf("n=0\n");
    disp([y1 y2])
    //
    y1=legendre_eval(x,1);
    L=legendre_poly(1);
    y2=horner(L,x);
    mprintf("n=1\n");
    disp([y1 y2])
    //
    y1=legendre_eval(x,4);
    L=legendre_poly(4);
    y2=horner(L,x);
    mprintf("n=4\n");
    disp([y1 y2])
end

///////////////////////////////////
//
// Check that int Pn(x)^2 w(x) dx=2/(2n+1)
// for w(x)=1
//

function y=legendre_norm(n)
    // Compute Legendre L2 norm
    //  
    // Calling Sequence
    // y=legendre_norm(n)
    //
    // Argument
    // n : a 1-by-1 matrix of doubles, integer value, n>=0.
    // y : a matrix of doubles, the norm
    //
    // Description.
    // Returns the integral:
    //
    // <latex>
    // int_{-1}^1 P_n(x)^2 w(x) dx
    // </latex>
    //
    // where Pn is Legendre polynomial.
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    apifun_checkgreq("legendre_norm",n,"n",1,0)
    apifun_checkflint("legendre_norm",n,"n",1)

    y=2/(2*n+1)
endfunction

if (%f) then
    function y=sqPw(x,n)
        y=legendre_eval(x,n)^2
    endfunction


    for n = 1:5
        [v,err]=intg(-1,1,list(sqPw,n));
        I=legendre_norm(n);
        disp([n,I,v])
    end

end

///////////////////////////////////
//
// Check that V(Pn(x))=1/(2n+1)
// for n>=1
//

function y=legendre_variance(n)
    // Variance of Legendre polynomials
    //  
    // Calling Sequence
    // y=hermite_variance(n)
    //
    // Argument
    // n : a 1-by-1 matrix of doubles, integer value, n>=0.
    // y : a matrix of doubles, the variance
    //
    // Description.
    // Compute the variance 
    //
    // <latex>
    // V(P_n(X))=\frac{1}{2n+1}
    // </latex>
    //
    // for n=0,1,2,..., where X is a uniform random variable 
    // in the interval [-1,1].
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    apifun_checkgreq("legendre_variance",n,"n",1,0)
    apifun_checkflint("legendre_variance",n,"n",1)

    if (n==0) then
        y=0
    else
        y=1 ./(2*n+1)
    end
endfunction

if (%f) then
    m=100000;
    for n=0:5
        mprintf("n=%d\n",n)
        x=distfun_unifrnd(-1,1,m,1);
        y=legendre_eval(x,n);
        mprintf("    Empirical Variance(Hen(X))=%f\n",variance(y))
        mprintf("    Exact Variance(Hen(X))=%f\n",legendre_variance(n))
    end
end
