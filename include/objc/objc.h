// SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
#pragma once
typedef struct objc_class *Class; struct objc_object { Class isa; }; typedef struct objc_object *id; typedef struct objc_selector *SEL; typedef void (*IMP)(void); typedef _Bool BOOL;
#define YES ((BOOL)1)
#define NO ((BOOL)0)
#define nil ((id)0)
