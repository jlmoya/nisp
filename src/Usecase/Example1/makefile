# Michael Baudin - INRIA - July 2009
NISP = ../..
LIB_NISP = $(NISP)/lib
INC_NISP = $(NISP)/includes

LDFLAGS=-Wall -ansi -L $(NISP)/lib

CPP		= g++
CXXFLAGS	= -I $(INC_NISP)

SRC = $(wildcard *.C)
OBJ = $(SRC:.C=.o)

all : nisp clean

nisp :	$(OBJ)
	$(CPP) $(OBJ) \
	-lnisp_c -lnisp_f -lm -o nisp $(LDFLAGS)
	rm -f $(OBJ)

clean : 
	rm -f $(OBJ)

%.o: %.C
	$(CPP) -o $@ -c $< $(CXXFLAGS)
