// Copyright (C) 2013-2015 - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

function y=nisp_laguerrenorm(n)
    // Compute Laguerre L2 norm
    //  
    // Calling Sequence
    // y=nisp_laguerrenorm(n)
    //
    // Parameters
    // n : a 1-by-1 matrix of doubles, integer value, n>=0.
    // y : a matrix of doubles, the norm
    //
    // Description
    // Returns the integral:
    //
    // <latex>
    // \int_{0}^{\infty} L_n(x)^2 w(x) dx
    // </latex>
    //
    // where Ln is Laguerre polynomial and w is the Laguerre weight.
    //
    // Examples
    //    // Check that int Ln(x)^2 w(x) dx=1
    //    // for w(x)=exp(-x)
    //    function y=sqLw(x,n)
    //        w=nisp_laguerreweight(x)
    //        Px=nisp_laguerreeval(x,n)
    //        y=Px^2*w
    //    endfunction
    //
    //    for n = 1:5
    //        [v,err]=intg(0,100,list(sqLw,n));
    //        I=nisp_laguerrenorm(n);
    //        disp([n,I,v])
    //    end
    //
    // Authors
    // Copyright (C) 2013 - 2015 - Michael Baudin

    apifun_checkgreq("nisp_laguerrenorm",n,"n",1,0)
    apifun_checkflint("nisp_laguerrenorm",n,"n",1)

    y=1
endfunction
