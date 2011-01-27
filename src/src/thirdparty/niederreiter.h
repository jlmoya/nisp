//
// Copyright (C) 2009 - INRIA - Michael Baudin
//
// This file is released under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html
//
#ifndef _THIRDPARTY_NIEDER_D_H_
#define _THIRDPARTY_NIEDER_D_H_

#ifdef _MSC_VER
	#if LIBTHIRDPARTY_EXPORTS 
		#define THIRDPARTY_IMPORTEXPORT __declspec (dllexport)
	#else
		#define THIRDPARTY_IMPORTEXPORT __declspec (dllimport)
	#endif
#else
	#define THIRDPARTY_IMPORTEXPORT
#endif

#undef __BEGIN_DECLS
#undef __END_DECLS
#ifdef __cplusplus
# define __BEGIN_DECLS extern "C" {
# define __END_DECLS }
#else
# define __BEGIN_DECLS /* empty */
# define __END_DECLS /* empty */
#endif

__BEGIN_DECLS

THIRDPARTY_IMPORTEXPORT void calcc ( void );
THIRDPARTY_IMPORTEXPORT void calcv ( int px[], int b[], int v[], int v_max );
THIRDPARTY_IMPORTEXPORT void golo ( double quasi[] );
THIRDPARTY_IMPORTEXPORT void inlo ( int dim, int base, int skip );
THIRDPARTY_IMPORTEXPORT void niederreiter ( int dim_num, int base, int *seed, double r[] );
THIRDPARTY_IMPORTEXPORT void niederreiter_generate ( int dim_num, int n, int base, int *seed, 
  double r[] );
THIRDPARTY_IMPORTEXPORT void niederreiter_write ( int dim_num, int n, int base, int skip, double r[], 
  char *output_filename );
THIRDPARTY_IMPORTEXPORT int *plymul ( int pa[], int pb[] );
THIRDPARTY_IMPORTEXPORT void setfld ( int q );

__END_DECLS


#endif /* _THIRDPARTY_NIEDER_D_H_ */

