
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
// polychaos_setanova ( token )
//   Computes the anova
//
int sci_polychaos_setanova (char *fname)
{
	int token;
	PolynomialChaos * pc = NULL;

	CheckRhs(1,1) ;
	CheckLhs(0,1) ;
	nisp_gettoken ( fname , 1 , &token );
	nisp_token2Polychaos ( fname , 1 , token , &pc );
	pc -> SetAnova ( );
	nisp_CreateLhsInteger ( 1 , token );
	return 0;
}
/* ==================================================================== */

