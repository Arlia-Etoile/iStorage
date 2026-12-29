// SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
// Ends an app and its extensions, and says whether they are gone. An iOS program that is not
// root sees only itself in the list of processes, so RunningBoard and FrontBoard are asked.
#pragma once
#include <objc/message.h>
int kill(int, int); int usleep(unsigned);
#define SA_(t, ...) ((t (*)(id, SEL, ##__VA_ARGS__))objc_msgSend)
#define SAs(n) sel_registerName(n)
// The process of a bundle: its number, 0 for none, -1 if nobody can say.
static int sa_pid(id ident) {
  id kind = (id)objc_getClass("RBSProcessPredicate"), handle = (id)objc_getClass("RBSProcessHandle"), wrong = 0;
  if (!kind || !handle || !ident) return -1;
  id which = SA_(id, id)(kind, SAs("predicateMatchingBundleIdentifier:"), ident);
  id found = which ? SA_(id, id, id *)(handle, SAs("handleForPredicate:error:"), which, &wrong) : 0;
  if (found) { int pid = SA_(int)(found, SAs("pid")); return pid > 1 ? pid : -1; }
  return wrong && SA_(long)(wrong, SAs("code")) == 3 && SA_(signed char, id)(SA_(id)(wrong, SAs("domain")), SAs("isEqualToString:"), @"RBSRequestErrorDomain") ? 0 : -1;
}
// 0 only if every one of them was seen gone twice.
static int stopApp(id ident, id extensions) {
  dlopen("/System/Library/PrivateFrameworks/RunningBoardServices.framework/RunningBoardServices", 1);
  dlopen("/System/Library/PrivateFrameworks/FrontBoardServices.framework/FrontBoardServices", 1);
  id kind = (id)objc_getClass("FBSSystemService"), front = kind ? SA_(id)(kind, SAs("sharedService")) : 0; if (!front || !ident) return 1;
  unsigned long n = extensions ? SA_(unsigned long)(extensions, SAs("count")) : 0; int quiet = 0;
  for (int turn = 0; turn < 30; ++turn) {
    int left = 0, pid = sa_pid(ident); if (pid < 0) return 1;
    if (pid) { ++left; if (turn < 10) SA_(void, id, long, signed char, id)(front, SAs("terminateApplication:forReason:andReport:withDescription:"), ident, 1, 0, @"iPhone Storage"); else kill(pid, 9); }
    for (unsigned long i = 0; i < n; ++i) { pid = sa_pid(SA_(id, unsigned long)(extensions, SAs("objectAtIndex:"), i)); if (pid < 0) return 1; if (pid) { ++left; kill(pid, 9); } }
    if (left) quiet = 0; else if (++quiet == 2) return 0;
    usleep(150000);
  }
  return 1;
}
