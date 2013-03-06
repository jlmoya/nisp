// Copyright (C) 2010 - INRIA - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html


//
// <-- JVM NOT MANDATORY -->
// <-- ENGLISH IMPOSED -->

// Create a Lhs design with 1000 points in 2 dimensions.
n = 100;
s =  2;
sampling = nisp_buildlhs ( s , n );
// Count the number of classes in each class: only one!
cuts = linspace ( 0 , 1 , n + 1 );
for k = 1 : s
  [ind, occ, info] = dsearch(sampling(:,k), cuts , "c" );
  assert_checkequal ( occ , ones(1,n));
  assert_checkequal ( info , 0);
end

// Create a Lhs design with 1000 points in 5 dimensions.
n = 100;
s =  5;
sampling = nisp_buildlhs ( s , n );
// Count the number of classes in each class: only one!
cuts = linspace ( 0 , 1 , n + 1 );
for k = 1 : s
  [ind, occ, info] = dsearch(sampling(:,k), cuts , "c" );
  assert_checkequal ( occ , ones(1,n));
  assert_checkequal ( info , 0);
end


