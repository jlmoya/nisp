//
// This help file was automatically generated from nisp_sum.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of nisp_sum.sci
//

x = [1 2 3 4];
a = [5 6 7 8 9]';
y = nisp_sum (x,a)
expected = 79
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "nisp_sum.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
