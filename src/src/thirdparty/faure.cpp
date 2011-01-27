//
// The Faure sequence.
//
//  Author:
//    Copyright (C) John Burkardt
//
// This file is released under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html
//
# include <cstdlib>
# include <iostream>
# include <cmath>
# include <ctime>

using namespace std;

#include "utils.h"
#include "faure.h"

//****************************************************************************80

int *binomial_table ( int qs, int m, int n )

//****************************************************************************80
//
//  Purpose:
//
//    BINOMIAL_TABLE computes a table of bionomial coefficients MOD QS.
//
//  Discussion:
//
//    For "technical reasons", COEF(0,0) is set to 0 instead of 1.
//
//  Modified:
//
//    08 June 2007
//
//  Author:
//
//    John Burkardt
//
//  Parameters:
//
//    Input, int QS, the base for the MOD operation.
//
//    Input, int M, N, the limits of the binomial table.
//
//    Output, int BINOMIAL_TABLE[(M+1)*(N+1)], the table of binomial 
//    coefficients modulo QS.
//
{
  int *coef;
  int i;
  int j;

  coef = new int[(m+1)*(n+1)];

  for ( j = 0; j <= n; j++ )
  {
    for ( i = 0; i <= m; i++ )
    {
      coef[i+j*(m+1)] = 0;
    }
  }

  j = 0;
  for ( i = 1; i <= m; i++ )
  {
    coef[i+j*(m+1)] = 1;
  }

  for ( i = 1; i <= i4_min ( m, n ); i++ )
  {
    j = i;
    coef[i+j*(m+1)] = 1;
  }

  for( j = 1; j <= n; j++ )
  {
    for ( i = j + 1; i <= m; i++ )
    {
      coef[i+j*(m+1)] = ( coef[i-1+j*(m+1)] + coef[i-1+(j-1)*(m+1)] ) % qs;
    }
  }

  return coef;
}
//****************************************************************************80

void faure ( int dim_num, int *seed, double quasi[] )

//****************************************************************************80
//
//  Purpose:
//
//    FAURE generates a new quasirandom Faure vector with each call.
//
//  Discussion:
//
//    This routine implements the Faure method for computing
//    quasirandom numbers.  It is a merging and adaptation of
//    Bennett Fox's routines INFAUR and GOFAUR from ACM TOMS Algorithm 647.
//
//  Modified:
//
//    09 June 2007
//
//  Author:
//
//    John Burkardt
//
//  Reference:
//
//    Henri Faure,
//    Discrepance de suites associees a un systeme de numeration
//    (en dimension s),
//    Acta Arithmetica,
//    Volume 41, 1982, pages 337-351.
//
//    Bennett Fox,
//    Algorithm 647:
//    Implementation and Relative Efficiency of Quasirandom 
//    Sequence Generators,
//    ACM Transactions on Mathematical Software,
//    Volume 12, Number 4, December 1986, pages 362-376.
//
//  Parameters:
//
//    Input, int DIM_NUM, the spatial dimension, which should be
//    at least 2.
//
//    Input/output, int *SEED, the seed, which can be used to index
//    the values.  On first call, set the input value of SEED to be 0
//    or negative.  The routine will automatically initialize data,
//    and set SEED to a new value.  Thereafter, to compute successive
//    entries of the sequence, simply call again without changing
//    SEED.  On the first call, if SEED is negative, it will be set
//    to a positive value that "skips over" an early part of the sequence
//    (This is recommended for better results).
//
//    Output, double QUASI[DIM_NUM], the next quasirandom vector.
//
{
  static int *coef = NULL;
  int hisum;
  static int hisum_save = -1;
  int i;
  int j;
  int k;
  int ktemp;
  int ltemp;
  int mtemp;
  static int qs = -1;
  double r;
  static int *ytemp = NULL;
  int ztemp;
//
//  Initialization required or requested?
//
  if ( qs <= 0 || *seed <= 0 )
  {
    qs = prime_ge ( dim_num );

    if ( qs < 1 )
    {
      cout << "\n";
      cout << "FAURE - Fatal error!\n";
      cout << "  PRIME_GE failed.\n";
      exit ( 1 );
    }
    hisum_save = -1;
  }
//
//  If SEED < 0, reset for recommended initial skip.
//
  if ( *seed < 0 )
  {
    hisum = 3;
    *seed = i4_power ( qs, hisum + 1 ) - 1;
  }
  else if ( *seed == 0 )
  {
    hisum = 0;
  }
  else
  {
    hisum = i4_log_i4 ( *seed, qs );
  }
//
//  Is it necessary to recompute the coefficient table?
//
  if ( hisum_save < hisum )
  {
    if ( coef != NULL )
    {
      delete [] coef;
    }

    if ( ytemp != NULL )
    {
      delete [] ytemp;
    }

    hisum_save = hisum;

    coef = binomial_table ( qs, hisum, hisum );

    ytemp = new int[hisum+1];
  }
//
//  Find QUASI(1) using the method of Faure.
//
//  SEED has a representation in base QS of the form: 
//
//    Sum ( 0 <= J <= HISUM ) YTEMP(J) * QS**J
//
//  We now compute the YTEMP(J)'s.
//
  ktemp = i4_power ( qs, hisum + 1 );
  ltemp = *seed;

  for ( i = hisum; 0 <= i; i-- )
  {
    ktemp = ktemp / qs;
    mtemp = ltemp % ktemp;
    ytemp[i] = ( ltemp - mtemp ) / ktemp;
    ltemp = mtemp;
  }
//
//  QUASI(K) has the form
//
//    Sum ( 0 <= J <= HISUM ) YTEMP(J) / QS**(J+1)
//
//  Compute QUASI(1) using nested multiplication.
//
  r = ( ( double ) ytemp[hisum] );
  for ( i = hisum-1; 0 <= i; i-- )
  {
    r = ( ( double ) ytemp[i] ) + r / ( ( double ) qs );
  }

  quasi[0] = r / ( ( double ) qs );
//
//  Find components QUASI(2:DIM_NUM) using the Faure method.
//
  for ( k = 1; k < dim_num; k++ )
  {
    quasi[k] = 0.0;
    r = 1.0 / ( ( double ) qs );

    for ( j = 0; j <= hisum; j++ )
    {
      ztemp = 0;
      for ( i = j; i <= hisum; i++ )
      {
        ztemp = ztemp + ytemp[i] * coef[i+j*(hisum+1)];
      }
//
//  New YTEMP(J) is:
//
//    Sum ( J <= I <= HISUM ) ( old ytemp(i) * binom(i,j) ) mod QS.
//
      ytemp[j] = ztemp % qs;
      quasi[k] = quasi[k] + ( ( double ) ytemp[j] ) * r;
      r = r / ( ( double ) qs );
    }
  }
//
//  Update SEED.
//
  *seed = *seed + 1;

  return;
}
//****************************************************************************80

