// Copyright (C) 2015 - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

V=nisp_laguerrevariance(0);
assert_checkequal(V,0);
for n=1:5
    V=nisp_laguerrevariance(n);
    assert_checkequal(V,1);
end
