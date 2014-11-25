// Copyright (C) 2013 - 2014 - Michael Baudin
// Copyright (C) 2011 - DIGITEO - Michael Baudin
// Copyright (C) 2011 - CEA - Jean-Marc Martinez
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html


// Compute confidence interval for sensitivity indices by Sobol, Ishigami, Homma.
function [ smin , smax ] = nisp_sobolsaInterval ( s, nx, n, c )
    //
    // Bibliography
    // GdR Ondes & Mascot Num, "Analyse de sensibilite globale par decomposition de la variance", jean-marc.martinez@cea.fr, 13 janvier 2011, Institut Henri Poincare

    function [rhomin,rhomax] = nisp_cicorrcoef(rho,n,c)
        // Computes a confidence interval at level 1-c for the correlation 
        // coefficient rho, computed with n samples.
        q = c/2
        x=distfun_norminv(q,0,1,%f)
        sigma = x/sqrt(n-3.)
        // Apply the Fisher transformation
        // z = 0.5 * log( (1 + rho) / (1 - rho) );
        // The following is more accurate for small rho.
        z = 0.5 * (log1p(rho)-log1p(-rho));
        // Then z is Normal with variance sigma.
        zmin = z - sigma
        zmax = z + sigma
        // tanh is the inverse of 0.5*log((1+rho)/(1-rho))
        rhomin = tanh(zmin)
        rhomax = tanh(zmax)
    endfunction

    ny=size(s,"c")
    for i = 1 : nx
        for j=1:ny
            [rhomin,rhomax] = nisp_cicorrcoef(s(i,j),n,c)
            smin(i,j) = rhomin
            smax(i,j) = rhomax
        end
    end
endfunction

