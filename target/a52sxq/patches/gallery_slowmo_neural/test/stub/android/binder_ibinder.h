// Host stand-ins for the NDK binder API, only what mppfrcserver.c uses (test/leaktest.c implements what the test calls).
#pragma once
#include <stdbool.h>
#include <stdint.h>
#include <sys/types.h>
typedef int32_t binder_status_t; typedef uint32_t transaction_code_t; typedef uint32_t binder_flags_t; typedef int32_t binder_exception_t;
enum { STATUS_OK = 0, STATUS_UNKNOWN_ERROR = -2147483647 - 1, STATUS_BAD_VALUE = -22, STATUS_UNKNOWN_TRANSACTION = -74, STATUS_DEAD_OBJECT = -32, STATUS_NO_MEMORY = -12, STATUS_FAILED_TRANSACTION = -2147483646 };
enum { FLAG_ONEWAY = 1 };
typedef struct AIBinder AIBinder; typedef struct AParcel AParcel; typedef struct AStatus AStatus;
typedef struct AIBinder_Class AIBinder_Class; typedef struct AIBinder_DeathRecipient AIBinder_DeathRecipient;
typedef void* (*AIBinder_Class_onCreate)(void*); typedef void (*AIBinder_Class_onDestroy)(void*);
typedef binder_status_t (*AIBinder_Class_onTransact)(AIBinder*, transaction_code_t, const AParcel*, AParcel*);
typedef void (*AIBinder_DeathRecipient_onBinderDied)(void*);
AIBinder_Class* AIBinder_Class_define(const char*, AIBinder_Class_onCreate, AIBinder_Class_onDestroy, AIBinder_Class_onTransact);
AIBinder* AIBinder_new(const AIBinder_Class*, void*); void* AIBinder_getUserData(AIBinder*);
bool AIBinder_associateClass(AIBinder*, const AIBinder_Class*); void AIBinder_incStrong(AIBinder*); void AIBinder_decStrong(AIBinder*);
binder_status_t AIBinder_prepareTransaction(AIBinder*, AParcel**);
binder_status_t AIBinder_transact(AIBinder*, transaction_code_t, AParcel**, AParcel**, binder_flags_t);
AIBinder_DeathRecipient* AIBinder_DeathRecipient_new(AIBinder_DeathRecipient_onBinderDied);
binder_status_t AIBinder_linkToDeath(AIBinder*, AIBinder_DeathRecipient*, void*); uid_t AIBinder_getCallingUid(void);
