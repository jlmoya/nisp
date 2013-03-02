// Copyright (C) 2013 - Michael Baudin
//
// This file must be used under the terms of the 
// GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

// Reference
// http://en.wikipedia.org/wiki/Gaussian_integral
// http://en.wikipedia.org/wiki/Hermite_polynomials


// hermite_norm : Compute Hermite L2 norm
// hermite_weight : Gaussian weight function
// hermite_pdf : Gaussian PDF
// hermite_eval : Evaluate Hermite polynomial
// hermite_poly : Create Hermite polynomial
// hermite_variance : Variance of Hermite polynomials
    
///////////////////////////////////
// Gaussian weight function

function y=hermite_weight(x)
    // Gaussian weight function
    //  
    // Calling Sequence
    // y=hermite_weight(x)
    //
    // Argument
    // x : a matrix of doubles
    // y : a matrix of doubles, the weight
    //
    // Description
    // Computes the Gaussian weight function:
    //
    // <latex>
    // w(x)=\exp\left(-\frac{x^2}{2}\right)
    // </latex>
    //
    // for any real value x.
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    y=exp(-0.5*x.^2)
endfunction

if (%f) then
    x=linspace(-4,4,1000);
    y=hermite_weight(x);
    scf();
    plot(x,y)
    xtitle("Gaussian weight","x","w(x)")

    v=intg(-10,10,hermite_weight)
    sqrt(2*%pi)
end

///////////////////////////////////
// Gaussian distribution function

function y=hermite_pdf(x)
    // Gaussian PDF
    //  
    // Calling Sequence
    // y=hermite_pdf(x)
    //
    // Argument
    // x : a matrix of doubles
    // y : a matrix of doubles, the weight
    //
    // Description
    // Computes the Gaussian probability 
    // distribution function:
    //
    // <latex>
    // f(x)=\frac{1}{\sqrt{2\pi}} \exp\left(-\frac{x^2}{2}\right)
    // </latex>
    //
    // for any real value x.
    // Its integral is equal to 1.
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    y=exp(-0.5*x.^2)/sqrt(2*%pi)
endfunction

if (%f) then
    x=linspace(-4,4,1000);
    y=hermite_pdf(x);
    scf();
    plot(x,y)
    xtitle("Gaussian distribution","x","f(x)")
end

///////////////////////////////////

if (%f) then
    //
    // Check that x has a finite L2w(R) norm.
    //
    function y=Hermite1W(x)
        // The function x^2 w(x).
        y=x.^2 .*exp(-0.5*x.^2)
    endfunction

    x=linspace(-4,4,1000);
    y=Hermite1W(x);
    scf();
    plot(x,y)
    xtitle("","x","$x^2w(x)$")

    [v,err]=intg(-10,10,Hermite1W)
    sqrt(2*%pi)
end

if (%f) then
    //
    // Check that x^n has a finite L2w(R) norm.
    //
    function y=HermiteNW(x,n)
        // The function x^n w(x)
        y=x.^n .*exp(-0.5*x.^2)
    endfunction

    I0=intg(-10,10,list(HermiteNW,0))
    //
    I2=intg(-10,10,list(HermiteNW,2))
    1*I0
    //
    I4=intg(-10,10,list(HermiteNW,4))
    1*3*I0
    //
    I6=intg(-10,10,list(HermiteNW,6))
    1*3*5*I0
    //
    // For odd n:
    x=linspace(-4,4,1000);
    y=HermiteNW(x,3);
    scf();
    plot(x,y)
    xtitle("","x","$x^3w(x)$")
end

///////////////////////////////////

if (%f) then
    // Prove that x^2-1 has a finite L2w(R) integral
    function y=Hermite2W(x)
        // The function (x^2-1)^2w(x)
        y=(x.^2-1).^2 .*exp(-0.5*x.^2)
    endfunction

    x=linspace(-4,4,1000);
    y=Hermite2W(x);
    scf();
    plot(x,y)
    xtitle("","x","$(x^2-1)^2w(x)$")

    [v,err]=intg(-10,10,Hermite2W)
    sqrt(2*%pi)*2
end

///////////////////////////////////
//
// Evaluate Hermite Polynomials
//

