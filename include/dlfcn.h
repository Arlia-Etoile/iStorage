// SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
#pragma once
#define RTLD_DEFAULT ((void *)-2)
extern void *dlsym(void *, const char *);
