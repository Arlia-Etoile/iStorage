// SPDX-License-Identifier: GPL-3.0-or-later
#pragma once
typedef struct{long sig;char o[56];} pthread_mutex_t;
#define PTHREAD_MUTEX_INITIALIZER {0x32AAABA7,{0}}
int pthread_mutex_lock(pthread_mutex_t*),pthread_mutex_unlock(pthread_mutex_t*);
