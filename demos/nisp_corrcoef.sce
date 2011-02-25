//
// This help file was automatically generated from nisp_corrcoef.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of nisp_corrcoef.sci
//

// "Introduction to probability and statistics for
// engineers and scientists."
// Sheldon Ross
// Chapter 2 Descriptive statistics
// Example 2.6a
x = [24.2;22.7;30.5;28.6;25.5;32;28.6;26.5;25.3;26;24.4;24.8;20.6;..
25.1;21.4;23.7;23.9;25.2;27.4;28.3;28.8;26.6];
y = [25;31;36;33;19;24;27;25;16;14;22;23;20;25;25;23;27;30;33;32;35;24];
expected = 0.4189
r = nisp_corrcoef ( x , y )
// Draw the scatter plot
scf();
plot(x,y,"bo")
halt()   // Press return to continue
 
// "Introduction to probability and statistics for
// engineers and scientists."
// Sheldon Ross
// Chapter 2 Descriptive statistics
// Example 2.6b
x = [12 16 13 18 19 12 18 19 12 14];
y = [73 67 74 63 73 84 60 62 76 71];
r = nisp_corrcoef ( x , y )
expected = -0.7638
halt()   // Press return to continue
 
// For properly chosen data, the linear correlation
// coefficient can be close to zero.
n = 1000;
x = linspace(-%pi/2,3*%pi/2,n);
y = sin(x)+grand(1,n,"nor",0,0.5);
r = nisp_corrcoef ( x , y )
// This does not imply that there is no dependency
// between the variables
scf();
plot(x,y,"bo")
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "nisp_corrcoef.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
