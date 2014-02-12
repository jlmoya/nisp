// Copyright (C) 2013 - Michael Baudin
// Copyright (C) 2011 - DIGITEO - Michael Baudin
// Copyright (C) 2011 - CEA - Jean-Marc Martinez
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html


// Compute confidence interval for sensitivity indices by Sobol, Ishigami, Homma.
function [ smin , smax ] = nisp_sobolsaInterval ( s, nx, n, c )

    p = 1-c/2
    q = c/2
    x=distfun_norminv(q,0,1,%f)
    sigma = x/sqrt(n-3.)
    for i = 1 : nx
        z = 0.5 * log( (1 + s(i)) / (1 - s(i)) );
        zmin = z - sigma
        zmax = z + sigma
        smin(i) = tanh(zmin)
        smax(i) = tanh(zmax)
    end
endfunction

