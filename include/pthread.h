// SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
#pragma once
typedef struct{long sig;char o[56];} pthread_mutex_t;
#define PTHREAD_MUTEX_INITIALIZER {0x32AAABA7,{0}}
int pthread_mutex_lock(pthread_mutex_t*),pthread_mutex_unlock(pthread_mutex_t*);
