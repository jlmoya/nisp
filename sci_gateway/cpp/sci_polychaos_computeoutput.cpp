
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
// polychaos_computeoutput ( token , input )
//   propagate the input matrix with size 1 x (nx) and compute the output y
// polychaos_computeoutput ( token )
//   computes the output y with size ny
//
int sci_polychaos_computeoutput (char *fname)
{
	int nRows, nCols;
	int token;
	double *pdblFinalVar = NULL; //SCILAB return Var
	PolynomialChaos * pc = NULL;
	double * inputvector;
	int nx;

	CheckRhs(1,2) ;
	CheckLhs(0,1) ;
	nisp_gettoken ( fname , 1 , &token );
	if (Rhs==2) {
		nisp_AssertVarType(fname , 2 , sci_matrix );
		GetRhsVarMatrixDouble ( 2, &nRows, &nCols, &inputvector);
	}
	nisp_token2Polychaos ( fname , 1 , token , &pc );
	if (Rhs==1) {
		pc-> ComputeOutput();
	} else if (Rhs==2) {
		nx = pc-> GetDimensionInput();
		nisp_AssertNRows ( fname , 2 , nRows , 1 );
		nisp_AssertNColumns ( fname , 2 , nCols , nx );
		for (int i = 1; i<= nx; i++) {
			pc-> SetInput(i, inputvector[i-1]);
		}
		pc-> ComputeOutput ( );
	}
	nisp_CreateLhsInteger ( 1 , token );
	return 0;
}
/* ==================================================================== */

