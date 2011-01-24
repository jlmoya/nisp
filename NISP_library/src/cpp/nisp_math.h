// 2009 - INRIA - Michael Baudin
#ifndef _NISP_MATH_H_
#define _NISP_MATH_H_

int * ivector(int n);
int ** imatrix(int l, int c);
void free_ivector(int * v);
void free_imatrix(int ** mat, int l);

double **dmatrix(int,int);
double *dvector(int);
void free_dmatrix(double **,int);
void free_dvector(double *);

#endif /* _NISP_MATH_H_ */

