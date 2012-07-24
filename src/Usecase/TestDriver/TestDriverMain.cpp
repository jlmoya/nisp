#include "nisp_va.h"

#include <stdio.h>
int main( int argc, const char* argv[] )
{
	char * stringname = "Normale";
	double a = 0.;
	double b = 1.;
	double v;
	double v2;
	int i;
	int n=10;
	printf("\nHello World\n\n");
	RandomVariable * rv = NULL;
	RandomVariable * rv2 = NULL;
	rv = new RandomVariable( stringname , a , b );
	// Get 10 values
	for(i=1,i=1;i<=n;i++) 
	{
		v = rv->GetValue();
		printf("Value #%d: %f\n",i,v);
	}
	// Print a log
	rv->GetLog();
	// Check the parameters
	rv->CheckParameters();
	// Check GetValue(RandomVariable *va, double x);
	rv2 = new RandomVariable( "Normale" , 12. , 13. );
	v2 = rv2->GetValue();
	v = rv->GetValue(rv2, v2);
	printf("Value #%d: %f, from value2=%f\n",i,v,v2);
	delete rv;
	delete rv2;
	return 0;
}
