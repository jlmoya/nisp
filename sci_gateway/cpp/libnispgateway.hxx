#ifndef __LIBNISPGATEWAY_GW_HXX__
#define __LIBNISPGATEWAY_GW_HXX__

#ifdef _MSC_VER
#ifdef LIBNISPGATEWAY_GW_EXPORTS
#define LIBNISPGATEWAY_GW_IMPEXP __declspec(dllexport)
#else
#define LIBNISPGATEWAY_GW_IMPEXP __declspec(dllimport)
#endif
#else
#define LIBNISPGATEWAY_GW_IMPEXP
#endif

extern "C" LIBNISPGATEWAY_GW_IMPEXP int libnispgateway(wchar_t* _pwstFuncName);



#endif /* __LIBNISPGATEWAY_GW_HXX__ */
