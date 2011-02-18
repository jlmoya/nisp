Non Intrusive Spectral Projection Toolbox

Purpose
=======

This module allows to perform sensitivity analysis. 
This is the analysis of the uncertainty in the 
output of a given model, depending on the uncertainty in its 
inputs. 

The analysis is based on chaos polynomials, which are orthogonal 
polynomials which are used as an approximation of the original model. 
Once the coefficients of the chaos polynomial are computed, the 
associated sensitivity indices are straightforward to get.

The internal design of the system is based on the following components :
 * nisp provides function to configure the global behaviour of the 
   toolbox. This allows to startup and shutdown the library, configure and
   quiery the verbose level or initialize the seed of the random number
   generator.
 * randvar is the class which allows to manage a random variable. 
   Various types of random variables are available, including uniform,
   normal, exponential, etc...
 * setrandvar, is the class which allows to manage a set of random 
   variables. Several methods are available to build a sampling from a set
   of random variables. We can use, for example, a Monte-Carlo sampling or
   a Sobol low discrepancy sequence. This feature allows to use the class
   as Design of Experiment tool (DOE).
 * polychaos is the class which allows to manage a polynomial chaos 
   expansion. The coefficients of the expansion are computed based on given
   numerical experiments which creates the association between the inputs
   and the outputs. Once computed, the expansion can be used as a regular
   function. The mean, standard deviation or quantile can also be directly
   retrieved.
The current toolbox provides an object-oriented approach of the C++ NISP library.

Dependencies
------------

 * This module depends on the apifun module.
 * This module depends on the assert module.
 * This module depends on the specfun module.

Features
========

The following list presents the features provided by the NISP toolbox :
 * Manage various types of random variables : uniform, normal, 
   exponential, log-normal,
 * Manage various sampling methods for sets of random variables: 
   Monte-Carlo, Sobol Quasi-Random,
   Latin Hypercube Sampling, LHS Max Min sampling, and various samplings based 
   on Smolyak Cubature points.
 * Manage polynomial chaos expansion and get specific outputs, including: 
   mean, variance, sensitivity indices, quantiles, Wilks quantiles, 
   correlation, etc...
 * Generate a stand-alone C source code which computes the output of 
   the polynomial chaos expansion.

We provide the nisp_sobolsa function which provides the 
Sobol method for sensitivity analysis. 
It allows to compute the first order sensitivity indices, 
the total sensitivity indices and all the sensitivity indices.

This toolbox has been created in the context of the 
OPUS project :

http://opus-project.fr/

within the workpackage 2.1.1 "Construction de meta-modeles".
This project has received funding by Agence Nationale de la recherche :

http://www.agence-nationale-recherche.fr/

See in the help provided in the help/en_US directory of the 
toolbox for more information about its use.
Use cases are presented in the demos directory.

Authors
=======

 * Jean-Marc Martinez - CEA
 * Michael Baudin - INRIA

Forge
-----

http://forge.scilab.org/index.php/p/nisp/

ATOMS
-----

http://atoms.scilab.org/toolboxes/NISP

TODO
====

TODO list
 * let the user get the seed.
 * fix settarget , gettarget for the size of output
 * fix setinput for the size of input
 * fix getoutput for the size of ovar
 * connect the cleaner of the NISP_library
 * fix computeexp for the size of inputvector , intvaropt
 * create a setrandvar_getvalue(srv) based on randvar_getvalue ( rv ) 
 * create a setrandvar_getvalue(srv,srv2,value2) based on randvar_getvalue ( rv , rv2 , value2 )
 * remove the constructor pc = polychaos_new ( srv , ny ) and replace it by 
   pc = polychaos_new ( vartype , ny ), where vartype is a matrix of flints 
   containing the type of each variable.
 * Remove these functions for index management :
  void GetMean(double * mean);
  void GetVariance( double * var );
  void GetIndiceFirstOrder( double ** ind );
  void GetIndiceTotalOrder( double ** ind );
  void GetGroupIndice( double * ind );
  void GetGroupIndiceInteraction( double * ind );
  void GetQuantile(double alpha, double * quantile );
  void GetQuantileWilks(double alpha, double beta, double * quantile );
  void GetInvQuantile(double seuil, double * quantile);
 * Create the values = randvar_getvalue(rv,nbshots) calling sequence 
   to avoid for loops.
 * Add unit tests for lognormalpdf, cdf, inv and exppdf, cdf, inv.
 * Get the LHSmaxmin Matlab implementation from Burkardt : 
   http://people.sc.fsu.edu/~jburkardt/m_src/ihs/ihs.m
 * TODO : remove "polychaos_getoutput" "sci_polychaos_getoutput"
   "polychaos_computeoutput" "sci_polychaos_computeoutput"
   "polychaos_setinput" "sci_polychaos_setinput"
   "sci_polychaos_getoutput.cpp"
   "sci_polychaos_computeoutput.cpp"
   "sci_polychaos_setinput.cpp"
 * Get the exact sensitivity indices for the product x1*x2 with x1=Normal and x2=Uniform.
 * Display the Petras sampling with increasing level.
 * Add the chaos polynomial theory in the theory section.
 * Add the computations from the gfunction, for the Dirichlet function.
 * Add the suggested map from the srvu random variable types to the 
   srvx random variable types, i.e. from the 
   uncertain variables to the stochastic basis of the chaos polynomial.
 * Make a separate module from the sobolsa function. Add a bruteforesa function.
 * Translate Matlab functions from http://sensitivity-analysis.jrc.ec.europa.eu/software/index.htm

Acknowledgements
----------------

 * Paul Beaucaire
 * Allan Cornet

Licence
-------

This toolbox is released under the terms of the GNU Lesser General Public License license :

http://www.gnu.org/copyleft/lesser.html

