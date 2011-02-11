//
// This help file was automatically generated from nisp_ishigamisa.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of nisp_ishigamisa.sci
//

a=7.;
b=0.1;
exact = nisp_ishigamisa ( a , b )
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "nisp_ishigamisa.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
