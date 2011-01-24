// ====================================================================
// Copyright INRIA 2008-2009
// Michael Baudin
// This file is released into the public domain
// ====================================================================
//
// builder.sce --
//   Builder for the NISP Scilab Toolbox
//
mode(-1);
lines(0);
// Uncomment to make a Debug version
//setenv("DEBUG_SCILAB_DYNAMIC_LINK","YES")
try
 getversion("scilab");
catch
 error(gettext("Scilab 5.0 or more is required."));  
end
// ====================================================================
if ~with_module("development_tools") then
  error(msprintf(gettext("%s module not installed."),"development_tools"));
end
// ====================================================================
TOOLBOX_NAME = "NISP";
TOOLBOX_TITLE = "NISP";
// ====================================================================
toolbox_dir = get_absolute_file_path("builder.sce");
tbx_builder_src(toolbox_dir);
tbx_builder_gateway(toolbox_dir);
tbx_builder_macros(toolbox_dir);
tbx_builder_help(toolbox_dir);
tbx_build_loader(TOOLBOX_NAME , toolbox_dir);
tbx_build_cleaner(TOOLBOX_NAME, toolbox_dir);
clear toolbox_dir TOOLBOX_NAME TOOLBOX_TITLE;
// ====================================================================

