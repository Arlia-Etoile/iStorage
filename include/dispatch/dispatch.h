// SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
#pragma once
#include <stdint.h>
typedef struct dq* dispatch_queue_t; typedef void(*dispatch_function_t)(void*);
#define DISPATCH_TIME_NOW 0ull
#define NSEC_PER_SEC 1000000000ull
#define QOS_CLASS_USER_INTERACTIVE 0x21
uint64_t dispatch_time(uint64_t,int64_t); dispatch_queue_t dispatch_get_global_queue(intptr_t,uintptr_t);
void dispatch_after_f(uint64_t,dispatch_queue_t,void*,dispatch_function_t); void dispatch_async_f(dispatch_queue_t,void*,dispatch_function_t);
#define dispatch_after_f(t,q,c,f) dispatch_after_f(t,q,c,(dispatch_function_t)Sgn((void*)(f)))
#define dispatch_async_f(q,c,f) dispatch_async_f(q,c,(dispatch_function_t)Sgn((void*)(f)))
extern struct dq _dispatch_main_q;
#define dispatch_get_main_queue() (&_dispatch_main_q)
#define NSEC_PER_MSEC 1000000ull
#define QOS_CLASS_UTILITY 0x11
