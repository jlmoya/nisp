// 2009 - DIGITEO - Michael Baudin
#ifndef _NISP_FAURE_D_H_
#define _NISP_FAURE_D_H_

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

NISP_IMPORTEXPORT int *binomial_table ( int qs, int m, int n );
NISP_IMPORTEXPORT void faure ( int dim_num, int *seed, double quasi[] );

__END_DECLS

#endif /* _NISP_FAURE_D_H_ */

