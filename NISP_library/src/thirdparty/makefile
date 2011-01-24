# Chemins d'acces a NISP
NISP = ..
LIB_NISP = $(NISP)/lib
INC_NISP = $(NISP)/include

CPP		= g++ -fpic
CXXFLAGS	= -Wall -ansi -I $(INC_NISP)
LDFLAGS		= -Wall -ansi

SRC = $(wildcard *.cpp)
OBJ = $(SRC:.cpp=.o)

all: $(NISP)/lib libthirdparty.a libthirdparty.so clean

$(NISP)/lib:
	mkdir $(NISP)/lib

libthirdparty.a: $(OBJ)
	  ar rv libthirdparty.a $(OBJ)
	  mv libthirdparty.a $(LIB_NISP)

libthirdparty.so: $(OBJ)
	g++ -shared -o libthirdparty.so $(OBJ)
	mv libthirdparty.so $(LIB_NISP)

clean : 
	rm -f $(OBJ)
	rm -f *~

%.o: %.cpp
	$(CPP) -o $@ -c $< $(CXXFLAGS)