function y=hermite_eval(x,n)
    // Evaluate Hermite polynomial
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
    // Evaluates a Hermite polynomial of degree n at point x.
    //
    // The first Hermite polynomials are
    // <latex>
    // \begin{eqnarray}
    // He_0(x)=1, \\
    // He_1(x)=x
    // \end{eqnarray}
    // </latex>
    // The remaining Hermite polynomials satisfy the recurrence:
    // <latex>
    // \begin{eqnarray}
    // He_{n+1}(x) = xHe_n(x) - nHe_{n-1}(x),
    // \end{eqnarray}
    // </latex>
    // for n=1,2,...
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    apifun_checkgreq("hermite_eval",n,"n",2,0)
    apifun_checkflint("hermite_eval",n,"n",2)

    if (n==0) then
        nrows=size(x,"r")
        y=ones(nrows,1)
    elseif (n==1) then
        y=x
    else
        // y(n-2)
        yn2=1
        // y(n-1)
        yn1=x
        for k=2:n
            y=x.*yn1-(k-1)*yn2
            yn2=yn1
            yn1=y
        end
    end
endfunction

if (%f) then
    x=linspace(-3,3,100);
    y0=hermite_eval(x,0);
    y1=hermite_eval(x,1);
    y2=hermite_eval(x,2);
    y3=hermite_eval(x,3);
    h=scf();
    plot(x,y0,"r-")
    plot(x,y1,"g-")
    plot(x,y2,"b-")
    plot(x,y3,"c:")
    xtitle("Hermite Polynomials","x","He(x)")
    legend(["n=0","n=1","n=2","n=3"]);
    h.children.data_bounds(1:2,2)=[-5;5];
    h.children.children(4).children.thickness=3;
    h.children.children(5).children.thickness=2;
    h.children.children(5).children.line_style=5;
end

///////////////////////////////////
//
// Create Hermite Polynomials
//

function y=hermite_poly(n)
    // Create Hermite polynomial
    //  
    // Calling Sequence
    // y=hermite_poly(n)
    //
    // Argument
    // n : a 1-by-1 matrix of doubles, integer value, n>=0.
    // y : a polynomial
    //
    // Description.
    // Create a Hermite polynomial of degree n at point x. 
    // To evaluate it, we can use the horner function, 
    // but hermite_eval might be faster and more accurate.
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    apifun_checkgreq("hermite_poly",n,"n",1,0)
    apifun_checkflint("hermite_poly",n,"n",1)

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
            y=polyx*yn1-(k-1)*yn2
            yn2=yn1
            yn1=y
        end
    end
endfunction

if (%f) then
    for n=0:10
        y=hermite_poly(n);
        disp(y)
    end
end

///////////////////////////////////
//
// Check that int Hn(x)^2 w(x) dx=sqrt(2pi) n!
// for w(x)=exp(-x^2/2)
//

function y=hermite_norm(n)
    // Compute Hermite L2 norm
    //  
    // Calling Sequence
    // y=hermite_norm(n)
    //
    // Argument
    // n : a 1-by-1 matrix of doubles, integer value, n>=0.
    // y : a matrix of doubles, the norm
    //
    // Description.
    // Compute the integral 
    //
    // <latex>
    // \int_{-\infty}^{\infty} He_n(x)^2 w(x) dx
    // </latex>
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    apifun_checkgreq("hermite_norm",n,"n",1,0)
    apifun_checkflint("hermite_norm",n,"n",1)

    y=sqrt(2*%pi)*factorial(n)
endfunction

if (%f) then
    function y=sqHew(x,n)
        y=hermite_eval(x,n)^2*exp(-x^2/2)
    endfunction

    for n = 1:5
        [v,err]=intg(-10,10,list(sqHew,n));
        disp([n,hermite_norm(n),v])
    end
end

