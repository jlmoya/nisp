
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
#include "nisp_SetRandomVariable_map.hxx" 


/* ==================================================================== */
// 
// polychaos_getindexfirst ( token , ivar , ovar )
//   returns the first index order of the input variable which index is ivar, where 1<= ivar <= nx
//     and the output variable which index is ovar, where 1<= ovar <= ny.
// polychaos_getindexfirst ( token , ivar )
//   returns the first index order of the input variable which index is ivar, where 1<= ivar <= nx
//     and the output variable which index is ovar=1.
// polychaos_getindexfirst ( token )
//   returns all first index order indices, as a (nx) x (ny) matrix
//
int sci_polychaos_getindexfirst (char *fname)
{
	int nRows, nCols;
	int token;
	double *pdblFinalVar = NULL; //SCILAB return Var
	PolynomialChaos * pc = NULL;
	int ivar , ovar;
	double index;
	int nx , ny;
	double * mydata = NULL;
	double ** indMatrix;

	CheckRhs(1,3) ;
	CheckLhs(0,1) ;
	nisp_gettoken ( fname , 1 , &token );
	if ( ( Rhs == 2 ) | ( Rhs == 3 ) ) {
        // polychaos_getindexfirst ( token , ivar )
		// polychaos_getindexfirst ( token , ivar , ovar )
		nisp_GetOneInteger ( fname , 2 , &ivar );
	}
	if ( Rhs == 3 ) {
		// polychaos_getindexfirst ( token , ivar , ovar )
		nisp_GetOneInteger ( fname , 3 , &ovar );
	}
	nisp_token2Polychaos ( fname , 1 , token , &pc );
	if ( Rhs == 1 ) {
		// polychaos_getindexfirst ( token )
		nx = pc-> GetDimensionInput();
		ny = pc-> GetDimensionOutput();
		nRows=nx;
		nCols=ny;
		// Allocate a double ** and put the index matrix in it.
		indMatrix = new double * [nx];
		for(int k = 0; k < nx; k++) {
			indMatrix[k] = new double[ny];
		}
		pc -> GetIndiceFirstOrder ( indMatrix );
		// Copy the double ** into the double *
		iAllocMatrixOfDouble(Rhs+1, nRows, nCols, &pdblFinalVar);
		// The main loop is based on a line by line browsing of the output matrix,
		// which is stored in Fortran order, i.e. column by column.
		// For each line #k, the routine dcopy 
		//   * reads the variable sampleMatrix[k] element by element (i.e. INCX = 1), 
		//   * writes the variable pdblFinalVar is column by column (i.e. INCY = ny).
		// The first element of the line #k of the output matrix is at index pdblFinalVar+k.
		int INCX = 1;
		int INCY = ny;
		// Fill Scilab's matrix with sample, row by row
		for(int k = 0; k < nx; k++) {
			C2F(dcopy)(&ny,indMatrix[k],&INCX,pdblFinalVar+k,&INCY);
		}
		for(int k = 0; k < nx; k++) {
			delete [] indMatrix[k];
		}
		delete [] indMatrix;
		LhsVar(1) = Rhs+1;
	} else if ( Rhs == 2 ) {
		// polychaos_getvariance ( token , ivar )
		index = pc -> GetIndiceFirstOrder ( ivar );
		nisp_CreateLhsDouble ( 1 , index );
	} else if ( Rhs == 3 ) {
		// polychaos_getvariance ( token , ivar , ovar )
		index = pc -> GetIndiceFirstOrder ( ivar , ovar );
		nisp_CreateLhsDouble ( 1 , index );
	}
	return 0;
}
/* ==================================================================== */

