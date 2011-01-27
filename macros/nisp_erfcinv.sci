// Copyright (C) 2011 - INRIA - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html



function y = nisp_erfcinv ( x )
  // Computes the inverse erfc function.
  //
  // Calling Sequence
  //   y = nisp_erfcinv ( x )
  //
  // Parameters
  // x: a matrix of doubles
  // y: a matrix of doubles
  //
  // Description
  //   This function computes the inverse of the erfc function.
  //
  // Examples
  // // This implementation is accurate, even if x is small:
  // nisp_erfcinv ( 10^-20 ) 
  // expected = 6.6015806223551425615163916324187
  //
  // Authors
  // Copyright (C) 2008-2011 - INRIA - Michael Baudin
  //
  // Bibliography
  // Dider Pelat, "Bases et méthodes pour le traitement de données", section 8.2.8, "Loi log-normale".
  // Wikipedia, Lognormal probability distribution function, http://en.wikipedia.org/wiki/File:Lognormal_distribution_PDF.png
  // Wikipedia, Lognormal cumulated distribution function, http://en.wikipedia.org/wiki/File:Lognormal_distribution_CDF.png

  y = -cdfnor("X",0,1,x/2,1-x/2)/sqrt(2)
endfunction

