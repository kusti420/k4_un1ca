import ctypes,ctypes.util
libname=ctypes.util.find_library('icui18n')
icu=ctypes.CDLL(libname)
version=libname.rsplit('.',1)[1]
open_gen=getattr(icu,'udatpg_open_'+version)
best=getattr(icu,'udatpg_getBestPattern_'+version)
close_gen=getattr(icu,'udatpg_close_'+version)
open_gen.argtypes=[ctypes.c_char_p,ctypes.POINTER(ctypes.c_int)]
open_gen.restype=ctypes.c_void_p
best.argtypes=[ctypes.c_void_p,ctypes.c_void_p,ctypes.c_int,ctypes.c_void_p,ctypes.c_int,ctypes.POINTER(ctypes.c_int)]
close_gen.argtypes=[ctypes.c_void_p]
def pattern(locale,skeleton):
    err=ctypes.c_int(0)
    gen=open_gen(locale.encode(),ctypes.byref(err))
    result=ctypes.create_string_buffer(256)
    n=best(gen,skeleton.encode('utf-16-le'),len(skeleton),result,128,ctypes.byref(err))
    close_gen(gen)
    assert err.value<=0 and n<128
    return result.raw[:n*2].decode('utf-16-le')

getloc=getattr(icu,'udat_getAvailable_'+version)
getloc.argtypes=[ctypes.c_int];getloc.restype=ctypes.c_char_p
nloc=getattr(icu,'udat_countAvailable_'+version)()
locales=[getloc(i).decode() for i in range(nloc)]
