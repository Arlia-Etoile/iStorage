#pragma once
#include <stdint.h>
#include <stddef.h>
typedef signed long ssize_t;
#include <objc/objc.h>
typedef struct objc_method* Method;
static inline void* Sgn(void*f){__asm__("paciza %0":"+r"(f));return f;}
static inline void* Str(void*f){__asm__("xpaci %0":"+r"(f));return f;}
Method class_getInstanceMethod(Class,SEL); const char* method_getTypeEncoding(Method); IMP method_setImplementation(Method,IMP); Class object_getClass(id); void objc_msgSend(void);
#define method_setImplementation(m,f) ((IMP)Str((void*)method_setImplementation(m,(IMP)Sgn((void*)(f)))))
int strcmp(const char*,const char*); void* malloc(size_t); void free(void*);
SEL sel_registerName(const char *);
#ifndef FX_EXTRA
#define FX_EXTRA
extern Class objc_lookUpClass(const char *);
extern signed char class_addMethod(Class, SEL, IMP, const char *);
extern IMP class_replaceMethod(Class, SEL, IMP, const char *);
extern signed char class_addMethod(Class, SEL, IMP, const char *);
extern double strtod(const char *, char **);
#endif
#ifndef FX_EXTRA2
#define FX_EXTRA2
#define Nil ((Class)0)
extern IMP method_getImplementation(Method);
#endif
typedef struct objc_ivar *Ivar; extern Ivar *class_copyIvarList(Class, unsigned *); extern const char *ivar_getName(Ivar); extern const char *ivar_getTypeEncoding(Ivar);
