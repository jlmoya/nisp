// Copyright (C) 2009-2010 - DIGITEO - Michael Baudin
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function varargout = nisp_expandvar ( varargin )
  // Expand variables so that they all have the same shape.
  //
  // Calling Sequence
  //   ovar1 = nisp_expandvar ( ivar1 )
  //   [ ovar1 , ovar2 ] = nisp_expandvar ( ivar1 , ivar2 )
  //   [ ovar1 , ovar2 , ovar3 ] = nisp_expandvar ( ivar1 , ivar2 , ivar3 )
  //   [ ovar1 , ovar2 , ovar3 , ovar4 ] = nisp_expandvar ( ivar1 , ivar2 , ivar3 , ivar4 )
  //
  // Parameters
  //   ivar1 : input variable #1
  //   ovar1 : output variable #1
  //
  // Description
  //   This function allows to expand input arguments of 
  //   computationnal functions. 
  //   If scalars are input, expand it to the size of other other variables.
  //   
  //   If matrices are input, all must have the same shape: if not, an error is generated.
  //
  // Examples
  //   // Expand ovar1 to [1 1 1]
  //   [ ovar1 , ovar2 ] = nisp_expandvar ( 1 , [2 3 4] )
  //
  //   // Expand ovar2 to [4 4 4]
  //   [ ovar1 , ovar2 ] = nisp_expandvar ( [1 2 3] , 4 )
  //
  //   // Expand ovar2 to [4 4 4]'
  //   [ ovar1 , ovar2 ] = nisp_expandvar ( [1 2 3]' , 4 )
  //
  // Authors
  //   Michael Baudin - 2009-2010 - DIGITEO

  [lhs,rhs]=argn()
  apifun_checkrhs ( "nisp_expandvar" , rhs , lhs )
  //
  // Check if there is one argument which is a matrix.
  // imat is the index of the input argument which is a matrix.
  istherematrix = %f
  imat = 0
  for ivar = 1 : rhs
    if ( size ( varargin(ivar) , "*" ) <> 1 ) then
      istherematrix = %t
      imat = ivar
      break
    end
  end
  // If there is no matrix, returns the output arguments as is.
  if ( ~istherematrix ) then
    for ovar = 1 : lhs
      varargout ( ovar ) = varargin ( ovar )
    end
    return
  end
  // If there is one matrix, get its size.
  nbrows = size ( varargin ( imat ) , "r" )
  nbcols = size ( varargin ( imat ) , "c" )
  // Check that all matrices have the same shape.
  for ivar = 1 : rhs
    nbi = size ( varargin ( ivar ) , "*" )
    if ( nbi <> 1 ) then
      nbrowsi = size ( varargin ( ivar ) , "r" )
      nbcolsi = size ( varargin ( ivar ) , "c" )
      if ( nbrowsi <> nbrows ) then
        errmsg = msprintf(gettext("%s: Expected %d rows in input argument #%d, but found %d rows instead."), "nisp_expandvar" , nbrows , ivar , nbrowsi );
        error(errmsg)
      end
      if ( nbcolsi <> nbcols ) then
        errmsg = msprintf(gettext("%s: Expected %d columns in input argument #%d, but found %d columns instead."), "nisp_expandvar" , nbcols , ivar , nbcolsi );
        error(errmsg)
      end
    end
  end
  // Expand all input arguments which are scalar up to this shape.
  for ivar = 1 : rhs
    if ( size ( varargin(ivar) , "*" ) == 1 ) then
      varargin ( ivar ) = varargin ( ivar ) * ones ( nbrows , nbcols )
    end
  end
  // Set all output variables
  for ovar = 1 : lhs
    varargout ( ovar ) = varargin ( ovar )
  end
endfunction

