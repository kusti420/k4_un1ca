#pragma once
#include "binder_ibinder.h"
void AStatus_delete(AStatus*); AStatus* AStatus_newOk(void); AStatus* AStatus_fromServiceSpecificError(int32_t); bool AStatus_isOk(const AStatus*);
