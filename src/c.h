// SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
#pragma once
#include <stdint.h>
#include <stddef.h>
#include <objc/objc.h>
#include <objc/runtime.h>
#include <dispatch/dispatch.h>
#include <dlfcn.h>
typedef struct FILE FILE;
FILE *fopen(const char *, const char *); int fclose(FILE *); int fprintf(FILE *, const char *, ...); int fflush(FILE *); int snprintf(char *, size_t, const char *, ...);
extern const char *getprogname(void); int access(const char *, int); void *dlopen(const char *, int); char *dlerror(void);
typedef struct { const char *dli_fname; void *dli_fbase; const char *dli_sname; void *dli_saddr; } Dl_info; int dladdr(const void *, Dl_info *);
int backtrace(void **, int); char *strrchr(const char *, int); size_t strlen(const char *); void *memcpy(void *, const void *, size_t); void *memset(void *, int, size_t);
Class objc_getClass(const char *); const char *class_getName(Class);
struct tspec { long s, n; }; int clock_gettime(int, struct tspec *);
#ifndef NULL
#define NULL 0
#endif
static double now(void) { struct tspec t; clock_gettime(6, &t); return t.s + t.n / 1e9; }
char *strstr(const char *, const char *);
