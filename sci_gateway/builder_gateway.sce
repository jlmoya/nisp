// Copyright (C) 2009 - INRIA - Michael Baudin
// Copyright (C) 2010 - DIGITEO - Michael Baudin
//
// builder_gateway.sce --
//   Builder for the Nisp Scilab Toolbox
//
sci_gateway_dir = get_absolute_file_path("builder_gateway.sce");
tbx_builder_gateway_lang("cpp" , sci_gateway_dir);
tbx_build_gateway_loader(["cpp"] , sci_gateway_dir);
tbx_build_gateway_clean(["cpp"], sci_gateway_dir);
clear tbx_builder_gateway_lang tbx_build_gateway_loader;
clear sci_gateway_dir;

