// Copyright (C) 2016 - Michael Baudin
// Copyright (C) 2011 - INRIA - Michael Baudin
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function path = nisp_getpath (  )
    // Returns the path to the current module.
    // 
    // Calling Sequence
    //   path = nisp_getpath (  )
    //
    // Parameters
    //   path : a 1-by-1 matrix of strings, the path to the current module.
    //
    // Examples
    //   path = nisp_getpath (  )
    //   // See the provided documents in the doc directory.
    //   ls(fullfile(path,"doc"))
    //
    // Authors
    // Copyright (C) 2016 - Michael Baudin
    // Copyright (C) 2011 - INRIA - Michael Baudin

    [lhs, rhs] = argn()
    apifun_checkrhs ( "nisp_getpath" , rhs , 0 )
    apifun_checklhs ( "nisp_getpath" , lhs , 1 )
    
    path = get_function_path("nisp_getpath")
    path = fullpath(fullfile(fileparts(path),".."))
endfunction

