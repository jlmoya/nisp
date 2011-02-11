//
// This help file was automatically generated from nisp_ishigami.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of nisp_ishigami.sci
//

a=7.;
b=0.1;
np = 10;
x = grand(np,3,"def")*2*%pi - %pi;
y = nisp_ishigami ( x , a , b )
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "nisp_ishigami.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
