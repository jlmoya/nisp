// Copyright (C) 2011 - DIGITEO - Michael Baudin
//
// This file must be used under the terms of the GNU Lesser General Public License license :
// http://www.gnu.org/copyleft/lesser.html


function [ s , nbevalf ] = nisp_sobolfo ( varargin )
    // Returns the first order sensitivity indices.
    //
    // Calling Sequence
    //   s = nisp_sobolfo ( func , nx , randgen )
    //   s = nisp_sobolfo ( func , nx , randgen , n )
    //   [ s , nbevalf ] = nisp_sobolfo ( ... )
    //
    // Parameters
    //   func : a function or a list, the name of the function to be evaluated. 
    //   nx : a 1-by-1 matrix of floating point integers, the number of inputs of the function.
    //   randgen : a function, the random number generator. (default = grand)
    //   n : a 1-by-1 matrix of floating point integers (default n=1000), the number of Monte-Carlo experiments, for each sensitivity index
    //   s : a nx-by-1 matrix of doubles, the sensitivity indices
    //   nbevalf : a nx-by-1 matrix of doubles, the actual number of function evaluations.
    //
    // Description
    // The algorithm uses the Sobol method to compute the first order 
    // sensitivity indices;
    //
    // The function should have header y = func( x ) where x is a m-by-nx matrix of doubles, 
    // where m is the number of experiments to perform, nx is the number of input 
    // random variables, and y is a m-by-1 matrix of doubles.
    //
    // The random number generator must have header y = randgen ( m , n , i ) where 
    // m is a 1-by-1 matrix of floating point integers, 
    // n is a 1-by-1 matrix of floating point integers,
    // i is a 1-by-1 matrix of floating point integers representing the index of the 
    // input variable,
    // and y is a m-by-n matrix of doubles. 
    // On output, y must contain random numbers sampled from the distribution 
    // function associated with the input variable #i, for i=1,2,...,nx.
    //
    // TODO : make n optional (defaul is 1000)
    // TODO : make randgen optional (default is uniform)
    //
    // Examples
    // // Compute the first order sensitivity indices of the ishigami function.
    // // Three random variables uniform in [-pi,pi].
    // function y = ishigami (x)
    //   a=7.
    //   b=0.1
    //   s1=sin(x(:,1))
    //   s2=sin(x(:,2))
    //   x34 = x(:,3).^4
    //   y(:,1) = s1 + a.*s2.^2 + b.*x34.*s1
    // endfunction
    // function x = myrandgen ( m , n , i )
    //   x = grand(m,n,"unf",-%pi,%pi)
    // endfunction
    // a=7.;
    // b=0.1;
    // exact.expectation = a/2;
    // exact.var = 1/2 + a^2/8 + b*%pi^4/5 + b^2*%pi^8/18;
    // exact.S1 = (1/2 + b*%pi^4/5+b^2*%pi^8/50)/exact.var;
    // exact.S2 = (a^2/8)/exact.var;
    // exact.S3 = 0;
    // n = 1000;
    // nx = 3;
    // [ s , nbevalf ] = nisp_sobolfo ( ishigami , nx , myrandgen , n );
    // mprintf("S1 : %f (expected = %f)\n", s(1), exact.S1);
    // mprintf("S2 : %f (expected = %f)\n", s(2), exact.S2);
    // mprintf("S3 : %f (expected = %f)\n", s(3), exact.S3);
    //
    // Authors
    //   Michael Baudin - 2011 - DIGITEO

    function s = sensitivityindex(ya,yc)
        // Returns the sensitivity index associated with experiments ya and yc.
        C = nisp_cov (ya, yc)
        s= C(1,2)/ (st_deviation(ya) * st_deviation(yc))
    endfunction

    function A = getsampling ( n , nx , __sobolfo_randgen__ )
        A = zeros(n , nx)
        for i = 1 : nx
            Ai = __sobolfo_randgen__ ( n , 1 , i )
            if ( size(Ai)<>[n 1] ) then
                errmsg = msprintf(gettext("%s: The size of the output of randgen is [%d,%d], which is different from [%d,%d]."), "nisp_sobolfo" , size(Ai,"r") , size(Ai,"c") , n , 1 );
                error(errmsg)
            end
            A(:,i) = Ai
        end
    endfunction

    function argin = argindefault ( rhs , vararglist , ivar , default )
        // Returns the value of the input argument #ivar.
        // If this argument was not provided, or was equal to the 
        // empty matrix, returns the default value.
        if ( rhs < ivar ) then
            argin = default
        else
            if ( vararglist(ivar) <> [] ) then
                argin = vararglist(ivar)
            else
                argin = default
            end
        end
    endfunction

    [lhs, rhs] = argn();
    apifun_checkrhs ( "nisp_sobolfo" , rhs , 4 : 4 )
    apifun_checklhs ( "nisp_sobolfo" , lhs , 0 : 2 )
    //
    __sobolfo_func__ = varargin(1)
    nx = varargin(2)
    __sobolfo_randgen__ = varargin(3)
    n = argindefault ( rhs , varargin , 4 , "n" )
    //
    // Check input arguments
    //
    // Check type
    apifun_checktype ( "nisp_sobolfo" , __sobolfo_func__ ,   "func" ,  1 , [ "function" "list" ] )
    apifun_checktype ( "nisp_sobolfo" , nx ,      "nx" ,     2 , "constant" )
    apifun_checktype ( "nisp_sobolfo" , n ,  "n" , 3 , "constant" )
    apifun_checktype ( "nisp_sobolfo" , __sobolfo_randgen__ ,  "randgen" , 4 , [ "function" "list" ] )
    //
    // Check size
    apifun_checkscalar ( "nisp_sobolfo" , nx ,       "nx" ,       2 )
    apifun_checkscalar ( "nisp_sobolfo" , n ,   "n" ,   3 )
    //
    // Check content
    apifun_checkgreq ( "nisp_sobolfo" , nx ,  "nx" ,  2 , 1 )
    apifun_checkgreq ( "nisp_sobolfo" , n ,   "n" ,   3 , 1 )
    //
    // Proceed...
    // Create a sampling A
    A = getsampling ( n , nx , __sobolfo_randgen__ )
    // Create a sampling B
    B = getsampling ( n , nx , __sobolfo_randgen__ )
    // Perform the experiments in A
    ya = __sobolfo_func__ ( A );
    // Compute the sensitivity indices
    for i = 1 : nx
        C(:,1:i-1) = B(:,1:i-1);
        C(:,i)=A(:,i);
        C(:,i+1:nx) = B(:,i+1:nx);
        yc = __sobolfo_func__ ( C );
        s(i) = sensitivityindex(ya,yc);
    end
    nbevalf = n + nx * n
endfunction

