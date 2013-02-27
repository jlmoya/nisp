// Copyright (C) 2013 - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

// Reference
// "Polynômes de chaos", Jean-Marc Martinez
// Decompose the function 
//
// Y=g(X) 
//
// where X is a random variable into:
// Y=a0*P0(x)+a1*P1(x)+...+ad*Pd(x)
//
// where Pi are orthogonal polynomials.


function y=pc_integralNumerator(x,myfunction,i,pctype)
    // Evaluates the numerator integral for 1D PC decomposition
    // on orthogonal polynomials:
    // returns g(x) P(x) w(x)
    // where :
    // g is the function of the random variable to decompose
    // P is the orthogonal polynomial
    // w is the weight corresponding to the orthogonal polynomial
    if (pctype=="hermite") then
        Px = hermite_eval(x,i)
        wx = hermite_weight(x,i)
    elseif (pctype=="legendre")
        Px = legendre_eval(x,i)
        wx = legendre_weight(x,i)
    elseif (pctype=="laguerre")
        Px = laguerre_eval(x,i)
        wx = laguerre_weight(x,i)
    else
        error(msprintf(gettext("%s: Unknown orthogonal polynomial: %s"),..
        "integralNumeratorForPC",pctype))
    end
    gx = myfunction(x)
    y = Px*gx*wx
endfunction

function y=pc_eval(x,a,pctype)
    // Evaluates the PC decomposition at point x.
    d=size(a,"*")-1
    y=0
    for i=1:d+1
        if (pctype=="hermite") then
            Px = hermite_eval(x,i-1)
        elseif (pctype=="legendre")
            Px = legendre_eval(x,i-1)
        elseif (pctype=="laguerre")
            Px = laguerre_eval(x,i-1)
        else
            error(msprintf(gettext("%s: Unknown orthogonal polynomial: %s"),..
            "integralNumeratorForPC",pctype))
        end
        y=y+a(i)*Px
    end
endfunction

if (%f) then

    function y=myg(x)
        y=exp(x)
    endfunction

    // Suppose that X is uniform in [-1,1] > Legendre polynomials
    d=7;
    for i=1:d+1
        numerator=intg(-1,1,list(pc_integralNumerator,myg,i-1,"hermite"));
        if (pctype=="hermite") then
            PNorm = hermite_norm(i-1)
        elseif (pctype=="legendre")
            PNorm = legendre_norm(i-1)
        elseif (pctype=="laguerre")
            PNorm = laguerre_norm(i-1)
        else
            error(msprintf(gettext("%s: Unknown orthogonal polynomial: %s"),..
            "integralNumeratorForPC",pctype))
        end
        a(i)=numerator/PNorm
    end

    myg(0.5)
    evalPCLegendre(0.5,a)

    // Show a degree 7 PC
    x=linspace(-1,1,100);
    y0=evalPCLegendre(x,a(1));
    y1=evalPCLegendre(x,a(1:2));
    y2=evalPCLegendre(x,a(1:3));
    y3=evalPCLegendre(x,a(1:4));
    y5=evalPCLegendre(x,a(1:6));
    y7=evalPCLegendre(x,a(1:8));
    scf();
    // d=0
    subplot(2,2,1)
    plot(x,myg(x),"r-")
    plot(x,y0,"b-")
    xtitle("Legendre PC - d=0","x","");
    legend(["g(x)","d=0"]);
    // d=1
    subplot(2,2,2)
    plot(x,myg(x),"r-")
    plot(x,y1,"b-")
    xtitle("Legendre PC - d=1","x","");
    legend(["g(x)","d=1"]);
    // d=2
    subplot(2,2,3)
    plot(x,myg(x),"r-")
    plot(x,y2,"b-")
    xtitle("Legendre PC - d=2","x","");
    legend(["g(x)","d=2"]);
    // d=3
    subplot(2,2,4)
    plot(x,myg(x),"r-")
    plot(x,y3,"b-")
    xtitle("Legendre PC - d=3","x","");
    legend(["g(x)","d=3"]);
    //
    // Evaluate the mean, the variance
    x=grand(1000000,1,"unf",-1,1);
    y=myg(x);
    // Mean
    disp(mean(y)) // 1.1750574
    mupc=a(1)
    disp(a(1))    // 1.1752012
    // Variance
    disp(variance(y)) // 0.4319607
    sigmapc=sqrt(sum(a(2:8).^2 .*LegendreNorm(1:7)))
    sigmapc^2 // 0.8646647 (Does not work = x2 coeff !!!)

    //////////////////////////////////
    // Check orthogonality
    function y=orthocheck(x,i,j)
        Pi = LegendrePoly(i)
        Pix = horner(Pi,x)
        Pj = LegendrePoly(j)
        Pjx = horner(Pj,x)/sqrt(LegendreNorm(j))
        y=Pix*Pjx
    endfunction

    intg(-1,1,list(orthocheck,0,0))
    intg(-1,1,list(orthocheck,0,1))
    intg(-1,1,list(orthocheck,0,2))
    intg(-1,1,list(orthocheck,0,3))
    intg(-1,1,list(orthocheck,0,4))

    intg(-1,1,list(orthocheck,1,1))
    intg(-1,1,list(orthocheck,1,2))
    intg(-1,1,list(orthocheck,1,3))
    intg(-1,1,list(orthocheck,1,4))

    intg(-1,1,list(orthocheck,2,1))
    intg(-1,1,list(orthocheck,2,2))
    intg(-1,1,list(orthocheck,2,3))
    intg(-1,1,list(orthocheck,2,4))

end
