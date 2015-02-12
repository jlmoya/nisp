// Copyright (C) 2013-2015 - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

function y=nisp_laguerrevariance(n)
    // Variance of Laguerre polynomials
    //  
    // Calling Sequence
    // y=nisp_laguerrevariance(n)
    //
    // Parameters
    // n : a 1-by-1 matrix of doubles, integer value, n>=0.
    // y : a matrix of doubles, the variance
    //
    // Description
    // Compute the variance 
    //
    // <latex>
    // V(L_n(X))=1
    // </latex>
    //
    // for n=0,1,2,..., where X is a standard exponential random variable.
    //
    // Examples
    //    // Check that V(Ln(x))=1
    //    // for n>=1
    //    m=1000000;
    //    for n=0:5
    //        mprintf("n=%d\n",n)
    //        x=distfun_exprnd(1,m,1);
    //        y=nisp_laguerreeval(x,n);
    //        mprintf("    Empirical Variance(Ln(X))=%f\n",variance(y))
    //        mprintf("    Exact Variance(Ln(X))=%f\n",nisp_laguerrevariance(n))
    //    end
    //    // Check the variance for n=5
    //    n=5;
    //    m=100000;
    //    R=[];
    //    for i=1:200
    //        x=distfun_exprnd(1,m,1);
    //        y=nisp_laguerreeval(x,n);
    //        R(i)=variance(y);
    //    end
    //    scf();
    //    histplot(linspace(0.1,2,30),R);
    //
    //    // Print the histograms of L(X)
    //    m=100000;
    //    X = distfun_exprnd(1,m,1);
    //    k=1;
    //    scf();
    //    for n=0:5
    //        y=nisp_laguerreeval(X,n);
    //        v=perctl(y,1);
    //        xmin=v(1);
    //        v=perctl(y,99);
    //        xmax=v(1);
    //        subplot(2,3,k);
    //        if (n==0) then
    //            histplot(20,y);
    //        else
    //            histplot(linspace(xmin,xmax,20),y);
    //        end
    //        str=msprintf("n=%d",n);
    //        xtitle(str,"L(X)","Frequency");
    //        k=k+1;
    //        //
    //        m=mean(y);
    //        v=variance(y);
    //        disp([n,m,v,nisp_laguerrevariance(n)])
    //    end
    //
    // Authors
    // Copyright (C) 2013-2015 - Michael Baudin

    apifun_checkgreq("nisp_laguerrevariance",n,"n",1,0)
    apifun_checkflint("nisp_laguerrevariance",n,"n",1)

    if (n==0) then
        y=0
    else
        y=1
    end
endfunction
