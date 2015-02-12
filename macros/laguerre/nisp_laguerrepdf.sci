// Copyright (C) 2013-2015 - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html


function y=nisp_laguerrepdf(x)
    // Laguerre PDF
    //  
    // Calling Sequence
    // y=nisp_laguerrepdf(x)
    //
    // Parameters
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
    // Examples
    // x=linspace(0,4,1000);
    // y=nisp_laguerrepdf(x);
    // scf();
    // plot(x,y)
    // xtitle("Laguerre distribution","x","f(x)")
    //
    // Authors
    // Copyright (C) 2013-2015 - Michael Baudin

    apifun_checkgreq("nisp_laguerrepdf",x,"x",1,0)
    y=exp(-x)
endfunction

