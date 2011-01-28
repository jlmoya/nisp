//
// Copyright (C)  2009 - INRIA - Michael Baudin
//
// This file is released under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html
//
#ifndef _NISP_UTIL_H_
#define _NISP_UTIL_H_

#include "nisp_va.h"
#include "nisp_gva.h"

int nisp_calculP ( int,int);
int nisp_puissance2 ( int);
void nisp_readtarget2 ( double **target, int np, int ny, char *fichier);
double nisp_normale ( double,double);
double nisp_lognormale ( double,double);
double nisp_uniforme ( double,double);
double nisp_loguniforme ( double,double);
double nisp_exponentielle ( double,double);
void dindex(int n1, double *a, int *index, int down);
double nisp_randuni ();
double nisp_randexp ();
double nisp_randnor ();


#endif /* _NISP_UTIL_H_ */

