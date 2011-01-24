// Scilab ( http://www.scilab.org/ ) - This file is part of Scilab
// Copyright (C) 2009 - DIGITEO - Pierre MARECHAL <pierre.marechal@scilab.org>
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt


mode(-1);
lines(0);

try
	getversion('scilab');
catch
	error(gettext("Scilab 5.1 or more is required."));  
end

// ====================================================================

if ~with_module('development_tools') then
  error(msprintf(gettext('%s module not installed."),'development_tools'));
end

// ====================================================================

NISP_library_dir = get_absolute_file_path("builder_NISP_library.sce");
tbx_builder_src(NISP_library_dir);

clear NISP_library_dir tbx_builder_src;
