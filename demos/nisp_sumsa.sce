//
// This help file was automatically generated from nisp_sumsa.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of nisp_sumsa.sci
//

mu=[0 0 0 0]';
sigma=[1 2 3 4]';
a = [1 1 1 1 0]'
exact = nisp_sumsa ( x , a , mu , sigma )
halt()   // Press return to continue
 
mu=[1 2 3 4]';
sigma=[5 6 7 8]';
a = [1 2 3 4 5]';
exact = nisp_sumsa ( x , a , mu , sigma )
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "nisp_sumsa.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
