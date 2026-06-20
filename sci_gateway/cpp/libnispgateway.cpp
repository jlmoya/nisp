#include <wchar.h>
#include "libnispgateway.hxx"
extern "C"
{
#include "libnispgateway.h"
#include "addfunction.h"
}

#define MODULE_NAME L"libnispgateway"

int libnispgateway(wchar_t* _pwstFuncName)
{
    if(wcscmp(_pwstFuncName, L"randvar_new") == 0){ addCStackFunction(L"randvar_new", &sci_randvar_new, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"randvar_destroy") == 0){ addCStackFunction(L"randvar_destroy", &sci_randvar_destroy, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"randvar_size") == 0){ addCStackFunction(L"randvar_size", &sci_randvar_size, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"randvar_tokens") == 0){ addCStackFunction(L"randvar_tokens", &sci_randvar_tokens, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"randvar_getlog") == 0){ addCStackFunction(L"randvar_getlog", &sci_randvar_getlog, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"randvar_getvalue") == 0){ addCStackFunction(L"randvar_getvalue", &sci_randvar_getvalue, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"nisp_startup") == 0){ addCStackFunction(L"nisp_startup", &sci_nisp_startup, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"nisp_shutdown") == 0){ addCStackFunction(L"nisp_shutdown", &sci_nisp_shutdown, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"nisp_verboselevelset") == 0){ addCStackFunction(L"nisp_verboselevelset", &sci_nisp_verboselevelset, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"nisp_verboselevelget") == 0){ addCStackFunction(L"nisp_verboselevelget", &sci_nisp_verboselevelget, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"nisp_initseed") == 0){ addCStackFunction(L"nisp_initseed", &sci_nisp_initseed, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"setrandvar_new") == 0){ addCStackFunction(L"setrandvar_new", &sci_setrandvar_new, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"setrandvar_tokens") == 0){ addCStackFunction(L"setrandvar_tokens", &sci_setrandvar_tokens, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"setrandvar_size") == 0){ addCStackFunction(L"setrandvar_size", &sci_setrandvar_size, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"setrandvar_destroy") == 0){ addCStackFunction(L"setrandvar_destroy", &sci_setrandvar_destroy, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"setrandvar_freememory") == 0){ addCStackFunction(L"setrandvar_freememory", &sci_setrandvar_freememory, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"setrandvar_addrandvar") == 0){ addCStackFunction(L"setrandvar_addrandvar", &sci_setrandvar_addrandvar, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"setrandvar_getlog") == 0){ addCStackFunction(L"setrandvar_getlog", &sci_setrandvar_getlog, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"setrandvar_getdimension") == 0){ addCStackFunction(L"setrandvar_getdimension", &sci_setrandvar_getdimension, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"setrandvar_getsize") == 0){ addCStackFunction(L"setrandvar_getsize", &sci_setrandvar_getsize, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"setrandvar_buildsample") == 0){ addCStackFunction(L"setrandvar_buildsample", &sci_setrandvar_buildsample, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_new") == 0){ addCStackFunction(L"polychaos_new", &sci_polychaos_new, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_destroy") == 0){ addCStackFunction(L"polychaos_destroy", &sci_polychaos_destroy, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_tokens") == 0){ addCStackFunction(L"polychaos_tokens", &sci_polychaos_tokens, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_size") == 0){ addCStackFunction(L"polychaos_size", &sci_polychaos_size, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_setdegree") == 0){ addCStackFunction(L"polychaos_setdegree", &sci_polychaos_setdegree, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getdegree") == 0){ addCStackFunction(L"polychaos_getdegree", &sci_polychaos_getdegree, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_freememory") == 0){ addCStackFunction(L"polychaos_freememory", &sci_polychaos_freememory, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getdimoutput") == 0){ addCStackFunction(L"polychaos_getdimoutput", &sci_polychaos_getdimoutput, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_setdimoutput") == 0){ addCStackFunction(L"polychaos_setdimoutput", &sci_polychaos_setdimoutput, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getsizetarget") == 0){ addCStackFunction(L"polychaos_getsizetarget", &sci_polychaos_getsizetarget, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_setsizetarget") == 0){ addCStackFunction(L"polychaos_setsizetarget", &sci_polychaos_setsizetarget, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_freememtarget") == 0){ addCStackFunction(L"polychaos_freememtarget", &sci_polychaos_freememtarget, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_gettarget") == 0){ addCStackFunction(L"polychaos_gettarget", &sci_polychaos_gettarget, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_settarget") == 0){ addCStackFunction(L"polychaos_settarget", &sci_polychaos_settarget, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getdiminput") == 0){ addCStackFunction(L"polychaos_getdiminput", &sci_polychaos_getdiminput, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getdimexp") == 0){ addCStackFunction(L"polychaos_getdimexp", &sci_polychaos_getdimexp, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getlog") == 0){ addCStackFunction(L"polychaos_getlog", &sci_polychaos_getlog, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_computeexp") == 0){ addCStackFunction(L"polychaos_computeexp", &sci_polychaos_computeexp, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getmean") == 0){ addCStackFunction(L"polychaos_getmean", &sci_polychaos_getmean, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getvariance") == 0){ addCStackFunction(L"polychaos_getvariance", &sci_polychaos_getvariance, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getcovariance") == 0){ addCStackFunction(L"polychaos_getcovariance", &sci_polychaos_getcovariance, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getcorrelation") == 0){ addCStackFunction(L"polychaos_getcorrelation", &sci_polychaos_getcorrelation, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getindexfirst") == 0){ addCStackFunction(L"polychaos_getindexfirst", &sci_polychaos_getindexfirst, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getindextotal") == 0){ addCStackFunction(L"polychaos_getindextotal", &sci_polychaos_getindextotal, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getmultind") == 0){ addCStackFunction(L"polychaos_getmultind", &sci_polychaos_getmultind, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_printgroup") == 0){ addCStackFunction(L"polychaos_printgroup", &sci_polychaos_printgroup, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getgroup") == 0){ addCStackFunction(L"polychaos_getgroup", &sci_polychaos_getgroup, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getgroupind") == 0){ addCStackFunction(L"polychaos_getgroupind", &sci_polychaos_getgroupind, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getgroupinter") == 0){ addCStackFunction(L"polychaos_getgroupinter", &sci_polychaos_getgroupinter, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getinvquantile") == 0){ addCStackFunction(L"polychaos_getinvquantile", &sci_polychaos_getinvquantile, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_buildsample") == 0){ addCStackFunction(L"polychaos_buildsample", &sci_polychaos_buildsample, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getquantile") == 0){ addCStackFunction(L"polychaos_getquantile", &sci_polychaos_getquantile, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getquantwilks") == 0){ addCStackFunction(L"polychaos_getquantwilks", &sci_polychaos_getquantwilks, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getsample") == 0){ addCStackFunction(L"polychaos_getsample", &sci_polychaos_getsample, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_readtarget") == 0){ addCStackFunction(L"polychaos_readtarget", &sci_polychaos_readtarget, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_setgroupempty") == 0){ addCStackFunction(L"polychaos_setgroupempty", &sci_polychaos_setgroupempty, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_setgroupaddvar") == 0){ addCStackFunction(L"polychaos_setgroupaddvar", &sci_polychaos_setgroupaddvar, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getanova") == 0){ addCStackFunction(L"polychaos_getanova", &sci_polychaos_getanova, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getanovaord") == 0){ addCStackFunction(L"polychaos_getanovaord", &sci_polychaos_getanovaord, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_getanovaordco") == 0){ addCStackFunction(L"polychaos_getanovaordco", &sci_polychaos_getanovaordco, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_realisation") == 0){ addCStackFunction(L"polychaos_realisation", &sci_polychaos_realisation, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_save") == 0){ addCStackFunction(L"polychaos_save", &sci_polychaos_save, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_generatecode") == 0){ addCStackFunction(L"polychaos_generatecode", &sci_polychaos_generatecode, MODULE_NAME); }
    if(wcscmp(_pwstFuncName, L"polychaos_compute") == 0){ addCStackFunction(L"polychaos_compute", &sci_polychaos_compute, MODULE_NAME); }

    return 1;
}
