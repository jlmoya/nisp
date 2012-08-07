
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
#include "nisp_SetRandomVariable_map.hxx" 


/* ==================================================================== */
// 
// setrandvar_save ( token , file )
//   save the set into the file
//
int sci_setrandvar_save (char *fname)
{
	int token;
	SetRandomVariable * srv = NULL;
	char * file = NULL;

	CheckRhs(2,2) ;
	CheckLhs(0,1) ;
	nispgw_gettoken ( fname , 1 , & token );
	nispgw_GetOneChar ( fname , 2 , &file );
	nispgw_token2Setrandvar ( fname , 1 , token , &srv );
	srv->Save(file);
	nispgw_CreateLhsInteger ( 1 , token );
	return 0;
}
/* ==================================================================== */

