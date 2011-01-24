#ifndef _NISPTOOLS_SMOLYAK_H_
#define _NISPTOOLS_SMOLYAK_H_

#ifdef _MSC_VER
	#if LIBNISPTOOLS_EXPORTS 
		#define NISPTOOLS_IMPORTEXPORT __declspec (dllexport)
	#else
		#define NISPTOOLS_IMPORTEXPORT __declspec (dllimport)
	#endif
#else
	#define NISPTOOLS_IMPORTEXPORT
#endif


#include "nisp_gva.h"

#ifdef __cplusplus
extern "C" {
#endif 


NISPTOOLS_IMPORTEXPORT void smolyak(SetRandomVariable * gx, string type, int degre);

#ifdef __cplusplus
}
#endif 

#endif /* _NISPTOOLS_SMOLYAK_H_ */

