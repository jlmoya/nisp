// Copyright (C) 2008-2009 - INRIA - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

//
// Un petit exemple, adapté du document de spécification
//
// "Spécifications scientifiques et informatiques : Chaos Polynomial"
// D-WP1/08/01/A 
// MARTINEZ JM. - CEA
//


mprintf("Test setrandvar_buildsample with ( name , np ) and with MonteCarlo\n");
nisp_initseed ( 0 );
mprintf("Creating setrandvar...\n");
srv = setrandvar_new ( );
mprintf("Creating 2 random variables...\n");
rv1 = randvar_new("Normale",1.0,0.5);
rv2 = randvar_new("Uniforme",1.0,2.5);
mprintf("Adding the 2 random variables to the set...\n")
setrandvar_addrandvar ( srv , rv1 );
setrandvar_addrandvar ( srv , rv2 );
mprintf("Building Monte-Carlo sampling with 1000 experiments...\n");
np = 1000;
name = "MonteCarlo";
setrandvar_buildsample ( srv , name , np );
sampling = setrandvar_getsample ( srv );
// Check sampling of random variable #1
m = mean(sampling(1:np,1));
mprintf("Mean of variable #1 : %f (expected : 1.0)\n", m);
// Check sampling of random variable #2
m = mean(sampling(1:np,2));
mprintf("Mean of variable #2 : %f (expected : 1.75)\n", m);
setrandvar_destroy(srv);
randvar_destroy(rv1);
randvar_destroy(rv2);
//
// Load this script into the editor
//
filename = 'demo_setrandvar1.sce';
dname = get_absolute_file_path(filename);
editor ( dname + filename );

