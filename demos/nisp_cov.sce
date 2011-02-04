//
// This help file was automatically generated from nisp_cov.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of nisp_cov.sci
//

x = [1;2];
y = [3;4];
C = nisp_cov (x,y)
expected = [0.5,0.5;0.5,0.5]
halt()   // Press return to continue
 
x = [230;181;165;150;97;192;181;189;172;170];
y = [125;99;97;115;120;100;80;90;95;125];
expected = [1152.4556,-88.911111;-88.911111,244.26667]
C = nisp_cov (x,y)
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "nisp_cov.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