///////////////////////////////////
//
// Check that int Hn(x) w(x) dx=0
// for n>=1
//
if (%f) then
    function y=myf(x,n)
        Hx=hermite_eval(x,n)
        wx=hermite_pdf(x)
        y=Hx*wx
    endfunction
    scf();
    k=1;
    for n=0:5
        x=linspace(-10,10,100);
        y=[];
        for i=1:100
            y(i)=myf(x(i),n);
        end
        subplot(2,3,k);
        plot(x,y,"r-");
        str=msprintf("n=%d",n);
        xtitle(str,"x","He(x)w(x)");
        k=k+1;
    end
    //
    atol=1.e-4;
    for n=1:10
        v=intg(-20,20,list(myf,n),atol);
        disp([n,v])
    end
end

///////////////////////////////////
//
// Check that E(Hn(X))=1 if n=0, 
// and E(Hn(X))=0, for n>0.
//
if (%f) then
    N=10000;
    X = distfun_normrnd(0,1,N,1);
    n=2;
    Hx=hermite_eval(X,n);
    scf();
    histplot(linspace(-1,6,20),Hx);
    xtitle("N=10000, n=2","He(X)","Frequency");
    //
    n=3;
    Hx=hermite_eval(X,n);
    scf();
    histplot(linspace(-10,10,20),Hx);
    xtitle("N=10000, n=3","He(X)","Frequency");

    //
    N=100000;
    X = distfun_normrnd(0,1,N,1);
    k=1;
    scf();
    for n=0:5
        Hx=hermite_eval(X,n);
        v=perctl(Hx,1);
        xmin=v(1);
        v=perctl(Hx,99);
        xmax=v(1);
        subplot(2,3,k);
        if (n==0) then
            histplot(20,Hx);
        else
            histplot(linspace(xmin,xmax,20),Hx);
        end
        str=msprintf("n=%d",n);
        xtitle(str,"He(X)","Frequency");
        k=k+1;
        //
        m=mean(Hx);
        v=variance(Hx);
        disp([n,m,v,factorial(n)])
    end
end

///////////////////////////////////
//
// Check that int Hn(x)^2 w(x) dx=sqrt(2pi) n!
// for w(x)=exp(-x^2/2)
//

function y=hermite_norm(n)
    // Compute Hermite L2 norm
    //  
    // Calling Sequence
    // y=hermite_norm(n)
    //
    // Argument
    // n : a 1-by-1 matrix of doubles, integer value, n>=0.
    // y : a matrix of doubles, the norm
    //
    // Description.
    // Compute the integral 
    //
    // <latex>
    // \int_{-\infty}^{\infty} He_n(x)^2 w(x) dx
    // </latex>
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    apifun_checkgreq("hermite_norm",n,"n",1,0)
    apifun_checkflint("hermite_norm",n,"n",1)

    y=sqrt(2*%pi)*factorial(n)
endfunction

if (%f) then
    function y=sqHew(x,n)
        y=hermite_eval(x,n)^2*hermite_weight(x)
    endfunction

    for n = 1:5
        [v,err]=intg(-10,10,list(sqHew,n));
        disp([n,hermite_norm(n),v])
    end
end

///////////////////////////////////
//
// Check that V(Hn(x))=n!
// for n>=1
//

function y=hermite_variance(n)
    // Variance of Hermite polynomials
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
    // V(He_n(X))=n!
    // </latex>
    //
    // where X is a standard normal random variable.
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin

    apifun_checkgreq("hermite_variance",n,"n",1,0)
    apifun_checkflint("hermite_variance",n,"n",1)

    if (n==0) then
        y=0
    else
        y=factorial(n)
    end
endfunction

if (%f) then
    m=100000;
    for n=0:5
        mprintf("n=%d\n",n)
        x=distfun_normrnd(0,1,m,1);
        y=hermite_eval(x,n);
        mprintf("    Empirical Variance(Hen(X))=%f\n",variance(y))
        mprintf("    Exact Variance(Hen(X))=%f\n",hermite_variance(n))
    end
end

if (%f) then
    //
    // Some Hermite polynomials
    //
    for i=0:9
        P=hermite_poly(i);
        c=coeff(P);
        mprintf("%d&",i)
        for j=1:i+1
            if (c(j)==0) then
                mprintf("&")
            else
                mprintf("%d&",c(j))
            end
        end
        for j=i+2:9
            mprintf("&")
        end
        mprintf("\\\\\n")
    end
end
