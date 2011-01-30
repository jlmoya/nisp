//
// Copyright (C)  2006-2009 - CEA - Jean-Marc Martinez
// Copyright (C)  2009 - 2011 - INRIA - Michael Baudin
//
// This file is released under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html
//

#ifndef _NISP_FORMQUA_H_
#define _NISP_FORMQUA_H_

#include <cstring>

using namespace std;

class FormuleQuadrature {
public:
	string type;
	int niveau;
	int *np;    // np[0 ... niveau-1]
	double **x; // x[i=0 ... niveau-1][0,...,np[i]]
	double **w; // w[i=0 ... niveau-1][0,...,np[i]]
public:
	FormuleQuadrature(string type_va, string type_quadrature, int level);
	~FormuleQuadrature();
};
#endif /* _NISP_FORMQUA_H_ */

