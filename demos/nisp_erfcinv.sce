//
// This help file was automatically generated from nisp_erfcinv.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of nisp_erfcinv.sci
//

// This implementation is accurate, even if x is small:
nisp_erfcinv ( 10^-20 )
expected = 6.6015806223551425615163916324187
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "nisp_erfcinv.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
