// Copyright (C) 2009 - CEA - Jean-Marc Martinez
// Copyright (C) 2010 - 2011 - INRIA - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html



function exact = nisp_productsa ( mu1 , sigma1 , mu2 , sigma2 )
  // Exact sensitivity analysis for the Product function
  //
  // Calling Sequence
  //   exact = nisp_productsa ( )
  //
  // Parameters
  // mu1 : a 1-by-1 matrix of doubles, the mean of X1
  // sigma1 : a 1-by-1 matrix of doubles, the standard deviation of X1
  // mu2 : a 1-by-1 matrix of doubles, the mean of X2
  // sigma2 : a 1-by-1 matrix of doubles, the standard deviation of X2
  // exact: a struct with the following fields: expectation, var, S1, S2, S12, ST1, ST2.
  //
  // Description
  //   This function returns exact sensitivity indices of the Product function.
  // We consider two random variables:
  // * a normal random variable with mean mu1 and standard deviation sigma1.
  // * a normal random variable with mean mu2 and standard deviation sigma2.
  //
  // Examples
  // mu1 = 1.5;
  // sigma1 = 0.5;
  // mu2 = 3.5;
  // sigma2 = 2.5;
  // exact = nisp_productsa ( mu1 , sigma1 , mu2 , sigma2 )
  //
  // Authors
  // Copyright (C) 2008-2011 - INRIA - Michael Baudin
  // Copyright (C) 2009 - CEA - Jean-Marc Martinez
  //
  // Bibliography
  // "Sensitivity analysis in practice", Saltelli, Tarantolla, Compolongo, Ratto, Wiley, 2004
  // "An importance quantification technique in uncertainty analysis for computer models", Ishigami, Homma, 1990, Proceedings of the ISUMA'90. First international symposium on uncertainty modelling and Analysis, University of Maryland, USA, pp. 398-403.

    exact.expectation = mu1*mu2;
    exact.var = mu2^2*sigma1^2 + mu1^2*sigma2^2 + sigma1^2*sigma2^2;
    exact.S1 = ( mu2^2*sigma1^2 ) / exact.var;
    exact.S2 = ( mu1^2*sigma2^2 ) / exact.var;
    exact.S12 = ( sigma1^2 * sigma2^2 ) / exact.var;
    exact.ST1 = exact.S1 + exact.S12;
    exact.ST2 = exact.S2 + exact.S12;
endfunction

