#pragma once
#define RTLD_DEFAULT ((void *)-2)
extern void *dlsym(void *, const char *);
