# Copyright (C) 2009 - INRIA - Michael Baudin
# Copyright (C) 2012 - Michael Baudin
#
# This file is released under the terms of the GNU Lesser General Public License license :
# http://www.gnu.org/copyleft/lesser.html
#

#
# makefile --
#   Compiles NISP, which is mainly based on C++ (with a small part in fortran).
#   Generates the following files in the ../lib directory:
#     $(LIB_NISP)/libnisp.a : archive for the C++ part of the library
#     $(LIB_NISP)/libnisp.so : dynamic library for the C++ part of the library
#     $(LIB_NISP)/libthirdparty.a : archive for Third Parties part of the library
#     $(LIB_NISP)/libthirdpary.so : dynamic library for Third Parties part of the library

LIB_NISP = lib
DIRS	= cpp thirdparty
LIBS	= $(LIB_NISP)/libnisp.a $(LIB_NISP)/libthirdparty.a
SO	= $(LIB_NISP)/libnisp.so $(LIB_NISP)/libthirdparty.so

all : $(LIBS)

$(LIB_NISP):
	mkdir $(LIB_NISP)

$(LIB_NISP)/libnisp.a :
	echo 'looking into cpp...'
	cd cpp; make

$(LIB_NISP)/libthirdparty.a : 
	echo 'looking into thirdparty...'
	cd thirdparty; make

clean :
	echo "cleaning up in ."
	-rm -f $(LIBS) $(SO)
	-for d in $(DIRS); do (cd $$d; $(MAKE) clean ); done


