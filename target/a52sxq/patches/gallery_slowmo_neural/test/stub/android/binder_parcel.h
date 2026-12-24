#pragma once
#include "binder_status.h"
typedef bool (*AParcel_stringAllocator)(void*, int32_t, char**);
void AParcel_delete(AParcel*); int32_t AParcel_getDataPosition(const AParcel*); binder_status_t AParcel_setDataPosition(const AParcel*, int32_t);
binder_status_t AParcel_readFloat(const AParcel*, float*), AParcel_readInt32(const AParcel*, int32_t*), AParcel_readInt64(const AParcel*, int64_t*);
binder_status_t AParcel_readParcelFileDescriptor(const AParcel*, int*), AParcel_readStatusHeader(const AParcel*, AStatus**);
binder_status_t AParcel_readString(const AParcel*, void*, AParcel_stringAllocator), AParcel_readStrongBinder(const AParcel*, AIBinder**);
binder_status_t AParcel_writeDouble(AParcel*, double), AParcel_writeFloat(AParcel*, float), AParcel_writeInt32(AParcel*, int32_t), AParcel_writeInt64(AParcel*, int64_t);
binder_status_t AParcel_writeStatusHeader(AParcel*, const AStatus*), AParcel_writeString(AParcel*, const char*, int32_t), AParcel_writeStrongBinder(AParcel*, AIBinder*);
