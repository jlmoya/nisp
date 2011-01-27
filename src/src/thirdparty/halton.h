//
// Copyright (C) 2009 - DIGITEO - Michael Baudin
//
// This file is released under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html
//
#ifndef _NISP_HALTON_D_H_
#define _NISP_HALTON_D_H_

#ifdef _MSC_VER
	#if LIBTHIRDPARTY_EXPORTS 
		#define NISP_IMPORTEXPORT __declspec (dllexport)
	#else
		#define NISP_IMPORTEXPORT __declspec (dllimport)
	#endif
#else
	#define NISP_IMPORTEXPORT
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

NISP_IMPORTEXPORT double arc_cosine ( double c );
NISP_IMPORTEXPORT double atan4 ( double y, double x );
NISP_IMPORTEXPORT char digit_to_ch ( int i );
NISP_IMPORTEXPORT int get_seed ( void );
NISP_IMPORTEXPORT bool halham_leap_check ( int dim_num, int leap[] );
NISP_IMPORTEXPORT bool halham_n_check ( int n );
NISP_IMPORTEXPORT bool halham_dim_num_check ( int dim_num );
NISP_IMPORTEXPORT bool halham_seed_check ( int dim_num, int seed[] );
NISP_IMPORTEXPORT bool halham_step_check ( int step );
NISP_IMPORTEXPORT void halham_write ( int dim_num, int n, int step, int seed[], int leap[], int base[], 
  double r[], char *file_out_name );
NISP_IMPORTEXPORT void halton ( double r[] );
NISP_IMPORTEXPORT bool halton_base_check ( int dim_num, int base[] );
NISP_IMPORTEXPORT int *halton_base_get ( void );
NISP_IMPORTEXPORT void halton_base_set ( int base[] );
NISP_IMPORTEXPORT int *halton_leap_get ( void );
NISP_IMPORTEXPORT void halton_leap_set ( int leap[] );
NISP_IMPORTEXPORT int halton_dim_num_get ( void );
NISP_IMPORTEXPORT void halton_dim_num_set ( int dim_num );
NISP_IMPORTEXPORT int *halton_seed_get ( void );
NISP_IMPORTEXPORT void halton_seed_set ( int seed[] );
NISP_IMPORTEXPORT void halton_sequence ( int n, double r[] );
NISP_IMPORTEXPORT int halton_step_get ( void );
NISP_IMPORTEXPORT void halton_step_set ( int step );
NISP_IMPORTEXPORT int i4_log_10 ( int i );
NISP_IMPORTEXPORT void i4_to_halton ( int dim_num, int step, int seed[], int leap[], int base[], 
  double r[] );
NISP_IMPORTEXPORT void i4_to_halton_sequence ( int dim_num, int n, int step, int seed[], int leap[],
  int base[], double r[] );
NISP_IMPORTEXPORT char *i4_to_s ( int i );
NISP_IMPORTEXPORT void i4vec_transpose_print ( int n, int a[], char *title );
NISP_IMPORTEXPORT double r8vec_dot_product ( int n, double *r1, double *r2 );
NISP_IMPORTEXPORT double r8vec_norm_l2 ( int n, double a[] );
NISP_IMPORTEXPORT int s_len_trim ( char *s );
NISP_IMPORTEXPORT void u1_to_sphere_unit_2d ( double u[1], double x[2] );
NISP_IMPORTEXPORT void u2_to_ball_unit_2d ( double u[2], double x[2] );
NISP_IMPORTEXPORT void u2_to_sphere_unit_3d ( double u[2], double x[3] );
NISP_IMPORTEXPORT void u3_to_ball_unit_3d ( double u[3], double x[3] );

__END_DECLS


#endif /* _NISP_HALTON_D_H_ */

