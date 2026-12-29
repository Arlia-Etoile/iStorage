// SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
#pragma once
#include <objc/runtime.h>
typedef long NSInteger; typedef unsigned long NSUInteger;
typedef struct { unsigned long state; id __unsafe_unretained *itemsPtr; unsigned long *mutationsPtr; unsigned long extra[5]; } NSFastEnumerationState;
__attribute__((objc_root_class)) @interface NSObject
+(id)alloc; -(id)init; -(id)retain; -(void)release; -(BOOL)isEqual:(id)o; -(id)description;
-(void)willChangeValueForKey:(id)k; -(void)didChangeValueForKey:(id)k; @end
@interface NSString : NSObject -(const char*)UTF8String; @end
@interface NSConstantString : NSString @end
extern int __CFConstantStringClassReference[];
@interface NSNumber : NSObject +(NSNumber*)numberWithDouble:(double)d; +(NSNumber*)numberWithInt:(int)d; -(double)doubleValue; @end
@interface NSArray : NSObject +(id)arrayWithObjects:(id)o,...; +(id)arrayWithArray:(NSArray*)a; -(NSUInteger)count; -(id)objectAtIndex:(NSUInteger)i; -(id)lastObject;
-(NSUInteger)countByEnumeratingWithState:(NSFastEnumerationState*)s objects:(id __unsafe_unretained[])b count:(NSUInteger)n; @end
@interface NSMutableArray : NSArray -(void)insertObject:(id)o atIndex:(NSUInteger)i; @end
@interface NSDictionary : NSObject +(id)dictionaryWithContentsOfFile:(NSString*)p; -(id)objectForKey:(id)k;
-(NSUInteger)countByEnumeratingWithState:(NSFastEnumerationState*)s objects:(id __unsafe_unretained[])b count:(NSUInteger)n; @end
Class NSClassFromString(NSString*);
typedef struct __CFNC* CFNotificationCenterRef; typedef const void* CFDictionaryRef; typedef const struct __CFString* CFStringRef; typedef CFStringRef CFNotificationName;
enum { CFNotificationSuspensionBehaviorDeliverImmediately = 4 };
#define CFSTR(s) ((CFStringRef)__builtin___CFStringMakeConstantString(s))
typedef void (*CFNotificationCallback)(CFNotificationCenterRef,void*,CFNotificationName,const void*,CFDictionaryRef);
CFNotificationCenterRef CFNotificationCenterGetLocalCenter(void);
void CFNotificationCenterAddObserver(CFNotificationCenterRef,const void*,CFNotificationCallback,CFStringRef,const void*,long);
#define CFNotificationCenterAddObserver(c,o,f,n,x,b) CFNotificationCenterAddObserver(c,o,(CFNotificationCallback)Sgn((void*)(f)),n,x,b)
