// Copyright (C) 2015 - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html

for n = 1:5
    I=nisp_laguerrenorm(n);
    assert_checkequal(I,1);
end

