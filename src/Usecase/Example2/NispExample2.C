#include <math.h>

double NispExample2_beta[2][21]={
1,0.968532,3.87413,-4.27379e-17,3.73535,-1.36244e-16,0.169107,2.14862e-16,
-2.97641e-16,0.676427,-2.11284e-17,0.611209,-1.62712e-16,0.611209,-9.30957e-17,0.0628115,
-2.70508e-17,2.42658e-17,-1.18849e-17,-4.88907e-17,0.251246,2,1.93706,7.74826,
-8.54758e-17,7.47069,-2.72487e-16,0.338214,4.29724e-16,-5.95281e-16,1.35285,-4.22568e-17,
1.22242,-3.25423e-16,1.22242,-1.86191e-16,0.125623,-5.41017e-17,4.85316e-17,-2.37697e-17,
-9.77815e-17,0.502492};
int NispExample2_indmul[21][2]={
0,0,1,0,0,1,2,0,1,1,0,2,3,0,2,1,1,2,0,3,4,0,3,1,2,2,1,3,0,4,5,0,4,1,3,2,2,3,1,4,0,5};
void NispExample2_legendre(double *phi,double x, int no) {
   int i;
   x=2.*x-1.;
   phi[0]=1.; phi[1]=x;
   for(i=1;i<no;i++)    phi[i+1]= ((2.*i+1.) * x * phi[i] - i * phi[i-1]) / (i+1.);
   for(i=0;i<=no;i++)   phi[i]  = phi[i] * sqrt(2.* i + 1.);
}
void NispExample2(double *x, double *y) {
   int i,j,k,nx,ny,no,p;
   nx=2;ny=2;no=5;p=20;
   double psi[21],phi[2][6],xi[2],s;
   for(i=0;i<nx;i++) xi[i]=x[i];
   NispExample2_legendre(phi[0],xi[0],5);
   NispExample2_legendre(phi[1],xi[1],5);
   for(k=0;k<=p;k++) {
      for(psi[k]=1.,i=0;i<nx;i++) psi[k]=psi[k]*phi[i][NispExample2_indmul[k][i]];
   }
   for(j=0;j<ny;j++) {
      for(s=0.,k=0;k<=p;k++) s+=NispExample2_beta[j][k]*psi[k];
      y[j]=s;
   }
}
