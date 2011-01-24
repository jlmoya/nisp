
// Copyright (C) 2008 - INRIA - Michael Baudin
// Copyright (C) 2009 - Digiteo - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

extern "C" {
#include "stack-c.h" 
#include "Scierror.h"
#include "localization.h"
#include "gw_nisp.h"
}


/* ==================================================================== */

#include "nisp_gwsupport.hxx" 
#include "nisp_PolynomialChaos_map.hxx" 


/* ==================================================================== */
// 
// polychaos_save ( token , file )
//   Saves the polynomial chaos in file
//
int sci_polychaos_save (char *fname)
{
	int token;
	PolynomialChaos * pc = NULL;
	char * file = NULL;

	CheckRhs(2,2) ;
	CheckLhs(0,1) ;
	nisp_gettoken ( fname , 1 , &token );
	nisp_GetOneChar ( fname , 2 , &file );
	nisp_token2Polychaos ( fname , 1 , token , &pc );
	pc -> Save ( file );
	nisp_CreateLhsInteger ( 1 , token );
	return 0;
}
/* ==================================================================== */

